/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c1e16e1162d066f.gsc
**********************************************/

#using scripts\mp\common\equipment\combataxe.gsc;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using scripts\mp\common\equipment\sensor_grenade.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4a3480d2e0833b9b;
#using script_4d0423a04b5e07d6;
#using scripts\mp\common\equipment\molotov.gsc;
#using scripts\mp\common\equipment\c4.gsc;
#using script_6549c4611bbb9960;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\common\equipment\decoy_grenade.gsc;
#using scripts\common\callbacks;
#using scripts\common\status_effects\effect_slow;
#using scripts\common\utility;
#using scripts\mp\ai_behavior;
#using scripts\mp\radiation;

#namespace namespace_111eb8cee3707891;

function function_86ebf122bc776db5(var_406d83a4ee2980b7 = 0) {
  if(utility::flag("flag_area_denial_zone_init_begin") || utility::flag("flag_area_denial_zone_init_complete")) {
    return;
  }

  utility::flag_set("flag_area_denial_zone_init_begin");
  level.var_117f58399f256fb6 = spawnStruct();
  level.var_117f58399f256fb6.var_23bd2c7f10918114 = 3;
  level.var_117f58399f256fb6.var_69e0a784e0cbf010 = int(2);
  level.var_117f58399f256fb6.var_4174d31098d8b9f8 = 1;
  level.var_117f58399f256fb6.var_608be8a9cfbc6a3c = int(2);
  level.var_117f58399f256fb6.var_bd1fe09d78a11cc1 = 10;
  level.var_117f58399f256fb6.var_e0ecc68b7585f3cd = int(20);
  level.var_117f58399f256fb6.var_824f15a6c14f90ee = 0.75;
  level.var_117f58399f256fb6.var_b7df0372b99adddd = 1.25;
  level.var_117f58399f256fb6.var_c5f71252faa1db0b = 0.4;
  level.var_117f58399f256fb6.var_3603e273cd00a54b = 4000;
  level.var_117f58399f256fb6.var_a65f83dabb771eca = "Radiation_Sat_Ob_inner";
  level.var_117f58399f256fb6.var_b35de6753ccd8811 = "Radiation_Sat_Ob_outer";
  level.var_117f58399f256fb6.var_bd84acd4fff0b4d9 = "mp_sat_ob_gemini";
  level.var_117f58399f256fb6.var_e9a329debf084432 = "mp_sat_ob_gemini_inverted";
  function_25d4a7092004ab79(var_406d83a4ee2980b7);
  function_4039668d9e2ee8dd();
  zombie_utils::function_dfae6a5bd222c586(&function_c679bbb8ccd66277);
  agent_utils::function_168d65b5587f8d40(&function_b54b4c27d991b458);
  level.var_117f58399f256fb6.var_a7391b703cb9fd3 = [];
  utility::flag_set("flag_area_denial_zone_init_complete");
}

function function_47e86714392d46b4(struct_targetname, zone_radius, var_406d83a4ee2980b7 = 0, var_f42fe54287ff7b8e = 0) {
  var_8c4fe62d01999d1e = utility::getStruct(struct_targetname, "targetname");

  if(!isDefined(zone_radius)) {
    if(isDefined(var_8c4fe62d01999d1e.radius)) {
      zone_radius = var_8c4fe62d01999d1e.radius;
    } else {
      zone_radius = 2048;
    }
  }

  var_117f58399f256fb6 = function_76f1b56fc487b23b(struct_targetname, var_8c4fe62d01999d1e.origin, zone_radius, var_406d83a4ee2980b7, var_f42fe54287ff7b8e);
  return var_117f58399f256fb6;
}

