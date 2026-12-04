local ADDON, MakersPath = ...
MakersPath = MakersPath or {}
if not (MakersPath.Enchants and MakersPath.Enchants.SPELLS) then return end
MakersPath.UI = MakersPath.UI or {}

local API = MakersPath.API or {}
local L = LibStub("AceLocale-3.0"):GetLocale("MakersPath", true) or {}
local function Lx(key, fallback) return rawget(L, key) or fallback or key end

local T, W = MakersPath.Theme, MakersPath.Widgets
local C, Tex = T.C, T.Tex
local E = MakersPath.Enchants
local R = MakersPath.RecipeInfo

local ENCHANTING = 333
local ENCHANTING_SPELL = 7411

local SLOTS = {
  { token = "NeckSlot",          label = "INVTYPE_NECK", neck = true },
  { token = "BackSlot",          label = "INVTYPE_CLOAK" },
  { token = "ChestSlot",         label = "INVTYPE_CHEST" },
  { token = "WristSlot",         label = "INVTYPE_WRIST" },
  { token = "HandsSlot",         label = "INVTYPE_HAND" },
  { token = "FeetSlot",          label = "INVTYPE_FEET" },
  { token = "MainHandSlot",      label = "INVTYPE_WEAPONMAINHAND", hand = "MH" },
  { token = "SecondaryHandSlot", label = "INVTYPE_WEAPONOFFHAND",  hand = "OH" },
  { token = "Finger0Slot",       label = "INVTYPE_FINGER", ring = true },
  { token = "Finger1Slot",       label = "INVTYPE_FINGER", ring = true },
}

local HAS_RINGS, HAS_NECK, HAS_OFFHAND = false, false, false
for _, info in pairs(E.SPELLS) do
  if info.slot == "FINGER" then HAS_RINGS = true end
  if info.slot == "NECK" then HAS_NECK = true end
  if info.slot == "OFFHAND" then HAS_OFFHAND = true end
end

local FIXED_GROUPS = {
  BackSlot = { BACK = true }, ChestSlot = { CHEST = true }, WristSlot = { WRIST = true },
  HandsSlot = { HANDS = true }, FeetSlot = { FEET = true },
  Finger0Slot = { FINGER = true }, Finger1Slot = { FINGER = true },
  NeckSlot = { NECK = true },
}

local function ItemInfo(id)
  if API.GetItemInfo then return API.GetItemInfo(id) end
  return GetItemInfo(id)
end

local function EquipLoc(link)
  if GetItemInfoInstant then
    local _, _, _, loc = GetItemInfoInstant(link)
    if loc then return loc end
  end
  return select(9, ItemInfo(link))
end

local function GroupsFor(slot, link)
  local fixed = FIXED_GROUPS[slot.token]
  if fixed then return fixed end
  local loc = EquipLoc(link)
  if slot.hand == "MH" then
    if loc == "INVTYPE_2HWEAPON" then return { WEAPON = true, ["2H"] = true } end
    if loc == "INVTYPE_WEAPON" or loc == "INVTYPE_WEAPONMAINHAND" then return { WEAPON = true } end
  else
    if loc == "INVTYPE_WEAPON" or loc == "INVTYPE_WEAPONOFFHAND" then return { WEAPON = true } end
    if loc == "INVTYPE_SHIELD" then return { SHIELD = true } end
    if loc == "INVTYPE_HOLDABLE" and HAS_OFFHAND then return { OFFHAND = true } end
  end
  return nil
end

local function Recipe(spellID)
  local all = MakersPath.Professions and MakersPath.Professions.AllRecipes
  return all and all[ENCHANTING] and all[ENCHANTING][spellID]
end

local function NeedSkill(spellID)
  local info = E.SPELLS[spellID]
  if info and info.skill then return info.skill end
  local rec = Recipe(spellID)
  return rec and tonumber(rec.learnedat or rec.learnedAt) or 1
end

local function Reagents(spellID)
  local info = E.SPELLS[spellID]
  if info and info.mats then return info.mats end
  local rec = Recipe(spellID)
  return rec and rec.reagents or {}
end

