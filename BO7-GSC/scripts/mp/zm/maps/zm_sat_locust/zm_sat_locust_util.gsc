/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_locust\zm_sat_locust_util.gsc
*******************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\zm_exfil.gsc;
#using scripts\mp\zm\zm.gsc;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using script_236edd51aea4c314;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using script_292c039f763f4b94;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using script_515fd7416398bedb;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using scripts\mp\zm\systems\zm_vo.gsc;
#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using script_7ebf3468c1644f46;
#using script_9b5f893c39bde3a;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\dialogue;
#using scripts\anim\utility;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\armor;
#using scripts\mp\class;
#using scripts\mp\common\powerups\nuke;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_e495dd30b8e3f508;

function private autoexec init() {
  utility::registersharedfunc(#"zm_sat_locust", #"hash_927f03d84df4a730", &function_2220168ba514a45f);
}

function function_a248d8d8b92fd0a5(var_b875378e4a45d8a4) {
  doorbuy = getEntArray(var_b875378e4a45d8a4, #targetname);

  foreach(door in doorbuy) {
    if(isDefined(door.s_doorbuy)) {
      return door.s_doorbuy;
    }
  }

  foreach(door in doorbuy) {
    if(door.classname == "script_brushmodel") {
      return door;
    }
  }

  a_doors = utility::getStructArray(var_b875378e4a45d8a4);

  foreach(var_1e8dcea37965c118 in a_doors) {
    return var_1e8dcea37965c118.door.s_doorbuy;
  }
}

function function_295a36ef38f5acae(ref, object) {
  assert(isxhash(ref), "<dev string:x24>");
  assert(isDefined(object), "<dev string:x3a>");
  assert(!isDefined(level.var_ebc93bee3e5fc7a7[ref]), "<dev string:x4f>" + ref + "<dev string:x5a>" + gettime());

  if(!isDefined(level.var_ebc93bee3e5fc7a7)) {
    level.var_ebc93bee3e5fc7a7 = [];
  }

  level.var_ebc93bee3e5fc7a7[ref] = object;
}

function function_57c0bf693b4063cd(ref) {
  assert(isxhash(ref), "<dev string:x24>");
  assert(isDefined(level.var_ebc93bee3e5fc7a7[ref]), "<dev string:x4f>" + ref + "<dev string:x77>" + gettime());
  return level.var_ebc93bee3e5fc7a7[ref];
}

function function_3112dc4740eb8499(ref) {
  assert(isxhash(ref), "<dev string:x24>");
  return isDefined(level.var_ebc93bee3e5fc7a7[ref]);
}

function function_222215ce3aef9da1(ref, object) {
  assert(isxhash(ref), "<dev string:x24>");
  assert(isDefined(object), "<dev string:x3a>");
  assert(isDefined(level.var_ebc93bee3e5fc7a7[ref]), "<dev string:x4f>" + ref + "<dev string:x77>" + gettime());
  level.var_ebc93bee3e5fc7a7[ref] = object;
}

function function_7bf944a5a2b76f39(ref) {
  assert(isxhash(ref), "<dev string:x24>");
  level.var_ebc93bee3e5fc7a7[ref] = undefined;
}

function function_a70056d3a99eace5(ref) {
  assert(isxhash(ref), "<dev string:x24>");

  if(function_3112dc4740eb8499(ref)) {
    var_bc8b25157da4a81 = function_57c0bf693b4063cd(ref);

    if(isarray(var_bc8b25157da4a81)) {
      foreach(obj in var_bc8b25157da4a81) {
        function_71ad0bff4c060796(obj);
      }
    } else {
      function_71ad0bff4c060796(var_bc8b25157da4a81);
    }

    function_7bf944a5a2b76f39(ref);
  }
}

function function_71ad0bff4c060796(var_bc8b25157da4a81) {
  if(isent(var_bc8b25157da4a81)) {
    var_bc8b25157da4a81 delete();
    return;
  }

  if(isstruct(var_bc8b25157da4a81)) {
    var_bc8b25157da4a81 = undefined;
    return;
  }

  if(var_bc8b25157da4a81 isscriptableinstance()) {
    if(var_bc8b25157da4a81 getscriptableparthasstate(var_bc8b25157da4a81 function_84ad2f70189ee7c3(), #"disabled")) {
      var_bc8b25157da4a81 setscriptablepartstate(var_bc8b25157da4a81 function_84ad2f70189ee7c3(), #"disabled");
      return;
    }

    var_bc8b25157da4a81 freescriptable();
  }
}

function function_21931a8eba7c0535(quest_ref, var_fe0e62bba060478e, players, params) {
  utility::array_thread(players, &function_4514f1f79d348284, quest_ref, var_fe0e62bba060478e, params);
}

function function_4514f1f79d348284(quest_ref, var_fe0e62bba060478e, params) {
  zm_quest::function_fba942a1cfd85f5d(1, 0, quest_ref, var_fe0e62bba060478e);
  zm_quest::function_fb3af5600f6a9441(1, 0, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }
}

function function_d500031798dc2c12(quest_ref, var_fe0e62bba060478e, params) {
  level zm_quest::function_fba942a1cfd85f5d(1, 1, quest_ref, var_fe0e62bba060478e);
  level zm_quest::function_fb3af5600f6a9441(1, 1, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    level function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }
}

function function_6a660cd129095358(quest_ref, var_fe0e62bba060478e, players, params) {
  utility::array_thread(players, &function_bebcac3a92f1773b, quest_ref, var_fe0e62bba060478e, params);
}

function function_bebcac3a92f1773b(quest_ref, var_fe0e62bba060478e, params) {
  zm_quest::function_fba942a1cfd85f5d(1, 0, quest_ref, var_fe0e62bba060478e);
  zm_quest::function_fb3af5600f6a9441(2, 0, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }
}

function function_8b54d0e577decf05(quest_ref, var_fe0e62bba060478e, params) {
  zm_quest::function_fba942a1cfd85f5d(1, 1, quest_ref, var_fe0e62bba060478e);
  zm_quest::function_fb3af5600f6a9441(2, 1, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    level function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }
}

function function_2211f14c53e8a96d(quest_ref, var_fe0e62bba060478e, players, params) {
  utility::array_thread(players, &function_966abe9667545ac, quest_ref, var_fe0e62bba060478e, params);
}

function function_966abe9667545ac(quest_ref, var_fe0e62bba060478e, params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  var_5ac1f726a1e2d08 = params.var_5ac1f726a1e2d08 ?? 0;
  zm_quest::function_fb3af5600f6a9441(3, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();

  if(self) {
    zm_quest::function_fba942a1cfd85f5d(0, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }
}

function function_538935367d87dca(quest_ref, var_fe0e62bba060478e, params) {
  level endon(#"game_ended");
  level zm_quest::function_fb3af5600f6a9441(3, 1, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    level function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();
  level zm_quest::function_fba942a1cfd85f5d(0, 1, quest_ref, var_fe0e62bba060478e);
}

function function_95f75c64fd2a760a(quest_ref, var_fe0e62bba060478e, players, params) {
  utility::array_thread(players, &function_c42a062a032d8bbd, quest_ref, var_fe0e62bba060478e, params);
}

function function_c42a062a032d8bbd(quest_ref, var_fe0e62bba060478e, params) {
  zm_quest::function_fb3af5600f6a9441(4, 0, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();
  zm_quest::function_fba942a1cfd85f5d(0, 0, quest_ref, var_fe0e62bba060478e);
}

function function_e87fbeb96f6b390f(quest_ref, var_fe0e62bba060478e, params) {
  level zm_quest::function_fb3af5600f6a9441(4, 1, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    level function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();
  level zm_quest::function_fba942a1cfd85f5d(0, 1, quest_ref, var_fe0e62bba060478e);
}

function function_8fc9de196aa509c9(quest_ref, var_fe0e62bba060478e, players, params) {
  utility::array_thread(players, &function_f6dd0fd21ea7a060, quest_ref, var_fe0e62bba060478e, params);
}

function function_f6dd0fd21ea7a060(quest_ref, var_fe0e62bba060478e, params) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  zm_quest::function_fb3af5600f6a9441(0, 0, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();

  if(self) {
    zm_quest::function_fba942a1cfd85f5d(0, 0, quest_ref, var_fe0e62bba060478e);
  }
}

function function_6a2d4b2055f04166(quest_ref, var_fe0e62bba060478e, params) {
  level endon(#"game_ended");
  level zm_quest::function_fb3af5600f6a9441(0, 1, quest_ref, var_fe0e62bba060478e);

  if(isDefined(params)) {
    level function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, params.time, params.var_e5557a1483620915, params.progress, params.var_cf684f09b6c37c3a, params.placement, params.var_f0336d2d3e6daf74);
  }

  waitframe();
  level zm_quest::function_fba942a1cfd85f5d(0, 1, quest_ref, var_fe0e62bba060478e);
}

function function_68d02dd51f9cb2d4(quest_ref, var_fe0e62bba060478e, time, var_e5557a1483620915, progress, var_cf684f09b6c37c3a, placement, var_f0336d2d3e6daf74) {
  var_5ac1f726a1e2d08 = self == level;

  if(isDefined(time)) {
    zm_quest::function_612a9ad0db22c29c(time, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }

  if(isDefined(var_e5557a1483620915)) {
    zm_quest::function_194bde735238c397(var_e5557a1483620915, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }

  if(isDefined(progress)) {
    zm_quest::function_9f49b2a045ece8ae(progress, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }

  if(isDefined(var_cf684f09b6c37c3a)) {
    zm_quest::function_c2af37f835cd840b(var_cf684f09b6c37c3a, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }

  if(isDefined(placement)) {
    zm_quest::function_bf63bf6d044ad598(placement, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }

  if(isDefined(var_f0336d2d3e6daf74)) {
    zm_quest::function_49f2a6a3c1320a6d(placement, var_5ac1f726a1e2d08, quest_ref, var_fe0e62bba060478e);
  }
}

function function_ad467a9e3a104c8e(params) {
  if(!isDefined(params.spawnoptions)) {
    switch (params.spawntype) {
      case #"hash_b3c6952b16ea6ed9":
        assert(isDefined(params.spawnorigin));
        spawnoptions = common_item::function_bc5ff2958b71a708(params.spawnorigin, params.spawnangles);
        break;
      case #"hash_396d489cffb7196b":
        assert(isDefined(params.spawningent));
        spawnoptions = common_item::function_b5f9898fe07a29f9(params.spawningent);
        break;
      case #"hash_c604389cbd8cab64":
        assert(isDefined(params.fromorigin));
        spawnoptions = common_item::function_65c7b093a7001815(params.fromorigin, params.fromangles);
        break;
      case #"hash_5624a153809c30bc":
        assert(isDefined(params.toorigin) && isDefined(params.spawningent));
        spawnoptions = common_item::function_b94327aa4c1b718b(params.toorigin, params.spawningent, params.toangles);
        break;
      case #"hash_f532e553493a3bff":
        assert(isDefined(params.toorigin) && isDefined(params.fromorigin));
        spawnoptions = common_item::function_f5dfaa3bbdf99a33(params.toorigin, params.fromorigin, params.toangles);
        break;
    }

    if(!isDefined(spawnoptions)) {
      assertmsg("<dev string:x8f>" + getxhashsourcename(params.spawntype) + "<dev string:xb1>");
      return;
    }

    if(!params.var_6be4773315feef86) {
      spawnoptions.var_fd47e835523b473f = 1;
    }

    if(params.payload) {
      spawnoptions.payload = params.payload;
    }

    spawnoptions.critical = 1;
    spawnoptions.var_f35b5b18b029c493 = istrue(params.var_f3bcb00fd8b05f6f);
  } else {
    spawnoptions = params.spawnoptions;

    if(!isDefined(spawnoptions.var_fd47e835523b473f)) {
      spawnoptions.var_fd47e835523b473f = 1;
    }

    if(!isDefined(spawnoptions.critical)) {
      spawnoptions.critical = 1;
    }
  }

  item = common_item::items_spawnitemfromscriptable(params.asset, params.count ?? 1, spawnoptions);

  if(item) {
    item.var_e78811eec0c27aa = 1;
  }

  assert(isDefined(item));
  level namespace_5b17cb78d88b124c::function_2c1c775b372991b0(0, undefined, undefined, undefined, [item]);
  return item;
}

function function_cfc5f86962c886fd(item_name) {
  if(zm_quest::function_b0a5181ebe7bb905()) {
    item_name = hashcat(item_name, "_guided");
  }

  return item_name;
}

function function_7f66892557d547e7(params) {
  assert(!isDefined(self.bubble_shield) && isDefined(params) || self.bubble_shield.state == 1 && !isDefined(params));
  assert(self getscriptablehaspart(#"bubble_shield"), "<dev string:xc9>");
  function_215e40522a5d0029(params);
}

function private function_215e40522a5d0029(params) {
  utility::function_32b24db3127bff40(#"bubble_shield", "enabled");
  val::set(#"bubble_shield", "damageshield", 1);
  self.invulnerable = 1;

  if(!isDefined(self.bubble_shield)) {
    self.var_15598d8e493afe88 = 1;
    self.var_825b17c932865df = 1;
    self.var_a13bed1ac47e1b2c = 1;
    self.ignore_enemy_count = 1;
    self.var_7ee152b43c7188e1 = 1;
    val::set(#"bubble_shield", "ignore_cleanup", 1);
    zombie_utils::function_dfae6a5bd222c586(&function_1670588e6ff635d6);
    self.bubble_shield = params;
    self.bubble_shield.var_bcbbe9af73c7e35f = 0;

    if(params.type == 1) {
      assert(!isDefined(params.hits), "<dev string:xfa>");
    }

    if(params.type == 0) {
      assert(params.hits > 0, "<dev string:x144>");
      self.bubble_shield.var_c04d36d92a6f0731 = int(round(params.maxhealth / params.hits));
    }

    self.var_85111bb9ad8b0dba = [ &function_32879f9736406165];
  } else {
    self.bubble_shield.var_bcbbe9af73c7e35f++;
  }

  self.var_81239cbfa6fb7d8b = &function_33e6dffa7560aa4b;
  self.bubble_shield.var_fbcb57840cdecc44 = int(gettime() + 1000);
  self.bubble_shield.health = self.bubble_shield.maxhealth;
  self.bubble_shield.state = 3;
  self.bubble_shield.var_bfaec8225bad408d = undefined;
}

function private function_1670588e6ff635d6(params) {
  if(!isDefined(params.eattacker)) {
    return 0;
  }

  if(self.bubble_shield.state == 1) {
    return 0;
  }

  if(self.bubble_shield.var_fbcb57840cdecc44 > gettime()) {
    return 0;
  }

  if(self.bubble_shield.state > 0) {
    if(val::get("damageshield")) {
      if(function_1097a7f611fe2a6a(params)) {
        if(self.bubble_shield.health > 0) {
          damage = function_75bfff8363f22120(params);
          self.bubble_shield.health -= damage;
          params.var_4f9d5587bf9a2b1e = 1;
          params.var_d5020ae6ddd07b6e = 1;
          self playsoundonmovingent("evt_quest_lim_spc_shield_dmg");

          if(self.bubble_shield.health > 0) {
            params.eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc("hitarmor");

            if(self.bubble_shield.state == 3 && self.bubble_shield.health <= int(floor(self.bubble_shield.maxhealth / 2))) {
              utility::function_32b24db3127bff40(#"bubble_shield", #"damaged");
              self.bubble_shield.state = 2;
            }
          } else if(!isDefined(self.bubble_shield.var_bfaec8225bad408d)) {
            self.bubble_shield.var_bfaec8225bad408d = gettime();
            params.eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc("hitarmorbreak");
            thread function_58a6d6ae09a73f5c();
          }

          if(params.var_ff33243f5be1fe3b < 1) {
            params.shitloc = "none";
          }

          return damage;
        }
      } else {
        params.var_4f9d5587bf9a2b1e = 1;
        params.var_d5020ae6ddd07b6e = 1;
        params.eattacker namespace_9d8e359c3b1041e5::updatedamagefeedback_sharedfunc("hitarmor");
        self playsoundonmovingent("evt_quest_lim_spc_shield_dmg_deflect");
        return 0;
      }
    }
  } else if(isDefined(self.bubble_shield.var_3d5e297961984efe[self.bubble_shield.var_bcbbe9af73c7e35f]) && !val::get("damageshield") && self.bubble_shield.state == 0) {
    var_50d74d1b59499260 = int(round(self.maxhealth * self.bubble_shield.var_3d5e297961984efe[self.bubble_shield.var_bcbbe9af73c7e35f]));
    var_4af9f4696d3c7945 = minint(int(params.idamage), int(params.var_ff33243f5be1fe3b * self.maxhealth));

    if(isPlayer(params.eattacker)) {
      params.eattacker iprintln("<dev string:x192>" + self.bubble_shield.var_bcbbe9af73c7e35f + "<dev string:x1b1>" + self.bubble_shield.var_3d5e297961984efe[self.bubble_shield.var_bcbbe9af73c7e35f] + "<dev string:x1ba>" + (self.health - var_4af9f4696d3c7945) / self.maxhealth);
    }

    if(self.health - var_4af9f4696d3c7945 <= var_50d74d1b59499260) {
      params.var_d3006097a8584457 = 1;
      self.bubble_shield.state = 1;
      return maxint(self.health - var_50d74d1b59499260, 0);
    }
  }

  return params.idamage;
}

function private function_1097a7f611fe2a6a(params) {
  profilestart();

  if(!isDefined(self.bubble_shield.var_cb7b53471c8f3170) && !isDefined(self.bubble_shield.var_542640f82759f601)) {
    profilestop();
    return true;
  }

  if(self.bubble_shield.var_cb7b53471c8f3170 && self.bubble_shield.var_cb7b53471c8f3170 == params.objweapon.basenamehash) {
    profilestop();
    return true;
  }

  if(self.bubble_shield.var_542640f82759f601 && self[[self.bubble_shield.var_542640f82759f601]](params)) {
    profilestop();
    return true;
  }

  profilestop();
  return false;
}

function private function_75bfff8363f22120(params) {
  profilestart();

  if(self.bubble_shield.damage_callback) {
    damage = self[[self.bubble_shield.damage_callback]](params);
  } else {
    damage = self.bubble_shield.type == 0 ? self.bubble_shield.var_c04d36d92a6f0731 : params.idamage;
  }

  profilestop();
  return int(damage);
}

function private function_32879f9736406165(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname) {
  if(self.bubble_shield.state == 1) {
    function_7f66892557d547e7();

    if(isDefined(self.bubble_shield.var_30da0fa574a00172)) {
      self[[self.bubble_shield.var_30da0fa574a00172]]();
    }
  }
}

function private function_33e6dffa7560aa4b(dmg_struct) {
  return false;
}

function private function_58a6d6ae09a73f5c() {
  self endon(#"death");
  utility::function_32b24db3127bff40(#"bubble_shield", #"broken");
  self.bubble_shield.state = 0;
  self.invulnerable = 0;

  if(self.bubble_shield.var_772501ce9a0c24da > 0) {
    if(!self.aisettings.var_b11b8458c44f3024) {
      self.aisettings.var_b11b8458c44f3024 = 1;
    }

    zombie_stun::stun_ai(self.bubble_shield.var_772501ce9a0c24da);
    self.aisettings.var_b11b8458c44f3024 = undefined;
  }

  waitframe();
  self.var_81239cbfa6fb7d8b = undefined;
  val::reset(#"bubble_shield", "damageshield");
}

function private function_72c458d61d67df97(params) {
  if(self getscriptablehaspart(#"bubble_shield")) {
    params = {
      #hits: 4, #var_3d5e297961984efe: [0.75, 0.5, 0.25], #var_772501ce9a0c24da: 2, #maxhealth: 5000, #type: 0
    };
    thread function_7f66892557d547e7(params);
  }
}

function function_16c90682b43cace7(params) {
  if(isDefined(params.var_17701b6cda5a0d3a)) {
    aitype = params.var_17701b6cda5a0d3a;
  } else {
    var_e1a5418b150090f1 = utility::random_weighted_struct(params.aitypes);
    aitype = var_e1a5418b150090f1.type;
  }

  var_56bcb2d6309f664b = function_b3988325430ce242(aitype);
  aitype = var_56bcb2d6309f664b ?? aitype;

  if(isDefined(params.var_5b9a86092022ff31)) {
    zombie = zone_spawner::spawn_agent(aitype, {
      #zones: params.var_5b9a86092022ff31
    });
  } else if(isDefined(params.var_b3daf67a5a5ba863)) {
    node = utility::array_random(params.var_b3daf67a5a5ba863);
    zombie = agent_manager::spawn_agent(aitype, node.origin, node.angles, "team_two_hundred");
  } else if(isDefined(params.var_30085f70fc117162)) {
    node = params.var_30085f70fc117162;
    zombie = agent_manager::spawn_agent(aitype, node.origin, node.angles, "team_two_hundred");
  } else if(params.var_5374917d7c8686e3) {
    zombie = agent_spawner::spawn_agent(aitype);
  } else {
    assertmsg("<dev string:x1cb>" + "<dev string:x1f2>");
  }

  if(!isDefined(zombie)) {
    return;
  }

  if(isDefined(node) && isDefined(node.script_animation)) {
    zombie thread zone_spawner::function_ce10e453e7f7bb8e(node);
  }

  zombie function_9bb18b78d02f546f();
  zombie function_3d732410e1e331f5(params);
  zombie function_46d9344f3dbf9e01(params);

  if(isDefined(params.var_91df80e0d510012c[zombie.subclass])) {
    zombie function_139de474f49f2d35(params.var_91df80e0d510012c[zombie.subclass]);
  }

  zombie zombie_utils::function_b9f07a39b299f9d6(params.var_b364a320004f626c ?? zm_utility::get_round_number(), params.var_5363a8e824cfaa85, params.var_a83af9ca082b80b);
  zombie callback::add("on_zombie_ai_killed", &function_d9283949233d5436, params);

  if(!isDefined(params.var_4c6516944983d5d8)) {
    params.var_4c6516944983d5d8 = [];
  }

  params.var_4c6516944983d5d8[params.var_4c6516944983d5d8.size] = zombie;
  return zombie;
}

function function_46d9344f3dbf9e01(params) {
  if(self.aicategory == "elite") {
    self.var_e7095781f14d8c2d = 1;
  }

  if(!params.var_707da3d8103e2714) {
    self.var_825b17c932865df = 1;
    val::set("quest_zombie", "ignore_cleanup", 1);
  }

  if(params.var_d22a0f9c50424a54) {
    return;
  }

  self.var_772c1d46c61305f8 = 1;
  self.var_15598d8e493afe88 = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.ignore_enemy_count = 1;
  self.no_powerups = 1;

  if(params.var_88cfec949544ba31) {
    zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (params.var_88cfec949544ba31 == "super_sprint" || params.var_88cfec949544ba31 == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && params.var_88cfec949544ba31 == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && params.var_88cfec949544ba31 == "sprint" ? "run" : params.var_88cfec949544ba31, "quest_zombie", 6);
  }

  thread function_5691e2783b3cf978();
}

function private function_5691e2783b3cf978() {
  self endon(#"death");

  switch (self.subclass) {
    case #"hash_1380581f5144c465":
      utility::ent_flag_wait("register_emergence_spawning_settings_through_death_completed");
      namespace_659599414270bd0a::function_80623a2279a4d888();
      break;
    case #"hash_c8364cded587d807":
      namespace_659599414270bd0a::function_80623a2279a4d888();
      break;
    case #"hash_95ca02b3cab53ad5":
      val::set("quest_zombie", "dont_evolve", 1);
      break;
    case #"hash_b4981557ecbe551":
      utility::ent_flag_set("ghoul_evolve_disabled");
      break;
  }
}

function function_139de474f49f2d35(var_91df80e0d510012c) {
  self.var_57fdcc855c1a3725 = var_91df80e0d510012c;
  self.var_50c96a5c56dab386 = &loot_drop;
  self.var_a13bed1ac47e1b2c = undefined;
}

function private loot_drop() {
  if(isstruct(self.var_57fdcc855c1a3725)) {
    switch (self.subclass) {
      case #"hash_99a38be9e88b5244":
      case #"hash_f297af39454fdc7b":
        attacker = isDefined(self.last_dmg_struct) ? self.last_dmg_struct.eattacker : undefined;
        var_b6ce022ba8ef3e28 = isPlayer(attacker) && attacker armor::function_22290101992e4874() <= 1;

        if(var_b6ce022ba8ef3e28 && isDefined(self.var_57fdcc855c1a3725.armored)) {
          var_a36a123d827025e1 = self.var_57fdcc855c1a3725.armored;
        } else {
          var_a36a123d827025e1 = self.var_57fdcc855c1a3725.normal;
        }

        break;
    }
  } else if(isstring(self.var_57fdcc855c1a3725)) {
    var_a36a123d827025e1 = self.var_57fdcc855c1a3725;
  }

  assert(isDefined(var_a36a123d827025e1));
  droplist = level.mapname + "_" + var_a36a123d827025e1 + "_item_list";
  dropquantity = 1;
  droppos = self.origin;
  params = {
    #droppos: droppos, #dropquantity: dropquantity, #droplist: droplist
  };
  return params;
}

function function_e3fda40c3fe2b3cd(params) {
  if(level.var_a009ab14ee0d3223.state == 1) {
    while(!zm_utility::function_922d522db5f1ceda(params.count, ["normal"], undefined)) {
      wait 0.5;
    }
  }

  while(params.count > 0) {
    zombie = function_16c90682b43cace7(params);

    if(zombie) {
      params.count--;

      if(params.count % 5 == 0) {
        waitframe();
      }
    }
  }
}

function function_43a905fb3bee362a(flag, origin, radius = 448) {
  level endon(#"game_ended");

  if(isDefined(flag)) {
    if(isarray(flag)) {
      foreach(text in flag) {
        level endon(text);
      }
    } else {
      level endon(flag);
    }
  }

  radius = squared(radius);

  for(;;) {
    foreach(player in level.players) {
      if(isalive(player)) {
        if(distancesquared(player.origin, origin) <= radius) {
          if(isDefined(self.objid)) {
            zm_quest::function_935902a323ff8f4a(self.objid);
            self.objid = undefined;
          }

          return;
        }
      }
    }

    wait 0.125;
  }
}

function function_abbae1f498a00649(flag, origin, radius = 448) {
  level endon(#"game_ended");

  if(isDefined(flag)) {
    if(isarray(flag)) {
      foreach(text in flag) {
        level endon(text);
      }
    } else {
      level endon(flag);
    }
  }

  radius = squared(radius);

  for(;;) {
    foreach(player in level.players) {
      if(isalive(player)) {
        if(distancesquared(player.origin, origin) <= radius && player trace::can_see_origin(origin, 0, undefined, player, 1)) {
          if(isDefined(self.objid)) {
            zm_quest::function_935902a323ff8f4a(self.objid);
            self.objid = undefined;
          }

          return player;
        }
      }
    }

    wait 0.125;
  }
}

function function_e202f5a7f8d0e89f(start_position, end_position, part_name = #"default") {
  level endon(#"game_ended");
  vfx_root = utility::spawn_model(%"sat_zm_effect_wisp", start_position, vectortoangles(end_position - start_position));
  vfx_root forcenetfieldhighlod(1);
  vfx_root utility::function_32b24db3127bff40(part_name, #"hash_e1a0951856896cfb");
  vfx_root endon(#"death");
  vfx_root endon(#"entitydeleted");

  if(isDefined(self.var_5b96895eebc56f36)) {
    self.var_5b96895eebc56f36[self.var_5b96895eebc56f36.size] = vfx_root;
  }

  var_4f58ae3108177d2c = distance(start_position, end_position);
  var_36340753cb0e64d5 = var_4f58ae3108177d2c / 10;
  speed = 150 * var_36340753cb0e64d5 + 100;
  speed += randomfloatrange(-1 * speed * 0.2 / 2, speed * 0.2 / 2);
  speed = clamp(speed, 100, 250);
  duration = var_4f58ae3108177d2c / speed;
  vfx_root thread utility::function_439f7faeb95d2028(duration + level.framedurationseconds);
  start_timestamp = gettime();
  current_timestamp = start_timestamp;
  spiral_seed = randomint(360);
  spiral_frequency = randomfloatrange(3, 4);
  spiral_magnitude = randomintrange(25, 35);
  var_37b66bef2ccb4209 = start_position[2] - end_position[2];

  if(var_37b66bef2ccb4209 < 12) {
    target_z_offset = randomintrange(4, 12) + var_37b66bef2ccb4209 / 2;
  } else if(var_37b66bef2ccb4209 < 24) {
    target_z_offset = randomintrange(0, 4) + var_37b66bef2ccb4209 / 2;
  } else {
    target_z_offset = randomintrange(-4, 0) + var_37b66bef2ccb4209 / 2;
  }

  lerp_value = 0;

  while(lerp_value < 1) {
    current_timestamp = gettime();
    lerp_spiral_magnitude = sin(lerp_value * 180) * spiral_magnitude;
    spiral_angle = spiral_seed + spiral_frequency * lerp_value * 180;
    var_83b5f6ccc840848e = rotatepointaroundvector(anglesToForward(vfx_root.angles), lerp_spiral_magnitude * anglestoright(vfx_root.angles), spiral_angle);
    v_z_offset = (0, 0, target_z_offset * sin(lerp_value * 180 + sin(lerp_value * 180) / -1));
    target_position = vectorlerp(start_position, end_position, lerp_value) + v_z_offset + var_83b5f6ccc840848e;
    vfx_root.origin = target_position;
    lerp_value = pow((current_timestamp - start_timestamp) / 1000 / duration, 1.25);
    waitframe();
  }

  vfx_root delete();
}

function function_3fa3cd4714495cf7(radius, time, var_7c60f7c96ad6d35f, n_circles = 1, var_ecefb6159af316b1, var_b7d8fec04fb80148 = 0, var_91374a0ead6dddeb = 0) {
  self notify(#"hash_906281475c4cb13b");
  self endon(#"hash_906281475c4cb13b");
  self endon(#"death");
  self endon(#"hash_85eaafb1a4703057");
  t = 0;
  move_start = gettime();
  new_origin = self.origin;

  if(var_b7d8fec04fb80148) {
    assert(var_b7d8fec04fb80148 && n_circles == 1, "<dev string:x20f>");
    n_circles = 1;
  }

  if(!isvector(var_7c60f7c96ad6d35f)) {
    var_7c60f7c96ad6d35f endon(#"death");
    center = var_7c60f7c96ad6d35f.origin;
  } else {
    center = var_7c60f7c96ad6d35f;
  }

  if(!isDefined(var_ecefb6159af316b1)) {
    var_ecefb6159af316b1 = vectortoangles(self.origin - center)[1];
  } else {
    self dontinterpolate();
  }

  t = 0;

  for(;;) {
    t = (gettime() - move_start) / 1000 / time;
    theta = n_circles * 360 * t + var_ecefb6159af316b1;
    new_origin = (center[0] + cos(theta) * radius, center[1] + sin(theta) * radius, self.origin[2]);
    angles = var_91374a0ead6dddeb ? (0, vectortoyaw(new_origin - center), 0) : (0, vectortoyaw(center - new_origin), 0);
    self.origin = new_origin;
    self.angles = angles;

    if(!var_b7d8fec04fb80148 && t >= 1) {
      break;
    }

    waitframe();
  }

  self notify(#"hash_178b30eec613e765");
}

function function_901a247a61053ba6(params) {
  assert(isstring(params.name));
  assert(isarray(params.var_5b9a86092022ff31) && params.var_5b9a86092022ff31.size > 0 && isstruct(params.var_5b9a86092022ff31[0]));
  assert(isstring(params.var_17701b6cda5a0d3a) || isarray(params.aitypes) && params.aitypes.size > 0);
  assert(isint(params.var_b364a320004f626c));
  assert(isint(params.var_d346909023f61570));
  assert(isDefined(params.var_17701b6cda5a0d3a) && !isDefined(params.aitypes) || !isDefined(params.var_17701b6cda5a0d3a) && isDefined(params.aitypes));
  function_e364eb598f9dd4f9(params);
  function_ade52d228775ef89(params);
}

function private function_e364eb598f9dd4f9(params) {
  level endon(#"game_ended");
  assert(!function_af18f666095ad854(params.name));
  level notify("holdout_" + params.name);
  level endon("holdout_" + params.name);

  if(params.var_201aaa0c57618626) {
    powerups::function_b3ef1ccbc3c4bbbb(0);
  }

  params.var_4c6516944983d5d8 = [];
  params.spawned_count = 0;

  if(!isDefined(level.var_901a247a61053ba6)) {
    level.var_901a247a61053ba6 = [];
  }

  level.var_901a247a61053ba6[params.name] = params;
  params.var_de0e7ba14e831fa0 = params.var_5b9a86092022ff31;

  while(true) {
    var_1e193eb0ea750f13 = params.var_98f23c369371e8ec ? params.var_4c6516944983d5d8.size : zm_utility::function_cf67225ad7a03071();

    if(var_1e193eb0ea750f13 >= params.var_aad97459ddb147b7) {
      function_df7f8fac899cef7c(params.name, "<dev string:x23b>", "<dev string:x246>" + var_1e193eb0ea750f13 + "<dev string:x273>" + params.var_aad97459ddb147b7);

      waitframe();
      continue;
    }

    if(params.var_55b4820aa585b4f0 && params.var_55b4820aa585b4f0 == params.spawned_count) {
      function_df7f8fac899cef7c(params.name, "<dev string:x23b>", "<dev string:x278>" + params.var_55b4820aa585b4f0 + "<dev string:x273>" + params.spawned_count);

      waitframe();
      continue;
    }

    zone = utility::array_random(params.var_de0e7ba14e831fa0);

    if(params.var_1e899b25f3766233) {
      if(isDefined(zone)) {
        var_c96b1c3cfbbd6aac = zone zone_manager::function_9be530aafa9bf229(1, 1);

        if(var_c96b1c3cfbbd6aac.size > 0) {
          params.var_5b9a86092022ff31 = arraycombineunique(params.var_5b9a86092022ff31, var_c96b1c3cfbbd6aac);
        }
      }

      if(!isDefined(params.var_5b9a86092022ff31)) {
        function_df7f8fac899cef7c(params.name, "<dev string:x296>", "<dev string:x2a2>");

        waitframe();
        continue;
      }
    } else {
      params.var_5b9a86092022ff31 = [zone];
    }

    zombie = function_16c90682b43cace7(params);

    if(!isDefined(zombie)) {
      function_df7f8fac899cef7c(params.name, "<dev string:x2bc>", "<dev string:x2c4>");

      waitframe();
      continue;
    }

    params.spawned_count++;

    if(isDefined(params.var_24bb5c2aa0708efb)) {
      profilestart();
      zombie[[params.var_24bb5c2aa0708efb]]();
      profilestop();
    }

    if(params.var_98f23c369371e8ec) {
      var_d2dea1eb5c269d79 = function_5f35aa2e209190da(params.var_d346909023f61570, undefined, params.var_4c6516944983d5d8);
    } else {
      var_d2dea1eb5c269d79 = zm_round_spawning::function_5f35aa2e209190da(params.var_d346909023f61570, undefined);
    }

    println("<dev string:x2e0>" + params.name + "<dev string:x2eb>" + zombie.subclass + "<dev string:x2f8>" + params.var_4c6516944983d5d8.size + "<dev string:x303>" + (params.var_aad97459ddb147b7 ?? 0) + "<dev string:x30c>" + var_d2dea1eb5c269d79);
    wait var_d2dea1eb5c269d79;
  }
}

function private function_ade52d228775ef89(params) {
  assert(isDefined(level.var_901a247a61053ba6[params.name]));
  level callback::remove("on_zombie_ai_killed", &function_d9283949233d5436, params);
  level.var_901a247a61053ba6[params.name] = undefined;

  if(params.var_4fa56704c1ab3810) {
    return;
  }

  if(params.var_201aaa0c57618626) {
    powerups::function_b3ef1ccbc3c4bbbb(1);
  }

  zombies = params.var_4c6516944983d5d8;

  if(isDefined(params.var_7fb5582d329c86ae.range) && isDefined(params.var_7fb5582d329c86ae.origin)) {
    var_ccae6c38257dfc45 = getaiarrayinradius(params.var_7fb5582d329c86ae.origin, params.var_7fb5582d329c86ae.range, zm_utility::function_bd2c15d9f0354e97());
    zombies = arraycombineunique(zombies, var_ccae6c38257dfc45);
  }

  zombies = function_46f9072493651dc9(zombies);
  utility::array_thread(zombies, &function_ec0ab3aac69f6cd4, 0, 0.5, 1);
}

function function_19389ef61ee729d0(name) {
  assert(isDefined(name));
  assert(function_af18f666095ad854(name));
  level notify("holdout_" + name);
}

function function_af18f666095ad854(name) {
  assert(isDefined(name));
  return isDefined(level.var_901a247a61053ba6[name]);
}

function private function_d9283949233d5436(params, additional_params) {
  if(additional_params.var_ce1ca2ecb6036abb.size == 0) {
    return;
  }

  assert(arraycontains(additional_params.var_4c6516944983d5d8, self));

  if(isDefined(additional_params.var_700076fbcf0ce6de)) {
    profilestart();
    self[[additional_params.var_700076fbcf0ce6de]](params, additional_params);
    profilestop();
  }

  var_d6568b06700eb0ad = additional_params.var_4c6516944983d5d8.size;

  additional_params.var_4c6516944983d5d8 = arrayremove(additional_params.var_4c6516944983d5d8, self);

  var_bb31f0b621a3f0f8 = additional_params.var_4c6516944983d5d8.size;
  assert(var_bb31f0b621a3f0f8 < var_d6568b06700eb0ad, "<dev string:x31a>");
}

function function_9bb18b78d02f546f() {
  switch (self.aicategory) {
    case #"hash_84fcf5e68d7230b2":
      self.kiastring = #"zombie_kia_mission_kill";
      break;
    case #"hash_8c089e813083e510":
      self.kiastring = #"zombie_kia_mission_kill_special";
      break;
    case #"hash_7b0e2f2ed84f34":
      self.kiastring = #"zombie_kia_mission_kill_elite";
      break;
    case #"hash_4e47eb6c32f5b165":
      break;
    default:
      assertmsg("<dev string:x33a>" + self.subclass);
      break;
  }
}

function function_3d732410e1e331f5(params) {
  if(params.var_8c952aadf2e827bc) {
    return;
  }

  switch (self.subclass) {
    case #"hash_1380581f5144c465":
    case #"hash_7e79cb73082c318c":
    case #"hash_99a38be9e88b5244":
    case #"hash_f297af39454fdc7b":
      utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
      break;
    case #"hash_c8364cded587d807":
      utility::function_7c10ea82c1e305b8("eyes", "purple_eyes");
      break;
    case #"hash_615dbf7f92e4de09":
      utility::function_7c10ea82c1e305b8("eyes", "base_purple_eyes");
      break;
    case #"hash_2465d832b8e3dc23":
    case #"hash_26422b44d1bfbdce":
      utility::function_7c10ea82c1e305b8("eyes", "purple");
      break;
  }
}

function function_5f35aa2e209190da(var_41b74f6a56a15c14, var_266344cf3c813ffe, var_4c6516944983d5d8) {
  var_ac07512145efb190 = level.players.size;
  var_f0246bce5bdea692 = zm_round_spawning::function_45bd2c072cb4631a();
  var_bdc9e352a85d81c1 = var_ac07512145efb190 + 4 + int(var_41b74f6a56a15c14 % 2);
  var_4c6516944983d5d8 = arraycombineunique(var_f0246bce5bdea692, var_4c6516944983d5d8);

  if(var_4c6516944983d5d8.size < var_bdc9e352a85d81c1) {
    return 0.1;
  }

  if(isDefined(var_266344cf3c813ffe)) {
    if(var_266344cf3c813ffe.var_c77a2bb3ee36c2c9) {
      var_f8de000b57a99714 = level.var_a009ab14ee0d3223.var_883bfe37c0fd93a3[var_266344cf3c813ffe.specialroundname];
      assert(isDefined(var_f8de000b57a99714), "<dev string:x35e>" + var_266344cf3c813ffe.specialroundname);
      n_delay = [[var_f8de000b57a99714]](var_41b74f6a56a15c14, var_266344cf3c813ffe);
      return n_delay;
    }
  }

  switch (var_ac07512145efb190) {
    case 1:
      n_delay = 1.5;
      break;
    case 2:
      n_delay = 1.125;
      break;
    case 3:
      n_delay = 0.6675;
      break;
    case 4:
      n_delay = 0.5025;
      break;
    default:
      n_delay = 0.4125;
      break;
  }

  var_41b74f6a56a15c14 = minint(var_41b74f6a56a15c14, 60);

  for(i = 1; i < var_41b74f6a56a15c14; i++) {
    n_delay *= 0.95;

    if(n_delay <= 0.1) {
      n_delay = 0.1;
      break;
    }
  }

  return n_delay;
}

function function_ec0ab3aac69f6cd4(respawn = 0, min_range = 1, max_range = 2) {
  if(!isalive(self)) {
    return;
  }

  if(respawn) {
    zm_cleanup_manager::function_dd62e2042418b7e5();
  }

  self endon(#"death");
  wait randomfloatrange(min_range, max_range);

  if(!isalive(self)) {
    return;
  }

  self.nuked = 1;
  self.no_powerups = 1;
  self.var_a13bed1ac47e1b2c = 1;
  self.full_gib = 1;
  self.var_65522105f3bdca37 = 1;
  zombie_stun::stun_ai(100);
  self playsoundevent(%"sndevent_ai_papdeath_start");

  if(self tagexists("j_spine4") && isDefined(level._effect["zombie_wipe"])) {
    self.var_6cd99d11f4ac6027 = playFXOnTag(level._effect["zombie_wipe"], self, "j_spine4");
  }

  wait randomfloatrange(min_range, max_range);

  if(isalive(self) && self tagexists("j_spine4") && isDefined(level._effect["zombie_wipe"]) && isDefined(level._effect["zombie_wipe_blood"])) {
    self playsoundevent(%"sndevent_ai_papdeath_explode");
    self.var_6cd99d11f4ac6027 = stopFXOnTag(level._effect["zombie_wipe"], self, "j_spine4");
    self.var_8b88f4ee09048bdd = playFXOnTag(level._effect["zombie_wipe_blood"], self, "j_spine4");
  }

  wait 0.25;

  if(self.damageshield) {
    return;
  }

  if(isalive(self)) {
    self kill();
  }
}

function function_44f5bec4abb163f1(var_5cb4f8bc8ebba77) {
  level endon(#"zm_game_over");
  self endon(#"death");

  if(!isalive(self)) {
    return;
  }

  if(self.var_72bb49b0e6cde955) {
    return;
  }

  self.var_72bb49b0e6cde955 = 1;
  utility::function_32b24db3127bff40("despawnVfX", "on");
  waitframe();

  if(isDefined(self)) {
    self.var_b6fba264632f0984 = "zm_cleanup";

    if(self.damageshield) {
      utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    ai::function_dd7b3233e5b07718(var_5cb4f8bc8ebba77);
  }
}

function function_2220168ba514a45f(params, optional_params) {
  smeansofdeath = params.smeansofdeath ?? params.meansofdeath;
  idamage = params.idamage ?? params.damage;
  eattacker = params.eattacker ?? params.attacker;
  statuseffecttype = zombie_damage::function_d225c1a77a00a37f(params);

  if(!isDefined(optional_params)) {
    optional_params = self.optional_params;
  }

  var_c7132924c6facffa = optional_params.var_c7132924c6facffa ?? 1;
  var_261e45bce37852f2 = optional_params.var_261e45bce37852f2 ?? 1;
  var_6828309e522c0af2 = optional_params.var_6828309e522c0af2 ?? 1;
  var_649af4d9b609bf2f = optional_params.var_649af4d9b609bf2f ?? 1;
  var_acb52618088d2d73 = optional_params.var_acb52618088d2d73 ?? 1;
  var_9eb34fe4ecfb0b4 = optional_params.var_9eb34fe4ecfb0b4 ?? 1;
  var_b51f856ceb854553 = optional_params.var_b51f856ceb854553 ?? 1;
  var_a7d24a27158453f3 = optional_params.var_a7d24a27158453f3 ?? 1;
  var_57af8790a5b1d988 = optional_params.var_57af8790a5b1d988 ?? 1;
  var_ac0ea66c4dd07c78 = optional_params.var_ac0ea66c4dd07c78 ?? 1;
  var_6fe7823903365aa = optional_params.var_6fe7823903365aa ?? 0;
  var_1b385b02b42dcb6a = optional_params.var_1b385b02b42dcb6a;
  var_cbe521917f3851f5 = utility::isbulletdamage(smeansofdeath);
  var_2c39a3f2abaea51b = class::ismeleeweapon(params.objweapon) || utility::ismeleedamage(smeansofdeath);
  var_fe581f1d2d92c662 = class::ismeleeweapon(params.objweapon) && utility::ismeleedamage(smeansofdeath);
  var_ede95d2c0da59405 = weapontype(params.objweapon) == "bullet" || weapontype(params.objweapon) == "projectile";
  params.damagetype = 0;

  if(smeansofdeath == "MOD_IMPACT" && !var_ede95d2c0da59405) {
    return 0;
  }

  if(var_cbe521917f3851f5 || var_ede95d2c0da59405 || var_fe581f1d2d92c662) {
    if(var_c7132924c6facffa && statuseffecttype == "burn") {
      params.damagetype = 2;
      return idamage;
    } else if(var_261e45bce37852f2 && eattacker ammo_mod::function_ba9b2ecd18bdbdd8(params.objweapon, "napalmburst")) {
      params.damagetype = 1;
      return idamage;
    }
  }

  if(namespace_e625df044ece0a58::function_c531ee6013cf3d72(params, var_6828309e522c0af2, var_649af4d9b609bf2f)) {
    params.damagetype = 4;
    return self.health;
  }

  if(isDefined(params.objweapon)) {
    if(var_acb52618088d2d73 && (params.objweapon.basename == "sat_molotov_mp" || params.objweapon.basename == "sat_molotov_zm") || var_9eb34fe4ecfb0b4 && params.objweapon.basename == "sat_thermobaric_grenade_zm") {
      params.damagetype = 2;
      return self.health;
    }

    if(var_6fe7823903365aa && isexplosivedamagemod(smeansofdeath) && idamage > 1) {
      params.damagetype = 3;
      return self.health;
    }
  }

  if(var_b51f856ceb854553 && params.objweapon == level.wiley_fox.objweapon) {
    params.damagetype = 2;
    return self.health;
  }

  if(var_ac0ea66c4dd07c78 && smeansofdeath == "MOD_ELEMENTAL_DARK") {
    params.damagetype = 2;
    return self.health;
  }

  if(var_a7d24a27158453f3 && var_cbe521917f3851f5 && eattacker.var_48fc1f163fceea29) {
    params.damagetype = 2;
    return idamage;
  }

  if(var_57af8790a5b1d988 && utility::isfiredamage(smeansofdeath)) {
    params.damagetype = 2;
    return self.health;
  }

  if(var_2c39a3f2abaea51b) {
    return int(round(self.maxhealth / 3));
  }

  if(var_1b385b02b42dcb6a) {
    return int(round(idamage * var_1b385b02b42dcb6a));
  }

  return 0;
}

function function_4c1f582e9f0b6f0a() {
  if(level.var_6781718da4f78d1c.roundnumber <= 10) {
    return 1;
  } else if(level.var_6781718da4f78d1c.roundnumber <= 20) {
    return 2;
  } else if(level.var_6781718da4f78d1c.roundnumber <= 30) {
    return 3;
  }

  return 4;
}

function function_5174cc6676c87a1(name, zone_name, var_16cc217a9ca51354, var_2d7dd420d0cfb7e3, destination, weapon_obj, var_1cae2fa18bc716e3, var_a7d9febe66910f3c, var_a3ec630e9e7644e6) {
  assert(!utility::flag(name), "<dev string:x394>");
  params = {};
  params.name = name;
  utility::flag_init(name);
  params.zone_name = zone_name;
  params.callbacks = [#"hash_871cb6c82c274736": var_2d7dd420d0cfb7e3, #"hash_90cef5225f8a5785": var_16cc217a9ca51354];
  params.weapon_obj = weapon_obj;
  params.var_1cae2fa18bc716e3 = var_1cae2fa18bc716e3;
  params.var_a7d9febe66910f3c = var_a7d9febe66910f3c;
  params.var_a3ec630e9e7644e6 = var_a3ec630e9e7644e6;
  return params;
}

function function_ab2a8e7992fd39fe(params) {
  if(!isDefined(level.var_ab2a8e7992fd39fe)) {
    level.var_ab2a8e7992fd39fe = [];
  }

  level.var_ab2a8e7992fd39fe[params.name] = params;
  function_a15d2a1e5276b04f(params);
  function_b0f211ca08dee4d8(0, params);
  function_9bd165d03b152899(params);

  if(params.var_a7d9febe66910f3c) {
    musicbank_utility::function_5aca66c390aa347d(level.players, params.var_a7d9febe66910f3c);
  }
}

function function_f994152baff649dc(name) {
  params = level.var_ab2a8e7992fd39fe[name];
  function_b0f211ca08dee4d8(1, params);
  level callback::remove("zone_changed", &function_334964c47b36222d, params);

  if(params.var_a7d9febe66910f3c) {
    musicbank_utility::function_4f253fd35ec68cbc(level.players, params.var_a7d9febe66910f3c);
  }

  level.players[0] thread nuke::function_abd449c71a89e094("nuke", level.players[0], 1, 1, 1);
}

function function_2843f52d4913dcda(name) {
  assert(isDefined(name));
  return isDefined(level.var_ab2a8e7992fd39fe[name]);
}

function private function_a15d2a1e5276b04f(params) {
  foreach(player in level.players) {
    zone = player zone_manager::get_current_zone(1, 1);

    if(!isDefined(zone) || zone.zone_name != params.zone_name) {
      player val::set("lockdown_warp", "usability", 0);
    }

    if(player.is_crafting) {
      player notify(#"hash_38101be0adc9a0bf");
    }
  }

  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240());
  zm_quest::function_823ee6000b6e1947(zm_round_logic::function_c00961f92fc28240() + 1);
}

function function_b0f211ca08dee4d8(enabled, params) {
  profilestart();

  if(enabled) {
    level val::reset(#"hash_a0f2f2839ea8f55e", "task_logic_activate");
    zm_exfil::function_c3079faf88ad90cc();
    zm_quest::function_d51b7a8bcd03969a();
    zm_quest::function_765655c7699f9fb7();
    level.var_9075568a1189c7c9 = undefined;
    namespace_91592ddbb252e85a::function_bcfc2c555363a3b5();

    if(isarray(params.zone_name)) {
      zones = params.zone_name;
    } else {
      zones = [params.zone_name];
    }

    utility::callsharedfunc(#"aether_shroud", #"hash_e34f2d0d3f7de38f", zones);

    if(!params.var_a3ec630e9e7644e6) {
      zm_round_spawning::function_b1aacaee86092345(0, "main_quest_pause_spawning");
    }

    foreach(var_ec6c0375793d8882 in params.var_2f148c59a2542a03) {
      zone_manager::function_b59ce32b3b1a7b17(var_ec6c0375793d8882.zone_name, var_ec6c0375793d8882.enabled);
      zone_manager::function_c914e154f3c52b6c(var_ec6c0375793d8882.zone_name, var_ec6c0375793d8882.active);
    }

    utility::flag_clear("lockdown_active");
  } else {
    if(!params.var_a3ec630e9e7644e6) {
      utility::flag_set("lockdown_active");
    }

    if(isDefined(level.var_df20dd6f11d11ec8) && level.var_4c46644122fad513) {
      if(level.mastery_achieved) {
        level.mastery_achieved = undefined;
      }

      if(!isDefined(level.var_9db69a5996e3cc92)) {
        level.var_9db69a5996e3cc92 = 999;
      }

      level.var_7c8d885cdff92388 = 0;
      teddtasks::function_e9e1e5f03716ae0f();
      level thread teddtasks::function_e6faa5d7cff4d9b5();
    }

    level val::set(#"hash_a0f2f2839ea8f55e", "task_logic_activate", 0);
    zm_exfil::function_f26901c860968ae9(0);

    if(isarray(params.zone_name)) {
      zones = params.zone_name;
    } else {
      zones = [params.zone_name];
    }

    zm_quest::function_7d75aa8ca4d23fd();
    zm_quest::function_fe2a9a31ab8fbcab(zones);
    level.var_9075568a1189c7c9 = 1;
    namespace_91592ddbb252e85a::function_2a49f9fa9277a208([]);
    utility::callsharedfunc(#"aether_shroud", #"hash_1273deb22f1e3ca2", zones);
  }

  profilestop();
}

function function_9bd165d03b152899(params) {
  zm_quest::function_d7216beb89a22329();
  utility::callsharedfunc(#"mutant_injection", #"hash_fb0506fe08879737", 1);
  zm_fasttravel::function_8649f9a98d2d9ce3();
  zm_round_spawning::function_b1aacaee86092345(1, "main_quest_pause_spawning");
  level zm_quest::function_97dffdc4f7e787fe(undefined, undefined, undefined, undefined, 1, 0, 1);

  if(params.callbacks[#"hash_90cef5225f8a5785"]) {
    [[params.callbacks[#"hash_90cef5225f8a5785"]]](params);
  }

  s_destination = utility::getStruct(params.zone_name, "script_noteworthy");
  assert(s_destination, "<dev string:x3ac>" + params.zone_name);

  foreach(player in level.players) {
    zone = player zone_manager::get_current_zone(1, 1);

    if(!isDefined(zone) || zone.zone_name != params.zone_name) {
      level thread zm_fasttravel::function_cbb08198e7c84adf(s_destination, player);
      level thread function_b4a3a15f2f7b0b8b();
    }
  }

  level.var_1a7d5de49b6970b1 = 1;

  if(level.var_efbc80df7d04d7a4 > 0) {
    level utility::waittill_any_timeout(10, "all_players_teleported");
    level.var_efbc80df7d04d7a4 = 0;
  }

  foreach(player in level.players) {
    player val::reset_all("lockdown_warp");
  }

  params.var_2f148c59a2542a03 = [];

  foreach(zone_name, zone_struct in level.zone_manager.inited_defs) {
    var_ec6c0375793d8882 = {
      #active: zone_struct.is_active, #enabled: zone_struct.is_enabled, #zone_name: zone_name
    };
    params.var_2f148c59a2542a03[params.var_2f148c59a2542a03.size] = var_ec6c0375793d8882;
    zone_manager::function_b59ce32b3b1a7b17(zone_name, 0);
    zone_manager::function_c914e154f3c52b6c(zone_name, 0);
  }

  zone = zone_manager::function_14488b22d0abde53(params.zone_name);

  foreach(var_a303f68416beb396, var_82733f6af6e5f6d7 in zone.var_c96b1c3cfbbd6aac) {
    zone_manager::function_b59ce32b3b1a7b17(var_a303f68416beb396, 1);
    zone_manager::function_c914e154f3c52b6c(var_a303f68416beb396, 1);
  }

  zone_manager::function_b59ce32b3b1a7b17(params.zone_name, 1);
  zone_manager::function_c914e154f3c52b6c(params.zone_name, 1);
  zm_quest::function_d04a18ed4295a8cd();

  if(params.callbacks[#"hash_871cb6c82c274736"]) {
    profilestart();
    [[params.callbacks[#"hash_871cb6c82c274736"]]](params);
    profilestop();
  }

  level.var_1a7d5de49b6970b1 = 0;
  level callback::add("zone_changed", &function_334964c47b36222d, params);
  wait 1.5;
  removeallcorpses();
}

function private function_334964c47b36222d(params, var_ccabf38ce8653600) {
  if(self isnoclip() || self isufo()) {
    return;
  }

  var_9cd609ac58b28792 = params.var_8ae71adf8dda3776;
  var_99f358e34ec106fd = params.zone_struct;

  if(var_99f358e34ec106fd.zone_name != var_ccabf38ce8653600.zone_name) {
    s_destination = utility::getStruct(var_ccabf38ce8653600.zone_name, "script_noteworthy");
    level thread zm_fasttravel::function_cbb08198e7c84adf(s_destination, self);
  }
}

function private function_b4a3a15f2f7b0b8b() {
  if(!isDefined(level.var_efbc80df7d04d7a4)) {
    level.var_efbc80df7d04d7a4 = 0;
  }

  level.var_efbc80df7d04d7a4++;
  level utility::waittill_any_timeout(5, "player_do_fasttravel");
  val::reset_all("lockdown_warp");
  level.var_efbc80df7d04d7a4--;

  if(level.var_efbc80df7d04d7a4 <= 0) {
    level notify(#"all_players_teleported");
  }
}

function function_b478c8317b58c808(player, ignoreents, contentoverride, var_2073f210b8fb10a3 = 20000) {
  starttrace = player getcamerathirdperson() ? player getcamerathirdpersonorigin() : player getvieworigin();
  endtrace = starttrace + anglesToForward(player getplayerangles()) * var_2073f210b8fb10a3;
  return trace::ray_trace(starttrace, endtrace, ignoreents, contentoverride);
}

function function_bb18e7f38d178a0e() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 1;
  var_1c52cdb2ef6a5e1a = utility::spawn_model("tag_origin", self.origin, self.angles);
  var_1c52cdb2ef6a5e1a endon(#"deleted");
  var_1c52cdb2ef6a5e1a endon(#"death");
  self.root = var_1c52cdb2ef6a5e1a;
  utility::scriptable_setparententity(var_1c52cdb2ef6a5e1a);

  while(isDefined(var_1c52cdb2ef6a5e1a)) {
    var_1c52cdb2ef6a5e1a movez(5, 1.5, 0.5, 0.5);
    var_1c52cdb2ef6a5e1a waittill(#"movedone");
    var_1c52cdb2ef6a5e1a movez(-5, 1.5, 0.5, 0.5);
    var_1c52cdb2ef6a5e1a waittill(#"movedone");
  }
}

function function_a59b225ef3240980() {
  player = self;
  player zombie_augments::function_eae5368ab01aaa9f();
  player zombie_augments::function_6dec499dd490fc54();
  player zombie_augments::function_ae34f860566cce0b(3, 1);
  weapon_rarity = 4;
  var_e97509efcdd8f399 = 3;
  ammo_mods = ["brainrot", "deadwire", "napalmburst", "cryofreeze", "shadowvortex", "lightray"];
  killstreaks = ["dawg", "zm_dinj", "toma_strike", "rcxd", "remote_turret", "mangler_cannon", "death_machine_gun"];
  var_30d4e33cc4e1705f = utility::array_random(["super_aether_shroud", "super_healing_aura", "super_energy_mine", "super_frenzied_guard", "super_tesla_storm", "super_dark_flare", "super_frost_blast", "super_dark_flare"]);
  thread perkpackage::perkpackage_givedebug(var_30d4e33cc4e1705f);

  if(laststand::function_7072b516e6cffb7c() == 0) {
    player laststand::function_a2e03a85015b1897();
  }

  player zombie_perks::function_89001bef9994a3cb();
  player zombie_perks::give_perk("specialty_juggernog");
  player zombie_perks::give_perk("specialty_quickrevive");
  player zombie_perks::give_perk("specialty_speedcola");
  player zombie_perks::give_perk("specialty_staminup");
  player zombie_perks::give_perk("specialty_elemental_pop");
  player zombie_perks::give_perk("specialty_phd_flopper");
  player zombie_perks::give_perk("specialty_death_perception");
  player zombie_perks::give_perk("specialty_deadshot");
  player zombie_perks::give_perk("specialty_m_mod");
  player zombie_perks::give_perk("specialty_d_mod");
  player zombie_perks::give_perk("specialty_w_mod");
  player zombie_perks::give_perk("specialty_vulture_aid");
  player namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(3);
  player armor::setarmorhealth(player.maxarmorhealth);
  player armor::function_164c824617d7e8d7(armor::function_db9ebf086f67fe92());
  player currency::add_currency_amount(#"essence", 5000);
  player killstreaks::awardkillstreak(utility::array_random(killstreaks), "other", undefined, undefined, undefined, 1);
  var_80823bc77924e389 = [ &zm::function_53cd25a30a3920a, &zm::function_ac57ca8aaf8e8179, &zm::function_a0f3dbdf8009cf91, &zm::function_42d384ca3c76eee3];
  var_40994b0d818eb299 = [ &zm::function_84a58c1f69437814, &zm::function_38963ca6e38777be, &zm::function_53b7f32d9beb3c88, &zm::function_13013f80cf2fb2f9];

  for(i = 0; i < 2; i++) {
    if(i == 0) {
      var_eb0f9c8b9e70e9fd = utility::array_random(var_80823bc77924e389);
    } else {
      var_eb0f9c8b9e70e9fd = utility::array_random(var_40994b0d818eb299);
    }

    player thread[[var_eb0f9c8b9e70e9fd]]();
    weapon = player function_cb38c050042391c5();
    player item_weapon::function_40e1cbd0e1f47d1a(weapon, weapon_rarity);
    weapon = player pack_a_punch::pap_weapon(weapon, int(max(var_e97509efcdd8f399 - 1, 0)));
    player function_692765e1fece04ba(weapon, ammo_mods);
  }

  wait 12;
  var_44a0c4b01cee0a80 = [%"itemspawnentry:zm_sat_item_weapon_pi_raygun", %"hash_613157257e008eff", %"hash_4e5e12b8328b46fd"];

  foreach(ww in var_44a0c4b01cee0a80) {
    var_5f6d595ca8fc8d1 = getscriptbundle(ww);
    spawnoptions = common_item::function_65c7b093a7001815(player.origin + anglesToForward(player.angles) * 50);
    spawnoptions.var_545526f5ef64607 = int(max(var_e97509efcdd8f399, 0));
    common_item::function_61c2c0251e742ffd(var_5f6d595ca8fc8d1, undefined, spawnoptions);
  }
}

function private function_cb38c050042391c5() {
  self endon(#"disconnect");
  currentweapon = self getcurrentweapon();

  while(isnullweapon(currentweapon)) {
    currentweapon = self getcurrentweapon();
    waitframe();
  }

  return currentweapon;
}

function private function_692765e1fece04ba(weapon, ammo_mods) {
  ammomodname = utility::array_random(ammo_mods);
  var_ace202d0c6b9306a = 0;

  while(!isDefined(level.ammo_mods[ammomodname])) {
    ammomodname = utility::array_random(ammo_mods);
    var_ace202d0c6b9306a++;

    if(var_ace202d0c6b9306a > 10) {
      ammomodname = undefined;
    }
  }

  ammo_mod::add_ammo_mod_to_weapon(weapon, ammomodname);
}

function private function_df7f8fac899cef7c(name, type, msg) {
  if(!isDefined(level.var_24f24ba5aa85e70d)) {
    level.var_24f24ba5aa85e70d = [];
  }

  time = gettime();

  if(!isDefined(level.var_24f24ba5aa85e70d[type]) || time >= level.var_24f24ba5aa85e70d[type]) {
    println("<dev string:x3d5>" + name + "<dev string:x3e2>" + msg);
    level.var_24f24ba5aa85e70d[type] = time + int(250);
  }
}

function function_63a23256772ea1b9(player) {
  if(isDefined(player)) {
    player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  }
}

function function_9043f9d6423c44f0(started = 1, var_fe0e62bba060478e = "<UNKNOWN>", skipped, var_e4988207ae5366a6) {
  if(!getdvarint(@ "hash_1db03cff47856580", 1)) {
    return;
  }

  str = started ? "Starting" : "Ending";
  logstring("[ZM_QUEST] " + str + " " + var_fe0e62bba060478e + " | skipped: " + skipped + " | save_restored: " + var_e4988207ae5366a6 + " | time: " + gettime());
}

function function_82f9bbbcb47ef102(quest_ref, var_fe0e62bba060478e = "<UNKNOWN>", str = "<NONE>") {
  if(!getdvarint(@ "hash_1db03cff47856580", 1)) {
    return;
  }

  quest = zm_quest::get_quest(quest_ref);
  var_7be076c9078045aa = quest.steps[quest.var_7be076c9078045aa].ref;
  logstring("[ZM_QUEST] quest: " + quest_ref + " | current step: " + var_7be076c9078045aa + " | supposed step: " + var_fe0e62bba060478e + " | msg: " + str + " | time: " + gettime());
}

function function_f75fe8d36adc1891(var_6bdc9f8fd50a015e, used_func, var_887e5737c6b848ca, var_54400edb8389770, var_43c26323c31a884a, var_aa44d5ecc8c43f87, var_23b1395750132000, var_1f5b4ec2c940ce13) {
  assert(isDefined(var_6bdc9f8fd50a015e) && !isstruct(var_6bdc9f8fd50a015e));
  assert(isfunction(used_func));

  if(var_6bdc9f8fd50a015e isscriptableinstance()) {
    interact = interaction::function_2558ae94964fd952(var_6bdc9f8fd50a015e, &function_140204da014fddc9, undefined, undefined, var_43c26323c31a884a);
    interact.var_fb29b28b3a906dc4 = "limited_interact_" + interact.index;
  } else {
    interact = interaction::register_interact(var_6bdc9f8fd50a015e, var_aa44d5ecc8c43f87, &function_140204da014fddc9, var_43c26323c31a884a);
    interact.var_fb29b28b3a906dc4 = "limited_interact_" + interact getentitynumber();
  }

  interact.var_add6cd6413ed2e04 = used_func;
  interact.var_1a8903f47fe7a470 = var_887e5737c6b848ca;
  interact.var_6004ca875109fda = var_54400edb8389770;
  interact.var_d46b85cfdf61574e = 0;
  interact.var_242f731eb34a9a96 = var_23b1395750132000 ?? 3;
  interact.var_9307adbe28aaf8b2 = interact.var_242f731eb34a9a96;
  interact.var_7fbe89b786ff22e = var_1f5b4ec2c940ce13 ?? 60;
  return interact;
}

function private function_1545d756616fbc29() {
  self notify(#"hash_440a9bc38c068244");
  self endon(#"hash_440a9bc38c068244");
  level endon(#"game_ended");
  self endon(#"death", #"entitydeleted", #"hash_dfec6912a63c7f08");

  if(!isDefined(self.var_6004ca875109fda)) {
    return;
  }

  level waittill(#"on_round_start");

  if(self.var_6004ca875109fda) {
    self thread[[self.var_6004ca875109fda]]();
  }

  thread function_1a3e351820ab994c();
}

function private function_140204da014fddc9(player) {
  if(self.var_d46b85cfdf61574e) {
    return;
  }

  result = self[[self.var_add6cd6413ed2e04]](player);

  if(!result) {
    return;
  }

  thread function_3542e816c5995d8(player);
  player val::set(self.var_fb29b28b3a906dc4, "ignore_afk", 1);
}

function function_d45a8a402f34aabd(player) {
  self notify(#"hash_689a9bb421b1601d");
  player val::reset_all(self.var_fb29b28b3a906dc4);
  self.var_9307adbe28aaf8b2--;

  if(self.var_9307adbe28aaf8b2 <= 0) {
    self.var_d46b85cfdf61574e = 1;
    thread function_1545d756616fbc29();
    self notify(#"limited_interact_failed");
  }

  if(self.var_1a8903f47fe7a470) {
    self thread[[self.var_1a8903f47fe7a470]](player);
  }
}

function private function_3542e816c5995d8(player) {
  self notify(#"hash_8eabbf1eea16c3f7");
  self endon(#"hash_8eabbf1eea16c3f7");
  level endon(#"game_ended");
  player endon(#"disconnect");
  self endon(#"hash_689a9bb421b1601d");
  str_id = self.var_fb29b28b3a906dc4;
  var_64344c2915be3ecc = self.var_7fbe89b786ff22e;
  player val::set(str_id, "ignoreme", 1);

  if(var_64344c2915be3ecc > 0) {
    player utility::waittill_notify_or_timeout("death", var_64344c2915be3ecc);
  }

  player val::reset(str_id, "ignoreme");
}

function function_1a3e351820ab994c() {
  self notify(#"hash_dfec6912a63c7f08");
  self.var_d46b85cfdf61574e = 0;
  self.var_9307adbe28aaf8b2 = self.var_242f731eb34a9a96;
}

function function_b2822cff1ec00ff0() {
  var_ebc5d3bc56525846 = function_37b904fec1cb707b();

  if(var_ebc5d3bc56525846.size > 0) {
    return utility::array_random(var_ebc5d3bc56525846);
  }
}

function function_5446559f4762b2c3(origin, max_radius) {
  var_ebc5d3bc56525846 = function_37b904fec1cb707b();

  if(var_ebc5d3bc56525846.size > 0) {
    return function_47c86977a18df38b(var_ebc5d3bc56525846, origin, max_radius);
  }
}

function function_37b904fec1cb707b() {
  var_fca87048cad63609 = [];
  players = utility::get_alive_players(0);

  foreach(player in players) {
    if(player zm_vo::function_c8eac744bb525580()) {
      var_fca87048cad63609[var_fca87048cad63609.size] = player;
    }
  }

  return var_fca87048cad63609;
}

function function_3587bfca3892d37b(origin, max_radius, var_16d179208e844951) {
  players = utility::get_alive_players(0);

  if(var_16d179208e844951) {
    var_c2f02e64d98099e6 = function_5446559f4762b2c3(origin, max_radius);

    if(var_c2f02e64d98099e6) {
      return var_c2f02e64d98099e6;
    }
  }

  if(players.size > 0) {
    player = function_47c86977a18df38b(players, origin, max_radius);

    if(player) {
      return player;
    }
  }

  return utility::array_random(players);
}

function function_1d7335486cb891d8(var_ec428ca55ae51c0e, var_ec428ba55ae519db, delay) {
  level endon(#"game_ended");
  assert(isarray(var_ec428ca55ae51c0e) && var_ec428ca55ae51c0e.size == 2);
  assert(isarray(var_ec428ba55ae519db) && var_ec428ba55ae519db.size == 2);
  var_d79c289e4da3816f = utility::cointoss() ? var_ec428ca55ae51c0e : var_ec428ba55ae519db;

  if(delay) {
    wait delay;
  }

  zm_quest::function_8934bb2a9028bdc5();
  utility::flag_set("twins_dialogue_playing");
  level dialogue::say_global(var_d79c289e4da3816f[0]);
  level dialogue::say_global(var_d79c289e4da3816f[1]);
  utility::flag_clear("twins_dialogue_playing");
}

function function_a8b578b47e763d0f(dialogue, delay) {
  terminal = function_57c0bf693b4063cd(#"hash_b7a3714875e632df");
  terminal dialogue::say_self(dialogue, undefined, undefined, undefined, delay);
}

function function_f21a15d97f7a2fef(display, usable) {
  self notify(#"hash_427db659450ce28b");
  self endon(#"hash_427db659450ce28b");
  waitframe();
  terminal = function_57c0bf693b4063cd(#"hash_b7a3714875e632df");

  if(isDefined(display)) {
    terminal utility::function_32b24db3127bff40(#"display", display);
  }

  if(isDefined(usable)) {
    terminal setusableenabled(usable);
  }
}

function function_10bb9ac2b125d0cd() {
  self endon(#"death");
  zombie = self;

  if(zombie val::get("ignore_cleanup") || zombie.b_ignore_cleanup || zombie.aicategory == "special" || zombie.aicategory == "elite" || zombie.aicategory == "hvt") {
    zombie.var_a13bed1ac47e1b2c = 1;
    zombie function_44f5bec4abb163f1(1);
    return;
  }

  zombie zm_cleanup_manager::function_44f5bec4abb163f1(1, 1);
}