function function_76f1b56fc487b23b(var_e57a27720b8d6564, zone_origin, zone_radius, var_406d83a4ee2980b7 = 0, var_f42fe54287ff7b8e = 0) {
  if(!level utility::flag("flag_area_denial_zone_init_begin")) {
    function_86ebf122bc776db5();
  } else {
    utility::flag_wait("flag_area_denial_zone_init_complete");
  }

  function_25d4a7092004ab79(var_406d83a4ee2980b7);
  QUEST_CIRCLE = function_f570090a98313b59(var_406d83a4ee2980b7);
  waitframe();
  radiation = radiation::create(zone_origin, zone_radius, level.var_117f58399f256fb6.var_4174d31098d8b9f8, QUEST_CIRCLE, 1, var_406d83a4ee2980b7);
  level.var_117f58399f256fb6.var_a7391b703cb9fd3[level.var_117f58399f256fb6.var_a7391b703cb9fd3.size] = radiation;
  radiation.var_e57a27720b8d6564 = var_e57a27720b8d6564;
  radiation.var_836f4dfb2857a27d = [];
  radiation radiation::function_1de5a68ddcf339aa(level.var_117f58399f256fb6.var_69e0a784e0cbf010, level.var_117f58399f256fb6.var_608be8a9cfbc6a3c, level.var_117f58399f256fb6.var_bd1fe09d78a11cc1, level.var_117f58399f256fb6.var_e0ecc68b7585f3cd);
  radiation callback::add("player_entered_radiation", &function_6258359d76339439);
  radiation callback::add("player_exited_radiation", &function_3fb0848c4a63b803);

  if(var_f42fe54287ff7b8e) {
    radiation radiation::function_ce732717f97e2875(1);
  }

  radiation thread function_7949f90115588fab();
  radiation thread function_2c1a012509821fdf();

  if(var_406d83a4ee2980b7) {
    radiation.var_e0dd4b03666cb7e8 = exclusion_zones::function_13326ea977bfb539(zone_origin, (2 * zone_radius, 0, 0), (0, 0, 0), 1);
  }

  return radiation;
}

function function_25d4a7092004ab79(var_406d83a4ee2980b7 = 0) {
  if(var_406d83a4ee2980b7 == level.var_117f58399f256fb6.var_406d83a4ee2980b7) {
    return;
  }

  if(var_406d83a4ee2980b7) {
    var_9c3844cbf66ca56d = level.var_117f58399f256fb6.var_bd84acd4fff0b4d9;
  } else {
    var_9c3844cbf66ca56d = level.var_117f58399f256fb6.var_e9a329debf084432;
  }

  setgameprops(var_9c3844cbf66ca56d);
  level.var_117f58399f256fb6.var_406d83a4ee2980b7 = var_406d83a4ee2980b7;
}

function function_f570090a98313b59(var_406d83a4ee2980b7 = 0) {
  if(var_406d83a4ee2980b7) {
    QUEST_CIRCLE = level.var_117f58399f256fb6.var_b35de6753ccd8811;
  } else {
    QUEST_CIRCLE = level.var_117f58399f256fb6.var_a65f83dabb771eca;
  }

  return QUEST_CIRCLE;
}

function function_f94c18166de9f51d(var_e57a27720b8d6564, var_21f74ac991a86865, var_26f678482f6fcd99, var_9e83f25934a9183f) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!isDefined(var_21f74ac991a86865)) {
    var_21f74ac991a86865 = radiation.origin;
  }

  if(!isDefined(var_26f678482f6fcd99)) {
    var_26f678482f6fcd99 = radiation.radius;
  }

  if(!isDefined(var_9e83f25934a9183f)) {
    var_9e83f25934a9183f = 10;
  }

  radiation radiation::transform(var_21f74ac991a86865, var_26f678482f6fcd99, var_9e83f25934a9183f);
}

function function_e6a32356fff3021f(var_e57a27720b8d6564, var_5454f57201136c19, var_608be8a9cfbc6a3c, var_e33c73db84fb1b6b, var_e0ecc68b7585f3cd) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);
  radiation radiation::function_1de5a68ddcf339aa(var_5454f57201136c19, var_608be8a9cfbc6a3c, var_e33c73db84fb1b6b, var_e0ecc68b7585f3cd);
}

function function_a5e080cd4acacc53(var_e57a27720b8d6564) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);
  radiation.var_157cb954bcf8cf19 = 1;

  if(radiation function_5a0008e97a795c3f()) {
    radiation function_7ff054a3cef544cd();
  }

  a_players = radiation.var_836f4dfb2857a27d;

  if(a_players.size > 0) {
    foreach(player in a_players) {
      if(isDefined(player)) {
        radiation.var_836f4dfb2857a27d = arrayremove(radiation.var_836f4dfb2857a27d, player);
        player.var_a7391b703cb9fd3 = arrayremove(player.var_a7391b703cb9fd3, radiation);
      }
    }
  }

  level.var_117f58399f256fb6.var_a7391b703cb9fd3 = arrayremove(level.var_117f58399f256fb6.var_a7391b703cb9fd3, radiation);
  radiation radiation::destroy();
  waitframe();

  if(a_players.size > 0) {
    foreach(player in a_players) {
      if(isDefined(player) && player utility::ent_flag("player_in_adz")) {
        player thread function_60b5ccb73d52d6c7();
      }
    }
  }
}

