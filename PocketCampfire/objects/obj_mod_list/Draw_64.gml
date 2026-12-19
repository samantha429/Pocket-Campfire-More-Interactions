/// @description Draw Option

draw_sprite_stretched(sprite, -1, x, y, width, height);

var _c = text_color;

// Draw Box & Selection Arrow

draw_set_font(font);

for (var i = 0; i < array_length(global.characters); i++)
{	
	var character = global.characters[i]
	var name = character.display_name
	//show_debug_message(character.loaded_sprites[$ "camp"])
	var _camp_sprite = is_undefined(character) ? noone : GetModdedCampSprite(character);

	if(_camp_sprite == noone)
	{
		sprite_index = _camp_sprite;
		image_index = 0;
	}
	draw_sprite_stretched(_camp_sprite, 0, x + padding, y + padding + (50*i), 35, 35);
	draw_text_color(x + padding*2 + 35, y + padding + (50*i), name, _c, _c, _c, _c, 1);
}