x = mouse_x;
y = mouse_y;

hover=-1
  if (global.pbox[1].parent != noone && global.pbox[2].parent != noone) {
    var _p1 = global.pbox[1].parent;
  var _p2 = global.pbox[2].parent;
  if(_p1.geneAmount()!=_p2.geneAmount()) return;
    for (var i = 0; i < grid*grid; i++) {
      
      var col = i % grid;
      var row = i div grid;
      var xx = X_OFFSET  - ((grid-1)*padding/2)  + (i mod grid) * padding;
      var yy = Y_OFFSET  - ((grid-1)*padding/2)  + (i div grid) * padding;
      var click_boundary = padding/2
      if (mouse_x >= xx - click_boundary && mouse_x <= xx + click_boundary && mouse_y >= yy - click_boundary && mouse_y <= yy + click_boundary) {
      
        var punnett_data = calculate_punnet(global.pbox[1].parent, global.pbox[2].parent);
        var selected_child_gene = punnett_data[i];
        if (mouse_check_button_pressed(mb_left)) {
          if (selected_child_gene == global.target_genotype) {
          
            show_debug_message("correct");
            filial = selected_child_gene;
          
            with (obj_main) { event_user(0); }
          
          } else {
            show_debug_message("incorrect try again")
            with (obj_main) { event_user(1); }
          }
        }
        if(global.genotypes>=2) hover = i;
        return
      }
    }
  }
  

