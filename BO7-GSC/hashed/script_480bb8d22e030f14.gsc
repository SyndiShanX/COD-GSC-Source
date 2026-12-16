/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_480bb8d22e030f14.gsc
**********************************************/

#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_boss_fight.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\damage;

#namespace namespace_a2abfabbd7a982fc;

function function_a110c6bb969aea4d(var_844a74aceafb732f) {
  level endon(#"game_ended");

  foreach(index, var_576d220b01160c72 in level.var_d61ad599a05754c7.var_dd5147eb36a3795b) {
    var_576d220b01160c72.var_ce48f2c047f39d9 = index;
    var_576d220b01160c72 thread function_8bae66641a0bec2();
  }

  thread zm_quest::update_guidance([[level.var_d61ad599a05754c7.var_dd5147eb36a3795b[0].var_6b70d581e6e6843c[0]], [level.var_d61ad599a05754c7.var_dd5147eb36a3795b[1].var_6b70d581e6e6843c[0]], [level.var_d61ad599a05754c7.var_dd5147eb36a3795b[2].var_6b70d581e6e6843c[0]]], #"hash_89e7be40d85af903", #"hash_2779cf97f29bfbe7");
}

function function_8bae66641a0bec2() {
  level endon(#"game_ended");
  var_cb675ba16ad4fc66 = [];

  foreach(index, var_d5cfbfa108129a4e in self.var_6b70d581e6e6843c) {
    var_d5cfbfa108129a4e.var_249142089c8ead8b = self;
    var_d5cfbfa108129a4e thread function_2605e805cf8b8cc6(level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_2"].var_d912e26b01baf2bf, level.var_d61ad599a05754c7.var_13479f929b9bc1de["phase_2"].var_ba1a99d9d41baedb, var_d5cfbfa108129a4e.targetname + string(index));
    var_cb675ba16ad4fc66[var_cb675ba16ad4fc66.size] = var_d5cfbfa108129a4e.targetname + string(index);
  }

  level utility::flag_wait_all_array(var_cb675ba16ad4fc66);
  self.var_e61c44d82036fd3e = 1;
  namespace_cace12b3d18a26e6::function_3176083662ac618d(0);
}

function function_2605e805cf8b8cc6(var_f93a08c86c2cd513, var_f942691f0182b60d, str_flag) {
  level endon(#"game_ended");
  self.var_f109c8ae1b7b81e0 = 0;
  self.var_65e18da5b1320c72 = utility::spawn_model("sat_zm_mantis_papq_knot", self.origin);
  self.var_65e18da5b1320c72 setscriptablepartstate("body", "locked");
  self.var_65e18da5b1320c72 thread damage::monitordamage(var_f93a08c86c2cd513, "hithealth", &function_4b7c8fbdead0eff5);
  self.var_65e18da5b1320c72 waittill(#"hash_49a826a8a8eb3ea2");
  self.var_65e18da5b1320c72 damage::monitordamageend();
  self.var_f942691f0182b60d = var_f942691f0182b60d;
  thread function_28e89d5352ed47e2(var_f942691f0182b60d);
  function_c9950d6a489cd23f();
  zm_quest::function_5b5c737326035ea(self.var_249142089c8ead8b.var_ce48f2c047f39d9);
  namespace_cace12b3d18a26e6::function_e011a38fb72082ab(self.var_249142089c8ead8b);

  if(isDefined(str_flag)) {
    level utility::flag_set(str_flag);
  }

  waitframe();
  self.var_249142089c8ead8b.mdl.sbl setscriptablepartstate("vfx", "pre_shield");
  self.var_65e18da5b1320c72 setscriptablepartstate("body", "destroyed");
  wait 0.5;
  self.var_65e18da5b1320c72 delete();
}

function function_4b7c8fbdead0eff5(params) {
  self notify(#"hash_49a826a8a8eb3ea2");
  level notify(#"hash_49a826a8a8eb3ea2", params);
}

function function_28e89d5352ed47e2(var_f942691f0182b60d) {
  level endon(#"game_ended");

  if(utility::ent_flag("cannonball_zombies_spawned")) {
    utility::ent_flag_clear("cannonball_zombies_spawned");
  }

  self.spawned_zombies = [];
  settings = namespace_5ab1d264026f6371::function_7675d8c512712a21(0.5, 20, 0);
  i = 0;

  while(i < var_f942691f0182b60d) {
    playFX(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_knot_pulse"), self.origin);
    playsoundatpos(self.origin, "evt_temporal_storm_knot_pulse_spawn_zombie");
    launch_direction = anglesToForward((0, randomfloat(360), 0));
    zombie = zm_quest::function_75b5ce2a6ca0c943("zombie_base", (0, 0, 0), 1, 0, undefined, 1, undefined, 1)[0];

    if(isDefined(zombie)) {
      zombie invisiblenotsolid();
      zombie.origin = self.origin;
      zombie thread function_b2c8080802968641(self);
      beam_target = zombie function_a18b43656e601486();
      zombie.beam = function_f5f8abcd7522eee2(utility::getfx("vfx_sat_levels_zm_mantis_temporal_storm_beam_zombie"), zombie gettagorigin(beam_target, 1) ?? zombie.origin, self.origin);
      zombie thread function_6cb208e0d80a9c4e(self);
      zombie thread namespace_5ab1d264026f6371::function_24f16fda82b04529(launch_direction, 200, settings, "roll_forward");
      waitframe();
      zombie visiblesolid();
      zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
      zombie.var_7843e28f7ad65080 = self;
      zombie callback::add("on_zombie_ai_killed", &function_11abbe6f795df41f);
      self.spawned_zombies[self.spawned_zombies.size] = zombie;
      i++;
    }

    wait 0.2;
  }

  utility::ent_flag_set("cannonball_zombies_spawned");
}

function function_11abbe6f795df41f(params) {
  var_d5cfbfa108129a4e = self.var_7843e28f7ad65080;
  var_d5cfbfa108129a4e.spawned_zombies = arrayremove(var_d5cfbfa108129a4e.spawned_zombies, self);
  var_d5cfbfa108129a4e.spawned_zombies = function_5713d46873b29625(var_d5cfbfa108129a4e.spawned_zombies);

  if(isDefined(self.beam)) {
    self.beam delete();
  }

  if(params.eattacker != self.var_7843e28f7ad65080.var_65e18da5b1320c72) {
    var_d5cfbfa108129a4e.var_f109c8ae1b7b81e0++;
  }
}

function function_c9950d6a489cd23f() {
  level endon(#"game_ended");

  while(true) {
    if(!utility::ent_flag("cannonball_zombies_spawned")) {
      waitframe();
      continue;
    }

    if(self.spawned_zombies.size == 0) {
      if(self.var_f109c8ae1b7b81e0 >= self.var_f942691f0182b60d) {
        break;
      } else {
        var_e4e8616556d50d02 = self.var_f942691f0182b60d - self.var_f109c8ae1b7b81e0;
        thread function_28e89d5352ed47e2(var_e4e8616556d50d02);
      }
    }

    waitframe();
  }
}

function private function_a18b43656e601486() {
  if(isDefined(self.model)) {
    return (modelhastag(self.model, "j_spineupper") ? "j_spineupper" : "tag_origin");
  }

  return "tag_origin";
}

function private function_6cb208e0d80a9c4e(var_aefb555866741102) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"death");

  while(isDefined(self.beam)) {
    beam_target = function_a18b43656e601486();

    if(!isDefined(beam_target) && isDefined(self.beam)) {
      self.beam delete();
      return;
    }

    self.beam function_13a61377e568d700(self gettagorigin(beam_target, 1) ?? self.origin, var_aefb555866741102.origin);
    waitframe();
  }
}

function private function_b2c8080802968641(var_aefb555866741102) {
  level endon(#"hash_c8d716238d703c33");
  self endon(#"death_or_disconnect");

  while(true) {
    if(distancesquared(self.origin, var_aefb555866741102.origin) > squared(getdvarfloat(@ "hash_2791ebb9d5489a27", 600))) {
      zombie_stun::stun_ai(1);
      wait 1;
      self.forceannihilate = 1;
      self kill(undefined, var_aefb555866741102.var_65e18da5b1320c72);
      return;
    }

    wait 1;
  }
}