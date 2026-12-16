/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a7c11800e9d754e.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\loot\common_item;

#namespace namespace_b923e6fcf9bae539;

function private autoexec __init__system__() {
  system::register(#"hash_f4b2ae53a83d9e46", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_6f8fc62e43d13c78();
}

function function_6f8fc62e43d13c78() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_w_mod" + "init_complete");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  level callback::add(#"player_laststand", &function_1bf279745a381587);
  level._effect[#"hash_2a684a928a5dd8f"] = loadfxasset("vfx_sat_gameplay_zm_ai_wisp_tea_demon_zmb_torso");
  level._effect[#"hash_93971f82ae437f49"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_demon_spawn");
  level._effect[#"hash_6659da075453fd88"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_demon_despawn");
  level._effect[#"hash_80c26c82fcf8ebb9"] = loadfxasset("vfx_sat_gameplay_zm_ai_wisp_tea_fox_zmb_torso");
  level._effect[#"hash_5baf54eacd7a7567"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_fox_spawn");
  level._effect[#"hash_992e554b534e8d46"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_fox_despawn");
  level._effect[#"hash_843d08e37251f378"] = loadfxasset("vfx_sat_gameplay_zm_ai_wisp_tea_woman_zmb_torso");
  level._effect[#"hash_ad3493b14b5b7d40"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_woman_spawn");
  level._effect[#"hash_6e59b73b485e3531"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_woman_despawn");
  level._effect[#"hash_d2b87a5dcdb38013"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_healing_beam");
  level._effect[#"hash_89ddd4c33fdc812f"] = loadfxasset("vfx_sat_gameplay_zm_ai_wisp_tea_monkey_zmb_torso");
  level._effect[#"hash_1cdb17a0743e8169"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_monkey_spawn");
  level._effect[#"hash_654e4e06906f08a8"] = loadfxasset("vfx_sat_gameplay_zm_ai_perks_wisp_tea_mask_monkey_despawn");
  utility::registersharedfunc(#"zombie", #"hash_22cc15f7a077344e", &function_97f496c5e9959e0b);
  utility::registersharedfunc(#"zombie", #"hash_4e197dc8416370b7", &function_3261d57de871a6f8);
  utility::registersharedfunc(#"zombie", #"hash_b8d2e46cea84f289", &function_def91c7d2751461c);
}

function function_def91c7d2751461c(var_8721240534cfb99a, var_8fd3eb7841f45192) {
  if(var_8721240534cfb99a) {
    switch (var_8721240534cfb99a) {
      case #"hash_dc5681c813beb7e0":
        if(var_8fd3eb7841f45192 == "damage") {
          return level._effect[#"hash_843d08e37251f378"];
        } else if(var_8fd3eb7841f45192 == "spawn") {
          return level._effect[#"hash_ad3493b14b5b7d40"];
        } else if(var_8fd3eb7841f45192 == "despawn") {
          return level._effect[#"hash_6e59b73b485e3531"];
        }

        break;
      case #"hash_22f6f1e31df884e2":
        if(var_8fd3eb7841f45192 == "damage") {
          return level._effect[#"hash_2a684a928a5dd8f"];
        } else if(var_8fd3eb7841f45192 == "spawn") {
          return level._effect[#"hash_93971f82ae437f49"];
        } else if(var_8fd3eb7841f45192 == "despawn") {
          return level._effect[#"hash_6659da075453fd88"];
        }

        break;
      case #"hash_7fd044710be6dd31":
        if(var_8fd3eb7841f45192 == "damage") {
          return level._effect[#"hash_80c26c82fcf8ebb9"];
        } else if(var_8fd3eb7841f45192 == "spawn") {
          return level._effect[#"hash_5baf54eacd7a7567"];
        } else if(var_8fd3eb7841f45192 == "despawn") {
          return level._effect[#"hash_992e554b534e8d46"];
        }

        break;
      case #"hash_cbbcbb077a1e7eda":
        if(var_8fd3eb7841f45192 == "damage") {
          return level._effect[#"hash_89ddd4c33fdc812f"];
        } else if(var_8fd3eb7841f45192 == "spawn") {
          return level._effect[#"hash_1cdb17a0743e8169"];
        } else if(var_8fd3eb7841f45192 == "despawn") {
          return level._effect[#"hash_654e4e06906f08a8"];
        }

        break;
      default:
        if(var_8fd3eb7841f45192 == "damage") {
          return level._effect[#"hash_96a40ab1d50a949f"];
        } else if(var_8fd3eb7841f45192 == "spawn") {
          return level._effect[#"hash_8f756c5bbf505719"];
        } else if(var_8fd3eb7841f45192 == "despawn") {
          return level._effect[#"hash_3075ba01bb1eb658"];
        }

        break;
    }
  }
}

function private function_1bf279745a381587(params) {
  self endon(#"disconnect");
  self endon(#"healing_aura_healed");
  level endon(#"game_ended");

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"w_mod_savior")) {
    if(!isDefined(self.var_255c1221fdd90932)) {
      self.var_255c1221fdd90932 = 3;
    }

    if(self.var_4fd5ac47a9bd8c18 && !self.beingrevived && self.var_255c1221fdd90932 > 0) {
      val::set("w_mod_savior", "toggle_remote_revive", 1);
      n_timeout = 8;

      while(player::isinlaststand(self) && !self.var_cc09887c7db65ab5) {
        if(n_timeout <= 0) {
          break;
        }

        waitframe();
        n_timeout -= level.framedurationseconds;
      }

      if(isDefined(self.var_4fd5ac47a9bd8c18)) {
        if(!self.beingrevived && self.laststandreviveent) {
          self.beingremoterevived = 1;
          reviveent = self.laststandreviveent;
          reviveent.var_fc2c12f6a236b9db = "last_stand_revived_w_mod_savior";
          reviveent notify(#"trigger", self);
          self.var_4fd5ac47a9bd8c18.var_4e15bbb6dd63e954 = 0;
          self.var_4fd5ac47a9bd8c18.var_f01ce923d94f8 = 30;
          self.var_4fd5ac47a9bd8c18.var_d7a78fa45c26c2cd = 30;
        }

        self waittill(#"laststand_revived");

        if(isDefined(self.var_4fd5ac47a9bd8c18)) {
          self.var_4fd5ac47a9bd8c18 utility::callsharedfunc(#"w_mod", #"hash_a187578a9a957570", self);
        }

        val::set("w_mod_savior", "toggle_remote_revive", 0);
        self.var_255c1221fdd90932--;
        utility::callsharedfunc(#"zombie", #"hash_f99b1e81a50f8886", 0, 1);
      }
    }
  }
}

function function_97f496c5e9959e0b() {
  self notify(#"hash_30bf4b62eb782e1e");
  self endon(#"hash_30bf4b62eb782e1e");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self.var_4fd5ac47a9bd8c18 endon(#"hash_41e6d1e0ce554b47");
  waitframe();

  while(self.var_4fd5ac47a9bd8c18) {
    if(!isPlayer(self)) {
      return;
    }

    if(utility::ent_flag("disable_player_heal_items")) {
      return;
    }

    var_f067a86575eacef0 = level.zombie_augments[#"w_mod_pretty_mask"].var_3bf97c69a5c529e2;

    if(self.health <= self.maxhealth * var_f067a86575eacef0 && !player::isinlaststand(self)) {
      var_7306b73201c61041 = level.zombie_augments[#"w_mod_pretty_mask"].var_ae6fc800338f2f27;
      new_health = self.health + var_7306b73201c61041;
      self.health = int(clamp(float(new_health), 0, float(self.maxhealth)));
      var_a668d27396d0d6e0 = maxint(0, level.zombie_augments[#"w_mod_pretty_mask"].var_64f881458c4906ae - 2);

      if(self.var_4fd5ac47a9bd8c18.e_mover) {
        beam = playfxontagsbetweenclients(level._effect[#"hash_d2b87a5dcdb38013"], self.var_4fd5ac47a9bd8c18.e_mover, "tag_origin", self, "j_spineupper");
        self.var_8cfbf5cf0100bf52 = beam;
      }

      utility::function_7c10ea82c1e305b8("w_mod_heal", "on");
      wait 2;
      utility::function_7c10ea82c1e305b8("w_mod_heal", "off");

      if(beam) {
        beam delete();
      }

      wait var_a668d27396d0d6e0;
    }

    waitframe();
  }
}

function function_3261d57de871a6f8() {
  self notify(#"hash_32a2e9b187b9480c");
  self endon(#"hash_32a2e9b187b9480c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self.var_4fd5ac47a9bd8c18 endon(#"hash_41e6d1e0ce554b47");
  waitframe();

  while(self.var_4fd5ac47a9bd8c18) {
    if(!isPlayer(self)) {
      return;
    }

    searchradius = self.var_4fd5ac47a9bd8c18.var_bb035c0551548452;
    var_e0f02753c8fd6ea7 = level.zombie_augments[#"w_mod_fetcher"].var_e1044df17459a4d1;
    var_6d176fcb3c3e3b7f = level.zombie_augments[#"w_mod_fetcher"].var_567343017f2060e5;
    var_49e9c9e6e839111e = getlootscriptablearrayinradius(undefined, undefined, self.origin, searchradius);
    var_22bf8c092e113a6e = getscriptablearrayinradius("powerup", "script_noteworthy", self.origin, searchradius);
    var_49e9c9e6e839111e = arraycombine(var_49e9c9e6e839111e, var_22bf8c092e113a6e);

    if(var_49e9c9e6e839111e.size > 0) {
      while(self.var_4fd5ac47a9bd8c18 && !self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b && var_49e9c9e6e839111e.size) {
        waitframe();
        scriptable = function_47c86977a18df38b(var_49e9c9e6e839111e, self.var_4fd5ac47a9bd8c18.origin, searchradius);

        if(!isDefined(scriptable)) {
          var_49e9c9e6e839111e = function_5713d46873b29625(var_49e9c9e6e839111e);
          continue;
        }

        if(scriptable.disable) {
          var_49e9c9e6e839111e = arrayremove(var_49e9c9e6e839111e, scriptable);
          continue;
        }

        itembundlename = common_item::function_33a2c00e46263d99(scriptable);
        itembundle = common_item::function_6b8ff3d5f2688336(scriptable);

        if(common_item::function_5f81801cb8c86ac2(itembundlename, itembundle, scriptable, 1)) {
          self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b = scriptable;
          continue;
        }

        if(scriptable.e_powerup && scriptable.e_powerup.str_powerup != "nuke") {
          self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b = scriptable;
          continue;
        }

        var_49e9c9e6e839111e = arrayremove(var_49e9c9e6e839111e, scriptable);
      }

      if(self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b) {
        if(!arraycontains(var_49e9c9e6e839111e, self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b)) {
          self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b = undefined;
        }
      }

      if(isPlayer(self) && self.var_4fd5ac47a9bd8c18 && self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b) {
        if(distance(self.var_4fd5ac47a9bd8c18.origin, self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b.origin) < var_e0f02753c8fd6ea7) {
          if(self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b.e_powerup) {
            powerup = self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b.e_powerup;

            if(powerup.e_trigger) {
              powerup.e_trigger notify(#"trigger", self);
            }
          } else if(!self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b.disable) {
            common_item::function_96119bed8ab4c5d9(self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b, 1, 0, 0);
          }
        }
      }
    } else if(self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b) {
      self.var_4fd5ac47a9bd8c18.var_a01d9ec7990e0b2b = undefined;
    }

    wait var_6d176fcb3c3e3b7f;
  }
}