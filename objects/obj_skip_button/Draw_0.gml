x = (room_width /2) * 1.65;
y = (room_height * 0.556);

var text_scale = 0.25

if (global.skip_avail = 1) {
  
  draw_sprite_stretched(spr_settings_background, 0, x - (button_width / 2), y - (button_height / 2), button_width, button_height);

  draw_set_font(main_font)
  draw_set_halign(fa_center);
  draw_set_valign(fa_middle);
  draw_set_color(c_white);

  draw_text_transformed(x, y, button_text, text_scale, text_scale, 0);

  draw_set_halign(fa_left);
  draw_set_valign(fa_top);
  draw_set_font(-1);
  
}