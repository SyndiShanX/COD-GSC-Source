/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74fde225cfcd4c0b.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using script_1b934ce5a518748;
#using script_2bc77267b8616bd7;
#using script_31af9060592e982c;
#using scripts\common\ai\aitypes\shared\zombie\zombie_wander.gsc;
#using script_6b56d7e66ae770bc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;

#namespace namespace_8b7490de1145321e;

function private function_ef1baed3c21a54e0() {
  namespace_5d8c8e7c63b470d5::function_54867ff0ab30fc90();
  namespace_c0f9e550c4119589::function_6730a542a916ec66();

  function_6bc66f79b9b71962();
}

function function_c2c68cdfecacff49(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_ef1baed3c21a54e0);
  thread namespace_a50d654301397324::wander_listener();
  callback::add("on_ai_init", &on_ai_init);
  namespace_4971355493d96d89::function_1adf760b26931d8a();
  namespace_4b1486fcece7bdc2::function_3094f70cd18ac6fd();
  namespace_c0f9e550c4119589::function_5daa33716317b8e0();
  utility::ent_flag_set("zombie_asm_init_finished");
}

function private on_ai_init(params) {
  zombie_utils::function_a8ce00e0448cb6f0("walk", "aitype_default", 0);
  callback::remove("on_ai_init", &on_ai_init);
}

function private function_6bc66f79b9b71962() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_77df7fe7dd273e10();
}

# /