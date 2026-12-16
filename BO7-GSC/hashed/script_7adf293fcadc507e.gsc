/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7adf293fcadc507e.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\killstreaks\airdrop.gsc;
#using script_3b78d23dad7ec5be;
#using scripts\aitypes\zombie_base\zombie_base_dismemberment;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\zm\systems\zone_manager;

#namespace namespace_3dabdee9dfacf0ad;

function autoexec main() {
  utility::registersharedfunc(#"dawg", #"hash_763484c87294246c", &function_dd12de314c28a2eb);
  utility::registersharedfunc(#"dawg", #"hash_ee07a4ca40d9295c", &function_dde616c398f7a9bd);
  utility::registersharedfunc(#"dawg", #"hash_68c0b8ef4583cbb9", &function_2bb013938b68a9d1);
  utility::registersharedfunc(#"dawg", #"hash_5443535d3275b9e5", &function_a98d87006ceec170);
  utility::registersharedfunc(#"dawg", #"hash_e885856749b9c980", &function_7ab5f4f7231644dd);
  utility::registersharedfunc(#"dawg", #"hash_145e09e77210f5b0", &function_8d970c15fa865681);
  utility::registersharedfunc(#"dawg", #"hash_fb52d96970c127ce", &function_bcd59dee1ccdee70);
  level._effect["portal_spawn"] = loadfxasset("vfx_t10_gameplay_zm_trials_machine_spawn");
  level thread register_on_kill_medal();
}

function private function_dde616c398f7a9bd() {
  val::set("dawg", "ignoreme", 1);
  self.aisettings.var_48e1c5af483f698d = 0;
}

function private function_dd12de314c28a2eb(pos) {
  zone_struct = zone_manager::function_90e5c3e2272b0130(pos);
  return isDefined(zone_struct) && zone_struct.is_enabled;
}

function private function_8d970c15fa865681(pos) {
  zone_struct = zone_manager::function_90e5c3e2272b0130(pos);
  return isDefined(zone_struct) && zone_struct.is_enabled && !arraycontains(level.var_796be4543cb83fec ?? [], zone_struct.script_zone_name);
}

function private function_1f588ad2ad63f1e2() {
  if(zombie_base_dismemberment::is_crawling()) {
    return function_2bb013938b68a9d1();
  }
}

function function_2bb013938b68a9d1() {
  if(isDefined(self)) {
    if(zombie_base_dismemberment::is_crawling()) {
      hit_loc = self.origin;
      return hit_loc;
    }
  }
}

function function_a98d87006ceec170() {
  return trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 0, 0);
}

function function_7ab5f4f7231644dd(bundle, vehiclename, owner, position, angles, streakinfo) {
  thread function_f2ca36ca480161c2(bundle, vehiclename, owner, position, angles, streakinfo);
}

function function_f2ca36ca480161c2(bundle, vehiclename, owner, position, angles, streakinfo) {
  start_pos = position * (1, 1, 0) + (0, 0, airdrop::getscriptedhelidropheight(undefined, owner));
  var_94fabe6677ad003 = spawnscriptable("sat_zm_spawn_portal", start_pos + (0, 0, 50));
  var_94fabe6677ad003 setscriptablepartstate("portal", "on");
  wait 2;
  playFX(level._effect["portal_spawn"], start_pos);
  wait 2;

  if(isDefined(owner)) {
    crate = airdrop::dropcrate(owner, owner.team, "dawg", start_pos, angles, position, undefined, undefined, undefined, streakinfo);
    crate thread function_d5bc2a14de5d5c5c();
  }

  var_94fabe6677ad003 setscriptablepartstate("portal", "off");
  wait 4;
  var_94fabe6677ad003 freescriptable();
}

function private function_d5bc2a14de5d5c5c() {
  self endon(#"death");
  self endon(#"crate_dropped");

  while(true) {
    wait 0.1;
    a_zombies = getaiarrayinradius(self.origin, 50, level.var_ece703e3d116381c);

    foreach(zombie in a_zombies) {
      if(!isalive(zombie) || !zombie val::get("damage") || !zombie istouching(self)) {
        continue;
      }

      if(zombie.magic_bullet_shield || zombie.damageshield) {
        continue;
      }

      if(zombie.aicategory == "normal") {
        zombie.forceannihilate = 1;
        zombie kill(self.origin, self.owner, self, "MOD_CRUSH");
        continue;
      }

      if(!isDefined(zombie.var_5abf183c3f38efb9) || utility::time_has_passed(zombie.var_5abf183c3f38efb9, 1)) {
        if(zombie.health <= 1000) {
          zombie.forceannihilate = 1;
        } else {
          zombie zombie_knockdown::function_6fc167d4a3590991(self.origin, 240, 30);
        }

        zombie.var_5abf183c3f38efb9 = gettime();
        zombie dodamage(1000, self.origin, self.owner, self, "MOD_CRUSH", "<explicitweaponnone>");
      }
    }
  }
}

function private function_bcd59dee1ccdee70(target) {
  var_ac0208141a2cbccd = utility::callsharedfunc(#"zombie", #"hash_55b419086029b9a2", target);

  if(var_ac0208141a2cbccd && !target.ignore_enemy_count) {
    return 0;
  }

  return 1;
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    bundle = level.streakglobals.streakbundles["dawg"];
    var_22843719a3918e97 = bundle.var_6d133d06db83adf1 ?? "sat_dawg_turret_zm";
    var_9af80b1d90435e57 = bundle.var_29bd0ff3ab031c0f ?? "sat_dawg_missile_turret_zm";

    if(isDefined(var_22843719a3918e97)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_22843719a3918e97, &on_killed_medal);
    }

    if(isDefined(var_9af80b1d90435e57)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", var_9af80b1d90435e57, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "dawg", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["dawg"]) && self.rapidkill_data["dawg"].rapidkill_count === 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_mans_best_friend");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "dawg", victim);
  }
}