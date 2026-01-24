
draw_slime(x,y,global.scale,0,color,1)

draw_set_font(global.font_main);
draw_set_halign(fa_center);
draw_set_valign(fa_bottom);

var text_yoffset = global.text_yoffset + 4
draw_text(x, y + text_yoffset, mode == MODE.SELECTION ? string_copy(genotype,string_length(genotype)-1,2) : genotype);

draw_set_halign(fa_left);
draw_set_valign(fa_top);