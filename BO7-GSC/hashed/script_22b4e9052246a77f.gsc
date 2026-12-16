/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22b4e9052246a77f.gsc
**********************************************/

#using script_187126f2318df171;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_33603468db56cdce;
#using script_4d6ddd547bcd9399;
#using script_4f9ce8d249a99f4a;
#using script_636bd827a012af12;
#using script_6cb474d53fa1382c;
#using script_74256c1eb0dd700f;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\gametypes\ob_gametype_story_mission;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_audio;
#using scripts\mp\maps\mp_sat_ob_libra\mp_sat_ob_libra_lighting;

#namespace namespace_2c47ae483d0feb71;

function function_151d753a7e697233() {}

function private autoexec __init__system__() {
  system::register(#"hash_5b74e9c3145045ee", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  level.current_activity_name = "OB_LIBRA_PROCESSING_LIFT";
  activity_common::registeractivitytype("OB_LIBRA_PROCESSING_LIFT", &ob_gametype_story_mission::activity_type_init);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_LIFT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_LIFT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_LIBRA_PROCESSING_LIFT", 3, &function_d4acef179eb9f9b2);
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
  ob_story_mission_utils::function_689502f655e7322f("OB_LIBRA_PROCESSING_LIFT");
}

function function_7b253d2a921e4cbd() {}

function start_func() {
  activity_instance = self;
  activity_instance function_92a18d0f692a346b();
  namespace_e9f211e55bd34cf6::function_8f97ea6ececa5d();
  namespace_23a5805143aa7eed::function_b17cd469a5651621();
  activateworldevent("LGT_PROC_DESIGN");
  thread namespace_7a2ce45e3dff299a::function_2bd21e5bfd850bd0();
  level.cradle_sphere thread namespace_7a2ce45e3dff299a::function_70a171f22b600bac();
  thread namespace_eee6457f670d8545::function_2fd33a3b1faebfe0();
  level thread function_e8b8f14b227b3c43();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("proc_pump_room_door");
  level thread namespace_e9f211e55bd34cf6::function_2bc2cecd260a5613(["hoist_interact_scene_a", "hoist_interact_scene_b"]);
  thread namespace_e9f211e55bd34cf6::function_7c6f64dfa8ae940c();
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_alt_door", 1, 0, 1);
  level thread namespace_e9f211e55bd34cf6::function_32b80bf22f39a811("processing_fan", "roll", 2, "flag_boss_intro_regroup_countdown_finished", %"electronics_fan_box_lg_01_blade");
  level thread namespace_e9f211e55bd34cf6::function_9886d86be8c62744();
}

function private function_e8b8f14b227b3c43() {
  level utility::flag_wait("scriptables_ready");
  thread namespace_e9f211e55bd34cf6::function_3404036aa1432445("processing_main_door");
}

function main_func() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  function_92a18d0f692a346b();
  level thread namespace_e9f211e55bd34cf6::cooling_pool_hurt_trigger();
  namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b("libra_sphere_up");
  waitframe();
  var_5dcc942fab9b41d3 = playFXOnTag(utility::getfx("cradle_sphere_water_drips"), level.cradle_sphere, "tag_origin");
  function_398bc9ee922d91fd("BossPressure", 0);
  thread namespace_bb2bd5f5af696f59::function_a58fe99e972350c2();
  sight_blocker = getEnt("sight_blocker", "targetname");

  if(isDefined(sight_blocker)) {
    sight_blocker notsolid();
  }

  thread function_66808faba48e8930();
  level.var_64f0f331b4265af8 = getEnt("sphere_raise_console", "targetname");
  level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, "sphere_raise_button", undefined, "sphere_raise_button_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  level thread namespace_e9f211e55bd34cf6::function_776ea74dd9e92d46("start_sphere_raise", "sphere_raise_button");
  namespace_e9f211e55bd34cf6::function_c58a10af89e58f3f("sphere_raise_button", "start_sphere_raise", &"sat_ob_story_missions/interact_raise");
  level thread namespace_275c1ca75ab16d5::function_7a23717c3f03bc75();
  level thread namespace_275c1ca75ab16d5::function_fb418899097f8fb7();
  utility::flag_wait("start_sphere_raise");
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(level.var_64f0f331b4265af8, "libra_sphere_up", "sat_libra_electronics_server_console_standing_01b");
  utility::delaythread(0.2, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "libra_sphere_up", 0);
  utility::delaythread(0.4, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "libra_sphere_down");
  utility::delaythread(1, &namespace_bb2bd5f5af696f59::function_8aa312181dbb61dc);
  sphere_peek_pos = utility::getStruct("sphere_peek_pos", "targetname");
  move_time = 10;
  level.cradle_sphere moveTo(sphere_peek_pos.origin, move_time, 3, 5);
  wait move_time;
  thread namespace_bb2bd5f5af696f59::function_fc6fa5c0e12a54ef();
  wait 1;
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(level.var_64f0f331b4265af8, "libra_sphere_down", "sat_libra_electronics_server_console_standing_01b");
  utility::delaythread(0.2, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "libra_sphere_down", 0);
  utility::delaythread(0.4, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "sphere_locked");
  var_1d1f0d1d183e5b9b = utility::getStruct("sphere_down_pos", "targetname").origin;
  move_time = 7;
  level.cradle_sphere moveTo(var_1d1f0d1d183e5b9b, move_time, 2, 3);
  wait move_time;
  wait 1;
  namespace_e9f211e55bd34cf6::function_bd1845bf5896dd1b(level.var_64f0f331b4265af8, "sphere_locked", "sat_libra_electronics_server_console_standing_01b");
  utility::delaythread(0.5, &namespace_e9f211e55bd34cf6::function_4003e4e7ea24dd2b, "sphere_locked", 0);
  function_d77731ed9677040();
  utility::flag_set("lift_bottom");
  thread function_73a0b90285cb2a94();
  waitframe();
  var_eee5db6740d21f59 = utility::getStruct("hoist_interact_a", "targetname");
  thread function_65571dd767982f65(var_eee5db6740d21f59, &"sat_ob_story_missions/interact_raise", "hoist_interact_scene_a", "hoist_cable_a");
  var_eee5d86740d218c0 = utility::getStruct("hoist_interact_b", "targetname");
  thread function_65571dd767982f65(var_eee5d86740d218c0, &"sat_ob_story_missions/interact_raise", "hoist_interact_scene_b", "hoist_cable_b");
  requestid = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave2", 1, 1, 1, 1);
  function_ef57f478f96b050c(requestid, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(requestid, &function_1b49618750a9d0c7);
  var_8bda1922db495b = namespace_76de21d55cf80789::function_92b671064b0b1ce2("ai_encounter_libra_processing_wave2_large_squad", 1, 1, 1, 1);
  function_ef57f478f96b050c(var_8bda1922db495b, 1);
  namespace_76de21d55cf80789::function_d33de057e760c97b(var_8bda1922db495b, &function_1b49618750a9d0c7);
  thread namespace_275c1ca75ab16d5::function_9b68dd8c571716b0();
  level thread namespace_275c1ca75ab16d5::function_84d61cc73e4c68c4();
  utility::flag_wait("lift_complete");

  foreach(player in level.players) {
    var_4a1d9581626cb3f6 = "hoist_interact_a";

    if(isDefined(player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6))) {
      player.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = 3;
      player.var_52f632411cc75d51[var_4a1d9581626cb3f6] = undefined;
      player notify("cancel_waypoint_objective_handler" + var_4a1d9581626cb3f6);
    }

    var_4a1d9581626cb3f6 = "hoist_interact_b";

    if(isDefined(player namespace_5e1dd1f448586556::function_c2eeb9e0ffc2533d(var_4a1d9581626cb3f6))) {
      player.var_1ebe9a29cf4e8dbb[var_4a1d9581626cb3f6] = 3;
      player.var_52f632411cc75d51[var_4a1d9581626cb3f6] = undefined;
      player notify("cancel_waypoint_objective_handler" + var_4a1d9581626cb3f6);
    }
  }

  stopFXOnTag(utility::getfx("cradle_sphere_water_drips"), level.cradle_sphere, "tag_origin");
  function_42319057a16481e(requestid);
  function_42319057a16481e(var_8bda1922db495b);
  level thread namespace_275c1ca75ab16d5::function_5d1b09ee49fe7578();
  namespace_bb2bd5f5af696f59::function_9bc29315448215f7();
  utility::flag_set("processing_last_phase");
}

