/*******************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_base_abom_crawler\zombie_base_abom_crawler.gsc
*******************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_vox.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace zombie_base_abom_crawler;

function precache(classname, aitypescriptbundle) {
  if(utility::flag("init_zombie_base_abom_crawler")) {
    return;
  }

  utility::flag_set("init_zombie_base_abom_crawler");
  callback::add("on_zombie_base_abom_crawler_spawned", &on_zombie_base_abom_crawler_spawned);
  callback::add("on_zombie_base_abom_crawler_hvt_spawned", &on_zombie_base_abom_crawler_spawned);
  callback::add("on_zombie_base_abom_crawler_nest_spawned", &on_zombie_base_abom_crawler_spawned);
  level._effect["zombie_base_abom_crawler_explode"] = loadfxasset("vfx_jup_ob_gameplay_zm_ai_megabomb_crawler_explo");
  level._effect["zombie_base_abom_crawler_aoe"] = loadfxasset("vfx_jup_ob_gameplay_zm_ai_megabomb_crawler_aoe");
}

function private on_zombie_base_abom_crawler_spawned(params) {
  utility::thread_on_notify("bmeleestarted", &function_6940a032b0e5224f);
  utility::thread_on_notify("explode_death", &function_9bef1162c24d3d4a);
  callback::add("on_zombie_ai_damaged", &function_9e6aada58ec4db50);
  self.var_f9d9fa071693601c = 1;
  namespace_b76ff2659823e89d::function_7c84cd973f7925ea(1);
  thread wander_listener();
}

function private function_9e6aada58ec4db50(dmg_struct) {
  if(dmg_struct.smeansofdeath == "MOD_EXPLOSIVE" || dmg_struct.smeansofdeath == "MOD_EXPLOSIVE_BULLET" || dmg_struct.smeansofdeath == "MOD_GRENADE_SPLASH" || dmg_struct.smeansofdeath == "MOD_PROJECTILE_SPLASH") {
    function_9bef1162c24d3d4a();
  }
}

function private function_6940a032b0e5224f() {
  self notify(#"hash_fc4289749ece4a8a");
  utility::function_32b24db3127bff40("explode", "charge");
  utility::function_32b24db3127bff40("audio_explode", "rise");
}

function private function_9bef1162c24d3d4a() {
  self notify(#"hash_fc4289749ece4a8a");
  playFX(level._effect["zombie_base_abom_crawler_explode"], self.origin);
  playFX(level._effect["zombie_base_abom_crawler_aoe"], self.origin);
  utility::function_32b24db3127bff40("audio_explode", "explode");
  thread function_b7688b2f3109e70e(self.origin, self.team);
  wait 0.2;
  self.nocorpse = 1;
  self kill();
}

function private function_b7688b2f3109e70e(position, var_2679b99eaa47c55f) {
  var_34ebc284ed1ce5f9 = utility::spawn_script_origin();
  time_interval = 0.5;
  var_a32e34eb1a7c7f98 = 3.5;
  var_7d43ccfa569e3184 = 150;
  var_af20df805aa22681 = 10;
  initial_damage = 20;
  var_99734d34b9b3181c = 0;

  while(var_99734d34b9b3181c <= var_a32e34eb1a7c7f98) {
    if(function_bffe59e231693e06()) {
      sphere(position, var_7d43ccfa569e3184, (1, 0, 0));
    }

    var_62014cf6653d5664 = physics_querypoint(position, var_7d43ccfa569e3184, physics_createcontents(["physicscontents_characterproxy"]), [self], "physicsquery_all");

    foreach(potential_target in var_62014cf6653d5664) {
      target_ent = potential_target["entity"];

      if(!isalive(target_ent) || target_ent.team == var_2679b99eaa47c55f) {
        continue;
      }

      if(isai(potential_target)) {
        if(potential_target.type == "zombie") {
          potential_target zombie_stun::stun_ai(time_interval);
        }
      }

      damage = var_99734d34b9b3181c == 0 ? initial_damage : var_af20df805aa22681;
      target_ent dodamage(damage, position, var_34ebc284ed1ce5f9);
    }

    wait time_interval;
    var_99734d34b9b3181c += time_interval;
  }

  var_34ebc284ed1ce5f9 delete();
}

function private wander_listener() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_8444622491387663");
    self._blackboard.var_b213ded5043dfa2b = self.origin;
    thread function_dbbb0503e1e0ba7d();
    self waittill(#"hash_e83dcc5cb18f9176");
  }
}

function private function_dbbb0503e1e0ba7d() {
  self endon(#"death");
  self endon(#"hash_e83dcc5cb18f9176");
  var_bfe3e3c71649a5aa = 10;
  wait var_bfe3e3c71649a5aa;

  if(isDefined(self.var_2058466b83c7a86)) {
    var_23f68221f1042c10 = distance2dsquared(self.var_2058466b83c7a86.origin, self.origin);
    var_8e0b8f97304af14a = 1500;

    if(var_23f68221f1042c10 > var_8e0b8f97304af14a * var_8e0b8f97304af14a) {
      self kill();
    }

    self._blackboard.var_b213ded5043dfa2b = self.var_2058466b83c7a86.origin;
  }
}

function private function_601a5aaa12cf536() {
  var_fd16a9c5c5ac1ab1 = 3;
  self endon(#"death");
  self endon(#"hash_fc4289749ece4a8a");
  wait randomfloatrange(1, 3);
  var_44bb78e47c206b2b = 0;

  while(true) {
    if(self.movemode == "stop") {
      wait 1;
      continue;
    }

    if(isDefined(level.var_7538460147be1e93)) {
      level.var_7538460147be1e93++;

      if(level.var_7538460147be1e93 < var_fd16a9c5c5ac1ab1) {
        var_44bb78e47c206b2b = 1;
        level thread zombie_vox::function_e7828eef0e4316d6(self, "ambient_normal", "vox_ai_abom_crawl_ambient", 1);
      }
    }

    if(var_44bb78e47c206b2b) {
      var_44bb78e47c206b2b = 0;
      wait randomfloatrange(0.1, 0.3);
      continue;
    }

    wait 0.1;
  }
}

function private function_bffe59e231693e06() {
  return getdvarint(@ "abom_crawler_debug", 0) > 0;
}

# /