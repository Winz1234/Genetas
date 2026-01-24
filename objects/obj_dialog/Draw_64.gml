if (show_dialog) {
    // 1. วาดกล่องพื้นหลัง
    draw_sprite_stretched(spr_settings_background, 0, box_x, box_y, box_w, box_h);

    // 2. วาดหน้า Farmer
    draw_sprite_ext(farmer_sprite, 0, box_x + 30, box_y + (box_h / 2), 1.5, 1.5, 0, c_white, 1);

    // 3. คำนวณพื้นที่สำหรับข้อความแบบปลอดภัย
    var _text_scale = 0.5;
    var _inner_padding = 20;
    var _text_x = box_x + TEXT_OFFSET;
    var _text_y = box_y ;
    
    // คำนวณความกว้างที่เหลือจริง (ป้องกันค่าลบหรือค่าที่น้อยกว่า 100)
    var _max_w = box_w - TEXT_OFFSET - _inner_padding;
    if (_max_w < 100) _max_w = 200; // ค่า Safety กันพัง

    if (global.dialog_page_farmer < array_length(text)) {
        draw_set_font(global.font_main);
        draw_set_halign(fa_left);
        draw_set_valign(fa_top);
        
        var _current_full_text = text[global.dialog_page_farmer];
        var _draw_text = string_copy(_current_full_text, 1, floor(draw_char));
        
        // วาดเนื้อหา (Typewriting)
        draw_set_colour(c_white);
        draw_text_ext_transformed(
            _text_x, 
            _text_y + 15, 
            _draw_text, 
            30, 
            _max_w / _text_scale, 
            _text_scale, 
            _text_scale, 
            0
        );

        // Typing logic
        if (draw_char < string_length(_current_full_text)) {
            draw_char += txtb_spd;
        }
    }
}