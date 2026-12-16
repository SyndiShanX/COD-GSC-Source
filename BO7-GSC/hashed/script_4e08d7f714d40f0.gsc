/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e08d7f714d40f0.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_2f69c693611de606;

function function_a27e17544ac7654a(var_3078f4ad8b524dff, activity_name, var_821919e6ee7e1a51) {
  level.current_activity_name = activity_name;
  var_751e8dda85292b5e = function_689b29a451b96e59(var_3078f4ad8b524dff);
  var_15e05fb26c5838a1 = {
    #var_821919e6ee7e1a51: var_821919e6ee7e1a51, #activity_name: activity_name
  };
  var_751e8dda85292b5e.var_e82bee2dc78e8125[var_751e8dda85292b5e.var_e82bee2dc78e8125.size] = var_15e05fb26c5838a1;

  if(!level.var_ddccc36eb7e41187) {
    level.var_ddccc36eb7e41187 = [];
  }

  level.var_ddccc36eb7e41187[activity_name] = var_751e8dda85292b5e;
  activity_common::registeractivitytype(activity_name, &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e(activity_name, 0, &function_cc639389895787f3);
  activity_common::function_944074f3079c1d4e(activity_name, 1, &function_477932e3884ea1fd);
  activity_common::function_944074f3079c1d4e(activity_name, 3, &function_e0acead71e2cf338);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_d6625fe4f7d237ed, activity_name);
}

function function_13cff85d193f6c27(var_3078f4ad8b524dff, var_e04dcc5811a25d64) {
  var_751e8dda85292b5e = function_689b29a451b96e59(var_3078f4ad8b524dff);
  var_751e8dda85292b5e.var_e04dcc5811a25d64 = var_e04dcc5811a25d64;
}

function function_159af14427677b6c(var_3078f4ad8b524dff, var_9d22c31f528069c1) {
  var_751e8dda85292b5e = function_689b29a451b96e59(var_3078f4ad8b524dff);
  var_751e8dda85292b5e.var_9d22c31f528069c1 = var_9d22c31f528069c1;
}

function function_2f991abf23ddce4c(var_3078f4ad8b524dff, var_20f9d0e182007ea2) {
  var_751e8dda85292b5e = function_689b29a451b96e59(var_3078f4ad8b524dff);
  var_751e8dda85292b5e.var_20f9d0e182007ea2 = var_20f9d0e182007ea2;
}

function private function_689b29a451b96e59(var_3078f4ad8b524dff) {
  if(!level.var_486e367d92ce19aa[var_3078f4ad8b524dff]) {
    level.var_486e367d92ce19aa[var_3078f4ad8b524dff] = {
      #var_6c59fa92d86867dd: 0, #var_bd384718a90a3ba2: 0, #var_e82bee2dc78e8125: []
    };
  }

  return level.var_486e367d92ce19aa[var_3078f4ad8b524dff];
}

function private function_faa10ab8de2df757(activity_type) {
  return level.var_ddccc36eb7e41187[activity_type];
}

function private function_477932e3884ea1fd() {
  activity_instance = self;
  level.activity_instance = activity_instance;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_751e8dda85292b5e = function_faa10ab8de2df757(activity_instance.type);

  if(!var_751e8dda85292b5e.var_bd384718a90a3ba2) {
    if(var_751e8dda85292b5e.var_e04dcc5811a25d64) {
      self[[var_751e8dda85292b5e.var_e04dcc5811a25d64]]();
    }

    var_751e8dda85292b5e.var_bd384718a90a3ba2 = 1;
  }

  [var_f47c0b593918ddb3, var_a9af4a7b565f4719] = function_97597aa01c2a5d6c(var_751e8dda85292b5e, activity_instance);
  function_345bf2955930627c(var_f47c0b593918ddb3, activity_instance);

  if(var_a9af4a7b565f4719 && var_751e8dda85292b5e.var_9d22c31f528069c1) {
    self[[var_751e8dda85292b5e.var_9d22c31f528069c1]]();
  }

  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_2ef9c8b4ca46aad3(activity_instance, var_821919e6ee7e1a51) {
  for(var_5051585ca3ef1508 = 0; var_5051585ca3ef1508 < var_821919e6ee7e1a51.size; var_5051585ca3ef1508++) {
    var_b63b359caa131deb = var_821919e6ee7e1a51[var_5051585ca3ef1508];

    if(var_b63b359caa131deb.result) {
      activity_instance[[var_b63b359caa131deb.result]]();
    }
  }
}

function private function_97597aa01c2a5d6c(var_751e8dda85292b5e, activity_instance) {
  var_f47c0b593918ddb3 = undefined;
  var_a9af4a7b565f4719 = 0;

  for(activity_index = 0; activity_index < var_751e8dda85292b5e.var_e82bee2dc78e8125.size; activity_index++) {
    var_15e05fb26c5838a1 = var_751e8dda85292b5e.var_e82bee2dc78e8125[activity_index];
    var_a9af4a7b565f4719 = activity_index == var_751e8dda85292b5e.var_e82bee2dc78e8125.size - 1;

    if(var_15e05fb26c5838a1.activity_name == activity_instance.type) {
      var_f47c0b593918ddb3 = var_15e05fb26c5838a1.var_821919e6ee7e1a51;
      break;
    }

    if(!var_751e8dda85292b5e.var_6c59fa92d86867dd) {
      function_2ef9c8b4ca46aad3(activity_instance, var_15e05fb26c5838a1.var_821919e6ee7e1a51);
    }
  }

  var_751e8dda85292b5e.var_6c59fa92d86867dd = 1;
  return [var_f47c0b593918ddb3, var_a9af4a7b565f4719];
}

function private function_345bf2955930627c(var_f47c0b593918ddb3, activity_instance) {
  for(var_5051585ca3ef1508 = 0; var_5051585ca3ef1508 < var_f47c0b593918ddb3.size; var_5051585ca3ef1508++) {
    var_b63b359caa131deb = var_f47c0b593918ddb3[var_5051585ca3ef1508];

    if(var_b63b359caa131deb.var_de54801bc657ab2c) {
      activity_instance[[var_b63b359caa131deb.var_de54801bc657ab2c]]();
    }

    if(var_b63b359caa131deb.result) {
      activity_instance[[var_b63b359caa131deb.result]]();
    }
  }
}

function private function_cc639389895787f3() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private function_e0acead71e2cf338() {}

function private function_d6625fe4f7d237ed(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread player_setup(player);
  }
}

function private player_setup(player) {
  activity_instance = self;
  var_751e8dda85292b5e = function_faa10ab8de2df757(activity_instance.type);

  if(var_751e8dda85292b5e.var_20f9d0e182007ea2) {
    activity_instance[[var_751e8dda85292b5e.var_20f9d0e182007ea2]](player);
  }

  utility::callsharedfunc(#"gametype", #"hash_b64530c1428fda8", player);
}