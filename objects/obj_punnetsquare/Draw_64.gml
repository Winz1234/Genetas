var len  = array_length(punnetsquare);

var SCALE = global.scale*2/(grid/2)
var near_hover_alpha = 0.4
var hover_zoom = 2.5
var text_yoffset = global.text_yoffset/(grid/2)

if (global.pbox[1].parent != noone && global.pbox[2].parent != noone) {
  
  var _p1 = global.pbox[1].parent;
  var _p2 = global.pbox[2].parent;
  if(_p1.geneAmount()==_p2.geneAmount()){
    var punnett_data = calculate_punnet(_p1, _p2);
    for (var i = 0; i < len; i++) {
    
      var _child_color = c_white;
  
      if (string_pos("A", punnett_data[i]) > 0) {
        _child_color = c_white; 
      } else {
        _child_color = c_red;   
      }
      
      var xx = X_OFFSET  - ((grid-1)*padding/2)  + (i mod grid) * padding;
      var yy = Y_OFFSET  - ((grid-1)*padding/2)  + (i div grid) * padding;
      if(i==hover) {
        SCALE*=hover_zoom
        text_yoffset*=hover_zoom
        xx=follow_pos(mouse_x,xx)
        yy=follow_pos(mouse_y,yy)
      }
      draw_slime(xx,yy,SCALE,0,_child_color,is_around_hover(i) ? near_hover_alpha : 1,haveSpike(punnett_data[i]),havePatch(punnett_data[i])>0)

      draw_set_halign(fa_center);
      draw_set_valign(fa_middle);
    
      var text_scale = SCALE*global.text_scale*1.25
      var text_colour = is_around_hover(i) ? c_ltgrey : c_white
     
      draw_text_transformed_colour(xx, yy + text_yoffset, punnett_data[i],text_scale,text_scale, 0,text_colour,text_colour,text_colour,text_colour,is_around_hover(i) ? near_hover_alpha : 1); 
      draw_set_color(c_white);
      if(i==hover) {
        SCALE/=hover_zoom
         text_yoffset/=hover_zoom
      }
    }
  }
} 
for (var i = 0; i < len; i++) {
  var xx = X_OFFSET  - ((grid-1)*padding/2)  + (i mod grid) * padding;
  var yy = Y_OFFSET  - ((grid-1)*padding/2)  + (i div grid) * padding;
  if(i==hover) {
    SCALE*=hover_zoom
    xx=follow_pos(mouse_x,xx)
    yy=follow_pos(mouse_y,yy)
  }
  draw_sprite_ext(spr_punnetsquare, 0, xx, yy,SCALE,SCALE,0,c_white,is_around_hover(i) ? near_hover_alpha : 1);
  if(i==hover) SCALE/=hover_zoom
}

function follow_pos(_mouse,_pos) {
  var follow_edge = 8*global.scale/(grid/2)
  return abs(_mouse-_pos) <= follow_edge ? _mouse : _pos + clamp(_mouse-_pos,follow_edge*-1,follow_edge)
}