local function MyEnchantingRank()
  local live = MakersPath.Util and MakersPath.Util.CurrentProfMap and MakersPath.Util.CurrentProfMap() or {}
  return tonumber(live[ENCHANTING_SPELL]) or 0
end

local function SpellName(spellID)
  local n = API.GetSpellInfo and API.GetSpellInfo(spellID) or (GetSpellInfo and GetSpellInfo(spellID))
  if n and n ~= "" then return n end
  local rec = Recipe(spellID)
  return rec and rec.name or ("#" .. spellID)
end

local function WeaponSpeed(hand)
  local link = GetInventoryItemLink("player", GetInventorySlotInfo(hand == "OH" and "SecondaryHandSlot" or "MainHandSlot"))
  local id = link and tonumber(link:match("item:(%d+)"))
  local GF = MakersPath.GearFinder
  local s = id and GF and GF.WeaponSpeed and GF.WeaponSpeed(id)
  if type(s) ~= "number" or s <= 0 then s = 2.5 end
  return s
end

local function EffectStats(effectID, hand)
  local fx = E.EFFECTS[effectID]
  if not fx then return nil end
  local s = {}
  for k, v in pairs(fx.stats or {}) do s[k] = v end
  local dps = fx.dps or 0
  if fx.dmg then dps = dps + fx.dmg / WeaponSpeed(hand) end
  if dps > 0 then s.DAMAGE_PER_SECOND = (s.DAMAGE_PER_SECOND or 0) + dps end
  return s, fx
end

local function Score(stats, weights)
  local total = 0
  if not (stats and weights) then return 0 end
  for k, v in pairs(stats) do
    local w = tonumber(weights[k])
    if w and w > 0 and v > 0 then total = total + v * w end
  end
  return total
end

local function Weights()
  local RT = MakersPath.WeightsRT
  return RT and RT.GetScoringWeights and RT.GetScoringWeights() or nil
end

local function ShowAll()
  return MakersPathDB and MakersPathDB.config and MakersPathDB.config.ENCHANTS_ALL == true
end

local function TierLevel(skill)
  if skill <= 300 then return math.ceil(skill / 5) end
  return 60 + math.ceil((skill - 300) / 7.5)
end

local function Suited(spellID, level)
  if ShowAll() then return true end
  local ahead = tonumber(MakersPath.FutureWindow) or 1
  return TierLevel(NeedSkill(spellID)) <= level + ahead
end

local function NameForEffect(effectID, groups)
  local fallback
  for sp, info in pairs(E.SPELLS) do
    if info.e == effectID then
      if groups and groups[info.slot] then return sp end
      fallback = fallback or sp
    end
  end
  return fallback
end

local function EffectOf(link)
  local s = link and link:match("item:%d+:(%-?%d*)")
  return tonumber(s) or 0
end

