local _, MakersPath = ...
local API = MakersPath.API or {}  -- see Core/Compat.lua
MakersPath = MakersPath or {}
MakersPath.Util = MakersPath.Util or {}
_G.MakersPath = MakersPath
local C = MakersPath.Const or {}
local Filters = MakersPath and MakersPath.Filters
local function Ls(key) if MakersPath and MakersPath.Ls then return MakersPath.Ls(key) end return key end
local GearFinder = {}
MakersPath.GearFinder = GearFinder
GearFinder._summaryDirty = true
GearFinder._lastSummary = nil
local NormalizeToMaker
function GearFinder:MarkDirty()
  self._summaryDirty = true
  if self._MarkSavedStale then self:_MarkSavedStale() end
end
GearFinder._pendingItems = GearFinder._pendingItems or {}
local debugprofilestop = debugprofilestop or function() return 0 end
local StatsCache = {}
MakersPath.Spec = MakersPath.Spec or {}
MakersPath.Config = MakersPath.Config or {}
MakersPath.Config.CHAR_SPEC = MakersPath.Config.CHAR_SPEC or {}
local function ConfigDB()
  MakersPathDB = MakersPathDB or {}
  MakersPathDB.config = MakersPathDB.config or {}
  return MakersPathDB.config
end
local function GetPrefNativeArmor()
  return ConfigDB().PREF_NATIVE_ARMOR ~= false
end
local function SetPrefNativeArmor(v)
  ConfigDB().PREF_NATIVE_ARMOR = (v == true)
end
local function GetIgnoreFilters()
  return ConfigDB().IGNORE_FILTERS == true
end
local function SetIgnoreFilters(v)
  ConfigDB().IGNORE_FILTERS = (v == true)
end
local function OnlyStatsWeapons()
  return ConfigDB().ONLY_STATS_WEAPONS == true
end
local function SetOnlyStatsWeapons(v)
  ConfigDB().ONLY_STATS_WEAPONS = (v == true)
end
local function GetTrainerOnly()
  return ConfigDB().TRAINER_ONLY == true
end
local function SetTrainerOnly(v)
  ConfigDB().TRAINER_ONLY = (v == true)
end
local function SyncDebugMirror()
  MakersPath.Config = MakersPath.Config or {}
  MakersPath.Config.DEBUG_GF     = ConfigDB().DEBUG_GF == true
  MakersPath.Config.DEBUG_TIMING = ConfigDB().DEBUG_TIMING == true
end
function MakersPath.GetDebugGF()
  return ConfigDB().DEBUG_GF == true
end
function MakersPath.SetDebugGF(v)
  ConfigDB().DEBUG_GF = (v == true)
  SyncDebugMirror()
end
function MakersPath.GetDebugTiming()
  return ConfigDB().DEBUG_TIMING == true
end
function MakersPath.SetDebugTiming(v)
  ConfigDB().DEBUG_TIMING = (v == true)
  SyncDebugMirror()
end
MakersPath.SyncDebugMirror = SyncDebugMirror
local _pendingKick = _pendingKick or {}

-- temp: slash to toggle filter gating at runtime
SLASH_MPIGN1 = "/mpignorefilters"
SlashCmdList["MPIGN"] = function(msg)
  msg = (msg or ""):lower():match("^%s*(%S*)") or ""
  if msg == "on" or msg == "true" or msg == "1" then
    SetIgnoreFilters(true)
  elseif msg == "off" or msg == "false" or msg == "0" then
    SetIgnoreFilters(false)
  else
    SetIgnoreFilters(not GetIgnoreFilters())
  end
  print("|cff66ccff[Maker'sPath]|r " .. string.format(Ls("IGNORE_FILTERS_STATUS"), tostring(GetIgnoreFilters())))
  if MakersPath and MakersPath.GearFinder and MakersPath.GearFinder.MarkDirty then
    MakersPath.GearFinder:MarkDirty()
  end
  if MakersPath and MakersPath.GearFinderScan then MakersPath.GearFinderScan() end
  local f = _G.MakersPathFrame
  if f and f:IsShown() and RefreshList then RefreshList() end
end

if not MakersPath.Util.ArmorTokenForItemID then
  function MakersPath.Util.ArmorTokenForItemID(itemID)
    if not itemID then return nil end
    local _, _, _, _, _, classID, subClassID = API.GetItemInfoInstant(itemID)
    if classID == C.CLASS_ARMOR then
      if subClassID == C.ARMOR_SUB.CLOTH   then return "CLOTH"
      elseif subClassID == C.ARMOR_SUB.LEATHER then return "LEATHER"
      elseif subClassID == C.ARMOR_SUB.MAIL    then return "MAIL"
      elseif subClassID == C.ARMOR_SUB.PLATE   then return "PLATE"
      end
    end
    return nil
  end
end
-- ===== Spec API =====
function MakersPath.Spec.CharKey()
  return MakersPath.Util.CurrentCharKey()
end

function CurrentSpec()
  return MakersPath.Spec.Get and MakersPath.Spec.Get() or nil
end

function SetCurrentSpec(spec)
  if MakersPath.Spec.Set then
    MakersPath.Spec.Set(spec)
  end
end

ArmorTokenForItemID = ArmorTokenForItemID or MakersPath.Util.ArmorTokenForItemID

-- ==============================
-- Spec selection (per-character)
-- ==============================
MakersPath.Config = MakersPath.Config or {}
MakersPath.Config.CHAR_SPEC = MakersPath.Config.CHAR_SPEC or {}
local CharConfig

local function CurrentSpec()
  local rec, key = CharConfig()
  local s = rec.spec or MakersPath.Config.CHAR_SPEC[key]
  if not s or s == "" then
    return nil
  end
  s = s:upper()
  MakersPath.Config.CHAR_SPEC[key] = s
  return s
end

local function SetCurrentSpec(spec)
  local rec, key = CharConfig()
  if spec and spec ~= "" then
    spec = spec:upper()
    rec.spec = spec
    MakersPath.Config.CHAR_SPEC[key] = spec
  else
    rec.spec = nil
    MakersPath.Config.CHAR_SPEC[key] = nil
  end
  if MakersPath.WeightsRT and MakersPath.WeightsRT.Invalidate then
    MakersPath.WeightsRT:Invalidate()
  end
  if MakersPath and MakersPath.GearFinder then
    MakersPath.GearFinder._equippedScoreCache = {}
    if MakersPath.GearFinder.InvalidateScoreCache then
      MakersPath.GearFinder:InvalidateScoreCache()
    end
    if MakersPath.GearFinder.MarkDirty then
      MakersPath.GearFinder:MarkDirty()
    end
  end
  if MakersPath and MakersPath.GearFinderScan then MakersPath.GearFinderScan() end
  local f = _G.MakersPathFrame
  if f and f:IsShown() and RefreshList then RefreshList() end
end

local function _printSpecChanged()
  local spec = CurrentSpec() or Ls("SPEC_AUTO_KEYWORD")
  print("|cff66ccff[Maker'sPath]|r" .. string.format(Ls("SPEC_CURRENT_STATUS"), spec))
end

MakersPath.Spec.Get = function()
  return CurrentSpec()
end
MakersPath.Spec.Set = function(spec)
  return SetCurrentSpec(spec)
end


-- ==============================
-- Per-character session (avoid cross-character bleed)
-- ==============================
local function CurrentCharKey()
  if MakersPath and MakersPath.Util and MakersPath.Util.CurrentCharKey then
    return MakersPath.Util.CurrentCharKey()
  end
  local name  = UnitName("player") or "?"
  local realm = GetRealmName() or "?"
  return name .. "-" .. realm
end

function GearFinder:BeginSession()
  local key = CurrentCharKey()
  if self._charKey ~= key then
    self._charKey = key
    self._equippedScoreCache = {}
  else
    self._equippedScoreCache = {}
  end
end

CharConfig = function()
  MakersPathDB = MakersPathDB or {}
  MakersPathDB.chars = MakersPathDB.chars or {}

  local key = MakersPath.Util.CurrentCharKey()

  MakersPathDB.chars[key] = MakersPathDB.chars[key] or {}
  return MakersPathDB.chars[key], key
end

local function ArmorTokenFromIDs(classID, subClassID)
  if not classID then return nil end
  if classID ~= C.CLASS_ARMOR then return nil end
  if subClassID == C.ARMOR_SUB.CLOTH   then return "CLOTH"   end
  if subClassID == C.ARMOR_SUB.LEATHER then return "LEATHER" end
  if subClassID == C.ARMOR_SUB.MAIL    then return "MAIL"    end
  if subClassID == C.ARMOR_SUB.PLATE   then return "PLATE"   end
  return nil
end

local function ArmorTokenByStrings(itemType, itemSubType)
  local armorName = API.GetItemClassInfo and API.GetItemClassInfo(C.CLASS_ARMOR or 4)
  if not armorName or itemType ~= armorName then return nil end

  local cloth   = API.GetItemSubClassInfo and API.GetItemSubClassInfo(C.CLASS_ARMOR or 4, C.ARMOR_SUB.CLOTH or 1)
  local leather = API.GetItemSubClassInfo and API.GetItemSubClassInfo(C.CLASS_ARMOR or 4, C.ARMOR_SUB.LEATHER or 2)
  local mail    = API.GetItemSubClassInfo and API.GetItemSubClassInfo(C.CLASS_ARMOR or 4, C.ARMOR_SUB.MAIL or 3)
  local plate   = API.GetItemSubClassInfo and API.GetItemSubClassInfo(C.CLASS_ARMOR or 4, C.ARMOR_SUB.PLATE or 4)

  if cloth   and itemSubType == cloth   then return "CLOTH"   end
  if leather and itemSubType == leather then return "LEATHER" end
  if mail    and itemSubType == mail    then return "MAIL"    end
  if plate   and itemSubType == plate   then return "PLATE"   end
  return nil
end

local function ArmorTokenForItemID(itemID)
  if not itemID then return nil end
  local _, _, _, _, _, _classID, _subClassID = nil, nil, nil, nil, nil, nil, nil
  if C_Item and C_Item.GetItemInfoInstant then
    local _, _, _, _, _, classID, subClassID = C_Item.GetItemInfoInstant(itemID)
    _classID, _subClassID = classID, subClassID
  end

  local tok = ArmorTokenFromIDs(_classID, _subClassID)
  if tok then return tok end

  local itemType, itemSubType = select(6, API.GetItemInfo(itemID))
  if not itemType then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(itemID) end
    return nil
  end
  return ArmorTokenByStrings(itemType, itemSubType)
end

local function IsArmorish(inv)
  return inv=="INVTYPE_HEAD" or inv=="INVTYPE_NECK" or inv=="INVTYPE_SHOULDER" or inv=="INVTYPE_CLOAK" or inv=="INVTYPE_CHEST" or inv=="INVTYPE_ROBE" or inv=="INVTYPE_WRIST" or inv=="INVTYPE_HAND" or inv=="INVTYPE_WAIST" or inv=="INVTYPE_LEGS" or inv=="INVTYPE_FEET" or inv=="INVTYPE_FINGER" or inv=="INVTYPE_TRINKET"
end

local function casterHasPrimaries(s)
  local m = NormalizeToMaker(s or {})
  local int  = tonumber(m.INTELLECT or 0) or 0
  local sp   = tonumber(m.SPELL_DAMAGE_DONE or 0) or 0
  local heal = tonumber(m.SPELL_HEALING_DONE or 0) or 0
  local hitS = tonumber(m.HIT_SPELL or 0) or 0
  local critS= tonumber(m.CRIT_SPELL or 0) or 0

  return (int > 0) or (sp > 0) or (heal > 0) or (hitS > 0) or (critS > 0)
end

local function WeaponLineForItem(itemID)
  if not itemID then return nil end
  local _, _, _, _, _, classID, subClassID = nil, nil, nil, nil, nil, nil, nil
  if C_Item and C_Item.GetItemInfoInstant then
    local _, _, _, _, _, _classID, _subClassID = C_Item.GetItemInfoInstant(itemID)
    classID, subClassID = _classID, _subClassID
  end
  if not classID then
    local _ = API.GetItemInfo(itemID)
    local _, _, _, _, _, _, _, _, _, _, _, cID, scID = API.GetItemInfo(itemID)
    classID, subClassID = cID, scID
  end
  if classID ~= C.CLASS_WEAPON then return nil end
  return C.SUBCLASS_TO_LINE and C.SUBCLASS_TO_LINE[subClassID] or nil
end

local function IsMiscJunkOrOther(itemID)
  local itemType, itemSubType = select(6, API.GetItemInfo(itemID))
  if not itemType then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(itemID) end
    return false
  end
  local miscName = API.GetItemClassInfo and API.GetItemClassInfo(LE_ITEM_CLASS_MISCELLANEOUS or 15)
  if not miscName or itemType ~= miscName then return false end
  local junkName  = API.GetItemSubClassInfo and API.GetItemSubClassInfo(LE_ITEM_CLASS_MISCELLANEOUS or 15, 0) -- "Junk"
  local otherName = API.GetItemSubClassInfo and API.GetItemSubClassInfo(LE_ITEM_CLASS_MISCELLANEOUS or 15, 1) -- "Reagent"/"Other"
  if junkName  and itemSubType == junkName  then return true end
  if otherName and itemSubType == otherName then return true end
  return false
end

local MPGFTT = MPGFTT or CreateFrame("GameTooltip","MPGFTT",UIParent,"GameTooltipTemplate")
MPGFTT:SetOwner(UIParent, "ANCHOR_NONE")

-- ===========================
-- Locale-aware tooltip parse
-- ===========================
local GF_STAT_LINES
local GF_DAMAGE_PATTERNS
local GF_SPEED_PATTERNS
local GF_ARMOR_PATTERNS
local GF_DPS_PATTERNS
local GF_SPELL_POWER_PATTERNS
local GF_HEALING_PATTERNS
local GF_SCHOOL_DAMAGE_PATTERNS
local GF_SCHOOL_NAME_FALLBACKS = nil

local function GF_GetSchoolNameFallbacks()
  if GF_SCHOOL_NAME_FALLBACKS then
    return GF_SCHOOL_NAME_FALLBACKS
  end

  local t = {
    SPELL_DMG_HOLY   = _G.SPELL_SCHOOL1_CAP or "Holy",
    SPELL_DMG_FIRE   = _G.SPELL_SCHOOL2_CAP or "Fire",
    SPELL_DMG_NATURE = _G.SPELL_SCHOOL3_CAP or "Nature",
    SPELL_DMG_FROST  = _G.SPELL_SCHOOL4_CAP or "Frost",
    SPELL_DMG_SHADOW = _G.SPELL_SCHOOL5_CAP or "Shadow",
    SPELL_DMG_ARCANE = _G.SPELL_SCHOOL6_CAP or "Arcane",
  }

  GF_SCHOOL_NAME_FALLBACKS = t
  return t
end

local function GF_EscapePattern(text)
  return (text or ""):gsub("([%^%$%(%)%.%[%]%*%+%-%?])","%%%1")
end

local function GF_MakeIntPairPattern(tmpl)
  if not tmpl or tmpl == "" then return nil end
  if tmpl:find("%%1%$") or tmpl:find("%%2%$") or tmpl:find("%%3%$") then
    return nil
  end

  tmpl = GF_EscapePattern(tmpl)
  tmpl = tmpl:gsub("%%d", "(%%d+)")
  return "^" .. tmpl .. "$"
end

local function GF_MakeIntPattern(fmtString)
  if not fmtString or fmtString == "" then return nil end
  local pat = GF_EscapePattern(fmtString)
  pat = pat:gsub("%%%%d", "(%%d+)")
  if pat == fmtString then return nil end
  return "^" .. pat .. "$"
end

local function GF_MakeNumberPattern(tmpl)
  if not tmpl or tmpl == "" then return nil end
  if tmpl:find("%%1%$") or tmpl:find("%%2%$") or tmpl:find("%%3%$") then
    return nil
  end

  tmpl = GF_EscapePattern(tmpl)
  tmpl = tmpl:gsub("%%%.%df", "([%%d%%.,]+)")
  tmpl = tmpl:gsub("%%f", "([%%d%%.,]+)")
  return "^" .. tmpl .. "$"
end

