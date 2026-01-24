show_dialog = global.gameState == GAME_STATE.GAME;
draw_char = 0;
txtb_spd = 0.5; // ความเร็วตัวอักษร
global.dialog_page_farmer = 0;


var _gui_w = display_get_gui_width();
var _gui_h = display_get_gui_height();

// ข้อความที่จะให้พิมพ์
text[0] = "Today I want slime with genotype...";
text[1] = string(global.target_genotype);

// ตั้งค่าตำแหน่งกล่อง (Relative to Screen)

box_w = 225;
box_h = 75;
box_x = (_gui_w * 0.5) - (box_w * 0.5);
box_y = _gui_h - box_h - 20;

farmer_sprite = spr_npc_farmer;
TEXT_OFFSET = 60; // เว้นพื้นที่ให้ Farmer