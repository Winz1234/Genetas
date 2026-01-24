X_OFFSET = 144
Y_OFFSET = 78
hover = -1
grid = 1<<global.genotypes
punnetsquare = array_create(grid*grid, -1);
padding = (sprite_get_width(spr_punnetsquare) + 2)/(grid/2);
display_set_gui_size(288, 216);

filial = noone

function is_around_hover(_idx) {
  if(_idx == hover or hover == -1) return false
  var xhover = hover mod grid
  var yhover = hover div grid
  var xx = _idx mod grid
  var yy = _idx div grid
  static check = [-1,0,1]
  for(var i=0;i<3;i++) {
    for(var j=0;j<3;j++) {
      if(xx==xhover+check[i] and yy==yhover+check[j]) {
        return true
      }
    }
  }
  return false
}