local function GF_BuildTooltipPatterns()
  if GF_STAT_LINES then return end

  GF_STAT_LINES     = {}
  GF_DAMAGE_PATTERNS = {}
  GF_SPEED_PATTERNS  = {}
  GF_ARMOR_PATTERNS  = {}
  GF_DPS_PATTERNS    = {}
  GF_SPELL_POWER_PATTERNS = {}
  GF_HEALING_PATTERNS = {}
  GF_SCHOOL_DAMAGE_PATTERNS = {}

  local function addStat(shortGlobal, fieldKey)
    local label = _G[shortGlobal]
    if not label or label == "" then return end
    label = GF_EscapePattern(label)
    local pat = "^%+(%d+)%s+" .. label .. "$"
    GF_STAT_LINES[#GF_STAT_LINES+1] = { field = fieldKey, pattern = pat }
  end

  addStat("ITEM_MOD_STRENGTH_SHORT",  "ITEM_MOD_STRENGTH")
  addStat("ITEM_MOD_AGILITY_SHORT",   "ITEM_MOD_AGILITY")
  addStat("ITEM_MOD_STAMINA_SHORT",   "ITEM_MOD_STAMINA")
  addStat("ITEM_MOD_INTELLECT_SHORT", "ITEM_MOD_INTELLECT")
  addStat("ITEM_MOD_SPIRIT_SHORT",    "ITEM_MOD_SPIRIT")

  local dmgTmpl  = _G.DAMAGE_TEMPLATE
  local dmgSchT  = _G.DAMAGE_TEMPLATE_WITH_SCHOOL
  local dmgAlt   = "%%d%s*%-%s*%%d%s+" .. (GF_EscapePattern(_G.DAMAGE or "Damage"))

  local p1 = GF_MakeIntPairPattern(dmgTmpl)
  local p2 = GF_MakeIntPairPattern(dmgSchT)
  if p1 then table.insert(GF_DAMAGE_PATTERNS, p1) end
  if p2 then table.insert(GF_DAMAGE_PATTERNS, p2) end
  table.insert(GF_DAMAGE_PATTERNS, "^" .. dmgAlt .. "$")

  local spdTmpl = _G.WEAPON_SPEED or _G.TOOLTIP_SPEED or "Speed %.2f"
  local spdPat  = GF_MakeNumberPattern(spdTmpl)
  if spdPat then table.insert(GF_SPEED_PATTERNS, spdPat) end
  table.insert(GF_SPEED_PATTERNS, "^[Ss]peed[:%s]+([%d%.%,]+)")

  local armorWord = _G.ARMOR or "Armor"
  armorWord = GF_EscapePattern(armorWord)
  table.insert(GF_ARMOR_PATTERNS, "^([%d,%.]+)%s+" .. armorWord .. "$")

  local dpsTmpl   = _G.DPS_TEMPLATE
  local dpsSimple = _G.DPS_TEMPLATE_SIMPLE
  local pDps1     = GF_MakeNumberPattern(dpsTmpl)
  local pDps2     = GF_MakeNumberPattern(dpsSimple)
  if pDps1 then table.insert(GF_DPS_PATTERNS, pDps1) end
  if pDps2 then table.insert(GF_DPS_PATTERNS, pDps2) end
  table.insert(GF_DPS_PATTERNS, "^([%d%.%,]+)%s+[Dd][Pp][Ss]$")
  table.insert(GF_DPS_PATTERNS, "%(([%d%.%,]+)%s+[Dd]amage%s+per%s+second%)")

  local function addTooltipNumberPattern(dst, text, field)
    if not text or text == "" then return end
    local pat = GF_MakeIntPattern(text)
    if pat then
      dst[#dst + 1] = { pattern = pat, field = field }
    end
  end

  addTooltipNumberPattern(GF_SPELL_POWER_PATTERNS, _G.ITEM_MOD_SPELL_POWER_SHORT, "ITEM_MOD_SPELL_POWER")
  addTooltipNumberPattern(GF_SPELL_POWER_PATTERNS, _G.ITEM_MOD_SPELL_POWER, "ITEM_MOD_SPELL_POWER")
  addTooltipNumberPattern(GF_HEALING_PATTERNS, _G.ITEM_MOD_SPELL_HEALING_DONE_SHORT, "ITEM_MOD_SPELL_HEALING_DONE")
  addTooltipNumberPattern(GF_HEALING_PATTERNS, _G.ITEM_MOD_SPELL_HEALING_DONE, "ITEM_MOD_SPELL_HEALING_DONE")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_HOLY,   "SPELL_DMG_HOLY")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_FIRE,   "SPELL_DMG_FIRE")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_NATURE, "SPELL_DMG_NATURE")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_FROST,  "SPELL_DMG_FROST")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_SHADOW, "SPELL_DMG_SHADOW")
  addTooltipNumberPattern(GF_SCHOOL_DAMAGE_PATTERNS, _G.ITEM_MOD_SPELL_DAMAGE_DONE_ARCANE, "SPELL_DMG_ARCANE")
end

local function GF_ExtractLastNumber(txt)
  if not txt or txt == "" then return nil end
  local last = nil
  for num in txt:gmatch("(%d+)") do
    last = tonumber(num)
  end
  return last
end

local WeaponSpeedCache = {}

local function ParseTooltipStatsToTable(itemID)
  GF_BuildTooltipPatterns()

  local t = {}
  local link = select(2, API.GetItemInfo(itemID))
  if not link then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(itemID) end
    return nil
  end

  MPGFTT:ClearLines()
  MPGFTT:SetOwner(UIParent, "ANCHOR_NONE")
  MPGFTT:SetHyperlink(link)

  local function feed(txt)
    if not txt or txt == "" then return end

    local handledStat = false
    for _, row in ipairs(GF_STAT_LINES) do
      local val = txt:match(row.pattern)
      if val then
        val = tonumber(val) or 0
        if val > 0 then
          t[row.field] = (t[row.field] or 0) + val
          handledStat = true
        end
        break
      end
    end
    if handledStat then return end
    do
      local looksLikeSpellLine =
        txt:find("spell", 1, true) or
        txt:find("spells", 1, true) or
        txt:find("effects", 1, true)

      if looksLikeSpellLine then
        local schools = GF_GetSchoolNameFallbacks()
        for field, schoolName in pairs(schools) do
          if schoolName and schoolName ~= "" and txt:find(schoolName, 1, true) then
            local val = GF_ExtractLastNumber(txt)
            if val and val > 0 then
              t[field] = (t[field] or 0) + val
              t.__HAS_SCHOOL_DAMAGE = true
              return
            end
          end
        end
      end
    end
    for _, row in ipairs(GF_SCHOOL_DAMAGE_PATTERNS or {}) do
      local val = txt:match(row.pattern)
      if val then
        val = tonumber(val) or 0
        if val > 0 then
          t[row.field] = (t[row.field] or 0) + val
          t.__HAS_SCHOOL_DAMAGE = true
          return
        end
      end
    end
    for _, row in ipairs(GF_HEALING_PATTERNS or {}) do
      local val = txt:match(row.pattern)
      if val then
        val = tonumber(val) or 0
        if val > 0 then
          t[row.field] = (t[row.field] or 0) + val
          return
        end
      end
    end
    for _, row in ipairs(GF_SPELL_POWER_PATTERNS or {}) do
      local val = txt:match(row.pattern)
      if val then
        val = tonumber(val) or 0
        if val > 0 then
          t[row.field] = (t[row.field] or 0) + val
          return
        end
      end
    end
    for _, pat in ipairs(GF_DAMAGE_PATTERNS) do
      local dmin, dmax = txt:match(pat)
      if dmin and dmax then
        t.__TMP_MIN = tonumber(dmin) or t.__TMP_MIN
        t.__TMP_MAX = tonumber(dmax) or t.__TMP_MAX
        break
      end
    end
    if not t.__TMP_SPD then
      for _, pat in ipairs(GF_SPEED_PATTERNS) do
        local spd = txt:match(pat)
        if spd then
          spd = tonumber((spd:gsub(",", ".")))
          if spd and spd > 0 then
            t.__TMP_SPD = spd
            break
          end
        end
      end
    end
    do
      local armor
      for _, pat in ipairs(GF_ARMOR_PATTERNS) do
        armor = txt:match(pat)
        if armor then break end
      end
      if armor then
        armor = tonumber((armor:gsub("[,%.]", ""))) or 0
        if armor > 0 then
          t.ITEM_MOD_ARMOR = math.max(armor, t.ITEM_MOD_ARMOR or 0)
        end
      end
    end
    do
      local dpsVal
      for _, pat in ipairs(GF_DPS_PATTERNS) do
        local m = txt:match(pat)
        if m then
          dpsVal = tonumber((m:gsub(",", "."))) or 0
          if dpsVal > 0 then break end
        end
      end
      if dpsVal and dpsVal > 0 then
        t.DAMAGE_PER_SECOND = math.max(dpsVal, t.DAMAGE_PER_SECOND or 0)
      end
    end
  end

  local hadAny = false
  for i = 1, MPGFTT:NumLines() do
    local L = _G["MPGFTTTextLeft"..i]
    local R = _G["MPGFTTTextRight"..i]
    local ltxt = L and L:GetText() or ""
    local rtxt = R and R:GetText() or ""
    if ltxt ~= "" then hadAny = true; feed(ltxt) end
    if rtxt ~= "" then hadAny = true; feed(rtxt) end
  end

  if not hadAny then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(itemID) end
    return nil
  end

  if t.__TMP_SPD and t.__TMP_SPD > 0 then
    WeaponSpeedCache[itemID] = t.__TMP_SPD
  end
  if t.__TMP_MIN and t.__TMP_MAX and t.__TMP_SPD and t.__TMP_SPD > 0 then
    local avg = (t.__TMP_MIN + t.__TMP_MAX) / 2
    local dps = avg / t.__TMP_SPD
    if dps > 0 then
      t.DAMAGE_PER_SECOND = math.max(dps, t.DAMAGE_PER_SECOND or 0)
    end
  end
  t.__TMP_MIN, t.__TMP_MAX, t.__TMP_SPD = nil, nil, nil
  if t.__HAS_SCHOOL_DAMAGE then
    t.ITEM_MOD_SPELL_DAMAGE_DONE = nil
    t.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = nil
    t.ITEM_MOD_SPELL_POWER = nil
    t.ITEM_MOD_SPELL_POWER_SHORT = nil
  end

  t.__HAS_SCHOOL_DAMAGE = nil

  if t.DAMAGE_PER_SECOND and t.DAMAGE_PER_SECOND > 0 then
    t.ITEM_MOD_DAMAGE_PER_SECOND_SHORT = t.DAMAGE_PER_SECOND
    t.DPS = t.DAMAGE_PER_SECOND
  end
  return t
end

-- ==============================
-- Crafted/bogus guards
-- ==============================
local function IsCraftedLike(entry)
  if not entry then return false end

  if entry.isCrafted == true then
    return true
  end

  local src = tostring(entry.source or ""):lower()
  if src == "crafted"
    or src == "trainer"
    or src == "vendor"
    or src == "worlddrop"
    or src == "quest"
    or src == "drop"
    or src == "reputation"
    or src == "undefined"
  then
    return true
  end

  local pid = tonumber(entry.reqSkill or entry.profId or 0) or 0
  if pid > 0 then
    return true
  end

  return false
end

local _knownSpellNamesCache = nil
local function GetKnownSpellNames()
  if _knownSpellNamesCache then
    return _knownSpellNamesCache
  end
  local known = {}
  local i = 1
  while true do
    local skillType, spellID = API.GetSpellBookItemInfo(i, BOOKTYPE_SPELL)
    if not skillType then break end
    if skillType == "SPELL" and spellID then
      local name = API.GetSpellInfo(spellID)
      if name and name ~= "" then
        known[name] = true
      end
    end
    i = i + 1
  end
  _knownSpellNamesCache = known
  return known
end

local function InvalidateKnownSpellNames()
  _knownSpellNamesCache = nil
end

local function ResolveProfessionSpellFromEntry(entry)
  if not entry then return nil end

  local Const = MakersPath.Const or {}
  local raw = entry.__profId or entry.profId or entry.reqSkill
  if not raw then return nil end

  if Const.SKILLLINE_TO_SPELL and Const.SKILLLINE_TO_SPELL[raw] then
    return Const.SKILLLINE_TO_SPELL[raw]
  end

  return raw
end

local _profMap, _profMapTime

local function ProfMap()
  local now = GetTime and GetTime() or 0
  if _profMap and _profMapTime == now then return _profMap end
  _profMap = MakersPath.Util and MakersPath.Util.CurrentProfMap and MakersPath.Util.CurrentProfMap() or {}
  _profMapTime = now
  return _profMap
end

local TipFactsCache = {}
local _profNameToSpell

local function ProfNameToSpell()
  if _profNameToSpell then return _profNameToSpell end
  local Const = MakersPath.Const or {}
  local map = Const.SKILLLINE_TO_SPELL or {}
  local profSpellIDs = {
    map[202] or 4036,
    map[171] or 2259,
    map[333] or 7411,
    map[164] or 2018,
    map[197] or 3908,
    map[165] or 2108,
    map[755] or 25229,
  }
  local out = {}
  for _, spellID in ipairs(profSpellIDs) do
    local name = API.GetSpellInfo(spellID)
    if name and name ~= "" then
      out[name] = spellID
    end
  end
  if next(out) then _profNameToSpell = out end
  return out
end

local function ItemTipFacts(itemID)
  local facts = TipFactsCache[itemID]
  if facts then return facts end

  local link = select(2, API.GetItemInfo(itemID))
  if not link then
    if C_Item and C_Item.RequestLoadItemDataByID then
      C_Item.RequestLoadItemDataByID(itemID)
    end
    return nil
  end

  facts = { bop = false }
  local profNames = ProfNameToSpell()

  MPGFTT:ClearLines()
  MPGFTT:SetOwner(UIParent, "ANCHOR_NONE")
  MPGFTT:SetHyperlink(link)

  for i = 2, MPGFTT:NumLines() do
    local leftFS = _G["MPGFTTTextLeft"..i]
    local txt = leftFS and leftFS:GetText() or ""
    if txt ~= "" then
      if txt == ITEM_BIND_ON_PICKUP or txt:find("Binds when picked up", 1, true) then
        facts.bop = true
      end
      if not facts.reqProf and txt:find("Requires", 1, true) then
        for profName, spellID in pairs(profNames) do
          if txt:find(profName, 1, true) then
            facts.reqProf = profName
            facts.reqSpell = spellID
            facts.reqParen = txt:match("%(([^)]+)%)") or ""
            break
          end
        end
      end
    end
  end

  if MPGFTT:NumLines() > 0 and next(profNames) then
    TipFactsCache[itemID] = facts
  end
  return facts
end
GearFinder.ItemTipFacts = ItemTipFacts

function GearFinder.WeaponSpeed(itemID)
  itemID = tonumber(itemID)
  if not itemID then return nil end
  if WeaponSpeedCache[itemID] == nil then ParseTooltipStatsToTable(itemID) end
  return WeaponSpeedCache[itemID]
end

local function IsBindOnPickupItem(entry)
  if not entry or not entry.itemID then return false end
  local facts = ItemTipFacts(entry.itemID)
  if not facts then return true end
  return facts.bop
end

local function IsProfessionAcquisitionRestricted(entry)
  if not entry or not entry.itemID then return false end
  if not IsCraftedLike(entry) then return false end
  if not IsBindOnPickupItem(entry) then return false end

  local profSpell = ResolveProfessionSpellFromEntry(entry)
  if not profSpell then
    return false
  end

  local currentProfMap = ProfMap()

  local haveRank = tonumber(currentProfMap[profSpell]) or 0
  return haveRank <= 0
end

local function IsProfessionRestrictedItem(entry)
  if not entry or not entry.itemID then return false end

  local facts = ItemTipFacts(entry.itemID)
  if not facts then return true end
  if not facts.reqProf then return false end

  local currentProfMap = ProfMap()

  local profName, parenText = facts.reqProf, facts.reqParen
  local haveRank = tonumber(currentProfMap[facts.reqSpell]) or 0
  local requiredRank = tonumber(parenText)
  if requiredRank then
    return haveRank < requiredRank
  end
  if parenText == "" then
    return haveRank <= 0
  end

  local knownSpellNames = GetKnownSpellNames()
  if knownSpellNames[parenText]
    or knownSpellNames[parenText .. " " .. profName]
    or knownSpellNames[profName .. " (" .. parenText .. ")"] then
    return false
  end

  return true
end

local function LooksBogus(entry)
  if not entry or not entry.itemID then return true end

  local BAD_ITEMS = {
    [7005]  = true, -- Skinning Knife
    [7007]  = true, -- Mining Pick
    [7010]  = true, -- Fishing Pole
    [7420] = true, -- Phalanx Headguard
    [7748] = true, -- Forcestone Buckler
    [13529] = true, -- Husk of Nerub'ekkan
    [22750] = true, -- Sentinel's Lizardhide Pants
  }
  if BAD_ITEMS[entry.itemID] then
    return true
  end

  local name = entry.name or API.GetItemInfo(entry.itemID)
  if name then
    if name:find("^Monster%s*%-")  then return true end
    if name:upper():find("^TEST")  then return true end
  end
  if IsMiscJunkOrOther(entry.itemID) then
    return true
  end
  return false
end

