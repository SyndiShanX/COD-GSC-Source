/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ec83a8d93585fd4.gsc
*********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_db04b2f76e8255eb;

function private autoexec __init__system__() {
  system::register(#"sculpture", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("sculpture", &function_21f317c5eb3de00c, &function_6d4c76030e2c3b28);
  utility::add_fx("ztron_hive_exp", "vfx_sat_zm_parasite_hive_exp_ztron");
  namespace_e1711960173e16b5::registerchallenge("sculpture", "sculpture", &function_3100332d4c53789f, &function_d431b862f6bde889, 1, &function_2256d9d6eea3e144);
}

function function_c8c3a7fe33fcd15a() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("racing2");
    }
  }
}

function function_8c12d157034599d0() {
  level endon(#"ztron_game_is_over");
  level utility::flag_set("arena_hold_teleporter");

  if(!level.ztron.var_95d8c7a469393957) {
    level.ztron.var_3678ff7453f3c5cf = "slayer_arena_activated";
    level waittill(#"hash_824e1ffce3b44832");
    level notify(#"hash_de7231834b51fa26");
  } else {
    level.ztron.var_3678ff7453f3c5cf = "slayer_intro_done";
    level waittill(#"slayer_intro_done");
    level.ztron.var_3678ff7453f3c5cf = undefined;
  }

  level utility::flag_clear("arena_hold_teleporter");
}

function function_93db9b03e1fe239b() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_d0972e445894306d = 1200;
    return;
  }

  note = level utility::waittill_any_return("teleporter_being_opened");
  level thread function_8c12d157034599d0();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("beta", "sculpture");
  level waittill(#"slayer_intro_done");
}

function function_3100332d4c53789f() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("parasite");
}

function function_d431b862f6bde889() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_2256d9d6eea3e144() {
  chance = 5;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 3;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_21f317c5eb3de00c() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("sculpture", "Snow", 3, "round_about_to_start", 8);
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("sculpture", "Wetness", 5, "round_about_to_start", 8);
  level thread function_93db9b03e1fe239b();
  level thread function_c8c3a7fe33fcd15a();
}

function function_6d4c76030e2c3b28() {}

function private function_cf8ecd407cae580() {
  var_36d3395367cc6fb1 = 0;

  foreach(var_7e353cef0f17ad98 in self.var_a6c2ecbe31137bd1) {
    if(function_538ae779e2438090(var_7e353cef0f17ad98)) {
      var_36d3395367cc6fb1++;
    }
  }

  return var_36d3395367cc6fb1 == 0;
}

function private function_538ae779e2438090(var_7e353cef0f17ad98) {
  return isDefined(var_7e353cef0f17ad98.script_model);
}

function private function_2248726c4c9b668a() {
  self waittill(#"hash_65a8516cfa4a7b0e");
  self.var_2d9687bd0601271a = undefined;

  foreach(var_7e353cef0f17ad98 in self.var_a6c2ecbe31137bd1) {
    var_7e353cef0f17ad98.var_2d8041df79adb2db = undefined;
  }
}

function private function_a8fcca908fcebd80() {
  self endon(#"hash_65a8516cfa4a7b0e");

  while(true) {
    level waittill(#"round_about_to_start");
    var_a6c2ecbe31137bd1 = arrayrandomize(self.var_a6c2ecbe31137bd1);

    for(i = 0; i < 2; i++) {
      if(i < var_a6c2ecbe31137bd1.size) {
        var_7e353cef0f17ad98 = var_a6c2ecbe31137bd1[i];
        var_7e353cef0f17ad98.var_2d8041df79adb2db = gettime() + 3000;
        namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(#"enemy_spawner", #"create", var_7e353cef0f17ad98, 0);
        var_7e353cef0f17ad98 thread function_17889e147d733413();
      }
    }
  }
}

function private function_17889e147d733413() {
  self notify(#"hash_ef5952920b1b143c");
  self endon(#"hash_ef5952920b1b143c");
  arena = level.ztron.var_9b6f9b0f3846ad94;
  arena endon(#"hash_65a8516cfa4a7b0e");
  self waittill(#"destroy_hazard");
  arena thread function_13a74c3dc6482cb5(self.origin);
}

function private function_13a74c3dc6482cb5(position) {
  position = getgroundposition(position, 10);
  var_93ff90e663fd2b4f = utility::spawn_model("tag_origin", position);
  var_93ff90e663fd2b4f.trigger = spawn("trigger_radius", position, 0, 64, 64);
  playFXOnTag(utility::getfx("ztron_hive_exp"), var_93ff90e663fd2b4f, "tag_origin");
  var_93ff90e663fd2b4f thread function_75766ccd629ede03();
  level utility::waittill_any_timeout(8, "ztron_exit_taken", "ztron_teleporter_taken");
  stopFXOnTag(utility::getfx("ztron_hive_exp"), var_93ff90e663fd2b4f, "tag_origin");
  var_93ff90e663fd2b4f namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
}

function private function_75766ccd629ede03() {
  self notify(#"hash_e09b8974606511d5");
  self endon(#"hash_e09b8974606511d5");
  self endon(#"death");
  self.trigger endon(#"death");

  while(true) {
    if(getdvarint(@ "hash_3bdb62af4e924e0f", 0) && isDefined(self.trigger)) {
      drawtrigger(self.trigger, (1, 0, 0), 0, 30, 0, (1, 0, 0));
    }

    if(!isDefined(self.trigger)) {
      break;
    }

    foreach(player in level.players) {
      if(isDefined(player.ztron.vehicle)) {
        continue;
      }

      if(!player istouching(self.trigger)) {
        continue;
      }

      player thread namespace_5dacfe5e65973b06::function_1dc834c65d7c8ea(3, 0.5);
    }

    wait 0.1;
  }
}