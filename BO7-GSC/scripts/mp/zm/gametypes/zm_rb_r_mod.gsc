/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb_r_mod.gsc
***************************************************/

#using script_44cd18225e55c2ac;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_rb_r_mod;

function private autoexec __init__system__() {
  system::register(#"zm_rb_r_mod", undefined, &pre_main, &post_main);
}

function main() {
  if(!function_109e5c01373712b()) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    zm_rb_survival::main();
    level callback::add("on_round_start", &function_78a05ca7518e025f);
    level callback::add("on_round_end", &function_d96aed2dfc1b1f2c);
    return;
  }

  if(game_utility::getgametype() == "zm_rb_rh_mod") {
    zm_rb::main();
    level.var_6a45d9ce4d5f5e82 = % "hash_4892c7f3a800e1e8";
    level thread function_4837daacea8f211f();
    level.var_8a98c33a6b47db4a = 1;
    level.var_d73c5ded92f4f4bd = 1;
    level.var_6891dd100da9df37 = 1;
    return;
  }

  zm_rb::main();
}

function private function_4837daacea8f211f() {
  utility::flag_wait_or_timeout("zm_rb_rh_mod_initialized", 10);
  utility::callsharedfunc(#"zm_rb_rh_mod", #"main");
}

function private pre_main() {
  if(!function_109e5c01373712b()) {
    return;
  }

  level.var_8a98c33a6b47db4a = 1;

  iprintlnbold("<dev string:x24>");
}

function private post_main() {
  if(!function_109e5c01373712b()) {
    return;
  }

  level.var_2d25ada27bbb5f35 = 1;
  level.var_f5062c36d13e920c = 1;
  params = {
    #var_557b1d29216f692b: "sat_pi_alcor_mp", #var_644fda991390292f: "sat_me_knife_mp", #var_72affc6ad387826d: "sat_frag_grenade_zm"};
  level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_d6ffe8bb178fbd1f", params);

  if(utility::issharedfuncdefined(#"hash_b40a9d0e3ded2b0f", #"hash_be373f55195dc70a")) {
    level utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_be373f55195dc70a");
  }

  level callback::add(#"player_connect", &on_player_connect);

  iprintlnbold("<dev string:x3a>");
}

function function_dca20960f17b024e(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem") || getdvarint(@ "hash_10e5dff9b7dd9ddb", 0);
}

function function_c01042c7810d30a5(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem", 0);
}

function function_e650e7b9546885a8(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem", 1);
}

function function_a607582307100c98(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem", 2);
}

function function_9dfb7a015141021e(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem", 3);
}

function function_6ea91dc0353e88b8(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedRModItem", 4);
}

function function_887f2f1c4ea09d91(player) {
  return player getplayerdata(level.loadoutsgroup, "equippedMRPMode") || getdvarint(@ "hash_7f3a78389cf0b692", 0);
}

function private function_109e5c01373712b() {
  return game_utility::function_d68874417f3eea5c();
}

function private on_player_connect(params) {
  if(!level.var_28359899eb71db4b) {
    level.var_28359899eb71db4b = gettime();
    logstring("[R_MOD] Starting player unlock validation at timestamp: " + gettime() + "ms");
  }

  var_852621c77d569e4f = getdvarint(@ "hash_f0d872030e10bf53", 10000);
  var_775aa5568f796f35 = abs(gettime() - level.var_28359899eb71db4b) <= var_852621c77d569e4f;

  if(level.onlinegame && var_775aa5568f796f35) {
    level.var_a2a101c72300bd85 = 0;
    map_name = game_utility::getmapname();

    if(function_c01042c7810d30a5(self) && map_name && issubstr(map_name, "firefly")) {
      level.var_df10a374e4c21ceb = 1;
      level.var_a2a101c72300bd85 = 1;
      logstring("[R_MOD] Player: " + self.name + " has unlocked Relic Easter Eggs In FireFly!");
    }

    if(function_e650e7b9546885a8(self) && map_name && issubstr(map_name, "ruby")) {
      level.var_f504cb20a9eeb54c = 1;
      level.var_a2a101c72300bd85 = 1;
      logstring("[R_MOD] Player: " + self.name + " has unlocked Relic Easter Eggs In Ruby!");
    }

    if(function_a607582307100c98(self) && map_name && issubstr(map_name, "mantis")) {
      level.var_49d838013a096e6c = 1;
      level.var_a2a101c72300bd85 = 1;
      logstring("[R_MOD] Player: " + self.name + " has unlocked Relic Easter Eggs In Mantis!");
    }

    if(function_9dfb7a015141021e(self) && map_name && issubstr(map_name, "locust")) {
      level.var_bffa8890dbd9dca = 1;
      level.var_a2a101c72300bd85 = 1;
      logstring("[R_MOD] Player: " + self.name + " has unlocked Relic Easter Eggs in Locust!");
    }

    if(function_6ea91dc0353e88b8(self) && map_name && issubstr(map_name, "hornet")) {
      level.var_75e4ad2e594a0834 = 1;
      level.var_a2a101c72300bd85 = 1;
      logstring("[R_MOD] Player: " + self.name + " has unlocked Relic Easter Eggs in Hornet!");
    }

    if(self isfireteamleader() && game_utility::getgametype() == "zm_rb_rh_mod") {
      if(!function_887f2f1c4ea09d91(self)) {
        level thread namespace_2c0a06b7d96890b6::forceend(game["end_reason"]["mpm_mode_validation_failed"]);
      }
    }

    if(level.var_a2a101c72300bd85) {
      level utility::flag_set("cursed_mode_validation_set");
    }
  }

  self setclientomnvar("ui_show_tac_map", 0);
}

function function_2d620be90b9d8657() {
  level.var_b09e3df97cc74c31 = spawnscriptable(%"zm_relic_t_unlock", level.var_d55f004bd25138f1.origin, level.var_d55f004bd25138f1.angles);
  level.var_b09e3df97cc74c31 thread function_a4d5580b706de841(5);
  waitframe();
  level.var_8356a5d264d42cdc = zm_quest::function_91f9590e98d57ff6(level.var_b09e3df97cc74c31.origin, &function_a2ee27e4c3d4fee1, &function_22045593d3073b9d, "small");

  foreach(player in level.players) {
    if(isDefined(level.var_b09e3df97cc74c31) && !player function_f0b243c1a9acc44d()) {
      level.var_8356a5d264d42cdc enablescriptableplayeruse(player);
      continue;
    }

    level.var_8356a5d264d42cdc disablescriptableplayeruse(player);
  }
}

function function_22045593d3073b9d(interact, player) {
  return {
    #icon: "sat_ui_icon_gamemode_zm_r_mod_sm", #buttoncallout: &"zm_sat_firefly/firefly_r_mod_unlock", #description: &"zm_sat_firefly/r_mod_desc", #title: &"zm_sat_firefly/r_m_title", #string: &"zm_sat_firefly/firefly_r_mod_unlock", #type: "HINT_BUTTON"};
}

function private function_a2ee27e4c3d4fee1(player) {
  level.var_8356a5d264d42cdc freescriptable();
  level.var_b09e3df97cc74c31 setscriptablepartstate("material", "off");
  level.var_b09e3df97cc74c31 setscriptablepartstate("vfx", "off");

  if(!level.var_23850f4ef56baf27) {
    return;
  }

  foreach(player in level.players) {
    player playsoundtoplayer("evt_ee_unlock_relic_stinger", player);
    player setplayerdata(level.var_6f9b00680ed002d8, "zombieRMod", level.var_23850f4ef56baf27, 1);
  }

  params = spawnStruct();
  params.timestamp = gettime();
  params.questname = level.var_9881b011f1094b24;
  params.var_be82617e5e8087bd = level.players;
  level callback::callback("zm_sq_quest_complete", params);
  wait 5;
  level.var_b09e3df97cc74c31 freescriptable();
}

function function_f0b243c1a9acc44d() {
  if(!level.var_23850f4ef56baf27) {
    return;
  }

  if(isPlayer(self)) {
    if(self getplayerdata(level.var_6f9b00680ed002d8, "zombieRMod", level.var_23850f4ef56baf27)) {
      return 1;
    }
  }

  return 0;
}

function private function_a4d5580b706de841(bobspeed) {
  self endon(#"death");
  level endon(#"game_ended");
  var_a67f45dfcd97ffdc = utility::spawn_model("tag_origin", self.origin, self.angles);
  utility::scriptable_setparententity(var_a67f45dfcd97ffdc);
  var_a67f45dfcd97ffdc thread function_3234c508cb3a52b();
  var_a67f45dfcd97ffdc movez(3, 0.1);
  var_a67f45dfcd97ffdc waittill(#"movedone");
  move_dir = 1;
  var_fa4972d870c3e4ba = bobspeed * 0.25;

  while(isDefined(self)) {
    var_a67f45dfcd97ffdc movez(5 * move_dir, bobspeed, var_fa4972d870c3e4ba, var_fa4972d870c3e4ba);
    var_a67f45dfcd97ffdc waittill(#"movedone");
    move_dir *= -1;
  }
}

function private function_3234c508cb3a52b() {
  level endon(#"game_ended");
  self endon(#"death");

  while(isDefined(self.linkedchildren[0])) {
    waitframe();
  }

  if(self) {
    self delete();
  }
}

function private function_78a05ca7518e025f(params) {
  if(utility::callsharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5") && params.roundnumber >= 100) {
    level.var_feea89643359c08a = 1;
  }
}

function private function_d96aed2dfc1b1f2c(params) {
  if(params.roundnumber >= 100 && !level.var_feea89643359c08a) {
    switch (level.var_7b4a8d359bf67f40) {
      case 1:
        break;
      case 2:
        break;
      case 3:
        break;
    }
  }
}