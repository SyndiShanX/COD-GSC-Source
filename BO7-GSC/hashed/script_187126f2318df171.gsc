/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_187126f2318df171.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2a9058c1321cd25d;
#using script_4d6ddd547bcd9399;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_23a5805143aa7eed;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_b138a39c197783b0", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_PROCESSING_DOORS";
  activity_common::registeractivitytype("OB_LIBRA_PROCESSING_DOORS", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_DOORS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_DOORS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_DOORS", 3, &function_d4acef179eb9f9b2);
}

function activity_setup() {
  level.request_ids = undefined;
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.additionalspawndata.var_df38c15053330cc6) {
    activity_instance start_func();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.current_activity = activity_instance;
  activity_instance main_func();
  activity_instance_common::endactivity(self, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_92a18d0f692a346b() {
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_PROCESSING_DOORS");
  ob_story_mission_utils::function_315d79883d962ba7(0, 2);
  utility::flag_wait_any("door_a_open", "door_b_open");
  ob_story_mission_utils::function_315d79883d962ba7(1, 2);
  utility::flag_wait_all("door_a_open", "door_b_open");
  ob_story_mission_utils::function_315d79883d962ba7(2, 2);
}

function function_7b253d2a921e4cbd() {}

function start_func() {
  level thread namespace_e9f211e55bd34cf6::function_2bc2cecd260a5613(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door");
  thread namespace_7a2ce45e3dff299a::function_430f1a03769e2382();
  thread namespace_7a2ce45e3dff299a::function_2bd21e5bfd850bd0();
  thread namespace_e9f211e55bd34cf6::function_7c6f64dfa8ae940c();
  thread namespace_eee6457f670d8545::function_2fd33a3b1faebfe0();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door", 1, 0, 1);
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("processing_fan", "roll", 2, "flag_boss_intro_regroup_countdown_finished", %"electronics_fan_box_lg_01_blade");
  level thread namespace_e9f211e55bd34cf6::function_9886d86be8c62744();
}

function main_func() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_92a18d0f692a346b();
  level thread namespace_e9f211e55bd34cf6::cooling_pool_hurt_trigger();
  sight_blocker = getEnt("sight_blocker", "targetname");

  if(isDefined(sight_blocker)) {
    sight_blocker notsolid();
  }

  function_b17cd469a5651621();
  namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("opening");
  activateworldevent("LGT_PROC_DESIGN");
  thread function_4902967fba6c12f4();
  function_398bc9ee922d91fd("BossPressure", 0);
  level thread namespace_275c1ca75ab16d5::function_fb418899097f8fb7();
  level.var_ac5a0d2d388edc75 = 0;
  level.var_fadd3c36418e8c7b = 0;
  level.var_487d13e59880a96a = 0;
  thread namespace_7a2ce45e3dff299a::function_c13c803d33601b7("hatch_door_a", "hatch_door_b");
  thread function_a29ddf5ec3f4510e("pool_door_interact_a", "door_a_activate", "hatch_door_a", "cancel_door_a", "door_a_open", "pool_door_interact_a_console");
  thread function_a29ddf5ec3f4510e("pool_door_interact_b", "door_b_activate", "hatch_door_b", "cancel_door_b", "door_b_open", "pool_door_interact_b_console");
  utility::flag_wait_any("door_a_activate", "door_b_activate");
  level utility::flag_set("started_doors");
  thread function_5a665a9674b8ed46();
  thread namespace_bb2bd5f5af696f59::function_de620d23de69ed33();
  utility::flag_wait_any("door_a_open", "door_b_open");
  wait 2;
  namespace_bb2bd5f5af696f59::function_9f88d9e836f44b6();
  utility::flag_wait_all("door_a_open", "door_b_open");
  level thread namespace_275c1ca75ab16d5::function_300975db3e742073();
  wait 2;
  namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("opening", 0);
  namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("opened", 0);
  namespace_bb2bd5f5af696f59::function_d35222fb65b74364();
}

function function_5a665a9674b8ed46() {
  utility::flag_wait_any_timeout(7, "door_a_activate", "door_b_activate");

  if(utility::flag("door_a_activate") || utility::flag("door_b_activate")) {
    wait randomfloatrange(2, 4);
  }

  thread function_800542f4a97236a();
  thread namespace_275c1ca75ab16d5::function_71b8a97ce2054d2d();
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave1", 1, 1, 1, 1);
  function_ef57f478f96b050c(requestid, 1);
  var_8bda1922db495b = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave1b_large_squad", 1, 1, 1, 1);
  function_ef57f478f96b050c(var_8bda1922db495b, 1);
  level thread namespace_275c1ca75ab16d5::function_e5927efd9f56b920();
  wait 15;
  function_42319057a16481e(requestid);
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave1b", 1, 1, 1, 1);
  function_ef57f478f96b050c(requestid, 1);
  utility::flag_wait_all("door_a_open", "door_b_open");
  function_42319057a16481e(requestid);
  function_42319057a16481e(var_8bda1922db495b);
}

function function_a29ddf5ec3f4510e(var_dc6a4b4b351da087, start_flag, doorname, var_d67f4e21ff0a661b, var_ce105577fef8df6b, var_291505cbb26a58d) {
  if(!isDefined(level.var_1f6deb184845f55b)) {
    level.var_1f6deb184845f55b = 0;
  }

  level.var_fadd3c36418e8c7b++;
  var_190f59357d8260f7 = getEnt(var_291505cbb26a58d, "targetname");
  level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, var_dc6a4b4b351da087, undefined, var_dc6a4b4b351da087 + "_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46(start_flag, var_dc6a4b4b351da087);
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f(var_dc6a4b4b351da087, start_flag, &"sat_ob_story_missions/interact_open");
  var_45186bee171d12fa = 30;
  time_left = var_45186bee171d12fa;
  door = getEnt(doorname, "targetname");
  var_992031a91e96ff12 = utility::getStruct(door.target, "targetname");
  door.moveto_pos = var_992031a91e96ff12.origin;
  utility::flag_wait(start_flag);
  level.var_fadd3c36418e8c7b--;
  level.var_487d13e59880a96a++;
  var_190f59357d8260f7 namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(var_190f59357d8260f7, "opening", "sat_libra_electronics_server_console_standing_01b");
  utility::delaythread(0.5, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "opening", 0);
  utility::delaythread(1, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "opened");

  if(level.var_487d13e59880a96a >= 4) {
    level notify(#"hash_366c2193e193e85b");
  }

  start_time = gettime();

  if(level.players.size > 1) {
    if(isDefined(door.time_left)) {
      time_left = door.time_left;
    } else {
      thread function_270156a17fd5469a(var_dc6a4b4b351da087, start_flag, doorname, var_d67f4e21ff0a661b, var_ce105577fef8df6b, var_190f59357d8260f7);
    }
  }

  level thread namespace_275c1ca75ab16d5::function_17b69484dae782e8(var_dc6a4b4b351da087, var_d67f4e21ff0a661b, var_ce105577fef8df6b, time_left, door);
  level.var_1f6deb184845f55b++;
  door moveTo(door.moveto_pos, time_left, 5, 5);
  utility::flag_wait_or_timeout(var_d67f4e21ff0a661b, time_left);
  level.var_1f6deb184845f55b--;

  if(!utility::flag(var_d67f4e21ff0a661b)) {
    utility::flag_set(var_ce105577fef8df6b);
    var_190f59357d8260f7 namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(var_190f59357d8260f7, "opened", "sat_libra_electronics_server_console_standing_01b");
    wait 0.1;

    if(!(utility::flag("door_a_open") && utility::flag("door_b_open"))) {
      namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("opened", 0);
      wait 0.1;
      namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("opening");
    }

    return;
  }

  door moveTo(door.origin, 0.1, 0, 0);
  cur_time = gettime();
  door.time_left = time_left - utility::function_6f5d2e1f1ff70482(cur_time - start_time);
}

function function_270156a17fd5469a(var_dc6a4b4b351da087, start_flag, doorname, var_d67f4e21ff0a661b, var_ce105577fef8df6b, var_190f59357d8260f7) {
  wait 15;
  level.var_ac5a0d2d388edc75++;
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(var_190f59357d8260f7, "closed", "sat_libra_electronics_server_console_standing_01b");
  thread function_157680e34901a68f();
  var_3cb389bfb5f5daf2 = utility::getStruct(var_dc6a4b4b351da087, "targetname");
  level thread namespace_275c1ca75ab16d5::function_88dfdf8869b920e9(var_dc6a4b4b351da087);
  utility::flag_set(var_d67f4e21ff0a661b);
  utility::flag_clear(start_flag);
  wait 1;
  utility::flag_clear(var_d67f4e21ff0a661b);
  thread function_a29ddf5ec3f4510e(var_dc6a4b4b351da087, start_flag, doorname, var_d67f4e21ff0a661b, var_ce105577fef8df6b, var_190f59357d8260f7.targetname);
}

function function_98265f64b9f253e0() {
  level.var_eb1cb96d31019392 = namespace_e9f211e55bd34cf6::function_d88668c78e363b87("hatch_door_a", "hatch_door_a_closed_pos");
  level.var_eb1cb96d31019392 = namespace_e9f211e55bd34cf6::function_d88668c78e363b87("hatch_door_b", "hatch_door_b_closed_pos");
}

function function_b17cd469a5651621(var_22f0e5ca4db3f3a9 = "sphere_down_pos") {
  Pipe = getEnt("cradle_sphere_pipe", "targetname");
  ball = getEnt("cradle_sphere", "targetname");
  clip = getEnt("biosphere_clip", "targetname");

  if(isDefined(Pipe) && isDefined(ball)) {
    Pipe linkTo(ball);
  }

  if(isDefined(clip) && isDefined(ball)) {
    clip linkTo(ball);
  }

  level.cradle_sphere = namespace_e9f211e55bd34cf6::function_d88668c78e363b87("cradle_sphere", var_22f0e5ca4db3f3a9);
  ball thread scene::play([ball], "init", "scene_sat_cin_libra_cradle_meltdown");
  level notify(#"hash_50d3f1c15e4e5198", "no_problem");
  ball thread namespace_275c1ca75ab16d5::function_c0661bf35792b445(ball, 860);
}

function function_4902967fba6c12f4() {
  namespace_bb2bd5f5af696f59::function_f7f28ddf17675b5f();
  wait 1;
  thread function_5d02722888ffddf();
  namespace_bb2bd5f5af696f59::function_e5456c389ce788fe();
  wait 3;
  namespace_bb2bd5f5af696f59::function_cfcdfc84e18ae0f8();
  wait 3;
  level notify(#"hash_dec17fd9229a137a");
  wait 15;
  namespace_bb2bd5f5af696f59::function_47c89d56536776fb();
  wait 15;
  namespace_bb2bd5f5af696f59::function_cd9cfd3f82b2279d();
}

function function_5d02722888ffddf() {
  level endon(#"hash_366c2193e193e85b");
  level waittill(#"hash_dec17fd9229a137a");
  var_fc2fdfbfd3ef83bc = ["get_the_hatch_open", "someone_get_the_hatch_open", "open_the_hatch", "open_the_hatch_nag_1", "open_the_hatch_nag_2"];
  var_38c4380195f53dca = ["one_side_needs_attention", "one_side_stopped"];
  var_d37c4ddc139685a8 = ["both_sides_stopped", "get_both_opening"];
  var_a21d4cfb52cd20c3 = 0;
  var_53913eb7191f7436 = 0;
  var_53913db7191f7203 = 0;
  nag_wait = 6;
  var_9ac2a9920107bedc = 18;

  while(!(utility::flag("door_a_open") || utility::flag("door_b_open"))) {
    if(level.var_fadd3c36418e8c7b > 0) {
      wait nag_wait;

      if(level.var_fadd3c36418e8c7b > 0) {
        if(level.var_ac5a0d2d388edc75 == 2 && level.var_fadd3c36418e8c7b == 2) {
          nag = var_d37c4ddc139685a8[var_53913db7191f7203];
          var_53913db7191f7203++;

          if(var_53913db7191f7203 >= var_d37c4ddc139685a8.size) {
            var_53913db7191f7203 = 0;
          }
        } else if(level.var_ac5a0d2d388edc75 >= 1) {
          nag = var_38c4380195f53dca[var_53913eb7191f7436];
          var_53913eb7191f7436++;

          if(var_53913eb7191f7436 >= var_38c4380195f53dca.size) {
            var_53913eb7191f7436 = 0;
          }
        } else {
          nag = var_fc2fdfbfd3ef83bc[var_a21d4cfb52cd20c3];
          var_a21d4cfb52cd20c3++;

          if(var_a21d4cfb52cd20c3 >= var_fc2fdfbfd3ef83bc.size) {
            var_a21d4cfb52cd20c3 = 0;
          }
        }

        overlord::function_be2d6dc71f97faa6(nag);
        nag_wait *= 2;

        if(nag_wait > var_9ac2a9920107bedc) {
          nag_wait = var_9ac2a9920107bedc;
        }
      }

      continue;
    }

    nag_wait = 6;
    wait 1;
  }
}

function function_157680e34901a68f() {
  var_ac5a0d2d388edc75 = level.var_ac5a0d2d388edc75;
  wait 1;

  if(var_ac5a0d2d388edc75 == 1) {
    namespace_bb2bd5f5af696f59::function_d01c999544f8769b();
    return;
  }

  namespace_bb2bd5f5af696f59::function_d01c9a9544f878ce();
}

function function_800542f4a97236a() {
  var_4e150d63f7211cdc = utility::getStruct("door_explosion_org", "targetname");
  utility::exploder("processing_door_explo");
  var_4e150d63f7211cdc thread namespace_275c1ca75ab16d5::function_3e6395b6451a1a8d();
  namespace_e9f211e55bd34cf6::function_bf06941991e5f14(var_4e150d63f7211cdc.origin, "artillery_rumble_heavy", "large");
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_main_door");
}