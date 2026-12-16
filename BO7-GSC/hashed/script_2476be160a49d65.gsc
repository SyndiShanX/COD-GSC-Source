/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2476be160a49d65.gsc
*********************************************/

#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hud_message;

#namespace namespace_644c6d433438b7c0;

function private autoexec __init__system__() {
  system::register("helping_hound", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("helping_hound", "time", 300, &enable, &disable, &validation);
  callback::add("on_hellhound_petted", &on_hellhound_petted);
  callback::add("player_on_teleport", &function_954617849d9a4009);
  callback::add(#"player_disconnect", &on_player_disconnect);
  utility::registersharedfunc(#"bgb", #"hash_f01b63cd82f8981d", &function_b9df79c3c9f570c8);
}

function enable() {
  self endon(#"game_ended", #"hash_4f25592308c0bbaa");
  self.var_82d6de6bb0b4a788 = function_342e16f24b11c1cc("zombie_hellping_hound");

  if(!isDefined(self.var_82d6de6bb0b4a788)) {
    assertmsg("<dev string:x24>" + self getentitynumber());
    return;
  }

  self.var_82d6de6bb0b4a788 function_e0318d6f5aede7a9();
  self.var_82d6de6bb0b4a788 zombie_utils::function_a8ce00e0448cb6f0("super_sprint", #"hash_ecc264e099746480", 6);
  self.var_82d6de6bb0b4a788 zombie_utils::function_c2cee1190760989c(self);
  utility::callsharedfunc(#"zombie", #"hash_c9776044d2711c07", self.var_82d6de6bb0b4a788);
  self.var_82d6de6bb0b4a788.var_bd22ba6c600a23a3 = self;
  self.var_82d6de6bb0b4a788 setthreatbiasgroup("team_players");
  self.var_82d6de6bb0b4a788 function_fa32376aaa88a7a2(self.origin, 2000);
  self playsoundonmovingent(#"hash_145cee5c3defd6c9");
  self.var_82d6de6bb0b4a788 thread function_423593630f3cd9c8();
  self.var_82d6de6bb0b4a788 thread function_87e379897efe6ca7(self);
  wait 0.1;
  self.var_82d6de6bb0b4a788 utility::function_32b24db3127bff40("icon", "active_hellping_hound");
  self.var_82d6de6bb0b4a788 utility::function_32b24db3127bff40("base", "base_off");
}

function disable() {
  self notify(#"hash_4f25592308c0bbaa");

  if(!isDefined(self.var_82d6de6bb0b4a788)) {
    return;
  }

  if(self.var_82d6de6bb0b4a788.var_bedcc2e294e286e0) {
    self.var_82d6de6bb0b4a788 notify(#"helping_hound_destroy_stuck_nav");
  }

  self.var_82d6de6bb0b4a788 val::set(#"hash_b76808ed47149dc3", "damageshield", 0);
  self.var_82d6de6bb0b4a788 val::set(#"hash_b76808ed47149dc3", "damage", 1);
  self.var_82d6de6bb0b4a788 val::set(#"hash_b76808ed47149dc3", "death", 1);
  self.var_82d6de6bb0b4a788 dodamage(self.var_82d6de6bb0b4a788.health + 1000, self.var_82d6de6bb0b4a788.origin);
  self.var_82d6de6bb0b4a788 = undefined;
}

function validation() {
  location = getclosestpointonnavmesh(self.origin + anglesToForward((0, self getplayerangles()[1], 0)) * 200, self);

  if(!isDefined(location) || !zone_manager::function_65305a611c6226d9(location)) {
    return false;
  }

  return true;
}

function private function_342e16f24b11c1cc(subclass) {
  location = getclosestpointonnavmesh(self.origin + anglesToForward((0, self getplayerangles()[1], 0)) * 200, self);
  zombie = agent_manager::spawn_agent(subclass, location, undefined, "team_two_hundred");
  spawn_angles = (0, self getplayerangles()[1] + 180, 0);
  spawn_location = {
    #angles: spawn_angles, #origin: location
  };

  if(!isDefined(zombie)) {
    return;
  }

  zombie thread agent_spawner::function_ce10e453e7f7bb8e(spawn_location);
  round_number = zm_round_logic::function_c00961f92fc28240();
  round_difficulty = round_number;
  zombie zombie_utils::function_b9f07a39b299f9d6(round_difficulty);
  return zombie;
}

function function_e0318d6f5aede7a9() {
  val::set(#"hash_b76808ed47149dc3", "damage", 0);
  val::set(#"hash_b76808ed47149dc3", "damageshield", 1);
  val::set(#"hash_b76808ed47149dc3", "death", 0);
  val::set(#"hash_b76808ed47149dc3", "allow_secondary_attack_damage", 0);
  val::set(#"hash_b76808ed47149dc3", "ignoreme", 1);
  self.var_190f8e8daa83f8c = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_6298584c895e2be0 = 1;
  self.var_8784eb75b9be9390 = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  val::set(#"hash_b76808ed47149dc3", "ignore_cleanup", 1);
  self.var_bedcc2e294e286e0 = undefined;
  self.var_4c776032bb08b6ae = undefined;
  self function_54d3d4ceb3d0bc90();
}

function on_hellhound_petted(var_c90802a231fb1efa) {
  if(bgb::is_active("helping_hound")) {
    var_c90802a231fb1efa.dog setscriptablepartstate("heal_audio", "on");
  }
}

function private function_87e379897efe6ca7(player) {
  self endon(#"death");
  player endon(#"hash_4f25592308c0bbaa", #"disconnect");
  level endon(#"game_ended");

  while(true) {
    wait 0.5;
    var_57004bec2088c157 = utility::callsharedfunc(#"zombie", #"hash_7a31792e034a0033");

    if(var_57004bec2088c157.size == 1 && !self.var_aa1ab061871da96f) {
      self.var_aa1ab061871da96f = 1;
      player hud_message::showerrormessage(%"ZM_T10_GOBBLEGUM/HELLPING_HOUND_AI_MESSAGE");
    }

    thread function_b9df79c3c9f570c8(player, 1);
  }
}

function private function_b9df79c3c9f570c8(player, var_e97c7cacc7adc0f3 = 0) {
  if(zone_manager::function_90e5c3e2272b0130(self.origin) == player zone_manager::function_90e5c3e2272b0130(player.origin)) {
    return false;
  }

  if(var_e97c7cacc7adc0f3 && distancesquared(self.origin, player.origin) <= 5760000) {
    return false;
  }

  var_b0ac8b6d5e886951 = anglesToForward((0, player getplayerangles()[1], 0));
  teleport_target = getclosestpointonnavmesh(player.origin + var_b0ac8b6d5e886951 * 200, player);

  if(!var_e97c7cacc7adc0f3 || !isDefined(teleport_target) || !zone_manager::function_65305a611c6226d9(teleport_target)) {
    teleport_target = getclosestpointonnavmesh(player.origin, player);
  }

  var_cc5ad1ca0900aa3b = self findpath(teleport_target, player getorigin());

  if(isDefined(teleport_target) && zone_manager::function_65305a611c6226d9(teleport_target) && isDefined(var_cc5ad1ca0900aa3b)) {
    self setOrigin(teleport_target);
    self notify(#"hash_21563b0f0f5e277d");
    return true;
  }

  return false;
}

function private function_423593630f3cd9c8() {
  self endon(#"death");
  level endon(#"game_ended");
  last_pos = self.origin;
  var_a6fcb4dba8aaec0e = 0;

  while(true) {
    wait 0.5;

    if(!isDefined(self.enemy) || !isalive(self.enemy)) {
      var_a6fcb4dba8aaec0e = 0;
      last_pos = self.origin;

      if(self.var_bedcc2e294e286e0) {
        self notify(#"helping_hound_destroy_stuck_nav");
      }

      continue;
    }

    var_527497df3a133103 = distancesquared(last_pos, self.origin);

    if(var_527497df3a133103 <= 576) {
      var_a6fcb4dba8aaec0e += 0.5;

      if(var_a6fcb4dba8aaec0e >= 2 && !isDefined(self.var_bedcc2e294e286e0)) {
        self.var_bedcc2e294e286e0 = createnavbadplacebyent(self);
        self.var_4c776032bb08b6ae = "helping_hound_stuck_" + self getentitynumber();
        createnavrepulsor(self.var_4c776032bb08b6ae, -1, self, 32, 0);
        thread function_e87f76e3f2c1ce64(self.var_bedcc2e294e286e0, self.var_4c776032bb08b6ae);
      }

      continue;
    }

    var_a6fcb4dba8aaec0e = 0;
    last_pos = self.origin;

    if(self.var_bedcc2e294e286e0) {
      self notify(#"helping_hound_destroy_stuck_nav");
    }
  }
}

function private function_e87f76e3f2c1ce64(var_8de6f80b3674ce04, repulsor_name) {
  level endon(#"game_ended");
  msg = utility::waittill_any_in_array_or_timeout(["death", "helping_hound_destroy_stuck_nav"], 8);

  if(isDefined(var_8de6f80b3674ce04)) {
    destroynavobstacle(var_8de6f80b3674ce04);
  }

  destroynavrepulsor(repulsor_name);

  if(msg != "death") {
    if(self.var_bedcc2e294e286e0 == var_8de6f80b3674ce04) {
      self.var_bedcc2e294e286e0 = undefined;
    }

    if(self.var_4c776032bb08b6ae == repulsor_name) {
      self.var_4c776032bb08b6ae = undefined;
    }
  }
}

function private function_954617849d9a4009(params) {
  if(!isDefined(self.var_82d6de6bb0b4a788)) {
    return;
  }

  self.var_82d6de6bb0b4a788 endon(#"death", #"hash_21563b0f0f5e277d");
  self endon(#"hash_4f25592308c0bbaa", #"disconnect");
  level endon(#"game_ended");
  wait 3;

  if(isDefined(self.var_82d6de6bb0b4a788)) {
    while(true) {
      self.var_82d6de6bb0b4a788 function_b9df79c3c9f570c8(self);
      wait 0.5;
    }
  }
}

function private on_player_disconnect(params) {
  if(isDefined(self.var_82d6de6bb0b4a788)) {
    self notify(#"hash_4f25592308c0bbaa");
    var_62f538f25aff1d94 = self.var_82d6de6bb0b4a788;

    if(isDefined(var_62f538f25aff1d94)) {
      var_62f538f25aff1d94 val::set(#"hash_b76808ed47149dc3", "damage", 1);
      var_62f538f25aff1d94 val::set(#"hash_b76808ed47149dc3", "death", 1);
      var_62f538f25aff1d94 val::set(#"hash_b76808ed47149dc3", "damageshield", 0);
      var_62f538f25aff1d94 dodamage(var_62f538f25aff1d94.health + 1000, var_62f538f25aff1d94.origin);
    }
  }
}