function function_1b49618750a9d0c7(requestid, userdata) {
  return utility::flag("lift_complete");
}

function function_65571dd767982f65(button, var_81916649a7b1af22, var_4e849c3ae91eb8aa, var_65ddacefe4166cdf) {
  radius = 64;
  interact = interaction::register_interact(button.origin, radius, &function_8daaa8f697691527, var_81916649a7b1af22, undefined, undefined, undefined, "HINT_BUTTON");
  interact.var_1883dbcec9f5c5cc = self;
  interact.var_f3e4063c0610a758 = button.origin;
  interact.use_radius = radius;
  interact.var_4e849c3ae91eb8aa = var_4e849c3ae91eb8aa;
  interact.var_65ddacefe4166cdf = var_65ddacefe4166cdf;
  interact.var_56443bb309bbe166 = button;
  interact sethintdisplayrange(128);
  interact sethintdisplayfov(360);
  interact setusefov(45);
  level thread ob_story_mission_utils::function_56960723e6738b6c(undefined, button.targetname, undefined, button.targetname + "_waypoint_done", undefined, undefined, 1, undefined, undefined, undefined, undefined, undefined, undefined, (0, 0, 16));
  interact endon(#"hash_989fcfab4a10f5e4");
  utility::flag_wait("lift_complete");
  interact makeunusable();
}

function function_8daaa8f697691527(player) {
  self makeunusable();
  self notify(#"hash_989fcfab4a10f5e4");
  level notify(#"hash_989fcfab4a10f5e4");
  level thread namespace_5e1dd1f448586556::function_cd3f41e5b2bc542d(self.var_56443bb309bbe166.targetname);
  player val::set("crank", "allow_movement", 0);
  player val::set("crank", "crouch", 0);
  player val::set("crank", "prone", 0);
  player val::set("crank", "melee", 0);
  player val::set("crank", "offhand_primary_weapons", 0);
  player val::set("crank", "offhand_secondary_weapons", 0);
  player val::set("crank", "weapon", 0);
  player val::set("crank", "killstreaks", 0);
  player val::set("crank", "ads", 0);
  player val::set("crank", "weapon_switch", 0);
  player val::set("crank", "action_slot_weapon", 0);
  player val::set("crank", "armor", 0);
  player val::set("crank", "supers", 0);
  var_e507e20aac42b1e0 = getEntArray(self.var_65ddacefe4166cdf, "targetname");
  player namespace_e9f211e55bd34cf6::function_7b150d2dee852092(self.var_4e849c3ae91eb8aa);
  level.var_ff20ab7152533249++;
  var_aef62691d2e532f1 = self.var_1883dbcec9f5c5cc interaction::register_interact(self.var_f3e4063c0610a758, self.use_radius, &function_60c8762c2425d626, &"sat_ob_story_missions/interact_stop");
  var_aef62691d2e532f1.var_56443bb309bbe166 = self.var_56443bb309bbe166;
  var_aef62691d2e532f1 thread function_b9f91371cb107c00(player);
  var_aef62691d2e532f1.var_f3e4063c0610a758 = self.var_f3e4063c0610a758;
  var_aef62691d2e532f1.use_radius = self.use_radius;
  var_aef62691d2e532f1.var_1883dbcec9f5c5cc = self.var_1883dbcec9f5c5cc;
  var_aef62691d2e532f1.var_4e849c3ae91eb8aa = self.var_4e849c3ae91eb8aa;
  var_aef62691d2e532f1.var_65ddacefe4166cdf = self.var_65ddacefe4166cdf;
  var_aef62691d2e532f1.var_fa144882e203b671 = player;

  foreach(cable in var_e507e20aac42b1e0) {
    player thread function_fe9953c728ba50da(cable);
  }

  dead_or_dying = player::isinlaststand(player) || !isalive(player);

  if(dead_or_dying || utility::flag("lift_complete")) {
    var_aef62691d2e532f1 thread function_60c8762c2425d626(player);
    return;
  }

  player thread function_7c8447b69a9fb37f(self.var_4e849c3ae91eb8aa, var_aef62691d2e532f1);
}

function function_fe9953c728ba50da(cable) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"last_stand_enter");
  self endon(#"hash_664ae505ad6e5cf5");
  dir = int(cable.script_parameters) ?? 1;

  while(true) {
    cable rotateYaw(dir * 90, 0.5, 0, 0);
    wait 0.5;
  }
}

function function_7c8447b69a9fb37f(var_47ae2c72d5af89a5, var_aef62691d2e532f1) {
  self endon(#"hash_664ae505ad6e5cf5");
  scene_struct = utility::getStruct(var_47ae2c72d5af89a5);
  utility::waittill_any_return("disconnect", "last_stand_enter", "death");
  scene_struct scene::stop();
  var_aef62691d2e532f1 thread function_60c8762c2425d626(self, 1);
}

function function_b9f91371cb107c00(player) {
  self endon(#"hash_664ae505ad6e5cf5");
  utility::flag_wait("lift_complete");
  thread function_60c8762c2425d626(player);
}

function function_60c8762c2425d626(player, var_ca4697b7d3f98b22) {
  if(self.var_fa144882e203b671 != player) {
    return;
  }

  self notify(#"hash_664ae505ad6e5cf5");
  self makeunusable();
  level.var_ff20ab7152533249--;
  thread function_9b19a04248e4b106();

  if(self.var_fa144882e203b671 == player) {
    player notify(#"hash_664ae505ad6e5cf5");
    player val::reset_all("crank");
    player namespace_e9f211e55bd34cf6::function_d68eec31414afe2e(self.var_4e849c3ae91eb8aa);
  }

  if(!utility::flag("lift_complete")) {
    self.var_1883dbcec9f5c5cc function_65571dd767982f65(self.var_56443bb309bbe166, &"sat_ob_story_missions/interact_raise", self.var_4e849c3ae91eb8aa, self.var_65ddacefe4166cdf);
  }
}

function function_73a0b90285cb2a94() {
  var_fe3e75749881f59a = 40;
  drop_time = 120;
  thread namespace_bb2bd5f5af696f59::function_5f84a16cb0dd4025();

  if(level.players.size == 1) {
    var_fe3e75749881f59a = 20;
  }

  level.var_ff20ab7152533249 = 0;
  var_2135a25a0a337ee6 = 0;
  var_d59116a3b988e4a = utility::getStruct("sphere_raise_pos", "targetname").origin;
  var_1d1f0d1d183e5b9b = utility::getStruct("sphere_down_pos", "targetname").origin;

  while(!utility::flag("lift_complete")) {
    if(level.var_ff20ab7152533249 != var_2135a25a0a337ee6) {
      level notify(#"hash_5f68a3195ff21d61");
      var_e9dc741c40223aee = (level.cradle_sphere.origin[2] - var_1d1f0d1d183e5b9b[2]) / (var_d59116a3b988e4a[2] - var_1d1f0d1d183e5b9b[2]);
      var_e9dc741c40223aee = clamp(var_e9dc741c40223aee, 0, 1);

      if(level.var_ff20ab7152533249 == 0) {
        level notify(#"hash_865244b1b12094a4");
        move_time = drop_time * var_e9dc741c40223aee;
        var_1d016b4edfbc212a = var_1d1f0d1d183e5b9b;
        accel_time = clamp(move_time / 3, 0, 10);
        decel_time = clamp(move_time / 3, 0, 10);
        thread function_27ff0d2aa92a3d5(move_time);
        level thread namespace_275c1ca75ab16d5::function_64906a1170a7a844(move_time);
      } else {
        move_time = var_fe3e75749881f59a / level.var_ff20ab7152533249 * (1 - var_e9dc741c40223aee);
        var_1d016b4edfbc212a = var_d59116a3b988e4a;
        accel_time = 0;
        decel_time = 0;
        utility::flag_clear("lift_bottom");
        thread finish_lift(move_time);
        level thread namespace_275c1ca75ab16d5::function_aa9fb818aed27570(move_time);
      }

      if(move_time <= 0) {
        move_time = 0.1;
      }

      level.cradle_sphere moveTo(var_1d016b4edfbc212a, move_time, accel_time, decel_time);
      var_2135a25a0a337ee6 = level.var_ff20ab7152533249;
    }

    waitframe();
  }
}

function function_27ff0d2aa92a3d5(move_time) {
  level notify(#"hash_5f68a3195ff21d61");
  level endon(#"hash_5f68a3195ff21d61");
  wait move_time;
  utility::flag_set("lift_bottom");
}

function finish_lift(move_time) {
  level notify(#"hash_5f68a3195ff21d61");
  level endon(#"hash_5f68a3195ff21d61");
  wait move_time;
  utility::flag_set("lift_complete");
}

function function_66808faba48e8930() {
  wait 8;

  while(!utility::flag("start_sphere_raise")) {
    namespace_bb2bd5f5af696f59::function_6f144293792dd5cd();
    wait 16;
  }
}

function function_d77731ed9677040() {
  namespace_bb2bd5f5af696f59::function_53de642f3018a207();
  thread function_9b19a04248e4b106();
}

function function_9b19a04248e4b106() {
  level notify(#"hash_7cef6adfcc24cd76");
  level endon(#"hash_7cef6adfcc24cd76");
  level endon(#"hash_989fcfab4a10f5e4");

  if(level.var_ff20ab7152533249 > 0) {
    return;
  }

  for(nag_wait = 6; !utility::flag("lift_complete"); nag_wait = 18) {
    wait nag_wait;
    namespace_bb2bd5f5af696f59::function_e6d7bd2e11019817(!utility::flag("lift_bottom"));
    nag_wait *= 2;

    if(nag_wait > 18) {}
  }
}