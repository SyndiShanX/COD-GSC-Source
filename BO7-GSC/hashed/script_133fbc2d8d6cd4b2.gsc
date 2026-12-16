/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_133fbc2d8d6cd4b2.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\functionals_utility.gsc;
#using script_76006a1eb71d956e;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\points;
#using scripts\mp\utility\team_utility;

#namespace sniper_briefcase;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(#"sniper_briefcase", &init);
  level callback::add(#"hash_244314ef9125e636", &function_25f59e450317d72a);
}

function init() {
  var_c44401d0dffa7eb3 = level.streakglobals.streakbundles["sniper_briefcase"];
  weaponname = utility::function_d0cb6b33aff40a94(#"sniper_briefcase");

  if(isDefined(weaponname)) {
    killstreaks::registerkillstreak("sniper_briefcase", &function_4fc94c288a7df31e, &function_dd891e49b9d6d580, undefined, &function_348ab3f08e437dd2);
    killstreaks::registerkillstreakstowableweapon("sniper_briefcase", weaponname, &function_75dec275d2458f0c, undefined, undefined, var_c44401d0dffa7eb3.usedsplashref, 1, undefined, 0, 1, 1, 1, 1, 1, 1, 1);
  }

  level function_8914c3d1eac72237();
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("sniper_briefcase", var_c44401d0dffa7eb3.deployweaponname ?? "sat_ks_sniper_briefcase_mp", #"low");
  killstreaks::function_61ba08bb8e2dd7a6("sniper_briefcase", 1, #"low");

  setdevdvarifuninitialized(@ "hash_79d1ef59e4d461d6", 0);
}

function private function_75dec275d2458f0c(streakinfo) {
  bundle = streakinfo.bundle ?? killstreak::function_85b2d8e857ab4898("sniper_briefcase");
  return bundle.deployweaponname ?? "sat_ks_sniper_briefcase_mp";
}

function function_4fc94c288a7df31e(streakinfo) {
  if(!isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a = [];
  }

  streakinfo.var_e10238c4d70a09b9 = [];
  streakinfo.var_a3e5afcf6e603fa8 = [];
  var_c44401d0dffa7eb3 = killstreak::function_85b2d8e857ab4898("sniper_briefcase");

  if(!isDefined(var_c44401d0dffa7eb3)) {
    var_c44401d0dffa7eb3 = spawnStruct();
  }

  var_d0479cded1ea362c = {
    #var_bbcacf231f9a9d7e: var_c44401d0dffa7eb3.var_bbcacf231f9a9d7e ?? 3000, #var_ececd50191c37a9b: var_c44401d0dffa7eb3.var_ececd50191c37a9b ?? 3000, #var_6742ed92278d2c31: var_c44401d0dffa7eb3.var_6742ed92278d2c31 ?? 0, #var_ccb12beab0a87d24: var_c44401d0dffa7eb3.var_ccb12beab0a87d24 ?? 3000, #var_211d88d33df30932: var_c44401d0dffa7eb3.var_211d88d33df30932 ?? 3000, #var_73d284dab3990fdf: var_c44401d0dffa7eb3.var_73d284dab3990fdf ?? 2000, #var_365791c9b1d9c85: var_c44401d0dffa7eb3.var_365791c9b1d9c85 ?? 180, #bulletweapon: var_c44401d0dffa7eb3.deployweaponname ?? "sat_ks_sniper_briefcase_mp"};
  streakinfo.bulletweapon = var_d0479cded1ea362c.bulletweapon;
  streakinfo.var_b7f22211336c491a = var_c44401d0dffa7eb3.var_b7f22211336c491a ?? 0;
  self.var_ec0bb630fbaa253a[streakinfo.bulletweapon] = streakinfo;

  if(var_d0479cded1ea362c.var_6742ed92278d2c31) {
    var_d0479cded1ea362c.adsstate = 0;
    var_d0479cded1ea362c.var_57522d728f234e14 = 0;
    var_d0479cded1ea362c.var_8df2877949c2d88 = 0;
  }

  self.var_ec0bb630fbaa253a[var_d0479cded1ea362c.bulletweapon].var_d0479cded1ea362c = var_d0479cded1ea362c;

  if(!isDefined(self.var_711fc697c76add9b)) {
    self.var_711fc697c76add9b = {
      #sniperweapon: var_d0479cded1ea362c.bulletweapon
    };
  }

  childthread function_d0b7708e540cff08(streakinfo);
  childthread function_c1120bad98ca3ac4(streakinfo);
  childthread function_1fe072bc117ba55e(streakinfo);
  childthread function_41e1a0bce6020a93(streakinfo);
  childthread sniperbriefcase_watchdeath(streakinfo);
  childthread function_67189fdbafebb3f(streakinfo);
  childthread function_324004eb827ce0(streakinfo);
  thread function_651af370277a2e63(streakinfo);
  thread function_c939fbdbc85ca13d(streakinfo);
  streakinfo.var_9d9eb4c709bffed9 = 1;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"sound"][#"playkillstreakdeploydialog"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](streakinfo.streakname);
  }
}

function function_dd891e49b9d6d580(streakitem) {}

function function_8914c3d1eac72237() {}

function function_1fe072bc117ba55e(streakinfo) {
  self endon(#"death");
  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_ammo_used_all");

  while(true) {
    self waittill(#"weapon_fired");
    currentweapon = self getcurrentweapon();

    if(currentweapon.basename == self.var_711fc697c76add9b.sniperweapon) {
      self notify(#"hash_a38bf715b9ba4d16");
      self.var_ec0bb630fbaa253a[streakinfo.bulletweapon] = streakinfo;
      thread function_18ef3497fbaef56c(streakinfo);
    }

    waitframe();
  }
}

function function_18ef3497fbaef56c(streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(self.var_c7f9996ef2343f2a && self.var_8ce8d93781ae0220 == "specialty_scout") {
    return;
  }

  bundle = killstreak::function_85b2d8e857ab4898("sniper_briefcase");
  streakinfo functionals_utility::clearminimapid();
  streakinfo.minimapid = objidpoolmanager::createobjective_hidden(bundle.minimapicon ?? "hud_icon_minimap_killstreak_uav");
  objidpoolmanager::function_e4d6a71507372662(streakinfo.minimapid, 0);
  objidpoolmanager::objective_mask_showtoenemyteam(streakinfo.minimapid, self);
  utility::waittill_any_timeout_no_endon_death(bundle.var_ab34cc7093fbebc5 ?? 3, "death");
  entry = objidpoolmanager::function_1eca7bd1a3a49a4d(streakinfo.minimapid);

  if(!isDefined(entry)) {
    streakinfo functionals_utility::clearminimapid();
  }
}

function function_be8f4b8e4e5e55c2(var_d0479cded1ea362c) {
  enemyteams = team_utility::getenemyteams(self.team, 1);
  enemies = function_6f2868251b5decd6(self getEye(), var_d0479cded1ea362c.var_211d88d33df30932, anglesToForward(self getplayerangles()), 30, enemyteams);

  foreach(enemy in enemies) {
    if(enemy.juggcontext.var_fb68c148d6ef3479) {
      enemies = arrayremove(enemies, enemy);
    }
  }

  return enemies;
}

function function_41e1a0bce6020a93(streakinfo) {
  self endon(#"death_or_disconnect");
  self endon(#"streak_end");
  var_d0479cded1ea362c = self.var_ec0bb630fbaa253a[streakinfo.bulletweapon].var_d0479cded1ea362c;
  var_365791c9b1d9c85 = var_d0479cded1ea362c.var_365791c9b1d9c85;
  fov = self playergetzoomfov();
  var_6a5ffc3860288ca4 = squared(var_d0479cded1ea362c.var_73d284dab3990fdf);
  bundle = killstreak::function_85b2d8e857ab4898("sniper_briefcase");
  var_5a176905ce4dce4c = (bundle.var_2bf3cd4d214b640 ?? 1.2) * 1000;

  while(true) {
    while(self playerads() >= 0.95) {
      equippedweapon = self getcurrentweapon();

      if(equippedweapon.basename != streakinfo.bulletweapon) {
        if(var_d0479cded1ea362c.var_6742ed92278d2c31) {
          var_d0479cded1ea362c.adsstate = 0;
        }

        function_455bc22a31be61c7(streakinfo);
      } else if(!self.empcount) {
        currenttime = gettime();
        self function_8fb7db9997715b2c();

        if(var_d0479cded1ea362c.var_6742ed92278d2c31) {
          if(!var_d0479cded1ea362c.adsstate) {
            var_d0479cded1ea362c.adsstate = 1;
            var_d0479cded1ea362c.var_57522d728f234e14 = 1;
            var_d0479cded1ea362c.var_8df2877949c2d88 = currenttime;
          }

          if(var_d0479cded1ea362c.var_57522d728f234e14 && currenttime - var_d0479cded1ea362c.var_8df2877949c2d88 > var_d0479cded1ea362c.var_ececd50191c37a9b) {
            var_d0479cded1ea362c.var_57522d728f234e14 = 0;
            var_d0479cded1ea362c.var_8df2877949c2d88 = currenttime;
          } else if(!var_d0479cded1ea362c.var_57522d728f234e14 && currenttime - var_d0479cded1ea362c.var_8df2877949c2d88 > var_d0479cded1ea362c.var_bbcacf231f9a9d7e) {
            var_d0479cded1ea362c.var_57522d728f234e14 = 1;
            var_d0479cded1ea362c.var_8df2877949c2d88 = currenttime;
          }
        }

        enemies = function_be8f4b8e4e5e55c2(var_d0479cded1ea362c);

        foreach(enemy in enemies) {
          var_86ebcd6154b66cb5 = enemy.entnum ?? utility::get_entity_number(enemy);
          streakinfo.var_a3e5afcf6e603fa8[var_86ebcd6154b66cb5] = undefined;

          if(var_d0479cded1ea362c.var_6742ed92278d2c31 && !var_d0479cded1ea362c.var_57522d728f234e14) {
            function_a47dfe5531905673(streakinfo, enemy, var_86ebcd6154b66cb5);
            continue;
          }

          if(isDefined(enemy.lastspawntime) && currenttime - enemy.lastspawntime <= var_d0479cded1ea362c.var_ccb12beab0a87d24) {
            function_a47dfe5531905673(streakinfo, enemy, var_86ebcd6154b66cb5);
            continue;
          }

          enemycentroid = enemy getcentroid();

          if(self worldpointinreticle_circle(enemycentroid, fov, var_365791c9b1d9c85)) {
            var_1f322b8bb011c8a9 = isDefined(enemy.perks["specialty_coldblooded"]);
            disttoenemysquared = distancesquared(self.origin, enemycentroid);

            if(disttoenemysquared <= var_6a5ffc3860288ca4 && !var_1f322b8bb011c8a9) {
              if(!streakinfo.var_e10238c4d70a09b9[var_86ebcd6154b66cb5]) {
                function_e67e0fc84a8355ba(streakinfo, enemy, var_86ebcd6154b66cb5);
              }
            } else if(streakinfo.var_e10238c4d70a09b9[var_86ebcd6154b66cb5]) {
              function_a47dfe5531905673(streakinfo, enemy, var_86ebcd6154b66cb5);
            }

            continue;
          }

          if(streakinfo.var_e10238c4d70a09b9[var_86ebcd6154b66cb5]) {
            function_a47dfe5531905673(streakinfo, enemy, var_86ebcd6154b66cb5);
          }
        }

        foreach(var_e99d32a71b956cd8 in streakinfo.var_e10238c4d70a09b9) {
          var_92128d7bd583c6a9 = var_e99d32a71b956cd8.entnum ?? utility::get_entity_number(var_e99d32a71b956cd8);

          if(isDefined(var_e99d32a71b956cd8.body) && !streakinfo.var_a3e5afcf6e603fa8[var_92128d7bd583c6a9] && gettime() < var_e99d32a71b956cd8.body.birthtime + 1500) {
            function_a47dfe5531905673(streakinfo, var_e99d32a71b956cd8, var_92128d7bd583c6a9);
            thread function_ce67029717a37496(streakinfo, var_e99d32a71b956cd8.body, var_92128d7bd583c6a9);
          } else if(!arraycontains(enemies, var_e99d32a71b956cd8)) {
            function_a47dfe5531905673(streakinfo, var_e99d32a71b956cd8, var_92128d7bd583c6a9);
            continue;
          }

          if(self.var_84827c2a79cf3d1e && isPlayer(var_e99d32a71b956cd8) && (currenttime > var_e99d32a71b956cd8.var_52eca5f5757fcd7 || !isDefined(var_e99d32a71b956cd8.var_52eca5f5757fcd7))) {
            var_e99d32a71b956cd8.var_52eca5f5757fcd7 = currenttime + var_5a176905ce4dce4c;
            self playsoundtoplayer(#"hash_61f1da5b49b53759", var_e99d32a71b956cd8);
            var_e99d32a71b956cd8 setclientomnvar(o "hash_36e596b9387edd", 1);
            var_e99d32a71b956cd8 killstreak_utility::function_3e94cbbe710e9a77("sniper_briefcase");
          }
        }
      }

      waitframe();
    }

    while(self playerads() < 0.95) {
      if(var_d0479cded1ea362c.var_6742ed92278d2c31) {
        var_d0479cded1ea362c.adsstate = 0;
      }

      function_455bc22a31be61c7(streakinfo);
      waitframe();
    }
  }
}

function private function_f4a7eb31e25acdc4(streakinfo) {
  self notify("914454e3ee268fea");
  self endon("914454e3ee268fea");
  endtimems = gettime() + (streakinfo.bundle.sniperbriefcaseduration ?? 75) * 1000;

  while(self && gettime() < endtimems) {
    var_72ecf00749f1172e = int((endtimems - gettime()) * 0.001);
    printtoscreen2d(1000, 250, var_72ecf00749f1172e, (1, 0, 0), 5, 1);
    waitframe();
  }
}

function private function_659d808736a08c39(durationms, endtimems, streakinfo) {
  profilestart();
  self setclientomnvar(o "hash_ba2e0c294edd2d69", streakinfo.bundle.sniperbriefcaseduration);
  self setclientomnvar(o "hash_aa9b327ca462f5d", gettime() * 0.001);
  self setclientomnvar(level.streakglobals.var_d1ef34b4cd421758[streakinfo.var_9384480e6997afd7], int(streakinfo.bundle.sniperbriefcaseduration * 10));

  if(isnumber(streakinfo.var_9384480e6997afd7) && streakinfo.var_9384480e6997afd7 == 0 && streakinfo.mpstreaksysteminfo) {
    streakinfo.mpstreaksysteminfo.var_47a7d4938ffed864 = &function_3c3d208926b14a20;
    streakinfo.mpstreaksysteminfo.var_ad34dcf3e1d7e3c1 = streakinfo;
  }

  profilestop();
}

function private function_3c3d208926b14a20(streakinfo) {
  var_7b6386c6709e9f3a = int(((streakinfo.var_963923073818c1fb ?? 0) - gettime()) / 100);

  if(var_7b6386c6709e9f3a > 0) {
    self setclientomnvar(level.streakglobals.var_d1ef34b4cd421758[streakinfo.var_9384480e6997afd7], var_7b6386c6709e9f3a);
  }
}

function private function_ce1da0b4378fb398() {
  var_c44401d0dffa7eb3 = killstreak::function_85b2d8e857ab4898("sniper_briefcase");
  bulletweapon = var_c44401d0dffa7eb3.deployweaponname ?? "sat_ks_sniper_briefcase_mp";
  streakinfo = self.var_ec0bb630fbaa253a[bulletweapon];
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, #"hash_bee0342dceb8fa9c");
}

function private function_c939fbdbc85ca13d(streakinfo) {
  self notify("333965875f7fabc9");
  self endon("333965875f7fabc9");
  self endon(#"disconnect");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_use_duration_expired");
  var_2e23924c7d49eac0 = streakinfo.bulletweapon + "_killstreak_ammo_used_all";

  while(true) {
    msg = utility::waittill_any_ents_return(streakinfo, var_2e23924c7d49eac0, self, "death", level, "game_ended");

    if(msg == var_2e23924c7d49eac0 || msg == "game_ended") {
      break;
    }

    if(killstreaks::function_86ffe5755d194a83(streakinfo, streakinfo.bulletweapon)) {
      break;
    }
  }

  self setscriptablepartstate(#"sniper_briefcase_timer", #"no_time_remaining");

  if(streakinfo) {
    streakinfo.var_963923073818c1fb = undefined;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fa086db745e2c53e"][#"hash_d428d7b9853a90d7"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"sniper_briefcase");
  }

  self.var_7cd86348fc758d00 = undefined;

  if(streakinfo) {
    streakinfo notify(#"hash_d7fb62022ad5f265");
    streakinfo notify(streakinfo.bulletweapon + "_killstreak_use_duration_expired");
  }
}

function private function_651af370277a2e63(streakinfo) {
  if(streakinfo.var_963923073818c1fb > gettime()) {
    if(isnumber(streakinfo.var_9384480e6997afd7) && streakinfo.var_9384480e6997afd7 == 0) {
      function_3c3d208926b14a20(streakinfo);
    }

    return;
  }

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return;
    }
  }

  self endon(#"disconnect");
  level endon(#"game_ended");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_use_duration_expired");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_ammo_used_all");
  streakinfo endon(#"hash_d7fb62022ad5f265");
  wait 4;
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fa086db745e2c53e"][#"hash_29fb623c0b4dda71"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](#"sniper_briefcase", &function_ce1da0b4378fb398);
  }

  durationms = (streakinfo.bundle.sniperbriefcaseduration ?? 75) * 1000;
  self.var_7cd86348fc758d00 = streakinfo.bundle.empedscoreevent;
  streakinfo.var_963923073818c1fb = gettime() + durationms;
  thread function_659d808736a08c39(durationms, streakinfo.var_963923073818c1fb, streakinfo);

  if(getdvarint(@ "hash_79d1ef59e4d461d6", 0)) {
    childthread function_f4a7eb31e25acdc4(streakinfo);
  }

  self setscriptablepartstate("sniper_briefcase_timer", "time_remaining_long");
  waitframe();

  if(isDefined(streakinfo.var_963923073818c1fb)) {
    secondsremaining = (streakinfo.var_963923073818c1fb - gettime()) * 0.001;
    waittime = clamp(secondsremaining - 10 - 1, 0, secondsremaining);

    if(waittime) {
      self setscriptablepartstate("sniper_briefcase_timer", "time_remaining_long");
      wait waittime;
    }
  }

  if(isDefined(streakinfo.var_963923073818c1fb)) {
    secondsremaining = (streakinfo.var_963923073818c1fb - gettime()) * 0.001;
    waittime = clamp(secondsremaining - 1, 0, secondsremaining);

    if(waittime) {
      self setscriptablepartstate("sniper_briefcase_timer", "time_remaining_low");
      wait waittime;
    }
  }

  if(isDefined(streakinfo.var_963923073818c1fb)) {
    secondsremaining = (streakinfo.var_963923073818c1fb - gettime()) * 0.001;
    waittime = clamp(secondsremaining, 0, secondsremaining);

    if(waittime) {
      self setscriptablepartstate("sniper_briefcase_timer", "no_time_remaining");
      wait waittime;
    }
  }

  if(isDefined(streakinfo.var_963923073818c1fb)) {
    streakinfo.var_963923073818c1fb = undefined;
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_fa086db745e2c53e"][#"hash_d428d7b9853a90d7"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](#"sniper_briefcase");
    }

    self.var_7cd86348fc758d00 = undefined;
  }

  if(isDefined(streakinfo)) {
    streakinfo notify(streakinfo.bulletweapon + "_killstreak_use_duration_expired");
  }
}

function function_324004eb827ce0(streakinfo) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(true) {
    self waittill(#"hash_69562b0de38a064f", var_897f0094d6449e93);

    if(var_897f0094d6449e93 == 1) {
      self.var_84827c2a79cf3d1e = 1;
      continue;
    }

    if(var_897f0094d6449e93 == 2) {
      self.var_84827c2a79cf3d1e = undefined;
    }
  }
}

function function_f1463d522f5418d7(var_69a96ac7ade28fc1) {
  if(outline::isoutlineenabled(var_69a96ac7ade28fc1, var_69a96ac7ade28fc1.var_3f3457f3778b49ca)) {
    outline::outlinedisable(var_69a96ac7ade28fc1.var_3f3457f3778b49ca, var_69a96ac7ade28fc1);
    var_69a96ac7ade28fc1.var_3f3457f3778b49ca = undefined;
  }
}

function function_408d28bb42c63d04(var_69a96ac7ade28fc1) {
  if(!outline::function_546d21e688121132(var_69a96ac7ade28fc1, var_69a96ac7ade28fc1.var_3f3457f3778b49ca)) {
    var_69a96ac7ade28fc1.var_3f3457f3778b49ca = outline::outlineenableforplayer(var_69a96ac7ade28fc1, self, "sniperbriefcase_scope", "killstreak");
  }
}

function function_e67e0fc84a8355ba(streakinfo, var_69a96ac7ade28fc1, playernum) {
  function_408d28bb42c63d04(var_69a96ac7ade28fc1);
  streakinfo.var_e10238c4d70a09b9[playernum] = var_69a96ac7ade28fc1;
  var_69a96ac7ade28fc1.var_c0e44c19a0a95c3c[self.entnum ?? utility::get_entity_number(self)] = 1;
}

function function_ce67029717a37496(streakinfo, var_cb9a8abe0b7fe53a, var_86ebcd6154b66cb5) {
  streakinfo.var_a3e5afcf6e603fa8[var_86ebcd6154b66cb5] = var_cb9a8abe0b7fe53a;
  function_408d28bb42c63d04(var_cb9a8abe0b7fe53a);
  fov = self playergetzoomfov();
  radius = self.var_ec0bb630fbaa253a[streakinfo.bulletweapon].var_d0479cded1ea362c.var_365791c9b1d9c85;

  while(gettime() < var_cb9a8abe0b7fe53a.birthtime + 1500 && self playerads() > 0.95 && streakinfo.var_a3e5afcf6e603fa8[var_86ebcd6154b66cb5] && !self.empcount) {
    var_6e35dcf0abfe549e = var_cb9a8abe0b7fe53a getcentroid();

    if(!self worldpointinreticle_circle(var_6e35dcf0abfe549e, fov, radius)) {
      break;
    }

    waitframe();
  }

  streakinfo.var_a3e5afcf6e603fa8[var_86ebcd6154b66cb5] = undefined;
  function_f1463d522f5418d7(var_cb9a8abe0b7fe53a);
}

function function_455bc22a31be61c7(streakinfo) {
  foreach(enemy in streakinfo.var_e10238c4d70a09b9) {
    if(enemy) {
      function_a47dfe5531905673(streakinfo, enemy, enemy.entnum ?? utility::get_entity_number(enemy));
    }
  }
}

function function_a47dfe5531905673(streakinfo, var_69a96ac7ade28fc1, playernum) {
  function_f1463d522f5418d7(var_69a96ac7ade28fc1);
  streakinfo.var_e10238c4d70a09b9[playernum] = undefined;

  if(isDefined(var_69a96ac7ade28fc1)) {
    if(var_69a96ac7ade28fc1.var_c0e44c19a0a95c3c) {
      var_69a96ac7ade28fc1.var_c0e44c19a0a95c3c[self.entnum ?? utility::get_entity_number(self)] = undefined;
    }

    var_69a96ac7ade28fc1.var_eec3766336d91616[self.entnum ?? utility::get_entity_number(self)] = gettime();

    if(isPlayer(var_69a96ac7ade28fc1)) {
      var_69a96ac7ade28fc1 setclientomnvar(o "hash_36e596b9387edd", 0);
      var_69a96ac7ade28fc1 killstreak_utility::function_b3c5f355ab785704("sniper_briefcase");
    }
  }
}

function sniperbriefcase_watchdeath(streakinfo) {
  self waittill(#"death_or_disconnect");

  if(isDefined(self)) {
    function_455bc22a31be61c7(streakinfo);
  }
}

function function_67189fdbafebb3f(streakinfo) {
  self notify("97b2a340f3568d69");
  self endon("97b2a340f3568d69");
  level endon(#"game_ended");
  self endon(#"disconnect");
  result = streakinfo utility::waittill_any_return(streakinfo.bulletweapon + "_killstreak_ammo_used_all", streakinfo.bulletweapon + "_killstreak_use_duration_expired");
  self setclientomnvar(level.streakglobals.var_d1ef34b4cd421758[streakinfo.var_9384480e6997afd7], 0);
  waitframe();
  self notify(result);
  self.var_e64aa564a427a800 = undefined;
  self.var_9798759b51747242 = undefined;

  if(streakinfo) {
    streakinfo.var_963923073818c1fb = undefined;
  }
}

function function_d0b7708e540cff08(streakinfo) {
  self notify("c10cbecffa304fa7");
  self endon("c10cbecffa304fa7");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_ammo_used_all");

  while(true) {
    self waittill(#"emp_started", data);
    function_455bc22a31be61c7(streakinfo);
  }
}

function function_c1120bad98ca3ac4(streakinfo) {
  self notify("773dbcba4583ffe");
  self endon("773dbcba4583ffe");
  streakinfo endon(streakinfo.bulletweapon + "_killstreak_ammo_used_all");
  self waittill(#"death");
  self notify(#"streak_end");

  if(streakinfo.usedbefore) {
    self.var_e64aa564a427a800 = undefined;
    self.var_9798759b51747242 = undefined;
  }

  if(streakinfo && killstreaks::function_86ffe5755d194a83(streakinfo, "sat_ks_sniper_briefcase_mp")) {
    self setclientomnvar(o "hash_ba2e0c294edd2d69", 0);
    self setclientomnvar(o "hash_aa9b327ca462f5d", 0);
    streakinfo endon(streakinfo.bulletweapon + "_killstreak_ammo_used_all");
    return;
  }

  if(isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a[streakinfo.bulletweapon] = undefined;
  }
}

function function_348ab3f08e437dd2(streakitem, streakinfo) {
  self notify(#"streak_end");
  var_c44401d0dffa7eb3 = killstreak::function_85b2d8e857ab4898("sniper_briefcase");
  bulletweapon = var_c44401d0dffa7eb3.deployweaponname ?? "sat_ks_sniper_briefcase_mp";

  if(!isDefined(streakinfo)) {
    streakinfo = self.var_ec0bb630fbaa253a[bulletweapon];
  }

  if(!isDefined(streakinfo)) {
    return;
  }

  function_455bc22a31be61c7(streakinfo);
  killstreak_utility::recordkillstreakendstats(streakinfo);

  if(isDefined(self.var_ec0bb630fbaa253a)) {
    self.var_ec0bb630fbaa253a[bulletweapon] = undefined;
  }
}

function function_25f59e450317d72a(params) {
  attacker = params.attacker;
  idflags = params.idflags;
  objweapon = params.objweapon;

  if(params.iskillstreakweapon && "sniper_briefcase" == killstreak::getkillstreaknamefromweapon(objweapon)) {
    if(!isDefined(attacker.var_e64aa564a427a800)) {
      attacker.var_e64aa564a427a800 = 0;
    }

    attacker.var_e64aa564a427a800++;
    var_9d1331c6626f7dcc = attacker && idflags && idflags & 8 && !(idflags & 16384);

    if(var_9d1331c6626f7dcc) {
      if(!isDefined(attacker.var_9798759b51747242)) {
        attacker.var_9798759b51747242 = 0;
      }

      attacker.var_9798759b51747242++;

      if(attacker.var_9798759b51747242 == 3) {
        attacker thread points::doscoreevent(#"sniper_briefcase_wall_hacks");
      }
    }
  }
}