/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\traps\rocket_trap.gsc
***********************************************/

#using scripts\mp\zm\traps\trap_core.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;

#namespace namespace_973ae59d4a5d5a8;

function init() {
  level._effect["rocket_explode_vfx"] = loadfxasset("vfx_t10_core_strk_warmachine_grenade_explosion_dirt");
  level._effect["mini_rocket"] = loadfxasset("vfx_t10_levels_zm_bloodstone_lost_fire_wisp");
  level utility::flag_wait("begin_round_logic");
  namespace_10a2622e5cab3909::function_63a557f0f22161af("rocket_trap_switch", &function_f2714ab92ef08d76, &function_6e3ce8822466efa1);
  level utility::flag_wait("rocket_trap_switch_trap_init_finished");
  level.var_973ae59d4a5d5a8 = spawnStruct();
  level.var_973ae59d4a5d5a8.Panels = [];
  level.var_973ae59d4a5d5a8.weapons = ["rocket_trap_proj_weapon", "rocket_trap_proj_weapon_speed_200"];
  level.var_973ae59d4a5d5a8.tags = ["tag_missile_01", "tag_missile_02", "tag_missile_03", "tag_missile_04", "tag_missile_05", "tag_missile_06", "tag_missile_07", "tag_missile_08", "tag_missile_09", "tag_missile_13", "tag_missile_14", "tag_missile_15", "tag_missile_16", "tag_missile_17", "tag_missile_18", "tag_missile_19", "tag_missile_20", "tag_missile_21"];

  foreach(var_f5d93163bb80f7b in level.var_f301c0b95ea728e2) {
    if(var_f5d93163bb80f7b.targetname == "rocket_trap_switch") {
      index = level.var_973ae59d4a5d5a8.Panels.size;

      foreach(var_48fb688db8815cc1 in var_f5d93163bb80f7b.var_243a1acc47edb76) {
        level.var_973ae59d4a5d5a8.Panels[index] = var_48fb688db8815cc1.var_7aec9808165fa725;
        level.var_973ae59d4a5d5a8.Panels[index].var_afcdd2e924f2713f = [];
        level.var_973ae59d4a5d5a8.Panels[index].var_2f7f114d97aa3dff = [];

        foreach(tag in level.var_973ae59d4a5d5a8.tags) {
          var_b787a996c5de9fcd = spawnStruct();
          var_b787a996c5de9fcd.tag = tag;
          tag_origin = level.var_973ae59d4a5d5a8.Panels[index] gettagorigin(tag);
          tag_angles = level.var_973ae59d4a5d5a8.Panels[index] gettagangles(tag);
          var_b787a996c5de9fcd.angles = tag_angles;
          var_b787a996c5de9fcd.origin = tag_origin + anglesToForward(tag_angles) * 4;
          level.var_973ae59d4a5d5a8.Panels[index].var_afcdd2e924f2713f[level.var_973ae59d4a5d5a8.Panels[index].var_afcdd2e924f2713f.size] = var_b787a996c5de9fcd;
          level.var_973ae59d4a5d5a8.Panels[index] function_f0e5bd35c8e1a3c3(var_b787a996c5de9fcd, tag);
        }

        var_3010f232fa3880d9 = utility::getStructArray(var_48fb688db8815cc1.target, "targetname");

        foreach(var_b787a996c5de9fcd in var_3010f232fa3880d9) {
          level.var_973ae59d4a5d5a8.Panels[index].var_2f7f114d97aa3dff[level.var_973ae59d4a5d5a8.Panels[index].var_2f7f114d97aa3dff.size] = var_b787a996c5de9fcd;
        }
      }
    }
  }
}

function private function_f0e5bd35c8e1a3c3(var_a6c9bea31eda39bf, tag) {
  var_a6c9bea31eda39bf.mdl = utility::spawn_model(%"sat_zm_machinery_rocket_missile_01", var_a6c9bea31eda39bf.origin, var_a6c9bea31eda39bf.angles);
  var_a6c9bea31eda39bf.mdl linkTo(self, tag);
}

function private function_f2714ab92ef08d76(activator) {
  if(isDefined(activator) && !activator utility::ent_flag("rocket_trap_first_kill_vo")) {
    if(!level callback::exists("on_zombie_ai_killed", &function_47bc6bd1d8806996)) {
      params = spawnStruct();
      params.activator = activator;
      level callback::add("on_zombie_ai_killed", &function_47bc6bd1d8806996, params);
    }
  }

  self.active = 1;
  thread function_86f9de8dfc20d4e6(activator);
  thread function_85a1fa09392dc5dc();
}

