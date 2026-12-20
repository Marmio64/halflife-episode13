//armor up a citizen uniform and remove the scanners
/datum/crafting_recipe/rebel_uniform
	name = "Rebel Jumpsuit"
	desc = "By tearing off some of the protective elements of a civil protection suit, you can armor up a civillian outfit to provide you with protection without the location tracking of the combine outfit. Many officers and other combine officials are closely monitored to ensure they do not have the knowledge of how to do this."
	result = /obj/item/clothing/under/citizen/rebel
	reqs = list(/obj/item/clothing/under/citizen = 1,
				/obj/item/clothing/under/combine/civilprotection = 1)

	blacklist = list(
	/obj/item/clothing/under/citizen/rebel,
	/obj/item/clothing/under/citizen/refugee,
	/obj/item/clothing/under/citizen/full_sensors/prisoner,
	)
	time = 6 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/rebel_uniform/check_requirements(mob/user, list/collected_requirements)
	return !HAS_TRAIT(user, TRAIT_MINDSHIELD)

//same as above, but use kevlar instead of a combine suit
/datum/crafting_recipe/rebel_uniform_kevlar
	name = "Rebel Jumpsuit (Kevlar)"
	desc = "Full-body blue suit for the common citizen, worn down and dirtied by time and use. The scanners have been removed forcefully, and it has been moderately reinforced.  Many officers and other combine officials are closely monitored to ensure they do not have the knowledge of how to do this."
	result = /obj/item/clothing/under/citizen/rebel
	reqs = list(/obj/item/clothing/under/citizen = 1,
				/obj/item/stack/kevlar = 2)

	blacklist = list(
	/obj/item/clothing/under/citizen/rebel,
	/obj/item/clothing/under/citizen/refugee,
	/obj/item/clothing/under/citizen/full_sensors/prisoner,
	)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

/datum/crafting_recipe/rebel_uniform_kevlar/check_requirements(mob/user, list/collected_requirements)
	return !HAS_TRAIT(user, TRAIT_MINDSHIELD)

/datum/crafting_recipe/rebel_uniform_prisoner // both same as above but PRISONER
	name = "Rebel-Prisoner Jumpsuit"
	desc = "By tearing off some of the protective elements of a civil protection suit, you can armor up a prisoner outfit to provide you with protection without the location tracking of the combine outfit. Many officers and other combine officials are closely monitored to ensure they do not have the knowledge of how to do this."
	result = /obj/item/clothing/under/citizen/rebel/prisoner
	reqs = list(/obj/item/clothing/under/citizen/full_sensors/prisoner = 1,
				/obj/item/clothing/under/combine/civilprotection = 1)

	time = 6 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/rebel_uniform_prisoner/check_requirements(mob/user, list/collected_requirements)
	return !HAS_TRAIT(user, TRAIT_MINDSHIELD)

/datum/crafting_recipe/rebel_uniform_kevlar_prisoner
	name = "Rebel-Prisoner Jumpsuit (Kevlar)"
	desc = "Full-body grey suit for the common prisoner, worn down and dirtied by time and use. The scanners have been removed forcefully, and it has been moderately reinforced.  Many officers and other combine officials are closely monitored to ensure they do not have the knowledge of how to do this."
	result = /obj/item/clothing/under/citizen/rebel/prisoner
	reqs = list(/obj/item/clothing/under/citizen/full_sensors/prisoner = 1,
				/obj/item/stack/kevlar = 2)

	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

/datum/crafting_recipe/rebel_uniform_kevlar_prisoner/check_requirements(mob/user, list/collected_requirements)
	return !HAS_TRAIT(user, TRAIT_MINDSHIELD)

/datum/crafting_recipe/combatchef // Cosmetic
	name = "Armored Chef Apron"
	desc = "You can attach a civil protection vest to a chef's apron with a little bit of tape, perfect for in-fight cooking."
	result = /obj/item/clothing/suit/armor/civilprotection/combatchef
	reqs = list(/obj/item/clothing/suit/armor/civilprotection = 1,
				/obj/item/clothing/suit/apron/chef = 1,
				/obj/item/stack/sticky_tape = 2)

	time = 5 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/combatchef/check_requirements(mob/user, list/collected_requirements)
	return HAS_TRAIT(user, TRAIT_EXPERIENCED_CHEF)

//modify a civil protection mask
/datum/crafting_recipe/hardened_military_gas_mask_conversion
	name = "Hardened Military Gas Mask (Conversion)"
	desc = "With a little handiwork, you can modify a civil protection officer's mask to look more like a pre-war mask and avoid possible friendly fire incidents with fellow rebels. Combine personnel don't quite get the idea."
	result = /obj/item/clothing/mask/gas/hl2/military/hardened
	reqs = list(/obj/item/clothing/mask/gas/civilprotection = 1)

	time = 6 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/military_gas_mask/check_requirements(mob/user, list/collected_requirements)
	return (!HAS_TRAIT(user, TRAIT_MINDSHIELD) && SSmapping.current_map.minetype != "combat_deployment")

