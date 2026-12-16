/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_b13cf3f9cf14c51.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\supers;

#namespace namespace_86a8c8dae6f01fd2;

function private autoexec __init__system__() {
  system::register(#"frenzied_guard", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_frenzied_guard");

  if(!isDefined(superbundle)) {
    return;
  }

  supers_mp::function_cd1719a14d935a1c();
  var_41bf192ada44559a = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_8adcece6f9625090");
  var_d881ff74de58de57 = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_4a48365785177b20");
  var_9d9c7b953ee02aac = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_44303def58ce1a91");
  level._effect["frenzied_guard_1p_effect"] = loadfxasset(var_41bf192ada44559a ?? "");
  level._effect["frenzied_guard_3p_head_effect"] = loadfxasset(var_d881ff74de58de57 ?? "");
  level._effect["frenzied_guard_3p_torso_effect"] = loadfxasset(var_9d9c7b953ee02aac ?? "");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_frenzied_guard", &function_b207cda8eff41e32, &function_5ed4b067d326a245, &function_4324d2f863a1ef39, &function_684e6d5d7ad586e9, undefined, &function_b207cda8eff41e32);
  level.var_86c54b406e36263c = throttle::throttle_initialize("super_frenzied_guard", 2);
  scene::function_85b13b837056bc8b(&function_7536a6014f720a67);
  level callback::add(#"on_ai_killed", &on_ai_killed);
  level callback::add(#"on_ai_killed_medal", &on_killed_medal);
  callback::add(#"player_laststand", &function_cbdc917377cf7a22);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4e>");
  devgui::add_devgui_command("<dev string:x7e>", "<dev string:x95>");
  devgui::function_77df7fe7dd273e10();
}

function function_b207cda8eff41e32() {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_extension")) {
    base_duration = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_66e98430fa91d10e");

    if(!isDefined(base_duration)) {
      base_duration = 10;
    }

    self.var_87e9b1896b9a4e5f = base_duration;
    var_68ed3aee0ade8b7 = base_duration + base_duration * (level.zombie_augments[#"frenzied_guard_extension"].var_2fde0f43ecda18e8 ?? 0);
    self.super.staticdata.usetime = var_68ed3aee0ade8b7;
  }
}

function function_5ed4b067d326a245() {
  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_7536a6014f720a67() {
  foreach(player in level.players) {
    if(player utility::ent_flag("frenzied_guard_active")) {
      player function_684e6d5d7ad586e9();
    }
  }
}

function on_ai_killed(params) {
  if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("frenzied_guard_active") && !self.var_6b1845284e358d3e) {
    var_677f86e65485413b = 0;

    if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_repair_boost")) {
      var_677f86e65485413b = level.zombie_augments[#"frenzied_guard_repair_boost"].var_5ce853e88a85abcb;
    }

    var_72c3637a156b5679 = level.var_926e98bf69477553["super_frenzied_guard"].var_72c3637a156b5679 ?? 0.25;
    var_61784cb9ef8a2c8d = level.var_926e98bf69477553["super_frenzied_guard"].var_61784cb9ef8a2c8d ?? 50;
    repairamount = var_61784cb9ef8a2c8d * var_72c3637a156b5679;
    repairamount += repairamount * var_677f86e65485413b;
    params.eattacker armor::setarmorhealth(params.eattacker.armorhealth + repairamount);
  }

  if(isPlayer(params.eattacker) && params.eattacker utility::ent_flag("frenzied_guard_active")) {
    player = params.eattacker;

    if(!isDefined(player.var_d08222fec6fc45a7)) {
      player.var_d08222fec6fc45a7 = 0;
    }

    if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_fists_of_frenzy") && player.var_fb567d2e89888013 && player.var_d08222fec6fc45a7 < 20) {
      player.var_d08222fec6fc45a7++;
      var_68ed3aee0ade8b7 = level.zombie_augments[#"frenzied_guard_fists_of_frenzy"].var_33cc8a1311e1ad67 ?? 0.1;
      player supers_mp::function_9f116b8da4a01a94(var_68ed3aee0ade8b7);
    }
  }
}

function function_4324d2f863a1ef39() {
  if(isDefined(level.var_926e98bf69477553["super_frenzied_guard"])) {
    var_32eccaa35fc708ea = level.var_926e98bf69477553["super_frenzied_guard"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_32eccaa35fc708ea, "super_frenzied_guard");

    if(deploysuccess) {
      if(self.var_532710ae5158b6ee) {
        if(isPlayer(self.var_583538479d44ba84) && isarray(self.var_583538479d44ba84.var_77cb3def72f91ae8)) {
          self.var_583538479d44ba84.var_77cb3def72f91ae8 = arrayremove(self.var_583538479d44ba84.var_77cb3def72f91ae8, self);
        }

        self.var_532710ae5158b6ee = undefined;
      }

      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        self setscriptablepartstate("wand_fx", "wand_on_frenzied_guard", 0);
      }

      base_duration = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_66e98430fa91d10e");

      if(!isDefined(base_duration)) {
        base_duration = 10;
      }

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_extension")) {
        var_68ed3aee0ade8b7 = self.super.staticdata.usetime * (level.zombie_augments[#"frenzied_guard_extension"].var_2fde0f43ecda18e8 ?? 0);
        base_duration += var_68ed3aee0ade8b7;
      }

      self.var_7d350d2e70aa4736 = 1;
      callback::callback("on_frenzied_guard_start");

      if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"frenzied_guard_fists_of_frenzy")) {
        self.var_d08222fec6fc45a7 = 0;
      }

      thread frenzied_guard_active(base_duration);
      thread function_b99afac65fae6e5();
      return 1;
    }
  }
}

function function_684e6d5d7ad586e9(fromdeath, attacker) {
  self notify(#"end_frenzied_guard");
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("frenzied_guard_active");
  self.var_7d350d2e70aa4736 = undefined;
  callback::remove(#"player_damaged", &function_644e7a4b1739bb24);
  self.var_28d00e1c52cf6ab1 = undefined;
  callback::callback("field_upgrade_ended", {
    #ref: "super_frenzied_guard"});
  callback::callback("on_frenzied_guard_end");

  if(self.var_ca807c916c8cc459 && utility::issharedfuncdefined(#"sound", #"hash_4892dcefc1105c7c", 0)) {
    utility::callsharedfunc(#"sound", #"hash_4892dcefc1105c7c", self, #"bc_super_frenzied_guard_success");
  }

  self.var_ca807c916c8cc459 = undefined;
  return false;
}

function frenzied_guard_active(var_dc58879cfee40e71) {
  self endon(#"disconnect");
  utility::ent_flag_init("field_upgrade_in_use");
  utility::ent_flag_set("field_upgrade_in_use");
  utility::ent_flag_init("frenzied_guard_active");
  utility::ent_flag_set("frenzied_guard_active");
  self.var_19730bf6ee7c6a1 = [];
  self setentitysoundcontext("zm_plr_impact_armored", "on");
  thread function_e4cf58e5cd81aa53(var_dc58879cfee40e71);
  playernum = self getentitynumber();
  var_3d065c4e99e3d90f = "frenzied_guard_player_" + playernum;

  if(!callback::exists(#"player_damaged", &function_644e7a4b1739bb24)) {
    callback::add(#"player_damaged", &function_644e7a4b1739bb24);
  }

  thread function_ac9aeebaab42d377(var_dc58879cfee40e71, var_3d065c4e99e3d90f);
  var_efc80e8d3a6c9b8 = utility::waittill_any_timeout(100, "last_stand_enter", "death", "end_frenzied_guard");
  callback::callback("end_group_frenzy");
  self notify(#"end_frenzied_guard");
  function_ba8f465d9a94f6a4(var_3d065c4e99e3d90f);
  thread function_a77d049ba5227e1f();
  self setentitysoundcontext("zm_frenzied_guard", "");
  self setentitysoundcontext("zm_plr_impact_armored", "");
  utility::ent_flag_clear("field_upgrade_in_use");
  utility::ent_flag_clear("frenzied_guard_active");
}

function private function_644e7a4b1739bb24(params) {
  if(!isDefined(self.var_28d00e1c52cf6ab1)) {
    self.var_28d00e1c52cf6ab1 = 0;
  }

  self.var_28d00e1c52cf6ab1 += params.idamage + params.lightarmordamage;

  if(self.var_28d00e1c52cf6ab1 >= 100) {
    self.var_ca807c916c8cc459 = 1;
    callback::remove(#"player_damaged", &function_644e7a4b1739bb24);
  }
}

function function_b99afac65fae6e5() {
  armor::setarmorhealth(self.maxarmorhealth);
}

function function_ba8f465d9a94f6a4(var_3d065c4e99e3d90f) {
  foreach(zombie in self.var_19730bf6ee7c6a1) {
    if(isalive(zombie)) {
      zombie zombie_utils::function_943c4490a2b966c8(undefined, var_3d065c4e99e3d90f, 0);

      if(zombie isscriptable() && zombie getscriptablehaspart("frenzied_guard")) {
        zombie setscriptablepartstate("frenzied_guard", "frenzied_guard_off", 1);
      }

      if(!isDefined(zombie.var_d8e0a9d5c1234305)) {
        zombie.var_d8e0a9d5c1234305 = [];
      }

      foreach(var_24b7d1f749189d94 in zombie.var_d8e0a9d5c1234305) {
        if(var_24b7d1f749189d94.player == self) {
          zombie zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_24b7d1f749189d94.attractor);
        }

        zombie.var_d8e0a9d5c1234305 = arrayremove(zombie.var_d8e0a9d5c1234305, var_24b7d1f749189d94);
      }
    }
  }

  self.var_19730bf6ee7c6a1 = undefined;
}

function function_ac9aeebaab42d377(var_dc58879cfee40e71, var_3d065c4e99e3d90f) {
  self endon(#"death");
  self endon(#"last_stand_enter");
  self endon(#"end_frenzied_guard");
  starttime = gettime();
  time = gettime();
  var_1584d560f0aac804 = field_upgrades::function_5f728868b18ef0c0("super_frenzied_guard", #"hash_ff3573675daf9e80");

  if(!isDefined(var_1584d560f0aac804)) {
    var_1584d560f0aac804 = 1000;
  }

  while(time - starttime < var_dc58879cfee40e71 * 1000) {
    foreach(zombie in self.var_19730bf6ee7c6a1) {
      if(zombie.var_f4fe407b99f5aa39) {
        continue;
      }

      if(isalive(zombie) && distance2d(self.origin, zombie.origin) > var_1584d560f0aac804) {
        zombie zombie_utils::function_943c4490a2b966c8(undefined, var_3d065c4e99e3d90f, 0);

        if(zombie isscriptable() && zombie getscriptablehaspart("frenzied_guard")) {
          zombie setscriptablepartstate("frenzied_guard", "frenzied_guard_off", 1);
        }

        if(!isDefined(zombie.var_d8e0a9d5c1234305)) {
          zombie.var_d8e0a9d5c1234305 = [];
        }

        foreach(var_24b7d1f749189d94 in zombie.var_d8e0a9d5c1234305) {
          if(var_24b7d1f749189d94.player == self) {
            zombie zombie_attractor_manager::function_dcfb4c31f1d97cd2(var_24b7d1f749189d94.attractor);
          }

          zombie.var_d8e0a9d5c1234305 = arrayremove(zombie.var_d8e0a9d5c1234305, var_24b7d1f749189d94);
        }

        self.var_19730bf6ee7c6a1 = arrayremove(self.var_19730bf6ee7c6a1, zombie);
      }
    }

    var_e5f8ff6069bd05f1 = getaiarrayinradius(self.origin, var_1584d560f0aac804);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_e5f8ff6069bd05f1 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_e5f8ff6069bd05f1, self);
    }

    var_564d82674ad02907 = self.var_19730bf6ee7c6a1.size;

    foreach(zombie in var_e5f8ff6069bd05f1) {
      if(zombie.var_f4fe407b99f5aa39) {
        continue;
      }

      if(isalive(zombie) && zombie.type == "zombie" && zombie.team != self.team) {
        if(!isDefined(zombie.enemy) && utility::flag("level_stealth_initialized")) {
          zombie aieventlistenerevent("combat", self, self.origin);
        }

        self.var_19730bf6ee7c6a1 = arraycombineunique(self.var_19730bf6ee7c6a1, [zombie]);
        playernum = self getentitynumber();
        priority = 9999 + playernum;

        if(!zombie zombie_utils::function_acea107db537cb0f(self, priority)) {
          zombie zombie_utils::function_943c4490a2b966c8(self, var_3d065c4e99e3d90f, priority);
        }

        if(zombie isscriptable() && zombie getscriptablehaspart("frenzied_guard")) {
          if(zombie namespace_b76ff2659823e89d::is_crawling() && zombie getscriptableparthasstate("frenzied_guard", "frenzied_guard_crawler_on")) {
            zombie setscriptablepartstate("frenzied_guard", "frenzied_guard_crawler_on", 1);
          } else {
            zombie setscriptablepartstate("frenzied_guard", "frenzied_guard_on", 1);
          }
        }

        if(!isDefined(zombie.var_d8e0a9d5c1234305)) {
          zombie.var_d8e0a9d5c1234305 = [];
        }

        var_b7924ca2025f3765 = 0;

        foreach(var_24b7d1f749189d94 in zombie.var_d8e0a9d5c1234305) {
          if(var_24b7d1f749189d94.player == self) {
            var_b7924ca2025f3765 = 1;
            break;
          }
        }

        if(!var_b7924ca2025f3765) {
          var_24b7d1f749189d94 = zombie zombie_attractor_manager::function_7eb1aaa8bc7cc15(self, 9999, var_1584d560f0aac804, 1, undefined, &function_8d0aea4c5ef4b19d, 1);
          var_24b7d1f749189d94.var_9bc09bc79f28a18e = 1;
          var_439ae6f586c710a8 = spawnStruct();
          var_439ae6f586c710a8.attractor = var_24b7d1f749189d94;
          var_439ae6f586c710a8.player = self;
          zombie.var_d8e0a9d5c1234305[zombie.var_d8e0a9d5c1234305.size] = var_439ae6f586c710a8;
        }
      }
    }

    if(self.var_19730bf6ee7c6a1.size > var_564d82674ad02907) {
      count = self.var_19730bf6ee7c6a1.size - var_564d82674ad02907;
      callback::callback("field_upgrade_stats_track", {
        #count: count, #stats: "taunts", #ref: "super_frenzied_guard", #player: self
      });
    }

    throttle::throttle_wait_in_queue(level.var_86c54b406e36263c, self);
    time = gettime();
  }
}

function private function_8d0aea4c5ef4b19d(attractor, ai) {
  return !ai.var_840153567385cc6b;
}

function function_e4cf58e5cd81aa53(var_dc58879cfee40e71) {
  thread function_def862dcf2f80fb0(var_dc58879cfee40e71);
  postfxbundle = level.var_926e98bf69477553["super_frenzied_guard"].var_6a566dda6f666c3b;
  pbgpostfxbundlestart(self, postfxbundle);
  waitframe();

  if(isalive(self)) {
    self setscriptablepartstate("frenzied_guard_fx", "super_fx_on", 0);
  }
}

function function_def862dcf2f80fb0(var_dc58879cfee40e71) {
  self endon(#"death_or_disconnect");
  self notify(#"applyfovpresentation");
  self endon(#"applyfovpresentation");
  self lerpfovbypreset("zombiedefault");
  utility::waittill_any_timeout_no_endon_death(var_dc58879cfee40e71, "super_use_finished", "end_frenzied_guard");
  self lerpfovbypreset("default_2seconds");
  self playlocalsound("deadsilence_end");
}

function function_a77d049ba5227e1f() {
  postfxbundle = level.var_926e98bf69477553["super_frenzied_guard"].var_6a566dda6f666c3b;
  pbgpostfxbundleend(self, postfxbundle);
  self setscriptablepartstate("frenzied_guard_fx", "super_fx_deactivate", 0);
}

function private on_killed_medal(params) {
  player = params.attacker;

  if(isDefined(params.victim.var_d8e0a9d5c1234305)) {
    foreach(info in params.victim.var_d8e0a9d5c1234305) {
      if(player === info.player) {
        if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
          player utility::callsharedfunc(#"medal", #"track_rapid_kill", "frenzied_guard");
        }

        if(isDefined(player.rapidkill_data["frenzied_guard"]) && player.rapidkill_data["frenzied_guard"].rapidkill_count == 10) {
          player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_maintank");

          if(utility::issharedfuncdefined(#"challenges", #"hash_4dbee06d8fb19056")) {
            player utility::callsharedfunc(#"challenges", #"hash_4dbee06d8fb19056", #"medal_maintank");
          }
        }

        param = {
          #stats: "kills_while_active", #ref: "super_frenzied_guard", #field_upgrade: "frenzied_guard", #victim: params.victim, #player: player
        };
        player callback::callback("on_field_upgrade_kill_track", param);
      }
    }
  }
}

function private function_cbdc917377cf7a22(sparams) {
  function_684e6d5d7ad586e9();
}