local _, MakersPath = ...
MakersPath = MakersPath or {}
MakersPath.Professions = MakersPath.Professions or {}

local FOREVER_RECIPES = {
	[129] = {
		[470349] = {
			["name"] = "Dense Runecloth Bandage",
			["spell"] = 470349,
			["productid"] = 232433,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 14530,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1230117] = {
			["name"] = "First Aid Kit",
			["spell"] = 1230117,
			["productid"] = 279968,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 1251,
				},
				{
					["num"] = 1,
					["id"] = 159,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1244431] = {
			["name"] = "Minor Healing Potion",
			["spell"] = 1244431,
			["productid"] = 118,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3371,
				},
				{
					["num"] = 1,
					["id"] = 2678,
				},
				{
					["num"] = 1,
					["id"] = 2447,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1244432] = {
			["name"] = "Lesser Healing Potion",
			["spell"] = 1244432,
			["productid"] = 858,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3371,
				},
				{
					["num"] = 2,
					["id"] = 2678,
				},
				{
					["num"] = 1,
					["id"] = 2450,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1244433] = {
			["name"] = "Healing Potion",
			["spell"] = 1244433,
			["productid"] = 929,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 1,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 2453,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1244434] = {
			["name"] = "Greater Healing Potion",
			["spell"] = 1244434,
			["productid"] = 1710,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 3,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 3357,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1244435] = {
			["name"] = "Superior Healing Potion",
			["spell"] = 1244435,
			["productid"] = 3928,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 1,
					["id"] = 3713,
				},
				{
					["num"] = 1,
					["id"] = 8838,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1244436] = {
			["name"] = "Major Healing Potion",
			["spell"] = 1244436,
			["productid"] = 13446,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
				{
					["num"] = 1,
					["id"] = 13464,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1259341] = {
			["name"] = "Potent Anti-Venom",
			["spell"] = 1259341,
			["productid"] = 255715,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 255645,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1259342] = {
			["name"] = "Simple Poultice",
			["spell"] = 1259342,
			["productid"] = 255716,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3174,
				},
				{
					["num"] = 1,
					["id"] = 2678,
				},
				{
					["num"] = 1,
					["id"] = 2723,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1259343] = {
			["name"] = "Clever Poultice",
			["spell"] = 1259343,
			["productid"] = 255717,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1468,
				},
				{
					["num"] = 1,
					["id"] = 3713,
				},
				{
					["num"] = 1,
					["id"] = 2686,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "150",
		},
		[1259344] = {
			["name"] = "Superior Poultice",
			["spell"] = 1259344,
			["productid"] = 255718,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 7070,
				},
				{
					["num"] = 1,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 2596,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1259345] = {
			["name"] = "Powerful Poultice",
			["spell"] = 1259345,
			["productid"] = 255719,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 7080,
				},
				{
					["num"] = 1,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 2594,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1259347] = {
			["name"] = "Woolen Tourniquet",
			["spell"] = 1259347,
			["productid"] = 255720,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2592,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "110",
		},
		[1259348] = {
			["name"] = "Leather Tourniquet",
			["spell"] = 1259348,
			["productid"] = 255721,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1259349] = {
			["name"] = "Surgical Tourniquet",
			["spell"] = 1259349,
			["productid"] = 255722,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 14047,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1262996] = {
			["name"] = "Toxin Study",
			["spell"] = 1262996,
			["productid"] = 279940,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6452,
				},
				{
					["num"] = 2,
					["id"] = 8544,
				},
				{
					["num"] = 2,
					["id"] = 4470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263001] = {
			["name"] = "Plague Doctor's Laboratory",
			["spell"] = 1263001,
			["productid"] = 279951,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4470,
				},
				{
					["num"] = 2,
					["id"] = 6453,
				},
				{
					["num"] = 5,
					["id"] = 14530,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
	},
	[164] = {
		[427061] = {
			["name"] = "Mantle of the Second War",
			["spell"] = 427061,
			["productid"] = 210773,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 1206,
				},
				{
					["num"] = 2,
					["id"] = 1705,
				},
				{
					["num"] = 2,
					["id"] = 5500,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[429348] = {
			["name"] = "Shifting Silver Breastplate",
			["spell"] = 429348,
			["productid"] = 210794,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2870,
				},
				{
					["num"] = 1,
					["id"] = 211422,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[430397] = {
			["name"] = "Blackfathom Sharpening Stone",
			["spell"] = 430397,
			["productid"] = 211845,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2863,
				},
				{
					["num"] = 1,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[435906] = {
			["name"] = "Reflective Truesilver Braincage",
			["spell"] = 435906,
			["productid"] = 215167,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 25,
					["id"] = 3860,
				},
				{
					["num"] = 4,
					["id"] = 213376,
				},
				{
					["num"] = 2,
					["id"] = 213379,
				},
				{
					["num"] = 1,
					["id"] = 213383,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435908] = {
			["name"] = "Tempered Interference-Negating Helmet",
			["spell"] = 435908,
			["productid"] = 215161,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 25,
					["id"] = 3860,
				},
				{
					["num"] = 4,
					["id"] = 213376,
				},
				{
					["num"] = 1,
					["id"] = 213379,
				},
				{
					["num"] = 2,
					["id"] = 213369,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435910] = {
			["name"] = "Low-Background Truesilver Plates",
			["spell"] = 435910,
			["productid"] = 213376,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6037,
				},
				{
					["num"] = 5,
					["id"] = 213373,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[439120] = {
			["name"] = "Golden Scale Gauntlets",
			["spell"] = 439120,
			["productid"] = 217273,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3577,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 3864,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[439122] = {
			["name"] = "Golden Scale Boots",
			["spell"] = 439122,
			["productid"] = 217275,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3577,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 3864,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[439124] = {
			["name"] = "Golden Scale Cuirass",
			["spell"] = 439124,
			["productid"] = 217277,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[439126] = {
			["name"] = "Golden Scale Coif",
			["spell"] = 439126,
			["productid"] = 217279,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[439128] = {
			["name"] = "Moonsteel Broadsword",
			["spell"] = 439128,
			["productid"] = 217281,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3466,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 3,
					["id"] = 1705,
				},
				{
					["num"] = 3,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[439130] = {
			["name"] = "Golden Scale Shoulders",
			["spell"] = 439130,
			["productid"] = 217283,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 1,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[439132] = {
			["name"] = "Golden Scale Leggings",
			["spell"] = 439132,
			["productid"] = 217285,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 1,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[446179] = {
			["name"] = "Shoulderplates of Dread",
			["spell"] = 446179,
			["productid"] = 220738,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446188] = {
			["name"] = "Fearmonger's Shoulderguards",
			["spell"] = 446188,
			["productid"] = 220740,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446191] = {
			["name"] = "Baleful Pauldrons",
			["spell"] = 446191,
			["productid"] = 220739,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[460460] = {
			["name"] = "Sulfuron Hammer",
			["spell"] = 460460,
			["productid"] = 227684,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 17203,
				},
				{
					["num"] = 20,
					["id"] = 11371,
				},
				{
					["num"] = 50,
					["id"] = 12360,
				},
				{
					["num"] = 25,
					["id"] = 7078,
				},
				{
					["num"] = 10,
					["id"] = 11382,
				},
				{
					["num"] = 10,
					["id"] = 17011,
				},
				{
					["num"] = 10,
					["id"] = 17010,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "315",
		},
		[461647] = {
			["name"] = "Skyrider's Masterwork Stormhammer",
			["spell"] = 461647,
			["productid"] = 227886,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12794,
				},
				{
					["num"] = 10,
					["id"] = 18262,
				},
				{
					["num"] = 15,
					["id"] = 12360,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461651] = {
			["name"] = "Fiery Plate Gauntlets of the Hidden Technique",
			["spell"] = 461651,
			["productid"] = 227865,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 6,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 7078,
				},
				{
					["num"] = 4,
					["id"] = 7910,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[461667] = {
			["name"] = "Tempered Dark Iron Plate",
			["spell"] = 461667,
			["productid"] = 227871,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 11371,
				},
				{
					["num"] = 8,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[461669] = {
			["name"] = "Refined Arcanite Champion",
			["spell"] = 461669,
			["productid"] = 228125,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12790,
				},
				{
					["num"] = 10,
					["id"] = 18262,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461671] = {
			["name"] = "Stronger-hold Gauntlets",
			["spell"] = 461671,
			["productid"] = 227885,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 12360,
				},
				{
					["num"] = 20,
					["id"] = 12655,
				},
				{
					["num"] = 10,
					["id"] = 7076,
				},
				{
					["num"] = 4,
					["id"] = 12361,
				},
				{
					["num"] = 4,
					["id"] = 12799,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461675] = {
			["name"] = "Refined Arcanite Reaper",
			["spell"] = 461675,
			["productid"] = 227845,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12784,
				},
				{
					["num"] = 10,
					["id"] = 18262,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461712] = {
			["name"] = "Refined Hammer of the Titans",
			["spell"] = 461712,
			["productid"] = 228230,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12796,
				},
				{
					["num"] = 10,
					["id"] = 18262,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461714] = {
			["name"] = "Desecration",
			["spell"] = 461714,
			["productid"] = 227857,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 16,
					["id"] = 12662,
				},
				{
					["num"] = 8,
					["id"] = 12808,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
				{
					["num"] = 2,
					["id"] = 12644,
				},
				{
					["num"] = 4,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461716] = {
			["name"] = "Deadly Heartseeker",
			["spell"] = 461716,
			["productid"] = 227884,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 12360,
				},
				{
					["num"] = 10,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 7910,
				},
				{
					["num"] = 6,
					["id"] = 12800,
				},
				{
					["num"] = 6,
					["id"] = 12799,
				},
				{
					["num"] = 4,
					["id"] = 12644,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461718] = {
			["name"] = "Tranquility",
			["spell"] = 461718,
			["productid"] = 227881,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 4,
					["id"] = 12804,
				},
				{
					["num"] = 2,
					["id"] = 12799,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
				{
					["num"] = 1,
					["id"] = 12364,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[461730] = {
			["name"] = "Hardened Frostguard",
			["spell"] = 461730,
			["productid"] = 227887,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12797,
				},
				{
					["num"] = 10,
					["id"] = 18262,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461733] = {
			["name"] = "Finely-Enchanted Battlehammer",
			["spell"] = 461733,
			["productid"] = 227880,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 6,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 12364,
				},
				{
					["num"] = 4,
					["id"] = 12804,
				},
				{
					["num"] = 4,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[461735] = {
			["name"] = "Invincible Mail",
			["spell"] = 461735,
			["productid"] = 227876,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 30,
					["id"] = 12655,
				},
				{
					["num"] = 6,
					["id"] = 12364,
				},
				{
					["num"] = 6,
					["id"] = 12800,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461737] = {
			["name"] = "Tempest Gauntlets",
			["spell"] = 461737,
			["productid"] = 227870,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 12655,
				},
				{
					["num"] = 4,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461739] = {
			["name"] = "Warcrest of the Great Chief",
			["spell"] = 461739,
			["productid"] = 227872,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 12655,
				},
				{
					["num"] = 60,
					["id"] = 8168,
				},
				{
					["num"] = 6,
					["id"] = 12799,
				},
				{
					["num"] = 2,
					["id"] = 12364,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461743] = {
			["name"] = "Sageblade of the Archmagus",
			["spell"] = 461743,
			["productid"] = 227850,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 12360,
				},
				{
					["num"] = 2,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 13512,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213481] = {
			["name"] = "Razorspike Headcage",
			["spell"] = 1213481,
			["productid"] = 233795,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 12360,
				},
				{
					["num"] = 3,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
				{
					["num"] = 10,
					["id"] = 8146,
				},
				{
					["num"] = 4,
					["id"] = 234006,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213484] = {
			["name"] = "Razorspike Shoulderplate",
			["spell"] = 1213484,
			["productid"] = 233793,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 12360,
				},
				{
					["num"] = 3,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
				{
					["num"] = 10,
					["id"] = 8146,
				},
				{
					["num"] = 4,
					["id"] = 234006,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213490] = {
			["name"] = "Razorspike Battleplate",
			["spell"] = 1213490,
			["productid"] = 233492,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12360,
				},
				{
					["num"] = 4,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
				{
					["num"] = 10,
					["id"] = 8146,
				},
				{
					["num"] = 8,
					["id"] = 234006,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213492] = {
			["name"] = "Obsidian Reaver",
			["spell"] = 1213492,
			["productid"] = 233491,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12360,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 4,
					["id"] = 20873,
				},
				{
					["num"] = 2,
					["id"] = 20882,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213498] = {
			["name"] = "Obsidian Champion",
			["spell"] = 1213498,
			["productid"] = 233490,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12360,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 4,
					["id"] = 20872,
				},
				{
					["num"] = 2,
					["id"] = 20879,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213500] = {
			["name"] = "Obsidian Destroyer",
			["spell"] = 1213500,
			["productid"] = 233796,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12360,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 8,
					["id"] = 234004,
				},
				{
					["num"] = 4,
					["id"] = 20873,
				},
				{
					["num"] = 4,
					["id"] = 20872,
				},
				{
					["num"] = 2,
					["id"] = 20875,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213502] = {
			["name"] = "Obsidian Stormhammer",
			["spell"] = 1213502,
			["productid"] = 233797,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 5,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 3,
					["id"] = 20871,
				},
				{
					["num"] = 2,
					["id"] = 20878,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213504] = {
			["name"] = "Obsidian Sageblade",
			["spell"] = 1213504,
			["productid"] = 233798,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 3,
					["id"] = 234004,
				},
				{
					["num"] = 3,
					["id"] = 20871,
				},
				{
					["num"] = 2,
					["id"] = 20877,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213506] = {
			["name"] = "Obsidian Defender",
			["spell"] = 1213506,
			["productid"] = 233801,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 3,
					["id"] = 20872,
				},
				{
					["num"] = 3,
					["id"] = 20871,
				},
				{
					["num"] = 2,
					["id"] = 20874,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213643] = {
			["name"] = "Obsidian Grinding Stone",
			["spell"] = 1213643,
			["productid"] = 234004,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 22202,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213709] = {
			["name"] = "Ironvine Belt",
			["spell"] = 1213709,
			["productid"] = 234288,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12655,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213711] = {
			["name"] = "Ironvine Gloves",
			["spell"] = 1213711,
			["productid"] = 234290,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 12655,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
				{
					["num"] = 2,
					["id"] = 12803,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213715] = {
			["name"] = "Ironvine Breastplate",
			["spell"] = 1213715,
			["productid"] = 234292,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 12655,
				},
				{
					["num"] = 8,
					["id"] = 19726,
				},
				{
					["num"] = 8,
					["id"] = 12360,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213746] = {
			["name"] = "Heavy Obsidian Belt",
			["spell"] = 1213746,
			["productid"] = 234319,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 22202,
				},
				{
					["num"] = 4,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 7076,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213748] = {
			["name"] = "Light Obsidian Belt",
			["spell"] = 1213748,
			["productid"] = 234321,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 22202,
				},
				{
					["num"] = 6,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214137] = {
			["name"] = "Obsidian Heartseeker",
			["spell"] = 1214137,
			["productid"] = 234428,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 3,
					["id"] = 20871,
				},
				{
					["num"] = 3,
					["id"] = 20867,
				},
				{
					["num"] = 2,
					["id"] = 20876,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214257] = {
			["name"] = "Black Grasp of the Destroyer",
			["spell"] = 1214257,
			["productid"] = 234086,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 22203,
				},
				{
					["num"] = 24,
					["id"] = 22202,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 13512,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214270] = {
			["name"] = "Jagged Obsidian Shield",
			["spell"] = 1214270,
			["productid"] = 234459,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 22203,
				},
				{
					["num"] = 24,
					["id"] = 22202,
				},
				{
					["num"] = 8,
					["id"] = 12655,
				},
				{
					["num"] = 4,
					["id"] = 7076,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214274] = {
			["name"] = "Obsidian Mail Tunic",
			["spell"] = 1214274,
			["productid"] = 234460,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 22203,
				},
				{
					["num"] = 36,
					["id"] = 22202,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 10,
					["id"] = 12809,
				},
				{
					["num"] = 4,
					["id"] = 12800,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214309] = {
			["name"] = "Dreamscale Visor",
			["spell"] = 1214309,
			["productid"] = 234487,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12360,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
				{
					["num"] = 8,
					["id"] = 8146,
				},
				{
					["num"] = 8,
					["id"] = 20381,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1215507] = {
			["name"] = "Thick Obsidian Breastplate",
			["spell"] = 1215507,
			["productid"] = 235040,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 22203,
				},
				{
					["num"] = 40,
					["id"] = 22202,
				},
				{
					["num"] = 12,
					["id"] = 12655,
				},
				{
					["num"] = 10,
					["id"] = 7076,
				},
				{
					["num"] = 4,
					["id"] = 12364,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223787] = {
			["name"] = "Icebane Breastplate",
			["spell"] = 1223787,
			["productid"] = 236695,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 236656,
				},
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 4,
					["id"] = 7080,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223789] = {
			["name"] = "Icebane Gauntlets",
			["spell"] = 1223789,
			["productid"] = 236697,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 12,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223791] = {
			["name"] = "Icebane Bracers",
			["spell"] = 1223791,
			["productid"] = 236696,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 236656,
				},
				{
					["num"] = 12,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1224631] = {
			["name"] = "Scarlet Soldier's Helmet",
			["spell"] = 1224631,
			["productid"] = 238288,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 2,
					["id"] = 12811,
				},
				{
					["num"] = 24,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224632] = {
			["name"] = "Scarlet Soldier's Spaulders",
			["spell"] = 1224632,
			["productid"] = 238289,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 20,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224633] = {
			["name"] = "Scarlet Soldier's Chestplate",
			["spell"] = 1224633,
			["productid"] = 238290,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 24,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224635] = {
			["name"] = "Scarlet Soldier's Protectors",
			["spell"] = 1224635,
			["productid"] = 238291,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224636] = {
			["name"] = "Scarlet Soldier's Grips",
			["spell"] = 1224636,
			["productid"] = 238292,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 20,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1224637] = {
			["name"] = "Scarlet Soldier's Waistguard",
			["spell"] = 1224637,
			["productid"] = 238293,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 20,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224638] = {
			["name"] = "Scarlet Soldier's Legplates",
			["spell"] = 1224638,
			["productid"] = 238294,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 20,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1224639] = {
			["name"] = "Scarlet Soldier's Stompers",
			["spell"] = 1224639,
			["productid"] = 238295,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 20,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1230171] = {
			["name"] = "Sharpening Wheel",
			["spell"] = 1230171,
			["productid"] = 279944,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2835,
				},
				{
					["num"] = 1,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1245287] = {
			["name"] = "Copper Rod",
			["spell"] = 1245287,
			["productid"] = 6217,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1252229] = {
			["name"] = "Gemmed Copper Boots",
			["spell"] = 1252229,
			["productid"] = 250620,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 2,
					["id"] = 818,
				},
				{
					["num"] = 2,
					["id"] = 774,
				},
				{
					["num"] = 4,
					["id"] = 2318,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1252230] = {
			["name"] = "Strange Copper Boots",
			["spell"] = 1252230,
			["productid"] = 250621,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 10940,
				},
				{
					["num"] = 2,
					["id"] = 2318,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1252231] = {
			["name"] = "Glowing Copper Boots",
			["spell"] = 1252231,
			["productid"] = 250482,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 10938,
				},
				{
					["num"] = 2,
					["id"] = 2318,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1252232] = {
			["name"] = "Sterling Silver Boots",
			["spell"] = 1252232,
			["productid"] = 250483,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 2,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252233] = {
			["name"] = "Sterling Silver Leggings",
			["spell"] = 1252233,
			["productid"] = 250484,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 2840,
				},
				{
					["num"] = 3,
					["id"] = 3478,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1252234] = {
			["name"] = "Sterling Silver Gauntlet",
			["spell"] = 1252234,
			["productid"] = 250485,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1252235] = {
			["name"] = "Sterling Silver Shoulders",
			["spell"] = 1252235,
			["productid"] = 250486,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 2840,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252236] = {
			["name"] = "Sterling Silver Breastplate",
			["spell"] = 1252236,
			["productid"] = 250487,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 2840,
				},
				{
					["num"] = 3,
					["id"] = 3478,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252237] = {
			["name"] = "Veteran's Chain Shirt",
			["spell"] = 1252237,
			["productid"] = 250488,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252238] = {
			["name"] = "Guard's Chain Shirt",
			["spell"] = 1252238,
			["productid"] = 250489,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252239] = {
			["name"] = "Protector's Chain Shirt",
			["spell"] = 1252239,
			["productid"] = 250490,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252240] = {
			["name"] = "Acolyte's Chain Shirt",
			["spell"] = 1252240,
			["productid"] = 250491,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252241] = {
			["name"] = "Crusader's Chain Shirt",
			["spell"] = 1252241,
			["productid"] = 250492,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252242] = {
			["name"] = "Veteran's Chain Leggings",
			["spell"] = 1252242,
			["productid"] = 250493,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1252243] = {
			["name"] = "Guard's Chain Leggings",
			["spell"] = 1252243,
			["productid"] = 250494,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1252244] = {
			["name"] = "Protector's Chain Leggings",
			["spell"] = 1252244,
			["productid"] = 250495,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1252245] = {
			["name"] = "Acolyte's Chain Leggings",
			["spell"] = 1252245,
			["productid"] = 250496,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1252246] = {
			["name"] = "Crusader's Chain Leggings",
			["spell"] = 1252246,
			["productid"] = 250497,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1252247] = {
			["name"] = "Veteran's Chain Helm",
			["spell"] = 1252247,
			["productid"] = 250498,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252248] = {
			["name"] = "Guard's Chain Helm",
			["spell"] = 1252248,
			["productid"] = 250499,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252249] = {
			["name"] = "Protector's Chain Helm",
			["spell"] = 1252249,
			["productid"] = 250500,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252250] = {
			["name"] = "Acolyte's Chain Helm",
			["spell"] = 1252250,
			["productid"] = 250501,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252251] = {
			["name"] = "Crusader's Chain Helm",
			["spell"] = 1252251,
			["productid"] = 250502,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1252252] = {
			["name"] = "Veteran's Boots",
			["spell"] = 1252252,
			["productid"] = 250503,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 5,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1252253] = {
			["name"] = "Guard's Boots",
			["spell"] = 1252253,
			["productid"] = 250504,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 5,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1252254] = {
			["name"] = "Protector's Boots",
			["spell"] = 1252254,
			["productid"] = 250505,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 5,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1252255] = {
			["name"] = "Acolyte's Boots",
			["spell"] = 1252255,
			["productid"] = 250506,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 5,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1252256] = {
			["name"] = "Crusader's Boots",
			["spell"] = 1252256,
			["productid"] = 250507,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 5,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1252257] = {
			["name"] = "Veteran's Gloves",
			["spell"] = 1252257,
			["productid"] = 250508,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 3,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252258] = {
			["name"] = "Guard's Gloves",
			["spell"] = 1252258,
			["productid"] = 250509,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 3,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252259] = {
			["name"] = "Protector's Gloves",
			["spell"] = 1252259,
			["productid"] = 250510,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 3,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252260] = {
			["name"] = "Acolyte's Gloves",
			["spell"] = 1252260,
			["productid"] = 250511,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 3,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252261] = {
			["name"] = "Crusader's Gloves",
			["spell"] = 1252261,
			["productid"] = 250512,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 3,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252262] = {
			["name"] = "Veteran's Chain Belt",
			["spell"] = 1252262,
			["productid"] = 250513,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252263] = {
			["name"] = "Guard's Chain Belt",
			["spell"] = 1252263,
			["productid"] = 250514,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252264] = {
			["name"] = "Protector's Chain Belt",
			["spell"] = 1252264,
			["productid"] = 250515,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252265] = {
			["name"] = "Acolyte's Chain Belt",
			["spell"] = 1252265,
			["productid"] = 250516,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252266] = {
			["name"] = "Crusader's Chain Belt",
			["spell"] = 1252266,
			["productid"] = 250517,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1252267] = {
			["name"] = "Veteran's Silvered Chain Shirt",
			["spell"] = 1252267,
			["productid"] = 250518,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 5,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252268] = {
			["name"] = "Guard's Silvered Chain Shirt",
			["spell"] = 1252268,
			["productid"] = 250519,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 5,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252269] = {
			["name"] = "Protector's Silvered Chain Shirt",
			["spell"] = 1252269,
			["productid"] = 250520,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 5,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252270] = {
			["name"] = "Acolyte's Silvered Chain Shirt",
			["spell"] = 1252270,
			["productid"] = 250521,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 5,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252271] = {
			["name"] = "Crusader's Silvered Chain Shirt",
			["spell"] = 1252271,
			["productid"] = 250522,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 5,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1252272] = {
			["name"] = "Veteran's Silvered Chain Leggings",
			["spell"] = 1252272,
			["productid"] = 250523,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 8,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252273] = {
			["name"] = "Guard's Silvered Chain Leggings",
			["spell"] = 1252273,
			["productid"] = 250524,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 8,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252274] = {
			["name"] = "Protector's Silvered Chain Leggings",
			["spell"] = 1252274,
			["productid"] = 250525,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 8,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252275] = {
			["name"] = "Acolyte's Silvered Chain Leggings",
			["spell"] = 1252275,
			["productid"] = 250526,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 8,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252276] = {
			["name"] = "Crusader's Silvered Chain Leggings",
			["spell"] = 1252276,
			["productid"] = 250527,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 2841,
				},
				{
					["num"] = 8,
					["id"] = 3478,
				},
				{
					["num"] = 6,
					["id"] = 2842,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 8,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252277] = {
			["name"] = "Veteran's Silvered Chain Helm",
			["spell"] = 1252277,
			["productid"] = 250528,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 6,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252278] = {
			["name"] = "Guard's Silvered Chain Helm",
			["spell"] = 1252278,
			["productid"] = 250529,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252279] = {
			["name"] = "Protector's Silvered Chain Helm",
			["spell"] = 1252279,
			["productid"] = 250530,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 6,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252280] = {
			["name"] = "Acolyte's Silvered Chain Helm",
			["spell"] = 1252280,
			["productid"] = 250531,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 6,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252281] = {
			["name"] = "Crusader's Silvered Chain Helm",
			["spell"] = 1252281,
			["productid"] = 250532,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 2841,
				},
				{
					["num"] = 6,
					["id"] = 3478,
				},
				{
					["num"] = 4,
					["id"] = 2842,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 6,
					["id"] = 10938,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252282] = {
			["name"] = "Hard Gold Cuirass",
			["spell"] = 1252282,
			["productid"] = 250533,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 3577,
				},
				{
					["num"] = 3,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[1252283] = {
			["name"] = "Hard Gold Boots",
			["spell"] = 1252283,
			["productid"] = 250534,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1252284] = {
			["name"] = "Hard Gold Bracers",
			["spell"] = 1252284,
			["productid"] = 250535,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3577,
				},
				{
					["num"] = 1,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1252285] = {
			["name"] = "Hard Gold Leggings",
			["spell"] = 1252285,
			["productid"] = 250536,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[1252286] = {
			["name"] = "Hard Gold Coif",
			["spell"] = 1252286,
			["productid"] = 250537,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1252287] = {
			["name"] = "Hard Gold Gauntlet",
			["spell"] = 1252287,
			["productid"] = 250538,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252288] = {
			["name"] = "Hard Gold Pauldrons",
			["spell"] = 1252288,
			["productid"] = 250539,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252289] = {
			["name"] = "Shining Mithril Breastplate",
			["spell"] = 1252289,
			["productid"] = 250540,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3860,
				},
				{
					["num"] = 9,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1252290] = {
			["name"] = "Shining Mithril Pauldrons",
			["spell"] = 1252290,
			["productid"] = 250541,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3860,
				},
				{
					["num"] = 3,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 4304,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1252291] = {
			["name"] = "Shining Mithril Boots",
			["spell"] = 1252291,
			["productid"] = 250542,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3860,
				},
				{
					["num"] = 3,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 4304,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1252292] = {
			["name"] = "Shining Mithril Helm",
			["spell"] = 1252292,
			["productid"] = 250543,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3860,
				},
				{
					["num"] = 9,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 7075,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1252293] = {
			["name"] = "Shining Mithril Pants",
			["spell"] = 1252293,
			["productid"] = 250544,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3860,
				},
				{
					["num"] = 9,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 7075,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1252294] = {
			["name"] = "Shining Mithril Gauntlet",
			["spell"] = 1252294,
			["productid"] = 250545,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 3860,
				},
				{
					["num"] = 6,
					["id"] = 6037,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 7909,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1252295] = {
			["name"] = "Officer's Boots",
			["spell"] = 1252295,
			["productid"] = 250546,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1252296] = {
			["name"] = "Sentinel's Boots",
			["spell"] = 1252296,
			["productid"] = 250547,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 8831,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1252297] = {
			["name"] = "Warder's Boots",
			["spell"] = 1252297,
			["productid"] = 250548,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1252298] = {
			["name"] = "Prefect's Boots",
			["spell"] = 1252298,
			["productid"] = 250549,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1252299] = {
			["name"] = "Justicar's Boots",
			["spell"] = 1252299,
			["productid"] = 250550,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1252300] = {
			["name"] = "Officer's Gloves",
			["spell"] = 1252300,
			["productid"] = 250551,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1252301] = {
			["name"] = "Sentinel's Gloves",
			["spell"] = 1252301,
			["productid"] = 250552,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 8831,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1252302] = {
			["name"] = "Warder's Gloves",
			["spell"] = 1252302,
			["productid"] = 250553,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1252303] = {
			["name"] = "Prefect's Gloves",
			["spell"] = 1252303,
			["productid"] = 250554,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1252304] = {
			["name"] = "Justicar's Gloves",
			["spell"] = 1252304,
			["productid"] = 250555,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1252305] = {
			["name"] = "Officer's Belt",
			["spell"] = 1252305,
			["productid"] = 250556,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252306] = {
			["name"] = "Sentinel's Belt",
			["spell"] = 1252306,
			["productid"] = 250557,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 8831,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252307] = {
			["name"] = "Warder's Belt",
			["spell"] = 1252307,
			["productid"] = 250558,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252308] = {
			["name"] = "Prefect's Belt",
			["spell"] = 1252308,
			["productid"] = 250559,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252309] = {
			["name"] = "Justicar's Belt",
			["spell"] = 1252309,
			["productid"] = 250560,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252310] = {
			["name"] = "Officer's Sabatons",
			["spell"] = 1252310,
			["productid"] = 250561,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 1529,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252311] = {
			["name"] = "Sentinel's Sabatons",
			["spell"] = 1252311,
			["productid"] = 250562,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 8831,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252312] = {
			["name"] = "Warder's Sabatons",
			["spell"] = 1252312,
			["productid"] = 250563,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 7971,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252313] = {
			["name"] = "Prefect's Sabatons",
			["spell"] = 1252313,
			["productid"] = 250564,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 13926,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252314] = {
			["name"] = "Justicar's Sabatons",
			["spell"] = 1252314,
			["productid"] = 250565,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 7079,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252315] = {
			["name"] = "Officer's Gauntlet",
			["spell"] = 1252315,
			["productid"] = 250566,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252316] = {
			["name"] = "Sentinel's Gauntlet",
			["spell"] = 1252316,
			["productid"] = 250567,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 4,
					["id"] = 8831,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252317] = {
			["name"] = "Warder's Gauntlet",
			["spell"] = 1252317,
			["productid"] = 250568,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 4,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252318] = {
			["name"] = "Prefect's Gauntlet",
			["spell"] = 1252318,
			["productid"] = 250569,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 4,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252319] = {
			["name"] = "Justicar's Gauntlet",
			["spell"] = 1252319,
			["productid"] = 250570,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 4,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252320] = {
			["name"] = "Officer's Waistguard",
			["spell"] = 1252320,
			["productid"] = 250571,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
				{
					["num"] = 10,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252321] = {
			["name"] = "Sentinel's Waistguard",
			["spell"] = 1252321,
			["productid"] = 250572,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
				{
					["num"] = 10,
					["id"] = 8831,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252322] = {
			["name"] = "Warder's Waistguard",
			["spell"] = 1252322,
			["productid"] = 250573,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
				{
					["num"] = 10,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252323] = {
			["name"] = "Prefect's Waistguard",
			["spell"] = 1252323,
			["productid"] = 250574,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
				{
					["num"] = 10,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252324] = {
			["name"] = "Justicar's Waistguard",
			["spell"] = 1252324,
			["productid"] = 250575,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
				{
					["num"] = 10,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252325] = {
			["name"] = "Officer's Pauldrons",
			["spell"] = 1252325,
			["productid"] = 250576,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 8,
					["id"] = 1529,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252326] = {
			["name"] = "Sentinel's Pauldrons",
			["spell"] = 1252326,
			["productid"] = 250577,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 8,
					["id"] = 8831,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252327] = {
			["name"] = "Warder's Pauldrons",
			["spell"] = 1252327,
			["productid"] = 250578,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 8,
					["id"] = 7971,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252328] = {
			["name"] = "Prefect's Pauldrons",
			["spell"] = 1252328,
			["productid"] = 250579,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 8,
					["id"] = 13926,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252329] = {
			["name"] = "Justicar's Pauldrons",
			["spell"] = 1252329,
			["productid"] = 250580,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 8,
					["id"] = 7079,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252330] = {
			["name"] = "Officer's Wristguards",
			["spell"] = 1252330,
			["productid"] = 250581,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 1529,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1252331] = {
			["name"] = "Sentinel's Wristguards",
			["spell"] = 1252331,
			["productid"] = 250582,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 8831,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1252332] = {
			["name"] = "Warder's Wristguards",
			["spell"] = 1252332,
			["productid"] = 250583,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 7971,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1252333] = {
			["name"] = "Prefect's Wristguards",
			["spell"] = 1252333,
			["productid"] = 250584,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 13926,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1252334] = {
			["name"] = "Justicar's Wristguards",
			["spell"] = 1252334,
			["productid"] = 250585,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 6,
					["id"] = 249432,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
				{
					["num"] = 6,
					["id"] = 7079,
				},
				{
					["num"] = 1,
					["id"] = 11139,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1252335] = {
			["name"] = "Blessed Plate Pauldrons",
			["spell"] = 1252335,
			["productid"] = 250586,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 12361,
				},
				{
					["num"] = 6,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252336] = {
			["name"] = "Blessed Plate Boots",
			["spell"] = 1252336,
			["productid"] = 250587,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 12361,
				},
				{
					["num"] = 6,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1252337] = {
			["name"] = "Blessed Plate Gauntlet",
			["spell"] = 1252337,
			["productid"] = 250588,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1252338] = {
			["name"] = "Imperial Plate Gauntlets",
			["spell"] = 1252338,
			["productid"] = 250589,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 7910,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1252339] = {
			["name"] = "Blessed Plate Bracers",
			["spell"] = 1252339,
			["productid"] = 250590,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1252340] = {
			["name"] = "Blessed Plate Leggings",
			["spell"] = 1252340,
			["productid"] = 250591,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1252341] = {
			["name"] = "Blessed Plate Belt",
			["spell"] = 1252341,
			["productid"] = 250592,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 12361,
				},
				{
					["num"] = 1,
					["id"] = 7071,
				},
				{
					["num"] = 6,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1252342] = {
			["name"] = "Blessed Plate Helm",
			["spell"] = 1252342,
			["productid"] = 250593,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1252343] = {
			["name"] = "Blessed Plate Chest",
			["spell"] = 1252343,
			["productid"] = 250594,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 36,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1252344] = {
			["name"] = "Enriched Thorium Breastplate",
			["spell"] = 1252344,
			["productid"] = 250595,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 251290,
				},
				{
					["num"] = 24,
					["id"] = 251291,
				},
				{
					["num"] = 4,
					["id"] = 7082,
				},
				{
					["num"] = 4,
					["id"] = 7078,
				},
				{
					["num"] = 4,
					["id"] = 249726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252345] = {
			["name"] = "Enriched Thorium Leggings",
			["spell"] = 1252345,
			["productid"] = 250596,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 251290,
				},
				{
					["num"] = 20,
					["id"] = 251291,
				},
				{
					["num"] = 6,
					["id"] = 7082,
				},
				{
					["num"] = 3,
					["id"] = 249726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252346] = {
			["name"] = "Enriched Thorium Helm",
			["spell"] = 1252346,
			["productid"] = 250597,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 251290,
				},
				{
					["num"] = 16,
					["id"] = 251291,
				},
				{
					["num"] = 6,
					["id"] = 7078,
				},
				{
					["num"] = 3,
					["id"] = 249726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252347] = {
			["name"] = "Champion's Legplates",
			["spell"] = 1252347,
			["productid"] = 250598,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 251290,
				},
				{
					["num"] = 20,
					["id"] = 251291,
				},
				{
					["num"] = 10,
					["id"] = 7082,
				},
				{
					["num"] = 2,
					["id"] = 13512,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252348] = {
			["name"] = "Stalwart Helm",
			["spell"] = 1252348,
			["productid"] = 250599,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 251290,
				},
				{
					["num"] = 80,
					["id"] = 12359,
				},
				{
					["num"] = 10,
					["id"] = 7910,
				},
				{
					["num"] = 4,
					["id"] = 12800,
				},
				{
					["num"] = 20,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252349] = {
			["name"] = "Martyr's Legplates",
			["spell"] = 1252349,
			["productid"] = 250600,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 251290,
				},
				{
					["num"] = 20,
					["id"] = 251291,
				},
				{
					["num"] = 10,
					["id"] = 7078,
				},
				{
					["num"] = 2,
					["id"] = 13511,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252350] = {
			["name"] = "Breastplate of Salvation",
			["spell"] = 1252350,
			["productid"] = 250601,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 251290,
				},
				{
					["num"] = 80,
					["id"] = 12359,
				},
				{
					["num"] = 10,
					["id"] = 12361,
				},
				{
					["num"] = 4,
					["id"] = 12800,
				},
				{
					["num"] = 20,
					["id"] = 12662,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252351] = {
			["name"] = "Brass Knuckles",
			["spell"] = 1252351,
			["productid"] = 250602,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 2880,
				},
				{
					["num"] = 2,
					["id"] = 3470,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
				{
					["num"] = 1,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1252352] = {
			["name"] = "Bronze Dory",
			["spell"] = 1252352,
			["productid"] = 250603,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2841,
				},
				{
					["num"] = 4,
					["id"] = 2880,
				},
				{
					["num"] = 1,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1252353] = {
			["name"] = "Iron Fists",
			["spell"] = 1252353,
			["productid"] = 250604,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3466,
				},
				{
					["num"] = 1,
					["id"] = 3486,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1252354] = {
			["name"] = "Steel Spear",
			["spell"] = 1252354,
			["productid"] = 250605,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3859,
				},
				{
					["num"] = 2,
					["id"] = 3466,
				},
				{
					["num"] = 1,
					["id"] = 7069,
				},
				{
					["num"] = 4,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1252355] = {
			["name"] = "Iron Morningstar",
			["spell"] = 1252355,
			["productid"] = 250606,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 3575,
				},
				{
					["num"] = 2,
					["id"] = 3466,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 3864,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[1252356] = {
			["name"] = "Mithril Shortsword",
			["spell"] = 1252356,
			["productid"] = 250607,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 3466,
				},
				{
					["num"] = 2,
					["id"] = 3486,
				},
				{
					["num"] = 4,
					["id"] = 1705,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1252357] = {
			["name"] = "Mithril Warhammer",
			["spell"] = 1252357,
			["productid"] = 250608,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 3864,
				},
				{
					["num"] = 1,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1252358] = {
			["name"] = "Mithril Claws",
			["spell"] = 1252358,
			["productid"] = 250609,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 3860,
				},
				{
					["num"] = 1,
					["id"] = 1529,
				},
				{
					["num"] = 1,
					["id"] = 7966,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1252359] = {
			["name"] = "Mithril Claymore",
			["spell"] = 1252359,
			["productid"] = 250610,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 3860,
				},
				{
					["num"] = 6,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1252360] = {
			["name"] = "Mithril Stiletto",
			["spell"] = 1252360,
			["productid"] = 250611,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 3860,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 1,
					["id"] = 7966,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1252361] = {
			["name"] = "Charged Mithril Battleaxe",
			["spell"] = 1252361,
			["productid"] = 250612,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 3860,
				},
				{
					["num"] = 6,
					["id"] = 7082,
				},
				{
					["num"] = 4,
					["id"] = 7966,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1252362] = {
			["name"] = "Thorium Greatmace",
			["spell"] = 1252362,
			["productid"] = 250613,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 251291,
				},
				{
					["num"] = 4,
					["id"] = 7076,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 2,
					["id"] = 12644,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252363] = {
			["name"] = "Thorium Cestus",
			["spell"] = 1252363,
			["productid"] = 250614,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 8,
					["id"] = 251291,
				},
				{
					["num"] = 4,
					["id"] = 7082,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 1,
					["id"] = 12644,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1252364] = {
			["name"] = "Thorium Poleaxe",
			["spell"] = 1252364,
			["productid"] = 250615,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 12359,
				},
				{
					["num"] = 6,
					["id"] = 251291,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1252365] = {
			["name"] = "Bold Dirk",
			["spell"] = 1252365,
			["productid"] = 250616,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12359,
				},
				{
					["num"] = 4,
					["id"] = 7082,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 4,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1252366] = {
			["name"] = "Stormcarver",
			["spell"] = 1252366,
			["productid"] = 250617,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 251290,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 2,
					["id"] = 12644,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252367] = {
			["name"] = "Bagh Nakh",
			["spell"] = 1252367,
			["productid"] = 250618,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 251290,
				},
				{
					["num"] = 10,
					["id"] = 251291,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 4,
					["id"] = 7910,
				},
				{
					["num"] = 4,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1252368] = {
			["name"] = "Legionite Glaive",
			["spell"] = 1252368,
			["productid"] = 250619,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 251290,
				},
				{
					["num"] = 8,
					["id"] = 251291,
				},
				{
					["num"] = 10,
					["id"] = 249726,
				},
				{
					["num"] = 4,
					["id"] = 248820,
				},
				{
					["num"] = 1,
					["id"] = 248822,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1263041] = {
			["name"] = "Anvil",
			["spell"] = 1263041,
			["productid"] = 279988,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 3478,
				},
				{
					["num"] = 2,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263073] = {
			["name"] = "Master Forge",
			["spell"] = 1263073,
			["productid"] = 279955,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273127,
				},
				{
					["num"] = 5,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1292945] = {
			["name"] = "Justice Leggings",
			["spell"] = 1292945,
			["productid"] = 273908,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 12360,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292946] = {
			["name"] = "Justice Gauntlets",
			["spell"] = 1292946,
			["productid"] = 273909,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292947] = {
			["name"] = "Justice Spaulders",
			["spell"] = 1292947,
			["productid"] = 273910,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292948] = {
			["name"] = "Justice Greaves",
			["spell"] = 1292948,
			["productid"] = 273911,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292949] = {
			["name"] = "Justice Legplates",
			["spell"] = 1292949,
			["productid"] = 273912,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 12360,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292950] = {
			["name"] = "Justice Gloves",
			["spell"] = 1292950,
			["productid"] = 273913,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292951] = {
			["name"] = "Justice Epaulets",
			["spell"] = 1292951,
			["productid"] = 273914,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292952] = {
			["name"] = "Justice Treads",
			["spell"] = 1292952,
			["productid"] = 273915,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292953] = {
			["name"] = "Justice Legguards",
			["spell"] = 1292953,
			["productid"] = 273916,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 12360,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292954] = {
			["name"] = "Justice Handguards",
			["spell"] = 1292954,
			["productid"] = 273917,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292955] = {
			["name"] = "Justice Pauldrons",
			["spell"] = 1292955,
			["productid"] = 273918,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292956] = {
			["name"] = "Justice Sabatons",
			["spell"] = 1292956,
			["productid"] = 273919,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292981] = {
			["name"] = "Legplates of Glory",
			["spell"] = 1292981,
			["productid"] = 273944,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 12360,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292982] = {
			["name"] = "Gauntlets of Glory",
			["spell"] = 1292982,
			["productid"] = 273945,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292983] = {
			["name"] = "Shoulders of Glory",
			["spell"] = 1292983,
			["productid"] = 273946,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292984] = {
			["name"] = "Greaves of Glory",
			["spell"] = 1292984,
			["productid"] = 273947,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292985] = {
			["name"] = "Legguards of Glory",
			["spell"] = 1292985,
			["productid"] = 273948,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 12360,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292986] = {
			["name"] = "Handguards of Glory",
			["spell"] = 1292986,
			["productid"] = 273949,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292987] = {
			["name"] = "Pauldrons of Glory",
			["spell"] = 1292987,
			["productid"] = 273950,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292988] = {
			["name"] = "Sabatons of Glory",
			["spell"] = 1292988,
			["productid"] = 273951,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 12360,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1297138] = {
			["name"] = "Goregasher Grips",
			["spell"] = 1297138,
			["productid"] = 275622,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297139] = {
			["name"] = "Goregasher Support",
			["spell"] = 1297139,
			["productid"] = 275623,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 11,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297140] = {
			["name"] = "Goregasher Stompers",
			["spell"] = 1297140,
			["productid"] = 275624,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297141] = {
			["name"] = "Clutchlord's Grips",
			["spell"] = 1297141,
			["productid"] = 275625,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297142] = {
			["name"] = "Clutchlord's Support",
			["spell"] = 1297142,
			["productid"] = 275626,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 11,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297143] = {
			["name"] = "Clutchlord's Stompers",
			["spell"] = 1297143,
			["productid"] = 275627,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 18567,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1301421] = {
			["name"] = "Cloudy Skyforged Chainmail",
			["spell"] = 1301421,
			["productid"] = 276992,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2840,
				},
				{
					["num"] = 1,
					["id"] = 2880,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301422] = {
			["name"] = "Cloudy Skyforged Wristguards",
			["spell"] = 1301422,
			["productid"] = 276993,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301423] = {
			["name"] = "Cloudy Skyforged Gauntlets",
			["spell"] = 1301423,
			["productid"] = 276994,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301424] = {
			["name"] = "Cloudy Skyforged Chain",
			["spell"] = 1301424,
			["productid"] = 276995,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301425] = {
			["name"] = "Cloudy Skyforged Legguards",
			["spell"] = 1301425,
			["productid"] = 276996,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2840,
				},
				{
					["num"] = 1,
					["id"] = 2880,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301426] = {
			["name"] = "Cloudy Skyforged Greaves",
			["spell"] = 1301426,
			["productid"] = 276997,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301445] = {
			["name"] = "Azure Skyforged Chainmail",
			["spell"] = 1301445,
			["productid"] = 277016,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2840,
				},
				{
					["num"] = 1,
					["id"] = 2880,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301446] = {
			["name"] = "Azure Skyforged Wristguards",
			["spell"] = 1301446,
			["productid"] = 277017,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301447] = {
			["name"] = "Azure Skyforged Gauntlets",
			["spell"] = 1301447,
			["productid"] = 277018,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301448] = {
			["name"] = "Azure Skyforged Chain",
			["spell"] = 1301448,
			["productid"] = 277019,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301449] = {
			["name"] = "Azure Skyforged Legguards",
			["spell"] = 1301449,
			["productid"] = 277020,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2840,
				},
				{
					["num"] = 1,
					["id"] = 2880,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301450] = {
			["name"] = "Azure Skyforged Greaves",
			["spell"] = 1301450,
			["productid"] = 277021,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301526] = {
			["name"] = "Cloudy Skyforged Helm",
			["spell"] = 1301526,
			["productid"] = 277040,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 3575,
				},
				{
					["num"] = 5,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301527] = {
			["name"] = "Cloudy Skyforged Pauldrons",
			["spell"] = 1301527,
			["productid"] = 277041,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 3575,
				},
				{
					["num"] = 3,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301534] = {
			["name"] = "Azure Skyforged Helm",
			["spell"] = 1301534,
			["productid"] = 277048,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 3575,
				},
				{
					["num"] = 5,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 7909,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301535] = {
			["name"] = "Azure Skyforged Pauldrons",
			["spell"] = 1301535,
			["productid"] = 277049,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 3575,
				},
				{
					["num"] = 3,
					["id"] = 3486,
				},
				{
					["num"] = 1,
					["id"] = 7909,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1302598] = {
			["name"] = "Rough Copper Chain Boots",
			["spell"] = 1302598,
			["productid"] = 277672,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1306533] = {
			["name"] = "Ironwood Blade",
			["spell"] = 1306533,
			["productid"] = 279259,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 14,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306534] = {
			["name"] = "Forest Defender's Axe",
			["spell"] = 1306534,
			["productid"] = 279260,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 20,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306535] = {
			["name"] = "Greenhammer",
			["spell"] = 1306535,
			["productid"] = 279261,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 16,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306536] = {
			["name"] = "Evergreen Shield",
			["spell"] = 1306536,
			["productid"] = 279262,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 10,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306537] = {
			["name"] = "Depleted Thorium Sabatons",
			["spell"] = 1306537,
			["productid"] = 279263,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306538] = {
			["name"] = "Heavy Thorium Gauntlets",
			["spell"] = 1306538,
			["productid"] = 279264,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 14,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306539] = {
			["name"] = "Azerothium Legplates",
			["spell"] = 1306539,
			["productid"] = 279265,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 18,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1317962] = {
			["name"] = "Cracked Blacksmith Hammer",
			["spell"] = 1317962,
			["productid"] = 285279,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 2841,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 1,
					["id"] = 818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1317963] = {
			["name"] = "Mithril Blacksmith Hammer",
			["spell"] = 1317963,
			["productid"] = 285280,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3860,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
				{
					["num"] = 1,
					["id"] = 7910,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1317964] = {
			["name"] = "Arcanite Blacksmith Hammer",
			["spell"] = 1317964,
			["productid"] = 285281,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 11371,
				},
				{
					["num"] = 1,
					["id"] = 12360,
				},
				{
					["num"] = 1,
					["id"] = 12361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
	},
	[165] = {
		[429354] = {
			["name"] = "Void-Touched Leather Gloves",
			["spell"] = 429354,
			["productid"] = 211423,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 211422,
				},
				{
					["num"] = 1,
					["id"] = 4253,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "150",
		},
		[429869] = {
			["name"] = "Void-Touched Leather Gauntlets",
			["spell"] = 429869,
			["productid"] = 211502,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 211422,
				},
				{
					["num"] = 1,
					["id"] = 4253,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "150",
		},
		[435819] = {
			["name"] = "Faintly Glowing Leather",
			["spell"] = 435819,
			["productid"] = 213369,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8172,
				},
				{
					["num"] = 5,
					["id"] = 213370,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[435904] = {
			["name"] = "Glowing Gneuro-Linked Cowl",
			["spell"] = 435904,
			["productid"] = 215166,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 213379,
				},
				{
					["num"] = 5,
					["id"] = 8172,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 5,
					["id"] = 213369,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435949] = {
			["name"] = "Glowing Hyperconductive Scale Coif",
			["spell"] = 435949,
			["productid"] = 215114,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 213376,
				},
				{
					["num"] = 10,
					["id"] = 5785,
				},
				{
					["num"] = 5,
					["id"] = 213369,
				},
				{
					["num"] = 1,
					["id"] = 213372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435951] = {
			["name"] = "Gneuro-Conductive Channeler's Hood",
			["spell"] = 435951,
			["productid"] = 215381,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 213372,
				},
				{
					["num"] = 5,
					["id"] = 8172,
				},
				{
					["num"] = 5,
					["id"] = 213369,
				},
				{
					["num"] = 1,
					["id"] = 213379,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435953] = {
			["name"] = "Rad-Resistant Scale Hood",
			["spell"] = 435953,
			["productid"] = 215382,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 213376,
				},
				{
					["num"] = 5,
					["id"] = 8172,
				},
				{
					["num"] = 5,
					["id"] = 213369,
				},
				{
					["num"] = 1,
					["id"] = 213372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[439105] = {
			["name"] = "Big Voodoo Mask",
			["spell"] = 439105,
			["productid"] = 217259,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4304,
				},
				{
					["num"] = 6,
					["id"] = 8151,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[439108] = {
			["name"] = "Big Voodoo Robe",
			["spell"] = 439108,
			["productid"] = 217261,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 8151,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[439110] = {
			["name"] = "Guardian Leather Bracers",
			["spell"] = 439110,
			["productid"] = 217263,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[439112] = {
			["name"] = "Guardian Belt",
			["spell"] = 439112,
			["productid"] = 217265,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 1,
					["id"] = 7071,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[439114] = {
			["name"] = "Guardian Pants",
			["spell"] = 439114,
			["productid"] = 217267,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[439116] = {
			["name"] = "Turtle Scale Breastplate",
			["spell"] = 439116,
			["productid"] = 217268,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 4304,
				},
				{
					["num"] = 12,
					["id"] = 8167,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[439118] = {
			["name"] = "Turtle Scale Gloves",
			["spell"] = 439118,
			["productid"] = 217270,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 4304,
				},
				{
					["num"] = 8,
					["id"] = 8167,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[446183] = {
			["name"] = "Paranoia Mantle",
			["spell"] = 446183,
			["productid"] = 220747,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 8,
					["id"] = 15423,
				},
				{
					["num"] = 4,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446185] = {
			["name"] = "Shrieking Spaulders",
			["spell"] = 446185,
			["productid"] = 220742,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 8,
					["id"] = 15416,
				},
				{
					["num"] = 8,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446186] = {
			["name"] = "Cacophonous Chain Shoulderguards",
			["spell"] = 446186,
			["productid"] = 220743,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 4,
					["id"] = 15416,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446189] = {
			["name"] = "Shoulderpads of Obsession",
			["spell"] = 446189,
			["productid"] = 220748,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 7080,
				},
				{
					["num"] = 12,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446190] = {
			["name"] = "Wailing Chain Mantle",
			["spell"] = 446190,
			["productid"] = 220744,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 8,
					["id"] = 15412,
				},
				{
					["num"] = 8,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446192] = {
			["name"] = "Membrane of Dark Neurosis",
			["spell"] = 446192,
			["productid"] = 220745,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[451706] = {
			["name"] = "Screaming Chain Pauldrons",
			["spell"] = 451706,
			["productid"] = 220741,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 5,
					["id"] = 15412,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[461645] = {
			["name"] = "Honed Blue Dragonscale Shoulders",
			["spell"] = 461645,
			["productid"] = 227873,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 8170,
				},
				{
					["num"] = 30,
					["id"] = 15415,
				},
				{
					["num"] = 2,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461649] = {
			["name"] = "Living Green Dragonscale Leggings",
			["spell"] = 461649,
			["productid"] = 227877,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 25,
					["id"] = 15412,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[461653] = {
			["name"] = "Brilliant Chromatic Cloak",
			["spell"] = 461653,
			["productid"] = 227869,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 8170,
				},
				{
					["num"] = 12,
					["id"] = 12607,
				},
				{
					["num"] = 30,
					["id"] = 15416,
				},
				{
					["num"] = 30,
					["id"] = 15414,
				},
				{
					["num"] = 5,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461655] = {
			["name"] = "Hardened Black Dragonscale Breastplate",
			["spell"] = 461655,
			["productid"] = 227851,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 8170,
				},
				{
					["num"] = 60,
					["id"] = 15416,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[461657] = {
			["name"] = "Hardened Black Dragonscale Leggings",
			["spell"] = 461657,
			["productid"] = 227852,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 40,
					["id"] = 8170,
				},
				{
					["num"] = 60,
					["id"] = 15416,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461659] = {
			["name"] = "Hardened Black Dragonscale Shoulders",
			["spell"] = 461659,
			["productid"] = 227853,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 44,
					["id"] = 8170,
				},
				{
					["num"] = 45,
					["id"] = 15416,
				},
				{
					["num"] = 2,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461661] = {
			["name"] = "Masterwork Volcanic Breastplate",
			["spell"] = 461661,
			["productid"] = 227868,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[461663] = {
			["name"] = "Masterwork Volcanic Shoulders",
			["spell"] = 461663,
			["productid"] = 227866,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461665] = {
			["name"] = "Masterwork Volcanic Leggings",
			["spell"] = 461665,
			["productid"] = 227867,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 7078,
				},
				{
					["num"] = 1,
					["id"] = 7075,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[461673] = {
			["name"] = "Honed Blue Dragonscale Breastplate",
			["spell"] = 461673,
			["productid"] = 227875,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 8170,
				},
				{
					["num"] = 30,
					["id"] = 15415,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[461677] = {
			["name"] = "Living Green Dragonscale Gauntlets",
			["spell"] = 461677,
			["productid"] = 227878,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 25,
					["id"] = 15412,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[461690] = {
			["name"] = "Mastercrafted Shifting Cloak",
			["spell"] = 461690,
			["productid"] = 227854,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 8170,
				},
				{
					["num"] = 12,
					["id"] = 7082,
				},
				{
					["num"] = 4,
					["id"] = 12753,
				},
				{
					["num"] = 8,
					["id"] = 12809,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461692] = {
			["name"] = "Synthetic Gordok Ogre Suit",
			["spell"] = 461692,
			["productid"] = 227855,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 18240,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[461706] = {
			["name"] = "Swift Flight Vambraces",
			["spell"] = 461706,
			["productid"] = 227883,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 8,
					["id"] = 18512,
				},
				{
					["num"] = 60,
					["id"] = 15420,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461720] = {
			["name"] = "Living Green Dragonscale Breastplate",
			["spell"] = 461720,
			["productid"] = 227879,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 25,
					["id"] = 15412,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[461722] = {
			["name"] = "Devilcore Gauntlets",
			["spell"] = 461722,
			["productid"] = 227848,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 8170,
				},
				{
					["num"] = 8,
					["id"] = 15417,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 8,
					["id"] = 7078,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[461724] = {
			["name"] = "Devilcore Leggings",
			["spell"] = 461724,
			["productid"] = 227847,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 8170,
				},
				{
					["num"] = 20,
					["id"] = 15417,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 10,
					["id"] = 7078,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[461754] = {
			["name"] = "Girdle of Arcane Insight",
			["spell"] = 461754,
			["productid"] = 227882,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 12,
					["id"] = 12804,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[462227] = {
			["name"] = "Honed Blue Dragonscale Leggings",
			["spell"] = 462227,
			["productid"] = 227874,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 8170,
				},
				{
					["num"] = 36,
					["id"] = 15415,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213513] = {
			["name"] = "Glowing Chitin Armor Kit",
			["spell"] = 1213513,
			["productid"] = 233802,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 234007,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 1,
					["id"] = 18251,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213519] = {
			["name"] = "Sharpened Chitin Armor Kit",
			["spell"] = 1213519,
			["productid"] = 233803,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 234007,
				},
				{
					["num"] = 3,
					["id"] = 15407,
				},
				{
					["num"] = 1,
					["id"] = 18251,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213521] = {
			["name"] = "Razorbramble Cowl",
			["spell"] = 1213521,
			["productid"] = 233808,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 234007,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 8,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213523] = {
			["name"] = "Razorbramble Shoulderpads",
			["spell"] = 1213523,
			["productid"] = 233804,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 234007,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 8,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213525] = {
			["name"] = "Razorbramble Leathers",
			["spell"] = 1213525,
			["productid"] = 233813,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 22,
					["id"] = 234007,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 12,
					["id"] = 234009,
				},
				{
					["num"] = 12,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213717] = {
			["name"] = "Sandstalker Bracers",
			["spell"] = 1213717,
			["productid"] = 234294,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20501,
				},
				{
					["num"] = 20,
					["id"] = 20498,
				},
				{
					["num"] = 4,
					["id"] = 18512,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213720] = {
			["name"] = "Sandstalker Gauntlets",
			["spell"] = 1213720,
			["productid"] = 234296,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 20501,
				},
				{
					["num"] = 30,
					["id"] = 20498,
				},
				{
					["num"] = 4,
					["id"] = 18512,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213723] = {
			["name"] = "Sandstalker Breastplate",
			["spell"] = 1213723,
			["productid"] = 234298,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 20501,
				},
				{
					["num"] = 40,
					["id"] = 20498,
				},
				{
					["num"] = 4,
					["id"] = 18512,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213726] = {
			["name"] = "Spitfire Bracers",
			["spell"] = 1213726,
			["productid"] = 234300,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20500,
				},
				{
					["num"] = 20,
					["id"] = 20498,
				},
				{
					["num"] = 2,
					["id"] = 7078,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213728] = {
			["name"] = "Spitfire Gauntlets",
			["spell"] = 1213728,
			["productid"] = 234302,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20500,
				},
				{
					["num"] = 30,
					["id"] = 20498,
				},
				{
					["num"] = 2,
					["id"] = 7078,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213731] = {
			["name"] = "Spitfire Breastplate",
			["spell"] = 1213731,
			["productid"] = 234304,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 20500,
				},
				{
					["num"] = 40,
					["id"] = 20498,
				},
				{
					["num"] = 2,
					["id"] = 7078,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213734] = {
			["name"] = "Bramblewood Belt",
			["spell"] = 1213734,
			["productid"] = 234306,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213736] = {
			["name"] = "Bramblewood Boots",
			["spell"] = 1213736,
			["productid"] = 234308,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 18512,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213738] = {
			["name"] = "Bramblewood Helm",
			["spell"] = 1213738,
			["productid"] = 234310,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 12810,
				},
				{
					["num"] = 7,
					["id"] = 19726,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213751] = {
			["name"] = "Dreamscale Breastplate",
			["spell"] = 1213751,
			["productid"] = 234324,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 20381,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214303] = {
			["name"] = "Dreamscale Kilt",
			["spell"] = 1214303,
			["productid"] = 234482,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 20381,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223774] = {
			["name"] = "Icy Scale Breastplate",
			["spell"] = 1223774,
			["productid"] = 236699,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 236656,
				},
				{
					["num"] = 24,
					["id"] = 15408,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223776] = {
			["name"] = "Icy Scale Gauntlets",
			["spell"] = 1223776,
			["productid"] = 236700,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 16,
					["id"] = 15408,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 3,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223778] = {
			["name"] = "Icy Scale Bracers",
			["spell"] = 1223778,
			["productid"] = 236698,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 236656,
				},
				{
					["num"] = 16,
					["id"] = 15408,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223780] = {
			["name"] = "Polar Tunic",
			["spell"] = 1223780,
			["productid"] = 236702,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 236656,
				},
				{
					["num"] = 16,
					["id"] = 12810,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223782] = {
			["name"] = "Polar Gloves",
			["spell"] = 1223782,
			["productid"] = 236703,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 3,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223784] = {
			["name"] = "Polar Bracers",
			["spell"] = 1223784,
			["productid"] = 236701,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 236656,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1224615] = {
			["name"] = "Scarlet Infiltrator's Bandana",
			["spell"] = 1224615,
			["productid"] = 238272,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 2,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224616] = {
			["name"] = "Scarlet Infiltrator's Shoulderpads",
			["spell"] = 1224616,
			["productid"] = 238273,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224617] = {
			["name"] = "Scarlet Infiltrator's Vest",
			["spell"] = 1224617,
			["productid"] = 238274,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224618] = {
			["name"] = "Scarlet Infiltrator's Bracers",
			["spell"] = 1224618,
			["productid"] = 238275,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224619] = {
			["name"] = "Scarlet Infiltrator's Gloves",
			["spell"] = 1224619,
			["productid"] = 238276,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1224620] = {
			["name"] = "Scarlet Infiltrator's Belt",
			["spell"] = 1224620,
			["productid"] = 238277,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224621] = {
			["name"] = "Scarlet Infiltrator's Trousers",
			["spell"] = 1224621,
			["productid"] = 238278,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1224622] = {
			["name"] = "Scarlet Infiltrator's Shoes",
			["spell"] = 1224622,
			["productid"] = 238279,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1224623] = {
			["name"] = "Scarlet Huntsman's Coif",
			["spell"] = 1224623,
			["productid"] = 238280,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 2,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224624] = {
			["name"] = "Scarlet Huntsman's Pauldrons",
			["spell"] = 1224624,
			["productid"] = 238281,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224625] = {
			["name"] = "Scarlet Huntsman's Chain",
			["spell"] = 1224625,
			["productid"] = 238282,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224626] = {
			["name"] = "Scarlet Huntsman's Wristguards",
			["spell"] = 1224626,
			["productid"] = 238283,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224627] = {
			["name"] = "Scarlet Huntsman's Handguards",
			["spell"] = 1224627,
			["productid"] = 238284,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1224628] = {
			["name"] = "Scarlet Huntsman's Clasp",
			["spell"] = 1224628,
			["productid"] = 238285,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224629] = {
			["name"] = "Scarlet Huntsman's Legguards",
			["spell"] = 1224629,
			["productid"] = 238286,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1224630] = {
			["name"] = "Scarlet Huntsman's Boots",
			["spell"] = 1224630,
			["productid"] = 238287,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1226689] = {
			["name"] = "Scarlet Quiver",
			["spell"] = 1226689,
			["productid"] = 238925,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 24,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1226690] = {
			["name"] = "Scarlet Ammo Pouch",
			["spell"] = 1226690,
			["productid"] = 238926,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 24,
					["id"] = 15408,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1229432] = {
			["name"] = "Camp Tent",
			["spell"] = 1229432,
			["productid"] = 279978,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2318,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1254965] = {
			["name"] = "Forceful Rugged Armor Kit",
			["spell"] = 1254965,
			["productid"] = 252488,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15564,
				},
				{
					["num"] = 2,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 9206,
				},
				{
					["num"] = 1,
					["id"] = 249429,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1254966] = {
			["name"] = "Mystic Rugged Armor Kit",
			["spell"] = 1254966,
			["productid"] = 252487,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15564,
				},
				{
					["num"] = 2,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 13444,
				},
				{
					["num"] = 1,
					["id"] = 249429,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1254967] = {
			["name"] = "Pristine Scorpid Leggings",
			["spell"] = 1254967,
			["productid"] = 252606,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 40,
					["id"] = 15408,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1254968] = {
			["name"] = "Black Dragonscale Helm",
			["spell"] = 1254968,
			["productid"] = 252605,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 40,
					["id"] = 15416,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1254969] = {
			["name"] = "Blue Dragonscale Helm",
			["spell"] = 1254969,
			["productid"] = 252604,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 40,
					["id"] = 15415,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 6,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1254970] = {
			["name"] = "Red Dragonscale Leggings",
			["spell"] = 1254970,
			["productid"] = 252603,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 40,
					["id"] = 15414,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1254971] = {
			["name"] = "Charged Scorpid Boots",
			["spell"] = 1254971,
			["productid"] = 252602,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 14,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1254972] = {
			["name"] = "Supple Scorpid Sabatons",
			["spell"] = 1254972,
			["productid"] = 252601,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1254973] = {
			["name"] = "Charged Scorpid Leggings",
			["spell"] = 1254973,
			["productid"] = 252600,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 14,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1254974] = {
			["name"] = "Supple Scorpid Vest",
			["spell"] = 1254974,
			["productid"] = 252599,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1254975] = {
			["name"] = "Charged Scorpid Vest",
			["spell"] = 1254975,
			["productid"] = 252598,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 8170,
				},
				{
					["num"] = 12,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1254976] = {
			["name"] = "Supple Scorpid Helm",
			["spell"] = 1254976,
			["productid"] = 252597,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 11,
					["id"] = 8170,
				},
				{
					["num"] = 10,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1254977] = {
			["name"] = "Charged Scorpid Gauntlets",
			["spell"] = 1254977,
			["productid"] = 252596,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8170,
				},
				{
					["num"] = 8,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1254978] = {
			["name"] = "Supple Scorpid Belt",
			["spell"] = 1254978,
			["productid"] = 252595,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 8170,
				},
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1254979] = {
			["name"] = "Heavy Scorpid Boots",
			["spell"] = 1254979,
			["productid"] = 252594,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 8170,
				},
				{
					["num"] = 8,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1254980] = {
			["name"] = "Charged Scorpid Bracers",
			["spell"] = 1254980,
			["productid"] = 252593,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1254981] = {
			["name"] = "Supple Scorpid Shoulders",
			["spell"] = 1254981,
			["productid"] = 252592,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 8170,
				},
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1254982] = {
			["name"] = "Mender's Mail Belt",
			["spell"] = 1254982,
			["productid"] = 252591,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 5500,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254983] = {
			["name"] = "Skirmisher's Mail Belt",
			["spell"] = 1254983,
			["productid"] = 252590,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 3864,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254984] = {
			["name"] = "Skycaller's Mail Belt",
			["spell"] = 1254984,
			["productid"] = 252589,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 7070,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254985] = {
			["name"] = "Stalker's Mail Belt",
			["spell"] = 1254985,
			["productid"] = 252588,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 7069,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254986] = {
			["name"] = "Mender's Mail Gauntlets",
			["spell"] = 1254986,
			["productid"] = 252587,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 5500,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254987] = {
			["name"] = "Skirmisher's Mail Gauntlets",
			["spell"] = 1254987,
			["productid"] = 252586,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 3864,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254988] = {
			["name"] = "Skycaller's Mail Gauntlets",
			["spell"] = 1254988,
			["productid"] = 252585,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 7070,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254989] = {
			["name"] = "Stalker's Mail Gauntlets",
			["spell"] = 1254989,
			["productid"] = 252584,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254990] = {
			["name"] = "Charged Scorpid Shoulders",
			["spell"] = 1254990,
			["productid"] = 252583,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8170,
				},
				{
					["num"] = 8,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254991] = {
			["name"] = "Supple Scorpid Bracers",
			["spell"] = 1254991,
			["productid"] = 252582,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1254992] = {
			["name"] = "Charged Scorpid Helm",
			["spell"] = 1254992,
			["productid"] = 252581,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8170,
				},
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1254993] = {
			["name"] = "Supple Scorpid Leggings",
			["spell"] = 1254993,
			["productid"] = 252580,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1254994] = {
			["name"] = "Mender's Mail Sabatons",
			["spell"] = 1254994,
			["productid"] = 252579,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 5500,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254995] = {
			["name"] = "Skirmisher's Mail Sabatons",
			["spell"] = 1254995,
			["productid"] = 252578,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 3864,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254996] = {
			["name"] = "Skycaller's Mail Sabatons",
			["spell"] = 1254996,
			["productid"] = 252577,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 7070,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254997] = {
			["name"] = "Stalker's Mail Sabatons",
			["spell"] = 1254997,
			["productid"] = 252576,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 7069,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1254998] = {
			["name"] = "Charged Scorpid Belt",
			["spell"] = 1254998,
			["productid"] = 252575,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 8170,
				},
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1254999] = {
			["name"] = "Supple Scorpid Boots",
			["spell"] = 1254999,
			["productid"] = 252574,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 15408,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1255000] = {
			["name"] = "Mender's Mail Bracers",
			["spell"] = 1255000,
			["productid"] = 252573,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 5500,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255001] = {
			["name"] = "Skirmisher's Mail Bracers",
			["spell"] = 1255001,
			["productid"] = 252572,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 3864,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255002] = {
			["name"] = "Skycaller's Mail Bracers",
			["spell"] = 1255002,
			["productid"] = 252571,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 7070,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255003] = {
			["name"] = "Stalker's Mail Bracers",
			["spell"] = 1255003,
			["productid"] = 252570,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 7069,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255004] = {
			["name"] = "Mender's Mail Shoulders",
			["spell"] = 1255004,
			["productid"] = 252569,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 5500,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255005] = {
			["name"] = "Skirmisher's Mail Shoulders",
			["spell"] = 1255005,
			["productid"] = 252568,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 3864,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255006] = {
			["name"] = "Skycaller's Mail Shoulders",
			["spell"] = 1255006,
			["productid"] = 252567,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 7070,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255007] = {
			["name"] = "Stalker's Mail Shoulders",
			["spell"] = 1255007,
			["productid"] = 252566,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 7069,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1255008] = {
			["name"] = "Mender's Mail Boots",
			["spell"] = 1255008,
			["productid"] = 252565,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 5500,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255009] = {
			["name"] = "Skirmisher's Mail Boots",
			["spell"] = 1255009,
			["productid"] = 252564,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 3864,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255010] = {
			["name"] = "Skycaller's Mail Boots",
			["spell"] = 1255010,
			["productid"] = 252563,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 7070,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255011] = {
			["name"] = "Stalker's Mail Boots",
			["spell"] = 1255011,
			["productid"] = 252562,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255012] = {
			["name"] = "Ironfeather Leggings",
			["spell"] = 1255012,
			["productid"] = 252486,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 120,
					["id"] = 15420,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 4,
					["id"] = 14341,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1255013] = {
			["name"] = "Warbear Helm",
			["spell"] = 1255013,
			["productid"] = 252485,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 20,
					["id"] = 15419,
				},
				{
					["num"] = 4,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1255014] = {
			["name"] = "Timbermaw Tunic",
			["spell"] = 1255014,
			["productid"] = 252484,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 12810,
				},
				{
					["num"] = 20,
					["id"] = 12804,
				},
				{
					["num"] = 20,
					["id"] = 12803,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1255015] = {
			["name"] = "Dawn Armor",
			["spell"] = 1255015,
			["productid"] = 252483,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 12810,
				},
				{
					["num"] = 10,
					["id"] = 12809,
				},
				{
					["num"] = 20,
					["id"] = 7080,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1255016] = {
			["name"] = "Living Crown",
			["spell"] = 1255016,
			["productid"] = 252561,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 8170,
				},
				{
					["num"] = 20,
					["id"] = 12803,
				},
				{
					["num"] = 20,
					["id"] = 7080,
				},
				{
					["num"] = 10,
					["id"] = 249429,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 10,
					["id"] = 14341,
				},
				{
					["num"] = 20,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1255017] = {
			["name"] = "Blue Suede Hat",
			["spell"] = 1255017,
			["productid"] = 252482,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1255018] = {
			["name"] = "Tooled Leather Pants",
			["spell"] = 1255018,
			["productid"] = 252560,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1255019] = {
			["name"] = "Blue Suede Bracers",
			["spell"] = 1255019,
			["productid"] = 252559,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1255020] = {
			["name"] = "Tooled Leather Epaulets",
			["spell"] = 1255020,
			["productid"] = 252558,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1255021] = {
			["name"] = "Blue Suede Belt",
			["spell"] = 1255021,
			["productid"] = 252481,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1255022] = {
			["name"] = "Tooled Leather Bracers",
			["spell"] = 1255022,
			["productid"] = 252557,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1255023] = {
			["name"] = "Wicked Leather Shoulders",
			["spell"] = 1255023,
			["productid"] = 252556,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 2325,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1255024] = {
			["name"] = "Blue Suede Armor",
			["spell"] = 1255024,
			["productid"] = 252480,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
				{
					["num"] = 6,
					["id"] = 15415,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1255025] = {
			["name"] = "Tooled Leather Crown",
			["spell"] = 1255025,
			["productid"] = 252555,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1255026] = {
			["name"] = "Blue Suede Shoulders",
			["spell"] = 1255026,
			["productid"] = 252554,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 2,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1255027] = {
			["name"] = "Tooled Leather Gauntlets",
			["spell"] = 1255027,
			["productid"] = 252553,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1255028] = {
			["name"] = "Wicked Leather Boots",
			["spell"] = 1255028,
			["productid"] = 252479,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 2325,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1255029] = {
			["name"] = "Blue Suede Pants",
			["spell"] = 1255029,
			["productid"] = 252478,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 3,
					["id"] = 6260,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1255030] = {
			["name"] = "Tooled Leather Armor",
			["spell"] = 1255030,
			["productid"] = 252552,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 3,
					["id"] = 6261,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 6,
					["id"] = 13423,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1255031] = {
			["name"] = "Mender's Leather Waistguard",
			["spell"] = 1255031,
			["productid"] = 252477,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 5500,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1255032] = {
			["name"] = "Skycaller's Leather Waistguard",
			["spell"] = 1255032,
			["productid"] = 252476,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 7070,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1255033] = {
			["name"] = "Warden's Leather Waistguard",
			["spell"] = 1255033,
			["productid"] = 252475,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 7067,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1255034] = {
			["name"] = "Skulker's Leather Waistguard",
			["spell"] = 1255034,
			["productid"] = 252474,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 3182,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1255035] = {
			["name"] = "Prowler's Leather Waistguard",
			["spell"] = 1255035,
			["productid"] = 252473,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 4,
					["id"] = 8172,
				},
				{
					["num"] = 10,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 1529,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1255036] = {
			["name"] = "Mender's Leather Gauntlets",
			["spell"] = 1255036,
			["productid"] = 252551,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 5500,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255037] = {
			["name"] = "Skycaller's Leather Gauntlets",
			["spell"] = 1255037,
			["productid"] = 252550,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 7070,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255038] = {
			["name"] = "Warden's Leather Gauntlets",
			["spell"] = 1255038,
			["productid"] = 252549,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 7067,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255039] = {
			["name"] = "Skulker's Leather Gauntlets",
			["spell"] = 1255039,
			["productid"] = 252548,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255040] = {
			["name"] = "Prowler's Leather Gauntlets",
			["spell"] = 1255040,
			["productid"] = 252547,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255041] = {
			["name"] = "Blue Suede Gloves",
			["spell"] = 1255041,
			["productid"] = 252546,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1255042] = {
			["name"] = "Tooled Leather Boots",
			["spell"] = 1255042,
			["productid"] = 252545,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1255043] = {
			["name"] = "Mender's Leather Boots",
			["spell"] = 1255043,
			["productid"] = 252472,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 5500,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255044] = {
			["name"] = "Skycaller's Leather Boots",
			["spell"] = 1255044,
			["productid"] = 252471,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 7070,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255045] = {
			["name"] = "Warden's Leather Boots",
			["spell"] = 1255045,
			["productid"] = 252470,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 7067,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255046] = {
			["name"] = "Skulker's Leather Boots",
			["spell"] = 1255046,
			["productid"] = 252469,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 3182,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255047] = {
			["name"] = "Prowler's Leather Boots",
			["spell"] = 1255047,
			["productid"] = 252468,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8172,
				},
				{
					["num"] = 8,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 1529,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255048] = {
			["name"] = "Blue Suede Shoes",
			["spell"] = 1255048,
			["productid"] = 252467,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255049] = {
			["name"] = "Tooled Leather Belt",
			["spell"] = 1255049,
			["productid"] = 252544,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 6261,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1255050] = {
			["name"] = "Mender's Leather Bracers",
			["spell"] = 1255050,
			["productid"] = 252543,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 5500,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1255051] = {
			["name"] = "Skycaller's Leather Bracers",
			["spell"] = 1255051,
			["productid"] = 252542,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 7070,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1255052] = {
			["name"] = "Warden's Leather Bracers",
			["spell"] = 1255052,
			["productid"] = 252541,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 7067,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1255053] = {
			["name"] = "Skulker's Leather Bracers",
			["spell"] = 1255053,
			["productid"] = 252540,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 3182,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1255054] = {
			["name"] = "Prowler's Leather Bracers",
			["spell"] = 1255054,
			["productid"] = 252539,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 4,
					["id"] = 4236,
				},
				{
					["num"] = 6,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 1529,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1255055] = {
			["name"] = "Mender's Leather Shoulders",
			["spell"] = 1255055,
			["productid"] = 252538,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 5500,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1255056] = {
			["name"] = "Skycaller's Leather Shoulders",
			["spell"] = 1255056,
			["productid"] = 252537,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 7070,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1255057] = {
			["name"] = "Warden's Leather Shoulders",
			["spell"] = 1255057,
			["productid"] = 252536,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1255058] = {
			["name"] = "Skulker's Leather Shoulders",
			["spell"] = 1255058,
			["productid"] = 252535,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 3182,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1255059] = {
			["name"] = "Prowler's Leather Shoulders",
			["spell"] = 1255059,
			["productid"] = 252534,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4304,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 4,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 3,
					["id"] = 1529,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1255060] = {
			["name"] = "Mender's Leather Shoes",
			["spell"] = 1255060,
			["productid"] = 252533,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 5500,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255061] = {
			["name"] = "Skycaller's Leather Shoes",
			["spell"] = 1255061,
			["productid"] = 252532,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 7070,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255062] = {
			["name"] = "Warden's Leather Shoes",
			["spell"] = 1255062,
			["productid"] = 252466,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 7067,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255063] = {
			["name"] = "Skulker's Leather Shoes",
			["spell"] = 1255063,
			["productid"] = 252531,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255064] = {
			["name"] = "Prowler's Leather Shoes",
			["spell"] = 1255064,
			["productid"] = 252465,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 2,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255065] = {
			["name"] = "Mender's Leather Gloves",
			["spell"] = 1255065,
			["productid"] = 252530,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 5500,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255066] = {
			["name"] = "Skycaller's Leather Gloves",
			["spell"] = 1255066,
			["productid"] = 252529,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 7070,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255067] = {
			["name"] = "Skirmisher's Leather Gloves",
			["spell"] = 1255067,
			["productid"] = 252528,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 3864,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255068] = {
			["name"] = "Warden's Leather Gloves",
			["spell"] = 1255068,
			["productid"] = 252527,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 7067,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255069] = {
			["name"] = "Stalker's Leather Gloves",
			["spell"] = 1255069,
			["productid"] = 252526,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 7069,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255070] = {
			["name"] = "Skulker's Leather Gloves",
			["spell"] = 1255070,
			["productid"] = 252525,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 3182,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255071] = {
			["name"] = "Prowler's Leather Gloves",
			["spell"] = 1255071,
			["productid"] = 252524,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 2,
					["id"] = 249428,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 1529,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1255073] = {
			["name"] = "Forceful Thick Armor Kit",
			["spell"] = 1255073,
			["productid"] = 252463,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8173,
				},
				{
					["num"] = 2,
					["id"] = 11137,
				},
				{
					["num"] = 2,
					["id"] = 3391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255074] = {
			["name"] = "Mystic Thick Armor Kit",
			["spell"] = 1255074,
			["productid"] = 252462,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8173,
				},
				{
					["num"] = 2,
					["id"] = 11137,
				},
				{
					["num"] = 2,
					["id"] = 3827,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1255075] = {
			["name"] = "Mender's Leather Belt",
			["spell"] = 1255075,
			["productid"] = 252523,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 5500,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255076] = {
			["name"] = "Skycaller's Leather Belt",
			["spell"] = 1255076,
			["productid"] = 252522,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 7070,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255077] = {
			["name"] = "Skirmisher's Leather Belt",
			["spell"] = 1255077,
			["productid"] = 252461,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 3864,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255078] = {
			["name"] = "Warden's Leather Belt",
			["spell"] = 1255078,
			["productid"] = 252460,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255079] = {
			["name"] = "Stalker's Leather Belt",
			["spell"] = 1255079,
			["productid"] = 252521,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255080] = {
			["name"] = "Skulker's Leather Belt",
			["spell"] = 1255080,
			["productid"] = 252520,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255081] = {
			["name"] = "Prowler's Leather Belt",
			["spell"] = 1255081,
			["productid"] = 252459,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 1,
					["id"] = 1529,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255082] = {
			["name"] = "Wisdom's Leather Leggings",
			["spell"] = 1255082,
			["productid"] = 252519,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255083] = {
			["name"] = "Stormrider's Leather Kilt",
			["spell"] = 1255083,
			["productid"] = 252518,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255084] = {
			["name"] = "Totemic Leather Leggings",
			["spell"] = 1255084,
			["productid"] = 252458,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255085] = {
			["name"] = "Defender's Leather Kilt",
			["spell"] = 1255085,
			["productid"] = 252457,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255086] = {
			["name"] = "Trapper's Leather Legguards",
			["spell"] = 1255086,
			["productid"] = 252517,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255087] = {
			["name"] = "Brawler's Leather Legguards",
			["spell"] = 1255087,
			["productid"] = 252516,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4233,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1255088] = {
			["name"] = "Wisdom's Leather Helm",
			["spell"] = 1255088,
			["productid"] = 252515,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255089] = {
			["name"] = "Stormrider's Leather Helm",
			["spell"] = 1255089,
			["productid"] = 252514,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255090] = {
			["name"] = "Totemic Leather Helm",
			["spell"] = 1255090,
			["productid"] = 252456,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255091] = {
			["name"] = "Defender's Leather Helm",
			["spell"] = 1255091,
			["productid"] = 252455,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255092] = {
			["name"] = "Trapper's Leather Helm",
			["spell"] = 1255092,
			["productid"] = 252513,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255093] = {
			["name"] = "Brawler's Leather Helm",
			["spell"] = 1255093,
			["productid"] = 252512,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 3,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1255095] = {
			["name"] = "Forceful Heavy Armor Kit",
			["spell"] = 1255095,
			["productid"] = 252453,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4265,
				},
				{
					["num"] = 2,
					["id"] = 11083,
				},
				{
					["num"] = 2,
					["id"] = 6662,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255096] = {
			["name"] = "Mystic Heavy Armor Kit",
			["spell"] = 1255096,
			["productid"] = 252452,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4265,
				},
				{
					["num"] = 2,
					["id"] = 11083,
				},
				{
					["num"] = 2,
					["id"] = 3385,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1255097] = {
			["name"] = "Wisdom's Leather Tunic",
			["spell"] = 1255097,
			["productid"] = 252511,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255098] = {
			["name"] = "Stormrider's Leather Tunic",
			["spell"] = 1255098,
			["productid"] = 252510,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255099] = {
			["name"] = "Totemic Leather Tunic",
			["spell"] = 1255099,
			["productid"] = 252451,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255100] = {
			["name"] = "Defender's Leather Tunic",
			["spell"] = 1255100,
			["productid"] = 252450,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255101] = {
			["name"] = "Trapper's Leather Tunic",
			["spell"] = 1255101,
			["productid"] = 252509,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255102] = {
			["name"] = "Brawler's Leather Tunic",
			["spell"] = 1255102,
			["productid"] = 252508,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255103] = {
			["name"] = "Hillman's Leather Boots",
			["spell"] = 1255103,
			["productid"] = 252449,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4233,
				},
				{
					["num"] = 6,
					["id"] = 2319,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1255104] = {
			["name"] = "Wisdom's Leather Hood",
			["spell"] = 1255104,
			["productid"] = 252507,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255105] = {
			["name"] = "Stormrider's Leather Hood",
			["spell"] = 1255105,
			["productid"] = 252506,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255106] = {
			["name"] = "Totemic Leather Hood",
			["spell"] = 1255106,
			["productid"] = 252448,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255107] = {
			["name"] = "Defender's Leather Hood",
			["spell"] = 1255107,
			["productid"] = 252447,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255108] = {
			["name"] = "Trapper's Leather Hood",
			["spell"] = 1255108,
			["productid"] = 252505,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255109] = {
			["name"] = "Brawler's Leather Hood",
			["spell"] = 1255109,
			["productid"] = 252504,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 2,
					["id"] = 4233,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255110] = {
			["name"] = "Wisdom's Leather Pants",
			["spell"] = 1255110,
			["productid"] = 252503,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255111] = {
			["name"] = "Stormrider's Leather Pants",
			["spell"] = 1255111,
			["productid"] = 252502,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255112] = {
			["name"] = "Totemic Leather Pants",
			["spell"] = 1255112,
			["productid"] = 252446,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255113] = {
			["name"] = "Defender's Leather Pants",
			["spell"] = 1255113,
			["productid"] = 252445,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255114] = {
			["name"] = "Trapper's Leather Pants",
			["spell"] = 1255114,
			["productid"] = 252501,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255115] = {
			["name"] = "Brawler's Leather Pants",
			["spell"] = 1255115,
			["productid"] = 252500,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2319,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1255116] = {
			["name"] = "Wisdom's Leather Boots",
			["spell"] = 1255116,
			["productid"] = 252444,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255117] = {
			["name"] = "Stormrider's Leather Boots",
			["spell"] = 1255117,
			["productid"] = 252443,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255118] = {
			["name"] = "Totemic Leather Boots",
			["spell"] = 1255118,
			["productid"] = 252442,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255119] = {
			["name"] = "Defender's Leather Boots",
			["spell"] = 1255119,
			["productid"] = 252441,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255120] = {
			["name"] = "Trapper's Leather Boots",
			["spell"] = 1255120,
			["productid"] = 252440,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255121] = {
			["name"] = "Brawler's Leather Boots",
			["spell"] = 1255121,
			["productid"] = 252439,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1255123] = {
			["name"] = "Forceful Medium Armor Kit",
			["spell"] = 1255123,
			["productid"] = 252437,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2313,
				},
				{
					["num"] = 2,
					["id"] = 10940,
				},
				{
					["num"] = 2,
					["id"] = 2454,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "85",
		},
		[1255124] = {
			["name"] = "Mystic Medium Armor Kit",
			["spell"] = 1255124,
			["productid"] = 252436,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2313,
				},
				{
					["num"] = 2,
					["id"] = 10940,
				},
				{
					["num"] = 2,
					["id"] = 2455,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "85",
		},
		[1255125] = {
			["name"] = "Wisdom's Leather Gloves",
			["spell"] = 1255125,
			["productid"] = 252499,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255126] = {
			["name"] = "Stormrider's Leather Gloves",
			["spell"] = 1255126,
			["productid"] = 252498,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255127] = {
			["name"] = "Totemic Leather Gloves",
			["spell"] = 1255127,
			["productid"] = 252497,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255128] = {
			["name"] = "Defender's Leather Gloves",
			["spell"] = 1255128,
			["productid"] = 252496,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255129] = {
			["name"] = "Trapper's Leather Gloves",
			["spell"] = 1255129,
			["productid"] = 252495,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255130] = {
			["name"] = "Brawler's Leather Gloves",
			["spell"] = 1255130,
			["productid"] = 252494,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1255131] = {
			["name"] = "Wisdom's Leather Armor",
			["spell"] = 1255131,
			["productid"] = 252493,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255132] = {
			["name"] = "Stormrider's Leather Armor",
			["spell"] = 1255132,
			["productid"] = 252492,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255133] = {
			["name"] = "Totemic Leather Armor",
			["spell"] = 1255133,
			["productid"] = 252435,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255134] = {
			["name"] = "Defender's Leather Armor",
			["spell"] = 1255134,
			["productid"] = 252434,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255135] = {
			["name"] = "Trapper's Leather Armor",
			["spell"] = 1255135,
			["productid"] = 252491,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255136] = {
			["name"] = "Brawler's Leather Armor",
			["spell"] = 1255136,
			["productid"] = 252490,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1255137] = {
			["name"] = "Wisdom's Leather Belt",
			["spell"] = 1255137,
			["productid"] = 252433,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255138] = {
			["name"] = "Stormrider's Leather Belt",
			["spell"] = 1255138,
			["productid"] = 252432,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255139] = {
			["name"] = "Totemic Leather Belt",
			["spell"] = 1255139,
			["productid"] = 252431,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255140] = {
			["name"] = "Defender's Leather Belt",
			["spell"] = 1255140,
			["productid"] = 252430,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 2458,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255141] = {
			["name"] = "Trapper's Leather Belt",
			["spell"] = 1255141,
			["productid"] = 252429,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 6470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255142] = {
			["name"] = "Brawler's Leather Belt",
			["spell"] = 1255142,
			["productid"] = 252428,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
				{
					["num"] = 1,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1255143] = {
			["name"] = "Moonglow Boots",
			["spell"] = 1255143,
			["productid"] = 252427,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1255144] = {
			["name"] = "Murloc Scale Shoes",
			["spell"] = 1255144,
			["productid"] = 252426,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 4,
					["id"] = 5784,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1255145] = {
			["name"] = "Dark Leather Boots",
			["spell"] = 1255145,
			["productid"] = 252425,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 24,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 1,
					["id"] = 4340,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1255146] = {
			["name"] = "Black Whelp Slippers",
			["spell"] = 1255146,
			["productid"] = 252424,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 7286,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1263031] = {
			["name"] = "Tanning Rack",
			["spell"] = 1263031,
			["productid"] = 279941,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2319,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 4470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1263079] = {
			["name"] = "Sewing Machine",
			["spell"] = 1263079,
			["productid"] = 279945,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273130,
				},
				{
					["num"] = 5,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1292920] = {
			["name"] = "Grovekeeper Trousers",
			["spell"] = 1292920,
			["productid"] = 273884,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292921] = {
			["name"] = "Grovekeeper Grips",
			["spell"] = 1292921,
			["productid"] = 273885,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292923] = {
			["name"] = "Grovekeeper Shoulderpads",
			["spell"] = 1292923,
			["productid"] = 273886,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292924] = {
			["name"] = "Grovekeeper Stompers",
			["spell"] = 1292924,
			["productid"] = 273887,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292925] = {
			["name"] = "Grovekeeper Kilt",
			["spell"] = 1292925,
			["productid"] = 273888,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292926] = {
			["name"] = "Grovekeeper Mitts",
			["spell"] = 1292926,
			["productid"] = 273889,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292927] = {
			["name"] = "Grovekeeper Mantle",
			["spell"] = 1292927,
			["productid"] = 273890,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292928] = {
			["name"] = "Grovekeeper Sandals",
			["spell"] = 1292928,
			["productid"] = 273891,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292929] = {
			["name"] = "Grovekeeper Legguards",
			["spell"] = 1292929,
			["productid"] = 273892,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292930] = {
			["name"] = "Grovekeeper Handguards",
			["spell"] = 1292930,
			["productid"] = 273893,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292931] = {
			["name"] = "Grovekeeper Pauldrons",
			["spell"] = 1292931,
			["productid"] = 273894,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292932] = {
			["name"] = "Grovekeeper Boots",
			["spell"] = 1292932,
			["productid"] = 273895,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292933] = {
			["name"] = "Grovekeeper Leggings",
			["spell"] = 1292933,
			["productid"] = 273896,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292934] = {
			["name"] = "Grovekeeper Gauntlets",
			["spell"] = 1292934,
			["productid"] = 273897,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292935] = {
			["name"] = "Grovekeeper Spaulders",
			["spell"] = 1292935,
			["productid"] = 273898,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292936] = {
			["name"] = "Grovekeeper Treads",
			["spell"] = 1292936,
			["productid"] = 273899,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292937] = {
			["name"] = "Wildstalker's Legguards",
			["spell"] = 1292937,
			["productid"] = 273900,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292938] = {
			["name"] = "Wildstalker's Gauntlets",
			["spell"] = 1292938,
			["productid"] = 273901,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292939] = {
			["name"] = "Wildstalker's Spaulders",
			["spell"] = 1292939,
			["productid"] = 273902,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292940] = {
			["name"] = "Wildstalker's Greaves",
			["spell"] = 1292940,
			["productid"] = 273903,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292965] = {
			["name"] = "Grimstitch Pants",
			["spell"] = 1292965,
			["productid"] = 273928,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292966] = {
			["name"] = "Grimstitch Gloves",
			["spell"] = 1292966,
			["productid"] = 273929,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292967] = {
			["name"] = "Grimstitch Spaulders",
			["spell"] = 1292967,
			["productid"] = 273930,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292968] = {
			["name"] = "Grimstitch Boots",
			["spell"] = 1292968,
			["productid"] = 273931,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292969] = {
			["name"] = "Spiritcaller Leggings",
			["spell"] = 1292969,
			["productid"] = 273932,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292970] = {
			["name"] = "Spiritcaller Grips",
			["spell"] = 1292970,
			["productid"] = 273933,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292971] = {
			["name"] = "Spiritcaller Spaulders",
			["spell"] = 1292971,
			["productid"] = 273934,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292972] = {
			["name"] = "Spiritcaller Treads",
			["spell"] = 1292972,
			["productid"] = 273935,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292973] = {
			["name"] = "Spiritcaller Pants",
			["spell"] = 1292973,
			["productid"] = 273936,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292974] = {
			["name"] = "Spiritcaller Gauntlets",
			["spell"] = 1292974,
			["productid"] = 273937,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292975] = {
			["name"] = "Spiritcaller Epaulets",
			["spell"] = 1292975,
			["productid"] = 273938,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292976] = {
			["name"] = "Spiritcaller Greaves",
			["spell"] = 1292976,
			["productid"] = 273939,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1294289] = {
			["name"] = "Centaur Hoofwarmers",
			["spell"] = 1294289,
			["productid"] = 274490,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4304,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[1297126] = {
			["name"] = "Bileblister Claws",
			["spell"] = 1297126,
			["productid"] = 275610,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297127] = {
			["name"] = "Bileblister Girdle",
			["spell"] = 1297127,
			["productid"] = 275611,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297128] = {
			["name"] = "Bileblister Boots",
			["spell"] = 1297128,
			["productid"] = 275612,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297129] = {
			["name"] = "Hivethrasher's Claws",
			["spell"] = 1297129,
			["productid"] = 275613,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297130] = {
			["name"] = "Hivethrasher's Girdle",
			["spell"] = 1297130,
			["productid"] = 275614,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297131] = {
			["name"] = "Hivethrasher's Boots",
			["spell"] = 1297131,
			["productid"] = 275615,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 8170,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297132] = {
			["name"] = "Scalegut Clenchers",
			["spell"] = 1297132,
			["productid"] = 275616,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297133] = {
			["name"] = "Scalegut Belt",
			["spell"] = 1297133,
			["productid"] = 275617,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297134] = {
			["name"] = "Scalegut Treaders",
			["spell"] = 1297134,
			["productid"] = 275618,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7078,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297135] = {
			["name"] = "Broodwatcher's Clenchers",
			["spell"] = 1297135,
			["productid"] = 275619,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297136] = {
			["name"] = "Broodwatcher's Belt",
			["spell"] = 1297136,
			["productid"] = 275620,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297137] = {
			["name"] = "Broodwatcher's Treaders",
			["spell"] = 1297137,
			["productid"] = 275621,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 15408,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1299914] = {
			["name"] = "Spiritcaller Kilt",
			["spell"] = 1299914,
			["productid"] = 276538,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 24,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1299915] = {
			["name"] = "Spiritcaller Gloves",
			["spell"] = 1299915,
			["productid"] = 276539,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1299916] = {
			["name"] = "Spiritcaller Mantle",
			["spell"] = 1299916,
			["productid"] = 276540,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1299917] = {
			["name"] = "Spiritcaller Boots",
			["spell"] = 1299917,
			["productid"] = 276541,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 15407,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1301427] = {
			["name"] = "Cloudy Gustwoven Harness",
			["spell"] = 1301427,
			["productid"] = 276998,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 1,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301428] = {
			["name"] = "Cloudy Gustwoven Bracers",
			["spell"] = 1301428,
			["productid"] = 276999,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301429] = {
			["name"] = "Cloudy Gustwoven Gloves",
			["spell"] = 1301429,
			["productid"] = 277000,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301430] = {
			["name"] = "Cloudy Gustwoven Belt",
			["spell"] = 1301430,
			["productid"] = 277001,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301431] = {
			["name"] = "Cloudy Gustwoven Trousers",
			["spell"] = 1301431,
			["productid"] = 277002,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301432] = {
			["name"] = "Cloudy Gustwoven Boots",
			["spell"] = 1301432,
			["productid"] = 277003,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301433] = {
			["name"] = "Cloudy Windraveled Jerkin",
			["spell"] = 1301433,
			["productid"] = 277004,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 1,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301434] = {
			["name"] = "Cloudy Windraveled Armguards",
			["spell"] = 1301434,
			["productid"] = 277005,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301435] = {
			["name"] = "Cloudy Windraveled Mitts",
			["spell"] = 1301435,
			["productid"] = 277006,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301436] = {
			["name"] = "Cloudy Windraveled Strap",
			["spell"] = 1301436,
			["productid"] = 277007,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301437] = {
			["name"] = "Cloudy Windraveled Pants",
			["spell"] = 1301437,
			["productid"] = 277008,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301438] = {
			["name"] = "Cloudy Windraveled Footwraps",
			["spell"] = 1301438,
			["productid"] = 277009,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301451] = {
			["name"] = "Azure Gustwoven Harness",
			["spell"] = 1301451,
			["productid"] = 277022,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 1,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301452] = {
			["name"] = "Azure Gustwoven Bracers",
			["spell"] = 1301452,
			["productid"] = 277023,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301453] = {
			["name"] = "Azure Gustwoven Gloves",
			["spell"] = 1301453,
			["productid"] = 277024,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301454] = {
			["name"] = "Azure Gustwoven Belt",
			["spell"] = 1301454,
			["productid"] = 277025,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301455] = {
			["name"] = "Azure Gustwoven Trousers",
			["spell"] = 1301455,
			["productid"] = 277026,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301456] = {
			["name"] = "Azure Gustwoven Boots",
			["spell"] = 1301456,
			["productid"] = 277027,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301457] = {
			["name"] = "Azure Windraveled Jerkin",
			["spell"] = 1301457,
			["productid"] = 277028,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 1,
					["id"] = 4231,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301458] = {
			["name"] = "Azure Windraveled Armguards",
			["spell"] = 1301458,
			["productid"] = 277029,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301459] = {
			["name"] = "Azure Windraveled Mitts",
			["spell"] = 1301459,
			["productid"] = 277030,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301460] = {
			["name"] = "Azure Windraveled Strap",
			["spell"] = 1301460,
			["productid"] = 277031,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301461] = {
			["name"] = "Azure Windraveled Pants",
			["spell"] = 1301461,
			["productid"] = 277032,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 2318,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301462] = {
			["name"] = "Azure Windraveled Footwraps",
			["spell"] = 1301462,
			["productid"] = 277033,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301528] = {
			["name"] = "Cloudy Gustwoven Hood",
			["spell"] = 1301528,
			["productid"] = 277042,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 4234,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301529] = {
			["name"] = "Cloudy Gustwoven Spaulders",
			["spell"] = 1301529,
			["productid"] = 277043,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301530] = {
			["name"] = "Cloudy Windraveled Cover",
			["spell"] = 1301530,
			["productid"] = 277044,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 4234,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301531] = {
			["name"] = "Cloudy Windraveled Drapes",
			["spell"] = 1301531,
			["productid"] = 277045,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301536] = {
			["name"] = "Azure Gustwoven Hood",
			["spell"] = 1301536,
			["productid"] = 277050,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 4234,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301537] = {
			["name"] = "Azure Gustwoven Spaulders",
			["spell"] = 1301537,
			["productid"] = 277051,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 3,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301538] = {
			["name"] = "Azure Windraveled Cover",
			["spell"] = 1301538,
			["productid"] = 277052,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 4234,
				},
				{
					["num"] = 3,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301539] = {
			["name"] = "Azure Windraveled Drapes",
			["spell"] = 1301539,
			["productid"] = 277053,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4234,
				},
				{
					["num"] = 2,
					["id"] = 4236,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 3,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1302604] = {
			["name"] = "Light Leather Reagent Bag",
			["spell"] = 1302604,
			["productid"] = 277715,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2318,
				},
				{
					["num"] = 1,
					["id"] = 4231,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1306526] = {
			["name"] = "Elderwild Waistcord",
			["spell"] = 1306526,
			["productid"] = 279252,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
				{
					["num"] = 12,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306527] = {
			["name"] = "Outlaw's Collar",
			["spell"] = 1306527,
			["productid"] = 279253,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 248824,
				},
				{
					["num"] = 22,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306528] = {
			["name"] = "Elderwild Pants",
			["spell"] = 1306528,
			["productid"] = 279254,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 248824,
				},
				{
					["num"] = 18,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306529] = {
			["name"] = "Eternity Pauldrons",
			["spell"] = 1306529,
			["productid"] = 279255,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
				{
					["num"] = 12,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306530] = {
			["name"] = "Tranquil Wristguards",
			["spell"] = 1306530,
			["productid"] = 279256,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
				{
					["num"] = 10,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306531] = {
			["name"] = "Mourning Handguards",
			["spell"] = 1306531,
			["productid"] = 279257,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 248824,
				},
				{
					["num"] = 12,
					["id"] = 248825,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306532] = {
			["name"] = "Wild Leather Armor Kit",
			["spell"] = 1306532,
			["productid"] = 279258,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 22,
					["id"] = 248825,
				},
				{
					["num"] = 3,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
	},
	[171] = {
		[426607] = {
			["name"] = "Elixir of Coalesced Regret",
			["spell"] = 426607,
			["productid"] = 210708,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 3820,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 5,
					["id"] = 3369,
				},
				{
					["num"] = 1,
					["id"] = 11083,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[435969] = {
			["name"] = "Insulating Gniodine",
			["spell"] = 435969,
			["productid"] = 213372,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 5,
					["id"] = 213371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[435971] = {
			["name"] = "Mildly Irradiated Rejuvenation Potion",
			["spell"] = 435971,
			["productid"] = 215162,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 213371,
				},
				{
					["num"] = 1,
					["id"] = 2456,
				},
				{
					["num"] = 3,
					["id"] = 215430,
				},
				{
					["num"] = 5,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[439960] = {
			["name"] = "Lesser Arcane Elixir",
			["spell"] = 439960,
			["productid"] = 217398,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3821,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[446226] = {
			["name"] = "Flask of Everlasting Nightmares",
			["spell"] = 446226,
			["productid"] = 221024,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446851] = {
			["name"] = "Jar of Nightmarish Mojo",
			["spell"] = 446851,
			["productid"] = 221313,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 5,
					["id"] = 221312,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[448085] = {
			["name"] = "Flask of Restless Dreams",
			["spell"] = 448085,
			["productid"] = 222952,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1213544] = {
			["name"] = "Flask of Unyielding Sorrow",
			["spell"] = 1213544,
			["productid"] = 233966,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 234012,
				},
				{
					["num"] = 1,
					["id"] = 13511,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213546] = {
			["name"] = "Flask of Ancient Knowledge",
			["spell"] = 1213546,
			["productid"] = 233964,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 1,
					["id"] = 13512,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213548] = {
			["name"] = "Flask of the Old Gods",
			["spell"] = 1213548,
			["productid"] = 233965,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 234006,
				},
				{
					["num"] = 1,
					["id"] = 13510,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213552] = {
			["name"] = "Flask of Madness",
			["spell"] = 1213552,
			["productid"] = 233962,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 234010,
				},
				{
					["num"] = 1,
					["id"] = 13513,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213559] = {
			["name"] = "Elixir of the Honey Badger",
			["spell"] = 1213559,
			["productid"] = 233967,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13465,
				},
				{
					["num"] = 2,
					["id"] = 234012,
				},
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213563] = {
			["name"] = "Elixir of the Mage-Lord",
			["spell"] = 1213563,
			["productid"] = 233968,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13466,
				},
				{
					["num"] = 2,
					["id"] = 234012,
				},
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213565] = {
			["name"] = "Elixir of the Ironside",
			["spell"] = 1213565,
			["productid"] = 233969,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13467,
				},
				{
					["num"] = 2,
					["id"] = 234012,
				},
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213571] = {
			["name"] = "Elixir of Alacrity",
			["spell"] = 1213571,
			["productid"] = 233977,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13463,
				},
				{
					["num"] = 2,
					["id"] = 234012,
				},
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1230564] = {
			["name"] = "Mana Well",
			["spell"] = 1230564,
			["productid"] = 279956,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2447,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1231583] = {
			["name"] = "Major Discolored Healing Potion",
			["spell"] = 1231583,
			["productid"] = 241650,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 1,
					["id"] = 13466,
				},
				{
					["num"] = 1,
					["id"] = 730,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1244421] = {
			["name"] = "Distilled Firewater",
			["spell"] = 1244421,
			["productid"] = 246948,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3819,
				},
				{
					["num"] = 2,
					["id"] = 8846,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1244645] = {
			["name"] = "Lesser Discolored Healing Potion",
			["spell"] = 1244645,
			["productid"] = 247239,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3371,
				},
				{
					["num"] = 1,
					["id"] = 2450,
				},
				{
					["num"] = 1,
					["id"] = 730,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1244646] = {
			["name"] = "Discolored Healing Potion",
			["spell"] = 1244646,
			["productid"] = 247240,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 1,
					["id"] = 2453,
				},
				{
					["num"] = 1,
					["id"] = 730,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1244647] = {
			["name"] = "Greater Discolored Healing Potion",
			["spell"] = 1244647,
			["productid"] = 247241,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 1,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 730,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1244648] = {
			["name"] = "Superior Discolored Healing Potion",
			["spell"] = 1244648,
			["productid"] = 247242,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 1,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 730,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1245246] = {
			["name"] = "Minor Arcane Elixir",
			["spell"] = 1245246,
			["productid"] = 247754,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2447,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1245250] = {
			["name"] = "Elixir of Minor Force",
			["spell"] = 1245250,
			["productid"] = 247755,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 765,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1249630] = {
			["name"] = "Cerulean Dye",
			["spell"] = 1249630,
			["productid"] = 249409,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249399,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "40",
		},
		[1249631] = {
			["name"] = "Magenta Dye",
			["spell"] = 1249631,
			["productid"] = 249430,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249424,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1249632] = {
			["name"] = "Viridian Dye",
			["spell"] = 1249632,
			["productid"] = 249431,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249274,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1249633] = {
			["name"] = "Sulfuric Acid",
			["spell"] = 1249633,
			["productid"] = 249410,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249391,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "40",
		},
		[1250775] = {
			["name"] = "Revealing Draught",
			["spell"] = 1250775,
			["productid"] = 250326,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3818,
				},
				{
					["num"] = 1,
					["id"] = 3358,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1250776] = {
			["name"] = "Potion of Predatory Senses",
			["spell"] = 1250776,
			["productid"] = 250327,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3818,
				},
				{
					["num"] = 2,
					["id"] = 3821,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1250777] = {
			["name"] = "Elixir of Cunning",
			["spell"] = 1250777,
			["productid"] = 250328,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 13463,
				},
				{
					["num"] = 2,
					["id"] = 8846,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250778] = {
			["name"] = "Elixir of the Phalanx",
			["spell"] = 1250778,
			["productid"] = 250329,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13464,
				},
				{
					["num"] = 4,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1250779] = {
			["name"] = "Minor Cleric's Elixir",
			["spell"] = 1250779,
			["productid"] = 250330,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 785,
				},
				{
					["num"] = 1,
					["id"] = 2453,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "40",
		},
		[1250780] = {
			["name"] = "Lesser Cleric's Elixir",
			["spell"] = 1250780,
			["productid"] = 250331,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3356,
				},
				{
					["num"] = 2,
					["id"] = 3357,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1250781] = {
			["name"] = "Cleric's Elixir",
			["spell"] = 1250781,
			["productid"] = 250332,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3819,
				},
				{
					["num"] = 2,
					["id"] = 4625,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1250782] = {
			["name"] = "Greater Cleric's Elixir",
			["spell"] = 1250782,
			["productid"] = 250333,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8836,
				},
				{
					["num"] = 1,
					["id"] = 8831,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1250783] = {
			["name"] = "Elixir of Fortitude",
			["spell"] = 1250783,
			["productid"] = 250334,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3821,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1250784] = {
			["name"] = "Elixir of Greater Fortitude",
			["spell"] = 1250784,
			["productid"] = 250335,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1250785] = {
			["name"] = "Elixir of Wicked Regeneration",
			["spell"] = 1250785,
			["productid"] = 250336,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 13464,
				},
				{
					["num"] = 2,
					["id"] = 13463,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1250786] = {
			["name"] = "Elixir of the Owl",
			["spell"] = 1250786,
			["productid"] = 250337,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 13463,
				},
				{
					["num"] = 2,
					["id"] = 13465,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1250787] = {
			["name"] = "Elixir of Sages",
			["spell"] = 1250787,
			["productid"] = 250338,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 13463,
				},
				{
					["num"] = 2,
					["id"] = 13464,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250788] = {
			["name"] = "Minor Mageblood Elixir",
			["spell"] = 1250788,
			["productid"] = 250339,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 785,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "20",
		},
		[1250789] = {
			["name"] = "Lesser Mageblood Elixir",
			["spell"] = 1250789,
			["productid"] = 250340,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1250790] = {
			["name"] = "Greater Mageblood Elixir",
			["spell"] = 1250790,
			["productid"] = 250341,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8839,
				},
				{
					["num"] = 2,
					["id"] = 8836,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1250791] = {
			["name"] = "Lesser Arcane Elixir",
			["spell"] = 1250791,
			["productid"] = 250342,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1250792] = {
			["name"] = "Elixir of Nature Power",
			["spell"] = 1250792,
			["productid"] = 250343,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 13464,
				},
				{
					["num"] = 2,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1250793] = {
			["name"] = "Elixir of Minor Spirit",
			["spell"] = 1250793,
			["productid"] = 250344,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2449,
				},
				{
					["num"] = 1,
					["id"] = 2447,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1250794] = {
			["name"] = "Elixir of Lesser Spirit",
			["spell"] = 1250794,
			["productid"] = 250345,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3355,
				},
				{
					["num"] = 1,
					["id"] = 785,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "60",
		},
		[1250795] = {
			["name"] = "Elixir of Spirit",
			["spell"] = 1250795,
			["productid"] = 250346,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3358,
				},
				{
					["num"] = 1,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "110",
		},
		[1250796] = {
			["name"] = "Elixir of Greater Spirit",
			["spell"] = 1250796,
			["productid"] = 250347,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8836,
				},
				{
					["num"] = 2,
					["id"] = 8831,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[1250797] = {
			["name"] = "Elixir of the Whale",
			["spell"] = 1250797,
			["productid"] = 250348,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 13463,
				},
				{
					["num"] = 1,
					["id"] = 8846,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250798] = {
			["name"] = "Elixir of Strength",
			["spell"] = 1250798,
			["productid"] = 250349,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3355,
				},
				{
					["num"] = 1,
					["id"] = 3821,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1250799] = {
			["name"] = "Elixir of Ferocity",
			["spell"] = 1250799,
			["productid"] = 250350,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8846,
				},
				{
					["num"] = 1,
					["id"] = 8845,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250800] = {
			["name"] = "Elixir of the Grizzly",
			["spell"] = 1250800,
			["productid"] = 250351,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8846,
				},
				{
					["num"] = 1,
					["id"] = 8839,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[1250801] = {
			["name"] = "Elixir of Lesser Intellect",
			["spell"] = 1250801,
			["productid"] = 250353,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1250802] = {
			["name"] = "Elixir of Intellect",
			["spell"] = 1250802,
			["productid"] = 250354,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3358,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1251729] = {
			["name"] = "Minor Spellblasting Potion",
			["spell"] = 1251729,
			["productid"] = 250932,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 765,
				},
				{
					["num"] = 1,
					["id"] = 2447,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1251730] = {
			["name"] = "Lesser Spellblasting Potion",
			["spell"] = 1251730,
			["productid"] = 250933,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 785,
				},
				{
					["num"] = 2,
					["id"] = 765,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1251731] = {
			["name"] = "Spellblasting Potion",
			["spell"] = 1251731,
			["productid"] = 250934,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3355,
				},
				{
					["num"] = 1,
					["id"] = 3369,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1251732] = {
			["name"] = "Greater Spellblasting Potion",
			["spell"] = 1251732,
			["productid"] = 250935,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 3818,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[1251733] = {
			["name"] = "Superior Spellblasting Potion",
			["spell"] = 1251733,
			["productid"] = 250936,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3819,
				},
				{
					["num"] = 2,
					["id"] = 3358,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1251734] = {
			["name"] = "Major Spellblasting Potion",
			["spell"] = 1251734,
			["productid"] = 250937,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13463,
				},
				{
					["num"] = 1,
					["id"] = 13465,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1251735] = {
			["name"] = "Minor Frenzy Potion",
			["spell"] = 1251735,
			["productid"] = 250938,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2449,
				},
				{
					["num"] = 1,
					["id"] = 765,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "35",
		},
		[1251736] = {
			["name"] = "Lesser Frenzy Potion",
			["spell"] = 1251736,
			["productid"] = 250939,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2450,
				},
				{
					["num"] = 2,
					["id"] = 2449,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "85",
		},
		[1251737] = {
			["name"] = "Frenzy Potion",
			["spell"] = 1251737,
			["productid"] = 250940,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3818,
				},
				{
					["num"] = 2,
					["id"] = 2450,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1251738] = {
			["name"] = "Greater Frenzy Potion",
			["spell"] = 1251738,
			["productid"] = 250941,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4625,
				},
				{
					["num"] = 2,
					["id"] = 3818,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1251739] = {
			["name"] = "Superior Frenzy Potion",
			["spell"] = 1251739,
			["productid"] = 250942,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8839,
				},
				{
					["num"] = 2,
					["id"] = 4625,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1251740] = {
			["name"] = "Major Frenzy Potion",
			["spell"] = 1251740,
			["productid"] = 250943,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 13466,
				},
				{
					["num"] = 2,
					["id"] = 8839,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1251741] = {
			["name"] = "Minor Mender's Potion",
			["spell"] = 1251741,
			["productid"] = 250944,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 785,
				},
				{
					["num"] = 1,
					["id"] = 2453,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "25",
		},
		[1251742] = {
			["name"] = "Lesser Mender's Potion",
			["spell"] = 1251742,
			["productid"] = 250945,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3356,
				},
				{
					["num"] = 2,
					["id"] = 3357,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1251743] = {
			["name"] = "Mender's Potion",
			["spell"] = 1251743,
			["productid"] = 250946,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3819,
				},
				{
					["num"] = 2,
					["id"] = 4625,
				},
				{
					["num"] = 1,
					["id"] = 3372,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1251744] = {
			["name"] = "Greater Mender's Potion",
			["spell"] = 1251744,
			["productid"] = 250947,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8836,
				},
				{
					["num"] = 1,
					["id"] = 8831,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1251745] = {
			["name"] = "Superior Mender's Potion",
			["spell"] = 1251745,
			["productid"] = 250948,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 8836,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1251747] = {
			["name"] = "Major Mender's Potion",
			["spell"] = 1251747,
			["productid"] = 250949,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 13463,
				},
				{
					["num"] = 1,
					["id"] = 8838,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1251748] = {
			["name"] = "Potion of Venomous Blood",
			["spell"] = 1251748,
			["productid"] = 250950,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8846,
				},
				{
					["num"] = 2,
					["id"] = 13466,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1251749] = {
			["name"] = "Caustic Smog Potion",
			["spell"] = 1251749,
			["productid"] = 250951,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8845,
				},
				{
					["num"] = 2,
					["id"] = 3369,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1251751] = {
			["name"] = "Dragonfire Potion",
			["spell"] = 1251751,
			["productid"] = 250953,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 13465,
				},
				{
					["num"] = 2,
					["id"] = 4625,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1251752] = {
			["name"] = "Potion of Elemental Purging",
			["spell"] = 1251752,
			["productid"] = 250954,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4625,
				},
				{
					["num"] = 2,
					["id"] = 3819,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1251753] = {
			["name"] = "Potion of Beast Slaying",
			["spell"] = 1251753,
			["productid"] = 250955,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 8846,
				},
				{
					["num"] = 2,
					["id"] = 13466,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1263005] = {
			["name"] = "Fermenter",
			["spell"] = 1263005,
			["productid"] = 279970,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 1,
					["id"] = 3356,
				},
				{
					["num"] = 1,
					["id"] = 2452,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263078] = {
			["name"] = "Alchemy Laboratory",
			["spell"] = 1263078,
			["productid"] = 279990,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273125,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 2,
					["id"] = 13463,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1293559] = {
			["name"] = "Flask of Natural Accuracy",
			["spell"] = 1293559,
			["productid"] = 274273,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 248822,
				},
				{
					["num"] = 12,
					["id"] = 248821,
				},
				{
					["num"] = 9,
					["id"] = 13464,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1293560] = {
			["name"] = "Flask of Natural Aggression",
			["spell"] = 1293560,
			["productid"] = 274274,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 248822,
				},
				{
					["num"] = 18,
					["id"] = 248821,
				},
				{
					["num"] = 6,
					["id"] = 13465,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1293561] = {
			["name"] = "Flask of Natural Precision",
			["spell"] = 1293561,
			["productid"] = 274275,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 248822,
				},
				{
					["num"] = 12,
					["id"] = 248823,
				},
				{
					["num"] = 9,
					["id"] = 13463,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1293562] = {
			["name"] = "Flask of Natural Swiftness",
			["spell"] = 1293562,
			["productid"] = 274276,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 248822,
				},
				{
					["num"] = 18,
					["id"] = 248823,
				},
				{
					["num"] = 6,
					["id"] = 13467,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1317279] = {
			["name"] = "Transmute: Legionite",
			["spell"] = 1317279,
			["productid"] = 251290,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 248819,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
	},
	[185] = {
		[470359] = {
			["name"] = "Darkclaw Bisque",
			["spell"] = 470359,
			["productid"] = 232436,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 13888,
				},
				{
					["num"] = 1,
					["id"] = 227813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "315",
		},
		[470370] = {
			["name"] = "Smoked Redgill",
			["spell"] = 470370,
			["productid"] = 232438,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 13758,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "315",
		},
		[1225758] = {
			["name"] = "Prowler Steak",
			["spell"] = 1225758,
			["productid"] = 238637,
			["type"] = "item",
			["nummade"] = {
				2,
				2,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12202,
				},
				{
					["num"] = 1,
					["id"] = 239016,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1225759] = {
			["name"] = "Filet o' Flank",
			["spell"] = 1225759,
			["productid"] = 238638,
			["type"] = "item",
			["nummade"] = {
				2,
				2,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12203,
				},
				{
					["num"] = 1,
					["id"] = 239016,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1225760] = {
			["name"] = "Sunrise Omelette",
			["spell"] = 1225760,
			["productid"] = 238639,
			["type"] = "item",
			["nummade"] = {
				2,
				2,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12207,
				},
				{
					["num"] = 1,
					["id"] = 239016,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1225762] = {
			["name"] = "Specklefin Feast",
			["spell"] = 1225762,
			["productid"] = 238641,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4603,
				},
				{
					["num"] = 4,
					["id"] = 12184,
				},
				{
					["num"] = 3,
					["id"] = 6362,
				},
				{
					["num"] = 1,
					["id"] = 239017,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1225763] = {
			["name"] = "Grand Lobster Banquet",
			["spell"] = 1225763,
			["productid"] = 238642,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 13888,
				},
				{
					["num"] = 4,
					["id"] = 3712,
				},
				{
					["num"] = 3,
					["id"] = 3404,
				},
				{
					["num"] = 1,
					["id"] = 239017,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1229737] = {
			["name"] = "Basic Campfire",
			["spell"] = 1229737,
			["productid"] = 279981,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1247741] = {
			["name"] = "Spinefin Halibut",
			["spell"] = 1247741,
			["productid"] = 8957,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8959,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1249957] = {
			["name"] = "Peace Tea",
			["spell"] = 1249957,
			["productid"] = 249865,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 159,
				},
				{
					["num"] = 2,
					["id"] = 2447,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "20",
		},
		[1249958] = {
			["name"] = "Royal Tea",
			["spell"] = 1249958,
			["productid"] = 249866,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1179,
				},
				{
					["num"] = 2,
					["id"] = 785,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1249959] = {
			["name"] = "Root Tea",
			["spell"] = 1249959,
			["productid"] = 249867,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1205,
				},
				{
					["num"] = 2,
					["id"] = 3357,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "145",
		},
		[1249960] = {
			["name"] = "Triage Tea",
			["spell"] = 1249960,
			["productid"] = 249868,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1708,
				},
				{
					["num"] = 2,
					["id"] = 3818,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1249961] = {
			["name"] = "Sunny Tea",
			["spell"] = 1249961,
			["productid"] = 249869,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1645,
				},
				{
					["num"] = 2,
					["id"] = 8838,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1249962] = {
			["name"] = "Sage's Tea",
			["spell"] = 1249962,
			["productid"] = 249870,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8766,
				},
				{
					["num"] = 2,
					["id"] = 13465,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1249963] = {
			["name"] = "Venomous Smoothie",
			["spell"] = 1249963,
			["productid"] = 249871,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 159,
				},
				{
					["num"] = 1,
					["id"] = 2678,
				},
				{
					["num"] = 1,
					["id"] = 1475,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "20",
		},
		[1249964] = {
			["name"] = "Slimy Smoothie",
			["spell"] = 1249964,
			["productid"] = 249872,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1179,
				},
				{
					["num"] = 2,
					["id"] = 2678,
				},
				{
					["num"] = 1,
					["id"] = 3174,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1249965] = {
			["name"] = "Mrrggl Smrrthle",
			["spell"] = 1249965,
			["productid"] = 249873,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1205,
				},
				{
					["num"] = 2,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 1468,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1249966] = {
			["name"] = "Calcified Smoothie",
			["spell"] = 1249966,
			["productid"] = 249874,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1708,
				},
				{
					["num"] = 3,
					["id"] = 2692,
				},
				{
					["num"] = 1,
					["id"] = 5637,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1249967] = {
			["name"] = "Spicy Smoothie",
			["spell"] = 1249967,
			["productid"] = 249875,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 1645,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
				{
					["num"] = 1,
					["id"] = 4402,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1249968] = {
			["name"] = "Wicked Smoothie",
			["spell"] = 1249968,
			["productid"] = 249876,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 8766,
				},
				{
					["num"] = 4,
					["id"] = 3713,
				},
				{
					["num"] = 1,
					["id"] = 8146,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1250142] = {
			["name"] = "Savory Stag Sliders",
			["spell"] = 1250142,
			["productid"] = 250065,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 5471,
				},
				{
					["num"] = 3,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1250143] = {
			["name"] = "Soaring Pamplona",
			["spell"] = 1250143,
			["productid"] = 250066,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3404,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250144] = {
			["name"] = "Bat Hachee",
			["spell"] = 1250144,
			["productid"] = 250067,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 12223,
				},
				{
					["num"] = 2,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250145] = {
			["name"] = "Savory Turtle Stew",
			["spell"] = 1250145,
			["productid"] = 250068,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3712,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250146] = {
			["name"] = "Flank au Poivre",
			["spell"] = 1250146,
			["productid"] = 250069,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 12203,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1250147] = {
			["name"] = "Bear Bruscitti",
			["spell"] = 1250147,
			["productid"] = 250070,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3730,
				},
				{
					["num"] = 3,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250148] = {
			["name"] = "Steaming Stag Steak",
			["spell"] = 1250148,
			["productid"] = 250071,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 5471,
				},
				{
					["num"] = 4,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250149] = {
			["name"] = "Swiftstrike Steak",
			["spell"] = 1250149,
			["productid"] = 250072,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 12202,
				},
				{
					["num"] = 2,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250150] = {
			["name"] = "Raging Raptor Ribs",
			["spell"] = 1250150,
			["productid"] = 250073,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12184,
				},
				{
					["num"] = 3,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250151] = {
			["name"] = "Bear Brisket",
			["spell"] = 1250151,
			["productid"] = 250074,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 3730,
				},
				{
					["num"] = 3,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1250152] = {
			["name"] = "Prehistoric Pulled Raptor",
			["spell"] = 1250152,
			["productid"] = 250075,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 12184,
				},
				{
					["num"] = 4,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1250153] = {
			["name"] = "Raptor Rouladen",
			["spell"] = 1250153,
			["productid"] = 250076,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12184,
				},
				{
					["num"] = 4,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1250154] = {
			["name"] = "Twice-Spiced Raptor Slice",
			["spell"] = 1250154,
			["productid"] = 250077,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12184,
				},
				{
					["num"] = 2,
					["id"] = 2678,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "105",
		},
		[1250155] = {
			["name"] = "Giant Scrambled Eggs",
			["spell"] = 1250155,
			["productid"] = 250078,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12207,
				},
				{
					["num"] = 4,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1250156] = {
			["name"] = "Tasty Raptor Bites",
			["spell"] = 1250156,
			["productid"] = 250079,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3685,
				},
				{
					["num"] = 4,
					["id"] = 2678,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "25",
		},
		[1250157] = {
			["name"] = "Breakfast Omelette",
			["spell"] = 1250157,
			["productid"] = 250080,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6889,
				},
				{
					["num"] = 4,
					["id"] = 2678,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1250158] = {
			["name"] = "Clam Linguine",
			["spell"] = 1250158,
			["productid"] = 250081,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 7974,
				},
				{
					["num"] = 4,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1252566] = {
			["name"] = "Savory Whimsyfin Delight",
			["spell"] = 1252566,
			["productid"] = 251525,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 251524,
				},
				{
					["num"] = 1,
					["id"] = 2678,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1255241] = {
			["name"] = "Cleansing Stew",
			["spell"] = 1255241,
			["productid"] = 252683,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 252948,
				},
				{
					["num"] = 1,
					["id"] = 5471,
				},
				{
					["num"] = 1,
					["id"] = 12207,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1262978] = {
			["name"] = "Cookie's Feast",
			["spell"] = 1262978,
			["productid"] = 279957,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12037,
				},
				{
					["num"] = 1,
					["id"] = 12204,
				},
				{
					["num"] = 1,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1263067] = {
			["name"] = "Iron Oven",
			["spell"] = 1263067,
			["productid"] = 279982,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 10284,
				},
				{
					["num"] = 5,
					["id"] = 159,
				},
				{
					["num"] = 4,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1270632] = {
			["name"] = "Critter Cookie",
			["spell"] = 1270632,
			["productid"] = 263507,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 10284,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1270633] = {
			["name"] = "Skywall Souffle",
			["spell"] = 1270633,
			["productid"] = 263509,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 6889,
				},
				{
					["num"] = 1,
					["id"] = 10284,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "20",
		},
		[1270635] = {
			["name"] = "Pincer Bites",
			["spell"] = 1270635,
			["productid"] = 263512,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2675,
				},
				{
					["num"] = 1,
					["id"] = 10284,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "30",
		},
		[1283400] = {
			["name"] = "Journeyman Campfire",
			["spell"] = 1283400,
			["productid"] = 279961,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "85",
		},
		[1291341] = {
			["name"] = "Expert Campfire",
			["spell"] = 1291341,
			["productid"] = 279974,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 272941,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1294014] = {
			["name"] = "Sweetpaw Jam",
			["spell"] = 1294014,
			["productid"] = 267341,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 249796,
				},
				{
					["num"] = 1,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1295805] = {
			["name"] = "Briny Seafood Stew",
			["spell"] = 1295805,
			["productid"] = 274971,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 730,
				},
				{
					["num"] = 1,
					["id"] = 12206,
				},
				{
					["num"] = 1,
					["id"] = 2692,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1295834] = {
			["name"] = "Plain Ol' Paletusk",
			["spell"] = 1295834,
			["productid"] = 274976,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 769,
				},
				{
					["num"] = 1,
					["id"] = 2678,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1319313] = {
			["name"] = "Plated Armorfish",
			["spell"] = 1319313,
			["productid"] = 286152,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 13890,
				},
				{
					["num"] = 1,
					["id"] = 3713,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
	},
	[186] = {
		[1213638] = {
			["name"] = "Smelt Obsidian-Infused Thorium Bar",
			["spell"] = 1213638,
			["productid"] = 234003,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12655,
				},
				{
					["num"] = 2,
					["id"] = 22203,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1230161] = {
			["name"] = "Lodestone",
			["spell"] = 1230161,
			["productid"] = 279960,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2835,
				},
				{
					["num"] = 1,
					["id"] = 2840,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1249637] = {
			["name"] = "Smelt Azerothium",
			["spell"] = 1249637,
			["productid"] = 249726,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249426,
				},
				{
					["num"] = 1,
					["id"] = 3857,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1262975] = {
			["name"] = "Rock Garden",
			["spell"] = 1262975,
			["productid"] = 279948,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2838,
				},
				{
					["num"] = 1,
					["id"] = 2772,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263071] = {
			["name"] = "Molten Foundry",
			["spell"] = 1263071,
			["productid"] = 279952,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 12359,
				},
				{
					["num"] = 2,
					["id"] = 12365,
				},
				{
					["num"] = 1,
					["id"] = 6037,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1306126] = {
			["name"] = "Smelt Heavy Thorium",
			["spell"] = 1306126,
			["productid"] = 251291,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 248815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
	},
	[197] = {
		[428424] = {
			["name"] = "Phoenix Bindings",
			["spell"] = 428424,
			["productid"] = 210781,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 814,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[429351] = {
			["name"] = "Extraplanar Spidersilk Boots",
			["spell"] = 429351,
			["productid"] = 210795,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 211422,
				},
				{
					["num"] = 1,
					["id"] = 4320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[435610] = {
			["name"] = "Gneuro-Linked Arcano-Filament Monocle",
			["spell"] = 435610,
			["productid"] = 215111,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 213379,
				},
				{
					["num"] = 1,
					["id"] = 213369,
				},
				{
					["num"] = 1,
					["id"] = 213372,
				},
				{
					["num"] = 10,
					["id"] = 11137,
				},
				{
					["num"] = 10,
					["id"] = 4339,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435827] = {
			["name"] = "Hyperconductive Arcano-Filament",
			["spell"] = 435827,
			["productid"] = 213379,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4339,
				},
				{
					["num"] = 5,
					["id"] = 213378,
				},
				{
					["num"] = 5,
					["id"] = 8343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[435841] = {
			["name"] = "Invoker's Cord",
			["spell"] = 435841,
			["productid"] = 215366,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 1210,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 1,
					["id"] = 4340,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[435848] = {
			["name"] = "Invoker's Mantle",
			["spell"] = 435848,
			["productid"] = 215365,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 4340,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[439085] = {
			["name"] = "Crimson Silk Robe",
			["spell"] = 439085,
			["productid"] = 217245,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 7068,
				},
				{
					["num"] = 2,
					["id"] = 3827,
				},
				{
					["num"] = 4,
					["id"] = 2604,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[439086] = {
			["name"] = "Black Mageweave Vest",
			["spell"] = 439086,
			["productid"] = 217246,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[439088] = {
			["name"] = "Black Mageweave Leggings",
			["spell"] = 439088,
			["productid"] = 217247,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[439091] = {
			["name"] = "Earthen Silk Belt",
			["spell"] = 439091,
			["productid"] = 217248,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 7067,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
				{
					["num"] = 1,
					["id"] = 7071,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[439093] = {
			["name"] = "Crimson Silk Shoulders",
			["spell"] = 439093,
			["productid"] = 217250,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 6371,
				},
				{
					["num"] = 2,
					["id"] = 2604,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[439094] = {
			["name"] = "Long Silken Cloak",
			["spell"] = 439094,
			["productid"] = 217252,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 3827,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[439097] = {
			["name"] = "Boots of the Enchanter",
			["spell"] = 439097,
			["productid"] = 217253,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
				{
					["num"] = 2,
					["id"] = 4337,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[439098] = {
			["name"] = "Crimson Silk Belt",
			["spell"] = 439098,
			["productid"] = 217255,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 7071,
				},
				{
					["num"] = 2,
					["id"] = 2604,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[439100] = {
			["name"] = "Earthen Vest",
			["spell"] = 439100,
			["productid"] = 217256,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[439102] = {
			["name"] = "Enchanter's Cowl",
			["spell"] = 439102,
			["productid"] = 217257,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 4337,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[446193] = {
			["name"] = "Fractured Mind Pauldrons",
			["spell"] = 446193,
			["productid"] = 220750,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 8,
					["id"] = 14256,
				},
				{
					["num"] = 8,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446194] = {
			["name"] = "Mantle of Insanity",
			["spell"] = 446194,
			["productid"] = 220749,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 10,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446195] = {
			["name"] = "Shoulderpads of the Deranged",
			["spell"] = 446195,
			["productid"] = 220751,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 6,
					["id"] = 14256,
				},
				{
					["num"] = 1,
					["id"] = 7080,
				},
				{
					["num"] = 3,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[461692] = {
			["name"] = "Synthetic Gordok Ogre Suit",
			["spell"] = 461692,
			["productid"] = 227855,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 18240,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[461708] = {
			["name"] = "Incandescent Mooncloth Robe",
			["spell"] = 461708,
			["productid"] = 227861,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 2,
					["id"] = 13926,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461727] = {
			["name"] = "Leather-Reinforced Runecloth Bag",
			["spell"] = 461727,
			["productid"] = 227844,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 15407,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461747] = {
			["name"] = "Incandescent Mooncloth Vest",
			["spell"] = 461747,
			["productid"] = 227860,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461750] = {
			["name"] = "Incandescent Mooncloth Circlet",
			["spell"] = 461750,
			["productid"] = 227863,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 6,
					["id"] = 14342,
				},
				{
					["num"] = 1,
					["id"] = 12800,
				},
				{
					["num"] = 2,
					["id"] = 12810,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[461752] = {
			["name"] = "Incandescent Mooncloth Leggings",
			["spell"] = 461752,
			["productid"] = 227864,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[462282] = {
			["name"] = "Embroidered Belt of the Archmage",
			["spell"] = 462282,
			["productid"] = 228476,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 10,
					["id"] = 9210,
				},
				{
					["num"] = 10,
					["id"] = 14342,
				},
				{
					["num"] = 12,
					["id"] = 7080,
				},
				{
					["num"] = 12,
					["id"] = 7078,
				},
				{
					["num"] = 6,
					["id"] = 14344,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[463972] = {
			["name"] = "Bottomless Bag",
			["spell"] = 463972,
			["productid"] = 228994,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 12,
					["id"] = 14342,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 2,
					["id"] = 17012,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213527] = {
			["name"] = "Vampiric Cowl",
			["spell"] = 1213527,
			["productid"] = 233826,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 14342,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213530] = {
			["name"] = "Vampiric Shawl",
			["spell"] = 1213530,
			["productid"] = 233833,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 15,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 14342,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213532] = {
			["name"] = "Vampiric Robe",
			["spell"] = 1213532,
			["productid"] = 233837,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 25,
					["id"] = 234009,
				},
				{
					["num"] = 12,
					["id"] = 14342,
				},
				{
					["num"] = 12,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213534] = {
			["name"] = "Qiraji Silk Scarf",
			["spell"] = 1213534,
			["productid"] = 233956,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 234007,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213536] = {
			["name"] = "Qiraji Silk Cape",
			["spell"] = 1213536,
			["productid"] = 233958,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 234007,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213538] = {
			["name"] = "Qiraji Silk Cloak",
			["spell"] = 1213538,
			["productid"] = 233959,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 234007,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213540] = {
			["name"] = "Qiraji Silk Drape",
			["spell"] = 1213540,
			["productid"] = 233960,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 9,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 234007,
				},
				{
					["num"] = 4,
					["id"] = 15407,
				},
				{
					["num"] = 8,
					["id"] = 12810,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213740] = {
			["name"] = "Sylvan Shoulders",
			["spell"] = 1213740,
			["productid"] = 234312,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
				{
					["num"] = 3,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213742] = {
			["name"] = "Sylvan Crown",
			["spell"] = 1213742,
			["productid"] = 234315,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 3,
					["id"] = 12803,
				},
				{
					["num"] = 3,
					["id"] = 14227,
				},
				{
					["num"] = 4,
					["id"] = 19726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213744] = {
			["name"] = "Sylvan Vest",
			["spell"] = 1213744,
			["productid"] = 234317,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 3,
					["id"] = 19726,
				},
				{
					["num"] = 2,
					["id"] = 12803,
				},
				{
					["num"] = 3,
					["id"] = 14227,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1214173] = {
			["name"] = "Bolt of Qiraji Silk",
			["spell"] = 1214173,
			["productid"] = 234009,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 234008,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1214306] = {
			["name"] = "Dreamscale Bracers",
			["spell"] = 1214306,
			["productid"] = 234484,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 20381,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 6,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1214307] = {
			["name"] = "Dreamscale Mitts",
			["spell"] = 1214307,
			["productid"] = 234485,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 14048,
				},
				{
					["num"] = 5,
					["id"] = 20381,
				},
				{
					["num"] = 4,
					["id"] = 12803,
				},
				{
					["num"] = 4,
					["id"] = 14342,
				},
				{
					["num"] = 6,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1223760] = {
			["name"] = "Glacial Vest",
			["spell"] = 1223760,
			["productid"] = 236694,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 236656,
				},
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 6,
					["id"] = 7080,
				},
				{
					["num"] = 8,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223762] = {
			["name"] = "Glacial Cloak",
			["spell"] = 1223762,
			["productid"] = 236690,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223764] = {
			["name"] = "Glacial Gloves",
			["spell"] = 1223764,
			["productid"] = 236692,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223766] = {
			["name"] = "Glacial Wrists",
			["spell"] = 1223766,
			["productid"] = 236693,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 236656,
				},
				{
					["num"] = 2,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223768] = {
			["name"] = "Frosty Vest",
			["spell"] = 1223768,
			["productid"] = 236706,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 236656,
				},
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 6,
					["id"] = 7080,
				},
				{
					["num"] = 8,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223770] = {
			["name"] = "Frosty Gloves",
			["spell"] = 1223770,
			["productid"] = 236705,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 236656,
				},
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1223772] = {
			["name"] = "Frosty Wrists",
			["spell"] = 1223772,
			["productid"] = 236704,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 236656,
				},
				{
					["num"] = 2,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 4,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1224607] = {
			["name"] = "Scarlet Augur's Hood",
			["spell"] = 1224607,
			["productid"] = 238264,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 2,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224608] = {
			["name"] = "Scarlet Augur's Mantle",
			["spell"] = 1224608,
			["productid"] = 238265,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224609] = {
			["name"] = "Scarlet Augur's Vestments",
			["spell"] = 1224609,
			["productid"] = 238266,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1224610] = {
			["name"] = "Scarlet Augur's Cuffs",
			["spell"] = 1224610,
			["productid"] = 238267,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224611] = {
			["name"] = "Scarlet Augur's Mitts",
			["spell"] = 1224611,
			["productid"] = 238268,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1224612] = {
			["name"] = "Scarlet Augur's Strap",
			["spell"] = 1224612,
			["productid"] = 238269,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1224613] = {
			["name"] = "Scarlet Augur's Leggings",
			["spell"] = 1224613,
			["productid"] = 238270,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 12,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1224614] = {
			["name"] = "Scarlet Augur's Soles",
			["spell"] = 1224614,
			["productid"] = 238271,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 10,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1227723] = {
			["name"] = "Crusader's Knapsack",
			["spell"] = 1227723,
			["productid"] = 239147,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12811,
				},
				{
					["num"] = 14,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 2604,
				},
				{
					["num"] = 3,
					["id"] = 14227,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1227724] = {
			["name"] = "Crimson Dawnwoven Bag",
			["spell"] = 1227724,
			["productid"] = 239148,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12938,
				},
				{
					["num"] = 24,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 2604,
				},
				{
					["num"] = 2,
					["id"] = 12808,
				},
				{
					["num"] = 2,
					["id"] = 12811,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1229504] = {
			["name"] = "Faction Banner",
			["spell"] = 1229504,
			["productid"] = 279972,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2996,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1257013] = {
			["name"] = "Linen Reagent Bag",
			["spell"] = 1257013,
			["productid"] = 253664,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2996,
				},
				{
					["num"] = 6,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "20",
		},
		[1257017] = {
			["name"] = "Woolen Reagent Bag",
			["spell"] = 1257017,
			["productid"] = 253667,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2997,
				},
				{
					["num"] = 1,
					["id"] = 2321,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "65",
		},
		[1257368] = {
			["name"] = "Novice Arcanist's Sash",
			["spell"] = 1257368,
			["productid"] = 253885,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 2455,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1257369] = {
			["name"] = "Novice Ardent's Sash",
			["spell"] = 1257369,
			["productid"] = 253887,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 118,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1257370] = {
			["name"] = "Pristine Boots",
			["spell"] = 1257370,
			["productid"] = 253889,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257371] = {
			["name"] = "Silky Boots",
			["spell"] = 1257371,
			["productid"] = 253891,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257372] = {
			["name"] = "Flame Boots",
			["spell"] = 1257372,
			["productid"] = 253893,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257373] = {
			["name"] = "Shadow Boots",
			["spell"] = 1257373,
			["productid"] = 253895,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257374] = {
			["name"] = "Pearly Boots",
			["spell"] = 1257374,
			["productid"] = 253897,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257375] = {
			["name"] = "Shining Boots",
			["spell"] = 1257375,
			["productid"] = 253899,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "75",
		},
		[1257376] = {
			["name"] = "Filigreed Pristine Gown",
			["spell"] = 1257376,
			["productid"] = 253901,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257377] = {
			["name"] = "Filigreed Silky Gown",
			["spell"] = 1257377,
			["productid"] = 253903,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257378] = {
			["name"] = "Filigreed Flame Gown",
			["spell"] = 1257378,
			["productid"] = 253905,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257379] = {
			["name"] = "Filigreed Shadow Gown",
			["spell"] = 1257379,
			["productid"] = 253907,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257380] = {
			["name"] = "Filigreed Pearly Gown",
			["spell"] = 1257380,
			["productid"] = 253909,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257381] = {
			["name"] = "Filigreed Shining Gown",
			["spell"] = 1257381,
			["productid"] = 253911,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "70",
		},
		[1257382] = {
			["name"] = "Pristine Gloves",
			["spell"] = 1257382,
			["productid"] = 253913,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257383] = {
			["name"] = "Silky Gloves",
			["spell"] = 1257383,
			["productid"] = 253915,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257384] = {
			["name"] = "Flame Gloves",
			["spell"] = 1257384,
			["productid"] = 253917,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257385] = {
			["name"] = "Shadow Gloves",
			["spell"] = 1257385,
			["productid"] = 253919,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257386] = {
			["name"] = "Pearly Gloves",
			["spell"] = 1257386,
			["productid"] = 253921,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257387] = {
			["name"] = "Shining Gloves",
			["spell"] = 1257387,
			["productid"] = 253923,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 2997,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1257388] = {
			["name"] = "Pristine Sash",
			["spell"] = 1257388,
			["productid"] = 253925,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257389] = {
			["name"] = "Silky Sash",
			["spell"] = 1257389,
			["productid"] = 253927,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257390] = {
			["name"] = "Flame Sash",
			["spell"] = 1257390,
			["productid"] = 253929,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257391] = {
			["name"] = "Shadow Sash",
			["spell"] = 1257391,
			["productid"] = 253931,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257392] = {
			["name"] = "Pearly Sash",
			["spell"] = 1257392,
			["productid"] = 253933,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257393] = {
			["name"] = "Shining Sash",
			["spell"] = 1257393,
			["productid"] = 253935,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 3,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "100",
		},
		[1257394] = {
			["name"] = "Filigreed Pristine Leggings",
			["spell"] = 1257394,
			["productid"] = 253937,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257395] = {
			["name"] = "Filigreed Silky Leggings",
			["spell"] = 1257395,
			["productid"] = 253939,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257396] = {
			["name"] = "Filigreed Flame Leggings",
			["spell"] = 1257396,
			["productid"] = 253941,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257397] = {
			["name"] = "Filigreed Shadow Leggings",
			["spell"] = 1257397,
			["productid"] = 253943,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257398] = {
			["name"] = "Filigreed Pearly Leggings",
			["spell"] = 1257398,
			["productid"] = 253945,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257399] = {
			["name"] = "Filigreed Shining Leggings",
			["spell"] = 1257399,
			["productid"] = 253947,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "95",
		},
		[1257400] = {
			["name"] = "Pristine Circlet",
			["spell"] = 1257400,
			["productid"] = 253949,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257401] = {
			["name"] = "Silky Circlet",
			["spell"] = 1257401,
			["productid"] = 253951,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 3182,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257402] = {
			["name"] = "Flame Circlet",
			["spell"] = 1257402,
			["productid"] = 253953,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 6371,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257403] = {
			["name"] = "Shadow Circlet",
			["spell"] = 1257403,
			["productid"] = 253955,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 1210,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257404] = {
			["name"] = "Pearly Circlet",
			["spell"] = 1257404,
			["productid"] = 253957,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 5498,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257405] = {
			["name"] = "Shining Circlet",
			["spell"] = 1257405,
			["productid"] = 253959,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249391,
				},
				{
					["num"] = 1,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1257406] = {
			["name"] = "Pristine Gown",
			["spell"] = 1257406,
			["productid"] = 253961,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257407] = {
			["name"] = "Silky Gown",
			["spell"] = 1257407,
			["productid"] = 253963,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 3182,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257408] = {
			["name"] = "Flame Gown",
			["spell"] = 1257408,
			["productid"] = 253965,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 6371,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257409] = {
			["name"] = "Shadow Gown",
			["spell"] = 1257409,
			["productid"] = 253967,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257410] = {
			["name"] = "Pearly Gown",
			["spell"] = 1257410,
			["productid"] = 253969,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 5498,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257411] = {
			["name"] = "Shining Gown",
			["spell"] = 1257411,
			["productid"] = 253971,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 249391,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257412] = {
			["name"] = "Silk Reagent Bag",
			["spell"] = 1257412,
			["productid"] = 253973,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[1257413] = {
			["name"] = "Filigreed Pristine Circlet",
			["spell"] = 1257413,
			["productid"] = 253975,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257414] = {
			["name"] = "Filigreed Silky Circlet",
			["spell"] = 1257414,
			["productid"] = 253977,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 3182,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257415] = {
			["name"] = "Filigreed Flame Circlet",
			["spell"] = 1257415,
			["productid"] = 253979,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 6371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257416] = {
			["name"] = "Filigreed Shadow Circlet",
			["spell"] = 1257416,
			["productid"] = 253981,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257417] = {
			["name"] = "Filigreed Pearly Circlet",
			["spell"] = 1257417,
			["productid"] = 253983,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 5498,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257418] = {
			["name"] = "Filigreed Shining Circlet",
			["spell"] = 1257418,
			["productid"] = 253985,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4305,
				},
				{
					["num"] = 4,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 6,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1257419] = {
			["name"] = "Pristine Leggings",
			["spell"] = 1257419,
			["productid"] = 253987,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257420] = {
			["name"] = "Silky Leggings",
			["spell"] = 1257420,
			["productid"] = 253989,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 3182,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257421] = {
			["name"] = "Flame Leggings",
			["spell"] = 1257421,
			["productid"] = 253991,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 6371,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257422] = {
			["name"] = "Shadow Leggings",
			["spell"] = 1257422,
			["productid"] = 253993,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 1210,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257423] = {
			["name"] = "Pearly Leggings",
			["spell"] = 1257423,
			["productid"] = 253995,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 5498,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257424] = {
			["name"] = "Shining Leggings",
			["spell"] = 1257424,
			["productid"] = 253997,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 14,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
				{
					["num"] = 8,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 249391,
				},
				{
					["num"] = 2,
					["id"] = 2842,
				},
				{
					["num"] = 3,
					["id"] = 11082,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257425] = {
			["name"] = "Earthen Leggings",
			["spell"] = 1257425,
			["productid"] = 253999,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "150",
		},
		[1257426] = {
			["name"] = "Gilded Slippers",
			["spell"] = 1257426,
			["productid"] = 254001,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257427] = {
			["name"] = "Frothing Slippers",
			["spell"] = 1257427,
			["productid"] = 254003,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257428] = {
			["name"] = "Fiery Slippers",
			["spell"] = 1257428,
			["productid"] = 254005,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257429] = {
			["name"] = "Black Slippers",
			["spell"] = 1257429,
			["productid"] = 254007,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257430] = {
			["name"] = "Golden Slippers",
			["spell"] = 1257430,
			["productid"] = 254009,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257431] = {
			["name"] = "Radiant Slippers",
			["spell"] = 1257431,
			["productid"] = 254011,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 11178,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1257432] = {
			["name"] = "Earthen Silk Slippers",
			["spell"] = 1257432,
			["productid"] = 254013,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
				{
					["num"] = 2,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "155",
		},
		[1257433] = {
			["name"] = "Earthen Silk Hood",
			["spell"] = 1257433,
			["productid"] = 254015,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[1257434] = {
			["name"] = "Earthen Silk Gloves",
			["spell"] = 1257434,
			["productid"] = 254017,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 7067,
				},
				{
					["num"] = 2,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1257435] = {
			["name"] = "Earthen Silk Cuffs",
			["spell"] = 1257435,
			["productid"] = 254019,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
				{
					["num"] = 1,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257436] = {
			["name"] = "Gilded Handwraps",
			["spell"] = 1257436,
			["productid"] = 254021,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257437] = {
			["name"] = "Frothing Handwraps",
			["spell"] = 1257437,
			["productid"] = 254023,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257438] = {
			["name"] = "Fiery Handwraps",
			["spell"] = 1257438,
			["productid"] = 254025,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257439] = {
			["name"] = "Black Handwraps",
			["spell"] = 1257439,
			["productid"] = 254027,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257440] = {
			["name"] = "Golden Handwraps",
			["spell"] = 1257440,
			["productid"] = 254029,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257441] = {
			["name"] = "Radiant Handwraps",
			["spell"] = 1257441,
			["productid"] = 254031,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 12,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 11178,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257442] = {
			["name"] = "Earthen Silk Shoulders",
			["spell"] = 1257442,
			["productid"] = 254033,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 7067,
				},
				{
					["num"] = 3,
					["id"] = 4291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1257443] = {
			["name"] = "Mageweave Reagent Bag",
			["spell"] = 1257443,
			["productid"] = 254035,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4339,
				},
				{
					["num"] = 2,
					["id"] = 8343,
				},
				{
					["num"] = 1,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1257444] = {
			["name"] = "Gilded Cord",
			["spell"] = 1257444,
			["productid"] = 254037,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257445] = {
			["name"] = "Frothing Cord",
			["spell"] = 1257445,
			["productid"] = 254039,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257446] = {
			["name"] = "Fiery Cord",
			["spell"] = 1257446,
			["productid"] = 254041,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257447] = {
			["name"] = "Black Cord",
			["spell"] = 1257447,
			["productid"] = 254043,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257448] = {
			["name"] = "Golden Cord",
			["spell"] = 1257448,
			["productid"] = 254045,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257449] = {
			["name"] = "Radiant Cord",
			["spell"] = 1257449,
			["productid"] = 254047,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 28,
					["id"] = 4339,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 11178,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[1257450] = {
			["name"] = "Nethergeld Shoulders",
			["spell"] = 1257450,
			["productid"] = 254049,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 3577,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257451] = {
			["name"] = "Netherfroth Shoulders",
			["spell"] = 1257451,
			["productid"] = 254051,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 7079,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257452] = {
			["name"] = "Netherflame Shoulders",
			["spell"] = 1257452,
			["productid"] = 254053,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 7077,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257453] = {
			["name"] = "Netherpearl Shoulders",
			["spell"] = 1257453,
			["productid"] = 254055,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 7971,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257454] = {
			["name"] = "Nethershine Shoulders",
			["spell"] = 1257454,
			["productid"] = 254057,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 13926,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257455] = {
			["name"] = "Netherlight Shoulders",
			["spell"] = 1257455,
			["productid"] = 254059,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 16,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 3,
					["id"] = 249409,
				},
				{
					["num"] = 8,
					["id"] = 11178,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1257456] = {
			["name"] = "Nethergeld Cuffs",
			["spell"] = 1257456,
			["productid"] = 254061,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 3577,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257457] = {
			["name"] = "Netherfroth Cuffs",
			["spell"] = 1257457,
			["productid"] = 254063,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 7079,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257458] = {
			["name"] = "Netherflame Cuffs",
			["spell"] = 1257458,
			["productid"] = 254065,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 7077,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257459] = {
			["name"] = "Netherpearl Cuffs",
			["spell"] = 1257459,
			["productid"] = 254067,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 7971,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257460] = {
			["name"] = "Nethershine Cuffs",
			["spell"] = 1257460,
			["productid"] = 254069,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 13926,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257461] = {
			["name"] = "Netherlight Cuffs",
			["spell"] = 1257461,
			["productid"] = 254071,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 18,
					["id"] = 4339,
				},
				{
					["num"] = 3,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 10,
					["id"] = 11178,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "210",
		},
		[1257462] = {
			["name"] = "Ghostweave Cord",
			["spell"] = 1257462,
			["productid"] = 254073,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 9210,
				},
				{
					["num"] = 1,
					["id"] = 14227,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257463] = {
			["name"] = "Earthenweave Gloves",
			["spell"] = 1257463,
			["productid"] = 254075,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257464] = {
			["name"] = "Earthenweave Cord",
			["spell"] = 1257464,
			["productid"] = 254077,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257465] = {
			["name"] = "Runecloth Reagent Bag",
			["spell"] = 1257465,
			["productid"] = 254079,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 1,
					["id"] = 249431,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257466] = {
			["name"] = "Gilded Waistcord",
			["spell"] = 1257466,
			["productid"] = 254081,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257467] = {
			["name"] = "Frothing Waistcord",
			["spell"] = 1257467,
			["productid"] = 254083,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257468] = {
			["name"] = "Fiery Waistcord",
			["spell"] = 1257468,
			["productid"] = 254085,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257469] = {
			["name"] = "Black Waistcord",
			["spell"] = 1257469,
			["productid"] = 254087,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257470] = {
			["name"] = "Golden Waistcord",
			["spell"] = 1257470,
			["productid"] = 254089,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257471] = {
			["name"] = "Radiant Waistcord",
			["spell"] = 1257471,
			["productid"] = 254091,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 249430,
				},
				{
					["num"] = 5,
					["id"] = 249409,
				},
				{
					["num"] = 12,
					["id"] = 11178,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1257472] = {
			["name"] = "Earthenweave Boots",
			["spell"] = 1257472,
			["productid"] = 254093,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7076,
				},
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257473] = {
			["name"] = "Gilded Gloves",
			["spell"] = 1257473,
			["productid"] = 254095,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257474] = {
			["name"] = "Frothing Gloves",
			["spell"] = 1257474,
			["productid"] = 254097,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7079,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257475] = {
			["name"] = "Fiery Gloves",
			["spell"] = 1257475,
			["productid"] = 254099,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7077,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257476] = {
			["name"] = "Black Gloves",
			["spell"] = 1257476,
			["productid"] = 254101,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 7971,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257477] = {
			["name"] = "Golden Gloves",
			["spell"] = 1257477,
			["productid"] = 254103,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 13926,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257478] = {
			["name"] = "Radiant Gloves",
			["spell"] = 1257478,
			["productid"] = 254105,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 4,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 11178,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1257479] = {
			["name"] = "Gilded Sandals",
			["spell"] = 1257479,
			["productid"] = 254107,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 3577,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257480] = {
			["name"] = "Frothing Sandals",
			["spell"] = 1257480,
			["productid"] = 254109,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 7079,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257481] = {
			["name"] = "Fiery Sandals",
			["spell"] = 1257481,
			["productid"] = 254111,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 7077,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257482] = {
			["name"] = "Black Sandals",
			["spell"] = 1257482,
			["productid"] = 254113,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 7971,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257483] = {
			["name"] = "Golden Sandals",
			["spell"] = 1257483,
			["productid"] = 254115,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 13926,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257484] = {
			["name"] = "Radiant Sandals",
			["spell"] = 1257484,
			["productid"] = 254117,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 8343,
				},
				{
					["num"] = 10,
					["id"] = 249430,
				},
				{
					["num"] = 6,
					["id"] = 249409,
				},
				{
					["num"] = 14,
					["id"] = 11178,
				},
				{
					["num"] = 4,
					["id"] = 249427,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1257485] = {
			["name"] = "Earthenweave Mantle",
			["spell"] = 1257485,
			["productid"] = 254119,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1257486] = {
			["name"] = "Earthenweave Vest",
			["spell"] = 1257486,
			["productid"] = 254121,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1257487] = {
			["name"] = "Runecloth Cuffs",
			["spell"] = 1257487,
			["productid"] = 254123,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14227,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1257488] = {
			["name"] = "Earthenweave Leggings",
			["spell"] = 1257488,
			["productid"] = 254125,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1257489] = {
			["name"] = "Ghostweave Mantle",
			["spell"] = 1257489,
			["productid"] = 254127,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 3,
					["id"] = 9210,
				},
				{
					["num"] = 1,
					["id"] = 14227,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1257490] = {
			["name"] = "Ghostweave Boots",
			["spell"] = 1257490,
			["productid"] = 254129,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 2,
					["id"] = 9210,
				},
				{
					["num"] = 1,
					["id"] = 14227,
				},
				{
					["num"] = 2,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1257491] = {
			["name"] = "Earthenweave Cuffs",
			["spell"] = 1257491,
			["productid"] = 254131,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1257492] = {
			["name"] = "Mooncloth Reagent Bag",
			["spell"] = 1257492,
			["productid"] = 254133,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14342,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
				{
					["num"] = 10,
					["id"] = 249431,
				},
				{
					["num"] = 1,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1257493] = {
			["name"] = "Ghostweave Hood",
			["spell"] = 1257493,
			["productid"] = 254135,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 3,
					["id"] = 9210,
				},
				{
					["num"] = 2,
					["id"] = 14227,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1257494] = {
			["name"] = "Earthenweave Crown",
			["spell"] = 1257494,
			["productid"] = 254137,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 3,
					["id"] = 7076,
				},
				{
					["num"] = 1,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1257495] = {
			["name"] = "Bottomless Reagent Bag",
			["spell"] = 1257495,
			["productid"] = 254139,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14048,
				},
				{
					["num"] = 12,
					["id"] = 14342,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 5,
					["id"] = 249427,
				},
				{
					["num"] = 2,
					["id"] = 14341,
				},
				{
					["num"] = 5,
					["id"] = 249428,
				},
				{
					["num"] = 5,
					["id"] = 249429,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1263032] = {
			["name"] = "Spinning Wheel",
			["spell"] = 1263032,
			["productid"] = 279943,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4470,
				},
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 3,
					["id"] = 2321,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263080] = {
			["name"] = "Loom",
			["spell"] = 1263080,
			["productid"] = 279959,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273131,
				},
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 4,
					["id"] = 4470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1263425] = {
			["name"] = "Faction Banner",
			["spell"] = 1263425,
			["productid"] = 279973,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2996,
				},
				{
					["num"] = 1,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1292941] = {
			["name"] = "Manaflare Pants",
			["spell"] = 1292941,
			["productid"] = 273904,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 22,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292942] = {
			["name"] = "Manaflare Gloves",
			["spell"] = 1292942,
			["productid"] = 273905,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292943] = {
			["name"] = "Manaflare Mantle",
			["spell"] = 1292943,
			["productid"] = 273906,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292944] = {
			["name"] = "Manaflare Boots",
			["spell"] = 1292944,
			["productid"] = 273907,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292957] = {
			["name"] = "Pants of Conviction",
			["spell"] = 1292957,
			["productid"] = 273920,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 22,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292958] = {
			["name"] = "Gloves of Conviction",
			["spell"] = 1292958,
			["productid"] = 273921,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292959] = {
			["name"] = "Mantle of Conviction",
			["spell"] = 1292959,
			["productid"] = 273922,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292960] = {
			["name"] = "Treads of Conviction",
			["spell"] = 1292960,
			["productid"] = 273923,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292961] = {
			["name"] = "Leggings of Conviction",
			["spell"] = 1292961,
			["productid"] = 273924,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 22,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292962] = {
			["name"] = "Handguards of Conviction",
			["spell"] = 1292962,
			["productid"] = 273925,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292963] = {
			["name"] = "Pauldrons of Conviction",
			["spell"] = 1292963,
			["productid"] = 273926,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292964] = {
			["name"] = "Boots of Conviction",
			["spell"] = 1292964,
			["productid"] = 273927,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292977] = {
			["name"] = "Demonheart Leggings",
			["spell"] = 1292977,
			["productid"] = 273940,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 274030,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 22,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292978] = {
			["name"] = "Demonheart Gloves",
			["spell"] = 1292978,
			["productid"] = 273941,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292979] = {
			["name"] = "Demonheart Spaulders",
			["spell"] = 1292979,
			["productid"] = 273942,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1292980] = {
			["name"] = "Demonheart Boots",
			["spell"] = 1292980,
			["productid"] = 273943,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 16,
					["id"] = 14048,
				},
				{
					["num"] = 8,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1297120] = {
			["name"] = "Venomspew Gloves",
			["spell"] = 1297120,
			["productid"] = 275604,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297121] = {
			["name"] = "Venomspew Cord",
			["spell"] = 1297121,
			["productid"] = 275605,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297122] = {
			["name"] = "Venomspew Footpads",
			["spell"] = 1297122,
			["productid"] = 275606,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297123] = {
			["name"] = "Swarmtender's Gloves",
			["spell"] = 1297123,
			["productid"] = 275607,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1297124] = {
			["name"] = "Swarmtender's Cord",
			["spell"] = 1297124,
			["productid"] = 275608,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1297125] = {
			["name"] = "Swarmtender's Footpads",
			["spell"] = 1297125,
			["productid"] = 275609,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 14343,
				},
				{
					["num"] = 3,
					["id"] = 7080,
				},
				{
					["num"] = 6,
					["id"] = 14341,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "285",
		},
		[1301439] = {
			["name"] = "Cloudy Stormsewn Vest",
			["spell"] = 1301439,
			["productid"] = 277010,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301440] = {
			["name"] = "Cloudy Stormsewn Cuffs",
			["spell"] = 1301440,
			["productid"] = 277011,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301441] = {
			["name"] = "Cloudy Stormsewn Handwraps",
			["spell"] = 1301441,
			["productid"] = 277012,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2996,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301442] = {
			["name"] = "Cloudy Stormsewn Cord",
			["spell"] = 1301442,
			["productid"] = 277013,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301443] = {
			["name"] = "Cloudy Stormsewn Leggings",
			["spell"] = 1301443,
			["productid"] = 277014,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301444] = {
			["name"] = "Cloudy Stormsewn Shoes",
			["spell"] = 1301444,
			["productid"] = 277015,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301463] = {
			["name"] = "Azure Stormsewn Vest",
			["spell"] = 1301463,
			["productid"] = 277034,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301464] = {
			["name"] = "Azure Stormsewn Cuffs",
			["spell"] = 1301464,
			["productid"] = 277035,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301465] = {
			["name"] = "Azure Stormsewn Handwraps",
			["spell"] = 1301465,
			["productid"] = 277036,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2996,
				},
				{
					["num"] = 4,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301466] = {
			["name"] = "Azure Stormsewn Cord",
			["spell"] = 1301466,
			["productid"] = 277037,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1301468] = {
			["name"] = "Azure Stormsewn Leggings",
			["spell"] = 1301468,
			["productid"] = 277038,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 2996,
				},
				{
					["num"] = 2,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1301469] = {
			["name"] = "Azure Stormsewn Shoes",
			["spell"] = 1301469,
			["productid"] = 277039,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 2996,
				},
				{
					["num"] = 3,
					["id"] = 2320,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "50",
		},
		[1301532] = {
			["name"] = "Cloudy Stormsewn Cowl",
			["spell"] = 1301532,
			["productid"] = 277046,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 11134,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 8,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301533] = {
			["name"] = "Cloudy Stormsewn Epaulets",
			["spell"] = 1301533,
			["productid"] = 277047,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 11134,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 6,
					["id"] = 2324,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301540] = {
			["name"] = "Azure Stormsewn Cowl",
			["spell"] = 1301540,
			["productid"] = 277054,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 7,
					["id"] = 4305,
				},
				{
					["num"] = 2,
					["id"] = 11134,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 4,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1301541] = {
			["name"] = "Azure Stormsewn Epaulets",
			["spell"] = 1301541,
			["productid"] = 277055,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4305,
				},
				{
					["num"] = 1,
					["id"] = 11134,
				},
				{
					["num"] = 1,
					["id"] = 8343,
				},
				{
					["num"] = 3,
					["id"] = 6260,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "175",
		},
		[1306540] = {
			["name"] = "Robes of Fiery Devastation",
			["spell"] = 1306540,
			["productid"] = 279266,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 274030,
				},
				{
					["num"] = 3,
					["id"] = 14342,
				},
				{
					["num"] = 9,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306541] = {
			["name"] = "Mana-infused Cord",
			["spell"] = 1306541,
			["productid"] = 279267,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 7,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306542] = {
			["name"] = "Rime-encrusted Boots",
			["spell"] = 1306542,
			["productid"] = 279268,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 14342,
				},
				{
					["num"] = 7,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306543] = {
			["name"] = "Fel Cape",
			["spell"] = 1306543,
			["productid"] = 279269,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 14342,
				},
				{
					["num"] = 5,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306544] = {
			["name"] = "Cloak of Earth and Sky",
			["spell"] = 1306544,
			["productid"] = 279270,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 14342,
				},
				{
					["num"] = 5,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306545] = {
			["name"] = "Felblood Soul Bag",
			["spell"] = 1306545,
			["productid"] = 279271,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 14256,
				},
				{
					["num"] = 6,
					["id"] = 14048,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
	},
	[202] = {
		[424641] = {
			["name"] = "Shredder Autosalvage Unit",
			["spell"] = 424641,
			["productid"] = 210147,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4382,
				},
				{
					["num"] = 2,
					["id"] = 4375,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "125",
		},
		[431362] = {
			["name"] = "Soul Vessel",
			["spell"] = 431362,
			["productid"] = 211427,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 1210,
				},
				{
					["num"] = 1,
					["id"] = 9262,
				},
				{
					["num"] = 1,
					["id"] = 16583,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[435956] = {
			["name"] = "Polished Truesilver Gears",
			["spell"] = 435956,
			["productid"] = 213383,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6037,
				},
				{
					["num"] = 5,
					["id"] = 213381,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[435958] = {
			["name"] = "Whirling Truesilver Gearwall",
			["spell"] = 435958,
			["productid"] = 213390,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 213376,
				},
				{
					["num"] = 5,
					["id"] = 213383,
				},
				{
					["num"] = 2,
					["id"] = 213369,
				},
				{
					["num"] = 2,
					["id"] = 10561,
				},
				{
					["num"] = 2,
					["id"] = 4389,
				},
				{
					["num"] = 15,
					["id"] = 3860,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435960] = {
			["name"] = "Hyperconductive Goldwap",
			["spell"] = 435960,
			["productid"] = 215115,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 213383,
				},
				{
					["num"] = 3,
					["id"] = 213379,
				},
				{
					["num"] = 1,
					["id"] = 213369,
				},
				{
					["num"] = 10,
					["id"] = 3577,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435964] = {
			["name"] = "High-Yield Radiation Bomb",
			["spell"] = 435964,
			["productid"] = 215127,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 215430,
				},
				{
					["num"] = 2,
					["id"] = 3860,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[435966] = {
			["name"] = "Ez-Thro Radiation Bomb",
			["spell"] = 435966,
			["productid"] = 215168,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 215430,
				},
				{
					["num"] = 2,
					["id"] = 3860,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[446236] = {
			["name"] = "Void-Powered Invoker's Vambraces",
			["spell"] = 446236,
			["productid"] = 221025,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 220689,
				},
				{
					["num"] = 2,
					["id"] = 10558,
				},
				{
					["num"] = 2,
					["id"] = 15994,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446237] = {
			["name"] = "Void-Powered Slayer's Vambraces",
			["spell"] = 446237,
			["productid"] = 221026,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 220689,
				},
				{
					["num"] = 3,
					["id"] = 15992,
				},
				{
					["num"] = 2,
					["id"] = 7910,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[446238] = {
			["name"] = "Void-Powered Protector's Vambraces",
			["spell"] = 446238,
			["productid"] = 221027,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 221021,
				},
				{
					["num"] = 1,
					["id"] = 220688,
				},
				{
					["num"] = 1,
					["id"] = 220689,
				},
				{
					["num"] = 2,
					["id"] = 10558,
				},
				{
					["num"] = 2,
					["id"] = 16000,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[461710] = {
			["name"] = "Fiery Core Sharpshooter Rifle",
			["spell"] = 461710,
			["productid"] = 227849,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 17010,
				},
				{
					["num"] = 2,
					["id"] = 17011,
				},
				{
					["num"] = 6,
					["id"] = 12360,
				},
				{
					["num"] = 2,
					["id"] = 16006,
				},
				{
					["num"] = 2,
					["id"] = 16000,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213573] = {
			["name"] = "Arcane Megabomb",
			["spell"] = 1213573,
			["productid"] = 233984,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16006,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 1,
					["id"] = 14047,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213576] = {
			["name"] = "The Fumigator",
			["spell"] = 1213576,
			["productid"] = 233985,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 234011,
				},
				{
					["num"] = 2,
					["id"] = 234005,
				},
				{
					["num"] = 1,
					["id"] = 14047,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213578] = {
			["name"] = "Obsidian Bomb",
			["spell"] = 1213578,
			["productid"] = 233986,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 234005,
				},
				{
					["num"] = 1,
					["id"] = 234007,
				},
				{
					["num"] = 1,
					["id"] = 234008,
				},
				{
					["num"] = 1,
					["id"] = 12365,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213586] = {
			["name"] = "G00 DV-1B3 Generator",
			["spell"] = 1213586,
			["productid"] = 233987,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 234005,
				},
				{
					["num"] = 30,
					["id"] = 234012,
				},
				{
					["num"] = 8,
					["id"] = 234009,
				},
				{
					["num"] = 8,
					["id"] = 234011,
				},
				{
					["num"] = 8,
					["id"] = 234010,
				},
				{
					["num"] = 8,
					["id"] = 234007,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213588] = {
			["name"] = "Tuned Force Reactive Disk",
			["spell"] = 1213588,
			["productid"] = 233988,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 18168,
				},
				{
					["num"] = 4,
					["id"] = 234007,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 5,
					["id"] = 234005,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1213646] = {
			["name"] = "Obsidian Blasting Powder",
			["spell"] = 1213646,
			["productid"] = 234005,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 22202,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "305",
		},
		[1214145] = {
			["name"] = "Obsidian Shotgun",
			["spell"] = 1214145,
			["productid"] = 234434,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 30,
					["id"] = 12360,
				},
				{
					["num"] = 8,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 3,
					["id"] = 20868,
				},
				{
					["num"] = 3,
					["id"] = 20870,
				},
				{
					["num"] = 2,
					["id"] = 20881,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1217207] = {
			["name"] = "Obsidian Scope",
			["spell"] = 1217207,
			["productid"] = 235529,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16000,
				},
				{
					["num"] = 1,
					["id"] = 12363,
				},
				{
					["num"] = 1,
					["id"] = 234003,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1221012] = {
			["name"] = "Creepy Censor Sensors",
			["spell"] = 1221012,
			["productid"] = 236871,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 8170,
				},
				{
					["num"] = 2,
					["id"] = 12800,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1226206] = {
			["name"] = "Tinkerbox",
			["spell"] = 1226206,
			["productid"] = 238737,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10561,
				},
				{
					["num"] = 2,
					["id"] = 10558,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "250",
		},
		[1226207] = {
			["name"] = "Tinkerbox: Teleport",
			["spell"] = 1226207,
			["productid"] = 238734,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238737,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 1,
					["id"] = 15994,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1226208] = {
			["name"] = "Tinkerbox: Nitro Boosts",
			["spell"] = 1226208,
			["productid"] = 238735,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238737,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 1,
					["id"] = 16000,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1226209] = {
			["name"] = "Tinkerbox: Magnetic Displacement",
			["spell"] = 1226209,
			["productid"] = 238736,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238737,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 2,
					["id"] = 4387,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1226213] = {
			["name"] = "Semisafe Transporter: New Avalon",
			["spell"] = 1226213,
			["productid"] = 238781,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16006,
				},
				{
					["num"] = 2,
					["id"] = 18631,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 2,
					["id"] = 10561,
				},
				{
					["num"] = 2,
					["id"] = 10588,
				},
				{
					["num"] = 1,
					["id"] = 12811,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[1228088] = {
			["name"] = "Pop-Up Shrub",
			["spell"] = 1228088,
			["productid"] = 237023,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15994,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 1,
					["id"] = 4382,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "245",
		},
		[1230656] = {
			["name"] = "Reagent Bot",
			["spell"] = 1230656,
			["productid"] = 279950,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4359,
				},
				{
					["num"] = 1,
					["id"] = 4361,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1249634] = {
			["name"] = "Sandpaper",
			["spell"] = 1249634,
			["productid"] = 249432,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249425,
				},
				{
					["num"] = 1,
					["id"] = 2996,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1263034] = {
			["name"] = "Repair Bot",
			["spell"] = 1263034,
			["productid"] = 279949,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4375,
				},
				{
					["num"] = 1,
					["id"] = 4371,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263083] = {
			["name"] = "Anarchist's Workbench",
			["spell"] = 1263083,
			["productid"] = 279989,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273129,
				},
				{
					["num"] = 2,
					["id"] = 15994,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1266893] = {
			["name"] = "SAF-T Tabs",
			["spell"] = 1266893,
			["productid"] = 260784,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2570,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "15",
		},
		[1266905] = {
			["name"] = "SAF-T Dynamite",
			["spell"] = 1266905,
			["productid"] = 260792,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4357,
				},
				{
					["num"] = 1,
					["id"] = 2589,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "15",
		},
		[1266906] = {
			["name"] = "SAF-T Copper Bomb",
			["spell"] = 1266906,
			["productid"] = 260793,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2840,
				},
				{
					["num"] = 1,
					["id"] = 4359,
				},
				{
					["num"] = 2,
					["id"] = 4357,
				},
				{
					["num"] = 1,
					["id"] = 2570,
				},
				{
					["num"] = 2,
					["id"] = 260784,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "45",
		},
		[1266907] = {
			["name"] = "EZ-Thro Wrap",
			["spell"] = 1266907,
			["productid"] = 260794,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 2592,
				},
				{
					["num"] = 1,
					["id"] = 249410,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[1266908] = {
			["name"] = "EZ-Thro Copper Bomb XL",
			["spell"] = 1266908,
			["productid"] = 260795,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 2840,
				},
				{
					["num"] = 4,
					["id"] = 4364,
				},
				{
					["num"] = 1,
					["id"] = 4404,
				},
				{
					["num"] = 1,
					["id"] = 260794,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "120",
		},
		[1266909] = {
			["name"] = "No Slip SAF-T Padding",
			["spell"] = 1266909,
			["productid"] = 260796,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4234,
				},
				{
					["num"] = 1,
					["id"] = 249430,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1266910] = {
			["name"] = "SAF-T Bronze Bomb",
			["spell"] = 1266910,
			["productid"] = 260797,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4364,
				},
				{
					["num"] = 2,
					["id"] = 2841,
				},
				{
					["num"] = 1,
					["id"] = 4404,
				},
				{
					["num"] = 1,
					["id"] = 2592,
				},
				{
					["num"] = 1,
					["id"] = 260796,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "135",
		},
		[1266911] = {
			["name"] = "SAF-T Jumbo Dynamite",
			["spell"] = 1266911,
			["productid"] = 260798,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 2592,
				},
				{
					["num"] = 1,
					["id"] = 260796,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1266912] = {
			["name"] = "SAF-T Bell",
			["spell"] = 1266912,
			["productid"] = 260799,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 2841,
				},
				{
					["num"] = 1,
					["id"] = 249432,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1266913] = {
			["name"] = "Shafety Sheep",
			["spell"] = 1266913,
			["productid"] = 260800,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4382,
				},
				{
					["num"] = 1,
					["id"] = 4375,
				},
				{
					["num"] = 2,
					["id"] = 4377,
				},
				{
					["num"] = 2,
					["id"] = 2592,
				},
				{
					["num"] = 1,
					["id"] = 260799,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1266914] = {
			["name"] = "EZ-Thro Fireproof Fuse",
			["spell"] = 1266914,
			["productid"] = 260801,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4404,
				},
				{
					["num"] = 1,
					["id"] = 249428,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[1266915] = {
			["name"] = "EZ-Thro Bronze Mortar",
			["spell"] = 1266915,
			["productid"] = 260802,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 4371,
				},
				{
					["num"] = 1,
					["id"] = 4387,
				},
				{
					["num"] = 4,
					["id"] = 4377,
				},
				{
					["num"] = 4,
					["id"] = 2319,
				},
				{
					["num"] = 1,
					["id"] = 260801,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "200",
		},
		[1266916] = {
			["name"] = "EZ-Thro Grenade",
			["spell"] = 1266916,
			["productid"] = 260803,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3575,
				},
				{
					["num"] = 1,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 4306,
				},
				{
					["num"] = 1,
					["id"] = 260801,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "190",
		},
		[1266917] = {
			["name"] = "SAF-T Casing",
			["spell"] = 1266917,
			["productid"] = 260804,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10561,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1266918] = {
			["name"] = "SAF-T Bomb",
			["spell"] = 1266918,
			["productid"] = 260805,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 3575,
				},
				{
					["num"] = 3,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 4404,
				},
				{
					["num"] = 1,
					["id"] = 260804,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "205",
		},
		[1266919] = {
			["name"] = "Emergency Field Cloak",
			["spell"] = 1266919,
			["productid"] = 260806,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4397,
				},
				{
					["num"] = 1,
					["id"] = 260804,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "235",
		},
		[1266920] = {
			["name"] = "Compact Critter Carrier",
			["spell"] = 1266920,
			["productid"] = 260807,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 4234,
				},
				{
					["num"] = 10,
					["id"] = 10559,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
				{
					["num"] = 1,
					["id"] = 10558,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "220",
		},
		[1266921] = {
			["name"] = "EZ-Thro Tru-Trigger",
			["spell"] = 1266921,
			["productid"] = 260808,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6037,
				},
				{
					["num"] = 1,
					["id"] = 249431,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1266922] = {
			["name"] = "Tru-Trigger Frag Bomb",
			["spell"] = 1266922,
			["productid"] = 260809,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10561,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
				{
					["num"] = 1,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 260808,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "230",
		},
		[1266923] = {
			["name"] = "SAF-T Disposable Parachute",
			["spell"] = 1266923,
			["productid"] = 260810,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10518,
				},
				{
					["num"] = 1,
					["id"] = 260804,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "260",
		},
		[1266924] = {
			["name"] = "Gnomish Army Knife",
			["spell"] = 1266924,
			["productid"] = 260811,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10561,
				},
				{
					["num"] = 1,
					["id"] = 10558,
				},
				{
					["num"] = 2,
					["id"] = 15994,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[1266925] = {
			["name"] = "Loot-A-Rang",
			["spell"] = 1266925,
			["productid"] = 260812,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 12359,
				},
				{
					["num"] = 5,
					["id"] = 16203,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1266926] = {
			["name"] = "SAF-T Tube",
			["spell"] = 1266926,
			["productid"] = 260813,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 249726,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1266927] = {
			["name"] = "SAF-T Clever Dynamite",
			["spell"] = 1266927,
			["productid"] = 260814,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 15992,
				},
				{
					["num"] = 3,
					["id"] = 14047,
				},
				{
					["num"] = 1,
					["id"] = 260813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1266928] = {
			["name"] = "EZ-Thro Shell",
			["spell"] = 1266928,
			["productid"] = 260815,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 249429,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1266929] = {
			["name"] = "EZ-Thro Thorium Grenade",
			["spell"] = 1266929,
			["productid"] = 260816,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15994,
				},
				{
					["num"] = 3,
					["id"] = 12359,
				},
				{
					["num"] = 3,
					["id"] = 15992,
				},
				{
					["num"] = 3,
					["id"] = 14047,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1266930] = {
			["name"] = "EZ-Thro Dark Bomb",
			["spell"] = 1266930,
			["productid"] = 260817,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 15994,
				},
				{
					["num"] = 1,
					["id"] = 11371,
				},
				{
					["num"] = 3,
					["id"] = 15992,
				},
				{
					["num"] = 3,
					["id"] = 14047,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266931] = {
			["name"] = "EZ-Thro Mana Bomb",
			["spell"] = 1266931,
			["productid"] = 260818,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16006,
				},
				{
					["num"] = 3,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 14047,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266932] = {
			["name"] = "EZ-Thro Field Transporter: Gadgetzan",
			["spell"] = 1266932,
			["productid"] = 260819,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 18986,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266933] = {
			["name"] = "SAF-T Emergency Ripper: Everlook",
			["spell"] = 1266933,
			["productid"] = 260820,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 18984,
				},
				{
					["num"] = 2,
					["id"] = 260813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266934] = {
			["name"] = "EZ and SAF Field Transporter: Mt. Hyjal",
			["spell"] = 1266934,
			["productid"] = 260821,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 260823,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
				{
					["num"] = 1,
					["id"] = 260813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266935] = {
			["name"] = "Ultrasafe Rechargeable Battery",
			["spell"] = 1266935,
			["productid"] = 260822,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 1,
					["id"] = 249426,
				},
				{
					["num"] = 1,
					["id"] = 249431,
				},
				{
					["num"] = 3,
					["id"] = 12359,
				},
				{
					["num"] = 1,
					["id"] = 3860,
				},
				{
					["num"] = 1,
					["id"] = 248822,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266936] = {
			["name"] = "Dimensional Transporter - Mt. Hyjal",
			["spell"] = 1266936,
			["productid"] = 260823,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 3860,
				},
				{
					["num"] = 1,
					["id"] = 18631,
				},
				{
					["num"] = 4,
					["id"] = 7075,
				},
				{
					["num"] = 4,
					["id"] = 7082,
				},
				{
					["num"] = 2,
					["id"] = 251290,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266937] = {
			["name"] = "Gnomish Poultryizer",
			["spell"] = 1266937,
			["productid"] = 260824,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 16204,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 2,
					["id"] = 249726,
				},
				{
					["num"] = 2,
					["id"] = 251290,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266938] = {
			["name"] = "Ultralight Goblin Glider",
			["spell"] = 1266938,
			["productid"] = 260825,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 249431,
				},
				{
					["num"] = 2,
					["id"] = 249726,
				},
				{
					["num"] = 8,
					["id"] = 249429,
				},
				{
					["num"] = 8,
					["id"] = 12359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266939] = {
			["name"] = "Gnomish Weather Machine",
			["spell"] = 1266939,
			["productid"] = 260826,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 7076,
				},
				{
					["num"] = 2,
					["id"] = 7078,
				},
				{
					["num"] = 2,
					["id"] = 7082,
				},
				{
					["num"] = 2,
					["id"] = 7080,
				},
				{
					["num"] = 2,
					["id"] = 248822,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266940] = {
			["name"] = "Stealthman 52",
			["spell"] = 1266940,
			["productid"] = 260827,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 7082,
				},
				{
					["num"] = 6,
					["id"] = 16204,
				},
				{
					["num"] = 2,
					["id"] = 248820,
				},
				{
					["num"] = 2,
					["id"] = 251290,
				},
				{
					["num"] = 4,
					["id"] = 248823,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266941] = {
			["name"] = "SAF-T Nitro Boosts",
			["spell"] = 1266941,
			["productid"] = 260828,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238787,
				},
				{
					["num"] = 2,
					["id"] = 260813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266942] = {
			["name"] = "EZ-Thro Magnetic Displacer",
			["spell"] = 1266942,
			["productid"] = 260829,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238788,
				},
				{
					["num"] = 1,
					["id"] = 260815,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1266943] = {
			["name"] = "SAF-T Teleport",
			["spell"] = 1266943,
			["productid"] = 260830,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 238786,
				},
				{
					["num"] = 2,
					["id"] = 260813,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1286792] = {
			["name"] = "Centaur Banner Deployment Device",
			["spell"] = 1286792,
			["productid"] = 269900,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 4387,
				},
				{
					["num"] = 2,
					["id"] = 4389,
				},
				{
					["num"] = 4,
					["id"] = 10558,
				},
				{
					["num"] = 30,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "180",
		},
		[1286796] = {
			["name"] = "Hoof-Shaped Foot Pedal",
			["spell"] = 1286796,
			["productid"] = 269902,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 4387,
				},
				{
					["num"] = 2,
					["id"] = 4382,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
				{
					["num"] = 1,
					["id"] = 10558,
				},
				{
					["num"] = 4,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "140",
		},
		[1293088] = {
			["name"] = "9-60 Battery Pack",
			["spell"] = 1293088,
			["productid"] = 274048,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 249391,
				},
				{
					["num"] = 1,
					["id"] = 3575,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1293849] = {
			["name"] = "Swiftfeather Arrow",
			["spell"] = 1293849,
			["productid"] = 274387,
			["type"] = "item",
			["nummade"] = {
				200,
				200,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 251291,
				},
				{
					["num"] = 5,
					["id"] = 17056,
				},
				{
					["num"] = 1,
					["id"] = 7069,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1293850] = {
			["name"] = "Swiftstrike Shot",
			["spell"] = 1293850,
			["productid"] = 274388,
			["type"] = "item",
			["nummade"] = {
				200,
				200,
			},
			["reagents"] = {
				{
					["num"] = 8,
					["id"] = 251291,
				},
				{
					["num"] = 8,
					["id"] = 12365,
				},
				{
					["num"] = 1,
					["id"] = 7067,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1302161] = {
			["name"] = "Harvester Override Signalcaster",
			["spell"] = 1302161,
			["productid"] = 277132,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 255007,
				},
				{
					["num"] = 2,
					["id"] = 4363,
				},
				{
					["num"] = 1,
					["id"] = 4405,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "55",
		},
		[1306546] = {
			["name"] = "SAF-T Ultra Precision Scope",
			["spell"] = 1306546,
			["productid"] = 279272,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 251290,
				},
				{
					["num"] = 12,
					["id"] = 251291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306547] = {
			["name"] = "Hyper Deluxe Sniper Rifle Mk XVII",
			["spell"] = 1306547,
			["productid"] = 279273,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 274030,
				},
				{
					["num"] = 2,
					["id"] = 251290,
				},
				{
					["num"] = 10,
					["id"] = 251291,
				},
				{
					["num"] = 1,
					["id"] = 12800,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1308178] = {
			["name"] = "Whimsical Waistwrap",
			["spell"] = 1308178,
			["productid"] = 280306,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4382,
				},
				{
					["num"] = 1,
					["id"] = 4375,
				},
				{
					["num"] = 2,
					["id"] = 4305,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1308179] = {
			["name"] = "Gizmo Girdle",
			["spell"] = 1308179,
			["productid"] = 280307,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4375,
				},
				{
					["num"] = 1,
					["id"] = 4382,
				},
				{
					["num"] = 4,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1308180] = {
			["name"] = "Clanking Cord",
			["spell"] = 1308180,
			["productid"] = 280308,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4371,
				},
				{
					["num"] = 1,
					["id"] = 4363,
				},
				{
					["num"] = 4,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1308182] = {
			["name"] = "Serrated Strap",
			["spell"] = 1308182,
			["productid"] = 280309,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4363,
				},
				{
					["num"] = 1,
					["id"] = 4371,
				},
				{
					["num"] = 1,
					["id"] = 3575,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "170",
		},
		[1308183] = {
			["name"] = "Floppy Goggles",
			["spell"] = 1308183,
			["productid"] = 280310,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 5507,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
				{
					["num"] = 4,
					["id"] = 4339,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1308184] = {
			["name"] = "Bent Goggles",
			["spell"] = 1308184,
			["productid"] = 280311,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 5507,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
				{
					["num"] = 8,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1308185] = {
			["name"] = "Stuckbutton Goggles",
			["spell"] = 1308185,
			["productid"] = 280312,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 5507,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
				{
					["num"] = 8,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1308186] = {
			["name"] = "Dented Goggles",
			["spell"] = 1308186,
			["productid"] = 280313,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 5507,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
				{
					["num"] = 2,
					["id"] = 3860,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1317270] = {
			["name"] = "Unsanctified Grenade",
			["spell"] = 1317270,
			["productid"] = 284869,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 18631,
				},
				{
					["num"] = 2,
					["id"] = 12655,
				},
				{
					["num"] = 3,
					["id"] = 15992,
				},
				{
					["num"] = 2,
					["id"] = 14047,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "270",
		},
		[1317958] = {
			["name"] = "Satchel of Copper Bombs",
			["spell"] = 1317958,
			["productid"] = 285275,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 4360,
				},
				{
					["num"] = 6,
					["id"] = 2318,
				},
				{
					["num"] = 4,
					["id"] = 4359,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "80",
		},
		[1317959] = {
			["name"] = "Satchel of Bronze Bombs",
			["spell"] = 1317959,
			["productid"] = 285276,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 4380,
				},
				{
					["num"] = 6,
					["id"] = 2319,
				},
				{
					["num"] = 1,
					["id"] = 4375,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "160",
		},
		[1317960] = {
			["name"] = "Satchel of Iron Bombs",
			["spell"] = 1317960,
			["productid"] = 285277,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 4394,
				},
				{
					["num"] = 6,
					["id"] = 4304,
				},
				{
					["num"] = 1,
					["id"] = 4389,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1317961] = {
			["name"] = "Satchel of Dark Iron Bombs",
			["spell"] = 1317961,
			["productid"] = 285278,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 20,
					["id"] = 16005,
				},
				{
					["num"] = 6,
					["id"] = 8170,
				},
				{
					["num"] = 1,
					["id"] = 10560,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "280",
		},
		[1319154] = {
			["name"] = "Small Purple Rocket",
			["spell"] = 1319154,
			["productid"] = 21560,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4364,
				},
				{
					["num"] = 1,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1319155] = {
			["name"] = "Small White Rocket",
			["spell"] = 1319155,
			["productid"] = 21561,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4364,
				},
				{
					["num"] = 1,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1319156] = {
			["name"] = "Small Yellow Rocket",
			["spell"] = 1319156,
			["productid"] = 21562,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4364,
				},
				{
					["num"] = 1,
					["id"] = 2319,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "115",
		},
		[1319157] = {
			["name"] = "Large Purple Rocket",
			["spell"] = 1319157,
			["productid"] = 21591,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1319158] = {
			["name"] = "Large White Rocket",
			["spell"] = 1319158,
			["productid"] = 21593,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1319159] = {
			["name"] = "Large Yellow Rocket",
			["spell"] = 1319159,
			["productid"] = 21595,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4377,
				},
				{
					["num"] = 1,
					["id"] = 4234,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "165",
		},
		[1319160] = {
			["name"] = "Purple Rocket Cluster",
			["spell"] = 1319160,
			["productid"] = 21575,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 4304,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1319161] = {
			["name"] = "White Rocket Cluster",
			["spell"] = 1319161,
			["productid"] = 21577,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 4304,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1319162] = {
			["name"] = "Yellow Rocket Cluster",
			["spell"] = 1319162,
			["productid"] = 21578,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10505,
				},
				{
					["num"] = 1,
					["id"] = 4304,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1319163] = {
			["name"] = "Large Purple Rocket Cluster",
			["spell"] = 1319163,
			["productid"] = 21717,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15992,
				},
				{
					["num"] = 1,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1319164] = {
			["name"] = "Large White Rocket Cluster",
			["spell"] = 1319164,
			["productid"] = 21719,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15992,
				},
				{
					["num"] = 1,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
		[1319165] = {
			["name"] = "Large Yellow Rocket Cluster",
			["spell"] = 1319165,
			["productid"] = 21720,
			["type"] = "item",
			["nummade"] = {
				5,
				5,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 15992,
				},
				{
					["num"] = 1,
					["id"] = 8170,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "265",
		},
	},
	[333] = {
		[430409] = {
			["name"] = "Blackfathom Mana Oil",
			["spell"] = 430409,
			["productid"] = 211848,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 3372,
				},
				{
					["num"] = 1,
					["id"] = 10939,
				},
				{
					["num"] = 5,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "90",
		},
		[439134] = {
			["name"] = "Greater Mystic Wand",
			["spell"] = 439134,
			["productid"] = 217287,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11291,
				},
				{
					["num"] = 1,
					["id"] = 11135,
				},
				{
					["num"] = 1,
					["id"] = 11137,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "185",
		},
		[439156] = {
			["name"] = "Sigil of Innovation",
			["spell"] = 439156,
			["productid"] = 217308,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 11137,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[446243] = {
			["name"] = "Sigil of Living Dreams",
			["spell"] = 446243,
			["productid"] = 221028,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 11176,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "240",
		},
		[448624] = {
			["name"] = "Scroll of Spatial Mending",
			["spell"] = 448624,
			["productid"] = 220792,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4470,
				},
				{
					["num"] = 4,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "110",
		},
		[463866] = {
			["name"] = "Sigil of Flowing Waters",
			["spell"] = 463866,
			["productid"] = 228978,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "295",
		},
		[463869] = {
			["name"] = "Conductive Shield Coating",
			["spell"] = 463869,
			["productid"] = 228980,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 16204,
				},
				{
					["num"] = 1,
					["id"] = 4625,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[471400] = {
			["name"] = "Magnificent Trollshine",
			["spell"] = 471400,
			["productid"] = 232611,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 8151,
				},
				{
					["num"] = 3,
					["id"] = 8152,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 1,
					["id"] = 18256,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1213593] = {
			["name"] = "Speedstone",
			["spell"] = 1213593,
			["productid"] = 233990,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 234006,
				},
				{
					["num"] = 10,
					["id"] = 234010,
				},
				{
					["num"] = 6,
					["id"] = 20725,
				},
				{
					["num"] = 6,
					["id"] = 234004,
				},
				{
					["num"] = 20,
					["id"] = 2452,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213595] = {
			["name"] = "Tear of the Dreamer",
			["spell"] = 1213595,
			["productid"] = 233991,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 234006,
				},
				{
					["num"] = 10,
					["id"] = 234010,
				},
				{
					["num"] = 4,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213598] = {
			["name"] = "Lodestone of Retaliation",
			["spell"] = 1213598,
			["productid"] = 233992,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 234007,
				},
				{
					["num"] = 5,
					["id"] = 234010,
				},
				{
					["num"] = 4,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 10,
					["id"] = 234011,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213600] = {
			["name"] = "Enchanted Stopwatch",
			["spell"] = 1213600,
			["productid"] = 233993,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 234003,
				},
				{
					["num"] = 6,
					["id"] = 234005,
				},
				{
					["num"] = 4,
					["id"] = 14344,
				},
				{
					["num"] = 3,
					["id"] = 2459,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213603] = {
			["name"] = "Ruby-Encrusted Broach",
			["spell"] = 1213603,
			["productid"] = 233994,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 10,
					["id"] = 234007,
				},
				{
					["num"] = 5,
					["id"] = 234010,
				},
				{
					["num"] = 6,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234003,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
				{
					["num"] = 10,
					["id"] = 234011,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213607] = {
			["name"] = "Scroll: Wrath of the Swarm",
			["spell"] = 1213607,
			["productid"] = 233995,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 14047,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213610] = {
			["name"] = "Enchanted Repellent",
			["spell"] = 1213610,
			["productid"] = 233996,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 234011,
				},
				{
					["num"] = 3,
					["id"] = 234012,
				},
				{
					["num"] = 2,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213628] = {
			["name"] = "Enchanted Prayer Tome",
			["spell"] = 1213628,
			["productid"] = 234000,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234008,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213633] = {
			["name"] = "Enchanted Totem",
			["spell"] = 1213633,
			["productid"] = 234001,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1213635] = {
			["name"] = "Enchanted Mushroom",
			["spell"] = 1213635,
			["productid"] = 234002,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20725,
				},
				{
					["num"] = 20,
					["id"] = 234012,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 234011,
				},
				{
					["num"] = 4,
					["id"] = 234010,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216005] = {
			["name"] = "Libram of Righteousness",
			["spell"] = 1216005,
			["productid"] = 234477,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234008,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216007] = {
			["name"] = "Libram of the Exorcist",
			["spell"] = 1216007,
			["productid"] = 234475,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234008,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216010] = {
			["name"] = "Libram of Sanctity",
			["spell"] = 1216010,
			["productid"] = 234476,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234008,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 4,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216014] = {
			["name"] = "Totem of Pyroclastic Thunder",
			["spell"] = 1216014,
			["productid"] = 234480,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216016] = {
			["name"] = "Totem of Thunderous Strikes",
			["spell"] = 1216016,
			["productid"] = 234478,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216018] = {
			["name"] = "Totem of Flowing Magma",
			["spell"] = 1216018,
			["productid"] = 234479,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 20725,
				},
				{
					["num"] = 10,
					["id"] = 234012,
				},
				{
					["num"] = 2,
					["id"] = 234003,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216020] = {
			["name"] = "Idol of Sidereal Wrath",
			["spell"] = 1216020,
			["productid"] = 234474,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20725,
				},
				{
					["num"] = 20,
					["id"] = 234012,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 234011,
				},
				{
					["num"] = 4,
					["id"] = 234010,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216022] = {
			["name"] = "Idol of Feline Ferocity",
			["spell"] = 1216022,
			["productid"] = 234469,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20725,
				},
				{
					["num"] = 20,
					["id"] = 234012,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 234011,
				},
				{
					["num"] = 4,
					["id"] = 234010,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1216024] = {
			["name"] = "Idol of Ursin Power",
			["spell"] = 1216024,
			["productid"] = 234468,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 20725,
				},
				{
					["num"] = 20,
					["id"] = 234012,
				},
				{
					["num"] = 3,
					["id"] = 12810,
				},
				{
					["num"] = 4,
					["id"] = 234011,
				},
				{
					["num"] = 4,
					["id"] = 234010,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1230643] = {
			["name"] = "Enchanted Lute",
			["spell"] = 1230643,
			["productid"] = 279976,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4470,
				},
				{
					["num"] = 1,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1245320] = {
			["name"] = "Dust to Motes",
			["spell"] = 1245320,
			["productid"] = 247786,
			["type"] = "item",
			["nummade"] = {
				3,
				3,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1245321] = {
			["name"] = "Novice's Practice Wand",
			["spell"] = 1245321,
			["productid"] = 247789,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 4470,
				},
				{
					["num"] = 1,
					["id"] = 247786,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "1",
		},
		[1248461] = {
			["name"] = "Twisted Nether Wand",
			["spell"] = 1248461,
			["productid"] = 249144,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11174,
				},
				{
					["num"] = 1,
					["id"] = 11176,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "195",
		},
		[1248505] = {
			["name"] = "Lesser Eternal Wand",
			["spell"] = 1248505,
			["productid"] = 249232,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16202,
				},
				{
					["num"] = 1,
					["id"] = 11176,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "255",
		},
		[1248509] = {
			["name"] = "Dreambough Wand",
			["spell"] = 1248509,
			["productid"] = 249234,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 11174,
				},
				{
					["num"] = 1,
					["id"] = 11137,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "225",
		},
		[1248515] = {
			["name"] = "Greater Eternal Wand",
			["spell"] = 1248515,
			["productid"] = 249237,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 1,
					["id"] = 16204,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1248650] = {
			["name"] = "Brilliant Wand",
			["spell"] = 1248650,
			["productid"] = 249385,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 16203,
				},
				{
					["num"] = 3,
					["id"] = 16204,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1248703] = {
			["name"] = "Glimmering Staff",
			["spell"] = 1248703,
			["productid"] = 249392,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 11084,
				},
				{
					["num"] = 2,
					["id"] = 10978,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
				{
					["num"] = 1,
					["id"] = 11082,
				},
				{
					["num"] = 5,
					["id"] = 10940,
				},
				{
					["num"] = 3,
					["id"] = 249391,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248739] = {
			["name"] = "Soulstaff",
			["spell"] = 1248739,
			["productid"] = 249393,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 11084,
				},
				{
					["num"] = 1,
					["id"] = 10978,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
				{
					["num"] = 1,
					["id"] = 11082,
				},
				{
					["num"] = 6,
					["id"] = 11083,
				},
				{
					["num"] = 2,
					["id"] = 1210,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248745] = {
			["name"] = "Orb of Mystic Insight",
			["spell"] = 1248745,
			["productid"] = 249394,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 10978,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
				{
					["num"] = 5,
					["id"] = 10940,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248748] = {
			["name"] = "Orb of Souls",
			["spell"] = 1248748,
			["productid"] = 249395,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 10978,
				},
				{
					["num"] = 2,
					["id"] = 11082,
				},
				{
					["num"] = 2,
					["id"] = 11083,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248752] = {
			["name"] = "Mystic Mushroom",
			["spell"] = 1248752,
			["productid"] = 249396,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 10978,
				},
				{
					["num"] = 2,
					["id"] = 10939,
				},
				{
					["num"] = 5,
					["id"] = 10940,
				},
				{
					["num"] = 1,
					["id"] = 4605,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248754] = {
			["name"] = "Tenets of the Silver Hand",
			["spell"] = 1248754,
			["productid"] = 249397,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11084,
				},
				{
					["num"] = 1,
					["id"] = 10939,
				},
				{
					["num"] = 2,
					["id"] = 10940,
				},
				{
					["num"] = 5,
					["id"] = 3013,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248755] = {
			["name"] = "Polished Driftwood Icon",
			["spell"] = 1248755,
			["productid"] = 249398,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11084,
				},
				{
					["num"] = 2,
					["id"] = 10939,
				},
				{
					["num"] = 3,
					["id"] = 10940,
				},
				{
					["num"] = 1,
					["id"] = 4470,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1248974] = {
			["name"] = "Talons of Wrath",
			["spell"] = 1248974,
			["productid"] = 249441,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 11178,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
				{
					["num"] = 6,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 1,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249006] = {
			["name"] = "Libram of Invocation",
			["spell"] = 1249006,
			["productid"] = 249442,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 11178,
				},
				{
					["num"] = 3,
					["id"] = 11175,
				},
				{
					["num"] = 4,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 2289,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249015] = {
			["name"] = "Totem of Ancestral Protection",
			["spell"] = 1249015,
			["productid"] = 249443,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 11178,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
				{
					["num"] = 2,
					["id"] = 11176,
				},
				{
					["num"] = 4,
					["id"] = 249432,
				},
				{
					["num"] = 2,
					["id"] = 249410,
				},
				{
					["num"] = 2,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249061] = {
			["name"] = "Radiant Staff",
			["spell"] = 1249061,
			["productid"] = 249453,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 6,
					["id"] = 11178,
				},
				{
					["num"] = 2,
					["id"] = 11177,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
				{
					["num"] = 4,
					["id"] = 11175,
				},
				{
					["num"] = 6,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249064] = {
			["name"] = "Dreamstaff",
			["spell"] = 1249064,
			["productid"] = 249454,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 11178,
				},
				{
					["num"] = 4,
					["id"] = 11177,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
				{
					["num"] = 6,
					["id"] = 11175,
				},
				{
					["num"] = 8,
					["id"] = 11176,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249069] = {
			["name"] = "Truesilver Conduit",
			["spell"] = 1249069,
			["productid"] = 249455,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 3,
					["id"] = 11178,
				},
				{
					["num"] = 1,
					["id"] = 11177,
				},
				{
					["num"] = 2,
					["id"] = 11291,
				},
				{
					["num"] = 2,
					["id"] = 11175,
				},
				{
					["num"] = 3,
					["id"] = 11176,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249070] = {
			["name"] = "Twisting Essence Jar",
			["spell"] = 1249070,
			["productid"] = 249456,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 6037,
				},
				{
					["num"] = 12,
					["id"] = 11175,
				},
				{
					["num"] = 12,
					["id"] = 11135,
				},
				{
					["num"] = 1,
					["id"] = 249409,
				},
				{
					["num"] = 2,
					["id"] = 249430,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "215",
		},
		[1249107] = {
			["name"] = "Frozen Heart of the Mountain",
			["spell"] = 1249107,
			["productid"] = 249469,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11382,
				},
				{
					["num"] = 1,
					["id"] = 12808,
				},
				{
					["num"] = 3,
					["id"] = 14343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1249112] = {
			["name"] = "Molten Heart of the Mountain",
			["spell"] = 1249112,
			["productid"] = 249470,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11382,
				},
				{
					["num"] = 1,
					["id"] = 7076,
				},
				{
					["num"] = 3,
					["id"] = 14343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1249114] = {
			["name"] = "Dormant Heart of the Mountain",
			["spell"] = 1249114,
			["productid"] = 249473,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 11382,
				},
				{
					["num"] = 1,
					["id"] = 7080,
				},
				{
					["num"] = 3,
					["id"] = 14343,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "275",
		},
		[1249128] = {
			["name"] = "Idol of the Dream",
			["spell"] = 1249128,
			["productid"] = 220606,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 4,
					["id"] = 16203,
				},
				{
					["num"] = 6,
					["id"] = 16204,
				},
				{
					["num"] = 8,
					["id"] = 249431,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1249152] = {
			["name"] = "Libram of Holy Alacrity",
			["spell"] = 1249152,
			["productid"] = 228175,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 4,
					["id"] = 14344,
				},
				{
					["num"] = 3,
					["id"] = 16203,
				},
				{
					["num"] = 4,
					["id"] = 16204,
				},
				{
					["num"] = 8,
					["id"] = 249431,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 10308,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1249154] = {
			["name"] = "Totem of Thunder",
			["spell"] = 1249154,
			["productid"] = 228176,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 14344,
				},
				{
					["num"] = 8,
					["id"] = 16203,
				},
				{
					["num"] = 10,
					["id"] = 16204,
				},
				{
					["num"] = 8,
					["id"] = 249431,
				},
				{
					["num"] = 4,
					["id"] = 249430,
				},
				{
					["num"] = 2,
					["id"] = 249409,
				},
				{
					["num"] = 4,
					["id"] = 11291,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "310",
		},
		[1263056] = {
			["name"] = "Arcane Salvager",
			["spell"] = 1263056,
			["productid"] = 279985,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 11137,
				},
				{
					["num"] = 1,
					["id"] = 11174,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1263082] = {
			["name"] = "Arcane Forge",
			["spell"] = 1263082,
			["productid"] = 279987,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 273128,
				},
				{
					["num"] = 2,
					["id"] = 14344,
				},
				{
					["num"] = 4,
					["id"] = 16203,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
		[1306520] = {
			["name"] = "Torch of Light",
			["spell"] = 1306520,
			["productid"] = 279246,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 6,
					["id"] = 14344,
				},
				{
					["num"] = 5,
					["id"] = 16202,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306521] = {
			["name"] = "Steadfast Libram",
			["spell"] = 1306521,
			["productid"] = 279247,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 12,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306522] = {
			["name"] = "Libram of Infusion",
			["spell"] = 1306522,
			["productid"] = 279248,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 12,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306523] = {
			["name"] = "Totem of Urgency",
			["spell"] = 1306523,
			["productid"] = 279249,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 12,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306524] = {
			["name"] = "Idol of Swiftness",
			["spell"] = 1306524,
			["productid"] = 279250,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 12,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
		[1306525] = {
			["name"] = "Idol of the Ursine Twins",
			["spell"] = 1306525,
			["productid"] = 279251,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 274030,
				},
				{
					["num"] = 1,
					["id"] = 20725,
				},
				{
					["num"] = 2,
					["id"] = 16203,
				},
				{
					["num"] = 12,
					["id"] = 16204,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "300",
		},
	},
	[356] = {
		[1229745] = {
			["name"] = "Fish Bowl",
			["spell"] = 1229745,
			["productid"] = 279967,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 1,
					["id"] = 6291,
				},
				{
					["num"] = 1,
					["id"] = 3371,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "10",
		},
		[1262990] = {
			["name"] = "Fishing Rack",
			["spell"] = 1262990,
			["productid"] = 279965,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 2,
					["id"] = 4470,
				},
				{
					["num"] = 1,
					["id"] = 8925,
				},
				{
					["num"] = 2,
					["id"] = 8365,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "130",
		},
		[1262998] = {
			["name"] = "Fishing Hut",
			["spell"] = 1262998,
			["productid"] = 279966,
			["type"] = "item",
			["nummade"] = {
				1,
				1,
			},
			["reagents"] = {
				{
					["num"] = 5,
					["id"] = 4470,
				},
				{
					["num"] = 2,
					["id"] = 14048,
				},
				{
					["num"] = 1,
					["id"] = 273295,
				},
			},
			["source"] = "undefined",
			["learnedat"] = "290",
		},
	},
}

local P = MakersPath.Professions
local all = P.AllRecipes or {}
P.AllRecipes = all
P.ItemToSpell = P.ItemToSpell or {}
P.SpellToItem = P.SpellToItem or {}
for profId, list in pairs(FOREVER_RECIPES) do
  all[profId] = all[profId] or {}
  for spellId, rec in pairs(list) do
    all[profId][spellId] = rec
    if rec.productid and not P.ItemToSpell[rec.productid] then
      P.ItemToSpell[rec.productid] = spellId
      P.SpellToItem[spellId] = rec.productid
    end
  end
end
