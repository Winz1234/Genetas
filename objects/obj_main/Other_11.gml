penalty_count++
if(penalty_count>=global.penalty) {
  global.game_score--;
  if(global.game_score < 0) {
    if(global.gameState == GAME_STATE.GAME) {
      global.gameState = GAME_STATE.GAME_OVER
      room_goto(menu)
    } else {
      room_goto(story)
    }
  }
}

  if (instance_exists(obj_dialog) and global.gameState == GAME_STATE.GAME) {
  with (obj_dialog) {
      text[0] = "No. I don't want this.";
      
      show_dialog = true;
      global.dialog_page_farmer = 0;
      draw_char = 0;
      
      
  }
}