-- ==============================
-- SavedVariables access (runtime)
-- ==============================
function GDB()
  MakersPathGlobalDB.items       = MakersPathGlobalDB.items       or {}
  MakersPathGlobalDB.buckets     = MakersPathGlobalDB.buckets     or {}
  MakersPathGlobalDB.itemRecords = MakersPathGlobalDB.itemRecords or {}

  local db = MakersPathGlobalDB
  db.factionLocks = db.factionLocks or {}
  db.factionLocks.items = db.factionLocks.items or {}

  local defaults = {
    [4455] = "HORDE", -- Raptor Hide Harness
    [7929] = "HORDE", -- Orcish War Leggings
    [7916] = "HORDE", -- Barbaric Iron Boots
    [7914] = "HORDE", -- Barbaric Iron Breastplate
    [7917] = "HORDE", -- Barbaric Iron Gloves
    [7915] = "HORDE", -- Barbaric Iron Helm
    [7913] = "HORDE", -- Barbaric Iron Shoulders
    [4456] = "ALLIANCE",  -- Raptor Hide Belt
    [9366] = "ALLIANCE",  -- Golden Scale Gauntlets
    [6731] = "ALLIANCE",  -- Iron Forged Breastplate
    [7283] = "ALLIANCE",  -- Black Whelp Cloak
    [20575] = "ALLIANCE", -- Black Whelp Tunic
    [7349] = "ALLIANCE",  -- Herbalist's Gloves
    [6709] = "ALLIANCE",  -- Moonglow Vest
    [7284] = "ALLIANCE",  -- Red Whelp Gloves
    [4332] = "ALLIANCE",  -- Bright Yellow Shirt
  }
  for iid, fac in pairs(defaults) do
    if db.factionLocks.items[iid] == nil then
      db.factionLocks.items[iid] = fac
    end
  end

  return db
end

-- ==============================
-- Scoring
-- ==============================

-- ===== NORMALIZE ITEM STATS =====

local function _num(v)
  local ty = type(v)
  if ty == "number" then return v end
  if ty == "string" then return tonumber(v) or 0 end
  return 0
end

local function _max2(a, b)
  a = _num(a); b = _num(b)
  if a > b then return a end
  return b
end

local PAIR_STATS = {}
do
  local defs = {
    { "STRENGTH",           "STRENGTH"                 },
    { "AGILITY",            "AGILITY"                  },
    { "STAMINA",            "STAMINA"                  },
    { "INTELLECT",          "INTELLECT"                },
    { "SPIRIT",             "SPIRIT"                   },
    { "ATTACK_POWER",       "ATTACK_POWER"             },
    { "RANGED_ATTACK_POWER","RANGED_ATTACK_POWER"      },
    { "CRIT",               "CRIT_RATING"              },
    { "CRIT_SPELL",         "CRIT_SPELL_RATING"        },
    { "HIT",                "HIT_RATING"               },
    { "HIT_SPELL",          "HIT_SPELL_RATING"         },
    { "EXPERTISE",          "EXPERTISE_RATING"         },
    { "ARMOR_PENETRATION",  "ARMOR_PENETRATION_RATING" },
    { "DODGE",              "DODGE_RATING"             },
    { "PARRY",              "PARRY_RATING"             },
    { "BLOCK",              "BLOCK_RATING"             },
  }
  for i = 1, #defs do
    local outKey, base = defs[i][1], defs[i][2]
    PAIR_STATS[i] = { outKey, "ITEM_MOD_" .. base, "ITEM_MOD_" .. base .. "_SHORT" }
  end
end

local SINGLE_STATS = {
  { "HASTE",             "ITEM_MOD_HASTE_RATING"       },
  { "HASTE_SPELL",       "ITEM_MOD_HASTE_SPELL_RATING" },
  { "BLOCK_VALUE",       "ITEM_MOD_BLOCK_VALUE"        },
  { "SPELL_PENETRATION", "ITEM_MOD_SPELL_PENETRATION"  },
}

local FALLBACK_STATS = {
  { "FERAL_ATTACK_POWER",  "FERAL_ATTACK_POWER",              "FERAL_AP"          },
  { "DEFENSE_SKILL",       "DEFENSE_RATING",                  "ITEM_MOD_DEFENSE_SKILL_RATING" },
  { "HEALTH",              "HEALTH",                          "ITEM_MOD_HEALTH"   },
  { "MANA",                "MANA",                            "ITEM_MOD_MANA"     },
  { "HEALTH_REGENERATION", "ITEM_MOD_HEALTH_REGENERATION",    "HEALTH_REGEN"      },
  { "MANA_REGENERATION",   "ITEM_MOD_MANA_REGENERATION",      "MP5"               },
  { "FIRE_RESISTANCE",     "RESISTANCE2_NAME",                "RESISTANCEFIRE"    },
  { "NATURE_RESISTANCE",   "RESISTANCE3_NAME",                "RESISTANCENATURE"  },
  { "FROST_RESISTANCE",    "RESISTANCE4_NAME",                "RESISTANCEFROST"   },
  { "SHADOW_RESISTANCE",   "RESISTANCE5_NAME",                "RESISTANCESHADOW"  },
  { "ARCANE_RESISTANCE",   "RESISTANCE6_NAME",                "RESISTANCEARCANE"  },
}

local SCHOOL_STATS = {
  { "SPELL_DAMAGE_DONE_HOLY",   "SPELL_DMG_HOLY"   },
  { "SPELL_DAMAGE_DONE_FIRE",   "SPELL_DMG_FIRE"   },
  { "SPELL_DAMAGE_DONE_NATURE", "SPELL_DMG_NATURE" },
  { "SPELL_DAMAGE_DONE_FROST",  "SPELL_DMG_FROST"  },
  { "SPELL_DAMAGE_DONE_SHADOW", "SPELL_DMG_SHADOW" },
  { "SPELL_DAMAGE_DONE_ARCANE", "SPELL_DMG_ARCANE" },
}

local NormByTable = setmetatable({}, { __mode = "k" })

function NormalizeToMaker(stats)
  if not stats then return {} end
  local hit = NormByTable[stats]
  if hit then return hit end
  local t = {}

  -- Paired ITEM_MOD_x / ITEM_MOD_x_SHORT stats
  for i = 1, #PAIR_STATS do
    local row = PAIR_STATS[i]
    local v = _max2(stats[row[2]], stats[row[3]])
    if v > 0 then t[row[1]] = (t[row[1]] or 0) + v end
  end

  local melee = _max2(stats.ITEM_MOD_MELEE_ATTACK_POWER, stats.ITEM_MOD_MELEE_ATTACK_POWER_SHORT)
  if melee > (t.ATTACK_POWER or 0) then t.ATTACK_POWER = melee end

  -- Armor: best of three sources, plus the separate bonus field
  local armor = _max2(_max2(stats.ITEM_MOD_ARMOR, stats.ITEM_MOD_ARMOR_SHORT), stats.RESISTANCE0_NAME)
  if armor > 0 then t.ARMOR = (t.ARMOR or 0) + armor end
  local armorBonus = _num(stats.ITEM_MOD_ARMOR_BONUS)
  if armorBonus > 0 then t.ARMOR = (t.ARMOR or 0) + armorBonus end

  -- DPS: best of three sources
  local dps = _max2(_max2(stats.DPS, stats.DAMAGE_PER_SECOND), stats.ITEM_MOD_DAMAGE_PER_SECOND_SHORT)
  if dps > 0 then t.DAMAGE_PER_SECOND = (t.DAMAGE_PER_SECOND or 0) + dps end

  -- Single-source stats
  for i = 1, #SINGLE_STATS do
    local row = SINGLE_STATS[i]
    local v = _num(stats[row[2]])
    if v > 0 then t[row[1]] = (t[row[1]] or 0) + v end
  end

  -- First-non-nil fallback stats
  for i = 1, #FALLBACK_STATS do
    local row = FALLBACK_STATS[i]
    local raw = stats[row[2]]
    if raw == nil or raw == false then raw = stats[row[3]] end
    local v = _num(raw)
    if v > 0 then t[row[1]] = (t[row[1]] or 0) + v end
  end

  -- Spell power: best of the pair form and the two long-form fields
  local sp = _max2(stats.ITEM_MOD_SPELL_POWER, stats.ITEM_MOD_SPELL_POWER_SHORT)
  sp = _max2(sp, stats.ITEM_MOD_SPELL_DAMAGE_DONE)
  sp = _max2(sp, stats.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT)
  if sp > 0 then t.SPELL_DAMAGE_DONE = (t.SPELL_DAMAGE_DONE or 0) + sp end

  local heal = _max2(stats.ITEM_MOD_SPELL_HEALING_DONE, stats.ITEM_MOD_SPELL_HEALING_DONE_SHORT)
  heal = _max2(heal, stats.HEALING_POWER)
  if heal > 0 then t.SPELL_HEALING_DONE = (t.SPELL_HEALING_DONE or 0) + heal end

  -- School-specific spell damage
  for i = 1, #SCHOOL_STATS do
    local row = SCHOOL_STATS[i]
    local v = _num(stats[row[2]])
    if v > 0 then t[row[1]] = (t[row[1]] or 0) + v end
  end

  NormByTable[stats] = t
  return t
end


local ROLE_FOR_SPEC = {
  SHAMAN = {
    ELEMENTAL   = "CASTER",
    ENHANCEMENT = "MELEE",
    RESTORATION = "CASTER",
  },
  DRUID = {
    BALANCE     = "CASTER",
    FERAL_DPS   = "MELEE",
    FERAL_TANK  = "MELEE",
    RESTORATION = "CASTER",
  },
  WARRIOR = { ARMS="MELEE", FURY="MELEE", PROTECTION="MELEE", FURYPROT="HYBRID" },
  PALADIN = { HOLY="CASTER", PROTECTION="MELEE", RETRIBUTION="MELEE" },
  PRIEST  = { DISCIPLINE="CASTER", HOLY="CASTER", SHADOW="CASTER" },
  MAGE    = { ARCANE="CASTER", FIRE="CASTER", FROST="CASTER" },
  WARLOCK = { AFFLICTION="CASTER", DEMONOLOGY="CASTER", DESTRUCTION="CASTER" },
  HUNTER  = { BEAST_MASTERY="HYBRID", MARKSMANSHIP="HYBRID", SURVIVAL="HYBRID" },
  ROGUE   = { ASSASSINATION="MELEE", COMBAT="MELEE", SUBTLETY="MELEE" },
}

local function IsTankSpec()
  local _, class = UnitClass("player")
  class = class and class:upper() or "UNKNOWN"
  local spec = CurrentSpec()
  if not spec then return false end
  if class=="DRUID"  and spec=="FERAL_TANK"  then return true end
  if class=="WARRIOR" and spec=="PROTECTION" then return true end
  if class=="PALADIN" and spec=="PROTECTION" then return true end
  return false
end

local function RolePhase(class, lvl)
  lvl = lvl or (UnitLevel("player") or 1)
  class = (class and class:upper()) or "UNKNOWN"
  local spec = CurrentSpec()

  local role
  if spec and ROLE_FOR_SPEC[class] and ROLE_FOR_SPEC[class][spec] then
    role = ROLE_FOR_SPEC[class][spec]
  else
    if class=="WARRIOR" or class=="PALADIN" or class=="ROGUE" then
      role = "MELEE"
    elseif class=="HUNTER" or class=="DRUID" or class=="SHAMAN" then
      role = "HYBRID"
    elseif class=="MAGE" or class=="PRIEST" or class=="WARLOCK" then
      role = "CASTER"
    else
      role = "GENERIC"
    end
  end

  local band
  if lvl < 20 then band = 1
  elseif lvl < 30 then band = 2
  else band = 3 end

  return role, band
end

local function GetClassWeights()
  local RT = MakersPath.WeightsRT
  if RT and RT.GetScoringWeights then
    return RT.GetScoringWeights()
  end

  local all = MakersPath.Weights or {}
  local _, class = UnitClass("player")
  class = class and class:upper() or "UNKNOWN"
  local lvl = UnitLevel("player") or 1

  local classTbl = all[class]
  if not classTbl then return nil end

  if lvl < 10 then
    if classTbl.BASE then
      return classTbl.BASE
    end
    for k, v in pairs(classTbl) do
      if k ~= "BASE" and type(v) == "table" then
        return v
      end
    end
    return nil
  end

  local spec = MakersPath.Spec.Get()
  if not spec or spec == "" then
    return classTbl.BASE or nil
  end

  local key = spec
  if class == "WARRIOR" and key == "PROT"     then key = "PROTECTION" end
  if class == "WARRIOR" and key == "FURYPROT" then key = "FURYPROT"   end

  local weights = classTbl[key]
  if weights then
    return weights
  end
  return classTbl.BASE or nil
end

local NormCache = {}

local function NormalizedFor(iid, statsRaw)
  if not iid then return NormalizeToMaker(statsRaw or {}) end
  local n = NormCache[iid]
  if n == nil then
    n = NormalizeToMaker(statsRaw or {})
    NormCache[iid] = n
  end
  return n
end

local ScoreCache = {}

function GearFinder:InvalidateScoreCache()
  ScoreCache = {}
  self._equippedScoreCache = {}
  self._summaryDirty = true
end

function GearFinder:InvalidateStatsCaches()
  StatsCache = {}
  NormCache = {}
  ScoreCache = {}
end

local function ScoreFromStats(statsRaw, iid)
  local weights = GetClassWeights()
  if not weights then return 0 end

  local skipDps = OnlyStatsWeapons()
  local ck = iid and (skipDps and -iid or iid)
  if ck then
    local cached = ScoreCache[ck]
    if cached ~= nil then return cached end
  end

  local mstats = NormalizedFor(iid, statsRaw)

  local total = 0
  for k, w in pairs(weights) do
    local v = mstats[k]
    if v and w and v > 0 and not (skipDps and k == "DAMAGE_PER_SECOND") then
      total = total + (v * w)
    end
  end

  if ck then ScoreCache[ck] = total end
  return total
end

local function LevelScaledCoeffs()
  local lvl = UnitLevel("player") or 1
  if lvl < 20 then
    return 0.020, 0.25
  elseif lvl < 40 then
    return 0.020, 0.40
  else
    return 0.020, 0.50
  end
end

local function StatsAreEmpty(stats)
  if not stats then return true end
  for _, v in pairs(stats) do
    if type(v) == "number" and v > 0 then
      return false
    end
  end
  return true
end

local function PickArmor(stats)
  if not stats then return 0 end
  local keys = { "RESISTANCE0_NAME", "ITEM_MOD_ARMOR_SHORT", "ITEM_MOD_ARMOR" }
  local best = 0
  for _, k in ipairs(keys) do
    local v = stats[k]
    if type(v) == "number" and v > best then
      best = v
    end
  end
  if best == 0 then
    for k, v in pairs(stats) do
      if type(v) == "number" and v > 0 and k and k:find("ARMOR", 1, true) then
        if v > best then best = v end
      end
    end
  end
  return best
end

local function PickDPS(stats)
  local keys = { "DPS", "DAMAGE_PER_SECOND", "ITEM_MOD_DAMAGE_PER_SECOND_SHORT" }
  local best = 0
  for _, k in ipairs(keys) do
    local v = stats and stats[k]
    if type(v) == "number" and v > best then best = v end
  end
  return best
end

local ArmorBias
local WeaponBias
local ProfessionBias
local GatherBias
local AugmentNeedHave

-- ==============================
-- Debug + scoring breakdown
-- ==============================
MakersPath.Config = MakersPath.Config or {}

