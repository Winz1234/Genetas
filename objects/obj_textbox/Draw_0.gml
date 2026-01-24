// --- ตั้งค่าตัวแปรพื้นฐานสำหรับการวาด ---
var _text_scale = 0.5;
var _draw_border = 16;
var _line_sep = 20;

tbox_x = camera_get_view_x(view_camera[0]);
tbox_y = camera_get_view_y(view_camera[0]) + 128;
accept_key = keyboard_check_pressed(vk_space);
accept_click = mouse_check_button_pressed(mb_left);

// เช็คหน้าว่างเพื่อเปลี่ยนสถานะเข้า Cutscene
if (global.dialog_page < page_number) {
    if (text_length[global.dialog_page] == 0 && global.dialog_state == DIALOG_STATE.DIALOG) {
        global.dialog_state = cutscene_order[global.dialog_cutscene];
    }
}

// --- 1. Logic Part ---
switch (global.dialog_state) {
    case DIALOG_STATE.DIALOG:
        if (draw_char < text_length[global.dialog_page]) {
            draw_char += text_spd;
            draw_char = clamp(draw_char, 0, text_length[global.dialog_page]);
        }

        if (accept_key or accept_click) {
            if (draw_char == text_length[global.dialog_page]) {
                if (global.dialog_page < page_number - 1) {
                    global.dialog_page++;
                    draw_char = 0;
                } else {
                    // จบการทำงาน
                    global.gameState = GAME_STATE.GAME;
                    room_goto(game);
                    instance_destroy();
                    exit;
                }
            } else {
                draw_char = text_length[global.dialog_page];
            }
        }
    break;
    
    case DIALOG_STATE.CUTSCENE_SLIME:
        ctimer++;
        if (!slime_created) {
            var _cam_x = camera_get_view_x(view_camera[0]);
            var _cam_y = camera_get_view_y(view_camera[0]);
            var _cam_w = camera_get_view_width(view_camera[0]);
            var _cam_h = camera_get_view_height(view_camera[0]);
            var _slime = instance_create_layer(_cam_x + _cam_w/2, _cam_y + _cam_h/2, "Instances", obj_slime_story);
            slime_created = true;
            flash_alpha = 1;
        }
        if (flash_alpha > 0) flash_alpha -= 0.05;
        if (ctimer > 90) { 
            global.dialog_state = DIALOG_STATE.DIALOG;
            global.dialog_page++; 
            global.dialog_cutscene++;
            draw_char = 0;
            flash_alpha = 0;
            ctimer = 0;
        }
    break;

    case DIALOG_STATE.SHOW_SCIENTIST:
        TEXT_OFFSET = 29;
        global.skip_avail = 1;
        if (!instance_exists(obj_trainer_story)) {
            tutorial_sprite = instance_create_depth(224, 165, 0, obj_trainer_story);
        }
        global.dialog_page++;
        global.dialog_cutscene++;
        global.dialog_state = DIALOG_STATE.DIALOG;
    break;

    case DIALOG_STATE.START_TUTORIAL:
    case DIALOG_STATE.TUTORIAL_BREAK_END:
        if (instance_exists(obj_trainer_story)) {
            instance_destroy(obj_trainer_story);

        }
        
        if (global.game_score == 0) {
            global.gameState = GAME_STATE.TUTORIAL;
            global.genotypes = (global.dialog_state == DIALOG_STATE.START_TUTORIAL) ? 1 : 2;
            global.penalty = (global.dialog_state == DIALOG_STATE.START_TUTORIAL) ? 10 : 5;
            global.target_score = (global.dialog_state == DIALOG_STATE.START_TUTORIAL) ? 5 : 10;
            room_goto(game);
        } else {
            global.dialog_page++;
            global.dialog_cutscene++;
            global.game_score = 0;
            global.dialog_state = DIALOG_STATE.DIALOG;
        }
    break;

    default:
        global.dialog_page++;
        global.dialog_cutscene++;
        global.dialog_state = DIALOG_STATE.DIALOG;
    break;
}

// --- 2. Drawing Part ---
if (global.dialog_state != DIALOG_STATE.CUTSCENE_SLIME) {
    txtb_img += txtb_spd;
    var _spr_w = sprite_get_width(txtb_spr);
    var _spr_h = sprite_get_height(txtb_spr);
    var _x_scale = tbox_width / _spr_w;
    var _y_scale = tbox_height / _spr_h;

    // วาดกล่องข้อความ
    draw_sprite_ext(txtb_spr, txtb_img, tbox_x + TEXT_BOX_OFFSET, tbox_y, _x_scale, _y_scale, 0, c_white, 1);

    // วาดข้อความ (เช็ค Index กัน Error)
    if (global.dialog_page < array_length(text)) {
        draw_set_font(global.font_main);
        draw_set_valign(fa_top);
        draw_set_halign(fa_left);

        var _draw_text = string_copy(text[global.dialog_page], 1, floor(draw_char));
        var _is_sci_on_screen = instance_exists(obj_trainer_story);
        var _dynamic_line_w = (tbox_width - 32) / _text_scale;
        if (_is_sci_on_screen) _dynamic_line_w -= (64 / _text_scale); 

        draw_text_ext_transformed( 
            tbox_x + TEXT_OFFSET + _draw_border, 
            tbox_y + _draw_border, 
            _draw_text, 
            _line_sep, 
            _dynamic_line_w, 
            _text_scale, 
            _text_scale, 
            0
        );
    }
}

// Flash Effect (ถ้ามี)
if (flash_alpha > 0) {
    draw_set_alpha(flash_alpha);
    var _vx = camera_get_view_x(view_camera[0]), _vy = camera_get_view_y(view_camera[0]);
    var _vw = camera_get_view_width(view_camera[0]), _vh = camera_get_view_height(view_camera[0]);
    draw_rectangle_color(_vx, _vy, _vx + _vw, _vy + _vh, c_white, c_white, c_white, c_white, false);
    draw_set_alpha(1);
}