global.target_genotype = array_shuffle(possible_genotype_for_length(global.genotypes))[0];
show_debug_message("New, Target: " + global.target_genotype);
global.game_score++

if(global.gameState == GAME_STATE.TUTORIAL and global.game_score>=global.target_score) {
  room_goto(story) 
}
if (instance_exists(obj_dialog) and global.gameState == GAME_STATE.GAME) {
    with (obj_dialog) {
        // อัปเดต Array text ของ obj_dialog โดยตรง
        text[0] = "Thanks! Now I want...";
        text[1] = string(global.target_genotype);
        
        show_dialog = true;
        global.dialog_page_farmer = 0; 
        draw_char = 0;
    }
}
