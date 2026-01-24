global.selectedbox = 1;
global.scale = 0.5;
global.text_yoffset = 20
global.text_scale = global.scale
global.pbox = []

if(global.gameState = GAME_STATE.GAME) {
global.genotypes = 2;
global.penalty = 5
}

penalty_count = 0
randomise()

create_slime_random_genetics();

pbox1_X = 115
pbox1_Y = 185

pbox2_X = 175
pbox2_Y = pbox1_Y


global.pbox[1] = instance_create_depth(pbox1_X, pbox1_Y, 0, obj_parentbox);
global.pbox[1].num = 1;

global.pbox[2] = instance_create_depth(pbox2_X, pbox2_Y, 0, obj_parentbox);
global.pbox[2].num = 2;

global.target_genotype = "";
global.game_score = -1

event_user(0);


