global.font_main = main_font
global.scale = 1;
global.text_yoffset = 20

ctimer = 0;
flash_alpha = 0;
slime_created = false;

tbox_height = 75;
tbox_width = 225;
border = 8;
line_cap = 12;
line_width = tbox_width;
txtb_spr = spr_settings_background;
txtb_img = 0;
txtb_spd = 1/30;
TEXT_OFFSET = 32;
TEXT_BOX_OFFSET = 32

text = [
"...",
  "", // 1. CUTSCENE_SLIME
  "In this world. People are so obsess with this creature that called 'slime'.",
  "They even have a researcher to this silly creature.",
  "But... There is one problem.",
  "They know how 'slime genetic' works. But they don't know how to predict them.",
  "And you are the only one who can predict them accurately.",
  "Becuase you have special power to see their genotype with naked eyes.",
  "", // 2. SHOW_SCIENTIST
  "Hey! You!",
  "I am a slime researcher.",
  "Heard you are the one with special ability?",
  "To predict most the accurate 'slime genetic'.",
  "So how a about we just strat testing?",
  "So starting from the first Mendelian law, 'Law of Segregation'.",
  "Every individual possesses two alleles for any particular trait. During gametogenesis.",
  "These two alleles separate, ensuring that each gamete receives only one allele.",
  "", // 5. START_TUTORIAL
  "", // 7. SHOW_SCIENTIST
  "Hey! you finished the first tutorial. That's so cool!",
  "Now let's get more complicated...",
  "Second law, 'Law of Independent Assortment'.",
  "Genes for different traits are inherited independently of one another.",
  "This means the allele a gamete receives for one gene does not influence the allele received for another gene.",
  "", //9. TUT_BREAK
  "", //11. SHOW_SCI
  "Oh hey you done tutorial!",
  "That's the most accurate prediction I ever seen!",
  "Now let's see if you can help this slime garden owner.", 

]
enum DIALOG_STATE {
  DIALOG,
  CUTSCENE_SLIME,
  SHOW_SCIENTIST,
  START_TUTORIAL,
  TUTORIAL_BREAK_END,
}
cutscene_order = [
  DIALOG_STATE.CUTSCENE_SLIME, //1
  DIALOG_STATE.SHOW_SCIENTIST, //2
  DIALOG_STATE.START_TUTORIAL, //5
  DIALOG_STATE.SHOW_SCIENTIST, //7
  DIALOG_STATE.TUTORIAL_BREAK_END, //9
  DIALOG_STATE.SHOW_SCIENTIST, //11
]

tutorial_sprite = noone
presentation_sprite = noone
if(array_length(cutscene_order) != array_length(array_filter(text,function(val) {return val==""}))) {
  throw "CUTSCENE DOESN'T MATCH"
}
text_length = array_map(text, function(val) {return string_length(val)})
page_number = array_length(text)
draw_char = 0;
text_spd = 0.5;


