function create_slime_random_genetics() {
  var fixed = get_static()[1]
  var total_slimes = array_length(fixed)
  
  var spacing_x = 32;
  var spacing_y = 32;
  for (var i = 0; i < total_slimes; i++) {
    var _genotype = fixed[i];
    
    var _x = 16 + ((i % 1) * spacing_x); 
    var _y = 16 + ((i div 1) * spacing_y);
    var _inst = instance_create_depth(_x, _y, 0, obj_slime);
    
    with(_inst) {
      mode = MODE.SELECTION
      select_key = i+1+48
      genotype = _genotype;
    }
  }
}

function update_slime_input(_seq) {
  var fixed = get_static()[_seq]
  var total_slimes = array_length(fixed)
  var i=total_slimes-1;
  show_debug_message(fixed);
  with(obj_slime) {
    if(mode!=MODE.SELECTION) continue;
    genotype=_seq <= 1 ? fixed[i] : global.pbox[global.selectedbox].parent.genotype + fixed[i];
    i--;
  }
}