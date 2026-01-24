function next_pbox(){
  show_debug_message(global.selectedbox)
  global.selectedbox = (global.selectedbox)%2 + 1
  update_slime_input(1)
}
function select_slime(_slime) {
  if(_slime != noone and _slime.mode != MODE.SELECTION) return
  var flag = false
  with (obj_parentbox) {
    if (num == global.selectedbox and not flag) {
      if(_slime == noone) {
        if(parent) instance_destroy(parent)
        parent = noone
        continue 
      }
      if(parent == noone) {
        parent = instance_create_depth(x,y,0,obj_slime)
        parent.mode = MODE.SELECTED
      }
      parent.genotype=_slime.genotype
      if(string_length(parent.genotype)>=global.genotypes*2) next_pbox()
      else update_slime_input(parent.geneAmount()+1)
      flag = true
    }
  }
}

function draw_slime(_x,_y,_scale,_rot,_color,_alpha,_with_spike=false,_with_patch=false) {
  draw_sprite_ext(spr_slime_base, 0, _x, _y, _scale,_scale, 0, _color, _alpha);
  draw_sprite_ext(spr_slime_eye, 0, _x, _y, _scale,_scale, 0, c_white, _alpha);
  if(_with_spike) draw_sprite_ext(spr_slime_spike, 0, _x, _y, _scale,_scale, 0, _color, _alpha);
  if(_with_patch) draw_sprite_ext(spr_slime_patch, 0, _x, _y, _scale,_scale, 0, _color, _alpha);
}

function haveSpike(_geno){
  return string_length(_geno) >= 4 and string_pos("B",_geno)==0
}
function havePatch(_geno){
  return string_length(_geno) >= 6 and string_pos("C",_geno)==0
}