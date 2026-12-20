/datum/crafting_recipe/combineturret
	name = "Combine Turret Beacon"
	result = /obj/item/sbeacondrop/combine_turret
	time = 5 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 5,
				/obj/item/gun/ballistic/automatic/pulsesmg = 1,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 10)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	int_requirement = 9

/datum/crafting_recipe/rebelturret
	name = "Rebel Turret Beacon"
	result = /obj/item/sbeacondrop/rebel_turret
	time = 5 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 5,
				/obj/item/gun/ballistic/automatic/pulsesmg = 1,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 10)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	steps = list(
		"Emag the pulse SMG.",
	)
	int_requirement = 9

/datum/crafting_recipe/rebelturret/check_requirements(mob/user, list/collected_requirements)
	var/obj/item/gun/ballistic/automatic/pulsesmg/smg = collected_requirements[/obj/item/gun/ballistic/automatic/pulsesmg][1]
	if(smg.obj_flags & EMAGGED)
		return TRUE
	return FALSE

/datum/crafting_recipe/forcefield
	name = "Basic Forcefield"
	result = /obj/machinery/turnstile/brig/halflife/forcefield/nodirectional
	time = 15 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 10,
		        /obj/item/stock_parts/micro_laser = 3,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 10)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	int_requirement = 9

/datum/crafting_recipe/cpforcefield
	name = "Civil Protection Forcefield"
	result = /obj/machinery/turnstile/brig/halflife/forcefield/civilprotection/nodirectional
	time = 15 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 10,
		        /obj/item/stock_parts/micro_laser = 3,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 10)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	int_requirement = 9

/datum/crafting_recipe/maintforcefield
	name = "Engineering/Infestation Control Forcefield"
	result = /obj/machinery/turnstile/brig/halflife/forcefield/maint/nodirectional
	time = 15 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 10,
		        /obj/item/stock_parts/micro_laser = 3,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 10)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	int_requirement = 9

/datum/crafting_recipe/heavycombinedoor
	name = "Heavy Combine Door Assembly"
	result = /obj/structure/door_assembly/door_assembly_highsecurity/combine
	time = 15 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 15,
				/obj/item/circuitmaterial = 2,
		        /obj/item/stack/cable_coil = 5)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE
	int_requirement = 9

/datum/crafting_recipe/metaldoor
	name = "Metal Door"
	result = /obj/machinery/door/unpowered/halflife/metal
	time = 12 SECONDS
	reqs = list(/obj/item/stack/sheet/iron = 15)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH, TOOL_WELDER)
	category = CAT_STRUCTURE

/datum/crafting_recipe/wooddoor
	name = "Wood Door"
	result = /obj/machinery/door/unpowered/halflife/wood
	time = 12 SECONDS
	reqs = list(/obj/item/stack/sheet/mineral/wood = 35)
	tool_behaviors = list(TOOL_SCREWDRIVER, TOOL_WRENCH)
	category = CAT_STRUCTURE

/datum/crafting_recipe/razorwire
	name = "Razorwire"
	result = /obj/item/stack/razorwire
	result_amount = 5
	time = 6 SECONDS
	reqs = list(/obj/item/stack/sheet/mineral/wood = 5, /obj/item/stack/sheet/iron = 3)
	tool_behaviors = list(TOOL_WELDER)
	category = CAT_STRUCTURE

/datum/crafting_recipe/crude_chemset
	name = "Crude Chemistry Set"
	result = /obj/structure/table/halflife/no_smooth/large/crafting/chemset
	time = 12 SECONDS
	reqs = list(/obj/item/stack/sheet/glass = 5,
		        /obj/item/lighter = 1,
				/obj/item/stack/rods = 2,
				/obj/item/stack/sheet/mineral/wood = 3,
		        /obj/item/stack/cable_coil = 5)
	tool_behaviors = list(TOOL_SCREWDRIVER)
	category = CAT_STRUCTURE
