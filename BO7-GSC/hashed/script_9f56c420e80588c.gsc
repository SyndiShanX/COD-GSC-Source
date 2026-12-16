/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9f56c420e80588c.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_traverse.gsc;
#using script_71028291285363d;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_a69c1369b8c29bb;

function private autoexec __init__system__() {
  system::register(#"hash_55f2b6f6cfc11cd6", undefined, &__init__, undefined);
}

function __init__() {
  level thread main();
}

function main() {
  utility::flag_wait("rcxd_shared_initialized");
  utility::registersharedfunc(#"killstreak", #"hash_d3cd9f41839cace8", &function_abc8dcdb29b329a4);
  utility::registersharedfunc(#"killstreak", #"hash_d8307e54206525a9", &function_6e9286bf693061b8);
  utility::registersharedfunc(#"killstreak", #"rcxdendfunc", &function_78e413fb4b3b71b4);
  utility::registersharedfunc(#"killstreak", #"rcxdhitai", &function_7082d1c4cda7dd9f);
  utility::registersharedfunc(#"killstreak", #"hash_8b60bc2f7230ff2e", &function_ff25c2d96966f008);
  utility::registersharedfunc(#"killstreak", #"hash_d5feedce982670dd", &function_5c85412f6ad81bb1);
  scene::function_85b13b837056bc8b(&function_f8f82586afe3325f);
  level thread register_on_kill_medal();
}

function function_5c85412f6ad81bb1() {
  return true;
}

function function_f8f82586afe3325f() {
  level endon(#"game_ended");

  if(isarray(level.rcxds)) {
    foreach(rcxd in level.rcxds) {
      if(isDefined(rcxd)) {
        rcxd thread rcxd_shared::rcxd_explode();
      }
    }
  }
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", "rcxd", &on_killed_medal);
  }
}

function function_abc8dcdb29b329a4(streak_info) {
  val::set("rcxd", "damage", 0);
  val::set("rcxd", "ignoreme", 1);
  val::set("rcxd", "interactions", 0);
  streak_info.var_ebcce815485d5da0 = 1;
  thread function_3fcfdf54c69c6aa2(streak_info);
}

function function_3fcfdf54c69c6aa2(streak_info) {
  self endon(#"disconnect");
  streak_info utility::waittill_any("killstreak_finished_with_deploy_weapon", "killstreak_failed_use");
  val::reset_all("rcxd");
}

function function_6e9286bf693061b8(var_82efefdb244c4a2a) {
  self endon(#"disconnect");
  var_82efefdb244c4a2a endon(#"death");
  utility::flag_set("rcxd_begin");
  val::set("rcxd", "damage", 0);
  val::set("rcxd", "ignoreme", 1);
  val::set("rcxd", "interactions", 0);
  val::set("rcxd", "usability", 0);
  self notify(#"hash_933fc525ef34eec9");
  self.var_71b8d0f973d4bc71 = 1;
  var_82efefdb244c4a2a.attractor = zombie_attractor_manager::add_attractor(var_82efefdb244c4a2a, 1, 2000, 1, undefined, &function_e332874c54a744d3, 0, undefined, 1);
  var_82efefdb244c4a2a thread function_d341891620dcef3(var_82efefdb244c4a2a, self);
  var_82efefdb244c4a2a thread function_b04a05fa0708d4a5(var_82efefdb244c4a2a, self);
  var_82efefdb244c4a2a thread utility::thread_on_notify("hit_from_attracted_zombie", &function_5074116c49a17f5c);
  var_1cab6df15e081427 = level.streakglobals.streakbundles["rcxd"].var_3b037088c6e733f9 ?? 1.5;
  level.zmRCXDTickThrottle = throttle::throttle_initialize("zmRCXDTickThrottle", 1, level.framedurationseconds);
  wait 0.25;
  function_2d9ebad72b029590(var_82efefdb244c4a2a);
  thread function_e4d5f90b8a7969a9(self);
  thread function_6d95dd60d3170b46(var_82efefdb244c4a2a);

  while(true) {
    wait var_1cab6df15e081427;

    if(var_82efefdb244c4a2a.var_24715590a2643) {
      continue;
    }

    function_2d9ebad72b029590(var_82efefdb244c4a2a);
  }
}

function function_e4d5f90b8a7969a9(player) {
  self endon(#"hash_eedf7e35ddb69ab8");
  player endon(#"disconnect");

  while(player) {
    var_497bdb658f1fb5a4 = getaiarrayinradius(player.origin, 45);

    foreach(zombie in var_497bdb658f1fb5a4) {
      if(isalive(player) && isai(zombie) && isalive(zombie) && zombie.team != player.team) {
        var_f33f8b9259fbb7e9 = vectorNormalize(player.origin - zombie.origin);
        player knockback(var_f33f8b9259fbb7e9, 100, 1);
        wait 1;
      }
    }

    waitframe();
  }
}

function function_6d95dd60d3170b46(var_82efefdb244c4a2a) {
  self endon(#"hash_eedf7e35ddb69ab8");
  var_82efefdb244c4a2a endon(#"death");
  var_4336b77d7f0e0654 = 0;

  while(true) {
    if(!var_82efefdb244c4a2a vehicle_isonground()) {
      waitframe();
      continue;
    }

    navmesh_pos = getclosestpointonnavmesh(var_82efefdb244c4a2a.origin);

    if(!navmesh_pos || distancesquared(var_82efefdb244c4a2a.origin, navmesh_pos) > squared(getdvarfloat(@ "hash_58343ef192333402", 70))) {
      var_4336b77d7f0e0654 += 1;

      if(var_4336b77d7f0e0654 >= getdvarint(@ "hash_a31af3afe556fa5c", 4)) {
        var_82efefdb244c4a2a thread rcxd_shared::rcxd_explode();
      }
    } else {
      var_4336b77d7f0e0654 = 0;
    }

    wait 0.5;
  }
}

function function_e332874c54a744d3(attractor, ai) {
  if(!ai.var_840153567385cc6b) {
    if(ai.team != attractor.source.team) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}

function function_b04a05fa0708d4a5(var_82efefdb244c4a2a, player) {
  self endon(#"disconnect");
  var_82efefdb244c4a2a endon(#"death");
  level endon(#"game_ended");
  player waittill(#"hash_cc7c23af0fb7caa2");
  var_82efefdb244c4a2a thread rcxd_shared::rcxd_explode();
  var_82efefdb244c4a2a.driver thread rcxd_shared::function_97ec301a6784838a(var_82efefdb244c4a2a);
}

function private function_5074116c49a17f5c() {
  var_82efefdb244c4a2a = self;
  var_82efefdb244c4a2a thread rcxd_shared::rcxd_explode();
}

function function_d341891620dcef3(var_82efefdb244c4a2a, player) {
  player endon(#"disconnect");
  var_82efefdb244c4a2a endon(#"death");
  var_64e6f239baee0248 = 0.1;
  level.var_27d07cce02bb2692 = getEntArray("teleport_back_trigger", #targetname);

  if(level.var_27d07cce02bb2692.size == 0) {
    return;
  }

  while(true) {
    wait var_64e6f239baee0248;

    foreach(check_volume in level.var_27d07cce02bb2692) {
      if(self istouching(check_volume)) {
        var_82efefdb244c4a2a thread rcxd_shared::rcxd_explode();
        break;
      }
    }
  }
}

function function_2d9ebad72b029590(var_82efefdb244c4a2a) {
  var_b7726227f42cbb57 = level.streakglobals.streakbundles["rcxd"];
  n_radius = var_b7726227f42cbb57.var_f419bf700afcc6eb ?? 200;
  self endon(#"disconnect");
  var_82efefdb244c4a2a endon(#"death");
  var_82efefdb244c4a2a utility::function_7c10ea82c1e305b8("aether_pulse", "on");
  a_zombies = getplayersandaiarrayinradius(var_82efefdb244c4a2a.origin, n_radius);

  foreach(var_ea616919227739f in a_zombies) {
    if(isPlayer(var_ea616919227739f) && isalive(var_ea616919227739f)) {
      player = var_ea616919227739f;

      if(player.team == self.team || !player val::get("damage") || player.inlaststand) {
        continue;
      }

      if(isDefined(level.zmRCXDTickThrottle)) {
        throttle::throttle_wait_in_queue(level.zmRCXDTickThrottle, player);
      }

      player dodamage(player.maxhealth * 0.15, player.origin, var_82efefdb244c4a2a.owner, var_82efefdb244c4a2a, "MOD_UNKNOWN", "rcxd");
      continue;
    }

    if(isalive(var_ea616919227739f) && var_ea616919227739f.team === zm_utility::function_bd2c15d9f0354e97() && isDefined(var_ea616919227739f.aicategory)) {
      if(isDefined(level.zmRCXDTickThrottle)) {
        throttle::throttle_wait_in_queue(level.zmRCXDTickThrottle, var_ea616919227739f);
      }

      if(!var_ea616919227739f val::get("damage")) {
        continue;
      }

      if(var_ea616919227739f.aicategory == "normal" || var_ea616919227739f.aicategory == "vermin") {
        var_ea616919227739f thread function_ad76a20ceeb44264(var_82efefdb244c4a2a);
      } else if(var_ea616919227739f.aicategory == "special") {
        var_ea616919227739f dodamage(var_ea616919227739f.maxhealth * 0.15, var_ea616919227739f.origin, var_82efefdb244c4a2a.owner, var_82efefdb244c4a2a, "MOD_UNKNOWN", "rcxd");
      } else if(var_ea616919227739f.aicategory == "elite" || var_ea616919227739f.aicategory == "hvt" || var_ea616919227739f.aicategory == "boss") {
        var_ea616919227739f dodamage(var_ea616919227739f.maxhealth * 0.05, var_ea616919227739f.origin, var_82efefdb244c4a2a.owner, var_82efefdb244c4a2a, "MOD_UNKNOWN", "rcxd");
      }

      if(isDefined(level.zmRCXDTickThrottle)) {
        throttle::throttle_wait_in_queue(level.zmRCXDTickThrottle, var_ea616919227739f);
      }
    }
  }

  waitframe();
  var_1b77bade8b7ef074 = var_82efefdb244c4a2a.origin;
  earthquake(0.2, level.streakglobals.streakbundles["rcxd"].var_3b037088c6e733f9 * 0.25, var_1b77bade8b7ef074, n_radius);
  playrumbleonposition("grenade_rumble", var_1b77bade8b7ef074);
  physicsexplosionsphere(var_1b77bade8b7ef074, n_radius, 0, 200, 0);
  var_82efefdb244c4a2a radiusdamage(var_82efefdb244c4a2a.origin, n_radius, var_b7726227f42cbb57.var_795b7c0589ec54d, var_b7726227f42cbb57.var_771a1c058761a33, self, "MOD_UNKNOWN", "rcxd", 1);
  glassradiusdamage(var_82efefdb244c4a2a.origin, n_radius, var_b7726227f42cbb57.var_795b7c0589ec54d, var_b7726227f42cbb57.var_771a1c058761a33);
  var_82efefdb244c4a2a utility::function_7c10ea82c1e305b8("aether_pulse", "off");
}

function function_ad76a20ceeb44264(var_82efefdb244c4a2a) {
  v_dir = vectorNormalize(self.origin - var_82efefdb244c4a2a.origin);
  v_launch = v_dir * randomintrange(2200, 2400) + (0, 0, randomintrange(900, 1100));
  var_471b16bf43cda71a = !zombie_traverse::is_traversing();
  self dodamage(self.health, self.origin, var_82efefdb244c4a2a.owner, var_82efefdb244c4a2a, "MOD_UNKNOWN", "rcxd", "torso_lower");
  var_24ed309d808c077a = self getcorpseentity();

  if(var_471b16bf43cda71a && isDefined(var_24ed309d808c077a) && !var_24ed309d808c077a isragdoll()) {
    var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch * 1.2);
  }
}

function function_78e413fb4b3b71b4(var_82efefdb244c4a2a) {
  if(isDefined(var_82efefdb244c4a2a.attractor)) {
    zombie_attractor_manager::remove_attractor(var_82efefdb244c4a2a.attractor);
  }

  self notify(#"hash_eedf7e35ddb69ab8");
  utility::flag_clear("rcxd_begin");
  val::reset_all("rcxd");
  self.var_71b8d0f973d4bc71 = undefined;
}

function private function_7082d1c4cda7dd9f(ai) {
  thread rcxd_shared::rcxd_explode();
}

function private function_ff25c2d96966f008() {
  var_180f0855240c12d1 = spawnStruct();
  var_180f0855240c12d1.var_66933a12fdd7c8ce = 1;
  return var_180f0855240c12d1;
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "rcxd", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["rcxd"]) && self.rapidkill_data["rcxd"].rapidkill_count === 5) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_rushdelivery");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "rcxd", victim);
  }
}