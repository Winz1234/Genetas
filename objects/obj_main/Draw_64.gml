draw_set_colour(c_yellow);
draw_set_halign(fa_left);
draw_set_valign(fa_top);
draw_text(15, 150, "Goal: " + global.target_genotype);

var SCALE = global.scale * 3

var target_color = (string_pos("A", global.target_genotype) > 0) ? c_white : c_red;
draw_slime(45, 185, SCALE, 0, target_color,1,haveSpike(global.target_genotype),havePatch(global.target_genotype));
draw_set_color(c_white);
draw_text(192,150, "Score: " + string(global.game_score));
if(global.gameState == GAME_STATE.TUTORIAL) {
  draw_sprite(spr_npc_trainer,0,224,185) 
}