button_width = 70;
button_height = 20;


restart = struct_exists(global, "gameState") and global.gameState == GAME_STATE.GAME_OVER
button_text = restart ? "Try Again?" : "Start";  