function private function_86f9de8dfc20d4e6(activator) {
  level endon(#"game_ended");
  self endon(#"hash_7ba3639406d0d454");

  for(i = 0; i < 15; i++) {
    childthread function_497328c29ae7256d(activator);
    wait 1;
  }
}

function private function_497328c29ae7256d(activator) {
  thread function_19c3af0e693b6a13(activator);
  waittime = randomfloatrange(0.1, 0.3);
  wait waittime;
  thread function_19c3af0e693b6a13(activator);
}

function private function_85a1fa09392dc5dc() {
  level endon(#"game_ended");
  self endon(#"death");
  self.var_7aec9808165fa725 utility::function_32b24db3127bff40("additional", "replenish");
  wait 0.8;

  while(true) {
    wait 1;
    var_2c073a5c4266ff1e = 0;

    foreach(var_a6c9bea31eda39bf in self.var_7aec9808165fa725.var_afcdd2e924f2713f) {
      if(var_a6c9bea31eda39bf.fired) {
        self.var_7aec9808165fa725 utility::function_32b24db3127bff40("replenish_sfx", "playsound");
        var_a6c9bea31eda39bf thread function_218870163c5bf7b5();
        var_2c073a5c4266ff1e = 1;
        break;
      }
    }

    if(!var_2c073a5c4266ff1e && !self.active) {
      return;
    }
  }
}

function private function_218870163c5bf7b5() {
  level endon(#"game_ended");
  self.fired = 0;
  self.var_270fe673d4042a04 = 1;
  self.mdl setlinkedorigin((-9, 0, 0));
  self.mdl show();
  waitframe();
  self.mdl movetolinked((0, 0, 0), 1);
  wait 1;
  self.var_270fe673d4042a04 = 0;
}

function private function_19c3af0e693b6a13(activator) {
  level endon(#"game_ended");
  self endon(#"death");
  var_1279f0f92e9037e3 = [];

  foreach(var_a6c9bea31eda39bf in self.var_7aec9808165fa725.var_afcdd2e924f2713f) {
    if(!var_a6c9bea31eda39bf.fired && !var_a6c9bea31eda39bf.var_270fe673d4042a04) {
      var_1279f0f92e9037e3[var_1279f0f92e9037e3.size] = var_a6c9bea31eda39bf;
    }
  }

  if(var_1279f0f92e9037e3.size == 0) {
    return;
  }

  var_a6c9bea31eda39bf = utility::array_random(var_1279f0f92e9037e3);
  var_c9f1734d402818a = utility::array_random(self.var_7aec9808165fa725.var_2f7f114d97aa3dff);
  ents = getplayersandaiarrayinradius(var_c9f1734d402818a.origin, var_c9f1734d402818a.radius);
  var_9a924504f81fd674 = [];

  foreach(ent in ents) {
    if(isai(ent) && isDefined(ent.team) && ent.team == "team_two_hundred") {
      if(!isDefined(var_9a924504f81fd674)) {
        var_9a924504f81fd674 = [];
      }

      var_9a924504f81fd674[var_9a924504f81fd674.size] = ent;
    }
  }

  var_726a3daa179c0c69 = utility::array_random(var_9a924504f81fd674);
  hit_position = undefined;

  if(var_726a3daa179c0c69) {
    var_c1d267c4624f01e6 = getclosestpointonnavmesh(var_726a3daa179c0c69.origin);

    if(var_c1d267c4624f01e6) {
      hit_position = var_c1d267c4624f01e6;
    } else {
      hit_position = var_726a3daa179c0c69.origin;
    }
  } else {
    offset = (randomintrange(var_c9f1734d402818a.radius * -1, var_c9f1734d402818a.radius), randomintrange(var_c9f1734d402818a.radius * -1, var_c9f1734d402818a.radius), 0);
    var_c1d267c4624f01e6 = getclosestpointonnavmesh(var_c9f1734d402818a.origin + offset);

    if(var_c1d267c4624f01e6) {
      hit_position = var_c1d267c4624f01e6;
    } else {
      hit_position = var_c9f1734d402818a.origin;
    }
  }

  var_a6c9bea31eda39bf.fired = 1;
  var_a6c9bea31eda39bf.mdl hide();
  weapon_name = utility::array_random(level.var_973ae59d4a5d5a8.weapons);
  var_eb1f96c921ef5095 = var_a6c9bea31eda39bf.origin;
  var_3c82a541e87599ee = var_eb1f96c921ef5095 + anglesToForward(var_a6c9bea31eda39bf.angles) * 100;
  var_3c82a541e87599ee -= (0, 0, 40);
  rocket = weapon_utility::_magicbullet(makeweapon(weapon_name), var_eb1f96c921ef5095, var_3c82a541e87599ee);
  rocket.targetname = "trap_attacker";
  rocket.activator = activator;
  rocket thread function_a3e3ca0b12668995(hit_position);
  rocket thread function_eb613b321807432c();
  rocket thread function_58e6de9d23daecdc(self.attack_entity.activator, self.attack_entity);
  self.var_7aec9808165fa725 utility::function_7c10ea82c1e305b8(var_a6c9bea31eda39bf.tag, "on");

  utility::draw_line_for_time(var_eb1f96c921ef5095, hit_position, 1, 0, 0, 1);
  sphere(var_eb1f96c921ef5095, 10, (1, 0, 0), 0, 3);
  sphere(var_3c82a541e87599ee, 10, (1, 0, 0), 0, 3);
}

function private function_a3e3ca0b12668995(hit_position) {
  level endon(#"game_ended");
  wait 0.05;

  if(self) {
    self missile_settargetpos(hit_position);
  }
}

function private function_eb613b321807432c() {
  level endon(#"game_ended");
  self endon(#"death");

  for(var_181b14bb07adf969 = self.origin; true; var_181b14bb07adf969 = var_e6ef1231966449aa) {
    waitframe();
    var_e6ef1231966449aa = self.origin;
    delta = var_e6ef1231966449aa - var_181b14bb07adf969;

    if(length(delta) < 0.0001) {
      continue;
    }

    self.angles = vectortoangles(delta);
  }
}

function private function_58e6de9d23daecdc(attacker, attack_entity) {
  self waittill(#"death", attacker, cause, objweapon, meansofdeath);

  if(isDefined(self)) {
    function_de3ec6e92ba86409(self.origin);
    var_d0bf10f61a87b364 = getaiarrayinradius(self.origin, 250, "team_two_hundred");
    a_ents = getentarrayinradius(undefined, undefined, self.origin, 250, 1);
    players = [];

    foreach(ent in a_ents) {
      if(isPlayer(ent)) {
        if(!isDefined(players)) {
          players = [];
        }

        players[players.size] = ent;
      }
    }

    function_393674333c232d49(var_d0bf10f61a87b364, players, attacker, attack_entity);
  }
}

function private function_393674333c232d49(var_d0bf10f61a87b364, players, attacker, attack_entity) {
  if(var_d0bf10f61a87b364) {
    var_4e00ee8d01ee7fa3 = 100;

    foreach(var_ea616919227739f in var_d0bf10f61a87b364) {
      if(isalive(var_ea616919227739f)) {
        if(issubstr(var_ea616919227739f.aicategory, "normal")) {
          var_4e00ee8d01ee7fa3 = var_ea616919227739f.maxhealth;
        } else {
          var_4e00ee8d01ee7fa3 = var_ea616919227739f.maxhealth * 0.05;
        }

        var_ea616919227739f utility::ent_flag_set("rocket_trap_kill");
        var_ea616919227739f dodamage(var_4e00ee8d01ee7fa3, var_ea616919227739f.origin, attack_entity, attack_entity, "MOD_PROJECTILE");
      }
    }
  }

  if(players) {
    foreach(player in players) {
      if(isalive(player)) {
        if(val::get("damage")) {
          var_4e00ee8d01ee7fa3 = player.maxhealth * 0.05;

          if(armor::hasarmor()) {
            armor::setarmorhealth(self.armorhealth - 20);
            self playRumbleOnEntity("dafg_rumble_light");
            earthquake(0.2, 0.5, self.origin, 100);
            continue;
          }

          player dodamage(var_4e00ee8d01ee7fa3, player.origin, attack_entity, attack_entity, "MOD_PROJECTILE");
        }
      }
    }
  }
}

function private function_de3ec6e92ba86409(hit_position) {
  earthquake(0.6, 2.5, hit_position, 400);
  playrumbleonposition("damage_heavy", hit_position);
}

function private function_6e3ce8822466efa1(activator) {
  self notify(#"hash_7ba3639406d0d454");
  self.active = 0;
  level callback::remove("on_zombie_ai_killed", &function_47bc6bd1d8806996);
}

function private function_47bc6bd1d8806996(params, var_82a9e1b3da572654) {
  if(!isDefined(var_82a9e1b3da572654.activator)) {
    return;
  }

  if(var_82a9e1b3da572654.activator utility::ent_flag("rocket_trap_first_kill_vo")) {
    return;
  }

  level callback::remove("on_zombie_ai_killed", &function_47bc6bd1d8806996);
  var_82a9e1b3da572654.activator utility::ent_flag_set("rocket_trap_first_kill_vo");
  var_db75d3de862ce072 = var_82a9e1b3da572654.activator zm_vo::function_8c1a12974bd11f01(#"rocket_trap_first_kill_vo");

  if(!var_db75d3de862ce072 && var_82a9e1b3da572654.activator) {
    var_82a9e1b3da572654.activator utility::ent_flag_clear("rocket_trap_first_kill_vo");
  }
}