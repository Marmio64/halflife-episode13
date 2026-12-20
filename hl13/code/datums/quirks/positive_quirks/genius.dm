/datum/quirk/genius
	name = "Genius"
	desc = "You are an incredibly intelligent individual. You can craft faster, hack faster, learn skills faster, more easily handle technology, and more. In addition, you may unlock extra crafting recipes dependent on your intelligence."
	icon = FA_ICON_BRAIN
	value = 14
	medical_record_text = "Patient is highly intelligent"
	gain_text = "You've gained additional weapons bench crafting, electrical bench crafting, and armor crafting knowledge."
	lose_text = "You've lost additional weapons bench crafting, electrical bench crafting, and armor crafting knowledge."

/datum/quirk/genius/add()
	quirk_holder.change_stat(STATKEY_INT, 6)

/datum/quirk/genius/remove()
	quirk_holder.change_stat(STATKEY_INT, -6)
