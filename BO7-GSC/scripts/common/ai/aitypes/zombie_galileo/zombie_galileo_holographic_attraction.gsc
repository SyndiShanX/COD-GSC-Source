/**********************************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_galileo\zombie_galileo_holographic_attraction.gsc
**********************************************************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_f887d3c5130e5803;

function function_3cbb35fca89f7320() {
  level callback::add(#"player_damaged", &on_player_damaged);
  level callback::add(#"player_laststand", &function_1bf279745a381587);
  level callback::add(#"on_used_super", &function_6c2eba803f44e3f);
  level callback::add("on_gobblegum_used", &function_20e8f24d6b63cfae);
}

function function_cf7225d4aeed3506() {
  var_ce25f121c5218135 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(isDefined(var_ce25f121c5218135));
  self.var_9535a4a825df1eeb = {
    #var_9d827d91f7e90b60: var_ce25f121c5218135.var_1abdbf85ebb9041b, #var_a8bbd6ad54a5cfb2: int(utility::function_4b74c15943231980(var_ce25f121c5218135.var_edd0b7a299413b8a)), #var_79a0ca3df677b3a1: var_ce25f121c5218135.var_e2f638b83970d224, #var_8e56471dfb89c3c2: var_ce25f121c5218135.var_15a5500837b321cd, #var_5da2fc8402b42ed4: var_ce25f121c5218135.var_fafe937860dfe12b
  };

  if(var_ce25f121c5218135.var_705a418c9b43eca7) {
    self.var_9535a4a825df1eeb.var_1d7e62c4cde64078 = getxhashasset(var_ce25f121c5218135.var_705a418c9b43eca7);
  }

  self.var_f0ad3eb1431e0b9e = 1;
}

function private on_player_damaged(params) {
  attacker = params.eattacker;
  weapon = params.objweapon;

  if(attacker.subclass == "zombie_galileo" && weapon.basename == attacker.var_9535a4a825df1eeb.var_79a0ca3df677b3a1) {
    if(function_46b673435b509b90()) {
      thread function_36fa2c83f9b613db(attacker.var_9535a4a825df1eeb);
    }
  }
}

function function_1bf279745a381587(params) {
  if(params.attacker.var_9c995c64f5ff72d3 && params.attacker.var_9c995c64f5ff72d3 == "zombie_galileo") {
    self.var_c36cb8f36e9afca1 = "zombie_galileo";
  }
}

function private function_46b673435b509b90() {
  return !utility::ent_flag("galileo_holographic_attraction") && !utility::ent_flag("clear_holographic_attraction");
}

function private clear_holographic_attraction() {
  utility::ent_flag_set("clear_holographic_attraction");
  utility::ent_flag_clear_delayed("clear_holographic_attraction", 2);
}

function private function_6c2eba803f44e3f(params) {
  if(isPlayer(params.player)) {
    super_ref = params.superinfo.staticdata.ref;

    if(super_ref == "super_aether_shroud" || super_ref == "super_healing_aura") {
      params.player clear_holographic_attraction();
    }
  }
}

function private function_20e8f24d6b63cfae(params) {
  if(isPlayer(self) && params.name == "idle_eyes") {
    clear_holographic_attraction();
  }
}

function private function_36fa2c83f9b613db(settings) {
  self notify(#"hash_fb56b97b5652306");
  self endon(#"hash_fb56b97b5652306");
  postfx = settings.var_1d7e62c4cde64078;
  duration = settings.var_5da2fc8402b42ed4;
  radius = settings.var_8e56471dfb89c3c2;

  if(isxhashasset(postfx)) {
    pbgpostfxbundlestart(self, postfx);
  }

  utility::function_32b24db3127bff40("galileo_holographic_attraction", "on");
  utility::ent_flag_set("galileo_holographic_attraction");
  thread function_7d3673d34cb1b2ff(radius);
  utility::waittill_any_timeout(duration, "death_or_disconnect", "clear_holographic_attraction");

  if(self) {
    if(isxhashasset(postfx)) {
      pbgpostfxbundleend(self, postfx);
    }

    utility::function_32b24db3127bff40("galileo_holographic_attraction", "off_with_audio");
    utility::ent_flag_clear("galileo_holographic_attraction");
  }
}

function private function_2193247cb223c7b3() {
  var_a0ba2bd8aec21d38 = self._blackboard.movetype;

  switch (var_a0ba2bd8aec21d38) {
    case #"hash_eb06fed69a41dab5":
      if(!level.gametypebundle.var_25934546ad2751f3) {
        return "super_sprint";
      }
    case #"hash_9710f96c58beeaaa":
      return "sprint";
    case #"hash_bdea5e7441323370":
    default:
      return "run";
  }
}

function private function_7d3673d34cb1b2ff(radius) {
  self notify(#"hash_35553d3ae967fea2");
  self endon(#"hash_35553d3ae967fea2");
  self endon(#"death_or_disconnect", #"clear_holographic_attraction");

  while(true) {
    var_279caeaf4bfadb0c = getaiarrayinradius(self.origin, radius);

    foreach(agent in var_279caeaf4bfadb0c) {
      if(!isalive(agent) || agent.team == self.team || agent function_6e9854c98dd1fed7()) {
        continue;
      }

      if(!isDefined(agent.var_a85f7cad343712eb)) {
        agent.var_a85f7cad343712eb = [];
      }

      current_target = undefined;

      foreach(target in agent.var_a85f7cad343712eb) {
        if(target.entity == self) {
          current_target = target;
          break;
        }
      }

      if(!current_target) {
        current_target = {
          #entity: self
        };
        agent.var_a85f7cad343712eb[agent.var_a85f7cad343712eb.size] = current_target;
      }

      current_target.var_9e80fc6b3631d1e5 = gettime() + int(utility::function_4b74c15943231980(1.1));

      if(!agent utility::ent_flag("galileo_hologram_attracted")) {
        agent thread function_e21db50fd03302aa(radius);
      }
    }

    wait 1;
  }
}

function private function_6e9854c98dd1fed7() {
  if(self.var_f0ad3eb1431e0b9e) {
    return true;
  }

  if(self.target_attractor) {
    if(self.target_attractor.source.equipmentref == "equip_decoy") {
      return false;
    }

    return true;
  }

  return false;
}

function private function_e21db50fd03302aa(var_8e56471dfb89c3c2) {
  self endon(#"death");
  utility::ent_flag_set("galileo_hologram_attracted");
  self.var_d017ffd8c071969b = 1;
  var_1b16c1eacdf7e00 = function_2193247cb223c7b3();
  zombie_utils::function_a8ce00e0448cb6f0(var_1b16c1eacdf7e00, "galileo_hologram_attracted", 32);

  while(true) {
    current_time = gettime();
    var_c127d6dcc18f3fe5 = [];

    foreach(target in self.var_a85f7cad343712eb) {
      if(!isalive(target.entity) || !target.entity utility::ent_flag("galileo_holographic_attraction")) {
        continue;
      }

      if(current_time >= target.var_9e80fc6b3631d1e5) {
        continue;
      }

      var_c127d6dcc18f3fe5[var_c127d6dcc18f3fe5.size] = target.entity;
    }

    if(var_c127d6dcc18f3fe5.size > 0 && !function_6e9854c98dd1fed7()) {
      if(var_c127d6dcc18f3fe5.size > 1) {
        best_target = function_47c86977a18df38b(var_c127d6dcc18f3fe5, self.origin, var_8e56471dfb89c3c2);
      } else {
        best_target = var_c127d6dcc18f3fe5[0];
      }

      self.var_9c995c64f5ff72d3 = "zombie_galileo";
      zombie_utils::function_943c4490a2b966c8(best_target, "galileo_hologram_attracted", 100);
      utility::function_32b24db3127bff40("galileo_hologram_attracted", "on");

      if(!callback::exists("on_zombie_ai_killed", &function_c7ca44fd7c95371d)) {
        callback::add("on_zombie_ai_killed", &function_c7ca44fd7c95371d);
      }
    } else {
      self.var_9c995c64f5ff72d3 = undefined;
      zombie_utils::function_a8ce00e0448cb6f0(undefined, "galileo_hologram_attracted");
      zombie_utils::function_943c4490a2b966c8(undefined, "galileo_hologram_attracted");
      utility::function_32b24db3127bff40("galileo_hologram_attracted", "off");
      self.var_a85f7cad343712eb = undefined;
      self.var_d017ffd8c071969b = undefined;
      callback::remove("on_zombie_ai_killed", &function_c7ca44fd7c95371d);
      utility::ent_flag_clear("galileo_hologram_attracted");
      return;
    }

    waitframe();
  }
}

function private function_c7ca44fd7c95371d(params) {
  utility::function_32b24db3127bff40("galileo_hologram_attracted", "off");
}

function function_8d4a4d7e5ef60898(taskid, params) {
  if(self getaiblackboarddynamic("is_launching_holographic_drone")) {
    return anim.running;
  }

  utility::function_32b24db3127bff40(#"holographic_drone", "off");

  if(self isintraverse()) {
    return anim.failure;
  }

  current_time = gettime();

  if(current_time < self.var_d7c338f995ae9117) {
    return anim.failure;
  }

  potential_enemies = self function_f017e352a29a57a1(self.origin, 1024, 1);

  if(potential_enemies.size > 0) {
    var_27e3428ce359298f = undefined;

    foreach(enemy in potential_enemies) {
      if(!isalive(enemy) || !isPlayer(enemy) || enemy.var_c966b63c8a2e3877) {
        continue;
      }

      if(!enemy function_46b673435b509b90()) {
        continue;
      }

      if(self cansee(enemy)) {
        var_27e3428ce359298f = enemy;
        break;
      }
    }

    if(var_27e3428ce359298f) {
      thread function_791c43994a4c81ab(var_27e3428ce359298f);
      return anim.running;
    }
  }

  return anim.success;
}

function function_8db245ae4ac76e00(taskid, params) {
  self function_f2df0257c63f229("is_launching_holographic_drone");
}

function private function_791c43994a4c81ab(var_27e3428ce359298f) {
  self endon(#"death");
  self function_786bb6aa1b76c7ee("is_launching_holographic_drone", 1);
  utility::function_7c10ea82c1e305b8(#"holographic_drone", "tell");
  wait 0.5;

  if(isalive(var_27e3428ce359298f) && withinfov(self.origin, self.angles, var_27e3428ce359298f.origin, 0.5)) {
    target_location = var_27e3428ce359298f getcentroid();
    var_e245397fe4307c0 = self gettagorigin("j_spine4");
    drone_velocity = vectorNormalize(target_location - var_e245397fe4307c0) * self.var_9535a4a825df1eeb.var_9d827d91f7e90b60;
    utility::function_7c10ea82c1e305b8(#"holographic_drone", "fire");

    if(self.var_9535a4a825df1eeb.var_79a0ca3df677b3a1) {
      magicgrenademanual("sat_zombie_galileo_holographic_drone", var_e245397fe4307c0, drone_velocity, 5, self);
    }

    wait 0.5;
  }

  utility::function_7c10ea82c1e305b8(#"holographic_drone", "off");
  self.var_d7c338f995ae9117 = gettime() + self.var_9535a4a825df1eeb.var_a8bbd6ad54a5cfb2;
  self function_f2df0257c63f229("is_launching_holographic_drone");
}