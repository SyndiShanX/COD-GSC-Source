/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3d06bf836a0c116e.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\puzzles\signal_detected.gsc;
#using script_2a9058c1321cd25d;
#using script_53c2c322b3861114;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\equipment\at_mine;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\activities\ob_activity_vo_utility;
#using scripts\ob\ob_soldier_util;

#namespace namespace_bf444f508c8231f2;

function private autoexec __init__system__() {
  system::register(#"hash_ecfc1ced063c8eb1", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_SIGNAL", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("REV_OB_SIGNAL", 0, &function_592ba9290bcddc18);
  activity_common::function_944074f3079c1d4e("REV_OB_SIGNAL", 1, &function_ec41095388515f98);
  activity_common::function_944074f3079c1d4e("REV_OB_SIGNAL", 2, &function_cb605d9a05eb6e85);
  activity_common::function_944074f3079c1d4e("REV_OB_SIGNAL", 3, &function_2ab972e13abd74e7);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_47eeb61a03b2267a, "REV_OB_SIGNAL");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_2c0d051ee761a022, "REV_OB_SIGNAL");
}

function function_592ba9290bcddc18() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_dc124b38c1275240 = activity_instance.var_91c91f4a631c481d.var_27ba0f662855e60c;
  self.ambushradius = activity_instance.var_91c91f4a631c481d.ambushradius;
  self.ambushchance = activity_instance.var_91c91f4a631c481d.ambushchance;
  self.minechance = activity_instance.var_91c91f4a631c481d.minechance;
  self.botchance = activity_instance.var_91c91f4a631c481d.botchance;
  var_c4a06f4179c15fc3 = utility::getent_or_struct_array(self.varianttag + "_object", "targetname");
  self.mines = [];
  self.var_c2a0048294c6d4e1 = [];
  self.var_3e61b4503cf954cd = [];
  self.var_5c69f913c66dbf0a = [];
  self.var_22ee17551f2d53f0 = [];
  self.var_aafa307d638c5c84 = 0;

  foreach(struct in var_c4a06f4179c15fc3) {
    switch (struct.script_noteworthy) {
      case #"hash_897efa1e1a715859":
        self.var_7b00a80cb52806b8 = struct;
        break;
      case #"hash_bfabb834c595ff16":
        self.var_c2a0048294c6d4e1[self.var_c2a0048294c6d4e1.size] = struct;
        break;
      case #"hash_74b110c460d7c809":
        self.var_3e61b4503cf954cd[self.var_3e61b4503cf954cd.size] = struct;
        break;
      case #"hash_857d06b3cdc5796a":
        struct.activity_instance = self;
        self.var_89dbc1c81b2e1ebd = struct;
        break;
      case #"hash_61aebea857c4c90d":
        self.var_22ee17551f2d53f0[self.var_22ee17551f2d53f0.size] = struct;
        break;
    }
  }

  if(self.var_7b00a80cb52806b8) {
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_7b00a80cb52806b8);
  } else {
    self.difficulty_region = "difficulty_easy";
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_ec41095388515f98() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_participation::function_a45fd1c5cc774007(self);
  function_d7d6df87c5df7708();
  thread spawn_bots();

  if(utility::percent_chance(self.minechance) || getdvarint(@ "hash_453c67d10bd1ecbc", 0) == 1) {
    var_b564d06c6abe9c09 = namespace_20068dc888f24d36::function_d12ca4c58fe5faf0();
    thread function_d52b869b4b094f1d(var_b564d06c6abe9c09);
  }

  if(utility::percent_chance(self.botchance) || getdvarint(@ "hash_6ff9ef129bd81ab5", 0) == 1) {
    self.var_89dbc1c81b2e1ebd thread function_f35708d65598498f();
  }
}