local function Evaluate(slot, weights, level)
  if slot.ring and not (HAS_RINGS and MyEnchantingRank() > 0) then return nil end
  if slot.neck and not HAS_NECK then return nil end
  local link = GetInventoryItemLink("player", GetInventorySlotInfo(slot.token))
  if not link then return nil end
  local groups = GroupsFor(slot, link)
  if not groups then return nil end
  local itemLevel = select(4, ItemInfo(link)) or 0

  local row = { slot = slot, link = link, groups = groups }
  row.effect = EffectOf(link)
  if row.effect > 0 then
    row.curStats = EffectStats(row.effect, slot.hand)
    row.curSpell = NameForEffect(row.effect, groups)
    row.curScore = row.curStats and Score(row.curStats, weights) or nil
  end

  local list, later = {}, 0
  for sp, info in pairs(E.SPELLS) do
    if groups[info.slot] and itemLevel >= (info.ilvl or 0) then
      local stats, fx = EffectStats(info.e, slot.hand)
      local score = Score(stats, weights)
      if score > 0 then
        if Suited(sp, level) then
          list[#list + 1] = { spell = sp, effect = info.e, stats = stats, est = fx and fx.est, score = score, need = NeedSkill(sp) }
        elseif score > later then
          later = score
        end
      end
    end
  end
  table.sort(list, function(a, b)
    if math.abs(a.score - b.score) > 1e-6 then return a.score > b.score end
    if a.need ~= b.need then return a.need < b.need end
    return a.spell < b.spell
  end)
  row.options = list
  row.best = list[1]
  row.ring = slot.ring

  local cur = row.curScore or 0
  if row.effect > 0 and cur > 0 and (not row.best or row.effect == row.best.effect or cur >= row.best.score - 1e-6) then
    row.state = later > cur + 1e-6 and "level" or "best"
  elseif not row.best then
    row.state = "none"
  elseif row.effect == 0 then
    row.state = "missing"
  else
    row.state = "upgrade"
  end
  return row
end

-- =================== Frame ===================
local frame = CreateFrame("Frame", "MakersPathEnchants", UIParent)
frame:SetSize(480, 560)
frame:SetFrameStrata("DIALOG")
frame:SetFrameLevel(50)
frame:SetClampedToScreen(true)
frame:Hide()
frame:EnableMouse(true)
table.insert(UISpecialFrames, "MakersPathEnchants")

local page = W.Window(frame)
W.MakeMovable(frame, frame, function(p, rp, x, y)
  MakersPathDB = MakersPathDB or {}
  MakersPathDB.ui = MakersPathDB.ui or {}
  MakersPathDB.ui.enchants = { point = p, relPoint = rp, x = x, y = y }
end)

local header = W.Header(page, Lx("ENCH_TITLE", "Enchanter's Path"), function() frame:Hide() end)
header:EnableMouse(true)
header:RegisterForDrag("LeftButton")
header:SetScript("OnDragStart", function() frame:StartMoving() end)
header:SetScript("OnDragStop", function() frame:GetScript("OnDragStop")(frame) end)
header.beta = W.Text(header, "small", "amber")
header.beta:SetPoint("LEFT", header.title, "RIGHT", 8, 0)
header.beta:SetText(Lx("ENCH_BETA", "Beta"))
header.count = W.Text(header, "body", "secondary")
header.count:SetPoint("LEFT", header.beta, "RIGHT", 10, -1)

local footer = W.Footer(page)
local allCheck = W.Check(footer, Lx("ENCH_ALL", "Show all enchants"), nil,
  function() return ShowAll() end,
  function(v)
    MakersPathDB = MakersPathDB or {}
    MakersPathDB.config = MakersPathDB.config or {}
    MakersPathDB.config.ENCHANTS_ALL = v and true or false
    MakersPath.UI.RefreshEnchants()
  end)
allCheck:SetPoint("LEFT", 10, 0)
allCheck:SetWidth(160)
allCheck:HookScript("OnEnter", function(self)
  W.SimpleTooltip(self, Lx("ENCH_ALL", "Show all enchants"), Lx("ENCH_ALL_TT", "Include enchants above your level. Your Look ahead setting decides how far ahead is shown otherwise."))
end)
allCheck:HookScript("OnLeave", W.TipHide)

footer.hint = W.Text(footer, "small", "muted")
footer.hint:SetPoint("RIGHT", -10, 0)
footer.hint:SetJustifyH("RIGHT")
footer.hint:SetText(Lx("ENCH_HINT", "Click a slot for materials and enchanters"))

-- ============== Scaling ==============
local MIN_SCALE, MAX_SCALE, STEP = 0.7, 1.4, 0.05

local function ApplyScale(scale)
  scale = tonumber(scale) or 1.0
  scale = math.floor(scale / STEP + 0.5) * STEP
  scale = math.max(MIN_SCALE, math.min(scale, MAX_SCALE))
  frame:SetScale(scale)
  MakersPathDB = MakersPathDB or {}; MakersPathDB.ui = MakersPathDB.ui or {}
  MakersPathDB.ui.enchantsScale = scale
  return scale
end

-- =================== Content ===================
local scroll = CreateFrame("ScrollFrame", nil, page)
scroll:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 8, -8)
scroll:SetPoint("BOTTOMRIGHT", footer, "TOPRIGHT", -8, 6)
local content = CreateFrame("Frame", nil, scroll)
content:SetSize(1, 1)
scroll:SetScrollChild(content)
scroll:EnableMouseWheel(true)
local bar = W.ScrollBar(scroll)

