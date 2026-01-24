if (string_pos("A", genotype) > 0) {
   slime_color = c_white; 
 } else {
   slime_color = c_red; 
 }
draw_slime(x,y,global.scale,0,slime_color,1,haveSpike(genotype),havePatch(genotype))


draw_set_font(global.font_main);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);

var text_yoffset = global.text_yoffset + (mode == MODE.SELECTION ? -4 : 8)
var text_scale = global.text_scale
draw_text_transformed(x, y + text_yoffset, mode == MODE.SELECTION ? string_copy(genotype,string_length(genotype)-1,2) : genotype, text_scale, text_scale, 0);

draw_set_halign(fa_left);
draw_set_valign(fa_top);