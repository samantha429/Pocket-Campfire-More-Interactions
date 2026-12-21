function scr_set_mon_scales() {

	for (var i = 0; i < array_length(global.characters); i++) {
		var character = global.characters[i];
		ds_map_add(global.mon_height, character.key, character.mon_scale);
	}

}

function scr_set_mon_heights(){
	
	for (var i = 0; i < array_length(global.characters); i++) {
		var character = global.characters[i];
		ds_map_add(global.mon_height, character.key, character.mon_height);
	}
}

function scr_set_backgrounds_heights(){
	for (var i = 0; i < array_length(global.characters); i++) {
		var character = global.characters[i];
		ds_map_add(global.mon_height, character.key, character.bg_height);
	}
}