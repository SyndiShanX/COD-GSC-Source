/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7e0fd3e96253e8b2.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\hud_util;

#namespace namespace_8011570415f5a340;

function private autoexec __init__system__() {
  system::register(#"hash_4bdf0074c59183de", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("WZ_CONTRACT_IRONCLAD_TEST_PHASE", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TEST_PHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TEST_PHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TEST_PHASE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TEST_PHASE", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  hud_util::showsplashtoteam(activity_instance.team, "elite_ironclad_console_start", undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  [var_74d1faa5967adeab] = activity_instance.playerparticipants;
  spawnorigin = var_74d1faa5967adeab.origin + anglesToForward(var_74d1faa5967adeab.angles) * 500 + (0, 0, 10);
  spawnangles = var_74d1faa5967adeab.angles + (0, 90, 0);
  computer = spawn("script_model", spawnorigin);
  computer.angles = spawnangles;
  computer setModel("t10_electronics_keycard_console_01");
  interaction::register_interact(computer, 60, &function_ae767d7ac0111355, &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_CONSOLE_HINT");
  computer setCursorHint("HINT_BUTTON");
  computer sethinticon("ui_map_icon_elite_crown");
  computer sethinttag("tag_light_blue");
  computer.activity = activity_instance;
}

function function_ae767d7ac0111355(player) {
  computer = self;
  player thread function_3ad7bf3150980aa8();
  computer makeunusable();
  wait 2;
  activity_instance_common::endactivity(computer.activity, 1);
}

function function_3ad7bf3150980aa8() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  weapobj = makeweapon("iw8_ges_plyr_loot_pickup");
  self giveandfireoffhand(weapobj);
  wait 1.17;

  if(self hasweapon(weapobj)) {
    self takeweapon(weapobj);
  }
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}