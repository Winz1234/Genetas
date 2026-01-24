var xx = mouse_x;
var yy = mouse_y;

var x1 = x - (button_width / 2);
var y1 = y - (button_height / 2);
var x2 = x + (button_width / 2);
var y2 = y + (button_height / 2);

if (point_in_rectangle(xx, yy, x1, y1, x2, y2)) {
    if (mouse_check_button_pressed(mb_left) and global.skip_avail) {
        global.gameState = GAME_STATE.GAME
        global.dialog_page = 0;
        global.dialog_state = DIALOG_STATE.DIALOG
global.dialog_cutscene = 0;
global.game_score = 0
        room_goto(game);
    instance_destroy();
    }
}