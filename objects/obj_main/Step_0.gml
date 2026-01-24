/*
if (keyboard_check_pressed(ord("1"))) {
    global.selectedbox = 1;
    show_debug_message("Selected Box 1"); 
}

if (keyboard_check_pressed(ord("2"))) {
    global.selectedbox = 2;
    show_debug_message("Selected Box 2");
}
*/
with(obj_slime) {
  if(mode == MODE.SELECTED) continue
  if(keyboard_check_pressed(select_key)) {
    show_debug_message("key " + chr(select_key) + " pressed")
  select_slime(id)
  }
}

if (keyboard_check_pressed(vk_tab)) {
  next_pbox()
}
if (keyboard_check_pressed(vk_backspace)) {
  select_slime(noone)  
}

if (mouse_check_button(mb_left)) {
  if (position_meeting(mouse_x, mouse_y, id)) {
    global.selectedbox = num;
    show_debug_message("Selected Box " + (num));
  }
}