function function_f0f0de6800121e38(var_67e33d847e4fccd1, var_e57a27720b8d6564) {
  level utility::flag_wait(var_67e33d847e4fccd1);

  if(isDefined(function_a1b5ffd498b3f262(var_e57a27720b8d6564))) {
    function_a5e080cd4acacc53(var_e57a27720b8d6564);
    return;
  }

  if(function_75cf7cbba7a3a376()) {
    function_a5e080cd4acacc53();
  }
}

function function_75cf7cbba7a3a376() {
  if(!level utility::flag("flag_area_denial_zone_init_begin")) {
    function_86ebf122bc776db5();
  } else {
    utility::flag_wait("flag_area_denial_zone_init_complete");
  }

  if(level.var_117f58399f256fb6.var_a7391b703cb9fd3.size > 0) {
    for(i = 0; i < level.var_117f58399f256fb6.var_a7391b703cb9fd3.size; i++) {
      if(level.var_117f58399f256fb6.var_a7391b703cb9fd3[i] == self) {
        return true;
      }
    }
  }

  return false;
}

function function_a1b5ffd498b3f262(var_e57a27720b8d6564) {
  if(!level utility::flag("flag_area_denial_zone_init_begin")) {
    function_86ebf122bc776db5();
  } else {
    utility::flag_wait("flag_area_denial_zone_init_complete");
  }

  if(level.var_117f58399f256fb6.var_a7391b703cb9fd3.size > 0) {
    for(i = 0; i < level.var_117f58399f256fb6.var_a7391b703cb9fd3.size; i++) {
      if(level.var_117f58399f256fb6.var_a7391b703cb9fd3[i].var_e57a27720b8d6564 == var_e57a27720b8d6564) {
        return level.var_117f58399f256fb6.var_a7391b703cb9fd3[i];
      }
    }
  }
}

function function_4b41c5c58f1cce95(var_e57a27720b8d6564) {
  if(!level utility::flag("flag_area_denial_zone_init_begin")) {
    function_86ebf122bc776db5();
  } else {
    utility::flag_wait("flag_area_denial_zone_init_complete");
  }

  if(isDefined(self) && function_75cf7cbba7a3a376()) {
    radiation = self;
  } else {
    radiation = function_a1b5ffd498b3f262(var_e57a27720b8d6564);
  }

  if(isDefined(var_e57a27720b8d6564)) {
    assert(isDefined(radiation), "<dev string:x24>" + var_e57a27720b8d6564);
  } else {
    assert(isDefined(radiation), "<dev string:x57>");
  }

  return radiation;
}

function function_6258359d76339439(params) {
  player = params.player;

  if(!self.var_157cb954bcf8cf19 && isDefined(player) && !isbot(player)) {
    player thread function_39afabfb4aa667d5(self);
    player playrumbleonpositionforclient("damage_heavy", player.origin);
  }
}

function function_3fb0848c4a63b803(params) {
  player = params.player;

  if(isDefined(player) && isDefined(self) && isDefined(self.var_836f4dfb2857a27d) && isDefined(player.var_a7391b703cb9fd3) && !isbot(player)) {
    self.var_836f4dfb2857a27d = arrayremove(self.var_836f4dfb2857a27d, player);
    player.var_a7391b703cb9fd3 = arrayremove(player.var_a7391b703cb9fd3, self);
    player thread function_60b5ccb73d52d6c7();
  }
}

function function_99f3638286da180d(params) {
  if(isDefined(self)) {
    utility::function_32b24db3127bff40("aether_storm_sfx", "off");
  }
}