local function _say(...)
  local parts = {}
  for i = 1, select("#", ...) do parts[#parts+1] = tostring(select(i, ...)) end
  local msg = table.concat(parts, " ")
  if DEFAULT_CHAT_FRAME then
    DEFAULT_CHAT_FRAME:AddMessage("|cff66ccff[Maker'sPath:GF]|r "..msg)
  else
    print("[Maker'sPath:GF] "..msg)
  end
end

-- Make DEBUG dynamic (no snapshot). Also expose globally for Filters.lua.
_G.DBG = function(...)
  if MakersPath and MakersPath.Config and MakersPath.Config.DEBUG_GF then
    _say(...)
  end
end
local DBG = _G.DBG

-- Slash: /mpdebug on|off|toggle
SLASH_MPDEBUG1 = "/mpdebug"
SlashCmdList["MPDEBUG"] = function(msg)
  msg = (msg or ""):lower():match("^%s*(%S*)") or ""
  if msg == "on" then
    MakersPath.SetDebugGF(true)
  elseif msg == "off" then
    MakersPath.SetDebugGF(false)
  else
    MakersPath.SetDebugGF(not MakersPath.GetDebugGF())
  end
  print("|cff66ccff[Maker'sPath]|r".. string.format(Ls("DEBUG_GF_STATUS"), tostring(MakersPath.GetDebugGF())))
end


local function _ArmorTokenForItemID(iid)
  return ArmorTokenForItemID(iid)
end

function ArmorBias(_)      return 0 end
function WeaponBias(_)     return 0 end
function ProfessionBias(_) return 0 end
function GatherBias(_)     return 0 end

local function ArmorCoefFor(class, slotName, lvl)
  local ARMOR_COEF = select(1, LevelScaledCoeffs())
  local major = (slotName == "ChestSlot" or slotName == "LegsSlot" or slotName == "HeadSlot" or slotName == "ShoulderSlot")
  if major then
    return ARMOR_COEF * 1.5
  end

  return ARMOR_COEF
end

local function StatFromStats(stats, key)
  return tonumber((stats and stats[key]) or 0) or 0
end

-- =================== Classic equip lines ===================
local EQUIP_RULES = {
  enUS = {
    { false, 0, { "when fighting" } },
    { "FERAL_AP", 1, { "attack power", "forms only" } },
    { "ITEM_MOD_RANGED_ATTACK_POWER", 1,   { "ranged attack power" } },
    { "ITEM_MOD_ATTACK_POWER",        1,   { "attack power" } },
    { "ITEM_MOD_CRIT_SPELL_RATING",   14,  { "critical strike", "spells" } },
    { "ITEM_MOD_CRIT_RATING",         14,  { "critical strike" } },
    { "ITEM_MOD_HIT_SPELL_RATING",    10,  { "chance to hit with spells" } },
    { "ITEM_MOD_HIT_RATING",          10,  { "chance to hit" } },
    { "ITEM_MOD_DODGE_RATING",        12,  { "chance to dodge" } },
    { "ITEM_MOD_PARRY_RATING",        20,  { "chance to parry" } },
    { "ITEM_MOD_BLOCK_RATING",        5,   { "chance to block" } },
    { "ITEM_MOD_BLOCK_VALUE",         1,   { "block value" } },
    { "ITEM_MOD_DEFENSE_SKILL_RATING", 1.5, { "increased defense" } },
    { "ITEM_MOD_MANA_REGENERATION",   1,   { "mana per 5" }, "per 5 sec" },
    { "SPELL_BOTH",                   1,   { "damage and healing done by magical spells" } },
    { "ITEM_MOD_SPELL_HEALING_DONE",  1,   { "healing done by spells" } },
  },
  deDE = {
    { false, 0, { "im kampf gegen" } },
    { "FERAL_AP", 1, { "angriffskraft", "gestalt" } },
    { "ITEM_MOD_RANGED_ATTACK_POWER", 1,   { "distanzangriffskraft" } },
    { "ITEM_MOD_ATTACK_POWER",        1,   { "angriffskraft" } },
    { "ITEM_MOD_CRIT_SPELL_RATING",   14,  { "kritischen treffer", "zauber" } },
    { "ITEM_MOD_CRIT_RATING",         14,  { "kritischen treffer" } },
    { "ITEM_MOD_HIT_SPELL_RATING",    10,  { "mit zaubern zu treffen" } },
    { "ITEM_MOD_HIT_RATING",          10,  { "trefferchance" } },
    { "ITEM_MOD_DODGE_RATING",        12,  { "auszuweichen" } },
    { "ITEM_MOD_PARRY_RATING",        20,  { "zu parieren" } },
    { "ITEM_MOD_BLOCK_RATING",        5,   { "schild zu blocken" } },
    { "ITEM_MOD_BLOCK_VALUE",         1,   { "blockwert" } },
    { "ITEM_MOD_DEFENSE_SKILL_RATING", 1.5, { "verteidigung +" } },
    { "ITEM_MOD_MANA_REGENERATION",   1,   { "mana wieder her" }, "alle 5 sek" },
    { "SPELL_BOTH",                   1,   { "schaden und heilung" } },
    { "ITEM_MOD_SPELL_HEALING_DONE",  1,   { "verursachte heilung" } },
  },
  esES = {
    { false, 0, { "al luchar contra" } },
    { "FERAL_AP", 1, { "poder de ataque", "forma" } },
    { "ITEM_MOD_RANGED_ATTACK_POWER", 1,   { "poder de ataque a distancia" } },
    { "ITEM_MOD_ATTACK_POWER",        1,   { "poder de ataque" } },
    { "ITEM_MOD_CRIT_SPELL_RATING",   14,  { "golpe crítico", "hechizos" } },
    { "ITEM_MOD_CRIT_RATING",         14,  { "golpe crítico" } },
    { "ITEM_MOD_HIT_SPELL_RATING",    10,  { "alcanzar el objetivo con hechizos" } },
    { "ITEM_MOD_HIT_RATING",          10,  { "alcanzar el objetivo" } },
    { "ITEM_MOD_DODGE_RATING",        12,  { "de esquivar" } },
    { "ITEM_MOD_PARRY_RATING",        20,  { "de parar" } },
    { "ITEM_MOD_BLOCK_RATING",        5,   { "bloquear ataques" } },
    { "ITEM_MOD_BLOCK_VALUE",         1,   { "valor de bloqueo" } },
    { "ITEM_MOD_DEFENSE_SKILL_RATING", 1.5, { "defensa aumentada" } },
    { "ITEM_MOD_MANA_REGENERATION",   1,   { "maná cada 5" }, "cada 5 s" },
    { "SPELL_BOTH",                   1,   { "el daño y la curación" } },
    { "ITEM_MOD_SPELL_HEALING_DONE",  1,   { "la curación de los hechizos" } },
  },
  frFR = {
    { false, 0, { "en combattant" } },
    { "FERAL_AP", 1, { "puissance d'attaque", "forme" } },
    { "ITEM_MOD_RANGED_ATTACK_POWER", 1,   { "attaques à distance" } },
    { "ITEM_MOD_ATTACK_POWER",        1,   { "puissance d'attaque" } },
    { "ITEM_MOD_CRIT_SPELL_RATING",   14,  { "coup critique", "sorts" } },
    { "ITEM_MOD_CRIT_RATING",         14,  { "coup critique" } },
    { "ITEM_MOD_HIT_SPELL_RATING",    10,  { "toucher avec des sorts" } },
    { "ITEM_MOD_HIT_RATING",          10,  { "chances de toucher" } },
    { "ITEM_MOD_DODGE_RATING",        12,  { "d'esquiver" } },
    { "ITEM_MOD_PARRY_RATING",        20,  { "de parer" } },
    { "ITEM_MOD_BLOCK_RATING",        5,   { "bloquer les attaques" } },
    { "ITEM_MOD_BLOCK_VALUE",         1,   { "score de blocage" } },
    { "ITEM_MOD_DEFENSE_SKILL_RATING", 1.5, { "défense augmentée" } },
    { "ITEM_MOD_MANA_REGENERATION",   1,   { "toutes les 5 secondes" }, "toutes les 5 secondes" },
    { "SPELL_BOTH",                   1,   { "dégâts et les soins" } },
    { "ITEM_MOD_SPELL_HEALING_DONE",  1,   { "soins prodigués" } },
  },
}
EQUIP_RULES.enGB = EQUIP_RULES.enUS
EQUIP_RULES.esMX = EQUIP_RULES.esES

local AP_KEYS = {
  "ITEM_MOD_ATTACK_POWER", "ITEM_MOD_ATTACK_POWER_SHORT",
  "ITEM_MOD_MELEE_ATTACK_POWER", "ITEM_MOD_MELEE_ATTACK_POWER_SHORT",
  "ITEM_MOD_RANGED_ATTACK_POWER", "ITEM_MOD_RANGED_ATTACK_POWER_SHORT",
}

local function MatchEquipRule(rules, line)
  for _, r in ipairs(rules) do
    local ok = true
    for _, kw in ipairs(r[3]) do
      if not line:find(kw, 1, true) then ok = false; break end
    end
    if ok then
      if not r[1] then return nil end
      local text = r[4] and line:gsub(r[4], "", 1) or line
      local num = text:match("(%d+[%.,]?%d*)")
      num = num and tonumber((num:gsub(",", ".")))
      if num and num > 0 then return r[1], num * r[2] end
      return nil
    end
  end
end

local function ParseEquipLines(link)
  local rules = EQUIP_RULES[GetLocale and GetLocale() or "enUS"]
  local prefix = _G.ITEM_SPELL_TRIGGER_ONEQUIP
  if not rules or not prefix or prefix == "" then return nil end
  MPGFTT:ClearLines()
  MPGFTT:SetOwner(UIParent, "ANCHOR_NONE")
  MPGFTT:SetHyperlink(link)
  local out
  for i = 2, MPGFTT:NumLines() do
    local fs = _G["MPGFTTTextLeft" .. i]
    local txt = fs and fs:GetText()
    if txt and txt:sub(1, #prefix) == prefix then
      local key, val = MatchEquipRule(rules, txt:sub(#prefix + 1):lower())
      if key then
        out = out or {}
        out[key] = (out[key] or 0) + val
      end
    end
  end
  return out
end

local function ApplyEquipLines(s, eq)
  if eq.ITEM_MOD_ATTACK_POWER or eq.ITEM_MOD_RANGED_ATTACK_POWER or eq.FERAL_AP then
    for _, k in ipairs(AP_KEYS) do s[k] = nil end
  end
  local function absent(...)
    for i = 1, select("#", ...) do
      if (tonumber(s[select(i, ...)]) or 0) > 0 then return false end
    end
    return true
  end
  for k, v in pairs(eq) do
    if k == "SPELL_BOTH" then
      if absent("ITEM_MOD_SPELL_DAMAGE_DONE", "ITEM_MOD_SPELL_DAMAGE_DONE_SHORT", "ITEM_MOD_SPELL_POWER", "ITEM_MOD_SPELL_POWER_SHORT") then
        s.ITEM_MOD_SPELL_DAMAGE_DONE = v
      end
      if absent("ITEM_MOD_SPELL_HEALING_DONE", "ITEM_MOD_SPELL_HEALING_DONE_SHORT") then
        s.ITEM_MOD_SPELL_HEALING_DONE = v
      end
    elseif k == "ITEM_MOD_SPELL_HEALING_DONE" then
      if absent("ITEM_MOD_SPELL_HEALING_DONE", "ITEM_MOD_SPELL_HEALING_DONE_SHORT") then s[k] = v end
    else
      s[k] = v
    end
  end
end

function GearFinder.StatsForLink(link)
  if not link then return {} end
  local s = {}
  for k, v in pairs(API.GetItemStats(link) or {}) do s[k] = v end
  local iid = tonumber(link:match("item:(%d+)"))
  local tip = iid and ParseTooltipStatsToTable(iid)
  if tip then
    for k, v in pairs(tip) do
      if s[k] == nil or s[k] == 0 then s[k] = v end
    end
  end
  if MakersPath.client and MakersPath.client.isEra then
    local eq = ParseEquipLines(link)
    if eq then ApplyEquipLines(s, eq) end
  end
  if tip and (tip.SPELL_DMG_HOLY or tip.SPELL_DMG_FIRE or tip.SPELL_DMG_NATURE
    or tip.SPELL_DMG_FROST or tip.SPELL_DMG_SHADOW or tip.SPELL_DMG_ARCANE) then
    s.ITEM_MOD_SPELL_DAMAGE_DONE = nil
    s.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = nil
    s.ITEM_MOD_SPELL_POWER = nil
    s.ITEM_MOD_SPELL_POWER_SHORT = nil
  end
  return NormalizeToMaker(s)
end

local function GetItemStatsTable(iid)
  if not iid then return nil end
  local cached = StatsCache[iid]
  if cached ~= nil then
    return cached or nil
  end

  local link = select(2, API.GetItemInfo(iid))
  if not link then
    if C_Item and C_Item.RequestLoadItemDataByID then
      C_Item.RequestLoadItemDataByID(iid)
    end
    return nil
  end

  local s = API.GetItemStats(link) or {}
  local tip = ParseTooltipStatsToTable(iid)
  local eq = MakersPath.client and MakersPath.client.isEra and ParseEquipLines(link) or nil

  if tip then
    for k, v in pairs(tip) do
      if s[k] == nil or s[k] == 0 then
        s[k] = v
      end
    end
    if eq then ApplyEquipLines(s, eq); eq = nil end
    if tip.SPELL_DMG_HOLY or tip.SPELL_DMG_FIRE or tip.SPELL_DMG_NATURE
      or tip.SPELL_DMG_FROST or tip.SPELL_DMG_SHADOW or tip.SPELL_DMG_ARCANE then
      s.ITEM_MOD_SPELL_DAMAGE_DONE = nil
      s.ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = nil
      s.ITEM_MOD_SPELL_POWER = nil
      s.ITEM_MOD_SPELL_POWER_SHORT = nil
    end
  end

  if eq then ApplyEquipLines(s, eq) end

  if StatsAreEmpty(s) then
    s = nil
  end
  StatsCache[iid] = s or false
  return s
end

local function EquippedStatForSlot(slotName, statKey)

  local function statOn(token)
    local slotId = GetInventorySlotInfo(token)
    if not slotId then return 0 end
    local link = GetInventoryItemLink("player", slotId)
    if not link then return 0 end
    local iid = API.GetItemInfoInstant(link)
    if not iid then return 0 end
    local s = GetItemStatsTable(iid)
    return StatFromStats(s, statKey)
  end

  if slotName=="Finger0Slot" or slotName=="Finger1Slot" then
    return math.max(statOn("Finger0Slot"), statOn("Finger1Slot"))
  elseif slotName=="Trinket0Slot" or slotName=="Trinket1Slot" then
    return math.max(statOn("Trinket0Slot"), statOn("Trinket1Slot"))
  else
    return statOn(slotName)
  end
end

local PRIMARY_LIST = {
  "ITEM_MOD_INTELLECT","ITEM_MOD_STAMINA","ITEM_MOD_SPIRIT",
  "ITEM_MOD_STRENGTH","ITEM_MOD_AGILITY",
  "ITEM_MOD_SPELL_POWER","ITEM_MOD_SPELL_HEALING_DONE",
  "ITEM_MOD_MANA_REGENERATION","ITEM_MOD_ATTACK_POWER",
  "ITEM_MOD_RANGED_ATTACK_POWER","ITEM_MOD_CRIT_RATING",
  "ITEM_MOD_CRIT_SPELL_RATING","ITEM_MOD_HIT_RATING","ITEM_MOD_HIT_SPELL_RATING",
}

local function StatRichnessBonus(stats, invType, class)
  if not stats then return 0 end
  local role, band = RolePhase(class)
  local mstats = NormalizeToMaker(stats or {})
  local primKeys = {
    "STRENGTH","AGILITY","STAMINA","INTELLECT","SPIRIT",
    "ATTACK_POWER","RANGED_ATTACK_POWER",
    "SPELL_DAMAGE_DONE","SPELL_HEALING_DONE","MANA_REGENERATION",
    "CRIT","CRIT_SPELL","HIT","HIT_SPELL",
  }
  local primCount, primSum = 0, 0
  for _,k in ipairs(primKeys) do
    local v = tonumber(mstats[k] or 0) or 0
    if v > 0 then primCount = primCount + 1; primSum = primSum + v end
  end

  local base = (primCount > 0) and (0.25 + 0.05 * primCount) or 0

  if role == "CASTER" then
    local intVal    = tonumber(mstats.INTELLECT or 0) or 0
    local spVal     = tonumber(mstats.SPELL_DAMAGE_DONE or mstats.SPELL_HEALING_DONE or 0) or 0
    local spiritVal = tonumber(mstats.SPIRIT or 0) or 0
    local hitVal    = tonumber(mstats.HIT_SPELL or 0) or 0
    local critVal   = tonumber(mstats.CRIT_SPELL or 0) or 0

    if band == 1 then
      base = base + (intVal + spiritVal) * 0.01
    elseif band == 2 then
      base = base + (intVal * 0.06) + (spiritVal * 0.05)
    else
      base = base + (intVal * 0.08) + (spVal * 0.07)
           + (spiritVal * 0.05) + (hitVal * 0.06) + (critVal * 0.05)
    end
  end

  return math.min(1.25, base)
end

local function ScoreItemWithBreakdown(iid, slotName, preKnownArmorTok, preKnownInvType)
  if not iid then
    return 0, false, { reason = "no-iid" }
  end

  local link = select(2, API.GetItemInfo(iid))
  if not link then
    if C_Item and C_Item.RequestLoadItemDataByID then
      C_Item.RequestLoadItemDataByID(iid)
    end
    return 0, true, { reason = "link-pending" }
  end

  local stats = GetItemStatsTable(iid)
  if not stats or StatsAreEmpty(stats) then
    return 0, true, { reason = "stats-pending" }
  end

  local baseStatsScore = ScoreFromStats(stats or {}, iid)

  local _, class = UnitClass("player")
  class = class or "UNKNOWN"
  local lvl = UnitLevel("player") or 1

  local armorVal = PickArmor(stats) or 0
  local dpsVal   = PickDPS(stats)   or 0

  local ARMOR_COEF, DPS_COEF = LevelScaledCoeffs()
  local armorAdd = 0
  local dpsAdd   = 0

  local invType  = preKnownInvType or select(9, API.GetItemInfo(iid)) or ""
  local armorTok = preKnownArmorTok or _ArmorTokenForItemID(iid)

  local statBonus = 0
  do
    local _, c = UnitClass("player")
    statBonus = StatRichnessBonus(stats, invType, c)
  end

  local entryShim = {
    itemID  = iid,
    invType = invType,
    armor   = armorTok,
  }
  local biasArmor, biasWeap, biasProf, biasGather = 0, 0, 0, 0

  local isWeaponish = invType
    and (invType:find("WEAPON")
      or invType:find("RANGED")
      or invType == "INVTYPE_HOLDABLE"
      or invType == "INVTYPE_SHIELD")

  if not (OnlyStatsWeapons() and isWeaponish) then
    biasArmor  = ArmorBias(entryShim)
    biasWeap   = WeaponBias(entryShim)
    biasProf   = ProfessionBias(entryShim)
    biasGather = GatherBias(entryShim)
  end

  local total = (baseStatsScore or 0) + armorAdd + dpsAdd + statBonus + biasArmor + biasWeap + biasProf + biasGather

  return total, false, {
    iid        = iid,
    base       = baseStatsScore or 0,
    armor      = armorVal or 0,
    armorAdd   = armorAdd or 0,
    dps        = dpsVal   or 0,
    dpsAdd     = dpsAdd   or 0,
    biasArmor  = biasArmor or 0,
    biasWeap   = biasWeap  or 0,
    biasProf   = biasProf  or 0,
    biasGather = biasGather or 0,
    invType    = invType,
    armorTok   = armorTok,
    slot       = slotName,
    statBonus  = statBonus or 0,
  }
end


-- ==============================
-- Armor / Weapon bias
-- ==============================
local ARMOR_ORDER = { CLOTH=1, LEATHER=2, MAIL=3, PLATE=4 }

local function EquippedArmorForSlot(slotName)
  local bestToken, bestOrder = nil, 0
  local function check(token)
    local slotID = GetInventorySlotInfo(token)
    if not slotID then return end
    local link = GetInventoryItemLink("player", slotID)
    if not link then return end
    local iid = API.GetItemInfoInstant(link)
    if not iid then return end

    local tok = ArmorTokenForItemID(iid)
    local ord = tok and ARMOR_ORDER[tok] or 0
    if ord > bestOrder then
      bestOrder, bestToken = ord, tok
    end
  end

  if slotName == "Finger0Slot" or slotName == "Finger1Slot" or slotName == "Trinket0Slot" or slotName == "Trinket1Slot" then
    return nil
  end

  check(slotName)
  return bestToken
end

local function ShouldSkipLighterArmor(slotName, candidateArmorTok, eqArmorTok, eqScore, candScore)
  if not candidateArmorTok or not eqArmorTok then return false end
  if not GetPrefNativeArmor() then return false end
  local major =
    (slotName == "ChestSlot" or
     slotName == "LegsSlot"  or
     slotName == "HeadSlot"  or
     slotName == "ShoulderSlot")

  if not major then
    return false
  end

  local candOrd = ARMOR_ORDER[candidateArmorTok] or 0
  local eqOrd   = ARMOR_ORDER[eqArmorTok] or 0
  if candOrd >= eqOrd then
    return false
  end

  local lvl = UnitLevel("player") or 1
  local THRESH
  if lvl < 20 then
    THRESH = 0.50
  elseif lvl < 40 then
    THRESH = 0.35
  else
    THRESH = 0.20
  end
  if (candScore or 0) >= (eqScore or 0) * 1.15 then
    return false
  end
  if (candScore or 0) > (eqScore or 0) and (eqScore or 0) < 0.6 then
    return false
  end

  return (candScore or 0) < (eqScore + THRESH)
end

function ArmorBias(entry)
  if not entry or not entry.armor then return 0 end
  if not GetPrefNativeArmor() then return 0 end

  local _, class = UnitClass("player")
  local lvl = UnitLevel("player") or 1
  local role, band = RolePhase(class, lvl)

  if role=="MELEE" then
    if band==1 then return (entry.armor=="MAIL" or entry.armor=="PLATE" or entry.armor=="LEATHER") and 1.0 or 0
    elseif band==2 then return (entry.armor=="MAIL" or entry.armor=="PLATE") and 1.0 or 0
    else return (entry.armor=="PLATE") and 1.0 or 0 end

  elseif role=="HYBRID" then
    if band==1 then return (entry.armor=="LEATHER" or entry.armor=="MAIL") and 1.0 or 0
    elseif band==2 then return (entry.armor=="MAIL") and 0.75 or 0
    else return (entry.armor=="MAIL") and 0.25 or 0 end

  elseif role=="CASTER" then
    if band==1 then return 0
    elseif band==2 then return (entry.armor=="CLOTH") and 0.5 or 0
    else return (entry.armor=="CLOTH") and 0.25 or 0 end
  end
  return 0
end

function WeaponBias(entry)
  if not entry or not entry.invType then return 0 end
  if not (entry.invType:find("WEAPON") or entry.invType:find("RANGED") or entry.invType=="INVTYPE_SHIELD" or entry.invType=="INVTYPE_HOLDABLE") then
    return 0
  end
  local _, class = UnitClass("player")
  local line = WeaponLineForItem(entry.itemID)

  if entry.invType == "INVTYPE_SHIELD" then
    if class=="WARRIOR" or class=="PALADIN" or class=="SHAMAN" then return 0.6 else return -999 end
  end
  if class=="ROGUE" then
    if line=="Daggers" then return 1.0 end
    if line=="One-Handed Swords" or line=="One-Handed Maces" or line=="One-Handed Axes" then return 0.4 end
    return 0
  elseif class=="WARRIOR" then
    if line=="Two-Handed Axes" or line=="Two-Handed Swords" or line=="Two-Handed Maces" then return 0.5 end
    if line=="One-Handed Swords" or line=="One-Handed Maces" or line=="One-Handed Axes" then return 0.3 end
    return 0
  elseif class=="PALADIN" then
    if line=="One-Handed Maces" or line=="Two-Handed Maces" then return 0.5 end
    if line=="One-Handed Swords" then return 0.3 end
    if line=="Two-Handed Swords" then return 0.2 end
    if line=="One-Handed Axes" or line=="Two-Handed Axes" then return 0.2 end
    return 0
  elseif class=="HUNTER" then
    if line=="Bows" or line=="Guns" or line=="Crossbows" then return 1.0 end
    return 0
  elseif class=="SHAMAN" then
    if line=="One-Handed Maces" or line=="One-Handed Axes" then return 0.5 end
    return 0
  elseif class=="DRUID" then
    if line=="Staves" then return 0.6 end
    return 0
  elseif class=="PRIEST" or class=="MAGE" or class=="WARLOCK" then
    if line=="Staves" then return 0.6 end
    if line=="Wands"  then return 0.4 end
    return 0
  end
  return 0
end


local function WeaponSkillAllows(entry)
  if not entry or not entry.itemID then return true end
  local invType = entry.invType or select(9, API.GetItemInfo(entry.itemID)) or ""
  if not (invType:find("WEAPON") or invType:find("RANGED")) then
    return true
  end
  local _, _, _, _, _, _, itemSubType = API.GetItemInfo(entry.itemID)
  if not itemSubType then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(entry.itemID) end
    return true
  end
  local me = UnitLevel("player") or 1
  local _, _, _, _, _, classID, subClassID = API.GetItemInfoInstant(entry.itemID)
  local W = C and C.WEAPON_SUB or {}
  local ranged = classID == (C and C.CLASS_WEAPON or 2) and (subClassID == W.BOWS or subClassID == W.GUNS
    or subClassID == W.CROSSBOWS or subClassID == W.THROWN)
  if me < 10 and not ranged then return true end
  if MakersPath and MakersPath.Util and MakersPath.Util.CanUseItemSubType then
    local ok = MakersPath.Util.CanUseItemSubType(itemSubType)
    if ok ~= nil then return ok end
  end
  return true
end

-- ==============================
-- Dual wield gating for offhand
-- ==============================
local function HasDualWield()
  if IsPlayerSpell then
    if IsPlayerSpell(674) then
      return true
    end
    return false
  end

  local _, classTag = UnitClass("player")
  local lvl = UnitLevel("player") or 1

  if classTag == "ROGUE" and lvl >= 10 then
    return true
  end
  if (classTag == "WARRIOR" or classTag == "HUNTER") and lvl >= 20 then
    return true
  end
  if classTag == "SHAMAN" and lvl >= 40 then
    return true
  end
  return false
end

local function IsEquippedTwoHander()
  local slotId = GetInventorySlotInfo("MainHandSlot")
  if not slotId then return false end
  local link = GetInventoryItemLink("player", slotId)
  if not link then return false end
  local _, _, _, _, _, _, _, _, invType = API.GetItemInfo(link)
  return invType == "INVTYPE_2HWEAPON"
end

local function CanUseAsOffhand(entry, slotName, assumeMainHandInvType)
  if slotName ~= "SecondaryHandSlot" then
    return true
  end
  if not entry or not entry.itemID then
    return true
  end

  local inv = entry.invType
  if not inv then
    inv = select(9, API.GetItemInfo(entry.itemID))
  end
  if not inv then
    return true
  end

  local mainHandInv = assumeMainHandInvType
  if mainHandInv == nil then
    mainHandInv = IsEquippedTwoHander() and "INVTYPE_2HWEAPON" or nil
  end
  if mainHandInv == "INVTYPE_2HWEAPON" then
    return false
  end

  if inv == "INVTYPE_SHIELD" or inv == "INVTYPE_HOLDABLE" then
    return true
  end

  if inv == "INVTYPE_WEAPON"
     or inv == "INVTYPE_WEAPONOFFHAND"
     or inv == "INVTYPE_WEAPONMAINHAND"
  then
    if not HasDualWield() then
      DBG("deny DualWield", entry.itemID or "nil")
      return false
    end
  end

  return true
end

-- ==============================
-- Slot mapping (includes Ammo)
-- ==============================
local SLOT_TO_INV = {
  HeadSlot          = { "INVTYPE_HEAD" },
  NeckSlot          = { "INVTYPE_NECK" },
  ShoulderSlot      = { "INVTYPE_SHOULDER" },
  BackSlot          = { "INVTYPE_CLOAK" },
  ChestSlot         = { "INVTYPE_CHEST","INVTYPE_ROBE" },
  WristSlot         = { "INVTYPE_WRIST" },
  HandsSlot         = { "INVTYPE_HAND" },
  WaistSlot         = { "INVTYPE_WAIST" },
  LegsSlot          = { "INVTYPE_LEGS" },
  FeetSlot          = { "INVTYPE_FEET" },
  Finger0Slot       = { "INVTYPE_FINGER" },
  Finger1Slot       = { "INVTYPE_FINGER" },
  Trinket0Slot      = { "INVTYPE_TRINKET" },
  Trinket1Slot      = { "INVTYPE_TRINKET" },
  MainHandSlot      = { "INVTYPE_WEAPON","INVTYPE_WEAPONMAINHAND","INVTYPE_2HWEAPON" },
  SecondaryHandSlot = { "INVTYPE_WEAPON","INVTYPE_WEAPONOFFHAND","INVTYPE_SHIELD","INVTYPE_HOLDABLE" },
  RangedSlot        = { "INVTYPE_RANGED","INVTYPE_RANGEDRIGHT","INVTYPE_RELIC","INVTYPE_THROWN" },
  AmmoSlot          = { "INVTYPE_AMMO" },
}

local function KeysForSlot(slotName) return SLOT_TO_INV[slotName] or {} end
local function InvTypeMatchesSlot(invType, slotName)
  local keys = KeysForSlot(slotName)
  for i=1,#keys do if keys[i]==invType then return true end end
  return false
end

-- ==============================
-- Candidates (runtime + static)
-- ==============================
MakersPath.CandidateGen = MakersPath.CandidateGen or 1

function MakersPath.BumpCandidateGen()
  MakersPath.CandidateGen = (MakersPath.CandidateGen or 1) + 1
end

local CandCache    = {}
local CandCacheGen = nil

local SLOT_CACHE_KEY = setmetatable({}, {
  __index = function(t, slotName)
    local keys = KeysForSlot(slotName)
    local sorted = {}
    for i = 1, #keys do sorted[i] = keys[i] end
    table.sort(sorted)
    local k = table.concat(sorted, "|")
    rawset(t, slotName, k)
    return k
  end
})

local function SourcePriority(src)
  src = tostring(src or ""):lower()
  if src == "trainer" then return 3 end
  if src == "vendor" then return 2 end
  if src == "undefined" then return 1 end
  if src == "crafted" then return 0 end
  return 0
end
local function IsInRecipeCatalog(itemID)
  if not itemID then return false end
  return MakersPath and MakersPath.CatalogItemIDs and MakersPath.CatalogItemIDs[itemID] == true
end
local function BuildCandidatesForSlot(slotName)
  local out = {}
  local byID = {}
  local db = GDB()

  local function addCandidate(row, invType)
    if not row then return end
    local id = row.itemID or row.id
    if not id then return end

    if not IsInRecipeCatalog(id) then
      return
    end

    row.invType  = row.invType or invType
    row.reqLevel = row.reqLevel or row.minLevel or 0
    row.source   = row.source or "undefined"
    row.armor    = row.armor or MakersPath.Util.ArmorTokenForItemID(id)

    if not IsCraftedLike(row) then return end
    AugmentNeedHave(row)

    local existing = byID[id]
    if not existing then
      byID[id] = row
      out[#out+1] = row
      return
    end

    local oldPri = SourcePriority(existing.source)
    local newPri = SourcePriority(row.source)

    if newPri > oldPri then
      for i = 1, #out do
        if out[i] == existing then
          out[i] = row
          break
        end
      end
      byID[id] = row
    end
  end

  for invType, list in pairs(db.items) do
    if InvTypeMatchesSlot(invType, slotName) and type(list)=="table" then
      for _, row in ipairs(list) do
        addCandidate(row, invType)
      end
    end
  end

  for invType, list in pairs(db.buckets) do
    if InvTypeMatchesSlot(invType, slotName) and type(list)=="table" then
      for _, e in ipairs(list) do
        local id = e.itemID
        if id then
          local rec = db.itemRecords[id]
          local cand = {
            itemID    = id,
            name      = rec and rec.name or nil,
            invType   = invType,
            reqLevel  = (rec and (rec.reqLevel or rec.minLevel)) or 0,
            reqSkill  = (rec and (rec.profId or rec.reqSkill)) or 0,
            armor     = rec and rec.armor or nil,
            source    = rec and rec.source or "undefined",
            isCrafted = rec and rec.isCrafted or nil,
          }
          addCandidate(cand, invType)
        end
      end
    end
  end

  local static = MakersPath and MakersPath.Static and MakersPath.Static.Craftables or {}
  for invType, list in pairs(static) do
    if InvTypeMatchesSlot(invType, slotName) and type(list)=="table" then
      for _, row in ipairs(list) do
        addCandidate(row, invType)
      end
    end
  end

  return out
end

local function CandidatesForSlot(slotName)
  local gen = MakersPath.CandidateGen or 1
  if CandCacheGen ~= gen then
    CandCache    = {}
    CandCacheGen = gen
  end

  local key = SLOT_CACHE_KEY[slotName]
  local hit = CandCache[key]
  if hit then return hit end

  local out = BuildCandidatesForSlot(slotName)
  CandCache[key] = out
  return out
end

function GearFinder:InvalidateCandidates()
  CandCache    = {}
  CandCacheGen = nil
end

-- ==============================
-- Count (status line)
-- ==============================
function GearFinder:GetIndexedCount()
  local n = 0
  local db = GDB().items
  for _, list in pairs(db) do
    if type(list) == "table" then n = n + #list end
  end
  local static = MakersPath and MakersPath.Static and MakersPath.Static.Craftables or {}
  for _, list in pairs(static) do
    if type(list) == "table" then n = n + #list end
  end
  return n
end

-- ==============================
-- “Best next” window (cap)
-- ==============================
local function FutureCap()
  return (MakersPath and MakersPath.FutureWindow) or 1
end

local function RealRequiredLevel(entry)
  if not entry then return 0 end
  local iid = entry.itemID
  local fallbackReq = tonumber(entry.reqLevel or entry.minLevel or 0) or 0

  if iid then
    local name, _, _, itemLevel, requiredLevel = API.GetItemInfo(iid)
    if type(requiredLevel) == "number" and requiredLevel > 0 then
      return requiredLevel
    end

    if C_Item and C_Item.RequestLoadItemDataByID then
      C_Item.RequestLoadItemDataByID(iid)
    end

    if not name then
      return 0
    end
  end

  local learned = tonumber(entry.reqSkillLevel or entry.learnedAt or entry.skill or 0) or 0
  if learned > 0 then
    return math.max(1, math.floor(learned / 10))
  end

  if fallbackReq > 0 and iid then
    local _, _, _, itemLevel = API.GetItemInfo(iid)
    if type(itemLevel) == "number" and itemLevel > 0 then
      if fallbackReq > itemLevel then
        return 0
      end
    end
  end

  return fallbackReq
end
MakersPath.RealRequiredLevel = RealRequiredLevel

local function withinCap(entry)
  local me  = UnitLevel("player") or 1
  local cap = FutureCap()
  local req = RealRequiredLevel(entry)
  if req <= 0 then return true end
  return req <= (me + cap)
end

local function LevelBias(entry)
  if not entry then return 0 end
  local me  = UnitLevel("player") or 1
  local cap = FutureCap()
  local req = RealRequiredLevel(entry)

  if req <= 0 then return 0 end
  local maxReq = me + cap
  if req > maxReq then return 0 end
  local t = (req - me) / math.max(1, cap)
  if t < 0 then t = 0 end
  local BIAS_MAX = 0.5
  return t * BIAS_MAX
end


-- ==============================
-- Value gate: skip cosmetic/statless pieces
-- ==============================
local PRIMARY_KEYS = {
  ITEM_MOD_STRENGTH=true, ITEM_MOD_AGILITY=true, ITEM_MOD_INTELLECT=true, ITEM_MOD_STAMINA=true,
  ITEM_MOD_SPIRIT=true, ITEM_MOD_SPELL_POWER=true, ITEM_MOD_SPELL_HEALING_DONE=true,
  ITEM_MOD_MANA_REGENERATION=true, ITEM_MOD_ATTACK_POWER=true, ITEM_MOD_RANGED_ATTACK_POWER=true,
  ITEM_MOD_CRIT_RATING=true, ITEM_MOD_CRIT_SPELL_RATING=true, ITEM_MOD_HIT_RATING=true, ITEM_MOD_HIT_SPELL_RATING=true,
}

local function _ItemStats(iid)
  return GetItemStatsTable(iid)
end

local function HasAnyPrimaryStat(stats)
  local mstats = NormalizeToMaker(stats or {})
  local keys = {
    "STRENGTH","AGILITY","STAMINA","INTELLECT","SPIRIT",
    "ATTACK_POWER","RANGED_ATTACK_POWER",
    "SPELL_DAMAGE_DONE","SPELL_HEALING_DONE",
    "MANA_REGENERATION","CRIT","CRIT_SPELL","HIT","HIT_SPELL",
  }
  for _,k in ipairs(keys) do
    if (tonumber(mstats[k] or 0) or 0) > 0 then
      return true
    end
  end
  return false
end

local function HasValueForSlot(slotName, iid)
  if not iid then return false end
  if slotName == "AmmoSlot" then return true end

  local stats = _ItemStats(iid)
  if not stats then return true end

  local armor = PickArmor(stats)
  local dps   = PickDPS(stats)
  local any   = HasAnyPrimaryStat(stats)

  if slotName == "MainHandSlot" then
    return (tonumber(dps) or 0) > 0
  end

  if slotName == "RangedSlot" then
    return (tonumber(dps) or 0) > 0
  end

  if slotName == "SecondaryHandSlot" then
    local inv = select(9, API.GetItemInfo(iid)) or ""
    if inv:find("WEAPON") or inv:find("RANGED") then
      return (tonumber(dps) or 0) > 0
    else
      return (tonumber(armor) or 0) > 0 or any
    end
  end

  if slotName == "NeckSlot"
     or slotName == "Finger0Slot"
     or slotName == "Finger1Slot"
     or slotName == "Trinket0Slot"
     or slotName == "Trinket1Slot" then
    return any
  end
  return (tonumber(armor) or 0) > 0 or any
end


-- ==============================
-- Equipped score (per-slot; handles ring/trinket pairs)
-- ==============================
local PAIRED_SLOTS = {
  Finger0Slot  = { "Finger0Slot",  "Finger1Slot"  },
  Finger1Slot  = { "Finger0Slot",  "Finger1Slot"  },
  Trinket0Slot = { "Trinket0Slot", "Trinket1Slot" },
  Trinket1Slot = { "Trinket0Slot", "Trinket1Slot" },
}

local function GetEquippedScore(slotName)
  local cache = GearFinder._equippedScoreCache or {}
  GearFinder._equippedScoreCache = cache
  if cache[slotName] then
    local c = cache[slotName]
    return c.score, c.ids, c.pending, c.dbg, c.bestScore
  end

  local equippedIDs, pending = {}, false
  local dbglist = {}
  local worn = {}

  local tokens = PAIRED_SLOTS[slotName]
  local slotCount = tokens and #tokens or 1

  local function pushByToken(token)
    local slotId = GetInventorySlotInfo(token)
    if not slotId then return end
    local link = GetInventoryItemLink("player", slotId)
    if not link then return end
    local iid = API.GetItemInfoInstant(link)
    if not iid then return end
    equippedIDs[iid] = true
    worn[#worn+1] = iid
  end

  if tokens then
    for _, token in ipairs(tokens) do pushByToken(token) end
  else
    pushByToken(slotName)
  end

  local scores = {}
  for _, iid in ipairs(worn) do
    local total, pend, breakdown = ScoreItemWithBreakdown(iid, slotName)
    if pend then
      pending = true
      GearFinder._pendingItems[iid] = true
    end
    dbglist[#dbglist+1] = { kind="equipped", total = total, br = breakdown }
    scores[#scores+1] = total or 0
  end

  local bestScore = 0
  for _, s in ipairs(scores) do
    if s > bestScore then bestScore = s end
  end

  local threshold
  if #scores < slotCount then
    threshold = 0
  else
    threshold = scores[1] or 0
    for _, s in ipairs(scores) do
      if s < threshold then threshold = s end
    end
  end

  cache[slotName] = {
    score     = threshold,
    ids       = equippedIDs,
    pending   = pending,
    dbg       = dbglist,
    bestScore = bestScore,
  }
  return threshold, equippedIDs, pending, dbglist, bestScore
end

-- ==============================
-- Tiebreaker
-- ==============================
local function betterTiebreak(a, b)
  local ra = tonumber(a.reqLevel or a.minLevel or 0) or 0
  local rb = tonumber(b.reqLevel or b.minLevel or 0) or 0
  if ra ~= rb then return ra < rb end

  local invA = a.invType or select(9, API.GetItemInfo(a.itemID)) or ""
  local invB = b.invType or select(9, API.GetItemInfo(b.itemID)) or ""
  local wepA = invA:find("WEAPON") or invA:find("RANGED") or invA=="INVTYPE_HOLDABLE" or invA=="INVTYPE_SHIELD"
  local wepB = invB:find("WEAPON") or invB:find("RANGED") or invB=="INVTYPE_HOLDABLE" or invB=="INVTYPE_SHIELD"

  if not (OnlyStatsWeapons() and (wepA or wepB)) then
    local ba = ArmorBias(a)
    local bb = ArmorBias(b)
    if ba ~= bb then return ba > bb end
  end

  local na = (a.name and 1 or 0)
  local nb = (b.name and 1 or 0)
  if na ~= nb then return na > nb end

  return (a.itemID or 0) < (b.itemID or 0)
end

local function CraftSourceMakesSense(entry)
  if not entry then return false end
  if entry.source == "crafted" or entry.isCrafted then
    return true
  end
  local pid = tonumber(entry.reqSkill or entry.profId or 0) or 0
  if pid > 0 then
    return true
  end

  local inv = entry.invType or select(9, API.GetItemInfo(entry.itemID)) or ""
  if inv == "" then
    if C_Item and C_Item.RequestLoadItemDataByID then C_Item.RequestLoadItemDataByID(entry.itemID) end
    return true
  end

  if inv:find("WEAPON") or inv:find("RANGED") or inv=="INVTYPE_SHIELD" or inv=="INVTYPE_HOLDABLE" or inv=="INVTYPE_RELIC" then
    return true
  end
  return true
end

function ProfessionBias(entry)
  local pmap = ProfMap()
  local pid  = tonumber(entry.reqSkill or entry.profId or 0) or 0
  if pid == 0 then return 0 end

  local skillLine = ResolveSkillLineId(pid)
  local profSpell = SKILLLINE_TO_SPELL[skillLine]
  if profSpell and pmap[profSpell] ~= nil then
    return 0.5
  end
  return 0
end

function GatherBias(entry)
  local pmap = ProfMap()
  local has = function(spellID) return pmap[spellID] ~= nil end
  local T = {
    LW   = 2108, SKIN = 8613, JC = 25229,
    ALC  = 2259, HERB = 2366,
    BS   = 2018, ENG  = 4036, MINE = 2575,
  }
  local pid = tonumber(entry.reqSkill or entry.profId or 0) or 0
  if pid == 165 and has(T.SKIN)        then return 0.2 end
  if pid == 171 and has(T.HERB)        then return 0.2 end
  if (pid == 164 or pid == 202) and has(T.MINE) then return 0.2 end
  return 0
end

local SKILLLINE_TO_SPELL = {
  [164] = 2018,  -- Blacksmithing
  [165] = 2108,  -- Leatherworking
  [171] = 2259,  -- Alchemy
  [197] = 3908,  -- Tailoring
  [202] = 4036,  -- Engineering
  [333] = 7411,  -- Enchanting
  [755] = 25229, -- Jewelcrafting
  -- gather/secondary
  [186] = 2575,  -- Mining
  [182] = 2366,  -- Herbalism
  [393] = 8613,  -- Skinning
  [185] = 2550,  -- Cooking
  [356] = 7620,  -- Fishing
  [129] = 3273,  -- First Aid
}
local SPELL_TO_SKILLLINE = {}
for k,v in pairs(SKILLLINE_TO_SPELL) do SPELL_TO_SKILLLINE[v] = k end

local function ResolveSkillLineId(id)
  id = tonumber(id or 0) or 0
  if SKILLLINE_TO_SPELL[id] then return id end
  if SPELL_TO_SKILLLINE[id] then return SPELL_TO_SKILLLINE[id] end
  return 0
end

local function CurrentRankFor(profIdOrSpell)
  local raw = tonumber(profIdOrSpell or 0) or 0

  local function rankFromMap(map, id)
    if not map then return 0 end
    id = tonumber(id or 0) or 0
    local r = map[id]
    if r then
      return tonumber(r) or 0
    end

    local spellFromSkill = SKILLLINE_TO_SPELL and SKILLLINE_TO_SPELL[id]
    if spellFromSkill and map[spellFromSkill] then
      return tonumber(map[spellFromSkill]) or 0
    end
    local skillFromSpell = SPELL_TO_SKILLLINE and SPELL_TO_SKILLLINE[id]
    if skillFromSpell and SKILLLINE_TO_SPELL and SKILLLINE_TO_SPELL[skillFromSpell] then
      local spellAgain = SKILLLINE_TO_SPELL[skillFromSpell]
      if map[spellAgain] then
        return tonumber(map[spellAgain]) or 0
      end
    end

    return 0
  end

  local pmap = ProfMap()
  local have = rankFromMap(pmap, raw)

  MakersPathDB         = MakersPathDB or {}
  MakersPathDB.chars   = MakersPathDB.chars or {}
  local bestAltRank    = 0

  for _, rec in pairs(MakersPathDB.chars) do
    local r = rankFromMap(rec and rec.profs, raw)
    if r > bestAltRank then
      bestAltRank = r
    end
  end
  if bestAltRank > have then
    return bestAltRank
  end

  return have
end

function AugmentNeedHave(entry)
  if not entry then return end

  local pid  = tonumber(entry.profId or entry.reqSkill or 0) or 0
  local need = tonumber(entry.reqSkillLevel or entry.skillReq or entry.learnedAt or 0) or 0

  if pid > 0 then
    local skillLine = ResolveSkillLineId(pid)
    local profSpellId

    if skillLine ~= 0 then
      profSpellId = SKILLLINE_TO_SPELL[skillLine]
    else
      profSpellId = pid
    end

    local haveRank = CurrentRankFor(pid) or 0

    local pmap    = ProfMap()
    local hasProf = (profSpellId ~= nil and pmap[profSpellId] ~= nil) or false

    entry.__profSkillLine = (skillLine ~= 0) and skillLine or nil
    entry.__profSpellID   = profSpellId
    entry.__profId        = entry.__profSkillLine
    entry.__needRank      = need
    entry.__haveRank      = haveRank
    entry.__hasProfession = hasProf
  else
    entry.__profSkillLine = nil
    entry.__profSpellID   = nil
    entry.__profId        = nil
    entry.__needRank      = nil
    entry.__haveRank      = 0
    entry.__hasProfession = false
  end
end

SLASH_MPAUGTEST1 = "/mpaugtest"
SlashCmdList["MPAUGTEST"] = function(msg)
  local itemID, profId, need = msg:match("^(%d+)%s+(%d+)%s+(%d+)")
  if not itemID then
    print("|cff66ccff[Maker's Path]|r Usage: /mpaugtest <itemID> <profIdOrSkillLine> <needRank>")
    return
  end

  itemID = tonumber(itemID)
  profId = tonumber(profId)
  need   = tonumber(need)

  local e = {
    itemID        = itemID,
    profId        = profId,
    reqSkillLevel = need,
  }

  AugmentNeedHave(e)

  local spellName = (e.__profSpellID and API.GetSpellInfo(e.__profSpellID)) or "?"
  print(string.format(
    "|cff66ccff[Maker's Path]|r item=%d prof=%s (%d) need=%d have=%d hasProf=%s",
    itemID,
    spellName,
    e.__profSkillLine or 0,
    e.__needRank or 0,
    e.__haveRank or 0,
    tostring(e.__hasProfession)
  ))
end

-- ==============================
-- Best-next selection
-- ==============================
local ALT_MAX_COUNT = 3
local ALT_MIN_RELATIVE = 0.80
local EPS = 0.01

local function EquippedMinReqLevel(equippedIDs)
  if not equippedIDs then return 0 end
  local minReq = nil
  for iid in pairs(equippedIDs) do
    if iid then
      local _, _, _, _, reqLevel = API.GetItemInfo(iid)
      if type(reqLevel) == "number" and reqLevel > 0 then
        if not minReq or reqLevel < minReq then
          minReq = reqLevel
        end
      end
    end
  end
  return minReq or 0
end

local _rescanQueued = false
local function QueueGearFinderRescan(delay)
  if _rescanQueued then return end
  _rescanQueued = true
  C_Timer.After(delay or 0.25, function()
    _rescanQueued = false
    local f = _G.MakersPathFrame
    if MakersPath and MakersPath.GearFinderScan then
      MakersPath.GearFinderScan()
    end
    if f and f:IsShown() and RefreshList then
      RefreshList()
    end
  end)
end

function GearFinder:GetBestCraftable(slotName, excludeIDs, opts)
  opts = opts or {}
  local eqScore, equippedIDs, eqPending = GetEquippedScore(slotName)
  local eqReqLevel = EquippedMinReqLevel(equippedIDs)
  local cs = CandidatesForSlot(slotName)
  local eqArmorTok = EquippedArmorForSlot(slotName)
  for i = 1, math.min(20, #cs) do
    if cs[i].itemID then
      API.GetItemInfo(cs[i].itemID)
    end
  end

  if eqPending then
    if self._equippedScoreCache then
      self._equippedScoreCache[slotName] = nil
    end
    QueueGearFinderRescan(0.15)
    return nil, 0, eqScore or 0, nil
  end

  local diag = {
    total=0, inv_match=0, craftedlike=0, notbogus=0, prof=0, value=0, cap=0,
    filters_ok=0, pending=0, equippedskip=0, lighterarmor=0,
  }

  local strictCandidates = {}
  local futureCandidates = {}

  local function consider_entry(entry, wantStrictUpgrade, bucket)
    diag.total = diag.total + 1
    AugmentNeedHave(entry)

    if not entry.invType or not InvTypeMatchesSlot(entry.invType, slotName) then
      local equipLoc = select(9, API.GetItemInfo(entry.itemID))
      if equipLoc then
        entry.invType = entry.invType or equipLoc
      end
      if not (entry.invType and InvTypeMatchesSlot(entry.invType, slotName)) then
        return nil
      end
    end
    diag.inv_match = diag.inv_match + 1

    if not IsCraftedLike(entry) then return nil else diag.craftedlike = diag.craftedlike + 1 end
    if GetTrainerOnly() then
      local src = tostring(entry.source or ""):lower()
      if src ~= "trainer" then
        return nil
      end
      DBG("TRAINER PASS", slotName, entry.itemID, entry.name or "?", src)
    end
    if LooksBogus(entry) then return nil else diag.notbogus = diag.notbogus + 1 end
    if IsProfessionRestrictedItem(entry) then return nil end
    if IsProfessionAcquisitionRestricted(entry) then return nil end
    if not WeaponSkillAllows(entry) then return nil else diag.prof = diag.prof + 1 end
    if opts.invTypeFilter and not opts.invTypeFilter[entry.invType] then return nil end
    if not CanUseAsOffhand(entry, slotName, opts.assumeMainHandInvType) then return nil end
    if equippedIDs and equippedIDs[entry.itemID] then diag.equippedskip = diag.equippedskip + 1; return nil end
    if excludeIDs and excludeIDs[entry.itemID] then return nil end
    if not HasValueForSlot(slotName, entry.itemID) then return nil else diag.value = diag.value + 1 end
    if not withinCap(entry) then return nil else diag.cap = diag.cap + 1 end

    if not entry.armor then
      entry.armor = ArmorTokenForItemID(entry.itemID)
    end

    local total, pend, br = ScoreItemWithBreakdown(entry.itemID, slotName, entry.armor, entry.invType)
    if pend then
      GearFinder._pendingItems[entry.itemID] = true
      diag.pending = diag.pending + 1
      if not _pendingKick[slotName] then
        _pendingKick[slotName] = true
        C_Timer.After(0.25, function()
          _pendingKick[slotName] = nil
          QueueGearFinderRescan(0.01)
        end)
      end
      return nil
    end
    local lvlBonus = LevelBias(entry)
    if lvlBonus ~= 0 then
      total = total + lvlBonus
      if br then br.levelAdd = lvlBonus end
    end
    if eqArmorTok and entry.armor then
      if ShouldSkipLighterArmor(slotName, entry.armor, eqArmorTok, eqScore or 0, total or 0) then
        diag.lighterarmor = diag.lighterarmor + 1
        return nil
      end
    end

    do
      local _, class = UnitClass("player")
      if class == "MAGE" or class == "PRIEST" or class == "WARLOCK" then
        local inv = entry.invType or ""
        if IsArmorish(inv) then
          local candStats = GetItemStatsTable(entry.itemID)
          if candStats then
            local lvl = UnitLevel("player") or 1
            local hasPrim = casterHasPrimaries(candStats)
            local isJewelry = (inv == "INVTYPE_NECK" or inv == "INVTYPE_FINGER" or inv == "INVTYPE_TRINKET")
            local isCloak = (inv == "INVTYPE_CLOAK")

            if isJewelry and not hasPrim then
              return nil
            end
            if isCloak and lvl >= 20 and not hasPrim then
              return nil
            end

            if lvl >= 12 then
              local candINT = tonumber(candStats.ITEM_MOD_INTELLECT or 0) or 0
              local eqINT = EquippedStatForSlot(slotName, "ITEM_MOD_INTELLECT") or 0
              if candINT < eqINT then
                local candSP = math.max(
                  tonumber(candStats.ITEM_MOD_SPELL_POWER or 0) or 0,
                  tonumber(candStats.ITEM_MOD_SPELL_HEALING_DONE or 0) or 0,
                  tonumber(candStats.ITEM_MOD_SPELL_DAMAGE_DONE or 0) or 0
                )
                local candHitS = tonumber(candStats.ITEM_MOD_HIT_SPELL_RATING or 0) or 0
                local candCritS = tonumber(candStats.ITEM_MOD_CRIT_SPELL_RATING or 0) or 0

                local intLoss = (eqINT - candINT)
                local paid = (candSP * 0.67) + (candHitS * 1.0) + (candCritS * 0.83)
                local threshold = (lvl < 40) and intLoss or (intLoss * 0.85)

                if paid < threshold then
                  return nil
                end
              end
            end
          end
        end
      end
    end

    if (not GetIgnoreFilters()) and Filters and Filters.IsAllowed then
      if not Filters:IsAllowed(entry) then
        return nil
      end
    end
    diag.filters_ok = diag.filters_ok + 1

    if wantStrictUpgrade then
      local eq = eqScore or 0
      local cand = total or 0
      if cand <= eq + EPS then
        return nil
      end
    end

    entry.__dbg = { kind = "candidate", total = total, br = br }
    if bucket then
      bucket[#bucket + 1] = { entry = entry, score = total }
    end
    return total
  end

  local function buildAlts(bucket, bestEntry, bestScore, eqScore)
    if not bestEntry or not bestScore or bestScore <= 0 then return nil end
    if not bucket or #bucket == 0 then return nil end
    table.sort(bucket, function(a, b)
      return (a.score or 0) > (b.score or 0)
    end)

    local out = {}
    local eq = eqScore or 0
    for _, rec in ipairs(bucket) do
      if rec.entry ~= bestEntry then
        local s = rec.score or 0
        if s > eq + EPS and s >= bestScore * ALT_MIN_RELATIVE then
          out[#out + 1] = rec.entry
          if #out >= ALT_MAX_COUNT then
            break
          end
        end
      end
    end
    if #out == 0 then return nil end
    return out
  end

  local best, bestScore
  for _, entry in ipairs(cs) do
    local s = consider_entry(entry, true, strictCandidates)
    if s and (not bestScore or s > bestScore or (s == bestScore and betterTiebreak(entry, best))) then
      best, bestScore = entry, s
    end
  end

  local futureBest, futureBestScore
  for _, entry in ipairs(cs) do
    local s = consider_entry(entry, false, futureCandidates)
    if s and (not futureBestScore or s > futureBestScore or (s == futureBestScore and betterTiebreak(entry, futureBest))) then
      futureBest, futureBestScore = entry, s
    end
  end

  DBG("GF["..slotName.."] diag:",
    "tot="..diag.total,
    "inv="..diag.inv_match,
    "crafted="..diag.craftedlike,
    "okbogus="..diag.notbogus,
    "prof="..diag.prof,
    "value="..diag.value,
    "cap="..diag.cap,
    "pend="..diag.pending,
    "lighter="..diag.lighterarmor,
    "eqskip="..diag.equippedskip,
    "filtOK="..diag.filters_ok
  )
  if best and futureBest then
    local playerLevel = UnitLevel("player") or 1
    local futureReq = tonumber(futureBest.reqLevel or futureBest.minLevel or 0) or 0

    if futureReq > playerLevel
      and futureReq <= (playerLevel + 1)
      and (futureBestScore or 0) > (bestScore or 0) then
      local alts = buildAlts(futureCandidates, futureBest, futureBestScore or 0, eqScore or 0)
      return futureBest, futureBestScore or 0, eqScore or 0, alts
    end

    local alts = buildAlts(strictCandidates, best, bestScore or 0, eqScore or 0)
    return best, bestScore or 0, eqScore or 0, alts
  end

  if best then
    local alts = buildAlts(strictCandidates, best, bestScore or 0, eqScore or 0)
    return best, bestScore or 0, eqScore or 0, alts
  end

  if futureBest and (futureBestScore or 0) > (eqScore or 0) + EPS then
    local alts = buildAlts(futureCandidates, futureBest, futureBestScore or 0, eqScore or 0)
    return futureBest, futureBestScore or 0, eqScore or 0, alts
  end

  return nil, 0, eqScore or 0, nil
end

GearFinder._summaryWorker = GearFinder._summaryWorker or nil
GearFinder._buildToken = 0
GearFinder._isBuildingSummary = false

-- ==============================
-- Input signature
-- Everything a summary depends on that can change without the user touching
-- a setting. Settings and stat weights call MarkDirty() themselves.
-- If the signature matches the one a summary was built with, that summary is
-- still valid and does not need rebuilding (also across /reload).
-- ==============================
function GearFinder:InputSignature()
  local parts = {}
  local function add(v) parts[#parts+1] = tostring(v) end

  add(CurrentCharKey())
  add(UnitLevel("player") or 0)

  for invSlot = 1, 19 do
    add(GetInventoryItemID("player", invSlot) or 0)
  end

  local profs = MakersPath.Util and MakersPath.Util.CurrentProfMap and MakersPath.Util.CurrentProfMap() or {}
  local pk = {}
  for spellID, rank in pairs(profs) do pk[#pk+1] = tostring(spellID) .. "=" .. tostring(rank) end
  table.sort(pk)
  add(table.concat(pk, ","))

  -- Only which weapon types are known matters, not the skill level.
  local wk = {}
  local byId = MakersPath.Util and MakersPath.Util.CurrentWeaponSubIds and MakersPath.Util.CurrentWeaponSubIds() or {}
  for subId in pairs(byId) do wk[#wk+1] = tostring(subId) end
  table.sort(wk)
  add(table.concat(wk, ","))

  add(self:GetIndexedCount())

  local nSpells = 0
  for _ in pairs(GetKnownSpellNames() or {}) do nSpells = nSpells + 1 end
  add(nSpells)

  add(FutureCap())
  add(GetTrainerOnly() and 1 or 0)
  add(GetIgnoreFilters() and 1 or 0)
  add(GetPrefNativeArmor() and 1 or 0)
  add(CurrentSpec() or "")

  return table.concat(parts, "|")
end

-- The saved copy can't be trusted after MarkDirty(); drop its signature so
-- it is never restored, but keep the rows for the alt (profile) view.
function GearFinder:_MarkSavedStale()
  local rec = MakersPathDB and MakersPathDB.chars and MakersPathDB.chars[CurrentCharKey()]
  if rec and rec.gearSummary then rec.gearSummary.sig = nil end
end

-- ==============================
-- Summary for UI
-- ==============================
local function SaveSummaryForCurrentChar(rows, sig)
  if not MakersPath then return end

  MakersPathDB = MakersPathDB or {}
  MakersPathDB.chars = MakersPathDB.chars or {}

  local key = (MakersPath.Util and MakersPath.Util.CurrentCharKey)
    and MakersPath.Util.CurrentCharKey()
    or ((UnitName("player") or "?") .. "-" .. (GetRealmName() or "?"))

  local rec = MakersPathDB.chars[key] or {}
  local _, class = UnitClass("player")

  rec.class = class or rec.class
  rec.level = UnitLevel("player") or rec.level

  rec.gearSummary = {
    version = 1,
    time    = time and time() or nil,
    sig     = sig,   -- nil = incomplete or stale, never restored
    slots   = {},
  }

  for _, row in ipairs(rows or {}) do
    local best = row.best
    local slot = row.slot
    if slot then
      local entry = {
        slot          = slot,
        itemID        = best and best.itemID or nil,
        invType       = best and best.invType or nil,
        reqLevel      = best and (best.reqLevel or best.minLevel) or nil,
        reqSkill      = best and (best.reqSkill or best.profId) or nil,
        reqSkillLevel = best and (best.reqSkillLevel or best.skillReq or best.learnedAt) or nil,
        bestScore     = row.bestScore or 0,
        eqScore       = row.eqScore or 0,
        __profId      = best and best.__profId or nil,
        __needRank    = best and best.__needRank or nil,
        __haveRank    = best and best.__haveRank or nil,
      }

      if row.alts and #row.alts > 0 then
        entry.alts = {}
        for _, alt in ipairs(row.alts) do
          if alt and alt.itemID then
            table.insert(entry.alts, {
              itemID        = alt.itemID,
              invType       = alt.invType,
              reqLevel      = alt.reqLevel or alt.minLevel,
              reqSkill      = alt.reqSkill or alt.profId,
              reqSkillLevel = alt.reqSkillLevel or alt.skillReq or alt.learnedAt,
              score         = alt.score or (alt.__dbg and alt.__dbg.total) or 0,
              __profId      = alt.__profId,
              __needRank    = alt.__needRank,
              __haveRank    = alt.__haveRank,
            })
          end
        end
      end

      rec.gearSummary.slots[slot] = entry
    end
  end

  MakersPathDB.chars[key] = rec
end

local function MakeSummaryRow(slotName, best, bestScore, eqScore, alts)
  local pct = 0
  if bestScore and bestScore > 0 then
    pct = math.max(0, math.min(1, (eqScore or 0) / bestScore))
  end
  if best then
    best.eqScore = eqScore
  end

  return {
    slot      = slotName,
    best      = best,
    bestScore = bestScore or 0,
    eqScore   = eqScore or 0,
    progress  = pct,
    alts      = alts,
  }
end

-- =====================================================================
-- Uniqueness
-- =====================================================================
local uniqueCache = {}
local uniqueScanner

local function IsUniqueEquipped(itemID)
  if not itemID then return false end
  local cached = uniqueCache[itemID]
  if cached ~= nil then return cached end

  -- Don't cache a verdict from an unloaded tooltip.
  if not API.GetItemInfo(itemID) then return false end

  if not uniqueScanner then
    uniqueScanner = CreateFrame("GameTooltip", "MakersPathUniqueScanner", nil, "GameTooltipTemplate")
    uniqueScanner:SetOwner(UIParent, "ANCHOR_NONE")
  end

  uniqueScanner:ClearLines()
  uniqueScanner:SetHyperlink("item:" .. itemID)

  local result = false
  local needles = { ITEM_UNIQUE, ITEM_UNIQUE_EQUIPPABLE }
  for i = 2, math.min(uniqueScanner:NumLines(), 6) do
    local fs = _G["MakersPathUniqueScannerTextLeft" .. i]
    local text = fs and fs:GetText()
    if text then
      for _, needle in ipairs(needles) do
        if needle and needle ~= "" and text:find(needle, 1, true) then
          result = true
          break
        end
      end
    end
    if result then break end
  end

  uniqueCache[itemID] = result
  return result
end

MakersPath.InvalidateUniqueCache = function() uniqueCache = {} end

-- =====================================================================
-- Paired slots (rings, trinkets)
-- =====================================================================
function GearFinder:SolvePair(slotA, slotB)
  local bestA, scoreA, eqA, altsA = self:GetBestCraftable(slotA)

  local exclude = nil
  if bestA and bestA.itemID and IsUniqueEquipped(bestA.itemID) then
    exclude = { [bestA.itemID] = true }
  end

  local bestB, scoreB, eqB, altsB = self:GetBestCraftable(slotB, exclude)
  return bestA, scoreA, eqA, altsA, bestB, scoreB, eqB, altsB
end

-- =====================================================================
-- Weapon set
-- =====================================================================
local FILTER_2H = { INVTYPE_2HWEAPON = true }
local FILTER_1H = { INVTYPE_WEAPON = true, INVTYPE_WEAPONMAINHAND = true }

local function EquippedInvTypeFor(token)
  local slotId = GetInventorySlotInfo(token)
  if not slotId then return nil end
  local link = GetInventoryItemLink("player", slotId)
  if not link then return nil end
  return select(9, API.GetItemInfo(link))
end

function GearFinder:SolveWeaponSet()
  local eqMH = select(1, GetEquippedScore("MainHandSlot")) or 0
  local eqOH = select(1, GetEquippedScore("SecondaryHandSlot")) or 0
  local mainHandIsTwoHander = (EquippedInvTypeFor("MainHandSlot") == "INVTYPE_2HWEAPON")

  local cand2H, score2H, _, alts2H = self:GetBestCraftable("MainHandSlot", nil, { invTypeFilter = FILTER_2H })
  local cand1H, score1H, _, alts1H = self:GetBestCraftable("MainHandSlot", nil, { invTypeFilter = FILTER_1H })

  local candOH, scoreOH, _, altsOH =
    self:GetBestCraftable("SecondaryHandSlot", nil, { assumeMainHandInvType = "INVTYPE_WEAPON" })

  score2H = cand2H and (score2H or 0) or nil
  score1H = cand1H and (score1H or 0) or nil
  scoreOH = candOH and (scoreOH or 0) or nil

  local keepableOH = mainHandIsTwoHander and 0 or eqOH

  local configs = {
    { total = eqMH + eqOH, mh = nil, oh = nil },
  }
  if score2H then
    configs[#configs+1] = { total = score2H, mh = cand2H, mhScore = score2H, mhAlts = alts2H, twoHander = true }
  end
  if score1H then
    configs[#configs+1] = { total = score1H + keepableOH, mh = cand1H, mhScore = score1H, mhAlts = alts1H }
    if scoreOH then
      configs[#configs+1] = {
        total = score1H + scoreOH,
        mh = cand1H, mhScore = score1H, mhAlts = alts1H,
        oh = candOH, ohScore = scoreOH, ohAlts = altsOH,
      }
    end
  end
  if scoreOH and not mainHandIsTwoHander then
    configs[#configs+1] = { total = eqMH + scoreOH, oh = candOH, ohScore = scoreOH, ohAlts = altsOH }
  end

  local winner = configs[1]
  for i = 2, #configs do
    if configs[i].total > winner.total then winner = configs[i] end
  end

  local mhBaseline = winner.twoHander and (eqMH + eqOH) or eqMH

  return {
    mh      = winner.mh,
    mhScore = winner.mhScore or 0,
    mhEq    = mhBaseline,
    mhAlts  = winner.mhAlts,
    oh      = winner.oh,
    ohScore = winner.ohScore or 0,
    ohEq    = eqOH,
    ohAlts  = winner.ohAlts,
    ohBlocked = winner.twoHander or (winner.mh == nil and mainHandIsTwoHander),
  }
end

function GearFinder:BuildSummary()
  if not self._summaryDirty and self._lastSummary then
    return self._lastSummary
  end

  local t0 = debugprofilestop()
  self:BeginSession()
  wipe(self._pendingItems)
  self._summaryDirty = false
  local sig = self:InputSignature()

  local orderedSlots = {
    "HeadSlot","NeckSlot","ShoulderSlot","BackSlot","ChestSlot","WristSlot",
    "HandsSlot","WaistSlot","LegsSlot","FeetSlot",
    "Finger0Slot","Finger1Slot","Trinket0Slot","Trinket1Slot",
    "MainHandSlot","SecondaryHandSlot","RangedSlot","AmmoSlot",
  }

  local rows = {}
  local slowestSlot, slowestTime = nil, 0

  local solved = {}

  do
    local a, sa, ea, aa, b, sb, eb, ab = self:SolvePair("Finger0Slot", "Finger1Slot")
    solved.Finger0Slot = { a, sa, ea, aa }
    solved.Finger1Slot = { b, sb, eb, ab }

    local c, sc, ec, ac, d, sd, ed, ad = self:SolvePair("Trinket0Slot", "Trinket1Slot")
    solved.Trinket0Slot = { c, sc, ec, ac }
    solved.Trinket1Slot = { d, sd, ed, ad }

    local w = self:SolveWeaponSet()
    solved.MainHandSlot      = { w.mh, w.mhScore, w.mhEq, w.mhAlts }
    solved.SecondaryHandSlot = w.ohBlocked and { nil, 0, w.ohEq, nil }
                                           or  { w.oh, w.ohScore, w.ohEq, w.ohAlts }
  end

  for _, slotName in ipairs(orderedSlots) do
    local s0 = debugprofilestop()

    local best, bestScore, eqScore, alts
    local pre = solved[slotName]
    if pre then
      best, bestScore, eqScore, alts = pre[1], pre[2], pre[3], pre[4]
    else
      best, bestScore, eqScore, alts = self:GetBestCraftable(slotName)
    end

    rows[#rows+1] = MakeSummaryRow(slotName, best, bestScore, eqScore, alts)

    local sdt = debugprofilestop() - s0
    if sdt > slowestTime then
      slowestTime, slowestSlot = sdt, slotName
    end
  end

  local dt = debugprofilestop() - t0
  if MakersPath.GetDebugTiming() then
    print(string.format(
      "|cff66ccff[Maker'sPath]|r BuildSummary %.1f ms; slowest %s = %.1f ms",
      dt, tostring(slowestSlot), slowestTime
    ))
  end

  self._builtSig = sig
  SaveSummaryForCurrentChar(rows, next(self._pendingItems) == nil and sig or nil)

  self._lastSummary = rows
  return rows
end

function GearFinder:BuildSummaryAsync(onProgress, onDone)
  self._buildToken = (self._buildToken or 0) + 1
  local myToken = self._buildToken

  if self._summaryWorker then
    self._summaryWorker:SetScript("OnUpdate", nil)
  else
    self._summaryWorker = CreateFrame("Frame")
  end

  self:BeginSession()
  self._isBuildingSummary = true
  wipe(self._pendingItems)
  self._summaryDirty = false
  local sig = self:InputSignature()
  self._buildingSig = sig

  local slots = {
    "HeadSlot","NeckSlot","ShoulderSlot","BackSlot","ChestSlot","WristSlot",
    "HandsSlot","WaistSlot","LegsSlot","FeetSlot",
    "Finger0Slot","Finger1Slot","Trinket0Slot","Trinket1Slot",
    "MainHandSlot","SecondaryHandSlot","RangedSlot","AmmoSlot",
  }

  local rows = {}
  local rowBySlot = {}
  local i = 1

  local warm, w = {}, 1
  do
    local seen = {}
    for _, slotName in ipairs(slots) do
      for _, c in ipairs(CandidatesForSlot(slotName)) do
        local id = c.itemID
        if id and not seen[id] then
          seen[id] = true
          warm[#warm + 1] = id
        end
      end
    end
  end
  local filters = MakersPath.Filters

  local function addOrReplaceRow(row)
    rowBySlot[row.slot] = row

    local rebuilt = {}
    for _, slotName in ipairs(slots) do
      if rowBySlot[slotName] then
        rebuilt[#rebuilt+1] = rowBySlot[slotName]
      end
    end
    rows = rebuilt
  end

  self._summaryWorker:SetScript("OnUpdate", function(frame)
    if myToken ~= self._buildToken then
      frame:SetScript("OnUpdate", nil)
      self._isBuildingSummary = false
      self._buildingSig = nil
      return
    end

    local start = debugprofilestop()
    local budgetMS = 4.0

    while w <= #warm and (debugprofilestop() - start) < budgetMS do
      local id = warm[w]
      GetItemStatsTable(id)
      ItemTipFacts(id)
      if filters and filters.WarmItem then filters.WarmItem(id) end
      w = w + 1
    end
    if w <= #warm then return end

    while i <= #slots and (debugprofilestop() - start) < budgetMS do
      local slotName = slots[i]

      if slotName == "Finger0Slot" then
        local a, sa, ea, aa, b, sb, eb, ab = self:SolvePair("Finger0Slot", "Finger1Slot")
        addOrReplaceRow(MakeSummaryRow("Finger0Slot", a, sa, ea, aa))
        addOrReplaceRow(MakeSummaryRow("Finger1Slot", b, sb, eb, ab))
        i = i + 2

      elseif slotName == "Trinket0Slot" then
        local a, sa, ea, aa, b, sb, eb, ab = self:SolvePair("Trinket0Slot", "Trinket1Slot")
        addOrReplaceRow(MakeSummaryRow("Trinket0Slot", a, sa, ea, aa))
        addOrReplaceRow(MakeSummaryRow("Trinket1Slot", b, sb, eb, ab))
        i = i + 2

      elseif slotName == "MainHandSlot" then
        local w = self:SolveWeaponSet()
        addOrReplaceRow(MakeSummaryRow("MainHandSlot", w.mh, w.mhScore, w.mhEq, w.mhAlts))
        if w.ohBlocked then
          addOrReplaceRow(MakeSummaryRow("SecondaryHandSlot", nil, 0, w.ohEq, nil))
        else
          addOrReplaceRow(MakeSummaryRow("SecondaryHandSlot", w.oh, w.ohScore, w.ohEq, w.ohAlts))
        end
        i = i + 2

      else
        local best, bestScore, eqScore, alts = self:GetBestCraftable(slotName)
        addOrReplaceRow(MakeSummaryRow(slotName, best, bestScore, eqScore, alts))
        i = i + 1
      end
    end

    -- Rows are handed to the callbacks; callers decide whether to show a
    -- partial list (first build) or keep the previous one until done.
    if onProgress then
      onProgress(rows, i - 1, #slots)
    end

    if i > #slots then
      frame:SetScript("OnUpdate", nil)
      self._isBuildingSummary = false
      self._buildingSig = nil
      self._builtSig = sig
      self._lastSummary = rows
      -- Only a complete result is saved with a signature (restorable).
      SaveSummaryForCurrentChar(rows, next(self._pendingItems) == nil and sig or nil)

      if onDone then
        onDone(rows)
      end

      -- Inputs changed while building: go again (debounced).
      if (self._summaryDirty or self._recheckAfterBuild) and MakersPath.RequestUIRefresh then
        self._recheckAfterBuild = nil
        MakersPath.RequestUIRefresh(0.3)
      end
    end
  end)
end

function GearFinder:InvalidateSummary()
  self._summaryDirty = true
  self._builtSig = nil
  if self._MarkSavedStale then self:_MarkSavedStale() end
  self._lastSummary = nil
  self._equippedScoreCache = nil
  self._scoreCache = nil
  self._candidateCache = nil
  self._buildToken = (self._buildToken or 0) + 1
  if self._isBuildingSummary and self._summaryWorker then
    self._summaryWorker:SetScript("OnUpdate", nil)
    self._isBuildingSummary = false
    self._buildingSig = nil
  end
end

-- ==============================
-- Warm cache helper
-- ==============================
MakersPath.GearFinderScan = MakersPath.GearFinderScan or function()
  local probe = {
    "HeadSlot","NeckSlot","ShoulderSlot","BackSlot","ChestSlot","WristSlot",
    "HandsSlot","WaistSlot","LegsSlot","FeetSlot",
    "Finger0Slot","Finger1Slot","Trinket0Slot","Trinket1Slot",
    "MainHandSlot","SecondaryHandSlot","RangedSlot","AmmoSlot",
  }
  for _, slot in ipairs(probe) do
    local candidates = CandidatesForSlot(slot)
    for i = 1, math.min(25, #candidates) do 
      local id = candidates[i].itemID
      if id then API.GetItemInfo(id) end
    end
  end
end

-- ==============================
-- Debug dump
-- ==============================
SLASH_MPGF1 = "/mpgf"
SlashCmdList["MPGF"] = function(msg)
  local arg = msg and msg:lower():match("^%s*(%S+)")
  local slots = {
    HeadSlot="HeadSlot", NeckSlot="NeckSlot", ShoulderSlot="ShoulderSlot", BackSlot="BackSlot",
    ChestSlot="ChestSlot", WristSlot="WristSlot", HandsSlot="HandsSlot", WaistSlot="WaistSlot",
    LegsSlot="LegsSlot", FeetSlot="FeetSlot", Finger0Slot="Finger0Slot", Finger1Slot="Finger1Slot",
    Trinket0Slot="Trinket0Slot", Trinket1Slot="Trinket1Slot",
    MainHandSlot="MainHandSlot", SecondaryHandSlot="SecondaryHandSlot", RangedSlot="RangedSlot", AmmoSlot="AmmoSlot",
  }

  local function dumpFor(slotName)
    _say("=== Slot:", slotName, "===")
    local eqScore, eqIDs, eqPending, dbgEquipped = GetEquippedScore(slotName)
    if eqPending then _say("equipped pending data; rerun shortly") end
    _say("equipped total:", string.format("%.2f", eqScore or 0))
    if dbgEquipped then
      for _,row in ipairs(dbgEquipped) do
        local br = row.br or {}
        local name = select(1, API.GetItemInfo(br.iid or 0)) or ("item:"..tostring(br.iid))
        DBG("  EQ", name, "tot=", string.format("%.2f", row.total or 0),
            " base=", string.format("%.2f", br.base or 0),
            " +armor=", string.format("%.2f", br.armorAdd or 0),
            " +dps=", string.format("%.2f", br.dpsAdd or 0),
            " +bias[a,w,p,g]=", string.format("%.2f", br.biasArmor or 0)..","..
                                string.format("%.2f", br.biasWeap or 0)..","..
                                string.format("%.2f", br.biasProf or 0)..","..
                                string.format("%.2f", br.biasGather or 0),
            " tok=", tostring(br.armorTok), "inv=", tostring(br.invType))
      end
    end

    local best, bestScore = MakersPath.GearFinder:GetBestCraftable(slotName)
    if not best then
      _say("no craftable upgrade for", slotName)
      return
    end
    local bname = best.name or (API.GetItemInfo(best.itemID) or ("item:"..tostring(best.itemID)))
    local br = (best.__dbg and best.__dbg.br) or {}

    _say("BEST", bname, "tot=", string.format("%.2f", bestScore or 0), "vs eq=", string.format("%.2f", eqScore or 0))
    DBG("   base=", string.format("%.2f", br.base or 0), " +armor=", string.format("%.2f", br.armorAdd or 0),
      " +dps=", string.format("%.2f", br.dpsAdd or 0), " +bias[a,w,p,g]=", string.format("%.2f", br.biasArmor or 0)..","..
      string.format("%.2f", br.biasWeap or 0)..",".. string.format("%.2f", br.biasProf or 0)..",".. string.format("%.2f", br.biasGather or 0),
      " tok=", tostring(br.armorTok), "inv=", tostring(br.invType))
  end

  if arg == "all" or arg == nil then
    for _,sn in ipairs({
      "HeadSlot","NeckSlot","ShoulderSlot","BackSlot","ChestSlot","WristSlot",
      "HandsSlot","WaistSlot","LegsSlot","FeetSlot",
      "Finger0Slot","Finger1Slot","Trinket0Slot","Trinket1Slot",
      "MainHandSlot","SecondaryHandSlot","RangedSlot","AmmoSlot",
    }) do dumpFor(sn) end
  else
    local map = {
      head="HeadSlot", neck="NeckSlot", shoulder="ShoulderSlot", back="BackSlot",
      chest="ChestSlot", wrist="WristSlot", hands="HandsSlot", waist="WaistSlot",
      legs="LegsSlot", feet="FeetSlot", finger0="Finger0Slot", finger1="Finger1Slot",
      trinket0="Trinket0Slot", trinket1="Trinket1Slot", mainhand="MainHandSlot",
      offhand="SecondaryHandSlot", secondary="SecondaryHandSlot", ranged="RangedSlot", ammo="AmmoSlot"
    }
    local sn = slots[arg] or map[arg]
    if sn then dumpFor(sn) else DBG("unknown slot:", arg) end
  end
end

SLASH_MPCOUNT1 = "/mpcount"
SlashCmdList["MPCOUNT"] = function()
  local db = GDB()
  local function count(tbl)
    local n=0; for _ in pairs(tbl or {}) do n=n+1 end; return n
  end
  print("|cff66ccff[Maker'sPath]|r items INVTYPE buckets:")
  for invType, list in pairs(db.items or {}) do
    print("  ", invType, "=", type(list)=="table" and #list or 0)
  end
  print("|cff66ccff[Maker'sPath]|r dynamic buckets:")
  for invType, list in pairs(db.buckets or {}) do
    print("  ", invType, "=", type(list)=="table" and #list or 0)
  end
end
-- replace your MPGFLIST handler body with:
SLASH_MPGFLIST1 = "/mpgflist"
SlashCmdList["MPGFLIST"] = function(arg)
  local slot, limit = (arg or ""):match("^(%S+)"), tonumber((arg or ""):match("%s+(%d+)$"))
  slot  = slot or "MainHandSlot"
  limit = limit or 30

  local seen = {}
  local count = 0
  for _, e in ipairs(CandidatesForSlot(slot)) do
    if e.itemID and not seen[e.itemID] then
      seen[e.itemID] = true
      local name = API.GetItemInfo(e.itemID) or ("item:"..e.itemID)
      local inv  = e.invType or select(9, API.GetItemInfo(e.itemID)) or "?"
      local stats= (function()
        local link = select(2, API.GetItemInfo(e.itemID))
        local s = link and API.GetItemStats(link) or nil
        if not s or next(s) == nil then s = ParseTooltipStatsToTable(e.itemID) end
        return s
      end)()
      local dps = stats and (stats.DPS or stats.DAMAGE_PER_SECOND or stats.ITEM_MOD_DAMAGE_PER_SECOND_SHORT) or 0
      local allowed = MakersPath.Filters:IsAllowed(e)
      print(string.format(
        "|cff66ccff[MP:list]|r %s (%s) source=%s dps=%.2f allowed=%s",
        name,
        inv,
        tostring(e.source),
        dps,
        tostring(allowed)
      ))
        count = count + 1
      if count >= limit then break end
    end
  end
end
SLASH_MPCLEAN1 = "/mpclean"
SlashCmdList["MPCLEAN"] = function()
  local db = MakersPathGlobalDB or {}
  local changed = 0

  local function inCatalog(iid)
    return MakersPath and MakersPath.CatalogItemIDs and MakersPath.CatalogItemIDs[iid] == true
  end

  if db.items then
    for inv, list in pairs(db.items) do
      if type(list) == "table" then
        for i = #list, 1, -1 do
          local r = list[i]
          local iid = r and (r.itemID or r.id)
          if not iid or not inCatalog(iid) then
            table.remove(list, i)
            changed = changed + 1
          end
        end
      end
    end
  end
  if db.buckets then
    for inv, list in pairs(db.buckets) do
      if type(list) == "table" then
        for i = #list, 1, -1 do
          local e = list[i]
          local iid = e and e.itemID
          if not iid or not inCatalog(iid) then
            table.remove(list, i)
            changed = changed + 1
          end
        end
      end
    end
  end

  if db.itemRecords then
    for iid, _ in pairs(db.itemRecords) do
      if not inCatalog(iid) then
        db.itemRecords[iid] = nil
        changed = changed + 1
      end
    end
  end

  print("|cff66ccff[Maker's Path]|r cleaned " .. changed .. " non-catalog entries. /reload recommended.")
end
-- ===================== Timing toggle =====================
SLASH_MPTIMING1 = "/mptiming"
SlashCmdList["MPTIMING"] = function()
  MakersPath.SetDebugTiming(not MakersPath.GetDebugTiming())
  print("|cff66ccff[Maker'sPath]|r timing debug is now " .. tostring(MakersPath.GetDebugTiming()))
end
SLASH_MPTRAINER1 = "/mptrainer"
SlashCmdList["MPTRAINER"] = function(msg)
  msg = (msg or ""):lower():match("^%s*(%S*)") or ""

  if msg == "on" or msg == "true" or msg == "1" then
    SetTrainerOnly(true)
  elseif msg == "off" or msg == "false" or msg == "0" then
    SetTrainerOnly(false)
  else
    SetTrainerOnly(not GetTrainerOnly())
  end

  print("|cff66ccff[Maker'sPath]|r Trainer-only mode: " .. tostring(GetTrainerOnly()))

  if MakersPath and MakersPath.GearFinder and MakersPath.GearFinder.MarkDirty then
    MakersPath.GearFinder:MarkDirty()
  end
  if MakersPath and MakersPath.GearFinderScan then MakersPath.GearFinderScan() end
  if MakersPath and MakersPath.RequestUIRefresh then MakersPath.RequestUIRefresh() end
end