frame:EnableMouseWheel(true)
frame:SetScript("OnMouseWheel", function(self, delta)
  if IsControlKeyDown() then
    local cur = (MakersPathDB and MakersPathDB.ui and MakersPathDB.ui.enchantsScale) or self:GetScale() or 1.0
    local new = ApplyScale(cur + (delta > 0 and STEP or -STEP))
    UIErrorsFrame:AddMessage(string.format(Lx("ENCH_SCALE_CHANGED", "Enchanter's Path scale: %.2f"), new), 0.2, 0.8, 1.0)
    return
  end
  bar:Scroll(delta * 40)
end)

local notice = W.Text(content, "small", "amber")
notice:SetPoint("TOPLEFT", 10, -6)
notice:SetPoint("RIGHT", -24, 0)
notice:SetJustifyH("LEFT")
notice:SetWordWrap(true)
notice:SetText(Lx("ENCH_BETA_NOTE", "Enchanter's Path is in beta and still being worked on, so some suggestions may be wrong."))

local empty = W.Text(content, "body", "muted")
empty:SetPoint("TOPLEFT", notice, "BOTTOMLEFT", 0, -10)
empty:SetPoint("RIGHT", -24, 0)
empty:SetWordWrap(true)
empty:SetJustifyV("TOP")

local expanded = {}
local rows = {}

local function SubRow(parent, list, i)
  local r = list[i]
  if r then return r end
  r = CreateFrame("Button", nil, parent)
  r:SetHeight(20)
  r.icon = W.ItemIcon(r, 16); r.icon:SetPoint("LEFT")
  r.right = W.Text(r, "body", "bone"); r.right:SetPoint("RIGHT"); r.right:SetJustifyH("RIGHT")
  r.left = W.Text(r, "body", "bone"); r.left:SetPoint("LEFT", r.icon, "RIGHT", 6, 0); r.left:SetPoint("RIGHT", r.right, "LEFT", -6, 0)
  r:SetScript("OnEnter", function(self)
    if self.itemID then
      local _, link = ItemInfo(self.itemID)
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      if link then GameTooltip:SetHyperlink(link) else GameTooltip:SetText("item:" .. self.itemID) end
      GameTooltip:Show()
    elseif self.spellID then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetHyperlink("enchant:" .. self.spellID)
      GameTooltip:Show()
    end
  end)
  r:SetScript("OnLeave", W.TipHide)
  list[i] = r
  return r
end