function function_39afabfb4aa667d5(radiation) {
  self notify(#"hash_a213d0662502ca73");
  self endon(#"hash_a213d0662502ca73");
  level endon(#"game_ended");
  radiation endon(#"radiation_destroyed");
  self endon(#"death");

  if(!isDefined(self.var_a7391b703cb9fd3)) {
    self.var_a7391b703cb9fd3 = [];
  }

  if(!arraycontains(self.var_a7391b703cb9fd3, radiation)) {
    self.var_a7391b703cb9fd3[self.var_a7391b703cb9fd3.size] = radiation;
  }

  if(!arraycontains(radiation.var_836f4dfb2857a27d, self)) {
    radiation.var_836f4dfb2857a27d[radiation.var_836f4dfb2857a27d.size] = self;
  }

  if(utility::ent_flag("player_in_adz")) {
    return;
  }

  utility::function_32b24db3127bff40("aether_storm_sfx", "activate");
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
    #postfxbundlename: % "sat_ob_cradle_gas_circle_hallucination_gas_medium"}, 1, 1);
  shellshock_utility_cpmp::_shellshock(%"gas_grenade_heavy_mp", #"gas", 1.5, 1);
  utility::ent_flag_set("player_in_adz");
}

function function_60b5ccb73d52d6c7() {
  level endon(#"game_ended");
  self endon(#"death");

  if(self.var_a7391b703cb9fd3.size > 0) {
    return;
  }

  utility::function_32b24db3127bff40("aether_storm_sfx", "off");
  utility::ent_flag_clear("player_in_adz");
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
    #postfxbundlename: % "sat_ob_cradle_gas_circle_hallucination_gas_medium"});
  shellshock_utility_cpmp::_stopshellshock();
}

function private function_7949f90115588fab() {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  var_dd77a4915a40fde6 = 0;
  var_279caeaf4bfadb0c = [];
  var_f375106bdae9572b = undefined;
  var_2a669c0765836c0e = undefined;
  var_456fca0594399bfb = undefined;

  while(function_75cf7cbba7a3a376()) {
    var_279caeaf4bfadb0c = getaiarrayinradius(self.origin, self.radius * 3, "all");

    foreach(agent in var_279caeaf4bfadb0c) {
      if(!isalive(agent) || agent.var_1e2afba6dedb6c52 || agent.var_b5ee399a718d6a57) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      var_456fca0594399bfb = radiation::function_d02c57280840d25(agent.origin);

      if(agent.type == "zombie") {
        if(var_456fca0594399bfb) {
          if(!agent utility::ent_flag("adz_active")) {
            agent utility::ent_flag_set("adz_active");
          }
        } else if(agent utility::ent_flag("adz_active")) {
          agent utility::ent_flag_clear("adz_active");
        }
      } else {
        if(var_456fca0594399bfb && !agent utility::ent_flag("adz_immune")) {
          if(!agent utility::ent_flag("adz_active")) {
            agent utility::ent_flag_set("adz_active");

            if(!isDefined(agent.var_93cc49af81199859) || gettime() - agent.var_93cc49af81199859 >= level.var_117f58399f256fb6.var_3603e273cd00a54b) {
              damage = (agent.maxhealth ?? 100) * level.var_117f58399f256fb6.var_c5f71252faa1db0b;
              agent dodamage(int(damage), agent.origin, undefined, undefined, "MOD_TRIGGER_HURT", level.radiation.damageweapon, "torso_upper");
              agent.var_93cc49af81199859 = gettime();
            }
          }
        } else if(agent utility::ent_flag("adz_active")) {
          agent utility::ent_flag_clear("adz_active");
        }

        if(isalive(agent) && !agent.var_9bc2950232e77f84 && !agent utility::ent_flag("adz_immune")) {
          var_f375106bdae9572b = agent.origin + 2000 * vectorNormalize(agent.origin - self.origin);
          var_2a669c0765836c0e = getclosestpointonnavmesh(var_f375106bdae9572b);

          if(lengthsquared(var_f375106bdae9572b - var_2a669c0765836c0e) < 1000000) {
            thread ai_behavior::behavior_combatRushOrigin(agent, var_f375106bdae9572b);
          }
        }
      }

      var_dd77a4915a40fde6 += 1;

      if(var_dd77a4915a40fde6 > 5) {
        var_dd77a4915a40fde6 = 0;
        waitframe();
      }
    }

    var_dd77a4915a40fde6 = 0;
    wait 1;
  }
}

function private function_2c1a012509821fdf() {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  var_dd77a4915a40fde6 = 0;

  while(function_75cf7cbba7a3a376()) {
    var_e3b5f9b5bbe75a4a = [[level.getactiveequipmentarray]]();
    ents = arraycombine(level.activekillstreaks, var_e3b5f9b5bbe75a4a, level.grenades, level.vehicle.all, level.cratedata.crates);
    ents = function_5713d46873b29625(ents);
    ents = arrayremoveduplicates(ents);

    foreach(ent in ents) {
      if(!isDefined(ent)) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      if(ent.exploding || ent.var_b33cbd17ef7d08e1) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      if(!isPlayer(ent.owner)) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      var_59c7953c6fd72dbb = radiation::function_d02c57280840d25(ent.origin);

      if(!var_59c7953c6fd72dbb) {
        var_dd77a4915a40fde6 += 0.1;
        continue;
      }

      if(ent isscriptable()) {
        if(ent utility::ent_flag("remote_sentry_deployed") || ent utility::ent_flag("mini_sentry_deployed")) {
          ent thread function_aecfb7e8c527aa2();
        }
      } else {
        ent thread function_aecfb7e8c527aa2();
      }

      var_dd77a4915a40fde6 += 1;

      if(var_dd77a4915a40fde6 > 3) {
        var_dd77a4915a40fde6 = 0;
        waitframe();
      }
    }

    var_dd77a4915a40fde6 = 0;
    wait 1;
  }
}

function private function_aecfb7e8c527aa2() {
  self endon(#"death");
  var_215b31ffda04019b = function_61cb206ddc0c378f(self);

  if(isDefined(var_215b31ffda04019b)) {
    if(arraycontains(["equip_cluster_grenade_submunition", "equip_semtex", "equip_frag", "equip_emp", "equip_smoke"], var_215b31ffda04019b)) {
      self detonate();
      return;
    }

    if(arraycontains(["rcxd", "sniper_drone", "tank_drone", "ground_drone_unit"], var_215b31ffda04019b)) {
      self dodamage(999999, self.origin);
      return;
    }

    if(isDefined(level.var_117f58399f256fb6.var_4f976f4af41f874a[var_215b31ffda04019b])) {
      self thread[[level.var_117f58399f256fb6.var_4f976f4af41f874a[var_215b31ffda04019b]]]();
    }

    return;
  }

  if(!isDefined(level._effect["vfx_cradle_burst"])) {
    self delete();
    return;
  }

  self.var_b33cbd17ef7d08e1 = 1;
  origin = self.origin;
  angles = self.angles;
  var_64250342fb4fe6a6 = utility::spawn_tag_origin();
  var_64250342fb4fe6a6.origin = origin;
  var_64250342fb4fe6a6.angles = angles;
  var_64250342fb4fe6a6 show();
  waitframe();
  playFXOnTag(utility::getfx("vfx_cradle_burst"), var_64250342fb4fe6a6, "tag_origin");
  earthquake(0.1, 0.2, origin, 200);
  playrumbleonposition("damage_light", origin);
  wait 0.1;
  var_64250342fb4fe6a6 delete();

  if(isDefined(self)) {
    self delete();
  }
}

function private function_61cb206ddc0c378f(ent) {
  if(isDefined(ent.equipmentref)) {
    return ent.equipmentref;
  }

  if(isDefined(ent.streakname)) {
    return ent.streakname;
  }

  if(isDefined(ent.streakref)) {
    return ent.streakref;
  }

  if(isDefined(ent.superref)) {
    return ent.superref;
  }
}

function private function_12dcfb1b7bf67d48() {
  if(!isalive(self)) {
    return;
  }

  if(self.var_d2c5a5dd33a1ad9) {
    return;
  }

  effect_slow::slow("hoarfrost", 0.5, 99999999, undefined, &function_6f6422276a2c0b11, undefined, "cold");
}

function private function_6f6422276a2c0b11(...) {}

function private function_e896c5feb734732e() {
  if(!isalive(self)) {
    return;
  }

  thread effect_slow::function_80a4bd13b5ba303a("hoarfrost");
}

function private function_287b4cc8aa1a8413(var_1d8712ee8243f426) {
  if(!isalive(self)) {
    return;
  }

  self.var_e9fe6f9e3c1024a4 = zombie_utils::function_4bf8f8029470b1a();
  var_d62a9469f84faa8c = int(max(1, zombie_utils::function_4bf8f8029470b1a() + var_1d8712ee8243f426));
  zombie_utils::function_b9f07a39b299f9d6(var_d62a9469f84faa8c);
}

function private function_5a68cab585653ffb() {
  if(!isalive(self)) {
    return;
  }

  if(isDefined(self.var_e9fe6f9e3c1024a4)) {
    zombie_utils::function_b9f07a39b299f9d6(self.var_e9fe6f9e3c1024a4);
    return;
  }

  zombie_utils::function_b9f07a39b299f9d6(zombie_utils::function_4bf8f8029470b1a());
}

function private function_c679bbb8ccd66277(params) {
  if(utility::ent_flag("adz_active") && isPlayer(params.eattacker)) {
    damage = level.var_117f58399f256fb6.var_824f15a6c14f90ee * params.idamage;
    return damage;
  }

  return -1;
}

function private function_b54b4c27d991b458(params) {
  if(utility::ent_flag("adz_active") && isPlayer(params.eattacker)) {
    damage = level.var_117f58399f256fb6.var_b7df0372b99adddd * params.idamage;
    return damage;
  }

  return -1;
}

function function_a7b3d34062d74207(var_e57a27720b8d6564, var_32885ecd10b95e6c, var_7ccb4c74f99e73fb) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);
  radiation.follow_ent = utility::spawn_script_origin(radiation.origin, (0, 0, 0));

  if(isDefined(var_32885ecd10b95e6c)) {
    if(isvector(var_32885ecd10b95e6c)) {
      radiation.follow_ent.origin = var_32885ecd10b95e6c;
    } else {
      radiation function_c541fee6c7df7a21(var_e57a27720b8d6564, var_32885ecd10b95e6c);
    }
  }

  if(!isDefined(var_7ccb4c74f99e73fb)) {
    var_7ccb4c74f99e73fb = 50;
  }

  radiation function_df6ab5364e5f8fd7(var_e57a27720b8d6564, var_7ccb4c74f99e73fb);
  radiation thread function_efa4a60a697f01c4();
}

function function_ef1d4ad50a8b1fcc(var_e57a27720b8d6564, var_af4ad8937404e772, move_speed) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!radiation function_5a0008e97a795c3f()) {
    return;
  }

  if(isDefined(move_speed)) {
    radiation function_df6ab5364e5f8fd7(var_e57a27720b8d6564, move_speed);
  }

  radiation.follow_ent.origin = var_af4ad8937404e772;
}

function function_c541fee6c7df7a21(var_e57a27720b8d6564, var_3c3058a6d0b1c680, var_2b469411263e6f76, destroy_on_death = 0) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!radiation function_5a0008e97a795c3f()) {
    return;
  }

  if(!isDefined(var_3c3058a6d0b1c680)) {
    return;
  }

  radiation function_11b3eea4905aa6ba(var_e57a27720b8d6564);
  waitframe();
  radiation.follow_ent.origin = var_3c3058a6d0b1c680.origin;
  radiation.follow_ent linkTo(var_3c3058a6d0b1c680, "tag_origin", (0, 0, 0), (0, 0, 0));

  if(isDefined(var_2b469411263e6f76)) {
    radiation function_df6ab5364e5f8fd7(var_e57a27720b8d6564, var_2b469411263e6f76);
  }

  radiation thread function_6e3a6e67dd866a61(var_3c3058a6d0b1c680, destroy_on_death);
}

function function_11b3eea4905aa6ba(var_e57a27720b8d6564) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!radiation function_5a0008e97a795c3f()) {
    return;
  }

  if(radiation.follow_ent islinked()) {
    radiation.follow_ent unlink();
  }
}

function function_df6ab5364e5f8fd7(var_e57a27720b8d6564, var_7ccb4c74f99e73fb) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!radiation function_5a0008e97a795c3f()) {
    return;
  }

  radiation.var_7ccb4c74f99e73fb = var_7ccb4c74f99e73fb;
}

