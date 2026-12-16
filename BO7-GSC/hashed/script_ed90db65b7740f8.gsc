/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_ed90db65b7740f8.gsc
*********************************************/

#using scripts\common\status_effects\effect_stun.gsc;
#using scripts\mp\zm\traps\traps.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;

#namespace electric_trap;

function function_4054018eb769822c() {
  level._effect["trap_electric_player"] = loadfxasset("vfx_jup_ob_gameplay_zm_screen_elec_shock_bot");
  traps::function_84ce1d5572ecd46a("electric_switch", undefined, undefined, undefined, undefined);
  level thread traps::function_63a557f0f22161af("electric_switch", &function_340882f745709b57, &function_7b8247c341cefb9e);
  level.var_1b3611c4e2137012 = throttle::throttle_initialize("electric_trap", 2, 1);
}

function function_340882f745709b57(activator) {
  level endon(#"game_ended");
  self endon(#"hash_ba7009b1af73b2ef");
  self.var_d2d0ee3a076390e = getEnt(self.target, #targetname);
  var_12579d90f8031d5 = utility::getStructArray(self.target, "targetname");

  while(true) {
    current_time = gettime();
    var_3e5df7c437647749 = getaiarrayinradius(self.var_d2d0ee3a076390e.origin, 500, level.var_ece703e3d116381c);

    foreach(zombie in var_3e5df7c437647749) {
      if(!isalive(zombie)) {
        continue;
      }

      if(zombie istouching(self.var_d2d0ee3a076390e)) {
        if(!isDefined(zombie.var_f85d385156d7fbac)) {
          zombie function_a3343db3df219663(current_time, activator);
          continue;
        }

        if(current_time > zombie.var_f85d385156d7fbac) {
          zombie function_a3343db3df219663(current_time, activator);
        }
      }
    }

    foreach(player in level.players) {
      if(!isDefined(player.var_f85d385156d7fbac)) {
        player.var_f85d385156d7fbac = 0;
      }

      if(current_time > player.var_f85d385156d7fbac && isalive(player) && player istouching(self.var_d2d0ee3a076390e)) {
        player dodamage(20, player.origin, undefined, player);
        player.var_f85d385156d7fbac = current_time + 1000;
        player thread function_6a059e76eb0d6cce();
      }
    }

    waitframe();
  }
}

function function_7b8247c341cefb9e(activator) {
  level endon(#"game_ended");
  self notify(#"hash_ba7009b1af73b2ef");
}

function function_a3343db3df219663(current_time, attacker) {
  if(self.aicategory == "normal" || self.aicategory == "special") {
    if(!utility::ent_flag("electric_trap_stunned")) {
      params = spawnStruct();
      params.attacker = attacker;
      callback::callback("shocked", params);
      utility::ent_flag_set("electric_trap_stunned");
      namespace_f4f7019540228268::stun("electric_trap", 1000, params.attacker, undefined, undefined, "electrical");
      self.var_f85d385156d7fbac = current_time + utility::function_4b74c15943231980(2);
      thread function_207384b81fa7f7f5(attacker);
    }
  }
}

function function_207384b81fa7f7f5(attacker) {
  self endon(#"death");

  while(zombie_stun::is_stunned() && gettime() <= self.var_f85d385156d7fbac) {
    self setscriptablepartstate("shocked_electric", "shocked_electric_on");

    if(isalive(self)) {
      var_be54cac8928065d0 = int(self.maxhealth * 0.4);

      if(self.health - var_be54cac8928065d0 < 1) {
        self.health = 1;
      } else {
        self dodamage(var_be54cac8928065d0, self.origin, attacker, attacker, "MOD_UNKNOWN", undefined, "none", undefined, 65536);
      }
    }

    throttle::throttle_wait_in_queue(level.var_1b3611c4e2137012, self);
    time = gettime();
  }

  params = spawnStruct();
  params.attacker = attacker;
  callback::callback("shocked_end", params);
  utility::ent_flag_clear("electric_trap_stunned");
  self setscriptablepartstate("shocked_electric", "shocked_electric_off");

  if(isalive(self)) {
    self kill(self.origin, attacker);
  }
}

function function_6a059e76eb0d6cce() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"handle_player_electric_effect_singleton");
  self endon(#"handle_player_electric_effect_singleton");

  if(!self.var_b4d756413b7103ef) {
    playfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
    self.var_b4d756413b7103ef = 1;
  }

  val::set("electric_trap", "move_speed_scale", 0.5);
  wait 2;
  val::reset("electric_trap", "move_speed_scale");
  stopfxontagforclients(level._effect["trap_electric_player"], self, "j_head", self);
  self.var_b4d756413b7103ef = undefined;
}