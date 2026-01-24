x = mouse_x;
y = mouse_y;

var _slime = instance_position(x, y, obj_slime);
var _pbox = instance_position(x, y, obj_parentbox);
var _punnetsqaure = instance_position(x,y,obj_punnetsquare)

if (mouse_check_button_pressed(mb_left)) {
  show_debug_message("mouse clicked")
  if (_slime != noone and _slime.mode == MODE.SELECTION) {
    select_slime(_slime)
  }
  else if (_pbox != noone ) {
    global.selectedbox = _pbox.num;
  } else if (_punnetsqaure != noone) {
    
  }
}