/datum/crafting_recipe/hardened_military_gas_mask_reinforcement
	name = "Hardened Military Gas Mask (Reinforcement)"
	desc = "You can use a bit of kevlar in order to reinforce a gas mask, and allow it to provide a bit of armor to you."
	result = /obj/item/clothing/mask/gas/hl2/military/hardened
	reqs = list(/obj/item/clothing/mask/gas/hl2 = 1, /obj/item/stack/kevlar = 2)

	blacklist = list(/obj/item/clothing/mask/gas/hl2/oldmask)

	time = 6 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

/datum/crafting_recipe/citizen_uniform
	name = "Citizen Jumpsuit"
	result = /obj/item/clothing/under/citizen
	reqs = list(/obj/item/stack/sheet/cloth = 5)

	time = 10 SECONDS
	category = CAT_CLOTHING
	crafting_interface = CRAFTING_BENCH_ARMTAILOR | CRAFTING_BENCH_GENERAL

//very basic armor
/datum/crafting_recipe/armored_vest
	name = "Makeshift Armored Vest"
	result = /obj/item/clothing/suit/armor/armored
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/stack/sheet/scrap_metal = 12)
	time = 8 SECONDS
	category = CAT_ARMOR

//very basic armor
/datum/crafting_recipe/upgrade_armored_vest
	name = "Upgrade Armored Vest"
	result = /obj/item/clothing/suit/armor/armored/upgraded
	reqs = list(/obj/item/clothing/suit/armor/armored = 1,
				/obj/item/stack/sheet/animalhide/goliath_hide = 2)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//some good stuff
/datum/crafting_recipe/kevlar_vest
	name = "Kevlar Vest"
	result = /obj/item/clothing/suit/armor/halflife/kevlar
	reqs = list(/obj/item/stack/kevlar = 4)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//even better, at a cost
/datum/crafting_recipe/kevlar_vest_heavy
	name = "Heavy Kevlar Vest"
	result = /obj/item/clothing/suit/armor/halflife/kevlar/heavy
	reqs = list(/obj/item/stack/kevlar = 2,
				/obj/item/clothing/suit/armor/halflife/kevlar = 2)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//pretty bad, but head protection can be hard to find
/datum/crafting_recipe/handmade_helmet
	name = "Hand-made helmet"
	result = /obj/item/clothing/head/helmet/halflife/military/weak/crafted
	reqs = list(/obj/item/stack/kevlar = 1,
				/obj/item/stack/sheet/iron = 4)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

/datum/crafting_recipe/military_helmet
	name = "Military helmet"
	result = /obj/item/clothing/head/helmet/halflife/military
	reqs = list(/obj/item/stack/kevlar = 3,
				/obj/item/stack/sheet/iron = 6)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR
	int_requirement = 12

//scavenging some kevlar from a vest if you dont need the vest
/datum/crafting_recipe/rip_apart_vest
	name = "Rip Apart Kevlar Vest"
	result = /obj/item/stack/kevlar
	result_amount = 3
	reqs = list(/obj/item/clothing/suit/armor/halflife/kevlar = 1)
	time = 10 SECONDS
	category = CAT_ARMOR
	tool_behaviors = list(TOOL_KNIFE)

//Strap on some extra random metal and pieces of cloth and boom, your armor is slightly better.
/datum/crafting_recipe/resistance_light_armor
	name = "Armored Rebel Vest"
	result = /obj/item/clothing/suit/armor/rebel/light
	reqs = list(/obj/item/clothing/suit/armor/civilprotection = 1,
				/obj/item/stack/sheet/cloth = 3,
				/obj/item/stack/sheet/iron = 2)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//expensive, but is a straight +5% armor alongside arm coverage with no downsides
/datum/crafting_recipe/resistance_light_armor_jacket
	name = "Armored Rebel Jacket Vest"
	result = /obj/item/clothing/suit/armor/rebel/light/jacket
	reqs = list(/obj/item/clothing/suit/armor/civilprotection = 1,
				/obj/item/stack/sheet/cloth = 4,
				/obj/item/clothing/suit/armor/halflife/kevlar = 2,
				/obj/item/stack/sheet/iron = 2)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

/datum/crafting_recipe/resistance_heavy_armor
	name = "Heavy Resistance Vest"
	result = /obj/item/clothing/suit/armor/rebel
	reqs = list(/obj/item/clothing/suit/armor/overwatch = 1,
				/obj/item/clothing/suit/armor/halflife/kevlar = 2)
	time = 8 SECONDS
	category = CAT_ARMOR
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//my armor is a bit crabby
/datum/crafting_recipe/headcrab_helmet
	name = "Headcrab Helmet"
	result = /obj/item/clothing/head/helmet/halflife/headcrab
	reqs = list(/obj/item/food/meat/slab/xen = 1,
				/obj/item/stack/sheet/sinew = 1,
				/obj/item/stack/sheet/bone = 1,
				/obj/item/stack/sheet/animalhide/goliath_hide = 1)
	time = 10 SECONDS
	category = CAT_ARMOR

