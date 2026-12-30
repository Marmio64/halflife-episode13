/**
 * How good you are with scavenging for loot
 */
/datum/skill/scavenging
	name = "Scavenging"
	title = "Scavenger"
	desc = "How good you are with scavenging for loot."
	modifiers = list(SKILL_VALUE_MODIFIER = list(0, 3, 6, 10, 14, 18, 24))

/datum/skill/scavenging/level_gained(datum/mind/mind, new_level, old_level, silent)
	. = ..()
	if(new_level == SKILL_LEVEL_LEGENDARY) //Requires scavenging 100 trash bags, or a crap ton of other scrap stuff, or a bunch of TVs and mattress deconstruction
		mind.current.change_stat(STATKEY_INT, 1)

/datum/skill/scavenging/level_lost(datum/mind/mind, new_level, old_level, silent)
	. = ..()
	if(old_level == SKILL_LEVEL_LEGENDARY)
		mind.current.change_stat(STATKEY_INT, -1)