function private function_efa4a60a697f01c4() {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed", #"hash_b20e8f58112e4a71");

  while(isDefined(self.follow_ent)) {
    var_684394b49e923830 = distance2d(self.follow_ent.origin, self.origin) / self.var_7ccb4c74f99e73fb;
    thread function_f94c18166de9f51d(undefined, self.follow_ent.origin, undefined, var_684394b49e923830);
    wait 1;
  }
}

function private function_c53bda643103f7e9(var_1cc56acf84b1964b) {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed", #"hash_b20e8f58112e4a71");

  while(true) {
    if(self.origin == var_1cc56acf84b1964b) {
      break;
    }

    waitframe();
  }

  self notify(#"hash_e50994d811a19c7");
}

function private function_6e3a6e67dd866a61(var_3c3058a6d0b1c680, destroy_on_death) {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  var_3c3058a6d0b1c680 waittill(#"death");

  if(destroy_on_death) {
    function_a5e080cd4acacc53();
    return;
  }

  function_11b3eea4905aa6ba();
}

function function_7ff054a3cef544cd(var_e57a27720b8d6564) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!radiation function_5a0008e97a795c3f()) {
    return;
  }

  radiation function_11b3eea4905aa6ba();
  radiation notify(#"hash_b20e8f58112e4a71");
  radiation.var_7ccb4c74f99e73fb = undefined;
  radiation.follow_ent delete();
}

function function_5a0008e97a795c3f(var_e57a27720b8d6564) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(isDefined(radiation.follow_ent)) {
    return true;
  }

  return false;
}

