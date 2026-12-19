/// @description Set sprite subimage.
show_debug_message(species_id)
if(is_string(species_id))
{
	show_debug_message("Used Modded Sprite")
	// Modded character: use the camp sprite from their own folder
	var _char = GetCharacterByKey(species_id);
	var _camp_sprite = is_undefined(_char) ? noone : GetModdedCampSprite(_char);

	if(_camp_sprite != noone)
	{
		sprite_index = _camp_sprite;
		image_index = 0;
		width = sprite_get_width(sprite_index) * image_yscale;
		height = sprite_get_height(sprite_index) * image_yscale;
	}
}
else
{
	show_debug_message("Used Base Game Sprite")
	// Old version code. Phase this out
	image_index = species_id;
}