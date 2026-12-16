/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_29f10005ee7ec78c.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\ob\ob_interactions_util.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_boss_healthbar.gsc;
#using script_d4343cc8d54c793;
#using scripts\anim\shared;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\snapshot;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent;

#namespace namespace_d4ef469c9887686a;

function function_b20ae5703aa66fc3(var_cd7e11dc688992d4, var_340fa56540948d3a, var_e84ec435344e1e1d, var_f0be246ade1f8db8) {
  var_cd7e11dc688992d4.var_340fa56540948d3a = arraycopy(var_340fa56540948d3a);
  var_cd7e11dc688992d4.var_e84ec435344e1e1d = var_e84ec435344e1e1d;
  var_cd7e11dc688992d4.var_f0be246ade1f8db8 = var_f0be246ade1f8db8;

  if(!isDefined(var_cd7e11dc688992d4.var_5f7eb355aa73fe54)) {
    var_cd7e11dc688992d4.var_5f7eb355aa73fe54 = [];
  }

  var_cd7e11dc688992d4.var_5f7eb355aa73fe54[var_cd7e11dc688992d4.var_5f7eb355aa73fe54.size] = &function_c46343db016dfe68;

  if(!isDefined(var_cd7e11dc688992d4.var_c49c67b9089a7b89)) {
    var_cd7e11dc688992d4.var_c49c67b9089a7b89 = [];
  }

  var_cd7e11dc688992d4.var_c49c67b9089a7b89[var_cd7e11dc688992d4.var_c49c67b9089a7b89.size] = &function_5d9641b9f3f725aa;
  boss = mp_agent::spawnnewagentaitype("sat_sag_boss_sniper", (30508, -2820, 2072), (0, 180, 0), "team_hundred_ninety");
  boss ai::function_95ca99d9c8bdf6e8(&function_b49f0876db7860ab);
  boss.maxhealth = getdvarint(@ "hash_91e6f36ceb372e1c", 750);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  if(var_64bb57aa2d6e8b35.players.size > 1) {
    var_7dde73fd74f8e710 = getdvarint(@ "hash_5a236d31541ee10d", 250);
    boss.maxhealth += var_7dde73fd74f8e710 * var_64bb57aa2d6e8b35.players.size;
  }

  boss.health = boss.maxhealth;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    boss getenemyinfo(player);
    player thread function_a44a747b0ec5ec1c(var_cd7e11dc688992d4, boss);
  }

  boss forcethreatupdate();
  boss setallowshooting(0);
  boss allowedstances("stand", "crouch");
  boss.deathanimmode = "nophysics";
  boss.noragdoll = 1;
  weapon = weapon::buildweapon("sat_sn_caspian_blank_ob_boss_mp");
  boss.weapon = weapon;
  boss giveweapon(weapon);
  boss setspawnweapon(weapon);
  boss.primaryweapon = weapon;
  boss.var_e404556cbd0d36fd = &function_1858b2985f7fbf58;
  boss.var_24954f14e27b448d = 0;
  boss.cannotmelee = 1;
  boss.disablebulletwhizbyreaction = 1;
  boss.var_410b2aed39fa6f40 = 0;
  boss.disabledodge = 1;
  boss.aggressivemode = 0;
  boss.var_63f1ffef1eafa4e4 = 1;
  boss.allowlongdeath = 0;
  boss.agentdamagefeedback = 1;
  boss.var_85723cc4de5b8147 = int(4000);
  boss.paincooldown = int(5000);
  boss.allowpain = 1;
  boss.var_a3c852607ea89f1c = 1;
  var_cd7e11dc688992d4.boss = boss;
  boss.maxsightdistsqrd = squared(8000);
  boss.anchor = spawn("script_model", boss.origin);
  boss.anchor setModel("tag_origin");
  boss thread utility::delete_on_death(boss.anchor);
  boss.var_dbb90860cdf0a03f = spawn("script_model", boss getmuzzlepos());
  boss.var_dbb90860cdf0a03f setModel("tag_laser");
  boss.var_dbb90860cdf0a03f setmoverlaserweapon(boss.weapon);
  boss.var_dbb90860cdf0a03f setotherent(boss);
  boss setsightconfigtemplateoverride("default_extremerange");
  boss.var_49c678fbef06d966 = (30783, -3068, 2011);
  boss.var_35a87fda742ebe1c = (0, 180, 0);

  if(true) {
    thread function_1d6fd27b0c10c72a(boss, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
    thread function_9a6a4ef73bb1fed5(boss, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
  }

  thread function_5e91522ecd9babf6(boss, var_cd7e11dc688992d4);
  function_36df4fbdb86bce5b();
  function_17ee39e3953c3bc3(boss, var_64bb57aa2d6e8b35.players);
  changestate(boss, function_ebff478bbb36c0b6(), var_cd7e11dc688992d4);
  return boss;
}

function function_b49f0876db7860ab() {
  animindex = asm::asm_lookupanimfromalias("animscripted", "sat_mp_ob_sag_priya_death");

  if(isDefined(animindex)) {
    shared::dropallaiweapons();
    self aisetanim("animscripted", animindex);
  }

  function_9a0c3e295b99df0b(0);

  if(self.var_dbb90860cdf0a03f) {
    self.var_dbb90860cdf0a03f delete();
  }

  return isDefined(animindex);
}

function function_365c8f6480690c2e(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4.var_5f7eb355aa73fe54 = arrayremove(var_cd7e11dc688992d4.var_5f7eb355aa73fe54, &function_c46343db016dfe68);
  var_cd7e11dc688992d4.var_c49c67b9089a7b89 = arrayremove(var_cd7e11dc688992d4.var_c49c67b9089a7b89, &function_5d9641b9f3f725aa);
  var_cd7e11dc688992d4.var_61ff4ad3d1430136 = undefined;
  var_cd7e11dc688992d4.var_2f54c822a3b2ebcb = undefined;
  var_cd7e11dc688992d4.var_426dc020a9612958 = undefined;
  var_cd7e11dc688992d4.var_e84ec435344e1e1d = undefined;
  var_cd7e11dc688992d4.var_f0be246ade1f8db8 = undefined;
}

function private function_c46343db016dfe68(player, var_cd7e11dc688992d4) {
  if(var_cd7e11dc688992d4.boss && player && player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("ob_boss_sagittarius_sniper", var_cd7e11dc688992d4.boss);
  }

  player thread function_a44a747b0ec5ec1c(var_cd7e11dc688992d4, var_cd7e11dc688992d4.boss);
}

function private function_5d9641b9f3f725aa(player, var_cd7e11dc688992d4) {
  if(var_cd7e11dc688992d4.boss && player && player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_5bc27d979f2dbb5e(var_cad029c2ab7a4f73, var_42322f2afdbd8587, var_543a8e8ddd41b754) {
  state = {
    #var_543a8e8ddd41b754: var_543a8e8ddd41b754, #var_42322f2afdbd8587: var_42322f2afdbd8587, #var_cad029c2ab7a4f73: var_cad029c2ab7a4f73
  };
  return state;
}

function private changestate(var_469a4c6b75d9c6cd, new_state, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e = undefined) {
  thread function_8657a859d4be65a6(var_469a4c6b75d9c6cd, new_state, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e);
}

function private function_8657a859d4be65a6(var_469a4c6b75d9c6cd, new_state, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");

  if(var_469a4c6b75d9c6cd.current_state && var_469a4c6b75d9c6cd.current_state.var_42322f2afdbd8587) {
    [[var_469a4c6b75d9c6cd.current_state.var_42322f2afdbd8587]](var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e);
  }

  var_469a4c6b75d9c6cd notify(#"state_change");
  var_469a4c6b75d9c6cd.current_state = new_state;

  if(new_state.var_cad029c2ab7a4f73) {
    [[new_state.var_cad029c2ab7a4f73]](var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e);
  }

  if(new_state.var_543a8e8ddd41b754) {
    thread[[new_state.var_543a8e8ddd41b754]](var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e);
  }
}

function private function_1858b2985f7fbf58(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(self.var_89193d77ed9bf010 || self.magic_bullet_shield) {
    return 0;
  }

  if(self.var_62841ed8b6a4c46a) {
    return 1;
  }

  var_8bd6a37c2a21f87a = getdvarint(@ "hash_cedcc708fcb8d1b3", 50);

  if(idamage < var_8bd6a37c2a21f87a) {
    idamage = var_8bd6a37c2a21f87a;
  }

  if(isDefined(objweapon)) {
    classname = weaponclass(objweapon);
  }

  if(classname == "sniper") {
    maxamount = getdvarint(@ "hash_fa0045bb6d0e8a0a", 150);
  } else {
    maxamount = getdvarint(@ "hash_618530c01101e33c", 150);
  }

  if(idamage > maxamount) {
    iprintlnbold("<dev string:x24>" + idamage + "<dev string:x2d>" + maxamount);

    idamage = maxamount;
  } else {
    iprintlnbold("<dev string:x24>" + idamage);
  }

  if(!self.var_59744494df977198 || gettime() > self.var_59744494df977198 + 1000) {
    self.var_59744494df977198 = gettime() + 300;
    self.var_6e3d35fff42551c1 = 0;
  }

  function_9a0c3e295b99df0b(0);

  if(gettime() <= self.var_59744494df977198) {
    if(self.var_6e3d35fff42551c1 + idamage <= 150) {
      self.var_6e3d35fff42551c1 += idamage;
      return idamage;
    } else if(self.var_6e3d35fff42551c1 + idamage > 150) {
      self.var_6e3d35fff42551c1 += max(0, 150 - self.var_6e3d35fff42551c1 + idamage);
      return max(0, 150 - self.var_6e3d35fff42551c1 + idamage);
    }
  }

  return 0;
}

function private function_1d6fd27b0c10c72a(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_469a4c6b75d9c6cd endon(#"death");

  while(true) {
    var_469a4c6b75d9c6cd waittill(#"hash_d817c0f560f0793c", amount);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_469a4c6b75d9c6cd.health, var_469a4c6b75d9c6cd.maxhealth);
      player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(var_469a4c6b75d9c6cd.health);
    }
  }
}

function private function_9a6a4ef73bb1fed5(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4 endon(#"squad_left_match");
  var_469a4c6b75d9c6cd waittill(#"death");

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player namespace_83b3fe93c7a4b9b4::function_d4d30f8437fafce1(var_469a4c6b75d9c6cd.health, var_469a4c6b75d9c6cd.maxhealth);
    player namespace_83b3fe93c7a4b9b4::function_db02000f515bd5c6(var_469a4c6b75d9c6cd.health);
  }

  wait 3;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
  }
}

function private function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, value) {
  if(value) {
    var_469a4c6b75d9c6cd hide();

    if(1 && !var_469a4c6b75d9c6cd.magic_bullet_shield) {
      var_469a4c6b75d9c6cd ai::magic_bullet_shield();
    }
  } else {
    var_469a4c6b75d9c6cd show();

    if(1 && var_469a4c6b75d9c6cd.magic_bullet_shield) {
      var_469a4c6b75d9c6cd ai::stop_magic_bullet_shield();
    }

    if(var_469a4c6b75d9c6cd.weapon != var_469a4c6b75d9c6cd.primaryweapon) {
      var_469a4c6b75d9c6cd shared::forceuseweapon(var_469a4c6b75d9c6cd.primaryweapon, "primary");
    }
  }

  var_469a4c6b75d9c6cd function_7f8988ce63c1623d(!value);
  var_469a4c6b75d9c6cd.var_61448bc4bce6b00e = value;
}

function private function_a56dc8e5b22b9b39() {
  return function_5bc27d979f2dbb5e(&function_406c0c54cb28458d, &function_45b25688f9e65dc5, &function_80e824b3e30e9f42);
}

function private function_406c0c54cb28458d(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd.var_55cfe9b6599e7834 = 0;
  var_cd7e11dc688992d4 notify(#"hash_5242863dc17b5295");

  if(var_469a4c6b75d9c6cd.magic_bullet_shield) {
    var_469a4c6b75d9c6cd ai::stop_magic_bullet_shield();
  }
}

function private function_45b25688f9e65dc5(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd.favoriteenemy = undefined;
  var_469a4c6b75d9c6cd.var_55cfe9b6599e7834 = 1;
  var_469a4c6b75d9c6cd.var_640cf49080ccb07e = 0;
  var_469a4c6b75d9c6cd motionwarpcancel();
  var_469a4c6b75d9c6cd unlink();
  var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(0);
}

function private function_80e824b3e30e9f42(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd endon(#"state_change");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start Boss fighting logic");
  var_638191ea309f38a0 = 0;
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  var_469a4c6b75d9c6cd childthread function_9ac6a60016374a43(var_469a4c6b75d9c6cd);
  var_469a4c6b75d9c6cd childthread function_9583496b0e43016f();
  var_469a4c6b75d9c6cd function_2ef9eb3349906d00(15000);

  while(var_638191ea309f38a0 < 1000) {
    var_a84bf2f015aa45b6 = 0;
    childthread function_3eb62e98e67b7168(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, 1, 60, 20250000);
    var_469a4c6b75d9c6cd waittill(#"target_found", target_player, var_abbe13756ecd0b92);

    if(var_64bb57aa2d6e8b35.respawning) {
      var_a84bf2f015aa45b6 = 3;
      break;
    }

    if(target_player) {
      var_a84bf2f015aa45b6 = chargeshot(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35, 1);
    } else {
      iprintlnbold("<dev string:x3e>");

      break;
    }

    if(var_a84bf2f015aa45b6 == 0) {
      function_8b051bbcd7ef3883(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35);
    } else if(var_a84bf2f015aa45b6 == 1) {
      wait 3;
    } else if(var_a84bf2f015aa45b6 == 2) {
      delay = 0;

      if(delay) {
        wait delay;
      }

      iprintlnbold("<dev string:x4b>");

      break;
    } else if(var_a84bf2f015aa45b6 == 4) {
      iprintlnbold("<dev string:x6b>");
    }

    var_638191ea309f38a0++;
  }

  if(var_638191ea309f38a0 >= 1000) {
    iprintlnbold("<dev string:x9d>");
  }

  customdata = undefined;

  if(var_a84bf2f015aa45b6 == 3) {
    customdata = {
      #var_d68c972c12d669cc: 1
    };
  }

  changestate(var_469a4c6b75d9c6cd, function_412c927b46c623a7(), var_cd7e11dc688992d4, customdata);
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End Boss fighting logic");
}

function private function_3eb62e98e67b7168(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_426e58ed5fef146f, max_time, var_75954ceb198e0261) {
  target_player = undefined;
  var_8aea375fd8690cd3 = max_time;
  var_51628f8644ec32b9 = var_8aea375fd8690cd3 != -1;

  while(!target_player) {
    waitframe();
    potentialtargets = [];
    var_235328cb02ae6960 = [];
    var_abbe13756ecd0b92 = 1;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(player::isreallyalive(player) && !player::isinlaststand(player)) {
        var_abbe13756ecd0b92 = 0;
        var_f307f9184406ea15 = trace::ray_trace_passed(var_469a4c6b75d9c6cd getEye(), player getEye(), [var_469a4c6b75d9c6cd, player]);
        var_82fc813f395da0e9 = distance2dsquared(player.origin, var_469a4c6b75d9c6cd.origin);

        if((var_469a4c6b75d9c6cd cansee(player) || var_f307f9184406ea15) && var_82fc813f395da0e9 <= var_75954ceb198e0261) {
          if(player iswingsuitdeployed() && var_82fc813f395da0e9 < squared(1500)) {
            var_235328cb02ae6960[var_235328cb02ae6960.size] = player;
            continue;
          }

          potentialtargets[potentialtargets.size] = player;
        }
      }
    }

    if(var_426e58ed5fef146f) {
      foreach(otherplayer in level.players) {
        if(var_64bb57aa2d6e8b35.players && arraycontains(var_64bb57aa2d6e8b35.players, otherplayer)) {
          continue;
        }

        if(!player::isreallyalive(otherplayer) || player::isinlaststand(otherplayer)) {
          continue;
        }

        if(distance2dsquared(var_469a4c6b75d9c6cd.origin, otherplayer.origin) < var_75954ceb198e0261) {
          if(withinfov(otherplayer getEye(), otherplayer.angles, var_469a4c6b75d9c6cd getEye(), cos(25))) {
            var_f307f9184406ea15 = trace::ray_trace_passed(var_469a4c6b75d9c6cd getEye(), otherplayer getEye(), [var_469a4c6b75d9c6cd, otherplayer]);

            if(var_469a4c6b75d9c6cd cansee(otherplayer) && var_f307f9184406ea15) {
              var_235328cb02ae6960[var_235328cb02ae6960.size] = otherplayer;
            }
          }
        }
      }
    }

    if(var_51628f8644ec32b9) {
      var_8aea375fd8690cd3 -= level.framedurationseconds;

      iprintln("<dev string:xcf>" + var_8aea375fd8690cd3);
    }

    if(var_235328cb02ae6960.size) {
      target_player = utility::array_random(var_235328cb02ae6960);
    } else if(potentialtargets.size) {
      target_player = utility::array_random(potentialtargets);
    }

    if(var_51628f8644ec32b9 && var_8aea375fd8690cd3 <= 0) {
      break;
    }

    if(target_player || var_abbe13756ecd0b92) {
      break;
    }
  }

  var_469a4c6b75d9c6cd notify(#"target_found", target_player, var_abbe13756ecd0b92);
}

function private chargeshot(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35, var_426e58ed5fef146f) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_a84bf2f015aa45b6 = 0;
  var_469a4c6b75d9c6cd.favoriteenemy = target_player;
  var_469a4c6b75d9c6cd.shootpos = target_player getEye();
  var_1bff30f286863bc8 = 1.5 + 1.5 * var_469a4c6b75d9c6cd.health / var_469a4c6b75d9c6cd.maxhealth;

  if(var_469a4c6b75d9c6cd.var_61448bc4bce6b00e) {
    while(var_469a4c6b75d9c6cd.var_61448bc4bce6b00e) {
      waitframe();
    }

    wait 0.1;
  }

  if(!target_player || !target_player isconnected()) {
    var_a84bf2f015aa45b6 = 4;
  } else {
    var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(1);
    target_player function_4117701bff63f05a();

    while(true) {
      var_1bff30f286863bc8 -= level.framedurationseconds;
      var_469a4c6b75d9c6cd setaimangles(vectortoangles(var_469a4c6b75d9c6cd getmuzzlepos() - target_player getEye()));

      if(var_1bff30f286863bc8 <= 0) {
        break;
      }

      if(var_64bb57aa2d6e8b35.respawning) {
        var_a84bf2f015aa45b6 = 3;
        break;
      }

      players = var_426e58ed5fef146f ? level.players : var_64bb57aa2d6e8b35.players;

      foreach(player in players) {
        var_c3722bfbc8e96eec = 422500;

        if(player.vehicle && distancesquared(player.vehicle.origin, var_469a4c6b75d9c6cd.origin) <= var_c3722bfbc8e96eec) {
          var_a84bf2f015aa45b6 = 2;
          break;
        }

        if(distancesquared(player.origin, var_469a4c6b75d9c6cd.origin) <= var_c3722bfbc8e96eec) {
          var_a84bf2f015aa45b6 = 2;
          break;
        }
      }

      if(var_469a4c6b75d9c6cd.var_640cf49080ccb07e) {
        var_a84bf2f015aa45b6 = 1;
        var_469a4c6b75d9c6cd.var_640cf49080ccb07e = 0;
      }

      if(var_a84bf2f015aa45b6 != 0) {
        break;
      }

      iprintln("<dev string:xed>" + var_1bff30f286863bc8);

      waitframe();

      if(!target_player || !target_player isconnected() || !player::isreallyalive(target_player) || player::isinlaststand(target_player)) {
        var_a84bf2f015aa45b6 = 4;
        break;
      }
    }

    if(target_player && target_player isconnected()) {
      target_player notify(#"remove_outline");
    }

    var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(0);
  }

  return var_a84bf2f015aa45b6;
}

function private function_8b051bbcd7ef3883(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35) {
  var_469a4c6b75d9c6cd.accuracy = 1;
  var_469a4c6b75d9c6cd setaimangles(vectortoangles(var_469a4c6b75d9c6cd getEye() - target_player getEye()));
  var_f307f9184406ea15 = trace::ray_trace_passed(var_469a4c6b75d9c6cd getEye(), target_player getEye(), [var_469a4c6b75d9c6cd, target_player]);

  if(var_469a4c6b75d9c6cd cansee(target_player) && var_f307f9184406ea15) {
    var_469a4c6b75d9c6cd shoot(1, target_player);
    var_469a4c6b75d9c6cd notify(#"hash_9d0a676ebdfd58b4");

    iprintlnbold("<dev string:x109>");

    var_469a4c6b75d9c6cd.accuracy = 1;

    switch (var_64bb57aa2d6e8b35.players.size) {
      case 1:
        var_f093a4b11d98e45a = 0.25;
        var_6972fe32e211091f = 0.5;
        break;
      case 2:
        var_f093a4b11d98e45a = 0.5;
        var_6972fe32e211091f = 1;
        break;
      case 3:
        var_f093a4b11d98e45a = 0.65;
        var_6972fe32e211091f = 1;
        break;
      case 4:
        var_f093a4b11d98e45a = 0.75;
        var_6972fe32e211091f = 1;
        break;
    }

    var_f093a4b11d98e45a = getdvarfloat(@ "hash_326f7ddad422c778", var_f093a4b11d98e45a);
    var_6972fe32e211091f = getdvarfloat(@ "hash_bea099845e6a60c4", var_6972fe32e211091f);

    damage = target_player.armorhealth * var_6972fe32e211091f + target_player.maxhealth * var_f093a4b11d98e45a;

    if(var_469a4c6b75d9c6cd.var_2f2674a099ec8ddf || var_469a4c6b75d9c6cd.var_a70ca2ccef8d069b) {
      iprintlnbold("<dev string:x118>");

      damage = 5;
      var_469a4c6b75d9c6cd.var_2f2674a099ec8ddf = undefined;
    }

    if(!target_player dodamage(damage, var_469a4c6b75d9c6cd.origin, var_469a4c6b75d9c6cd, undefined, "MOD_RIFLE_BULLET", var_469a4c6b75d9c6cd.weapon, undefined, undefined, 65536)) {
      iprintlnbold("<dev string:x125>");
    }
  }

  wait 1;
}

function private function_4117701bff63f05a() {
  self hudoutlineviewmodelenable("snapshotgrenade");

  if(!isDefined(self.markedomnvar)) {
    snapshot::function_c802f1ac50040a2c();
  }

  if(!self.var_d2def215077d3542) {
    self.var_d2def215077d3542 = gettime();
  }

  if(self.var_d2def215077d3542 >= gettime()) {
    if(soundexists("fup_vision_pulse_enemy_detected")) {
      self playsoundtoplayer("fup_vision_pulse_enemy_detected", self);
    }

    self.var_d2def215077d3542 = gettime() + 9000;
  }

  self playsoundtoplayer("sfx_sag_priya_glint", self);
  thread function_bd455ac71bc01659();
}

function private function_bd455ac71bc01659() {
  self endon(#"disconnect");
  utility::waittill_any_timeout(3, "last_stand_enter", "remove_outline");
  self hudoutlineviewmodeldisable();
}

function private function_9ac6a60016374a43(var_469a4c6b75d9c6cd) {
  while(true) {
    var_469a4c6b75d9c6cd waittill(#"pain");
    var_469a4c6b75d9c6cd.var_640cf49080ccb07e = 1;
    var_469a4c6b75d9c6cd function_82d726e652dd6663();
  }
}

function private function_5e91522ecd9babf6(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd.var_e16400de2dc108b7 = var_469a4c6b75d9c6cd.health > var_469a4c6b75d9c6cd.maxhealth ? var_469a4c6b75d9c6cd.maxhealth : var_469a4c6b75d9c6cd.health;
  var_469a4c6b75d9c6cd.var_3baa0b4349cf905a = var_469a4c6b75d9c6cd.armorhealth > var_469a4c6b75d9c6cd.maxarmorhealth ? var_469a4c6b75d9c6cd.maxarmorhealth : var_469a4c6b75d9c6cd.armorhealth;
  var_1b427daee5caa57c = var_469a4c6b75d9c6cd.maxhealth * 0.5;
  var_501efffb050283cd = var_469a4c6b75d9c6cd.maxarmorhealth * 0.5;
  var_469a4c6b75d9c6cd.var_9a88dc5b4af9d622 = 0;

  while(true) {
    var_469a4c6b75d9c6cd waittill(#"damage", amount, attacker, direction_vec, damagelocation, meansofdeath);
    logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Boss damage received, damage received :" + amount);
    adjusteddamage = amount;
    maxamount = 150;

    if(var_469a4c6b75d9c6cd.var_89193d77ed9bf010 || var_469a4c6b75d9c6cd.var_62841ed8b6a4c46a || var_469a4c6b75d9c6cd.magic_bullet_shield) {
      var_469a4c6b75d9c6cd.health += amount;
      continue;
    }

    if(!isPlayer(attacker)) {
      if(!attacker.owner || !isPlayer(attacker.owner)) {
        var_469a4c6b75d9c6cd.health += amount;
        continue;
      }
    }

    if(getdvarint(@ "hash_618530c01101e33c", 150) != 150) {
      maxamount = getdvarint(@ "hash_618530c01101e33c", 150);
    }

    if(amount > maxamount) {
      diff = amount - maxamount;
      var_469a4c6b75d9c6cd.health += diff;
      adjusteddamage = maxamount;
    }

    var_469a4c6b75d9c6cd.var_9a88dc5b4af9d622 += adjusteddamage;
    var_469a4c6b75d9c6cd notify(#"hash_d817c0f560f0793c", adjusteddamage);
    logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Boss damage received, new boss health :" + var_469a4c6b75d9c6cd.health);
    var_a6f490f3298d187f = var_469a4c6b75d9c6cd.var_3baa0b4349cf905a > 0 && var_469a4c6b75d9c6cd.var_3baa0b4349cf905a - var_469a4c6b75d9c6cd.armorhealth >= var_501efffb050283cd;
    var_5e10e6e9f0dcee88 = var_469a4c6b75d9c6cd.health > 0 && var_469a4c6b75d9c6cd.var_e16400de2dc108b7 - var_469a4c6b75d9c6cd.health >= var_1b427daee5caa57c;
    var_5049b21bbef79784 = var_a6f490f3298d187f || var_5e10e6e9f0dcee88;

    if(var_a6f490f3298d187f) {
      var_469a4c6b75d9c6cd.var_3baa0b4349cf905a = var_469a4c6b75d9c6cd.armorhealth;
    } else if(var_5e10e6e9f0dcee88) {
      var_469a4c6b75d9c6cd.var_e16400de2dc108b7 = var_469a4c6b75d9c6cd.health;
    }

    var_227611953a4fa00b = getdvarint(@ "hash_d9c4919b4168f0d", 75);

    if(var_469a4c6b75d9c6cd.var_9a88dc5b4af9d622 >= var_227611953a4fa00b) {
      var_469a4c6b75d9c6cd.var_72a9ce888d691133 = 1;
      var_469a4c6b75d9c6cd.var_9a88dc5b4af9d622 = 0;
    }

    if(var_5049b21bbef79784) {
      logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Boss damage received, moving to next area");
      var_469a4c6b75d9c6cd notify(#"hash_4a2b6c4c03bbc155");
      changestate(var_469a4c6b75d9c6cd, function_4adb3573ba72b8ca(), var_cd7e11dc688992d4, {
        #var_4ed7ffbc932dcd8: 1
      });
      continue;
    }

    if(!var_469a4c6b75d9c6cd.var_f3055f8314397ec0) {
      logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Boss damage received, moving to next location");
      var_8eb81b9b0d917bae = 0.3;

      if(getdvarfloat(@ "hash_f2a14b7c8083416b", 0.3) != 0.3) {
        var_8eb81b9b0d917bae = getdvarfloat(@ "hash_f2a14b7c8083416b", 0.3);
      }

      var_469a4c6b75d9c6cd.var_f3055f8314397ec0 = gettime() + var_8eb81b9b0d917bae * 1000;
      var_469a4c6b75d9c6cd thread function_3efd2635625c97c(var_cd7e11dc688992d4);
    }
  }
}

function private function_3efd2635625c97c(var_cd7e11dc688992d4) {
  self endon(#"death");
  self endon(#"state_change");
  self endon(#"hash_4a2b6c4c03bbc155");

  while(gettime() <= self.var_f3055f8314397ec0) {
    waitframe();
  }

  self.var_f3055f8314397ec0 = undefined;
  changestate(self, function_412c927b46c623a7(), var_cd7e11dc688992d4, {
    #var_4ed7ffbc932dcd8: 1
  });
}

function private function_9fe33b13286d2d89(var_cd7e11dc688992d4) {
  if(self.health <= self.maxhealth * 0.48 && !var_cd7e11dc688992d4 utility::ent_flag("reinforce_wave_2")) {
    var_cd7e11dc688992d4 utility::ent_flag_set("reinforce_wave_2");
    function_cf72e85f14a03cc8(var_cd7e11dc688992d4);
  }

  if(self.health <= self.maxhealth * 0.28 && !var_cd7e11dc688992d4 utility::ent_flag("reinforce_wave_3")) {
    var_cd7e11dc688992d4 utility::ent_flag_set("reinforce_wave_3");
    function_cf72e85f14a03cc8(var_cd7e11dc688992d4);
  }
}

function private function_99c04554eddf68d7(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4) {
  if(var_469a4c6b75d9c6cd.var_72a9ce888d691133) {
    if(!isDefined(var_469a4c6b75d9c6cd.numdrops)) {
      var_469a4c6b75d9c6cd.numdrops = 0;
    }

    spawnoptions = common_item::function_65c7b093a7001815(var_469a4c6b75d9c6cd.origin, var_469a4c6b75d9c6cd.angles);
    item = % "itemspawnentry:ob_sat_item_ammo";
    common_item::function_61c2c0251e742ffd(item, undefined, spawnoptions);

    if(var_469a4c6b75d9c6cd.numdrops % 2 == 0) {
      item = % "hash_35298bd2d2aff71f";
      spawnoptions = common_item::function_65c7b093a7001815(var_469a4c6b75d9c6cd.origin, var_469a4c6b75d9c6cd.angles + (0, randomintrange(50, 100), 0));
      common_item::function_61c2c0251e742ffd(item, undefined, spawnoptions);
    }

    var_469a4c6b75d9c6cd.var_72a9ce888d691133 = 0;
    var_469a4c6b75d9c6cd.numdrops++;
  }
}

function private function_82d726e652dd6663() {
  self endon(#"death");
  self.var_7dd3a16d1da0b418 = 0;
  wait 3;
  self.allowpain = 1;
}

function private function_412c927b46c623a7() {
  return function_5bc27d979f2dbb5e(&function_54b8a5899010fd93, &function_48118096be41cc27, &function_790bc6535457c8dc);
}

function private function_54b8a5899010fd93(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_cd7e11dc688992d4 notify(#"hash_c6d72151e1bb9ed0");
  var_469a4c6b75d9c6cd notify(#"hash_4a2b6c4c03bbc155");
  var_469a4c6b75d9c6cd.var_89193d77ed9bf010 = 1;
  var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(0);
}

function private function_48118096be41cc27(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_cd7e11dc688992d4 notify(#"hash_5bc666f4704dcb89");
}

function private function_790bc6535457c8dc(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start Boss teleport to a new location logic");
  var_469a4c6b75d9c6cd function_c56d96ce96146c58();

  if(var_d0ab2b0578dcd86e.var_4ed7ffbc932dcd8) {
    thread function_e45e05e11ba30330(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4);
  }

  wait 1;
  function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, 1);
  var_469a4c6b75d9c6cd.var_89193d77ed9bf010 = undefined;
  function_99c04554eddf68d7(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  if(var_d0ab2b0578dcd86e && var_d0ab2b0578dcd86e.var_d68c972c12d669cc || var_64bb57aa2d6e8b35.respawning) {
    respawntime = gettime() + 20000;
    playerclose = 0;

    while(gettime() < respawntime && !playerclose) {
      if(isDefined(var_cd7e11dc688992d4.var_dde5404226c05288)) {
        foreach(player in var_64bb57aa2d6e8b35.players) {
          if(distance(player.origin, var_cd7e11dc688992d4.var_dde5404226c05288.origin) < var_cd7e11dc688992d4.var_dde5404226c05288.radius) {
            playerclose = 1;
          }
        }
      }

      waitframe();
    }
  } else {
    var_3e4b734300d5b8aa = getdvarint(@ "hash_6d03c07c4102eedf", 4);
    wait var_3e4b734300d5b8aa;
  }

  if(function_852f0736e869897c(var_cd7e11dc688992d4)) {
    while(function_852f0736e869897c(var_cd7e11dc688992d4)) {
      waitframe();
    }

    var_cb67baaa2eb98b72 = 7;

    var_cb67baaa2eb98b72 = getdvarint(@ "hash_74b177406715ab5e", 7);

    wait var_cb67baaa2eb98b72;
  }

  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  if(var_64bb57aa2d6e8b35.respawning) {
    wait 20;
  }

  var_a1e68c33991c906f = function_2f25458f6c323bbc(var_cd7e11dc688992d4, var_cd7e11dc688992d4.var_88fe9ac3bec1f92e);
  var_3dbb16f97a7a5003 = function_4590e1d8b89b0fdf(var_a1e68c33991c906f.origin, var_469a4c6b75d9c6cd);
  function_a50e0cc6a0549880(var_469a4c6b75d9c6cd, var_3dbb16f97a7a5003, var_a1e68c33991c906f.angles);
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Boss teleported to a new location");
  changestate(var_469a4c6b75d9c6cd, function_a56dc8e5b22b9b39(), var_cd7e11dc688992d4);
  wait randomfloatrange(0.1, 0.5);
  wait 0.5;
  var_469a4c6b75d9c6cd.var_2f2674a099ec8ddf = 1;
  function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, 0);
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End Boss teleport to a new location logic");
}

function function_4590e1d8b89b0fdf(origin, var_469a4c6b75d9c6cd) {
  var_b718a4324486dcc = origin;
  traceresults = trace::ray_trace(var_b718a4324486dcc + (0, 0, 10), var_b718a4324486dcc + (0, 0, -10), var_469a4c6b75d9c6cd);

  if(isDefined(traceresults["position"])) {
    var_b718a4324486dcc = traceresults["position"];
  }

  return var_b718a4324486dcc;
}

function private function_852f0736e869897c(var_cd7e11dc688992d4) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  var_63732560f8f4e27d = 1;

  foreach(player in var_64bb57aa2d6e8b35.players) {
    if(player::isreallyalive(player) && !player::isinlaststand(player)) {
      var_63732560f8f4e27d = 0;
    }
  }

  return var_63732560f8f4e27d;
}

function private function_4adb3573ba72b8ca() {
  return function_5bc27d979f2dbb5e(&function_21fde730a4a6d9a6, &function_3cdef17bce110e10, &function_bedf639bddde3001);
}

function private function_21fde730a4a6d9a6(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_cd7e11dc688992d4 notify(#"hash_125fb82cce5e15d8");
}

function private function_3cdef17bce110e10(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {}

function private function_bedf639bddde3001(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start hologram logic");

  if(var_d0ab2b0578dcd86e.var_4ed7ffbc932dcd8) {
    thread function_e45e05e11ba30330(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4);
  }

  wait 1;
  function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, 1);
  var_a954c9e62ef8fd48 = var_d0ab2b0578dcd86e.var_a954c9e62ef8fd48 ?? var_469a4c6b75d9c6cd.origin;
  var_f1ed306061f50fa2 = var_d0ab2b0578dcd86e.var_f1ed306061f50fa2 ?? var_469a4c6b75d9c6cd.angles;
  [Hologram, success] = var_469a4c6b75d9c6cd function_c13da8053fe65a6d(var_cd7e11dc688992d4, var_a954c9e62ef8fd48, var_f1ed306061f50fa2, var_d0ab2b0578dcd86e.var_60449b0e7a40e25e);
  changestate(var_469a4c6b75d9c6cd, function_e5ae5bca248abee5(), var_cd7e11dc688992d4);
  [[var_cd7e11dc688992d4.var_f0be246ade1f8db8]](Hologram.origin, 150, var_cd7e11dc688992d4);
  var_cd7e11dc688992d4 utility::ent_flag_wait("hologram_scanned");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End hologram logic");
}

function private function_e5ae5bca248abee5() {
  return function_5bc27d979f2dbb5e(&function_d32e4ada1261a74d, &function_a31e2826ff096785, &function_4efa1de3681bf202);
}

function private function_d32e4ada1261a74d(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_f229ec93d9afcea4 = 0;
  var_469a4c6b75d9c6cd notify(#"hash_4a2b6c4c03bbc155");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start Boss teleport to new area enter");

  if(!isDefined(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e)) {
    var_cd7e11dc688992d4.var_88fe9ac3bec1f92e = 0;
  } else {
    var_f229ec93d9afcea4 = var_cd7e11dc688992d4.var_88fe9ac3bec1f92e >= var_cd7e11dc688992d4.var_340fa56540948d3a.size - 1;
    var_cd7e11dc688992d4.var_88fe9ac3bec1f92e = clampint(var_cd7e11dc688992d4.var_88fe9ac3bec1f92e + 1, 0, var_cd7e11dc688992d4.var_340fa56540948d3a.size - 1);
  }

  if(!var_f229ec93d9afcea4) {
    var_cd7e11dc688992d4.var_61ff4ad3d1430136 = arraycopy(var_cd7e11dc688992d4.var_340fa56540948d3a[var_cd7e11dc688992d4.var_88fe9ac3bec1f92e]);

    if(false) {
      var_cd7e11dc688992d4.var_2f54c822a3b2ebcb = [];
    } else {
      foreach(struct in var_cd7e11dc688992d4.var_61ff4ad3d1430136) {
        if(struct.script_noteworthy == "initial_spawn") {
          var_cd7e11dc688992d4.var_783a479378e4f2ea = struct;
          var_cd7e11dc688992d4.var_bee4ca05a8d0937c = struct;
        }
      }

      var_cd7e11dc688992d4.var_426dc020a9612958 = 0;
    }

    var_469a4c6b75d9c6cd.ignoreall = 1;
    var_469a4c6b75d9c6cd.var_2f2674a099ec8ddf = 1;

    if(true) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

      foreach(player in var_64bb57aa2d6e8b35.players) {
        if(player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
          player namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
        }
      }
    }
  } else {
    changestate(var_469a4c6b75d9c6cd, function_412c927b46c623a7(), var_cd7e11dc688992d4);
  }

  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End Boss teleport to new area enter");
}

function private function_a31e2826ff096785(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd.ignoreall = 0;

  if(true) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(!player namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
        player namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("ob_boss_sagittarius_sniper", var_469a4c6b75d9c6cd);
      }
    }
  }
}

function private function_4efa1de3681bf202(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd endon(#"state_change");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start Boss teleport to new area logic");
  function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, 1);
  function_99c04554eddf68d7(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4);
  wait 1;

  if(isDefined(var_cd7e11dc688992d4.var_783a479378e4f2ea)) {
    var_a1e68c33991c906f = var_cd7e11dc688992d4.var_783a479378e4f2ea;
    var_cd7e11dc688992d4.var_783a479378e4f2ea = undefined;
  } else {
    var_a1e68c33991c906f = function_2f25458f6c323bbc(var_cd7e11dc688992d4, var_cd7e11dc688992d4.var_88fe9ac3bec1f92e);
  }

  var_3dbb16f97a7a5003 = function_4590e1d8b89b0fdf(var_a1e68c33991c906f.origin, var_469a4c6b75d9c6cd);
  function_a50e0cc6a0549880(var_469a4c6b75d9c6cd, var_3dbb16f97a7a5003, var_a1e68c33991c906f.angles);
  var_469a4c6b75d9c6cd function_fa32376aaa88a7a2(var_469a4c6b75d9c6cd.origin, 10000);
  function_9358c93954184fef(var_cd7e11dc688992d4);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  [[var_cd7e11dc688992d4.var_e84ec435344e1e1d]](var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_cd7e11dc688992d4);
  function_cfca8e5c66abdb50(var_469a4c6b75d9c6cd, 0);
  wait 0.25;
  changestate(var_469a4c6b75d9c6cd, function_a56dc8e5b22b9b39(), var_cd7e11dc688992d4);
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End Boss teleport to new area logic");
}

function private function_9358c93954184fef(var_cd7e11dc688992d4) {
  var_cd7e11dc688992d4.ent_flag["hologram_scanned"] = undefined;
  var_cd7e11dc688992d4 utility::ent_flag_wait("hologram_scanned");
  wait 3;
}

function private function_ebff478bbb36c0b6() {
  return function_5bc27d979f2dbb5e(&function_95aba27b554159ee, &function_b545863c47a1a3f8, &function_572d10950e564a69);
}

function private function_95aba27b554159ee(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd.var_a70ca2ccef8d069b = 1;
  var_469a4c6b75d9c6cd.var_62841ed8b6a4c46a = 1;
}

function private function_b545863c47a1a3f8(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd.var_62841ed8b6a4c46a = 0;
  var_469a4c6b75d9c6cd.var_a70ca2ccef8d069b = undefined;
  var_469a4c6b75d9c6cd.health = var_469a4c6b75d9c6cd.maxhealth;
  var_469a4c6b75d9c6cd function_9a0c3e295b99df0b(0);
}

function private function_572d10950e564a69(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_d0ab2b0578dcd86e) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd endon(#"state_change");
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start Boss first encounter");
  function_a50e0cc6a0549880(var_469a4c6b75d9c6cd, var_469a4c6b75d9c6cd.origin, var_469a4c6b75d9c6cd.angles);
  childthread function_9987739aa9c89441(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4);
  var_469a4c6b75d9c6cd childthread function_cdc899bd2f7510b8(var_cd7e11dc688992d4);
  var_469a4c6b75d9c6cd childthread function_edce4044f3c53241();
  var_469a4c6b75d9c6cd childthread function_74bbfda48244fe06();
  var_469a4c6b75d9c6cd waittill(#"hash_1466dc16c6fac9d9");
  var_469a4c6b75d9c6cd ai::magic_bullet_shield();
  var_469a4c6b75d9c6cd function_c56d96ce96146c58();
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End Boss first encounter");
  changestate(var_469a4c6b75d9c6cd, function_4adb3573ba72b8ca(), var_cd7e11dc688992d4, {
    #var_60449b0e7a40e25e: 1, #var_f1ed306061f50fa2: var_469a4c6b75d9c6cd.var_35a87fda742ebe1c, #var_a954c9e62ef8fd48: var_469a4c6b75d9c6cd.var_49c678fbef06d966
  });
}

function private function_9987739aa9c89441(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd endon(#"hash_1466dc16c6fac9d9");
  var_469a4c6b75d9c6cd childthread function_9583496b0e43016f();
  var_469a4c6b75d9c6cd function_2ef9eb3349906d00(15000);
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

  while(true) {
    var_d0c8db398d642ebc = 256000000;
    childthread function_3eb62e98e67b7168(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, 0, -1, var_d0c8db398d642ebc);
    var_469a4c6b75d9c6cd waittill(#"target_found", target_player, var_abbe13756ecd0b92);

    if(target_player) {
      var_a84bf2f015aa45b6 = chargeshot(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35, 0);

      if(var_a84bf2f015aa45b6 == 0) {
        function_8b051bbcd7ef3883(var_469a4c6b75d9c6cd, target_player, var_64bb57aa2d6e8b35);
      }

      if(target_player) {
        target_player notify(#"remove_outline");
      }
    }

    waitframe();
  }
}

function private function_cdc899bd2f7510b8(var_cd7e11dc688992d4) {
  self endon(#"hash_1466dc16c6fac9d9");
  self endon(#"death");

  while(true) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(distancesquared(self.origin, player.origin) < squared(2000)) {
        self notify(#"hash_1466dc16c6fac9d9");
        return;
      }
    }

    waitframe();
  }
}

function private function_edce4044f3c53241() {
  self endon(#"hash_1466dc16c6fac9d9");
  self endon(#"death");
  timeout = getdvarint(@ "hash_61392f191cc54790", 60);
  wait 13;
  self.var_a70ca2ccef8d069b = 0;
  wait timeout - 13;
  self notify(#"hash_1466dc16c6fac9d9");
}

function private function_74bbfda48244fe06() {
  self endon(#"hash_1466dc16c6fac9d9");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", amount, attacker);

    if(!isPlayer(attacker) || attacker.owner && !isPlayer(attacker.owner)) {
      continue;
    }

    self notify(#"hash_1466dc16c6fac9d9");
    break;
  }
}

function private function_a50e0cc6a0549880(var_469a4c6b75d9c6cd, origin, angles) {
  var_469a4c6b75d9c6cd.var_f3055f8314397ec0 = undefined;
  var_469a4c6b75d9c6cd notify(#"hash_8badeffa9766b47d");
  var_469a4c6b75d9c6cd motionwarpcancel();
  var_469a4c6b75d9c6cd unlink();
  var_469a4c6b75d9c6cd.anchor.angles = (0, 0, 0);
  var_469a4c6b75d9c6cd.anchor.origin = origin;
  var_469a4c6b75d9c6cd forceteleport(origin, (0, 0, 0), 100000);
  var_469a4c6b75d9c6cd linkTo(var_469a4c6b75d9c6cd.anchor, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_469a4c6b75d9c6cd thread function_fa91de401dfce56c();
}

function private function_fa91de401dfce56c() {
  self endon(#"death");
  self endon(#"hash_8badeffa9766b47d");

  while(true) {
    if(getdvarint(@ "hash_fc36b99843768ae3", 0) > 0) {
      self.anchor utility::draw_ent_axis();
    }

    if(!isDefined(self.favoriteenemy)) {
      waitframe();
      continue;
    }

    desireddir = vectortoangles(self.favoriteenemy getEye() - self getmuzzlepos());
    var_ccd3db96af16979f = getdvarint(@ "hash_f4e89618a6e34e44", 10);
    self.anchor.angles = (0, desireddir[1] + var_ccd3db96af16979f, 0);
    waitframe();
  }
}

function private function_2f25458f6c323bbc(var_cd7e11dc688992d4, var_88fe9ac3bec1f92e) {
  var_a1e68c33991c906f = undefined;
  cos_45 = cos(45);
  var_101e4940d9a22659 = getdvarint(@ "hash_ed88db33fe22774d", 4000);

  if(true) {
    var_399f3038597b1726 = [];
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    while(!isDefined(var_a1e68c33991c906f)) {
      foreach(index, struct in var_cd7e11dc688992d4.var_61ff4ad3d1430136) {
        canuse = 0;
        toofar = 0;
        tooclose = 0;
        var_dcf773053ddf2564 = 0;

        foreach(player in var_64bb57aa2d6e8b35.players) {
          if(!withinfov2d(player.origin, player getplayerangles(), struct.origin, cos_45)) {
            continue;
          }

          if(distancesquared(player.origin, struct.origin) > squared(var_101e4940d9a22659)) {
            continue;
          }

          if(distancesquared(player.origin, struct.origin) < squared(1800)) {
            tooclose = 1;
          }

          if(var_cd7e11dc688992d4.var_bee4ca05a8d0937c && distancesquared(var_cd7e11dc688992d4.var_bee4ca05a8d0937c.origin, struct.origin) < squared(1200)) {
            var_dcf773053ddf2564 = 1;
          }

          if(trace::ray_trace_passed(struct.origin + (0, 0, 60), player getEye(), var_64bb57aa2d6e8b35.players)) {
            canuse = 1;
          }
        }

        if(!toofar && !tooclose && !var_dcf773053ddf2564 && canuse && !arraycontains(var_399f3038597b1726, struct)) {
          var_399f3038597b1726[var_399f3038597b1726.size] = struct;

          if(getdvarint(@ "hash_fc36b99843768ae3", 0) > 0) {
            sphere(struct.origin, 16, undefined, undefined, 300);
          }
        }

        if(var_399f3038597b1726.size >= 5) {
          break;
        }

        if(index % 5 == 0) {
          wait 0.05;
        }
      }

      if(var_399f3038597b1726.size) {
        var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

        if(var_64bb57aa2d6e8b35.players.size == 1) {
          structs = utility::get_array_of_closest(var_64bb57aa2d6e8b35.players[0].origin, var_399f3038597b1726, undefined, 2);
          var_a1e68c33991c906f = utility::array_random(structs);
        } else {
          var_a1e68c33991c906f = utility::array_random(var_399f3038597b1726);
        }

        var_cd7e11dc688992d4.var_bee4ca05a8d0937c = var_a1e68c33991c906f;

        if(getdvarint(@ "hash_fc36b99843768ae3", 0) > 0) {
          sphere(var_a1e68c33991c906f.origin, 16, (0, 1, 0), undefined, 300);
        }

        return var_a1e68c33991c906f;
      }

      wait 0.05;
    }
  } else if(false) {
    var_a1e68c33991c906f = utility::array_random(var_cd7e11dc688992d4.var_61ff4ad3d1430136);
    var_cd7e11dc688992d4.var_61ff4ad3d1430136 = arrayremove(var_cd7e11dc688992d4.var_61ff4ad3d1430136, var_a1e68c33991c906f);

    if(var_cd7e11dc688992d4.var_bee4ca05a8d0937c) {
      var_cd7e11dc688992d4.var_61ff4ad3d1430136[var_cd7e11dc688992d4.var_61ff4ad3d1430136.size] = var_cd7e11dc688992d4.var_bee4ca05a8d0937c;
      var_cd7e11dc688992d4.var_bee4ca05a8d0937c = undefined;
    }

    var_fbb4a6bb9713b262 = var_cd7e11dc688992d4.var_61ff4ad3d1430136.size <= 0;

    if(!var_fbb4a6bb9713b262) {
      var_cd7e11dc688992d4.var_2f54c822a3b2ebcb[var_cd7e11dc688992d4.var_2f54c822a3b2ebcb.size] = var_a1e68c33991c906f;
    } else {
      var_cd7e11dc688992d4.var_bee4ca05a8d0937c = var_a1e68c33991c906f;
    }

    if(var_fbb4a6bb9713b262) {
      var_cd7e11dc688992d4.var_61ff4ad3d1430136 = var_cd7e11dc688992d4.var_2f54c822a3b2ebcb;
      var_cd7e11dc688992d4.var_2f54c822a3b2ebcb = [];
    }
  } else {
    var_a1e68c33991c906f = var_cd7e11dc688992d4.var_61ff4ad3d1430136[var_cd7e11dc688992d4.var_426dc020a9612958];
    var_cd7e11dc688992d4.var_426dc020a9612958 = (var_cd7e11dc688992d4.var_426dc020a9612958 + 1) % var_cd7e11dc688992d4.var_61ff4ad3d1430136.size;
  }

  return var_a1e68c33991c906f;
}

function private function_9583496b0e43016f() {
  if(!isDefined(self.var_216497b1ab46d9d4)) {
    self.var_216497b1ab46d9d4 = 0.93;
  }

  while(isalive(self) && isDefined(self.var_dbb90860cdf0a03f)) {
    if(!isDefined(self.favoriteenemy)) {
      self.var_dbb90860cdf0a03f laseroff();
      self.var_dbb90860cdf0a03f laserforceoff();
      muzzlepos = self getmuzzlepos();
      self.var_dbb90860cdf0a03f.origin = muzzlepos;
      self.var_dbb90860cdf0a03f.angles = self getmuzzleangle();

      while(!isDefined(self.favoriteenemy)) {
        muzzlepos = self getmuzzlepos();
        self.var_dbb90860cdf0a03f.origin = muzzlepos;
        self.var_dbb90860cdf0a03f.angles = self getmuzzleangle();
        waitframe();
      }
    }

    self.var_dbb90860cdf0a03f dontinterpolate();
    muzzlepos = self getmuzzlepos();
    self.var_dbb90860cdf0a03f.origin = muzzlepos + (0, 0, -4);
    desireddir = vectorNormalize(self.favoriteenemy getEye() - muzzlepos);
    muzzledir = self getmuzzledir();
    desireddir = vectorNormalize((desireddir[0], desireddir[1], 0));
    muzzledir = vectorNormalize((muzzledir[0], muzzledir[1], 0));
    dot = vectordot(desireddir, muzzledir);

    if(dot < self.var_216497b1ab46d9d4) {
      self.var_dbb90860cdf0a03f.angles = self getmuzzleangle();
    } else {
      self.var_dbb90860cdf0a03f.angles = vectortoangles(self.favoriteenemy getEye() - self.var_dbb90860cdf0a03f.origin);
    }

    waitframe();
  }
}

function function_c13da8053fe65a6d(var_cd7e11dc688992d4, var_e3baacf0ced343e1, var_faf1d8d4ae16c5ef, var_60449b0e7a40e25e = 0) {
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Start deploying hologram");
  var_275ebad8a25552b6 = magicgrenademanual("sat_combat_hologram_ob", var_e3baacf0ced343e1 + (0, 0, 15), (0, 0, -10));
  msg = var_275ebad8a25552b6 utility::waittill_any_timeout(5, "missile_stuck");
  var_275ebad8a25552b6.angles = (var_275ebad8a25552b6.angles[0], var_faf1d8d4ae16c5ef[1] + 90, var_275ebad8a25552b6.angles[2]);
  var_275ebad8a25552b6 setModel("projectile_sat_combat_hologram");
  var_275ebad8a25552b6 setscriptablepartstate(#"active", #"active", 0);
  var_275ebad8a25552b6.owner = self;
  var_275ebad8a25552b6.grenadeowner = self;
  var_275ebad8a25552b6.team = self.team;
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Deploying hologram at pos :" + var_275ebad8a25552b6.origin + ", angles :" + var_275ebad8a25552b6.angles);
  var_b5c434487e9405fa = 0;
  var_275ebad8a25552b6 combat_hologram::function_28bf72d5a6dace11(var_faf1d8d4ae16c5ef, 0, %"sat_ind_pl_violet_proto_skin", "sat_cin_sag_priya_hologram_idle", "sat_cin_sag_priya_hologram_idle", self.weapon, 12, var_b5c434487e9405fa);
  var_275ebad8a25552b6 thread combat_hologram::function_de660d0273d87c86(var_275ebad8a25552b6.owner, var_b5c434487e9405fa);
  decoy = var_275ebad8a25552b6.decoy;

  if(var_60449b0e7a40e25e) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
    function_17ee39e3953c3bc3(decoy, var_64bb57aa2d6e8b35.players);
    function_17ee39e3953c3bc3(var_275ebad8a25552b6, var_64bb57aa2d6e8b35.players);
    function_17ee39e3953c3bc3(decoy.weaponent, var_64bb57aa2d6e8b35.players);
    function_17ee39e3953c3bc3(decoy.var_78e27236c1491e1f, var_64bb57aa2d6e8b35.players);
  }

  var_cd7e11dc688992d4 notify(#"hash_43d681b55f223ff7", var_275ebad8a25552b6.origin);
  thread function_7ed3bb8a056fe13e(var_275ebad8a25552b6, var_cd7e11dc688992d4);
  thread function_c1ba75bb3a338e7f(var_275ebad8a25552b6);
  var_cd7e11dc688992d4.decoy = decoy;
  logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - End deploying hologram");
  return [var_275ebad8a25552b6, msg != "timeout"];
}

function private function_7ed3bb8a056fe13e(var_275ebad8a25552b6, var_cd7e11dc688992d4) {
  var_275ebad8a25552b6 endon(#"death");
  var_cd7e11dc688992d4 utility::ent_flag_wait("echo_unit_spotted");
  useent = spawn("script_model", var_275ebad8a25552b6.origin + (0, 0, 60));
  useent makeusable();
  useent setCursorHint("HINT_NOICON");
  useent setHintString(&"sat_ob_activities/pisces_scan");
  useent setuseholdduration("duration_none");
  useent sethintonobstruction("show");
  useent setusefov(100);
  useent setuserange(100);
  useent sethintdisplayrange(100);
  function_c158f5286841367f(useent, var_cd7e11dc688992d4);
  var_cd7e11dc688992d4 utility::ent_flag_set("hologram_dropped");

  while(true) {
    useent waittill(#"trigger", player);
    function_969394bb6b968c9(useent, var_cd7e11dc688992d4);
    var_fab006cdb4f6e516 = namespace_31d08dfe4cd950ba::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, undefined, 1, 1, 1, -1, "ClinkInteractions");

    if(var_fab006cdb4f6e516) {
      logstring("[SAG_BOSS_FIGHT] - Squad " + var_cd7e11dc688992d4.sessionsquadid + " - Hologram Interaction completed");
      var_cd7e11dc688992d4 utility::ent_flag_set("hologram_scanned");
      var_cd7e11dc688992d4 utility::ent_flag_clear("hologram_dropped");
      useent delete();
      var_275ebad8a25552b6 thread combat_hologram::function_a1760bfbab69a563(undefined, 1);
      var_cd7e11dc688992d4.decoy = undefined;
      return;
    }

    wait 0.5;
    function_c158f5286841367f(useent, var_cd7e11dc688992d4);
  }
}

function private function_c1ba75bb3a338e7f(var_275ebad8a25552b6) {
  var_275ebad8a25552b6 endon(#"death");
  var_275ebad8a25552b6.decoy setCanDamage(1);
  var_275ebad8a25552b6.decoy.health = 10000;

  while(true) {
    var_275ebad8a25552b6.decoy utility::waittill_any_timeout(randomfloatrange(2, 3), "damage");
    var_275ebad8a25552b6.decoy.var_78e27236c1491e1f setscriptablepartstate(#"hitreact_fx", #"enemy_triggered", 0);
    var_275ebad8a25552b6.decoy.health = 10000;
  }
}

function private function_c158f5286841367f(ent, var_cd7e11dc688992d4) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  ent disableplayeruseforallplayers();

  foreach(player in var_64bb57aa2d6e8b35.players) {
    ent enableplayeruse(player);
  }
}

function private function_969394bb6b968c9(ent, var_cd7e11dc688992d4) {
  ent disableplayeruseforallplayers();
}

function private function_cf72e85f14a03cc8(var_cd7e11dc688992d4) {
  if(!var_cd7e11dc688992d4.var_95d90d1abbcacd47) {
    var_cd7e11dc688992d4.var_95d90d1abbcacd47 = 0;
  }

  if(!level.var_de21a4f8a9ede214[var_cd7e11dc688992d4.var_ee4dff6c24f787f8][var_cd7e11dc688992d4.var_95d90d1abbcacd47]) {
    return;
  }

  var_e4a8080d8d9d0c6b = level.var_de21a4f8a9ede214[var_cd7e11dc688992d4.var_ee4dff6c24f787f8][var_cd7e11dc688992d4.var_95d90d1abbcacd47];
  requestid = ai_spawn_director::function_80502e55e6a8229a(var_e4a8080d8d9d0c6b);

  if(isDefined(requestid)) {
    function_ef57f478f96b050c(requestid, 1);
    var_cd7e11dc688992d4.var_95d90d1abbcacd47++;
  }
}

function private function_36df4fbdb86bce5b() {
  level.var_de21a4f8a9ede214 = [];
  level.var_de21a4f8a9ede214[0] = [];
  level.var_de21a4f8a9ede214[1] = [];
  level.var_de21a4f8a9ede214[2] = [];
  level.var_de21a4f8a9ede214[0][0] = "sat_ob_sag_path_1_priya_vtol_1";
  level.var_de21a4f8a9ede214[0][1] = "sat_ob_sag_path_1_priya_vtol_2";
  level.var_de21a4f8a9ede214[0][2] = "sat_ob_sag_path_1_priya_vtol_3";
  level.var_de21a4f8a9ede214[1][0] = "sat_ob_sag_path_2_priya_vtol_1";
  level.var_de21a4f8a9ede214[1][1] = "sat_ob_sag_path_2_priya_vtol_2";
  level.var_de21a4f8a9ede214[1][2] = "sat_ob_sag_path_2_priya_vtol_3";
  level.var_de21a4f8a9ede214[2][0] = "sat_ob_sag_path_3_priya_vtol_1";
  level.var_de21a4f8a9ede214[2][1] = "sat_ob_sag_path_3_priya_vtol_2";
  level.var_de21a4f8a9ede214[2][2] = "sat_ob_sag_path_3_priya_vtol_3";
}

function private function_a44a747b0ec5ec1c(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd) {
  self notify(#"hash_6b3942c37d4c9e99");
  self endon(#"hash_6b3942c37d4c9e99");

  if(true) {
    var_469a4c6b75d9c6cd endon(#"death");
    self endon(#"disconnect");

    while(true) {
      self waittill(#"spawned");
      wait 1;

      if(namespace_83b3fe93c7a4b9b4::function_44d523f97fcaa324()) {
        namespace_83b3fe93c7a4b9b4::function_4aa93fe15c8cfb69();
        namespace_83b3fe93c7a4b9b4::function_b0e23ac80da814d8("ob_boss_sagittarius_sniper", var_469a4c6b75d9c6cd);
      }
    }
  }
}

function private function_c56d96ce96146c58() {
  playFX(level._effect["sat_cradle_death"], self.origin);
}

function private function_e45e05e11ba30330(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4) {
  if(!var_469a4c6b75d9c6cd.var_12f9b62539b70a3a) {
    var_469a4c6b75d9c6cd.var_12f9b62539b70a3a = 0;
    var_469a4c6b75d9c6cd.var_1ec7233c98ee4da5 = 0;
  }

  var_469a4c6b75d9c6cd.var_12f9b62539b70a3a++;
  var_468558294e085238 = getdvarint(@ "hash_2271807aa2cb548d", 1);
  var_ad74ec9ccf80e37a = getdvarint(@ "hash_224e6a7aa2a4dc73", 3);
  var_96b3ed3398c47344 = getdvarint(@ "hash_c71a79edb0863dd8", 30);
  var_5231a2c77cc8b4eb = 0;

  if(var_469a4c6b75d9c6cd.var_12f9b62539b70a3a >= var_468558294e085238) {
    if(randomint(100) > var_96b3ed3398c47344 || var_469a4c6b75d9c6cd.var_12f9b62539b70a3a >= var_ad74ec9ccf80e37a) {
      var_5231a2c77cc8b4eb = 1;
    }
  }

  if(isDefined(level.var_777b5ed7edd75e81)) {
    function_c6b02655798b70fa(var_cd7e11dc688992d4);
    level.var_777b5ed7edd75e81 = undefined;
    var_5231a2c77cc8b4eb = 0;
  }

  var_889cd022ed1c6e75 = var_469a4c6b75d9c6cd.health / var_469a4c6b75d9c6cd.maxhealth;
  Wave = [];

  if(var_889cd022ed1c6e75 <= 0.1) {
    Wave = ["long", "lmg"];
  } else if(var_889cd022ed1c6e75 <= 0.2) {
    Wave = ["long", "rpg"];
  } else if(var_889cd022ed1c6e75 <= 0.35) {
    Wave = ["lmg"];
  } else if(var_889cd022ed1c6e75 <= 0.5) {
    Wave = ["rpg"];
  } else if(var_889cd022ed1c6e75 <= 0.65) {
    Wave = ["long"];
  } else {
    var_5231a2c77cc8b4eb = 0;
  }

  if(var_5231a2c77cc8b4eb) {
    foreach(type in Wave) {
      requestid = ai_spawn_director::spawn_request("ai_encounter:sat_ob_sag_priya_cradle_" + type, var_469a4c6b75d9c6cd.origin, 128, 1, 1);
      ai_spawn_director::function_71b3c575c1426546(requestid, &function_e9c8af8538a1a182, var_cd7e11dc688992d4);
    }

    var_469a4c6b75d9c6cd.var_12f9b62539b70a3a = 0;
    var_469a4c6b75d9c6cd.var_1ec7233c98ee4da5++;
    var_cd7e11dc688992d4 notify(#"hash_d4fba3b9f235547a");
  }
}

function private function_c6b02655798b70fa(var_cd7e11dc688992d4) {
  foreach(Wave in level.var_777b5ed7edd75e81) {
    iprintlnbold(Wave);
    requestid = ai_spawn_director::spawn_request("ai_encounter:sat_ob_sag_priya_cradle_" + Wave, self.origin, 128, 1, 1);
    ai_spawn_director::function_71b3c575c1426546(requestid, &function_e9c8af8538a1a182, var_cd7e11dc688992d4);
  }
}

function private function_9a0c3e295b99df0b(state) {
  if(state) {
    if(self.var_33a076b5f41d32c8) {
      return;
    }

    if(self.var_dbb90860cdf0a03f) {
      self.var_dbb90860cdf0a03f laseron();
      self.var_dbb90860cdf0a03f laserforceon();
    }

    playFXOnTag(level._effect["sag_boss_sniper_glint"], self, "tag_eye");
    self.var_33a076b5f41d32c8 = 1;
    return;
  }

  if(!self.var_33a076b5f41d32c8) {
    return;
  }

  if(self.var_dbb90860cdf0a03f) {
    self.var_dbb90860cdf0a03f laseroff();
    self.var_dbb90860cdf0a03f laserforceoff();
  }

  stopFXOnTag(level._effect["sag_boss_sniper_glint"], self, "tag_eye");
  self.var_33a076b5f41d32c8 = 0;
}

function private function_e9c8af8538a1a182(requestid, var_cd7e11dc688992d4, agent, var_1e29e18b1e9a4ba0) {
  thread function_d5ee4406e8bab537(agent, var_cd7e11dc688992d4);
}

function private function_d5ee4406e8bab537(agent, var_cd7e11dc688992d4) {
  agent endon(#"death");

  if(isagent(agent)) {
    wait 0.1;

    while(agent.vehicle) {
      waitframe();
    }

    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    while(!isDefined(var_64bb57aa2d6e8b35.players)) {
      var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
      wait 0.1;
    }

    closest_player = function_47c86977a18df38b(var_64bb57aa2d6e8b35.players, agent.origin);
    agent getenemyinfo(closest_player);
    agent forcethreatupdate();
    agent function_fa32376aaa88a7a2(agent.origin, 10000);

    if(agent.agent_type && issubstr(agent.agent_type, "rusher")) {
      agent thread function_9774345ccde06a18(var_cd7e11dc688992d4, agent.origin);
      return;
    }

    agent enabletraversals(0);
    agent.goalradius = 1024;
    agent.goalheight = 100;
  }
}

function private function_9774345ccde06a18(var_cd7e11dc688992d4, og_origin) {
  self endon(#"death");
  volume = self getgoalvolume();

  while(true) {
    var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);

    if(!isDefined(var_64bb57aa2d6e8b35.players)) {
      self cleargoalentity();
      self setgoalvolume(volume);
      wait 1;
      continue;
    }

    closest_player = function_cbe26fa436f0eb74(var_cd7e11dc688992d4, self.origin);

    if(isDefined(volume)) {
      og_origin = volume.origin;
    }

    if(isDefined(closest_player) && distance2dsquared(closest_player.origin, og_origin) < squared(4000)) {
      self.ignoreall = 0;
      self.goalradius = 128;
      self setgoalentity(closest_player);
      wait 3;
      continue;
    } else {
      self.ignoreall = 1;
      self cleargoalentity();
      self setgoalpos(og_origin);
      self.goalradius = 2048;
    }

    wait 3;
  }
}

function private function_cbe26fa436f0eb74(var_cd7e11dc688992d4, pos) {
  var_64bb57aa2d6e8b35 = teams::getsquaddata(var_cd7e11dc688992d4.team, var_cd7e11dc688992d4.sessionsquadid);
  var_4b1ea513aa7222a6 = [];

  foreach(member in var_64bb57aa2d6e8b35.players) {
    if(!player::isreallyalive(member) || player::isinlaststand(member)) {
      continue;
    }

    var_4b1ea513aa7222a6[var_4b1ea513aa7222a6.size] = member;
  }

  if(var_4b1ea513aa7222a6.size) {
    return function_47c86977a18df38b(var_4b1ea513aa7222a6, pos);
  }
}

function private function_17ee39e3953c3bc3(ent, players) {
  ent hide();

  foreach(player in players) {
    ent showtoplayer(player);
  }
}