//my armor is very crabby
/datum/crafting_recipe/headcrab_armor
	name = "Fungal Plate Armor"
	result = /obj/item/clothing/suit/armor/platearmor
	reqs = list(/obj/item/stack/sheet/sinew = 3,
				/obj/item/stack/sheet/bone = 3,
				/obj/item/stack/sheet/animalhide/goliath_hide = 3)
	time = 12 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/sinewbandana
	name = "Sinew Bandana"
	result = /obj/item/clothing/mask/bandana/sinew
	reqs = list(/obj/item/stack/sheet/sinew = 2)
	time = 6 SECONDS
	category = CAT_CLOTHING

//Stuff a jacket with extra cloth. Simple, inconspicuous, and easy. Not as protective as an armored vest though.
/datum/crafting_recipe/padded_jacket_blue
	name = "Pad Jacket (Blue)"
	result = /obj/item/clothing/suit/bluejacket/padded
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/clothing/suit/bluejacket = 1)
	time = 12 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/padded_jacket_green
	name = "Pad Jacket (Green)"
	result = /obj/item/clothing/suit/greenjacket/padded
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/clothing/suit/greenjacket = 1)
	time = 12 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/padded_jacket_white
	name = "Pad Jacket (White)"
	result = /obj/item/clothing/suit/whitejacket/padded
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/clothing/suit/whitejacket = 1)
	time = 12 SECONDS
	category = CAT_ARMOR

/datum/crafting_recipe/padded_jacket_prisoner
	name = "Pad Jacket (Grey)"
	result = /obj/item/clothing/suit/prisonerjacket/padded
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/clothing/suit/prisonerjacket = 1)
	time = 12 SECONDS
	category = CAT_ARMOR

//no practical effects except for HOLY SHIT POLAND
/datum/crafting_recipe/helmet_polandification
	name = "Polish Military Helmet"
	result = /obj/item/clothing/head/helmet/halflife/military/poland
	reqs = list(/obj/item/stack/sheet/cloth = 2,
				/obj/item/clothing/head/helmet/halflife/military = 1)
	time = 5 SECONDS
	category = CAT_ARMOR
	blacklist = list(
	/obj/item/clothing/head/helmet/halflife/military/weak, /obj/item/clothing/head/helmet/halflife/military/weak/poland, /obj/item/clothing/head/helmet/halflife/military/weak/crafted, /obj/item/clothing/head/helmet/halflife/military/weak/crafted/poland,
	)

/datum/crafting_recipe/helmet_polandification/handmade
	name = "Handmade Polish Military Helmet"
	result = /obj/item/clothing/head/helmet/halflife/military/weak/crafted/poland
	reqs = list(/obj/item/stack/sheet/cloth = 2,
				/obj/item/clothing/head/helmet/halflife/military/weak/crafted = 1)
	blacklist = list() //empty list

/datum/crafting_recipe/helmet_polandification/cracked
	name = "Cracked Polish Military Helmet"
	result = /obj/item/clothing/head/helmet/halflife/military/weak/poland
	reqs = list(/obj/item/stack/sheet/cloth = 2,
				/obj/item/clothing/head/helmet/halflife/military/weak = 1)
	blacklist = list() //empty list

/datum/crafting_recipe/helmet_polandification/dark
	name = "Tactical Polish Military Helmet"
	result = /obj/item/clothing/head/helmet/halflife/milhelm/poland
	reqs = list(/obj/item/stack/sheet/cloth = 2,
			/obj/item/clothing/head/helmet/halflife/milhelm = 1)

//its a crappy gas mask, but a gas mask none the less.
/datum/crafting_recipe/old_gasmask
	name = "Old Gas Mask"
	result = /obj/item/clothing/mask/gas/hl2/oldmask
	reqs = list(/obj/item/stack/sheet/halflife/plastic = 4,
				/obj/item/stack/sheet/scrap_metal = 3,
				/obj/item/stack/sheet/cloth = 4)
	time = 10 SECONDS
	category = CAT_CLOTHING
	crafting_interface = CRAFTING_BENCH_ARMTAILOR

//for goopwalking and decent armor. Available only to geniuses
/datum/crafting_recipe/makeshift_hazsuit
	name = "Makeshift Hazard Suit"
	result = /obj/item/clothing/suit/hooded/hev/makeshift_hazsuit
	reqs = list(/obj/item/stack/sheet/cloth = 5,
				/obj/item/stack/sheet/scrap_metal = 12,
				/obj/item/stack/sticky_tape = 2,
				/obj/item/stack/sheet/halflife/plastic = 4,
				/obj/item/stack/sheet/goldingot = 1)
	time = 10 SECONDS
	category = CAT_ARMOR
	crafting_flags = CRAFT_CHECK_DENSITY
	int_requirement = 15