local function Row(i)
  local r = rows[i]
  if r then return r end
  r = CreateFrame("Button", nil, content)
  r.bg = W.Fill(r, "panel", "BACKGROUND"); r.bg:SetAllPoints()
  r.hl = W.Fill(r, "hover", "BACKGROUND", 1); r.hl:SetAllPoints(); r.hl:Hide()
  r.edge = W.Line(r, "ruleDark", "BORDER"); r.edge:SetPoint("TOPLEFT"); r.edge:SetPoint("TOPRIGHT")
  r.edge2 = W.Line(r, "ruleLight", "BORDER"); r.edge2:SetPoint("BOTTOMLEFT"); r.edge2:SetPoint("BOTTOMRIGHT")
  r.mark = W.Fill(r, "brass", "ARTWORK"); r.mark:SetWidth(2); r.mark:SetPoint("TOPLEFT"); r.mark:SetPoint("BOTTOMLEFT")

  r.icon = W.ItemIcon(r, 32); r.icon:SetPoint("TOPLEFT", 10, -10)
  r.iconHit = CreateFrame("Button", nil, r)
  r.iconHit:SetAllPoints(r.icon)
  r.iconHit:SetScript("OnEnter", function(self)
    local link = self:GetParent().link
    if link then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetHyperlink(link)
      GameTooltip:Show()
    end
  end)
  r.iconHit:SetScript("OnLeave", W.TipHide)
  r.iconHit:SetScript("OnClick", function(self) self:GetParent():Click() end)

  r.status = W.Text(r, "small", "secondary"); r.status:SetPoint("TOPRIGHT", -12, -10); r.status:SetJustifyH("RIGHT")
  r.title = W.Text(r, "strong", "bone"); r.title:SetPoint("TOPLEFT", r.icon, "TOPRIGHT", 10, 0)
  r.title:SetPoint("RIGHT", r.status, "LEFT", -8, 0)
  r.now = W.Text(r, "body", "secondary"); r.now:SetPoint("TOPLEFT", r.title, "BOTTOMLEFT", 0, -4); r.now:SetPoint("RIGHT", -12, 0)
  r.best = W.Text(r, "body", "bone"); r.best:SetPoint("TOPLEFT", r.now, "BOTTOMLEFT", 0, -3); r.best:SetPoint("RIGHT", -12, 0)
  r.diff = W.Text(r, "small", "secondary"); r.diff:SetPoint("TOPLEFT", r.best, "BOTTOMLEFT", 0, -3); r.diff:SetPoint("RIGHT", -12, 0)

  r.bestHit = CreateFrame("Button", nil, r)
  r.bestHit:SetPoint("TOPLEFT", r.best); r.bestHit:SetPoint("BOTTOMRIGHT", r.best)
  r.bestHit:SetScript("OnEnter", function(self)
    local sp = self:GetParent().bestSpell
    if sp then
      GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
      GameTooltip:SetHyperlink("enchant:" .. sp)
      GameTooltip:Show()
    end
  end)
  r.bestHit:SetScript("OnLeave", W.TipHide)
  r.bestHit:SetScript("OnClick", function(self) self:GetParent():Click() end)

  r.detail = CreateFrame("Frame", nil, r)
  r.matsHead = W.Text(r.detail, "small", "brassLight"); r.matsHead:SetPoint("TOPLEFT")
  r.whoHead = W.Text(r.detail, "small", "brassLight")
  r.altHead = W.Text(r.detail, "small", "brassLight")
  r.matRows, r.whoRows, r.altRows = {}, {}, {}

  r:SetScript("OnEnter", function(self) self.hl:Show() end)
  r:SetScript("OnLeave", function(self) self.hl:Hide() end)
  r:SetScript("OnClick", function(self)
    if not self.key then return end
    expanded[self.key] = not expanded[self.key]
    MakersPath.UI.RefreshEnchants()
  end)
  rows[i] = r
  return r
end

local STATE = {
  best    = { "ENCH_STATE_BEST", "Best enchant", "gain" },
  level   = { "ENCH_STATE_LEVEL", "Best for your level", "gain" },
  upgrade = { "ENCH_STATE_UPGRADE", "Upgrade available", "brassLight" },
  missing = { "ENCH_STATE_MISSING", "Not enchanted", "amber" },
  none    = { "ENCH_STATE_NONE", "Nothing suitable", "muted" },
}