function function_d7d6df87c5df7708() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_4f73c055e82f6650 = spawnscriptable("sat_ob_loot_cache", self.var_7b00a80cb52806b8.origin, self.var_7b00a80cb52806b8.angles);
  var_4f73c055e82f6650 setscriptablepartstate("body", #"hash_5c4ff74d9cab10b");
  var_8ecfcc016840d7d6 = 3;
  var_a36a123d827025e1 = "ob_sat_items_activity_roadside_assistance_tier_1";
  common_cache::fillcontentsfromlist(var_4f73c055e82f6650, var_a36a123d827025e1, var_8ecfcc016840d7d6);
  var_4f73c055e82f6650.activity_instance = self;
  var_4f73c055e82f6650.var_6e39895e14c70e34 = &function_ed4af28bdf234e5a;
  ent = spawn("script_model", self.var_7b00a80cb52806b8.origin);
  trigger = getnoentvolumearray(self.var_7b00a80cb52806b8.target, #targetname)[0];
  assert(isDefined(trigger), "<dev string:x24>" + "<dev string:x4c>");
  self.radio_data = {
    #var_836592ea605f628: "uin_sat_radio_puzzle_static_lp", #paramname: "signal", #var_ad70c81d92acf52a: 0, #y_pos: 80, #x_pos: 0, #entitynum: ent getentitynumber(), #entity: ent, #registered_players: [], #volume: trigger
  };
  trigger.radio_data = self.radio_data;
  trigger childthread signal_detected::function_8a1ab9c1bb59bbd3();
  trigger thread function_c18b8849bc4409c0(activity_instance);
  return var_4f73c055e82f6650;
}

function function_c18b8849bc4409c0(activity_instance) {
  level endon(#"game_ended");
  self endon(#"death");
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    self waittill(#"trigger", enteringentity);

    if(!isDefined(enteringentity)) {
      continue;
    }

    if(self.var_dc7f729fa4fc4489) {
      continue;
    }

    if(isPlayer(enteringentity)) {
      if(!activity_participation::function_e7fc1202ac164928(activity_instance, enteringentity)) {
        activity_participation::function_bc67362dace4370c(activity_instance, enteringentity);
        namespace_e81a4357e5094976::function_3a48100939e009e9(activity_instance, "signal_brief");
      }
    }

    wait 0.5;
  }
}

function function_ed4af28bdf234e5a(instance, player) {
  activity_instance = instance.activity_instance;
  function_ba2dcb594e62fac1(activity_instance);

  if(isDefined(activity_instance) && activity_instance_common::getactivitystate(activity_instance) == "Active") {
    namespace_e81a4357e5094976::function_3a48100939e009e9(activity_instance, "signal_success");
    activity_instance_common::endactivity(activity_instance, 1);
  }
}

function function_d52b869b4b094f1d(owner) {
  foreach(struct in self.var_c2a0048294c6d4e1) {
    mine = namespace_b5d6686c7416637::function_9e645c16d9c070a7(struct.origin, undefined, owner, undefined, struct.angles, 1);

    if(getdvarint(@ "hash_d670f137f06e577f", 0)) {
      namespace_10644456bd81b45c::function_4d956586279ad989(mine);
    }

    self.mines[self.mines.size] = mine;
  }
}

function private spawn_bots() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  foreach(struct in self.var_22ee17551f2d53f0) {
    struct.activity_instance = self;
    struct scene::init();
    bot = struct scene::get_entity(0);

    if(isDefined(bot)) {
      struct thread scene::play(undefined, "idle");
      bot childthread function_dd80541d95cac407();
    }
  }
}

function private function_dd80541d95cac407() {
  spawn_struct = self.sceneobjectdata.sceneroot;
  self.activity_instance = spawn_struct.activity_instance;
  self.team = "team_hundred_ninety";
  self.var_24954f14e27b448d = 0;
  self.ignoreme = 1;
  self.ignoreall = 1;
  self disableaimassist();
  self.activity_instance waittill(#"activate");
  var_d2dea1eb5c269d79 = randomfloatrange(0.1, 0.9);
  wait var_d2dea1eb5c269d79;
  var_89a4846379f89d21 = randomintrange(1, 4);
  spawn_struct thread scene::play(undefined, "exit_0" + var_89a4846379f89d21);
  wait 1.6;
  self.ignoreme = 0;
  self.ignoreall = 0;
  self.var_24954f14e27b448d = 1;
  self enableaimassist();
}

function function_f35708d65598498f() {
  level endon(#"game_ended");
  self endon(#"death");
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");

  while(true) {
    self waittill(#"trigger", enteringentity);

    if(!isDefined(enteringentity)) {
      continue;
    }

    if(self.var_dc7f729fa4fc4489) {
      continue;
    }

    if(isPlayer(enteringentity)) {
      if(!self.activity_instance.var_aafa307d638c5c84) {
        self.activity_instance.var_aafa307d638c5c84 = 1;
        self.activity_instance notify(#"activate");
        self.activity_instance namespace_e81a4357e5094976::function_3a48100939e009e9(self.activity_instance, "signal_ambush");
        break;
      }
    }
  }
}

function function_96dd8af1e8f23b63(enteringentity) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_9573911a6f37ae5d = utility::array_random(self.var_dc124b38c1275240);
  encounter_name = "ai_encounter:" + var_9573911a6f37ae5d.encounter;
  var_96e0de3462247537 = function_47c86977a18df38b(self.var_3e61b4503cf954cd, enteringentity.origin);
  self.request_id = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, var_96e0de3462247537.origin, 0, 1, 0, 1, 2);
  namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.request_id, &finished_spawning, activity_instance);
  self.enemies = [];
}

function finished_spawning(requestid, activity_instance) {
  var_41f9287c4987add7 = function_9b649316adcccbaa(requestid);
  activity_instance.enemies = var_41f9287c4987add7.ai;
}

function private function_ba2dcb594e62fac1(activity_instance) {
  if(isDefined(activity_instance.radio_data)) {
    if(isDefined(activity_instance.radio_data.volume)) {
      activity_instance.radio_data.volume notify(#"exit");
      activity_instance.radio_data.volume.radio_data = undefined;
      activity_instance.radio_data.volume = undefined;
    }

    foreach(player in level.players) {
      if(player.radio_signal.active_entity == activity_instance.radio_data.entitynum) {
        player signal_detected::function_3e1bbc677e7c0c3d();
      }
    }

    activity_instance.radio_data = undefined;
  }
}

function private function_3e61f895827b6ca() {
  foreach(mine in self.mines) {
    if(isDefined(mine)) {
      mine thread at_mine::at_mine_destroy();
    }
  }
}

function private function_7092dcd78054e094() {
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();

  if(isDefined(self.var_671b55344bb0546d)) {
    function_b43716082f77e5e5(self.var_671b55344bb0546d);
  }

  function_3e61f895827b6ca();
}

function function_cb605d9a05eb6e85(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_2ab972e13abd74e7() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4() {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function function_47eeb61a03b2267a(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  ob_activity_definition_utils::function_f23bdcfc447427ae(player_list, 0, 1);
}

function function_2c0d051ee761a022(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}