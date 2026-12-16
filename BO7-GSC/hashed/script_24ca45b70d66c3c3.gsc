/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24ca45b70d66c3c3.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using script_3ab6e780a7cbd499;
#using script_4e2becc40a3e7251;
#using script_4ee44c794c53009e;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\systems\ob_exfil.gsc;
#using script_5cb6af9395d116c0;
#using script_636bd827a012af12;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using scripts\mp\ob\systems\ob_humans.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\squad_notification;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\coop;
#using scripts\mp\damagefeedback;
#using scripts\mp\events;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;

#namespace scorpio_interior;

function private autoexec __init__system__() {
  system::register(#"hash_3f28ce88bf59130", #"activity_common", &function_538033a540e63c70, undefined);
}

function function_1dedde1750cdb87f() {}

function private function_538033a540e63c70() {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("OB_SCORPIO_INTERIOR", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("OB_SCORPIO_INTERIOR", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("OB_SCORPIO_INTERIOR", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("OB_SCORPIO_INTERIOR", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "OB_SCORPIO_INTERIOR");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "OB_SCORPIO_INTERIOR");
  level._effect["energy_ball_plasma"] = loadfxasset("vfx_sat_sco_robot_int_pad_pulse_1");
  scriptable::scriptable_addnotifycallback("scorpio_interior_weakpoint_destroyed", &function_66c8aef04be0b62);
  scriptable::scriptable_adddamagedcallback(&function_5dfd88801af37406);
  scriptable::scriptable_adddamagedcallback(&function_908381cfefafabb3);
  level callback::add(#"player_connect", &function_fbb4b9b584005258);
  level callback::add(#"player_spawned", &on_player_spawned);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_8f9eeed8f396fb6 = [];
  activity_instance thread function_ee69bbc1963b33e0();
  activity_instance thread function_db2faa3c20d823c6();
  activity_instance thread function_44de213cc1ec0fdb();
  function_714dbf4c04d73628("ob_scorpio_interior_plate", activity_instance);
  entrance_trigger = getEnt("scorpio_interior_entrance_trigger", #targetname);
  entrance_trigger.activity_instance = activity_instance;
  activity_instance thread function_494d63c89dcae966();
  activity_instance thread function_27b017187254ce74(1);
  Core = getentitylessscriptablearray("scorpio_interior_core", #script_noteworthy)[0];
  Core.max_health = getdvarint(@ "hash_8481e540c5ff606a", 40000);
  Core.var_ab8007f32d8a3abe = Core.max_health;
  Core.var_b169579478dbf4c = Core.max_health * 0.02;
  Core.var_1d03cd3f2037ebbb = Core.max_health * 0.5;
  Core.phase = 1;
  Core.activity_instance = activity_instance;
  Core setscriptablepartstate("health", "damageable");
  shield = getentitylessscriptablearray("scorpio_interior_core_shield", #script_noteworthy)[0];
  shield setscriptablepartstate("health", "damageable");
  activity_instance thread function_63748e5900836444(shield);
  trigger::makeenterexittrigger(entrance_trigger, &function_713cc4802f7d18ec);
  level thread function_a0fe30748a0e428a();
  level thread function_7ca4e7b4f1356575();

  if(level.var_8298d611f5a35dc6 == "path_01") {
    time_limit = getdvarfloat(@ "hash_734dbe303df80cc5", 577);
  } else if(level.var_8298d611f5a35dc6 == "path_02") {
    time_limit = getdvarfloat(@ "hash_734dbe303df80cc5", 513);
  }

  namespace_9085ae059032a84f::updatetimer(time_limit, activity_instance);
  var_380798684b2af534 = level.var_e607236b193eb0c1.var_5992a4946aeeca5a["OB_SCORPIO_INTERIOR"];

  if(isDefined(var_380798684b2af534.region.difficulty)) {
    activity_instance.region_difficulty = var_380798684b2af534.region.difficulty;
    activity_instance namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0);
  }

  level thread function_9187e77917fd1bb0();
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(activity_instance.var_1c346ddca7107d80) {
    return;
  }

  if(getdvarint(@ "hash_ba90189bd75b136c", 0) == 1) {
    thread function_2bc277f044e466f0(1, activity_instance.playerparticipants);

    foreach(player in level.players) {
      function_558553ee01c73219(player);
    }

    level.var_12293405e87c42f3.var_d084144714e08adc = undefined;
    activity_instance_common::endactivity(activity_instance, 1);
    return;
  }

  utility::flag_clear("scorpio_completed");
  utility::flag_clear("scorpio_headlaunch_ready");
  utility::flag_clear("scorpio_headlaunch_complete");
  Core = getentitylessscriptablearray("scorpio_interior_core", #script_noteworthy)[0];
  plate_01 = getentitylessscriptablearray("ob_scorpio_interior_plate_01", #targetname)[0];
  plate_02 = getentitylessscriptablearray("ob_scorpio_interior_plate_02", #targetname)[0];
  plate_03 = getentitylessscriptablearray("ob_scorpio_interior_plate_03", #targetname)[0];
  var_18d897fe9ab62457 = getentitylessscriptablearray("scorpio_interior_core_shield", #script_noteworthy)[0];

  debug_draw(plate_01, "<dev string:x24>");
  debug_draw(plate_02, "<dev string:x2d>");
  debug_draw(plate_03, "<dev string:x36>");

  var_feb34fdfa8f87a25 = utility::getStruct("scorpio_interior_cradle_nightmare_center", "targetname");
  var_8223ee6726fc55c0 = getdvarfloat(@ "hash_13c24b2a0fa58c75", 8);
  activity_instance thread function_8328c423f0a253e3(plate_01, "plate_01_complete", "scorpio_interior_bottom_defenders_01", "plate_01", "plate_01_cradle_vfx", var_8223ee6726fc55c0);
  activity_instance thread function_c57852382dfb190f(var_feb34fdfa8f87a25.origin, 1750);
  activity_instance utility::waittill_all_in_array(["plate_01_complete"]);
  activity_instance thread function_5657b7f30e1a5fe6(Core, var_18d897fe9ab62457, 1);
  activity_instance waittill(#"hash_3be0fe830fd7c032");
  activity_instance.var_dc364191fb7909d1 = 1;
  overlord::playevent("scorpio_phase_2", activity_instance.playerparticipants);
  activity_instance thread function_6800cc05941b805d(var_feb34fdfa8f87a25.origin, 1750);
  var_d9c1c26b166237f7 = getdvarfloat(@ "hash_e698eb3f1fcfbc32", 6);
  activity_instance thread function_8328c423f0a253e3(plate_02, "plate_02_complete", "scorpio_interior_bottom_defenders_02", "plate_02", "plate_02_cradle_vfx", var_d9c1c26b166237f7);
  activity_instance thread function_8328c423f0a253e3(plate_03, "plate_03_complete", "scorpio_interior_bottom_defenders_03", "plate_03", "plate_03_cradle_vfx", var_d9c1c26b166237f7);
  activity_instance utility::waittill_all_in_array(["plate_02_complete", "plate_03_complete"]);
  activity_instance thread function_5657b7f30e1a5fe6(Core, var_18d897fe9ab62457, 2);
  activity_instance waittill(#"hash_3be0fe830fd7c032");

  iprintlnbold("<dev string:x3f>");

  thread function_2bc277f044e466f0(1, activity_instance.playerparticipants);
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance namespace_76de21d55cf80789::function_cb88eba0bb17a5e4();
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_cb3c402b71a62d43() {
  return (0, 0, 0);
}

function function_470b4f0cecef4cf4(relevantinfostruct) {
  var_983974fc347bb3cb = spawnStruct();
  var_983974fc347bb3cb.origin = (0, 0, 0);
  var_983974fc347bb3cb.angles = (0, 0, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  foreach(player in player_list) {
    player setclientomnvar("ui_hide_minimap", 0);
  }
}

function function_494d63c89dcae966() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level.var_12293405e87c42f3 utility::waittill_any_in_array(["scorpio_reached_end", "scorpio_interior_timeout"]);
  activity_instance.var_1c346ddca7107d80 = 1;
  thread function_2bc277f044e466f0(0, activity_instance.playerparticipants);

  if(activity_instance_common::getactivitystate(activity_instance) == "Idle") {
    activity_instance_common::function_46135a69bddfec2c(activity_instance);
  }

  foreach(player in level.players) {
    function_558553ee01c73219(player);
  }

  if(activity_instance_common::getactivitystate(activity_instance) == "Active") {
    activity_instance_common::endactivity(activity_instance, 0);
  }
}

function function_5f0e1c7e92bea551(time_limit) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  missiontime = gettime() + time_limit * 1000;

  while(gettime() < missiontime) {
    waitframe();
  }

  foreach(player in activity_instance.playerparticipants) {
    player dodamage(player.health - 1, player.origin, level.var_12293405e87c42f3.var_151a76e2cc2b80a5);
  }

  level.var_12293405e87c42f3 notify(#"scorpio_interior_timeout");
}

function function_27b017187254ce74(var_4ea02cac14472611) {
  utility::flag_wait("scriptables_ready");
  var_bbf882138f377e20 = utility::getStructArray("scorpio_interior_ammo_crate", "targetname");

  foreach(struct in var_bbf882138f377e20) {
    scriptables = getentitylessscriptablearray(undefined, undefined, struct.origin, 300);

    foreach(scriptable in scriptables) {
      if(scriptable.classname == "scriptable_guild_ammo_restock_model_no_icon" && scriptable getscriptableparthasstate("military_ammo_restock", "useable_on_icon")) {
        if(var_4ea02cac14472611) {
          scriptable setscriptablepartstate("military_ammo_restock", "useable_on_icon");
          continue;
        }

        scriptable setscriptablepartstate("military_ammo_restock", "useable_on");
      }
    }
  }
}

function function_51f6f87147d0f666() {
  var_6bf3019314bad940 = utility::getStruct("scorpio_interior_jump_pad_01");
  var_6bf3049314badfd9 = utility::getStruct("scorpio_interior_jump_pad_02");
  var_f4bbc218eb080941 = getentitylessscriptablearray("scorpio_interio_jump_pad", #script_noteworthy);
  level thread function_ead480b49a305d6f(var_6bf3019314bad940, 100, 950);
  level thread function_ead480b49a305d6f(var_6bf3049314badfd9, 420, 655);
}

function function_ead480b49a305d6f(var_ee26cf46e899a5c6, var_9727723736ec91d3, var_b5a2e015d8483865) {
  level endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");

  if(!var_ee26cf46e899a5c6) {
    return;
  }

  while(true) {
    var_4ec328e85d3f730d = getplayersinradius(var_ee26cf46e899a5c6.origin, 64);

    if(isDefined(var_4ec328e85d3f730d)) {
      function_702ea761184bd5e8(var_4ec328e85d3f730d, var_ee26cf46e899a5c6, var_9727723736ec91d3, var_b5a2e015d8483865);
    }

    waitframe();
  }
}

function function_702ea761184bd5e8(players, var_ee26cf46e899a5c6, var_9727723736ec91d3 = 100, var_b5a2e015d8483865 = 1000) {
  foreach(player in players) {
    if(isPlayer(player) && !events::function_853f2fa3d548d7ec(player)) {
      up = anglestoup(player.angles);
      forward = anglesToForward(var_ee26cf46e899a5c6.angles);
      player setOrigin(player.origin + (0, 0, 20));
      player setvelocity(forward * var_9727723736ec91d3 + up * var_b5a2e015d8483865);
      player playsoundonmovingent("evt_scorpio_jumppad_launch");
      player playlocalsound("evt_scorpio_jumppad_launch_plr");
    }
  }
}

function function_3a22b14351a99ac7() {
  if(level.var_12293405e87c42f3.var_d084144714e08adc) {
    level.var_12293405e87c42f3.var_d084144714e08adc = undefined;
  }

  var_28c0f3bbf2da71ae = getEntArray("red_pylon_lights", #script_noteworthy);

  foreach(var_c901fb28591965e9 in var_28c0f3bbf2da71ae) {
    var_c901fb28591965e9 setlightintensity(700);
  }

  foreach(player in level.var_8f9eeed8f396fb6) {
    player playersetgroundreferenceent(undefined);
  }

  level.var_8f9eeed8f396fb6 = undefined;

  if(isDefined(level.var_12293405e87c42f3.var_15807d5bd622d25f)) {
    level.var_12293405e87c42f3.var_15807d5bd622d25f delete();
  }

  Core = getentitylessscriptablearray("scorpio_interior_core", #script_noteworthy)[0];

  if(isDefined(Core)) {
    Core setscriptablepartstate("base", "pristine");
  }

  var_da2ca5ceb5675eea = getEnt("scorpio_interior_portal_head_entrance", #targetname);

  if(isDefined(var_da2ca5ceb5675eea)) {
    var_da2ca5ceb5675eea notify(#"hash_73537c07898a047a");
  }

  if(isDefined(level.var_12293405e87c42f3.var_4b28b33885579127)) {
    level.var_12293405e87c42f3.var_4b28b33885579127 delete();
  }

  if(isDefined(level.var_12293405e87c42f3.var_151a76e2cc2b80a5)) {
    level.var_12293405e87c42f3.var_151a76e2cc2b80a5 delete();
  }

  plates = getentitylessscriptablearray("ob_scorpio_interior_plate", #script_noteworthy);

  foreach(plate in plates) {
    plate setscriptablepartstate("charge", "inactive");
    plate setscriptablepartstate("active", "off");
    plate.trigger notify(#"hash_73537c07898a047a");

    foreach(weakpoint in plate.weakpoints) {
      weakpoint setscriptablepartstate("model", "inactive");
      weakpoint setscriptablepartstate("health", "inactive");
    }

    if(plate.sparks) {
      foreach(SPARK in plate.sparks) {
        SPARK delete();
      }
    }
  }

  level thread function_27b017187254ce74(0);

  if(level.var_8917de2e90988249) {
    objidpoolmanager::function_47538e88c008b84b(level.var_8917de2e90988249.var_b8a81212f5cac515[0]);
  }

  if(level.var_13e98c5e13dc55f5) {
    objidpoolmanager::function_47538e88c008b84b(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0]);
  }

  if(level.var_cea3d20fc4af331f) {
    objidpoolmanager::function_47538e88c008b84b(level.var_cea3d20fc4af331f.var_b8a81212f5cac515[0]);
  }

  if(level.var_b31be9ee920fbdff) {
    objidpoolmanager::function_47538e88c008b84b(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0]);
  }

  var_34b171a8c4a5ae70 = getentitylessscriptablearray("scorpio_interior_plate_vfx", #targetname);

  foreach(scriptable in var_34b171a8c4a5ae70) {
    scriptable setscriptablepartstate("vfx", "off");
  }
}

function function_db2faa3c20d823c6() {
  activity_instance = self;

  if(!isDefined(level.var_12293405e87c42f3.var_15807d5bd622d25f)) {
    var_c4f3f658f208a27 = utility::getStruct("scorpio_interior_immersion_center", "targetname");
    var_15807d5bd622d25f = spawn("script_model", var_c4f3f658f208a27.origin);
    level.var_12293405e87c42f3.var_15807d5bd622d25f = var_15807d5bd622d25f;
  }

  level thread function_a448e807f05ebd96();
  level thread function_4be57114385d897();
}

function function_4be57114385d897() {
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  var_c4f3f658f208a27 = utility::getStruct("scorpio_interior_immersion_center", "targetname");

  if(!isDefined(var_c4f3f658f208a27)) {
    return;
  }

  while(true) {
    level.var_12293405e87c42f3 waittill(#"hash_160f0d70435d3c00");
    earthquake(0.25, 1, var_c4f3f658f208a27.origin, 2000);

    foreach(player in level.var_8f9eeed8f396fb6) {
      player playsoundtoplayer("evt_scorpio_int_fs_impact_2d", player);
    }

    wait 2;
  }
}

function function_a448e807f05ebd96() {
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  level endon(#"scorpio_deleted");
  base_duration = 5;
  var_5246448d7b38f733 = 0.85;
  var_383c77ff371414de = 0.85;
  var_abf3b8fd5c580283 = 2.5;

  while(isDefined(level.var_12293405e87c42f3.var_15807d5bd622d25f)) {
    duration = randomfloatrange(base_duration - 1, base_duration + 1);
    yaw = randomfloatrange(var_5246448d7b38f733 - 0.5, var_5246448d7b38f733 + 0.5);
    pitch = randomfloatrange(var_383c77ff371414de - 0.5, var_383c77ff371414de + 0.5);
    roll = randomfloatrange(var_abf3b8fd5c580283 - 1, var_abf3b8fd5c580283 + 1);

    if(level.var_12293405e87c42f3.var_15807d5bd622d25f) {
      level.var_12293405e87c42f3.var_15807d5bd622d25f rotateTo((yaw, pitch, roll), duration, 0.05, 0.05);
    }

    wait duration;
    duration = randomfloatrange(base_duration - 1, base_duration + 1);

    if(level.var_12293405e87c42f3.var_15807d5bd622d25f) {
      level.var_12293405e87c42f3.var_15807d5bd622d25f rotateTo((0, 0, 0), duration, 0.05, 0.05);
    }

    wait duration;
    duration = randomfloatrange(base_duration - 1, base_duration + 1);
    yaw = randomfloatrange(var_5246448d7b38f733 * -1 - 0.5, var_5246448d7b38f733 + 0.5);
    pitch = randomfloatrange(var_383c77ff371414de * -1 - 0.5, var_383c77ff371414de + 0.5);
    roll = randomfloatrange(var_abf3b8fd5c580283 * -1 - 1, var_abf3b8fd5c580283 + 1);

    if(level.var_12293405e87c42f3.var_15807d5bd622d25f) {
      level.var_12293405e87c42f3.var_15807d5bd622d25f rotateTo((yaw, pitch, roll), duration, 0.05, 0.05);
    }

    wait duration;
  }
}

function function_aa8939c6038eb429() {}

function function_908381cfefafabb3(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_ob_scorpio_interior_core") {
    return;
  }

  Core = instance;
  state = Core getscriptablepartstate("base");

  if(state == "destroyed") {
    return;
  }

  if(level.var_12293405e87c42f3.var_d084144714e08adc.immune) {
    return;
  }

  damage = min(idamage, Core.var_b169579478dbf4c);
  Core.var_ab8007f32d8a3abe -= damage;
  result = 0;

  switch (Core.phase) {
    case 1:
      Core.var_ab8007f32d8a3abe = max(Core.var_ab8007f32d8a3abe, Core.var_1d03cd3f2037ebbb);
      result = function_128911d56e972cee(Core.var_ab8007f32d8a3abe, Core.var_1d03cd3f2037ebbb);
      break;
    case 2:
      Core.var_ab8007f32d8a3abe = max(Core.var_ab8007f32d8a3abe, 0);
      result = function_128911d56e972cee(Core.var_ab8007f32d8a3abe, 0);
      break;
    default:
      break;
  }

  level.var_12293405e87c42f3.var_d084144714e08adc.health = Core.var_ab8007f32d8a3abe;
  function_68eb2f3b0a8d487b();
  health_percentage = Core.var_ab8007f32d8a3abe / Core.max_health * 100;
  var_4168e1b0a662402e = clamp(health_percentage, 0, 100);
  var_4168e1b0a662402e = int(var_4168e1b0a662402e);
  eattacker damagefeedback::updatehitmarker("standard", var_4168e1b0a662402e == 0, 0, 1);
  eattacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);

  if(result) {
    iprintlnbold("<dev string:x50>");

    switch (Core.phase) {
      case 1:
        var_18d897fe9ab62457 = getentitylessscriptablearray("scorpio_interior_core_shield", #script_noteworthy)[0];

        if(var_18d897fe9ab62457) {
          var_18d897fe9ab62457 setscriptablepartstate("model", "visible");
          var_18d897fe9ab62457 setscriptablepartstate("health", "damageable");
        }

        level.var_12293405e87c42f3.var_d084144714e08adc.immune = 1;
        function_68eb2f3b0a8d487b();
        break;
      case 2:
        Core setscriptablepartstate("health", "inactive");
        Core setscriptablepartstate("base", "destroyed");

        foreach(player in level.players) {
          function_558553ee01c73219(player);
        }

        level.var_12293405e87c42f3.var_d084144714e08adc = undefined;
        break;
      default:
        break;
    }

    Core.activity_instance notify(#"hash_3be0fe830fd7c032");
  }
}

function function_128911d56e972cee(var_ab8007f32d8a3abe, var_d648d1dbc51f0b0f) {
  if(var_ab8007f32d8a3abe <= var_d648d1dbc51f0b0f) {
    return true;
  }

  return false;
}

function function_5657b7f30e1a5fe6(Core, shield, phase) {
  Core setscriptablepartstate("health", "damageable");

  if(shield) {
    shield setscriptablepartstate("model", "hidden");
    shield setscriptablepartstate("health", "inactive");
  }

  level.var_12293405e87c42f3.var_d084144714e08adc.immune = 0;
  function_68eb2f3b0a8d487b();
  Core.phase = phase;
}

function function_63748e5900836444(shield) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    var_266a50457e0e2ec9 = shield getscriptablepartstate("model");

    if(var_266a50457e0e2ec9 == "visible") {
      players = getplayersinradius(shield.origin, 260);

      foreach(player in players) {
        v_direction = vectorNormalize(player.origin - shield.origin);
        player knockback(v_direction, 150, 1);
      }
    }

    wait 0.5;
  }
}

function function_44de213cc1ec0fdb() {
  level endon(#"scorpio_deleted");
  activity_instance = self;
  var_d084144714e08adc = spawnStruct();
  var_d084144714e08adc.maxhealth = getdvarint(@ "hash_8481e540c5ff606a", 40000);
  var_d084144714e08adc.health = var_d084144714e08adc.maxhealth;
  var_d084144714e08adc.immune = 1;
  level.var_12293405e87c42f3.var_d084144714e08adc = var_d084144714e08adc;
  function_68eb2f3b0a8d487b();
}

function private function_b2a8b897e2cc0f2b() {
  if(!self.var_20b2af94667695c9) {
    thread function_20b2af94667695c9();
    self.var_20b2af94667695c9 = 1;
  }
}

function private function_fdf83b6eecbebed3() {
  if(self.var_20b2af94667695c9) {
    self notify(#"hash_383b3ef37079d78");
    self.var_20b2af94667695c9 = 0;
  }
}

function private function_20b2af94667695c9() {
  self notify(#"hash_7f6d6d2249892fea");
  self endon(#"hash_7f6d6d2249892fea");
  self endon(#"disconnect");
  self endon(#"hash_383b3ef37079d78");

  while(true) {
    self waittill(#"hash_2d7fcebdb901d4cf");

    if(!isDefined(self.var_71c37977095602df)) {
      thread function_a3efcbd47b8ad257(self);
    }
  }
}

function private function_558553ee01c73219(player) {
  if(player.var_71c37977095602df == "ob_boss_scorpio") {
    player ob_story_mission_utils::function_5a707116af438c92();
  }

  player function_fdf83b6eecbebed3();
}

function private function_a3efcbd47b8ad257(player) {
  if(!level.var_12293405e87c42f3.var_d084144714e08adc) {
    return;
  }

  player function_b2a8b897e2cc0f2b();
  player endon(#"disconnect");

  if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    if(!player.var_71c37977095602df) {
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_scorpio", level.var_12293405e87c42f3.var_d084144714e08adc);
    } else if(player.var_71c37977095602df == "ob_boss_scorpio") {
      player ob_story_mission_utils::function_8461cd72518a3a5b();
    } else if(player ob_story_mission_utils::function_6ec505041dcea08e(level.var_12293405e87c42f3.var_d084144714e08adc)) {
      player ob_story_mission_utils::function_5a707116af438c92();
      player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_scorpio", level.var_12293405e87c42f3.var_d084144714e08adc);
    }
  } else if(player ob_story_mission_utils::function_6ec505041dcea08e(level.var_12293405e87c42f3.var_d084144714e08adc)) {
    player ob_story_mission_utils::function_5a707116af438c92();
    player ob_story_mission_utils::function_16e0adef86e5d052("ob_boss_scorpio", level.var_12293405e87c42f3.var_d084144714e08adc);
  }

  if(player.var_71c37977095602df == "ob_boss_scorpio") {
    if(level.var_12293405e87c42f3.var_d084144714e08adc.immune) {
      player ob_story_mission_utils::function_c3ec2281422ef667();
    } else {
      player thread ob_story_mission_utils::function_8461cd72518a3a5b();
    }

    player ob_story_mission_utils::function_e231206f1628d4c6(1);
  }
}

function function_68eb2f3b0a8d487b() {
  foreach(player in level.players) {
    thread function_a3efcbd47b8ad257(player);
  }
}

function function_fbb4b9b584005258(params) {
  self endon(#"death_or_disconnect");
  player = self;

  while(!player isonground()) {
    waitframe();
  }

  function_a3efcbd47b8ad257(player);
}

function on_player_spawned(params) {
  function_5dc70d31d3e21631(params);
  function_c3f6cafbeeeea238(params);
}

function function_c3f6cafbeeeea238(params) {
  player = self;
  function_a3efcbd47b8ad257(player);
}

function function_5dc70d31d3e21631(params) {
  if(!params.revivespawn) {
    return;
  }

  player = self;

  if(isDefined(level.var_8f9eeed8f396fb6)) {
    var_821f8c258f8d0466 = arraycontains(level.var_8f9eeed8f396fb6, player);

    if(var_821f8c258f8d0466) {
      player.var_b4dbe07d46b0d75b = undefined;
      function_9fbddfbbf295038d(player);
    }
  }

  player function_80711b016dda727e(0);
}

function private function_4eb8ea61d6f4a1b4() {
  if(isDefined(level.var_12293405e87c42f3)) {
    origin = level.var_12293405e87c42f3 gettagorigin("tag_portal");
    angles = level.var_12293405e87c42f3.angles;
  } else {
    origin = level.var_6b79638bcf01eb70;
    angles = level.var_30d5ba4b6db4ded;
  }

  return {
    #angles: angles, #origin: origin
  };
}

function function_da3aa9bbb93a5dda() {}

function function_8328c423f0a253e3(plate, var_e5d70aa9da44258b, var_a44e07db9964a1c0, var_41c91f0196923af0, var_da31a658ccca3196, var_9c12fd3d9f1ec14c) {
  activity_instance = self;
  activity_instance function_d3b7a69bd206f771(plate, var_da31a658ccca3196);
  activity_instance thread function_3ab44dc162e539e3(plate, var_e5d70aa9da44258b, undefined, var_9c12fd3d9f1ec14c);
  activity_instance thread function_16e25cf5a8130a2b("ai_encounter:sat_ob_scorpio_interior_defenders", var_a44e07db9964a1c0, 500, var_41c91f0196923af0);
}

function function_d3b7a69bd206f771(plate, var_da31a658ccca3196) {
  activity_instance = self;
  scriptables = [];
  var_e2450dd4e52a8760 = spawnscriptable("sat_ob_scorpio_cradle_shatter", plate.origin + (0, 0, 50), plate.angles);
  var_e2450dd4e52a8760 setscriptablepartstate("vfx", "vfx_cancer_cradle_shatter_05");
  wait 1;
  scriptables = getentitylessscriptablearray(var_da31a658ccca3196, #script_noteworthy);
  delay = 0.75;

  foreach(scriptable in scriptables) {
    scriptable setscriptablepartstate("vfx", "vfx_cancer_cradle_shatter_05");
    wait delay;
    delay -= 0.15;
    delay = max(0.25, delay);
  }

  activity_instance thread function_b89940ab04ca17be(var_e2450dd4e52a8760, scriptables);
}

function function_b89940ab04ca17be(var_e2450dd4e52a8760, scriptables) {
  wait 3;
  var_e2450dd4e52a8760 freescriptable();

  foreach(scriptable in scriptables) {
    scriptable setscriptablepartstate("vfx", "off");
  }
}

function function_714dbf4c04d73628(script_noteworthy, activity_instance) {
  plates = getentitylessscriptablearray(script_noteworthy, #script_noteworthy);

  foreach(plate in plates) {
    plate.trigger = getEnt(plate.targetname + "_trigger", #targetname);
    trigger::makeenterexittrigger(plate.trigger, &function_f2bf30e396fe17b, &function_1394cba608b7896f, undefined, undefined);
    goal_volume = getnoentvolumearray(plate.targetname + "_goal", #script_noteworthy)[0];
    plate.goal_volume = goal_volume;
    linked_structs = utility::getStructArray(plate.target, "targetname");
    plate.linked_structs = linked_structs;
    plate thread function_5e4ee03db5c689be();
    weakpoints = getentitylessscriptablearray(plate.targetname + "_weakpoint", #script_noteworthy);

    foreach(weakpoint in weakpoints) {
      weakpoint.plate = plate;
    }

    plate.weakpoints = weakpoints;
    plate.trigger.var_acc492acd48c1aaa = 0;
    plate.trigger.var_b8018d01fccc3ef4 = 0;
    plate.activity_instance = activity_instance;
    plate.should_spawn = 0;
    plate.var_2c45ba8286e266cc = 0;
    activity_instance thread function_e823decaef9241ff(plate, 3000);
  }
}

function function_5e4ee03db5c689be() {
  plate = self;

  foreach(struct in plate.linked_structs) {
    for(current_struct = struct; isDefined(current_struct.target); current_struct = var_e67d2b409143afde[0]) {
      var_e67d2b409143afde = utility::getStructArray(current_struct.target, "targetname");

      if(isDefined(var_e67d2b409143afde)) {
        if(var_e67d2b409143afde.size > 1) {
          var_e67d2b409143afde = arrayrandomize(var_e67d2b409143afde);
          current_struct.script_noteworthy = var_e67d2b409143afde[0].script_noteworthy;
          current_struct = var_e67d2b409143afde[0];
          continue;
        }
      }
    }
  }
}

function function_9afe5402a61287d8(plate, var_e5d70aa9da44258b, var_7e3fa9786328eb85 = 5, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c = 15) {
  activity_instance = self;
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  plate setscriptablepartstate("active", "on");
  plate thread function_b490aa9e11d1e16f(var_7e3fa9786328eb85);
  plate waittill(#"hash_57e95ef850d8aaac");
  plate setscriptablepartstate("active", "off");
  plate setscriptablepartstate("charge", "charged");
  plate function_45436d2719d9cf4d(var_e5d70aa9da44258b, var_7e3fa9786328eb85, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c);
}

function function_b490aa9e11d1e16f(var_b92f5cc8a6e365ff) {
  self notify(#"hash_dc894bbd9c6e0f06");
  self endon(#"hash_dc894bbd9c6e0f06");
  plate = self;
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  var_9d05fa5abb90c302 = 0;

  while(var_9d05fa5abb90c302 < var_b92f5cc8a6e365ff) {
    var_969e1e52fb67587b = function_cd502004e04887bb(plate.trigger.var_b8018d01fccc3ef4, plate);
    var_9d05fa5abb90c302 += var_969e1e52fb67587b;
    var_9d05fa5abb90c302 = max(var_9d05fa5abb90c302, 0);

    if(var_9d05fa5abb90c302 >= var_b92f5cc8a6e365ff) {
      break;
    }

    wait 1;
  }

  plate notify(#"hash_57e95ef850d8aaac");
}

function function_a250790f8666248b(plate) {
  result = 0;

  foreach(ent in plate.trigger.triggerenterents) {
    if(isPlayer(ent) && ent player::isreallyalive() && !ent.inlaststand) {
      result = 1;
      break;
    }
  }

  return result;
}

function function_cd502004e04887bb(var_84d1c16f98d53ec4, plate) {
  result = function_a250790f8666248b(plate);

  if(result) {
    var_84d1c16f98d53ec4 = int(min(var_84d1c16f98d53ec4, 1));

    switch (var_84d1c16f98d53ec4) {
      case 1:
        var_969e1e52fb67587b = 1;
        plate setscriptablepartstate("charge", "charging");
        break;
      default:
        var_969e1e52fb67587b = -0.5;
        plate setscriptablepartstate("charge", "inactive");
        break;
    }
  } else {
    var_969e1e52fb67587b = -0.5;
    plate setscriptablepartstate("charge", "inactive");
  }

  return var_969e1e52fb67587b;
}

function function_f2bf30e396fe17b(ent, trigger) {
  if(isPlayer(ent)) {
    trigger.var_b8018d01fccc3ef4 += 1;
    trigger.var_acc492acd48c1aaa = 1;
  }
}

function function_1394cba608b7896f(ent, trigger) {
  if(isPlayer(ent)) {
    assert(trigger.var_b8018d01fccc3ef4 > 0, "<dev string:x6b>");
    trigger.var_b8018d01fccc3ef4 = maxint(trigger.var_b8018d01fccc3ef4 - 1, 0);

    if(trigger.var_b8018d01fccc3ef4 == 0) {
      trigger.var_acc492acd48c1aaa = 0;
    }
  }
}

function function_45436d2719d9cf4d(var_e5d70aa9da44258b, var_7e3fa9786328eb85, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c) {
  plate = self;
  var_41307f4ffadbf90b = plate.linked_structs;
  var_41307f4ffadbf90b = arrayrandomize(var_41307f4ffadbf90b);

  if(isDefined(var_48e2cc34a72a9a36)) {
    var_c2393e3b33e99c0 = int(min(var_48e2cc34a72a9a36, var_41307f4ffadbf90b.size));
  } else {
    var_c2393e3b33e99c0 = var_41307f4ffadbf90b.size;
  }

  for(i = 0; i < var_c2393e3b33e99c0; i++) {
    plate thread function_53a6f43f8bcadc31(var_41307f4ffadbf90b[i], var_9c12fd3d9f1ec14c);
  }

  plate thread function_2abab3fd4517f100(var_c2393e3b33e99c0);
  plate thread function_7d4551078fe6557d(var_e5d70aa9da44258b);
  plate thread function_e4e824d68123cdf0(var_e5d70aa9da44258b, var_7e3fa9786328eb85, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c);
}

function function_53a6f43f8bcadc31(start_struct, var_9c12fd3d9f1ec14c) {
  plate = self;
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  SPARK = utility::spawn_model("tag_origin", start_struct.origin, (0, 0, 0));

  if(!isDefined(plate.sparks)) {
    plate.sparks = [];
  }

  plate.sparks[plate.sparks.size] = SPARK;
  waitframe();
  playFXOnTag(level._effect["energy_ball_plasma"], SPARK, "tag_origin");

  for(current_target = start_struct; isDefined(current_target.target); current_target = next_target) {
    next_targets = utility::getStructArray(current_target.target, "targetname");

    if(next_targets.size > 1) {
      foreach(target in next_targets) {
        if(current_target.script_noteworthy == target.script_noteworthy) {
          next_target = target;
        }
      }
    } else {
      next_target = next_targets[0];
    }

    if(!isDefined(next_target)) {
      next_target = getentitylessscriptablearray(current_target.target, #targetname)[0];

      if(!isDefined(next_target)) {
        assertmsg("<dev string:xba>");
      }
    }

    distance = distancesquared(current_target.origin, next_target.origin);
    move_speed = mapfloat(0, 360000, 0.25, 0.85, distance);
    SPARK moveTo(next_target.origin, move_speed);
    wait move_speed;
  }

  wait 0.1;
  plate.sparks = arrayremove(plate.sparks, SPARK);
  SPARK delete();
  function_abe3232ba1d515ca(current_target, plate, var_9c12fd3d9f1ec14c);
}

function function_7d4551078fe6557d(var_e5d70aa9da44258b) {
  self notify(#"hash_2497be88cf6c382f");
  self endon(#"hash_2497be88cf6c382f");
  plate = self;
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  plate endon(#"hash_3730a388655aa54f");
  plate waittill(#"weakpoints_destroyed");
  plate.activity_instance notify(var_e5d70aa9da44258b);
  plate.activity_instance thread function_f4a2165e67098089(plate.origin, 100, plate.targetname);
}

function function_e4e824d68123cdf0(var_e5d70aa9da44258b, var_7e3fa9786328eb85, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c) {
  self notify(#"hash_467bd980b44d270d");
  self endon(#"hash_467bd980b44d270d");
  plate = self;
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  plate endon(#"weakpoints_destroyed");
  plate waittill(#"hash_3730a388655aa54f");

  foreach(weakpoint in plate.weakpoints) {
    weakpoint setscriptablepartstate("model", "inactive");
    weakpoint setscriptablepartstate("health", "inactive");
  }

  plate.should_spawn = 1;
  function_9afe5402a61287d8(plate, var_e5d70aa9da44258b, var_7e3fa9786328eb85, var_48e2cc34a72a9a36, var_9c12fd3d9f1ec14c);
}

function function_2abab3fd4517f100(var_c2393e3b33e99c0) {
  plate = self;
  plate endon(#"hash_3730a388655aa54f");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");

  for(var_e6935a7b76150b5e = 0; var_e6935a7b76150b5e < var_c2393e3b33e99c0; var_e6935a7b76150b5e++) {
    plate waittill(#"weakpoint_destroyed");
  }

  plate notify(#"weakpoints_destroyed");
}

function function_abe3232ba1d515ca(weakpoint, plate, time) {
  plate endon(#"hash_3730a388655aa54f");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");

  debug_draw(weakpoint, "<dev string:x101>", 10, (0, 1, 0), time);

  weakpoint.var_ab8007f32d8a3abe = 100;
  weakpoint.destroyed = 0;
  weakpoint setscriptablepartstate("model", "active");
  weakpoint setscriptablepartstate("health", "damageable");
  wait time;

  if(weakpoint getscriptablepartstate("health") == "damageable" || weakpoint getscriptablepartstate("health") == "damaged") {
    plate notify(#"hash_3730a388655aa54f");
    weakpoint setscriptablepartstate("model", "inactive");
    weakpoint setscriptablepartstate("health", "inactive");
  }
}

function function_66c8aef04be0b62(scriptable, notif, params, var_64ffacba090c91be) {
  if(scriptable.type != "sat_ob_scorpio_interior_weakpoint") {
    return;
  }

  if(!scriptable.destroyed) {
    scriptable.destroyed = 1;
    scriptable.plate notify(#"weakpoint_destroyed");
  }
}

function function_5dfd88801af37406(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != "sat_ob_scorpio_interior_weakpoint") {
    return;
  }

  weakpoint = instance;
  state = weakpoint getscriptablepartstate("health");

  if(state == "destroyed") {
    return;
  }

  if(weakpoint.destroyed) {
    return;
  }

  weakpoint.var_ab8007f32d8a3abe -= idamage;
  eattacker damagefeedback::updatehitmarker("standard", weakpoint.var_ab8007f32d8a3abe <= 0, 0, 1);
  eattacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", 0, self);

  if(weakpoint.var_ab8007f32d8a3abe <= 0) {
    weakpoint setscriptablepartstate("health", "destroyed");
  }
}

function function_5aca1b69c9fe65e() {}

function function_713cc4802f7d18ec(ent, trigger) {
  if(isPlayer(ent) && arraycontains(level.var_8f9eeed8f396fb6, ent)) {
    activity_instance_common::function_46135a69bddfec2c(trigger.activity_instance);
    trigger notify(#"hash_73537c07898a047a");
  }
}

function function_ee69bbc1963b33e0() {
  activity_instance = self;
  entrance_point = level.var_12293405e87c42f3 gettagorigin("tag_portal");
  exit_struct = utility::getStruct("test_scorpio_interior_exit", "targetname");
  var_4b28b33885579127 = interaction::register_interact(entrance_point, 64, &function_6ca1d060b5c741ef);
  var_4b28b33885579127 interaction::function_316e9b54139e4683(&function_358948dd67fe205e);
  var_4b28b33885579127.script_noteworthy = "entrance";
  var_4b28b33885579127.var_a1e68c33991c906f = exit_struct;
  var_4b28b33885579127.activity_instance = activity_instance;
  level.var_12293405e87c42f3.var_4b28b33885579127 = var_4b28b33885579127;
  function_d0240f2363f2ab5a(var_4b28b33885579127, 80, 160, 160);
  var_151a76e2cc2b80a5 = interaction::register_interact(exit_struct.origin, 64, &function_6ca1d060b5c741ef, &"sat_ob_activities/scorpio_interior_exit");
  var_151a76e2cc2b80a5.script_noteworthy = exit_struct.script_noteworthy;
  var_151a76e2cc2b80a5.var_a1e68c33991c906f = entrance_point;
  var_151a76e2cc2b80a5.activity_instance = activity_instance;
  function_d0240f2363f2ab5a(var_151a76e2cc2b80a5, 80, 200, 200);
  level.var_12293405e87c42f3.var_151a76e2cc2b80a5 = var_151a76e2cc2b80a5;
  level thread function_79b1020c825084c1();
}

function function_d0240f2363f2ab5a(interact, var_3b36db39e36618bb = 64, var_d278ce2df1e58bf9 = 120, var_35f4f36199b16b8c = 128) {
  interact setusableenabled(1);
  interact setusepriority(0);
  interact sethintdisplayrange(var_35f4f36199b16b8c);
  interact setusefov(var_d278ce2df1e58bf9);
  interact sethintdisplayfov(var_d278ce2df1e58bf9);
  interact setCursorHint("HINT_BUTTON");
  interact setuseholdduration("duration_short");
  interact setuserange(var_3b36db39e36618bb);
}

function function_6ca1d060b5c741ef(player) {
  interact = self;

  switch (interact.script_noteworthy) {
    case #"hash_5be0e07fd816af73":
      function_f9500965257e57b(player);
      break;
    case #"hash_cf84b0041cf92be5":
      function_9fbddfbbf295038d(player);
      break;
  }

  teleport_player(player, interact.script_noteworthy, interact);
}

function function_79b1020c825084c1() {
  while(isDefined(level.var_12293405e87c42f3.var_4b28b33885579127)) {
    entrance_origin = level.var_12293405e87c42f3 gettagorigin("tag_portal");
    level.var_12293405e87c42f3.var_4b28b33885579127.origin = entrance_origin;
    waitframe();
  }
}

function function_358948dd67fe205e(interact, player) {
  if(level.var_8f9eeed8f396fb6 && level.var_8f9eeed8f396fb6.size >= 12) {
    return {
      #var_26bbd300351fde34: 0, #string: &"sat_ob_activities/scorpio_interior_locked", #type: "HINT_BUTTON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"sat_ob_activities/scorpio_interior_enter", #type: "HINT_BUTTON"};
}

function function_f9500965257e57b(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  if(isDefined(level.var_c5a2e1a03b6f1360)) {
    activity_participation::function_bc67362dace4370c(level.var_c5a2e1a03b6f1360, player);
  }

  if(isDefined(level.var_8f9eeed8f396fb6) && !arraycontains(level.var_8f9eeed8f396fb6, player)) {
    level.var_8f9eeed8f396fb6 = arraycombineunique(level.var_8f9eeed8f396fb6, [player]);
  }

  player function_80711b016dda727e(1);
  player.var_333c3fe63fb6f429 = &function_4eb8ea61d6f4a1b4;
}

function function_9fbddfbbf295038d(player, trigger) {
  if(!isPlayer(player)) {
    return;
  }

  player setclientomnvar("ui_hide_minimap", 0);

  if(isDefined(player.var_b4dbe07d46b0d75b)) {
    return;
  }

  if(isDefined(level.var_8f9eeed8f396fb6) && arraycontains(level.var_8f9eeed8f396fb6, player)) {
    level.var_8f9eeed8f396fb6 = arrayremove(level.var_8f9eeed8f396fb6, player);
  }

  if(isDefined(level.var_c5a2e1a03b6f1360)) {
    activity_participation::function_61aa2b2879f2c0a2(level.var_c5a2e1a03b6f1360, player, 1);
  }

  if(isalive(player)) {
    player function_80711b016dda727e(0);
  }

  player.var_333c3fe63fb6f429 = undefined;
}

function function_80711b016dda727e(value) {
  if(value) {
    self.game_extrainfo |= 268435456;
    return;
  }

  self.game_extrainfo &= ~268435456;
}

function function_cb8c3987330df7ba(ent, trigger) {
  if(isPlayer(ent)) {
    ent.var_b4dbe07d46b0d75b = 1;

    if(!isDefined(ent.s_exfil)) {
      ent.s_exfil = {};
      ent.s_exfil.origin = trigger.origin;
    }

    teleport_player(ent, "head", undefined, "scorpio_interior_head_teleport_exit");
  }
}

function function_9187e77917fd1bb0() {
  level endon(#"game_ended");
  level.var_12293405e87c42f3 endon(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 endon(#"hash_895dcfb688c89458");
  var_2601183c60345156 = utility::getStruct("test_scorpio_interior_exit", "targetname");
  var_2601183c60345156 = utility::getStruct(var_2601183c60345156.target, "targetname");
  destination_origin = var_2601183c60345156.origin;

  while(true) {
    var_b4d7f7d1581a2d7e = getplayersinradius(level.var_12293405e87c42f3.origin, 2048, 1700);
    var_9020cac9def4d93e = getplayersinradius(level.var_12293405e87c42f3 gettagorigin("tag_portal"), 2048, 1700, 0);
    players = arraycombine(var_b4d7f7d1581a2d7e, var_9020cac9def4d93e);

    foreach(player in players) {
      player streamhint::playerstreamhintlocation(destination_origin);
    }

    wait 0.3;
  }
}

function teleport_player(player, direction, interact, var_63ed4d0c5a20d7dc) {
  player endon(#"disconnect");
  player notify(#"skydive_end");
  player cancelmantle();
  player dropoffascender();
  player cancelgrapple();
  player skydive_interrupt();
  player function_64f1800c957cf63c();
  player coop::function_bc948fc39bbbb4bc(1, "scorpio_interior_teleport");
  waitframe();
  player dontinterpolate();
  player function_a4a572d8d09b0f46();
  player setvelocity((0, 0, 0));
  player setstance("stand", 1, 1);
  player cleardamageindicators();
  player utility::callsharedfunc(#"damage_effects", #"hash_7ff5e70e05a98fb0");

  if(!isDefined(player.var_fb519c05c30024ad)) {
    player.var_fb519c05c30024ad = newclienthudelem(player);
    player.var_fb519c05c30024ad.x = 0;
    player.var_fb519c05c30024ad.y = 0;
    player.var_fb519c05c30024ad setshader("black", 640, 480);
    player.var_fb519c05c30024ad.alignx = "left";
    player.var_fb519c05c30024ad.aligny = "top";
    player.var_fb519c05c30024ad.sort = 1;
    player.var_fb519c05c30024ad.horzalign = "fullscreen";
    player.var_fb519c05c30024ad.vertalign = "fullscreen";
    player.var_fb519c05c30024ad.alpha = 0;
    player.var_fb519c05c30024ad.foreground = 1;
    player.var_fb519c05c30024ad.archived = 0;
    player.var_fb519c05c30024ad.scramblerdisabled = 1;
  }

  player.var_fb519c05c30024ad fadeovertime(0.5);
  player.var_fb519c05c30024ad.alpha = 1;
  wait 0.7;

  switch (direction) {
    case #"hash_5be0e07fd816af73":
      var_2601183c60345156 = utility::getStruct(interact.var_a1e68c33991c906f.target, "targetname");
      destination_origin = var_2601183c60345156 function_5ab742fe8ba45b97();
      var_cbf8c738be9c3137 = var_2601183c60345156.angles;
      break;
    case #"hash_cf84b0041cf92be5":
      var_457dec5d1f96dac7 = level.var_12293405e87c42f3 gettagorigin("tag_portal");
      var_68157a7ed50e9fc = anglesToForward(level.var_12293405e87c42f3.angles);
      destination_origin = var_457dec5d1f96dac7 + var_68157a7ed50e9fc * -700;
      var_cbf8c738be9c3137 = level.var_12293405e87c42f3.angles * -1;
      break;
    case #"hash_c5eb1d6c938c1863":
      player coop::function_eb6e09941acb48e9();
      var_457dec5d1f96dac7 = level.var_12293405e87c42f3 gettagorigin("tag_portal");
      var_37ba43a280666497 = utility::getrandompointincircle(var_457dec5d1f96dac7 + (0, 0, 700), 64);
      var_68157a7ed50e9fc = anglesToForward(level.var_12293405e87c42f3.angles);
      destination_origin = var_37ba43a280666497 + var_68157a7ed50e9fc * -700;
      var_cbf8c738be9c3137 = level.var_12293405e87c42f3.angles;
      break;
    case #"hash_b107b5547c755d23":
      var_2601183c60345156 = utility::getStruct(var_63ed4d0c5a20d7dc, "targetname");
      destination_origin = var_2601183c60345156.origin;
      var_cbf8c738be9c3137 = var_2601183c60345156.angles;
      break;
  }

  if(player.revivingteammate) {
    player.var_3ded14e19d81ef7e = 1;
    waitframe();
  }

  if(player.sessionstate != "spectator") {
    player setOrigin(destination_origin + (0, 0, 5));
  }

  if(isDefined(var_cbf8c738be9c3137)) {
    player setplayerangles(var_cbf8c738be9c3137);
  }

  switch (direction) {
    case #"hash_5be0e07fd816af73":
      player playersetgroundreferenceent(level.var_12293405e87c42f3.var_15807d5bd622d25f);
      player thread function_b8aaffd90604a998();
      overlord::playevent("scorpio_enter", [player]);

      if(level.var_e1565e5d789e4f77) {
        player thread squad_notification::create("scorpio_headlaunch_prep_countdown", "scripted_widget_squad_notification_mp_sat_ob_low", level.var_e1565e5d789e4f77, undefined, &"sat_ob_activities/scorpio_headlaunch_prep");
      }

      player setclientomnvar("ui_hide_minimap", 1);
      break;
    case #"hash_cf84b0041cf92be5":
      player playersetgroundreferenceent(undefined);
      player val::set("scorpio_interior_teleport", "allow_movement", 1);
      player val::set("scorpio_interior_teleport", "freezecontrols", 0);
      up = anglestoup(player.angles);
      forward = anglesToForward(level.var_12293405e87c42f3.angles);
      player setvelocity(forward * randomfloatrange(-800, -750) + up * randomfloatrange(600, 650));
      player thread function_4ccfe5db46592cce(1);
      player thread function_171d33b6ba75f2fc();
      player thread squad_notification::close("scorpio_headlaunch_prep_countdown");
      player setclientomnvar("ui_hide_minimap", 0);
      break;
    case #"hash_c5eb1d6c938c1863":
      player playersetgroundreferenceent(undefined);
      player val::set("scorpio_interior_teleport", "allow_movement", 1);
      player val::set("scorpio_interior_teleport", "freezecontrols", 0);
      up = anglestoup(player.angles);
      forward = anglesToForward(level.var_12293405e87c42f3.angles);
      player setvelocity(forward * randomfloatrange(-1000, -950) + up * randomfloatrange(400, 450));
      player function_4ccfe5db46592cce(2);
      overlord::playevent("scorpio_activity_fail", [player]);
      player setclientomnvar("ui_hide_minimap", 0);
      break;
    case #"hash_b107b5547c755d23":
      break;
  }

  switch (direction) {
    case #"hash_5be0e07fd816af73":
      if(level.var_8917de2e90988249) {
        objidpoolmanager::objective_playermask_addshowplayer(level.var_8917de2e90988249.var_b8a81212f5cac515[0], player);
        thread ob_story_mission_utils::function_a20b40a12195dad1(level.var_8917de2e90988249.var_b8a81212f5cac515[0], [player]);
      }

      objidpoolmanager::objective_playermask_hidefrom(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0], player);
      break;
    case #"hash_cf84b0041cf92be5":
      if(level.var_8917de2e90988249) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_8917de2e90988249.var_b8a81212f5cac515[0], player);
      }

      if(level.var_13e98c5e13dc55f5) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0], player);
      }

      if(level.var_cea3d20fc4af331f) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_cea3d20fc4af331f.var_b8a81212f5cac515[0], player);
      }

      if(level.var_b31be9ee920fbdff) {
        objidpoolmanager::objective_playermask_addshowplayer(level.var_b31be9ee920fbdff.var_b8a81212f5cac515[0], player);
      }

      break;
    case #"hash_c5eb1d6c938c1863":
      if(level.var_8917de2e90988249) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_8917de2e90988249.var_b8a81212f5cac515[0], player);
      }

      if(level.var_cea3d20fc4af331f) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_cea3d20fc4af331f.var_b8a81212f5cac515[0], player);
      }

      break;
    case #"hash_b107b5547c755d23":
      if(level.var_8917de2e90988249) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_8917de2e90988249.var_b8a81212f5cac515[0], player);
      }

      if(level.var_cea3d20fc4af331f) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_cea3d20fc4af331f.var_b8a81212f5cac515[0], player);
      }

      objidpoolmanager::objective_playermask_addshowplayer(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0], player);
      break;
  }

  wait 1;

  switch (direction) {
    case #"hash_5be0e07fd816af73":
      wait 3;
      break;
    case #"hash_cf84b0041cf92be5":
      break;
    case #"hash_b107b5547c755d23":
      break;
  }

  player.var_fb519c05c30024ad fadeovertime(0.5);
  player.var_fb519c05c30024ad.alpha = 0;
  wait 0.5;

  if(isDefined(player.var_fb519c05c30024ad)) {
    player.var_fb519c05c30024ad destroy();
  }

  player coop::function_bc948fc39bbbb4bc(0, "scorpio_interior_teleport");
}

function function_5ab742fe8ba45b97() {
  if(!isDefined(self.var_b7d8e725ca94bfe7) || self.var_b7d8e725ca94bfe7.size == 32) {
    self.var_b7d8e725ca94bfe7 = [];
  }

  do {
    random_index = randomint(32);
    var_2cc7e8755c05277a = arraycontains(self.var_b7d8e725ca94bfe7, random_index);
  }
  while(var_2cc7e8755c05277a);

  self.var_b7d8e725ca94bfe7[self.var_b7d8e725ca94bfe7.size] = random_index;
  row = mod(random_index, 8);
  column = floor(random_index / 8);
  var_b5f0c8a094be95cc = row * 32;
  var_7f52db2b7d6550c1 = column * 32 - 48;
  return self.origin + (var_b5f0c8a094be95cc * -1, var_7f52db2b7d6550c1, 0);
}

function function_b8aaffd90604a998() {
  self endon(#"death_or_disconnect");
  prev = self.attackeraccuracy;
  self.attackeraccuracy = 0.1;
  wait 3;
  self.attackeraccuracy = prev;
}

function function_4ccfe5db46592cce(time) {
  self skydive_beginfreefall();
  wait time;

  if(!self.var_e39ecdb6e8092826 && !self.isjuggernaut) {
    self skydive_setdeploymentstatus(1);
  }

  self skydive_deployparachute();
}

function function_d18922029b43b1d9() {}

function function_16e25cf5a8130a2b(var_a4c086caa1cbfd68, struct_targetname, radius = 500, var_41c91f0196923af0, var_310c26e7749060f2) {
  if(isDefined(struct_targetname)) {
    var_42fed9b979bc026e = utility::getStruct(struct_targetname, "targetname");
    origin = var_42fed9b979bc026e.origin;
  } else {
    origin = var_310c26e7749060f2;
  }

  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb(var_a4c086caa1cbfd68, origin, radius, 1, 0, 1, 0);

  if(isDefined(var_41c91f0196923af0)) {
    function_1a9d724a960fa19d(requestid, var_41c91f0196923af0, 1);
  }

  ai_spawn_director::function_71b3c575c1426546(requestid, &function_a4967d2a02b0f84f);
  return requestid;
}

function function_a4967d2a02b0f84f(requestid, userdata, agent, data) {
  if(getdvarint(@ "hash_24890fbfc9921ecf", 0)) {
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  } else {
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  }

  agent.var_6fb8224240879ded = 1;
  agent thread function_64a4f98a1cf46f4a();
}

function function_3ab44dc162e539e3(plate, var_e5d70aa9da44258b, radius = 10, var_9c12fd3d9f1ec14c) {
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_interior_mini_bosses", plate.origin, radius, 1, 0, 1, 0);
  function_1a9d724a960fa19d(requestid, "juggerbot", 1);
  function_64ac8c4e752f4dca(requestid, 0);
  userdata = spawnStruct();
  userdata.plate = plate;
  userdata.var_e5d70aa9da44258b = var_e5d70aa9da44258b;
  userdata.var_9c12fd3d9f1ec14c = var_9c12fd3d9f1ec14c;
  userdata.activity_instance = self;
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_c646215cb4a6c9f9, userdata);
}

function function_c646215cb4a6c9f9(requestid, userdata, agent, data) {
  if(getdvarint(@ "hash_24890fbfc9921ecf", 0)) {
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  } else {
    agent namespace_6280c51a6036a58a::function_5bc0e59d126a6295("difficulty5");
  }

  agent.goalradius = 0;
  agent.var_6fb8224240879ded = 1;
  agent setgoalpos(agent.origin, 0);
  agent.var_ee914ad666562200 = 1;
  agent.var_e94a0381e288005e = #"activity_scorpio_interior";
  agent thread function_1876319e9855a896(userdata.activity_instance, userdata.plate, userdata.var_e5d70aa9da44258b, userdata.var_9c12fd3d9f1ec14c);
  agent thread function_64a4f98a1cf46f4a();
}

function function_1876319e9855a896(activity_instance, plate, var_e5d70aa9da44258b, var_9c12fd3d9f1ec14c) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self waittill(#"death");

  var_c8d0a5fdd1f63225 = getdvarint(@ "hash_2b0a5fd8739106f3", 0) > 0 ? getdvarint(@ "hash_2b0a5fd8739106f3", 0) : undefined;
  var_714614659284a59 = getdvarint(@ "hash_c8828047fca3c2bf", 0) > 0 ? getdvarint(@ "hash_c8828047fca3c2bf", 0) : undefined;

  activity_instance thread function_9afe5402a61287d8(plate, var_e5d70aa9da44258b, var_c8d0a5fdd1f63225, var_714614659284a59, var_9c12fd3d9f1ec14c);
}

function function_c57852382dfb190f(var_310c26e7749060f2, var_b7e6d2d89bfacd6 = 3000) {
  activity_instance = self;
  requestid = activity_instance namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_interior_cradle_flood_fill_slow", var_310c26e7749060f2, var_b7e6d2d89bfacd6, 1, 0, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_109193043646d91f, var_310c26e7749060f2);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_e55f83ff5fb3d46c, activity_instance);
}

function function_6800cc05941b805d(var_310c26e7749060f2, var_b7e6d2d89bfacd6 = 3000) {
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_interior_cradle_flood_fill", var_310c26e7749060f2, var_b7e6d2d89bfacd6, 1, 0, 1, 0);
  ai_spawn_director::function_71b3c575c1426546(requestid, &function_109193043646d91f, var_310c26e7749060f2);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_cea8c313da9834c4);
}

function function_109193043646d91f(requestid, var_310c26e7749060f2, agent, data) {
  agent forcethreatupdate();
  agent function_fa32376aaa88a7a2(var_310c26e7749060f2, 1750);

  if(getdvarint(@ "hash_24890fbfc9921ecf", 0)) {
    agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty5");
  } else {
    agent ob_story_mission_utils::function_b29ff7916234a2b5("difficulty_darkaether");
  }

  agent.var_6fb8224240879ded = 1;
  agent val::set("scorpio_interior", "allow_unreachable_attack", 0);
  agent thread function_64a4f98a1cf46f4a();
}

function function_e55f83ff5fb3d46c(requestid, activity_instance) {
  if(activity_instance.var_dc364191fb7909d1) {
    return true;
  }

  return false;
}

function function_cea8c313da9834c4(requestid, userdata) {
  return false;
}

function function_f4a2165e67098089(var_310c26e7749060f2, var_b7e6d2d89bfacd6 = 100, var_41c91f0196923af0) {
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_interior_mini_bosses", var_310c26e7749060f2, var_b7e6d2d89bfacd6, 1, 0, 1, 0);

  if(isDefined(var_41c91f0196923af0)) {
    function_1a9d724a960fa19d(requestid, var_41c91f0196923af0, 1);
  }

  ai_spawn_director::function_71b3c575c1426546(requestid, &function_109193043646d91f, var_310c26e7749060f2);
}

function function_e823decaef9241ff(plate, radius = 3000) {
  requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:sat_ob_scorpio_plate_flood_fill", plate.origin, radius, 1, 0, 1, 0);
  ai_spawn_director::function_c99d360d62c49a9c(requestid, &function_9a25c5792baf887b, plate);
  ai_spawn_director::function_53289c032f506bb1(requestid, &function_7c699759ecc04b8c, plate);

  if(isDefined(plate.targetname)) {
    function_1a9d724a960fa19d(requestid, plate.targetname, 1);
  }

  ai_spawn_director::function_71b3c575c1426546(requestid, &function_a4967d2a02b0f84f, plate.goal_volume);
}

function function_9a25c5792baf887b(requestid, plate) {
  if(plate.should_spawn) {
    plate.should_spawn = 0;
    return 1;
  }
}

function function_7c699759ecc04b8c(requestid, plate) {
  if(plate.var_2c45ba8286e266cc) {
    return 1;
  }
}

function function_67d2590205e336ce() {
  namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
}

function function_64a4f98a1cf46f4a() {
  agent = self;
  agent endon(#"death");
  agent val::set("scorpio_interior_agent", "ignoreall", 1);
  wait 1.5;
  agent val::set("scorpio_interior_agent", "ignoreall", 0);
}

function function_54b1ff48400175ac() {}

function function_2bc277f044e466f0(var_9273225410ea7efc, var_c9dbc79084727092) {
  if(var_9273225410ea7efc) {
    level.var_8f9eeed8f396fb6 = var_c9dbc79084727092;
    utility::flag_set("scorpio_completed");
    level thread function_4294db942ef85db4();
    level thread function_1c0b9c628c1901c7();
    thread function_67d2590205e336ce();

    foreach(player in level.var_8f9eeed8f396fb6) {
      player hud_message::showsplash(#"hash_30831df648ddc685");
    }

    return;
  }

  level.var_12293405e87c42f3 notify(#"hash_895dcfb688c89458");
  overlord::playevent("scorpio_activity_fail", level.var_8f9eeed8f396fb6);
  hud_util::showsplashtoall(#"sat_ob_scorpio_interior_failure");
  level thread namespace_a7a9f4ecc1918e3e::function_3f2c28196579d5d0();

  foreach(player in var_c9dbc79084727092) {
    level thread teleport_player(player, "exit");
  }

  wait 2;
  level.var_12293405e87c42f3 notify(#"hash_18cd2e6280f3513f");
  function_3a22b14351a99ac7();
}

function function_1c0b9c628c1901c7() {
  spawn_loc = utility::getStruct("scorpio_interior_head_loot_spawn", "targetname");

  if(!spawn_loc) {
    spawn_loc = utility::getStruct("scorpio_interior_head_teleport_exit", "targetname");
    spawn_loc.origin += (100, 0, 0);
  }

  spawnoptions = {
    #critical: 1, #var_18608bd8660b3a19: 0, #var_cce4312374b1b531: level.gametypebundle.var_cce4312374b1b531, #dropradiusscale: 1, #var_8d4f327170228364: 0, #var_23d3495c57d61bdf: 0, #baseangles: spawn_loc.angles, #baseorigin: spawn_loc.origin, #spawnpositionindex: 0
  };
  var_bd75156fd543ad1b = common_item::function_61c2c0251e742ffd(%"hash_44b1a671abff99a8", undefined, spawnoptions);
  wait 0.5;
  var_e225b61db528dcb6 = common_item::function_61c2c0251e742ffd(%"hash_2d9fa775d787f4aa", undefined, spawnoptions);
  wait 1;
  level.var_8917de2e90988249 = spawnStruct();
  level.var_8917de2e90988249 ob_story_mission_utils::function_b9cb179f9577f32a(var_bd75156fd543ad1b.origin, 16, level.var_8f9eeed8f396fb6, "sat_ob_objectivemarker_storymissionmain", 1, 1, 1);
  wait 1;
  utility::flag_set("scorpio_exotic_loot_spawned");
}

function function_4cc83cf20b24eb9f() {
  Core = getentitylessscriptablearray("scorpio_interior_core", #script_noteworthy)[0];
  spawnoptions = {
    #var_cce4312374b1b531: level.gametypebundle.var_cce4312374b1b531, #Core: Core, #dropradiusscale: 1.2, #baseangles: Core.angles, #baseorigin: Core.origin - (0, 0, 500), #spawnpositionindex: 0
  };
  common_item::function_577fe3f000fcb275(0.2, 50, %"hash_6140def539ff3c3c", spawnoptions);
}

function function_8113a980bd5b4fa3() {}

function function_4294db942ef85db4() {
  Core = getentitylessscriptablearray("scorpio_interior_core", #script_noteworthy)[0];
  Core setscriptablepartstate("health", "inactive");
  Core setscriptablepartstate("base", "destroyed");
  var_28c0f3bbf2da71ae = getEntArray("red_pylon_lights", #script_noteworthy);

  foreach(var_c901fb28591965e9 in var_28c0f3bbf2da71ae) {
    var_c901fb28591965e9 setlightintensity(0);
  }

  shield = getentitylessscriptablearray("scorpio_interior_core_shield", #script_noteworthy)[0];
  shield setscriptablepartstate("model", "hidden");
  shield setscriptablepartstate("health", "inactive");
  var_da2ca5ceb5675eea = getEnt("scorpio_interior_portal_head_entrance", #targetname);
  wait 1;
  overlord::playevent("scorpio_core_destroyed", level.var_8f9eeed8f396fb6);
  utility::flag_wait("scorpio_exotic_loot_spawned");
  Core thread function_593d91288abab644(var_da2ca5ceb5675eea);
  var_1f080de5db107557 = utility::getStruct("scorpio_interior_head_launch_interact", "targetname");
  level.var_13e98c5e13dc55f5 = var_1f080de5db107557;
  level.var_13e98c5e13dc55f5 ob_story_mission_utils::function_b9cb179f9577f32a(level.var_13e98c5e13dc55f5.origin, 4, level.var_8f9eeed8f396fb6, "sat_ob_objectivemarker_exfil", 0, 0, 1);
  level.var_13e98c5e13dc55f5 objidpoolmanager::function_373aaf492aabde6f(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0], 252, 230, 19);
  level.var_13e98c5e13dc55f5 ob_story_mission_utils::function_bf67716fb8dfd3d4(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0]);
  level thread scorpio_headlaunch_prep_countdown();
  wait 30;
  level.var_12293405e87c42f3 utility::playsoundontag("dx_wc_scor_lext_tacb_headunitpreparingfor", "J_Head");
  overlord::playevent("scorpio_headlaunch_ready", level.var_8f9eeed8f396fb6);
  var_77e37d290e6db924 = interaction::register_interact(var_1f080de5db107557.origin, 64, &function_af13aaf6012ade2, &"sat_ob_activities/scorpio_interior_launch");
  function_d0240f2363f2ab5a(var_77e37d290e6db924);
  level thread function_21396773a548e0ce(var_77e37d290e6db924);
}

function function_593d91288abab644(var_da2ca5ceb5675eea) {
  wait int(15);
  self setscriptablepartstate("base", "portal");
  trigger::makeenterexittrigger(var_da2ca5ceb5675eea, &function_cb8c3987330df7ba);
  level.var_cea3d20fc4af331f = spawnStruct();
  level.var_cea3d20fc4af331f ob_story_mission_utils::function_b9cb179f9577f32a(self.origin - (0, 0, 550), 0, level.var_8f9eeed8f396fb6, "sat_ob_objectivemarker_exfil", 0, 0, 1);
  level.var_cea3d20fc4af331f objidpoolmanager::function_373aaf492aabde6f(level.var_cea3d20fc4af331f.var_b8a81212f5cac515[0], 252, 230, 19);
}

function scorpio_headlaunch_prep_countdown() {
  level endon(#"scorpio_scene_stopped");
  level endon(#"scorpio_deleted");
  level endon(#"game_ended");
  level.var_e1565e5d789e4f77 = 30;

  foreach(player in level.var_8f9eeed8f396fb6) {
    player thread squad_notification::create("scorpio_headlaunch_prep_countdown", "scripted_widget_squad_notification_mp_sat_ob_low", level.var_e1565e5d789e4f77, undefined, &"sat_ob_activities/scorpio_headlaunch_prep");
  }

  while(level.var_e1565e5d789e4f77 > 0) {
    level.var_e1565e5d789e4f77 -= 1;
    wait 1;
  }

  level.var_e1565e5d789e4f77 = undefined;
  wait 1;

  foreach(player in level.var_8f9eeed8f396fb6) {
    player thread squad_notification::close("scorpio_headlaunch_prep_countdown");
  }
}

function function_21396773a548e0ce(var_77e37d290e6db924) {
  level.var_12293405e87c42f3 endon(#"head_launch_started");
  wait 40;
  var_77e37d290e6db924 delete();
  level thread function_5168eeb5fa95a515();
}

function function_af13aaf6012ade2(player) {
  level.var_12293405e87c42f3 notify(#"head_launch_started");
  level thread function_5168eeb5fa95a515();
  self playSound("evt_scorpio_head_button_press");
  self delete();
}

function function_5168eeb5fa95a515() {
  level endon(#"scorpio_scene_stopped");
  level endon(#"scorpio_deleted");
  level endon(#"game_ended");

  if(isDefined(level.var_12293405e87c42f3.var_4b28b33885579127)) {
    level.var_12293405e87c42f3.var_4b28b33885579127 delete();
  }

  level thread namespace_a7a9f4ecc1918e3e::function_3f2c28196579d5d0();
  level thread namespace_a7a9f4ecc1918e3e::function_50d2d399689da874();

  foreach(player in level.players) {
    function_558553ee01c73219(player);
  }

  level.var_12293405e87c42f3 utility::playsoundontag("dx_wc_scor_lext_tacb_headunitlaunchingin", "J_Head");
  overlord::playevent("scorpio_headlaunch_start", level.var_8f9eeed8f396fb6);
  wait 2;

  while(utility::flag("scorpio_in_attack_anim")) {
    waitframe();
  }

  level thread function_10efd27bd842e57b();
  level thread function_44ae31c2ab6f30c5();

  for(i = 0; i < 10; i++) {
    overlord::playevent("scorpio_headlaunch_" + string(10 - i), level.var_8f9eeed8f396fb6);

    iprintlnbold("<dev string:x10c>" + 10 - i);

    wait 1;
  }

  var_da2ca5ceb5675eea = getEnt("scorpio_interior_portal_head_entrance", #targetname);

  if(isDefined(var_da2ca5ceb5675eea)) {
    var_da2ca5ceb5675eea notify(#"hash_73537c07898a047a");
  }

  wait 2.3;

  foreach(player in level.var_8f9eeed8f396fb6) {
    if(player.var_b4dbe07d46b0d75b) {
      if(level.var_13e98c5e13dc55f5) {
        objidpoolmanager::objective_playermask_hidefrom(level.var_13e98c5e13dc55f5.var_b8a81212f5cac515[0], player);
      }

      player setclientomnvar(o "hash_8c462f1a5ce6a6cf", 1);
      player playersetgroundreferenceent(undefined);
      player thread function_8ebba56ebd93a22d();
      continue;
    }

    function_9fbddfbbf295038d(player);
    level thread teleport_player(player, "exit_forced");
  }

  level.var_12293405e87c42f3 notify(#"scorpio_headlaunch_complete");
  level.var_12293405e87c42f3 notify(#"head_launch_started");

  if(!utility::flag("scorpio_headlaunch_ready")) {
    level thread Scorpio::function_876f13f543032ce2();
  }

  utility::flag_set("scorpio_headlaunch_complete");
  wait 2;

  foreach(player in level.var_8f9eeed8f396fb6) {
    if(player.var_5cd415442d3a3551) {
      continue;
    }

    if(player.var_b4dbe07d46b0d75b && !player.var_f8582488fe61ed8b) {
      player.var_5cd415442d3a3551 = 1;
      level thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(player, #"hash_a796402786903f6");
      continue;
    }

    if(!player.var_b4dbe07d46b0d75b) {
      function_9fbddfbbf295038d(player);
      level thread teleport_player(player, "exit_forced");
    }
  }

  function_3a22b14351a99ac7();
}

function function_10efd27bd842e57b() {
  var_d9e94fd67f78e602 = ["dx_wc_scor_lext_tacb_ten", "dx_wc_scor_lext_tacb_nine", "dx_wc_scor_lext_tacb_eight", "dx_wc_scor_lext_tacb_seven", "dx_wc_scor_lext_tacb_six", "dx_wc_scor_lext_tacb_five", "dx_wc_scor_lext_tacb_four", "dx_wc_scor_lext_tacb_three", "dx_wc_scor_lext_tacb_two", "dx_wc_scor_lext_tacb_one"];
  level.var_12293405e87c42f3 utility::playsoundontag("evt_scorpio_head_pre_launch_ext", "J_Neck");

  for(i = 0; i < var_d9e94fd67f78e602.size; i++) {
    level.var_12293405e87c42f3 utility::playsoundontag(var_d9e94fd67f78e602[i], "J_Head");
    wait 1;
  }
}

function function_44ae31c2ab6f30c5() {
  foreach(player in level.var_8f9eeed8f396fb6) {
    player clearsoundsubmix("sat_mp_activity_scorpio_pre_launch_mute", 0.5);
    player playlocalsound("evt_scorpio_head_pre_launch_int");
  }

  utility::flag_set("flag_head_launch_started");
}

function function_171d33b6ba75f2fc() {
  if(utility::flag("flag_head_launch_started")) {
    var_d278bc6f6d871d03 = lookupsoundlength("evt_scorpio_head_pre_launch_int");
    self setsoundsubmix("sat_mp_activity_scorpio_pre_launch_mute", 0.5);
    wait var_d278bc6f6d871d03 / 1000;
    self clearsoundsubmix("sat_mp_activity_scorpio_pre_launch_mute", 0.5);
  }
}

function function_8ebba56ebd93a22d() {
  self endon(#"disconnect");
  self.var_f8582488fe61ed8b = 1;
  self.var_5cd415442d3a3551 = 1;

  if(!isDefined(self.var_fb519c05c30024ad)) {
    self.var_fb519c05c30024ad = newclienthudelem(self);
    self.var_fb519c05c30024ad.x = 0;
    self.var_fb519c05c30024ad.y = 0;
    self.var_fb519c05c30024ad setshader("black", 640, 480);
    self.var_fb519c05c30024ad.alignx = "left";
    self.var_fb519c05c30024ad.aligny = "top";
    self.var_fb519c05c30024ad.sort = 1;
    self.var_fb519c05c30024ad.horzalign = "fullscreen";
    self.var_fb519c05c30024ad.vertalign = "fullscreen";
    self.var_fb519c05c30024ad.alpha = 0;
    self.var_fb519c05c30024ad.foreground = 1;
    self.var_fb519c05c30024ad.archived = 0;
    self.var_fb519c05c30024ad.scramblerdisabled = 1;
  }

  self dontinterpolate();
  self unlink();
  self hidelegsandshadow();
  self playerhide();
  val::set("scorpio_headlaunch_cam", "freezecontrols", 1);
  val::set("scorpio_headlaunch_cam", "show_hud", 0);
  val::set("scorpio_headlaunch_cam", "interactions", 0);
  val::set("scorpio_headlaunch_cam", "allow_revive_teammate", 0);
  val::set("scorpio_headlaunch_cam", "damage", 0);
  val::set("scorpio_headlaunch_cam", "vehicle_use", 0);
  val::set("scorpio_headlaunch_cam", "crouch", 0);
  val::set("scorpio_headlaunch_cam", "gesture", 0);
  val::set("scorpio_headlaunch_cam", "allow_jump", 0);
  val::set("scorpio_headlaunch_cam", "killstreaks", 0);
  val::set("scorpio_headlaunch_cam", "melee", 0);
  val::set("scorpio_headlaunch_cam", "offhand_weapons", 0);
  val::set("scorpio_headlaunch_cam", "prone", 0);
  val::set("scorpio_headlaunch_cam", "sprint", 0);
  val::set("scorpio_headlaunch_cam", "supers", 0);
  val::set("scorpio_headlaunch_cam", "usability", 0);
  val::set("scorpio_headlaunch_cam", "weapon", 0);
  val::set("scorpio_headlaunch_cam", "allow_movement", 0);
  val::set("scorpio_headlaunch_cam", "fire", 0);
  val::set("scorpio_headlaunch_cam", "weapon_switch", 0);
  val::set("scorpio_headlaunch_cam", "ignoreme", 1);
  self setsoundsubmix("sat_mp_activity_scorpio_pre_launch_mute", 0.5);
  self.var_fb519c05c30024ad fadeovertime(0.7);
  self.var_fb519c05c30024ad.alpha = 1;
  level utility::flag_wait("play_head_launch_xcam");

  if(!utility::flag("scorpio_headlaunch_ready")) {
    self playxcam("sat_wc_cin_scorpio_head_launch_xcam", 0, level.var_484ef06c444dad6.origin, level.var_484ef06c444dad6.angles - (0, 90, 0));
    var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_head_launch_xcam");
  } else {
    switch (level.var_c1808a4a618b4b31) {
      case #"hash_df8d474a666c3a5b":
        self playxcam("sat_wc_cin_scorpio_path01_a_head_launch_end_xcam", 0, level.var_cca761f05769a6b1.origin, level.var_cca761f05769a6b1.angles);
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path01_a_head_launch_end_xcam");
        break;
      case #"hash_df8d484a666c3bee":
        self playxcam("sat_wc_cin_scorpio_path01_b_head_launch_end_xcam", 0, (-1390.93, -29410.9, 4628.5), (0, 0, 0));
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path01_b_head_launch_end_xcam");
        break;
      case #"hash_df8d494a666c3d81":
        self playxcam("sat_wc_cin_scorpio_path01_c_head_launch_end_xcam", 0, (9409.88, -42439.6, 5890.95), (0, 0, 0));
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path01_c_head_launch_end_xcam");
        break;
      case #"hash_e8e19c4a6bd0f26a":
        self playxcam("sat_wc_cin_scorpio_path02_a_head_launch_end_xcam", 0, level.var_cca761f05769a6b1.origin, level.var_cca761f05769a6b1.angles);
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path02_a_head_launch_end_xcam");
        break;
      case #"hash_e8e19b4a6bd0f0d7":
        self playxcam("sat_wc_cin_scorpio_path02_b_head_launch_end_xcam", 0, (31823, 16593.3, 5329.44), (0, 0, 0));
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path02_b_head_launch_end_xcam");
        break;
      case #"hash_e8e19a4a6bd0ef44":
        self playxcam("sat_wc_cin_scorpio_path02_c_head_launch_end_xcam", 0, (16760, 17241.7, 4531.61), (0, 0, 0));
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_path02_c_head_launch_end_xcam");
        break;
      default:
        self playxcam("sat_wc_cin_scorpio_head_launch_xcam", 0, level.var_484ef06c444dad6.origin, level.var_484ef06c444dad6.angles);
        var_c1bb0e74c826ba55 = getxcamlength("sat_wc_cin_scorpio_head_launch_xcam");
        break;
    }
  }

  self.var_fb519c05c30024ad fadeovertime(1.5);
  self.var_fb519c05c30024ad.alpha = 0;
  wait 1.7;

  if(isDefined(self.var_fb519c05c30024ad)) {
    self.var_fb519c05c30024ad destroy();
  }

  if(var_c1bb0e74c826ba55 > 0 && var_c1bb0e74c826ba55) {
    wait var_c1bb0e74c826ba55 - 4.3;
  } else {
    wait 6.5;
  }

  thread namespace_3a2a361a08f89b78::function_7945ba0143ab037d(self, #"hash_a796402786903f6");
}

function function_33f683982ef26701() {}

function function_74568e1a469e1eba(struct_targetname, var_b60496d5b429ae0f, var_dad609719caf0c21 = 0, var_6ea9e2b9c2a094a2 = undefined) {
  if(!isDefined(level.var_63e86bbd3cb81383)) {
    level.var_63e86bbd3cb81383 = throttle::throttle_initialize("loot_drop_script", 1, level.framedurationseconds);
  }

  var_4bafb039caff5240 = utility::getStructArray(struct_targetname, "targetname");

  if(var_4bafb039caff5240.size == 0) {
    return;
  }

  foreach(var_fe68cd50dcda7fdc in var_4bafb039caff5240) {
    var_eaa569a7b782818 = undefined;
    throttle::throttle_wait_in_queue(level.var_63e86bbd3cb81383, var_fe68cd50dcda7fdc);

    if(var_dad609719caf0c21) {
      var_cbaf484f2135e080 = common_item::function_bc5ff2958b71a708(var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles);
    } else {
      var_cbaf484f2135e080 = common_item::function_65c7b093a7001815(var_fe68cd50dcda7fdc.origin, var_fe68cd50dcda7fdc.angles);
    }

    var_cbaf484f2135e080.var_90cdc5dbcd319e5d = 1;
    var_cbaf484f2135e080.var_fd47e835523b473f = 1;
    var_cbaf484f2135e080.var_8d4f327170228364 = 1;
    var_cbaf484f2135e080.dropradiusscale = 0;
    var_cbaf484f2135e080.var_23d3495c57d61bdf = 1;
    var_cbaf484f2135e080.var_f25da776b853019d = var_6ea9e2b9c2a094a2;
    var_5b97ae4b727ee516 = strtok(var_fe68cd50dcda7fdc.script_noteworthy, ",");

    if(isstartstr(var_5b97ae4b727ee516[0], "zm_") || isstartstr(var_5b97ae4b727ee516[0], "ob_")) {
      var_d241a1b4b17516e6 = undefined;
      var_add573b009e9c6de = var_5b97ae4b727ee516[0];

      if(isDefined(var_5b97ae4b727ee516[1])) {
        var_456230307237d211 = var_5b97ae4b727ee516[1];

        if(isDefined(var_5b97ae4b727ee516[2]) && utility::cointoss()) {
          var_456230307237d211 = var_5b97ae4b727ee516[2];
        }

        var_add573b009e9c6de = var_5b97ae4b727ee516[0] + "_" + var_456230307237d211;
      }

      var_d241a1b4b17516e6 = getscriptbundle("itemspawnentry:" + var_add573b009e9c6de);

      if(isDefined(var_d241a1b4b17516e6)) {
        var_eaa569a7b782818 = item_weapon::function_b960bc85ea91de14(var_d241a1b4b17516e6, var_cbaf484f2135e080);
      }
    } else {
      switch (var_5b97ae4b727ee516[0]) {
        case #"hash_98dcd2e7e7e3c632":
        case #"hash_fa18d2f6bd57925a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_ar_";
          break;
        case #"hash_589e620d9c37ef93":
        case #"hash_fa0ed9f6bd4f4e9a":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_dm_";
          break;
        case #"hash_ba39cac9c099d4f1":
        case #"hash_fa27bdf6bd62aa3e":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_la_";
          break;
        case #"hash_2f2d546c2247838f":
        case #"hash_bb3bd3f7cd7a8a5c":
        case #"hash_fa27b9f6bd62a3f2":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_lm_";
          break;
        case #"hash_40a94c5d9e4e265b":
        case #"hash_fa24ddf6bd609e07":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_me_";
          break;
        case #"hash_719417cb1de832b6":
        case #"hash_fa4dbdf6bd80bf52":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_pi_";
          break;
        case #"hash_23209741b93850b5":
        case #"hash_fa50b4f6bd82efbe":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sh_";
          break;
        case #"hash_900cb96c552c5e8e":
        case #"hash_fa50b9f6bd82f79d":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sm_";
          break;
        case #"hash_6191aaef9f922f96":
        case #"hash_fa50b6f6bd82f2e4":
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_sn_";
          break;
        default:
          var_9cb62c92f7bfc852 = "ob_sat_items_weapons_";
          break;
      }

      var_456230307237d211 = "base";

      if(isDefined(var_5b97ae4b727ee516[1])) {
        var_456230307237d211 = var_5b97ae4b727ee516[1];

        if(isDefined(var_5b97ae4b727ee516[2]) && utility::cointoss()) {
          var_456230307237d211 = var_5b97ae4b727ee516[2];
        }
      }

      var_eaa569a7b782818 = common_item::function_38cde6a6acb68ea6(var_9cb62c92f7bfc852 + var_456230307237d211, 1, var_cbaf484f2135e080);
    }

    if(isDefined(var_eaa569a7b782818)) {
      ammo_count = undefined;

      if(isDefined(var_fe68cd50dcda7fdc.script_ammo_clip)) {
        ammo_count = var_fe68cd50dcda7fdc.script_ammo_clip;
      } else if(isDefined(var_fe68cd50dcda7fdc.script_ammo_extra)) {
        ammo_count = var_fe68cd50dcda7fdc.script_ammo_extra;
      }

      if(isDefined(ammo_count)) {
        if(isarray(var_eaa569a7b782818)) {
          foreach(wpn in var_eaa569a7b782818) {
            wpn.weaponstockammo = ammo_count;
          }
        } else {
          var_eaa569a7b782818.weaponstockammo = ammo_count;
        }
      }
    }

    waitframe();
  }
}

function function_a0fe30748a0e428a() {
  self notify(#"hash_6ede9ae4d3217f77");
  self endon(#"hash_6ede9ae4d3217f77");

  while(true) {
    while(!getdvarint(@ "hash_50005837457e510e", 0)) {
      waitframe();
    }

    if(isDefined(level.var_12293405e87c42f3.var_4b28b33885579127)) {
      foreach(player in level.players) {
        level thread teleport_player(player, "entrance", level.var_12293405e87c42f3.var_4b28b33885579127);
      }
    }

    setDvar(@ "hash_50005837457e510e", 0);
    waitframe();
  }
}

function function_7ca4e7b4f1356575() {
  self notify(#"hash_946eb0bde4ebe7f");
  self endon(#"hash_946eb0bde4ebe7f");

  while(true) {
    while(!getdvarint(@ "hash_2c00fccac61f2089", 0)) {
      waitframe();
    }

    if(isDefined(level.var_12293405e87c42f3.var_4b28b33885579127)) {
      foreach(player in level.players) {
        level thread teleport_player(player, "head", undefined, "scorpio_interior_head_teleport_exit");
      }
    }

    setDvar(@ "hash_2c00fccac61f2089", 0);
    waitframe();
  }
}

function function_33d510965b079837() {
  level.var_8c664d386518fb1d = [];

  if(!utility::flag("scorpio_headlaunch_ready")) {
    cam_struct = spawnStruct();
    cam_struct.origin = level.var_12293405e87c42f3.origin + (-7282.63, 826.666, 3647.53);
    cam_struct.angles = (0, -13, 0);
    cam_struct.events = [["rotate", (-66.255, -35.255, 0), 4.6, 3.2]];
    cam_struct.cam = utility::spawn_tag_origin(cam_struct.origin, cam_struct.angles);
    level.var_8c664d386518fb1d[level.var_8c664d386518fb1d.size] = cam_struct;
  } else {
    cam_struct = spawnStruct();
    cam_struct.origin = level.var_12293405e87c42f3.origin + (-7282.63, 826.666, 3647.53);
    cam_struct.angles = (10, -13, 0);
    cam_struct.events = [["rotate", (-92.255, -55.255, 0), 2.3, 1.8]];
    cam_struct.cam = utility::spawn_tag_origin(cam_struct.origin, cam_struct.angles);
    level.var_8c664d386518fb1d[level.var_8c664d386518fb1d.size] = cam_struct;
  }

  cam_struct = spawnStruct();
  cam_struct.origin = level.var_12293405e87c42f3.origin + (-5954.82, -1814.68, 3553.53);
  cam_struct.angles = (-5, -5, 0);
  cam_struct.events = [["move", (-8508.8, -6176.34, 3553.53), 2.5, 1, 1, 1], ["rotate", (0, 20, 0), 2, 1.8]];
  cam_struct.cam = utility::spawn_tag_origin(cam_struct.origin, cam_struct.angles);
  level.var_8c664d386518fb1d[level.var_8c664d386518fb1d.size] = cam_struct;

  if(!utility::flag("scorpio_headlaunch_ready")) {
    cam_struct = spawnStruct();
    cam_struct.origin = level.var_12293405e87c42f3.origin + (-1229, -2165, 5100);
    cam_struct.angles = (0, 66, 0);
    cam_struct.events = [["move", (-2401.53, -4042.71, 10859.5), 5.5, 1.8, 0, 4], ["rotate", (66, 66, 0), 3.5, 2]];
    cam_struct.cam = utility::spawn_tag_origin(cam_struct.origin, cam_struct.angles);
    level.var_8c664d386518fb1d[level.var_8c664d386518fb1d.size] = cam_struct;
    return;
  }

  cam_struct = spawnStruct();
  cam_struct.origin = level.var_12293405e87c42f3.origin + (-3206, -2185, 5100);
  cam_struct.angles = (41, 26, 0);
  cam_struct.events = [["move", (-5418.87, -4058.71, 10825.1), 4.3, 1.6, 0, 2], ["rotate", (60, 26, 0), 3.5, 1.5]];
  cam_struct.cam = utility::spawn_tag_origin(cam_struct.origin, cam_struct.angles);
  level.var_8c664d386518fb1d[level.var_8c664d386518fb1d.size] = cam_struct;
}

function function_1ffde025f55c515c() {
  return utility::array_random(level.var_8c664d386518fb1d);
}

function function_3b0ebed7f303112a() {
  while(true) {
    sphere(level.var_12293405e87c42f3.origin + (-7282.63, 826.666, 3647.53), 30, (1, 0, 0), 0, 30);
    sphere(level.var_12293405e87c42f3.origin + (-5954.82, -1814.68, 3553.53), 30, (0, 1, 0), 0, 30);
    sphere(level.var_12293405e87c42f3.origin + (-1229, -2165, 5100), 30, (0, 0, 1), 0, 30);
    utility::draw_angles((0, -13, 0), level.var_12293405e87c42f3.origin + (-7282.63, 826.666, 3647.53), (1, 0, 0), 20, 30);
    utility::draw_angles((-5, -5, 0), level.var_12293405e87c42f3.origin + (-5954.82, -1814.68, 3553.53), (0, 1, 0), 20, 30);
    utility::draw_angles((0, 66, 0), level.var_12293405e87c42f3.origin + (-1229, -2165, 5100), (0, 0, 1), 20, 30);
    waitframe();
  }
}

function function_ab4fd057c22bd33d() {
  if(level.var_8c664d386518fb1d) {
    foreach(cam in level.var_8c664d386518fb1d) {
      cam.cam delete();
    }

    level.var_8c664d386518fb1d = undefined;
  }
}

function function_95dcb81c7eb06e38() {
  var_b0ecd5597030bd21 = 1;

  foreach(event in self.events) {
    thread function_d2a32da27b90f3cc(event);

    if(var_b0ecd5597030bd21 < event[2]) {
      var_b0ecd5597030bd21 = event[2];
    }
  }

  wait var_b0ecd5597030bd21;
}

function function_d2a32da27b90f3cc(event) {
  if(event[3]) {
    wait event[3];
  }

  if(!event[4]) {
    event[4] = 0;
  }

  if(!event[5]) {
    event[5] = 0;
  }

  switch (event[0]) {
    case #"hash_49c181c60054bd6a":
      self.cam rotateTo(event[1], event[2], event[4], event[5]);
      break;
    case #"hash_ecb83a34dd571174":
      self.cam moveTo(level.var_12293405e87c42f3.origin + event[1], event[2], event[4], event[5]);
      break;
    case #"hash_92bcabbf88850fb2":
      self.cam unlink();
    default:
      break;
  }

  wait event[2];
}

function private debug_draw(entity, string, radius, color, duration) {
  me = level.players[0];
  me thread function_2d00434794f820cb(entity, string, radius, color, duration);
}

function private function_2d00434794f820cb(entity, string, radius, color, duration) {
  if(!isDefined(radius)) {
    radius = 64;
  }

  if(!isDefined(color)) {
    color = (1, 0, 0);
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  entity endon(#"death");
  end_time = duration ? gettime() + duration * 1000 : undefined;

  while(true) {
    waitframe();

    if(!(getdvarint(@ "hash_18d4e8510a206a0d", 0) > 0)) {
      continue;
    }

    if(!entity) {
      break;
    }

    if(end_time && gettime() >= end_time) {
      break;
    }

    sphere(entity.origin, radius, color);
    var_a205b7e53c843246 = string;

    if(end_time) {
      remain = int((end_time - gettime()) / 100) / 10;
      var_a205b7e53c843246 += "<dev string:x11d>" + remain + "<dev string:x120>";
    }

    print3d(entity.origin, var_a205b7e53c843246, color);
  }
}

# /