local function Enchanters(spellID, need, selfOnly)
  local list = {}
  local cur = R.CurrentKey()
  for key, crec in pairs(MakersPathDB and MakersPathDB.chars or {}) do
    if type(crec) == "table" and (key == cur or not selfOnly) then
      local rank = key == cur and MyEnchantingRank() or (crec.profs and tonumber(crec.profs[ENCHANTING_SPELL]))
      if rank and rank > 0 then
        local state, col
        if rank < need then
          state, col = Lx("INSP_SKILL_LOW", "skill too low"), "muted"
        else
          local k = R.KnowsSpell(spellID, ENCHANTING, key)
          if k == true then state, col = Lx("ENCH_CAN", "can enchant"), "brassLight"
          elseif k == false then state, col = Lx("INSP_SKILL_NO_RECIPE", "skill met, recipe not known"), "amber"
          else state, col = Lx("INSP_SKILL_UNREC", "skill met, recipes not recorded"), "secondary" end
        end
        list[#list + 1] = { key = key, rec = crec, rank = rank, current = key == cur, state = state, col = col }
      end
    end
  end
  table.sort(list, function(a, b)
    if a.current ~= b.current then return a.current end
    return a.rank > b.rank
  end)
  return list
end

local function LayoutDetail(r, row)
  local d = r.detail
  local best = row.best
  local y = 0
  local rec = Recipe(best.spell)

  local need = string.format(Lx("ENCH_NEEDS_FMT", "Enchanting %d"), best.need)
  if rec then
    local src = rec.source == "trainer" and Lx("SRC_TRAINER", "taught by a trainer")
      or Lx("ENCH_SRC_FORMULA", "formula from a vendor, drop or quest")
    need = need .. " · " .. src
  end
  r.matsHead:SetText(string.format("%s  %s", Lx("INSP_MATS", "Materials"), T.Wrap("muted", need)))
  y = y + 18

  for _, s in ipairs(r.matRows) do s:Hide() end
  local reagents = Reagents(best.spell)
  for i, m in ipairs(reagents) do
    local id, num = tonumber(m.id or m[1]), tonumber(m.num or m[2]) or 1
    if id then
      local s = SubRow(d, r.matRows, i)
      s.itemID, s.spellID = id, nil
      local n, _, q, _, _, _, _, _, _, icon = ItemInfo(id)
      s.icon:Set(icon, T.Quality(q or 1)); s.icon:Show()
      s.left:SetText(n or ("item:" .. id))
      local have = R.Count(id) or 0
      s.right:SetText(T.Wrap(have < num and "amber" or "bone", tostring(have)) .. T.Wrap("muted", " / " .. num))
      s:ClearAllPoints(); s:SetPoint("TOPLEFT", 0, -y); s:SetPoint("RIGHT")
      s:Show()
      y = y + 20
    end
  end

  y = y + 6
  r.whoHead:ClearAllPoints(); r.whoHead:SetPoint("TOPLEFT", 0, -y)
  r.whoHead:SetText(row.ring and Lx("ENCH_RING_SELF", "Rings can only be enchanted by their wearer") or Lx("ENCH_WHO", "Enchanters on this account"))
  y = y + 18
  for _, s in ipairs(r.whoRows) do s:Hide() end
  local who = Enchanters(best.spell, best.need, row.ring)
  if #who == 0 then
    local s = SubRow(d, r.whoRows, 1)
    s.itemID, s.spellID = nil, nil
    s.icon:Hide()
    s.left:SetText(T.Wrap("muted", Lx("ENCH_NOBODY", "No character on this account has Enchanting")))
    s.right:SetText("")
    s:ClearAllPoints(); s:SetPoint("TOPLEFT", 0, -y); s:SetPoint("RIGHT")
    s:Show()
    y = y + 20
  end
  for i, e in ipairs(who) do
    if i > 4 then break end
    local s = SubRow(d, r.whoRows, i)
    s.itemID, s.spellID = nil, nil
    local path, coords
    if API.ClassIcon then path, coords = API.ClassIcon(e.rec.class) end
    s.icon:Set(path or Tex.question, T.ClassColor(e.rec.class))
    if coords then s.icon.icon:SetTexCoord(coords[1], coords[2], coords[3], coords[4]) else s.icon.icon:SetTexCoord(0.08, 0.92, 0.08, 0.92) end
    s.icon:Show()
    local name = e.rec.name or e.key:match("^([^%-]+)") or e.key
    s.left:SetText(T.Wrap(T.ClassColor(e.rec.class), name) .. T.Wrap("muted", "  " .. string.format(Lx("ENCH_NEEDS_FMT", "Enchanting %d"), e.rank)))
    s.right:SetText(T.Wrap(e.col, e.state))
    s:ClearAllPoints(); s:SetPoint("TOPLEFT", 0, -y); s:SetPoint("RIGHT")
    s:Show()
    y = y + 20
  end

  for _, s in ipairs(r.altRows) do s:Hide() end
  local shown = 0
  for i = 2, #row.options do
    if shown >= 3 then break end
    local o = row.options[i]
    if o.effect ~= best.effect and o.effect ~= row.effect then
      if shown == 0 then
        y = y + 6
        r.altHead:ClearAllPoints(); r.altHead:SetPoint("TOPLEFT", 0, -y)
        r.altHead:SetText(Lx("ENCH_OTHERS", "Other options"))
        y = y + 18
      end
      shown = shown + 1
      local s = SubRow(d, r.altRows, shown)
      s.itemID, s.spellID = nil, o.spell
      s.icon:Hide()
      s.left:SetText(SpellName(o.spell))
      local parts = MakersPath.UI.StatDiffParts and MakersPath.UI.StatDiffParts(row.curStats or {}, o.stats, 1) or {}
      s.right:SetText(parts[1] or "")
      s:ClearAllPoints(); s:SetPoint("TOPLEFT", 0, -y); s:SetPoint("RIGHT")
      s:Show()
      y = y + 20
    end
  end
  r.altHead:SetShown(shown > 0)

  d:SetHeight(math.max(1, y))
  return y
end

function MakersPath.UI.RefreshEnchants()
  if not frame:IsShown() then return end
  local weights = Weights()
  local level = UnitLevel("player") or 1
  local width = scroll:GetWidth() or 440
  content:SetWidth(width)

  for _, r in ipairs(rows) do r:Hide() end
  local list = {}
  for _, slot in ipairs(SLOTS) do
    local row = Evaluate(slot, weights, level)
    if row then list[#list + 1] = row end
  end

  local atBest = 0
  for _, row in ipairs(list) do if row.state == "best" or row.state == "level" then atBest = atBest + 1 end end
  header.count:SetText(#list > 0 and string.format(Lx("ENCH_COUNT_FMT", "%d of %d at their best"), atBest, #list) or "")

  empty:SetShown(#list == 0)
  empty:SetText(Lx("ENCH_EMPTY", "Nothing you're wearing can be enchanted with Enchanting yet."))

  local y = 6 + math.ceil(notice:GetStringHeight() or 12) + 10
  for i, row in ipairs(list) do
    local r = Row(i)
    r.key = row.slot.token
    r.link = row.link
    local name, _, q, _, _, _, _, _, _, icon = ItemInfo(row.link)
    r.icon:Set(icon or GetInventoryItemTexture("player", GetInventorySlotInfo(row.slot.token)), T.Quality(q or 1))
    local slotLabel = _G[row.slot.label] or row.slot.label
    r.title:SetText(T.Wrap("muted", slotLabel .. "  ") .. T.Wrap(T.Quality(q or 1), name or ""))

    local st = STATE[row.state]
    r.status:SetText(T.Wrap(st[3], Lx(st[1], st[2])))
    r.mark:SetShown(row.state == "upgrade" or row.state == "missing")
    W.SetColor(r.mark, row.state == "missing" and "amber" or "brass")

    local nowText
    if row.effect == 0 then
      nowText = T.Wrap("amber", Lx("ENCH_NONE", "No enchant"))
    elseif row.curSpell then
      nowText = T.Wrap("bone", SpellName(row.curSpell))
    else
      nowText = T.Wrap("muted", Lx("ENCH_OTHER", "Enchanted, not by Enchanting"))
    end
    r.now:SetText(T.Wrap("muted", Lx("ENCH_NOW", "Now:") .. " ") .. nowText)

    local h = 10 + 18 + 4 + 15 + 3 + 15
    r.bestSpell = nil
    if row.state == "none" then
      r.best:SetText(T.Wrap("muted", Lx("ENCH_NO_OPTION", "No Enchanting enchant at your level helps your spec here")))
      r.diff:SetText("")
    elseif row.state == "best" then
      r.best:SetText(T.Wrap("gain", Lx("ENCH_IS_BEST", "This is the best enchant for your spec")))
      r.diff:SetText("")
    elseif row.state == "level" then
      r.best:SetText(T.Wrap("gain", Lx("ENCH_IS_BEST_LEVEL", "Nothing better until a higher level")))
      r.diff:SetText("")
    else
      r.bestSpell = row.best.spell
      r.best:SetText(T.Wrap("muted", Lx("ENCH_BEST", "Best:") .. " ") .. T.Wrap("brassLight", SpellName(row.best.spell)))
      local parts = MakersPath.UI.StatDiffParts and MakersPath.UI.StatDiffParts(row.curStats or {}, row.best.stats, 3) or {}
      local text = table.concat(parts, "   ")
      if row.best.est then text = text .. "  " .. T.Wrap("muted", Lx("ENCH_ESTIMATE", "(estimated value)")) end
      if row.effect > 0 and not row.curSpell then text = T.Wrap("amber", Lx("ENCH_REPLACES", "Replaces your current enchant")) .. "   " .. text end
      r.diff:SetText(text)
      h = h + 3 + 14
    end

    local open = expanded[r.key] and row.best ~= nil
    if open then
      r.detail:ClearAllPoints()
      r.detail:SetPoint("TOPLEFT", (r.diff:GetText() or "") ~= "" and r.diff or r.best, "BOTTOMLEFT", 0, -8)
      r.detail:SetPoint("RIGHT", -12, 0)
      r.detail:Show()
      h = h + 8 + LayoutDetail(r, row)
    else
      r.detail:Hide()
    end
    h = h + 10

    r:SetHeight(h)
    r:ClearAllPoints()
    r:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -y)
    r:SetPoint("RIGHT", content, "RIGHT", -14, 0)
    r:Show()
    y = y + h + 6
  end
  content:SetHeight(math.max(1, y))
  bar:Update()
end

do
  local queued = false
  function MakersPath.UI.QueueEnchantsRefresh()
    if queued or not frame:IsShown() then return end
    queued = true
    C_Timer.After(0.2, function()
      queued = false
      MakersPath.UI.RefreshEnchants()
    end)
  end
end

function MakersPath.UI.ToggleEnchants()
  if frame:IsShown() then frame:Hide() else frame:Show() end
end

frame:SetScript("OnShow", function() MakersPath.UI.RefreshEnchants() end)
scroll:SetScript("OnSizeChanged", function() MakersPath.UI.QueueEnchantsRefresh() end)

do
  local ef = CreateFrame("Frame")
  ef:RegisterEvent("ADDON_LOADED")
  ef:RegisterEvent("PLAYER_LOGIN")
  ef:RegisterEvent("PLAYER_EQUIPMENT_CHANGED")
  ef:RegisterEvent("UNIT_INVENTORY_CHANGED")
  ef:RegisterEvent("BAG_UPDATE_DELAYED")
  ef:RegisterEvent("PLAYER_LEVEL_UP")
  ef:RegisterEvent("SKILL_LINES_CHANGED")
  ef:RegisterEvent("GET_ITEM_INFO_RECEIVED")
  ef:SetScript("OnEvent", function(_, ev, arg1)
    if ev == "ADDON_LOADED" then
      if arg1 ~= ADDON then return end
      MakersPathDB = MakersPathDB or {}
      MakersPathDB.ui = MakersPathDB.ui or {}
      ApplyScale(MakersPathDB.ui.enchantsScale or 1.0)
      local pos = MakersPathDB.ui.enchants
      frame:ClearAllPoints()
      if pos and pos.point then
        frame:SetPoint(pos.point, UIParent, pos.relPoint or pos.point, pos.x or 0, pos.y or 0)
      else
        frame:SetPoint("CENTER")
      end
    elseif ev == "PLAYER_LOGIN" then
      local RT = MakersPath.WeightsRT
      if RT and RT.Invalidate and not RT._enchantsHooked then
        RT._enchantsHooked = true
        local orig = RT.Invalidate
        RT.Invalidate = function(...)
          local a, b, c = orig(...)
          MakersPath.UI.QueueEnchantsRefresh()
          return a, b, c
        end
      end
    elseif ev == "UNIT_INVENTORY_CHANGED" then
      if arg1 == "player" then MakersPath.UI.QueueEnchantsRefresh() end
    else
      MakersPath.UI.QueueEnchantsRefresh()
    end
  end)
end

SLASH_MPENCHANTS1 = "/mpenchants"
SLASH_MPENCHANTS2 = "/mpench"
SlashCmdList["MPENCHANTS"] = function() MakersPath.UI.ToggleEnchants() end
