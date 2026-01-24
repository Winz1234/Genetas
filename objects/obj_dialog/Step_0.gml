if (show_dialog) {
  text[1] = "Goal: " + string(global.target_genotype);
    
    var _len = string_length(text[global.dialog_page_farmer]);
    
    // Typing Effect
    if (draw_char < _len) {
        draw_char += txtb_spd;
    }
    if (keyboard_check_pressed(vk_space) or mouse_check_button_pressed(mb_left)) {

        if (draw_char < _len) {
            draw_char = _len;
        } 
        // ถ้าพิมพ์เสร็จแล้ว กด Space เพื่อไปหน้าถัดไป หรือปิด
        else {
            if (global.dialog_page_farmer < array_length(text) - 1) {
                global.dialog_page_farmer++;
                draw_char = 0; // รีเซ็ตตัวนับเพื่อเริ่มพิมพ์ใหม่
            } else {
                show_dialog = false;
            }
        }
    }
}

if (keyboard_check_pressed(ord("G"))) {
    show_dialog = global.gameState == GAME_STATE.GAME;
    global.dialog_page_farmer = 1;
    draw_char = 0;
    text[0] = "I want slime with genotype...";
    text[1] = string(global.target_genotype);
}