function function_9cc438b428df537a(var_e57a27720b8d6564, patrol_start, var_74eb10e4c024e464, var_a04f3a79e2d46454 = 3, var_8cecdd3369405f2d, var_11b065e9e75a62c9) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);
  radiation function_a7b3d34062d74207(var_e57a27720b8d6564);

  if(!isDefined(var_74eb10e4c024e464)) {
    var_74eb10e4c024e464 = 50;
  }

  var_88c44bbb39ea99c1 = utility::getStruct(patrol_start, "targetname");
  var_b7476263de9fb6ca = utility::getStruct(var_88c44bbb39ea99c1.target, "targetname");
  radiation thread function_e8c11c141b3d47f6(var_e57a27720b8d6564, var_b7476263de9fb6ca, var_74eb10e4c024e464, var_a04f3a79e2d46454);

  if(isDefined(var_8cecdd3369405f2d)) {
    if(var_8cecdd3369405f2d == "pursuit") {
      radiation thread function_99de57084ebd78a4(var_e57a27720b8d6564, var_11b065e9e75a62c9);
      return;
    }

    if(var_8cecdd3369405f2d == "pause") {
      radiation thread function_90f3374b80135150(var_e57a27720b8d6564, var_11b065e9e75a62c9);
    }
  }
}

function function_e8c11c141b3d47f6(var_e57a27720b8d6564, var_523dfd55f996f45c, var_74eb10e4c024e464, var_a04f3a79e2d46454) {
  self notify(#"hash_d48172e85813667b");
  self endon(#"hash_d48172e85813667b");
  level endon(#"game_ended");
  self endon(#"radiation_destroyed", #"stop_patrol");
  self.var_93080189176ff25f = 1;
  self.var_523dfd55f996f45c = var_523dfd55f996f45c;
  self.var_a04f3a79e2d46454 = var_a04f3a79e2d46454;
  self.var_74eb10e4c024e464 = var_74eb10e4c024e464;

  while(isDefined(self.var_523dfd55f996f45c)) {
    function_ef1d4ad50a8b1fcc(var_e57a27720b8d6564, self.var_523dfd55f996f45c.origin, self.var_74eb10e4c024e464);
    thread function_c53bda643103f7e9(self.var_523dfd55f996f45c.origin);
    self waittill(#"hash_e50994d811a19c7");

    if(self.var_a04f3a79e2d46454 > 0) {
      wait self.var_a04f3a79e2d46454;
    }

    self.var_523dfd55f996f45c = utility::getStruct(self.var_523dfd55f996f45c.target, "targetname");
  }
}

function function_99de57084ebd78a4(var_e57a27720b8d6564, var_7a295dba5c7168d0) {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  var_6829a277ba2f3b10 = undefined;
  self.var_565eda6392505669 = undefined;

  if(!isDefined(var_7a295dba5c7168d0)) {
    var_7a295dba5c7168d0 = 50;
  }

  while(true) {
    if(self.var_836f4dfb2857a27d.size > 0) {
      if(self.var_93080189176ff25f) {
        self notify(#"stop_patrol");
        self.var_93080189176ff25f = undefined;
        self.var_565eda6392505669 = 1;
      }

      if(!isDefined(var_6829a277ba2f3b10) || !arraycontains(self.var_836f4dfb2857a27d, var_6829a277ba2f3b10)) {
        var_6829a277ba2f3b10 = utility::array_random(self.var_836f4dfb2857a27d);
        function_c541fee6c7df7a21(var_e57a27720b8d6564, var_6829a277ba2f3b10, var_7a295dba5c7168d0);
      }
    } else if(self.var_565eda6392505669) {
      function_11b3eea4905aa6ba(var_e57a27720b8d6564);
      var_6829a277ba2f3b10 = undefined;
      waitframe();
      thread function_e8c11c141b3d47f6(var_e57a27720b8d6564, self.var_523dfd55f996f45c, self.var_74eb10e4c024e464, self.var_a04f3a79e2d46454);
      self.var_565eda6392505669 = undefined;
    }

    wait 1;
  }
}

function function_90f3374b80135150(var_e57a27720b8d6564, var_1acf090bd5a84c50 = 3) {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  self.var_44da0e1b1ff3e701 = undefined;
  var_c9cdccc7439284d9 = utility::function_4b74c15943231980(var_1acf090bd5a84c50);

  while(true) {
    if(self.var_836f4dfb2857a27d.size > 0) {
      if(self.var_93080189176ff25f) {
        self notify(#"stop_patrol");
        self.var_93080189176ff25f = undefined;
        self.var_44da0e1b1ff3e701 = 1;
        waitframe();
        function_ef1d4ad50a8b1fcc(var_e57a27720b8d6564, self.origin);
      }

      var_ac8347df976273c = gettime();
    } else if(self.var_44da0e1b1ff3e701 && gettime() > var_ac8347df976273c + var_c9cdccc7439284d9) {
      thread function_e8c11c141b3d47f6(var_e57a27720b8d6564, self.var_523dfd55f996f45c, self.var_74eb10e4c024e464, self.var_a04f3a79e2d46454);
      self.var_44da0e1b1ff3e701 = undefined;
    }

    wait 1;
  }
}

function function_27eacaca0a6b29fd(var_e57a27720b8d6564, var_36887ee2b76a8788, var_e7256adf1d72492d = 3) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);

  if(!isDefined(var_36887ee2b76a8788)) {
    var_36887ee2b76a8788 = radiation.radius;
  }

  radiation.var_36887ee2b76a8788 = var_36887ee2b76a8788;
  radiation.var_e7256adf1d72492d = var_e7256adf1d72492d;
  radiation callback::add("player_entered_radiation", &function_b3284bdfdf60ec92);
}

function function_95a627e587f1d1cf(var_e57a27720b8d6564) {
  radiation = function_4b41c5c58f1cce95(var_e57a27720b8d6564);
  callback::remove("player_entered_radiation", &function_b3284bdfdf60ec92);
}

function function_b3284bdfdf60ec92(params) {
  player = params.player;

  if(isDefined(player)) {
    thread function_e7d794aa31371437(player);
  }
}

function function_e7d794aa31371437(player) {
  level endon(#"game_ended");
  self endon(#"radiation_destroyed");
  player endon(#"death", #"player_exited_radiation");
  var_8b7792eab934cb8e = squared(512);

  while(true) {
    var_1f1d94236ac9b768 = getclosestpointonnavmesh(player.origin);

    if(distancesquared(player.origin, var_1f1d94236ac9b768) < var_8b7792eab934cb8e) {
      stealtheventbroadcastsimple("investigate", player, var_1f1d94236ac9b768, self.var_36887ee2b76a8788);
    }

    wait self.var_e7256adf1d72492d;
  }
}

function function_4039668d9e2ee8dd() {
  level.var_117f58399f256fb6.var_4f976f4af41f874a = [];
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_c4"] = &function_169f109de17fcc4b;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_molotov"] = &function_c043ddbc16c74216;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_combataxe"] = &function_48915aaaed036410;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_cluster_grenade"] = &function_bd4b6fe174549c0b;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_mini_sentry"] = &mini_sentry::function_ec8447ff35a8ead4;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_decoy"] = &decoy_grenade::_destroy;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_sensor_grenade"] = &sensor_grenade::destroy_sensor_grenade;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["equip_drone_launcher"] = &function_2f8e5873b332e833;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["super_drone_launcher"] = &function_b4ddf915345d231e;
  level.var_117f58399f256fb6.var_4f976f4af41f874a["remote_turret"] = &function_75b1d54493277db9;
}

function private function_169f109de17fcc4b() {
  if(isDefined(self.var_95bfba95499bb5ee) && self.var_95bfba95499bb5ee) {
    c4::c4_delete(0, 0);
    return;
  }

  c4::c4_explode(self);
}

function private function_c043ddbc16c74216() {
  molotov::function_884f345c3db7df55();
}

function private function_bd4b6fe174549c0b() {
  self stopsounds();
  self detonate();
}

function private function_48915aaaed036410() {
  level endon(#"game_ended");
  wait 0.1;
  combataxe::function_9d8f65a089e1b61();
}

function private function_2f8e5873b332e833() {
  drone_launcher::function_8ef85b782b966479(undefined, 0);
}

function private function_b4ddf915345d231e() {
  drone_launcher::function_29a35e16524e5519(undefined, 1);
}

function private function_75b1d54493277db9() {
  self notify(#"kill_turret", 1, 1, 0, 1);
}