/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e5b5344a4b82e68.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_21f6168ac622f17e;
#using script_2399696a9d953451;
#using script_2aa4ba3c6860c9;
#using script_3baaedef64f29ab7;
#using script_5fe72c07c7c7fc91;
#using script_636bd827a012af12;
#using script_66878054d141dbc0;
#using script_7b1e082b2533e255;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\gametypes\ob_gametype_story_mission;

#namespace namespace_663317432f7e4e4b;

function private autoexec __init__system__() {
  system::register(#"hash_5f0aaa43a407713e", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_GEMINI_CABIN_WILDERNESS";
  activity_common::registeractivitytype("OB_GEMINI_CABIN_WILDERNESS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_WILDERNESS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_WILDERNESS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_GEMINI_CABIN_WILDERNESS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_GEMINI_CABIN_WILDERNESS");
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance function_25fc41f3b52bd3e3();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  activity_instance function_31fd46a147129274();
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function player_joined_activity(var_8fb6571535ac1544) {
  activity_instance = self;
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  foreach(player in player_list) {
    activity_instance thread function_59fdc9b6647388da(player);
  }
}

function function_4022db360dfbbb46() {}

function function_25fc41f3b52bd3e3() {
  activity_instance = self;
  namespace_3e6626bdf8d0fbba::function_dfcbf5f9b3b2e6a0();
}

function function_31fd46a147129274() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended");
  level.var_d53163b0ef2a4488 = 1;
  level utility::flag_clear("FLAG_CABIN_WILDERNESS_CABIN_APPROACHED_1");
  level utility::flag_clear("FLAG_CABIN_WILDERNESS_CABIN_APPROACHED_2");
  level utility::flag_clear("FLAG_CABIN_WILDERNESS_CABIN_APPROACHED_4");
  activity_instance childthread function_ffd1a9d21c7096a7();
  activity_instance childthread namespace_e4f4a2557fbf8285::function_815ede11868205();
  level thread namespace_3e6626bdf8d0fbba::function_178de2439c77b626();
  activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
  activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);

  if(!level.is_squad_size_small) {
    activity_instance thread ob_story_mission_utils::function_958a0d193f39ddaa("s_cabin_pickups_equipment_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1, undefined, 0.5, 1);
    activity_instance thread ob_story_mission_utils::function_74568e1a469e1eba("s_cabin_pickups_weapon_wilderness_large", "OB_GEMINI_CABIN_BARRAGE_COMPLETE", 1);
  }

  activity_instance thread namespace_60d9b3cbf41663fe::function_b4dbb2fd9f18d56f();
  activity_instance thread namespace_60d9b3cbf41663fe::function_ec29754525c1de62();
  activity_instance thread function_1e76c8520c9d8942();
  activity_instance thread namespace_59d718ab43872b7e::function_64d4548f43edbd35(0);
  activity_instance utility::flag_wait("OB_GEMINI_CABIN_WILDERNESS_COMPLETE");
}

function function_59fdc9b6647388da(player) {
  activity_instance = self;
  player thread function_7d4fd5871b105b22();
  player thread function_e8a64acf43fc6a2();

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {}
}

function function_e8a64acf43fc6a2() {
  player = self;
  level utility::flag_wait("scriptables_ready");
  scriptables = getentitylessscriptablearray("gemini_jailbreak", #script_noteworthy);

  if(scriptables.size > 0 && isDefined(scriptables[0].origin)) {
    player utility::player_prestream_camera_wait(scriptables[0].origin);
  }
}

function function_7d4fd5871b105b22() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  player_utility::function_99d180c3f0ca93b8(self, "player_soundveil_shake_reduced_mp", 2);
  var_1d38d06d1b0dc98 = 2;
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  earthquake(0.1, 3, self.origin, 512);
  namespace_3e6626bdf8d0fbba::function_1cdd28af12b71f9c(15, 0);
  pbgpostfxbundlestart(self, %"sat_cradle_ambient_stage_flash");
  wait 0.1;
  level thread namespace_a350a26c6d662a6a::function_9ac30cec520d32b6("medium", 4.5, undefined, [self]);
  wait 1.5;
  thread namespace_3e6626bdf8d0fbba::function_5b4fdb83fe3bc736(6);
  var_1d38d06d1b0dc98 = 1;
  emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  wait 3;
  player_utility::function_c14762bb6e0b4edb(self);
  emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
  waitframe();
  emp_debuff::clear_emp_scramble();
}

function function_5b993500f9d015c3() {}

function function_1e76c8520c9d8942() {
  activity_instance = self;
  level endon(#"game_ended", #"OB_GEMINI_CABIN_WILDERNESS_COMPLETE");
  activity_instance childthread function_68eda58be007dc79();
  level utility::flag_wait("flag_cabin_wilderness_players_entered_cabin");
  utility::flag_set("OB_GEMINI_CABIN_WILDERNESS_COMPLETE");
}

function private function_68eda58be007dc79() {
  activity_instance = self;
  activity_instance endon(#"activity_ended", #"instance_destroyed");
  level endon(#"game_ended", #"OB_GEMINI_CABIN_BARRAGE_COMPLETE");
  trig = getnoentvolumearray("cabin_interior_trigger", #targetname)[0];

  while(true) {
    a_players = ob_story_mission_utils::function_5d03384bb6625b2e();
    var_1852ba9fa0ffcf45 = [];

    foreach(player in a_players) {
      if(!isalive(player)) {
        waitframe();
        continue;
      }

      if(player istouching(trig)) {
        if(!player utility::ent_flag_exist("flag_cabin_player_inside") || !player utility::ent_flag("flag_cabin_player_inside")) {
          player utility::ent_flag_set("flag_cabin_player_inside");
        }

        var_1852ba9fa0ffcf45 = arraycombineunique(var_1852ba9fa0ffcf45, [player]);
      } else if(player utility::ent_flag_exist("flag_cabin_player_inside") && player utility::ent_flag("flag_cabin_player_inside")) {
        player utility::ent_flag_clear("flag_cabin_player_inside");
      }

      waitframe();
    }

    if(var_1852ba9fa0ffcf45.size > 0 && !level utility::flag("flag_cabin_wilderness_players_entered_cabin")) {
      level utility::flag_set("flag_cabin_wilderness_players_entered_cabin");
    } else if(var_1852ba9fa0ffcf45.size == 0 && level utility::flag("flag_cabin_wilderness_players_entered_cabin")) {
      level utility::flag_clear("flag_cabin_wilderness_players_entered_cabin");
    }

    wait 0.5;
  }
}

function function_9f0d481c5c980756() {}

function private function_ffd1a9d21c7096a7() {
  activity_instance = self;
  ob_story_mission_utils::function_689502f655e7322f("OB_GEMINI_CABIN_WILDERNESS_APPROACH");
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 1, level.players);
  var_a6c2fcae9836fb87 = utility::getStruct("cabin_wilderness_obj_struct", "targetname");
  activity_instance.var_8acf37bb8e644fd0 = ob_story_mission_utils::function_ab06e28322870f4(var_a6c2fcae9836fb87.origin, var_a6c2fcae9836fb87.radius);
  level utility::flag_wait("flag_cabin_wilderness_players_entered_cabin");
  ob_story_mission_utils::function_352aa3aab98a0618(activity_instance.var_8acf37bb8e644fd0);
}