/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34f07e700cc942a5.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_7af4b8f37e520205;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\damagefeedback;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\matchdata;

#namespace killdrop;

function autoexec main() {
  level callback::add(#"hash_d1a92de471252a4c", &init);

  if(getdvarint(@ "hash_e181200a2f13ca1c", 0)) {
    level callback::add(#"hash_35e8c753e3a178cc", &function_e927db442d59ccb);
  }
}

function init(params) {
  iszm = utility::iszm();

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_c5ce315e6202408d"])) {
    self[[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_c5ce315e6202408d"]]](params);
  } else if(iszm) {
    level callback::add("on_zombie_ai_killed", &onplayerdeath);
  } else {
    level callback::add(#"player_death", &onplayerdeath);
  }

  var_b77196d7f4482771 = level.gametypebundle.var_e2c9cea2fba0bb9f;

  if(!var_b77196d7f4482771) {
    return;
  }

  var_ebe17497781d41a1 = function_924b79a57af177d6();
  var_2c0a656dc113b5c = function_e8f076684742eadf();

  if(!iszm && getdvarint(@ "hash_42792771f38f9a84", 0) || iszm && getdvarint(@ "hash_746a08d1d33d7aa4", 0) || getdvarint(@ "hash_e181200a2f13ca1c", 0)) {
    function_cf89378d072ff892(var_b77196d7f4482771, var_ebe17497781d41a1, var_2c0a656dc113b5c, getdvarint(@ "hash_bf7bd8dc1bea2332", 0));
  }

  if(!isDefined(level.var_c0085c8f54739e73)) {
    level.var_c0085c8f54739e73 = &function_503fb808627040c8;
  }

  level.var_70237f9b8c8ecc5d = &function_1f2b9af3c18c5f1b;

  if(!isDefined(level.var_fc0b690d3a12b77b)) {
    level.var_fc0b690d3a12b77b = [];
  }

  scriptable::scriptable_adddamagedcallback(&function_d4c5711682338df4);

  level thread function_1ce0018dd49b2050();
}

function function_cf89378d072ff892(bundlexhash, var_ebe17497781d41a1, var_2c0a656dc113b5c, var_4830ebfcbafaca03 = 0) {
  var_e2c9cea2fba0bb9f = getscriptbundle(bundlexhash);

  if(var_e2c9cea2fba0bb9f) {
    var_a343ce1c83a4039 = [];
    var_6326f4006972c983 = 0;

    foreach(var_fbee5755406a48fd in var_e2c9cea2fba0bb9f.var_a343ce1c83a4039) {
      if(var_4830ebfcbafaca03 == var_fbee5755406a48fd.poolindex) {
        if(var_fbee5755406a48fd.loopingfx) {
          level._effect[var_fbee5755406a48fd.loopingfx] = loadfxasset(var_fbee5755406a48fd.loopingfx);
        }

        if(var_fbee5755406a48fd.pickupfx) {
          level._effect[var_fbee5755406a48fd.pickupfx] = loadfxasset(var_fbee5755406a48fd.pickupfx);
        }

        if(var_fbee5755406a48fd.var_290f63203132da33) {
          level._effect[var_fbee5755406a48fd.var_290f63203132da33] = loadfxasset(var_fbee5755406a48fd.var_290f63203132da33);
        }

        if(var_fbee5755406a48fd.omnvarstringref) {
          thread function_e8b770144a9de60(var_fbee5755406a48fd.omnvarstringref);
        }

        var_bd83104511774938 = var_fbee5755406a48fd.var_211ec60954c114d5 ?? 0.3;
        dropamount = var_fbee5755406a48fd.dropamount ?? 1;

        if(var_fbee5755406a48fd.stringref && var_fbee5755406a48fd.stringref != "") {
          if(var_ebe17497781d41a1 && isnumber(var_ebe17497781d41a1[var_fbee5755406a48fd.stringref])) {
            var_bd83104511774938 = var_ebe17497781d41a1[var_fbee5755406a48fd.stringref];
          }

          if(var_2c0a656dc113b5c && isnumber(var_2c0a656dc113b5c[var_fbee5755406a48fd.stringref])) {
            dropamount = var_2c0a656dc113b5c[var_fbee5755406a48fd.stringref];
          }
        }

        var_fbee5755406a48fd.var_10d453f641168dd6 = var_bd83104511774938;
        var_fbee5755406a48fd.dropamount = dropamount;
        var_6326f4006972c983 += var_fbee5755406a48fd.var_10d453f641168dd6;
        var_a343ce1c83a4039[var_a343ce1c83a4039.size] = var_fbee5755406a48fd;
      }
    }

    level.var_562b9cb9017884c[bundlexhash] = {};
    level.var_562b9cb9017884c[bundlexhash].var_6fd1f71cf3303726 = var_a343ce1c83a4039;
    level.var_562b9cb9017884c[bundlexhash].var_9d3459eaaf0322c = var_6326f4006972c983;
    level.var_562b9cb9017884c[bundlexhash].bundle = var_e2c9cea2fba0bb9f;
  }

  if(getdvarint(@ "hash_e181200a2f13ca1c", 0) && var_e2c9cea2fba0bb9f.var_a860d936e9d88401) {
    level.var_82cd122cae474e6e = spawnStruct();

    if(var_e2c9cea2fba0bb9f.var_27cd95bc7b5fa220) {
      level._effect[var_e2c9cea2fba0bb9f.var_27cd95bc7b5fa220] = loadfxasset(var_e2c9cea2fba0bb9f.var_27cd95bc7b5fa220);
    }

    if(var_e2c9cea2fba0bb9f.var_14e30c2102545556) {
      level._effect[var_e2c9cea2fba0bb9f.var_14e30c2102545556] = loadfxasset(var_e2c9cea2fba0bb9f.var_14e30c2102545556);
    }

    if(var_e2c9cea2fba0bb9f.var_93f364ce102a7e7d) {
      level._effect[var_e2c9cea2fba0bb9f.var_93f364ce102a7e7d] = loadfxasset(var_e2c9cea2fba0bb9f.var_93f364ce102a7e7d);
    }

    if(var_e2c9cea2fba0bb9f.var_5a59e1e01efa7f63) {
      level._effect[var_e2c9cea2fba0bb9f.var_5a59e1e01efa7f63] = loadfxasset(var_e2c9cea2fba0bb9f.var_5a59e1e01efa7f63);
    }

    level thread function_d44b1ec8ad2b6cf6(var_e2c9cea2fba0bb9f, level.var_562b9cb9017884c[bundlexhash]);
  }

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_80c31d3f012c074d"])) {
    self[[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_80c31d3f012c074d"]]](bundlexhash, var_ebe17497781d41a1, var_2c0a656dc113b5c, var_4830ebfcbafaca03);
  }

  return level.var_562b9cb9017884c[bundlexhash];
}

function private function_d44b1ec8ad2b6cf6(var_e2c9cea2fba0bb9f, var_b6c5b49b8adb4c73) {
  level endon(#"game_ended");
  level endon(#"hash_9e9305ab60b2630a");
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(isbrgamemode()) {
    flags::gameflagwait("prematch_fade_done");
  }

  delaytime = getdvarfloat(@ "hash_df29f374b6a51877", var_e2c9cea2fba0bb9f.var_157d33226e3e18c7 ?? 3);
  wait delaytime;

  while(true) {
    pos = function_beeedb50dca707f9();

    if(pos) {
      Pinata = function_18da09feac4d1bc8(pos, var_e2c9cea2fba0bb9f, var_b6c5b49b8adb4c73);

      if(Pinata) {
        Pinata waittill(#"hash_6a4d5b2b6c8b4084");
      }
    }

    delaytime = getdvarfloat(@ "hash_b81543f82c3482eb", var_e2c9cea2fba0bb9f.var_8f140ca1f8ef7d81 ?? 3);
    wait delaytime;
  }
}

function onplayerdeath(params) {
  deathdata = {};

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_d7b8612d694609a5"])) {
    deathdata.attackers = [[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_d7b8612d694609a5"]]](self);
  } else {
    deathdata.attackers = self.attackers ?? [self.attacker ?? params.eattacker];
  }

  foreach(var_b6c5b49b8adb4c73 in level.var_562b9cb9017884c) {
    if(var_b6c5b49b8adb4c73.bundle.var_d990ab661feeae0e) {
      continue;
    }

    if(var_b6c5b49b8adb4c73.bundle.var_eda4cbca9d6fb236) {
      if(function_a46f0728fb0c3bec(undefined, self, var_b6c5b49b8adb4c73)) {
        function_503fb808627040c8(undefined, 1, undefined, undefined, var_b6c5b49b8adb4c73, deathdata);
      }

      continue;
    }

    if(var_b6c5b49b8adb4c73.bundle.var_e7354cba92a76f5c) {
      function_b2c2a7af14e6cc05([self.attacker ?? params.eattacker], var_b6c5b49b8adb4c73, deathdata);
      continue;
    }

    function_b2c2a7af14e6cc05(deathdata.attackers, var_b6c5b49b8adb4c73, deathdata);
  }
}

function function_f2801b21f06fa312(var_f31cce14fa791068, isglobal, position, var_ef6776695c535c6c, var_b6c5b49b8adb4c73) {
  return function_503fb808627040c8(var_f31cce14fa791068, isglobal, position, var_ef6776695c535c6c, var_b6c5b49b8adb4c73, undefined);
}

function private function_b2c2a7af14e6cc05(attackers, var_b6c5b49b8adb4c73, deathdata) {
  foreach(attacker in attackers) {
    if(function_3b62431b2163af22(attacker, self, var_b6c5b49b8adb4c73)) {
      function_503fb808627040c8(attacker, undefined, undefined, undefined, var_b6c5b49b8adb4c73, deathdata);
    }
  }
}

function function_6485fcae007b7ef7(aestringref) {
  for(var_db81fbe24fb2471 = 0; var_db81fbe24fb2471 < 5; var_db81fbe24fb2471++) {
    if(self getplayerdata("common", "inGameSeasonalEventData", "completedKillDropEventAERefs", var_db81fbe24fb2471) == aestringref) {
      return true;
    }
  }

  return false;
}

function private function_3d64ebd68be191a9(var_4fb83c095092e59) {
  return var_4fb83c095092e59.aestringref && function_6485fcae007b7ef7(var_4fb83c095092e59.aestringref);
}

function function_503fb808627040c8(attacker, isglobal, positionoverride, hasnotimeout, var_b6c5b49b8adb4c73, deathdata) {
  if(var_b6c5b49b8adb4c73.var_ca3dab906efde673) {
    var_4fb83c095092e59 = self[[var_b6c5b49b8adb4c73.var_ca3dab906efde673]](var_b6c5b49b8adb4c73, attacker, self);
  } else {
    var_4fb83c095092e59 = function_b1be33eda6fb0508(var_b6c5b49b8adb4c73);
  }

  if(!var_4fb83c095092e59) {
    return;
  }

  if(attacker) {
    var_4f8445da3c85dd73 = attacker function_3d64ebd68be191a9(var_4fb83c095092e59);

    if(var_4f8445da3c85dd73) {
      return;
    }
  }

  position = function_6e1225beb0e93228(positionoverride, undefined, attacker, var_b6c5b49b8adb4c73.bundle.var_9b527d42344cfc0f, var_b6c5b49b8adb4c73.bundle.var_bd74ec870c1523e7 ?? 25, var_b6c5b49b8adb4c73.bundle.var_a84f8833c6efd159 ?? 50);

  if(!position) {
    return;
  }

  if(!isglobal && attacker) {
    if(!isDefined(attacker.var_9c6d089d17c19f7f)) {
      attacker.var_9c6d089d17c19f7f = {};
    }

    if(!isDefined(attacker.var_9c6d089d17c19f7f.var_fac81067ed0da33b)) {
      attacker.var_9c6d089d17c19f7f.var_fac81067ed0da33b = 0;
    }

    attacker.var_9c6d089d17c19f7f.var_fac81067ed0da33b++;
  }

  if(var_4fb83c095092e59.useitemspawnentry) {
    return function_ad86d226ec88ca07(attacker, isglobal, var_4fb83c095092e59, var_b6c5b49b8adb4c73, deathdata);
  }

  return function_76963ae65781d153(attacker, isglobal, position, var_4fb83c095092e59, hasnotimeout, var_b6c5b49b8adb4c73, deathdata);
}

function private function_ad86d226ec88ca07(attacker, isglobal, var_4fb83c095092e59, var_b6c5b49b8adb4c73, deathdata) {
  if(isbot(attacker)) {
    return;
  }

  if(!function_2c09fa2e38e1fc1d(var_4fb83c095092e59.dropamount)) {
    assertmsg("<dev string:x24>");
    return;
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(self);
  item = common_item::function_61c2c0251e742ffd(var_4fb83c095092e59.item, var_4fb83c095092e59.dropamount, spawnoptions);

  if(!isDefined(item)) {
    return;
  }

  item.var_4fb83c095092e59 = var_4fb83c095092e59;
  item.var_b6c5b49b8adb4c73 = var_b6c5b49b8adb4c73;
  item.var_281d6d35ad272fb8 = var_4fb83c095092e59.var_290f63203132da33;
  item.expiresoundalias = var_4fb83c095092e59.expiresoundalias;
  item.var_4759a7ab5741f85f = var_4fb83c095092e59.pickupfx;
  item.aestringref = var_4fb83c095092e59.aestringref;
  item.omnvarstringref = var_4fb83c095092e59.omnvarstringref;
  item.stringref = var_4fb83c095092e59.stringref;
  item.dropamount = var_4fb83c095092e59.dropamount;
  item.lifetimesec = var_4fb83c095092e59.lifetimesec;
  item.attacker = attacker;
  item.victim = self;
  item thread function_c3b770691f1a9620();

  if(!isglobal) {
    item function_7653c765b6c7b815();
    item enablescriptableplayeruse(attacker);
    item function_f2033e35d5f803c0(attacker);
  } else if(!var_b6c5b49b8adb4c73.var_7a2305059cadfaa8) {
    item disablescriptableplayeruse(self);
  }

  if(!arraycontains(level.var_fc0b690d3a12b77b, item)) {
    level.var_fc0b690d3a12b77b[level.var_fc0b690d3a12b77b.size] = item;
  }

  return item;
}

function private function_76963ae65781d153(attacker, isglobal, position, var_4fb83c095092e59, hasnotimeout, var_b6c5b49b8adb4c73, deathdata) {
  visual = spawn("script_model", position);
  visual setModel(var_4fb83c095092e59.modelref ?? "military_dogtags_iw8_orange");

  if(!isglobal) {
    visual hide();

    if(attacker) {
      visual showtoplayer(attacker);
    }
  }

  if(var_4fb83c095092e59.modelanim.id) {
    visual scriptmodelplayanim(var_4fb83c095092e59.modelanim.id);
  }

  if(utility::fxexists(var_4fb83c095092e59.loopingfx)) {
    if(!isglobal) {
      if(attacker) {
        playfxontagforclients(level._effect[var_4fb83c095092e59.loopingfx], visual, var_4fb83c095092e59.var_449d9dab3944e8d2 ?? "tag_origin", attacker);
      }
    } else {
      playFXOnTag(level._effect[var_4fb83c095092e59.loopingfx], visual, var_4fb83c095092e59.var_449d9dab3944e8d2 ?? "tag_origin");
    }
  }

  if(var_4fb83c095092e59.dropsoundalias) {
    if(!isglobal) {
      if(attacker) {
        attacker playsoundtoplayer(var_4fb83c095092e59.dropsoundalias, attacker, visual);
      }
    } else {
      playsoundatpos(position, var_4fb83c095092e59.dropsoundalias);
    }
  }

  trigger = spawn("trigger_radius", position, 0, 32, 32);
  var_5a805780cfe22e90 = {};
  var_5a805780cfe22e90.visual = visual;
  var_5a805780cfe22e90.trigger = trigger;
  var_5a805780cfe22e90.attacker = attacker;
  var_5a805780cfe22e90.victim = self;
  var_5a805780cfe22e90.isglobal = isglobal;
  var_5a805780cfe22e90.lifetimesec = var_4fb83c095092e59.lifetimesec;
  var_5a805780cfe22e90.idlesoundalias = var_4fb83c095092e59.idlesoundalias;
  var_5a805780cfe22e90.pickupsoundalias = var_4fb83c095092e59.pickupsoundalias;
  var_5a805780cfe22e90.expiresoundalias = var_4fb83c095092e59.expiresoundalias;
  var_5a805780cfe22e90.var_4759a7ab5741f85f = var_4fb83c095092e59.pickupfx;
  var_5a805780cfe22e90.var_281d6d35ad272fb8 = var_4fb83c095092e59.var_290f63203132da33;
  var_5a805780cfe22e90.aestringref = var_4fb83c095092e59.aestringref;
  var_5a805780cfe22e90.omnvarstringref = var_4fb83c095092e59.omnvarstringref;
  var_5a805780cfe22e90.dropamount = var_4fb83c095092e59.dropamount;
  var_5a805780cfe22e90.stringref = var_4fb83c095092e59.stringref;
  var_5a805780cfe22e90.var_b6c5b49b8adb4c73 = var_b6c5b49b8adb4c73;
  var_5a805780cfe22e90.deathdata = deathdata;
  var_30de47198eb0b8e7 = -1;

  foreach(var_a6c0747ecee1e0f9 in var_4fb83c095092e59.var_9b20bce0fac0cf7e) {
    var_eddaa43dd05cc449 = var_a6c0747ecee1e0f9.var_eddaa43dd05cc449 ?? 0;

    if(var_eddaa43dd05cc449 > var_30de47198eb0b8e7 && (self.var_9b5953146269e8f8 ?? 0) >= var_eddaa43dd05cc449) {
      var_5a805780cfe22e90.scoreevent = var_a6c0747ecee1e0f9.scoreevent;
      var_30de47198eb0b8e7 = var_eddaa43dd05cc449;
    }
  }

  if(!hasnotimeout) {
    var_5a805780cfe22e90 thread function_c3b770691f1a9620();
  }

  var_5a805780cfe22e90 thread function_c10e0a3b3d2844c2();

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"spawndrop"])) {
    self[[level.sharedfuncs[#"hash_fb941646c46755dd"][#"spawndrop"]]](var_5a805780cfe22e90);
  }

  if(!isglobal) {
    var_5a805780cfe22e90 thread function_4843a49af494ded8();
  }

  return var_5a805780cfe22e90;
}

function function_f2033e35d5f803c0(target) {
  if(!self scriptablemaskallowed()) {
    assertmsg("<dev string:x6a>" + self.type);
    return;
  }

  if(isbot(target) || !isPlayer(target)) {
    return;
  }

  foreach(player in level.players) {
    if(player == target) {
      self function_6113853a877d5460(player);
      continue;
    }

    self function_d6a7b7ef13a57f38(player);
  }
}

function function_2c09fa2e38e1fc1d(count) {
  level.var_fc0b690d3a12b77b = function_5713d46873b29625(level.var_fc0b690d3a12b77b);
  var_3aac7f5c4b57cc92 = function_479a91629c936167();
  var_a5df1965f51c1fb6 = getdvarint(@ "hash_ed7595ea55994a7e", 40);
  var_f908a6007ecf4b4c = level.var_fc0b690d3a12b77b.size + count;
  var_1ed51952ad228796 = var_3aac7f5c4b57cc92 <= count || var_a5df1965f51c1fb6 > 0 && var_f908a6007ecf4b4c >= var_a5df1965f51c1fb6;

  if(var_1ed51952ad228796) {
    thread function_2f65ffa1248d2a6a(count);
  }

  return var_3aac7f5c4b57cc92 > count && (var_a5df1965f51c1fb6 <= 0 || var_f908a6007ecf4b4c <= var_a5df1965f51c1fb6);
}

function private function_2f65ffa1248d2a6a(count) {
  level.var_fc0b690d3a12b77b = function_5713d46873b29625(level.var_fc0b690d3a12b77b);

  for(index = 0; index < count && index < level.var_fc0b690d3a12b77b.size; index++) {
    item = level.var_fc0b690d3a12b77b[index];
    item notify(#"killdrop_cleanup");
    waitframe();
    common_item::function_869d7676e359a627(item, 1);
  }
}

function private function_b1be33eda6fb0508(var_b6c5b49b8adb4c73) {
  if(var_b6c5b49b8adb4c73.var_9d3459eaaf0322c <= 0) {
    return;
  }

  random = randomfloatrange(-1, 0);

  foreach(var_fbee5755406a48fd in var_b6c5b49b8adb4c73.var_6fd1f71cf3303726) {
    random += (var_fbee5755406a48fd.var_10d453f641168dd6 ?? 0.3) / var_b6c5b49b8adb4c73.var_9d3459eaaf0322c;

    if(random >= 0) {
      return var_fbee5755406a48fd;
    }
  }
}

function private function_6e1225beb0e93228(var_2d7b3587f47c9aa1, var_fc450243796b24c8 = 20, attacker, var_4cb28d26dac3ad70, var_bd74ec870c1523e7, var_a84f8833c6efd159) {
  var_4a1cdac291025615 = var_bd74ec870c1523e7 < var_a84f8833c6efd159 ? randomintrange(var_bd74ec870c1523e7, var_a84f8833c6efd159) : var_bd74ec870c1523e7;
  var_8a905bc37c60c7dc = var_4a1cdac291025615 * vectorNormalize(anglesToForward((0, randomint(360), 0)));
  var_635db42b2d6dd16e = undefined;

  if(var_2d7b3587f47c9aa1) {
    var_635db42b2d6dd16e = var_2d7b3587f47c9aa1 + var_8a905bc37c60c7dc;
  } else if(self && self.origin) {
    var_635db42b2d6dd16e = self.origin + var_8a905bc37c60c7dc;
  } else if(attacker.origin && attacker.angles) {
    var_635db42b2d6dd16e = attacker.origin + 250 * anglesToForward((0, attacker.angles[1], 0));
  } else {
    return;
  }

  if(var_4cb28d26dac3ad70) {
    pos = var_635db42b2d6dd16e;
  } else {
    pos = function_edfcfce7db5baa4e(var_635db42b2d6dd16e) ?? var_635db42b2d6dd16e;
  }

  pos += (0, 0, var_fc450243796b24c8);
  return pos;
}

function private function_3b62431b2163af22(attacker, victim, var_b6c5b49b8adb4c73) {
  if(!isPlayer(attacker)) {
    return 0;
  }

  if(attacker == victim) {
    return 0;
  }

  if(level.teambased && attacker.team == victim.team) {
    return 0;
  }

  if(attacker.var_9c6d089d17c19f7f.var_fac81067ed0da33b >= getdvarint(@ "hash_16de72c40f58385", var_b6c5b49b8adb4c73.bundle.var_4831c243151c5ca0 ?? 0)) {
    return 0;
  }

  return function_a46f0728fb0c3bec(attacker, victim, var_b6c5b49b8adb4c73);
}

function private function_a46f0728fb0c3bec(attacker, victim, var_b6c5b49b8adb4c73) {
  dropchance = var_b6c5b49b8adb4c73.bundle.dropchance ?? 0.3;
  dropchance = getdvarfloat(@ "hash_3dc3dbbe175267f0", dropchance);

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_3d1d656e00699df1"])) {
    var_20bfe1deb365922b = self[[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_3d1d656e00699df1"]]](attacker, victim, var_b6c5b49b8adb4c73);
  } else if(level.var_8ea2c9030bb6d770) {
    var_20bfe1deb365922b = self[[level.var_8ea2c9030bb6d770]](attacker, victim, var_b6c5b49b8adb4c73);
  }

  dropchance = var_20bfe1deb365922b ?? dropchance;

  if(randomfloatrange(0, 1) > dropchance) {
    return false;
  }

  return true;
}

function private function_c3b770691f1a9620() {
  level endon(#"game_ended");
  self endon(#"Collected");
  self endon(#"hash_3f4bd15bfff46f4a");
  self endon(#"death");
  lifetime = self.lifetimesec ?? 15;
  lifetime = getdvarfloat(@ "hash_1c8564596c1e0311", lifetime);
  utility::waittill_notify_or_timeout("killdrop_cleanup", lifetime);
  self notify(#"timeout");

  if(utility::function_de1f80d93273abf5()) {
    if(self getscriptablehaspart("audio")) {
      self setscriptablepartstate("audio", "expired");
      waitframe();
      thread common_item::function_869d7676e359a627(self, 1);
    }

    return;
  }

  function_5f6dd8fe50731193(0);
}

function private function_4843a49af494ded8() {
  level endon(#"game_ended");
  self.visual endon(#"death");
  self.trigger endon(#"death");

  if(self.attacker) {
    self.attacker waittill(#"disconnect");
  }

  thread function_5f6dd8fe50731193(0);
}

function private function_c10e0a3b3d2844c2() {
  level endon(#"game_ended");
  self endon(#"timeout");
  self endon(#"hash_3f4bd15bfff46f4a");
  self.trigger endon(#"death");
  wait 0.5;

  if(self.idlesoundalias) {
    self.visual playLoopSound(self.idlesoundalias);
  }

  while(self.trigger) {
    self.trigger waittill(#"trigger", ent);

    if(!self.isglobal && ent == self.attacker || self.isglobal && isPlayer(ent) && (ent != self.victim || self.var_b6c5b49b8adb4c73.bundle.var_7a2305059cadfaa8)) {
      if(!isalive(ent)) {
        continue;
      }

      self notify(#"Collected");
      function_7835260eedd18a4(ent);
      ent callback::callback("on_killdrop_pickedup", self);
      function_5f6dd8fe50731193(1, ent);
      return;
    }
  }
}

function private function_7835260eedd18a4(ent) {
  if(self.pickupsoundalias) {
    ent playlocalsound(self.pickupsoundalias);
  }

  if(utility::fxexists(self.var_4759a7ab5741f85f)) {
    origin = self.visual.origin ?? self.origin;
    angles = self.visual.angles ?? self.angles;

    if(self.isglobal) {
      playFX(level._effect[self.var_4759a7ab5741f85f], origin, anglesToForward(angles), anglestoup(angles));
    } else {
      playFX(level._effect[self.var_4759a7ab5741f85f], origin, anglesToForward(angles), anglestoup(angles), self.attacker);
    }
  }

  if(self.scoreevent) {
    ent thread points::doscoreevent(self.scoreevent);
  }

  if(self.aestringref) {
    challenges::function_37e945722d6497f3(ent, self.aestringref, 1);
  }

  if(self.omnvarstringref) {
    amount = self.dropamount ?? 1;
    var_4b96e227c1e1aadb = function_1b85389c8e710e90(self.aestringref);

    if(isDefined(var_4b96e227c1e1aadb)) {
      ent function_73ac4127f8af2dcf(var_4b96e227c1e1aadb, self.omnvarstringref, amount);
    } else {
      ent function_9b0e0137d3ecd36c(self.omnvarstringref, amount);
    }
  }

  if(self.var_b6c5b49b8adb4c73.var_d1e5ba2547561fb5) {
    ent[[self.var_b6c5b49b8adb4c73.var_d1e5ba2547561fb5]](self);
  }
}

function private function_1b85389c8e710e90(aestringref) {
  if(!level.brgametype.var_5051059d7446aef1) {
    return;
  }

  for(i = 0; i < level.brgametype.var_5051059d7446aef1.var_fe91481cc125addd.size; i++) {
    if(aestringref == level.brgametype.var_5051059d7446aef1.var_fe91481cc125addd[i]) {
      return i;
    }
  }
}

function private function_73ac4127f8af2dcf(idx, var_48646764f8a928fa, amount) {
  if(!isDefined(self.var_7fb42acbdf59d562)) {
    self.var_7fb42acbdf59d562 = [];
  }

  if(!isDefined(self.var_7fb42acbdf59d562[idx])) {
    self.var_7fb42acbdf59d562[idx] = 0;
  }

  self.var_7fb42acbdf59d562[idx] += amount;
  self setclientomnvar(var_48646764f8a928fa, self.var_7fb42acbdf59d562[idx]);
}

function private function_9b0e0137d3ecd36c(var_48646764f8a928fa, amount) {
  if(!isDefined(self.pers["killdropCount"])) {
    self.pers["killdropCount"] = 0;
  }

  self.pers["killdropCount"] = self.pers["killdropCount"] + amount;
  self setclientomnvar(var_48646764f8a928fa, self.pers["killdropCount"]);
}

function private function_e8b770144a9de60(var_48646764f8a928fa) {
  level endon(#"game_ended");

  while(!isDefined(level.players) || level.players.size < 1) {
    wait 0.5;
  }

  foreach(player in level.players) {
    player function_9b0e0137d3ecd36c(var_48646764f8a928fa, 0);
  }
}

function private function_1ce0018dd49b2050() {
  level endon(#"game_ended");

  while(true) {
    waitframe();
    var_742825450f49c746 = getdvarint(@ "hash_27fc7fdfc426a71c");

    if(var_742825450f49c746 != 0) {
      function_2d594519957b1363("<dev string:xa0>", var_742825450f49c746);
      setdevdvar(@ "hash_27fc7fdfc426a71c", "<dev string:xb1>");
    }

    var_742824450f49c513 = getdvarint(@ "hash_27fc82dfc426adb5");

    if(var_742824450f49c513 != 0) {
      function_2d594519957b1363("<dev string:xb3>", var_742824450f49c513);
      setdevdvar(@ "hash_27fc82dfc426adb5", "<dev string:xb1>");
    }
  }
}

function private function_2d594519957b1363(var_48646764f8a928fa, amount) {
  foreach(player in level.players) {
    if(isbot(player) || istestclient(player)) {
      continue;
    }

    player function_9b0e0137d3ecd36c(var_48646764f8a928fa, amount);
  }
}

function function_5f6dd8fe50731193(var_307efe85f8c808b1, var_12124b8ed0032655) {
  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_359c8a38592f1e2a"])) {
    [[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_359c8a38592f1e2a"]]](self);
  }

  function_ba23381f89a3f0cd(self, var_307efe85f8c808b1, var_12124b8ed0032655);

  if(self.idlesoundalias && self.visual) {
    self.visual stoploopsound(self.idlesoundalias);
  }

  if(!var_307efe85f8c808b1) {
    origin = self.visual.origin ?? self.origin;
    angles = self.visual.angles ?? self.angles;

    if(self.isglobal) {
      if(utility::fxexists(self.var_281d6d35ad272fb8)) {
        playFX(level._effect[self.var_281d6d35ad272fb8], origin, anglesToForward(angles), anglestoup(angles));
      }

      if(self.expiresoundalias) {
        playsoundatpos(origin, self.expiresoundalias);
      }
    } else if(self.attacker) {
      if(utility::fxexists(self.var_281d6d35ad272fb8)) {
        playFX(level._effect[self.var_281d6d35ad272fb8], origin, anglesToForward(angles), anglestoup(angles), self.attacker);
      }

      if(self.expiresoundalias && self.visual) {
        self.visual playsoundtoplayer(self.expiresoundalias, self.attacker, self.visual);
      }
    }
  }

  if(isDefined(self) && utility::fxexists("killdrop_looping_fx") && self.visual) {
    if(!self.isglobal) {
      if(self.attacker) {
        stopfxontagforclients(level._effect["killdrop_looping_fx"], self.visual, "tag_origin", self.attacker);
      }
    } else {
      stopFXOnTag(level._effect["killdrop_looping_fx"], self.visual, "tag_origin");
    }
  }

  waitframe();

  if(self.visual) {
    self.visual delete();
  }

  if(self.trigger) {
    self.trigger delete();
  }
}

function private function_924b79a57af177d6() {
  var_ebe17497781d41a1 = [];
  list = getDvar(@ "hash_7acba169539fb4a");
  list = strtok(list, ",", 1);

  if(list.size > 0) {
    foreach(pair in list) {
      pair = strtok(pair, " ");

      if(pair.size == 2) {
        var_ebe17497781d41a1[pair[0]] = float(pair[1]);
      }
    }
  }

  return var_ebe17497781d41a1;
}

function function_44a85c0cc8020d8e(params) {
  item = params.item;

  if(!isDefined(item.var_4fb83c095092e59)) {
    return;
  }

  item function_5f6dd8fe50731193(item.pickedup, item.var_b937cae682170532);
}

function function_35b9ffb21f93a53a(params) {
  player = params.player;
  item = params.item;

  if(!isDefined(item.var_4fb83c095092e59)) {
    return;
  }

  item function_7835260eedd18a4(player);
}

function private function_e8f076684742eadf() {
  var_2c0a656dc113b5c = [];
  list = getDvar(@ "hash_d03437d21c53cf99");
  list = strtok(list, ",", 1);

  if(list.size > 0) {
    foreach(pair in list) {
      pair = strtok(pair, " ");

      if(pair.size == 2) {
        var_2c0a656dc113b5c[pair[0]] = int(pair[1]);
      }
    }
  }

  return var_2c0a656dc113b5c;
}

function function_18ea5879e5087593(scriptableref) {
  level.var_32ffb11c9710bd25 = scriptableref;
}

function function_8d5d58b9ecae31db(var_c0085c8f54739e73) {
  level.var_c0085c8f54739e73 = var_c0085c8f54739e73;
}

function private function_442fb874ce3200af() {
  self endon(#"death");

  while(true) {
    self waittill(#"damage", idamage, eattacker, direction, point);
    function_9e0c6efcae5989d(idamage, eattacker, direction, point);
  }
}

function private function_d4c5711682338df4(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(instance.type != level.var_32ffb11c9710bd25) {
    return;
  }

  instance function_9e0c6efcae5989d(idamage, eattacker, vdir, instance.origin);
}

function private function_9e0c6efcae5989d(idamage, eattacker, direction, point) {
  if(!isPlayer(eattacker)) {
    return;
  }

  eattacker damagefeedback::updatehitmarker("standard", self.drops >= self.var_5ca1647276d6f936, 0, 1, "hitequip");

  if(isent(self)) {
    self rotateby((0, 1080, 0), self.bundle.var_90c36e950b13ad96 ?? 0.5, 0, 0);
  }

  if(utility::fxexists(self.bundle.var_27cd95bc7b5fa220)) {
    playFX(level._effect[self.bundle.var_27cd95bc7b5fa220], point, anglesToForward(self.angles), anglestoup(self.angles));
  }

  waitframe();

  if(!isDefined(self)) {
    return;
  }

  self.drops++;
  var_5a805780cfe22e90 = self[[level.var_c0085c8f54739e73]](eattacker, undefined, self.floor_pos, undefined, self.var_b6c5b49b8adb4c73);

  if(var_5a805780cfe22e90) {
    var_5a805780cfe22e90.var_982e3bf4d0c8eba3 = 1;
  }

  wait self.bundle.var_b78ca05cb5d042ed ?? 0.5;

  if(!isDefined(self)) {
    return;
  }

  if(self.drops >= self.var_5ca1647276d6f936) {
    function_f9f849c01d6caeb1();
  }
}

function private function_935df636b2a8bb02() {
  self endon(#"death");
  self endon(#"hash_6a4d5b2b6c8b4084");
  level waittill(#"game_ended");
  function_f9f849c01d6caeb1();
}

function private function_f9f849c01d6caeb1() {
  if(self && !self.destroyed) {
    self.destroyed = 1;
  } else {
    return;
  }

  self notify(#"hash_6a4d5b2b6c8b4084");

  if(isent(self) && self.bundle.var_a2933cd21adda194) {
    self stoploopsound(self.bundle.var_a2933cd21adda194);
  }

  waitframe();

  if(!isDefined(self)) {
    return;
  }

  if(self.bundle.var_d6fe01ee225fe762) {
    playsoundatpos(self.origin, self.bundle.var_d6fe01ee225fe762);
  }

  if(isent(self) && utility::fxexists(self.bundle.var_5a59e1e01efa7f63)) {
    killfxontag(level._effect[self.bundle.var_5a59e1e01efa7f63], self, "tag_origin");
  }

  if(utility::fxexists(self.bundle.var_93f364ce102a7e7d)) {
    playFX(level._effect[self.bundle.var_93f364ce102a7e7d], self.origin, anglesToForward(self.angles ?? (0, 0, 0)), anglestoup(self.angles ?? (0, 0, 0)));
  }

  waitframe();

  if(!isDefined(self)) {
    return;
  }

  if(isent(self)) {
    self delete();
    return;
  }

  self freescriptable();
}

function private function_18da09feac4d1bc8(position, var_e2c9cea2fba0bb9f, var_b6c5b49b8adb4c73) {
  if(!isDefined(level.var_82cd122cae474e6e.var_a760c8da7c8eb2c3)) {
    level.var_82cd122cae474e6e.var_a760c8da7c8eb2c3 = 0;
  }

  var_8c2d3f591cf5ac15 = getdvarint(@ "hash_7aa8d385b9e12778", var_e2c9cea2fba0bb9f.var_8c2d3f591cf5ac15 ?? 6);

  if(level.var_82cd122cae474e6e.var_a760c8da7c8eb2c3 >= var_8c2d3f591cf5ac15) {
    level notify(#"hash_9e9305ab60b2630a");
    return;
  }

  if(isDefined(level.var_32ffb11c9710bd25)) {
    Pinata = spawnscriptable(level.var_32ffb11c9710bd25, position);
    Pinata setscriptablepartstate("base", "visible");
  } else {
    Pinata = spawn("script_model", position);
  }

  if(!isDefined(Pinata)) {
    return;
  }

  waitframe();

  if(var_e2c9cea2fba0bb9f.var_c0399507ddbed12f) {
    playsoundatpos(position, var_e2c9cea2fba0bb9f.var_c0399507ddbed12f);
  }

  if(utility::fxexists(var_e2c9cea2fba0bb9f.var_14e30c2102545556)) {
    playFX(level._effect[var_e2c9cea2fba0bb9f.var_14e30c2102545556], Pinata.origin, anglesToForward(Pinata.angles), anglestoup(Pinata.angles));
  }

  Pinata.health = 999999999;
  Pinata.drops = 0;
  Pinata.floor_pos = position - (0, 0, 80);
  Pinata.var_5ca1647276d6f936 = randomintrange(var_e2c9cea2fba0bb9f.var_81fd6d3ac4efdd77 ?? 3, var_e2c9cea2fba0bb9f.var_82207b3ac51643f9 ?? 6);

  if(isent(Pinata) && var_e2c9cea2fba0bb9f.var_a860d936e9d88401) {
    Pinata setModel(var_e2c9cea2fba0bb9f.var_a860d936e9d88401);
    Pinata setCanDamage(1);
  }

  if(isent(Pinata) && utility::fxexists(var_e2c9cea2fba0bb9f.var_5a59e1e01efa7f63)) {
    playFXOnTag(level._effect[var_e2c9cea2fba0bb9f.var_5a59e1e01efa7f63], Pinata, "tag_origin");
  }

  if(isent(Pinata) && var_e2c9cea2fba0bb9f.var_295d4c612a81f5a2.id) {
    Pinata scriptmodelplayanim(var_e2c9cea2fba0bb9f.var_295d4c612a81f5a2.id);
  }

  Pinata.bundle = var_e2c9cea2fba0bb9f;
  Pinata.var_b6c5b49b8adb4c73 = var_b6c5b49b8adb4c73;
  Pinata thread function_c9153093699d63a1();
  Pinata thread function_442fb874ce3200af();
  Pinata thread function_935df636b2a8bb02();

  if(getdvarint(@ "hash_3e362384e9b50105", 0)) {
    sphere(position, 32, (1, 0, 0), 0, 3000);
    sphere(position + (0, 0, 1), 32, (1, 0, 0), 0, 3000);

    if(isent(Pinata)) {
      outline::outlineenableforplayer(Pinata, level.players[0], "<dev string:xc4>", "<dev string:xcb>");
    }
  }

  level.var_82cd122cae474e6e.var_a760c8da7c8eb2c3++;
  return Pinata;
}

function private function_c9153093699d63a1() {
  level endon(#"game_ended");
  self endon(#"death");
  wait 0.5;

  if(isent(self) && self.bundle.var_a2933cd21adda194) {
    self playLoopSound(self.bundle.var_a2933cd21adda194);
  }
}

function private function_beeedb50dca707f9() {
  retry = 0;

  while(retry < 10) {
    retry++;
    var_23016e2ab64c7ba6 = 1;
    pos = function_c7e3f4d15d3b0e2f();

    if(!pos) {
      waitframe();
      continue;
    }

    contents = physics_createcontents(["physicscontents_trigger", "physicscontents_playerclip", "physicscontents_missileclip", "physicscontents_vehicleclip"]);
    results = physics_spherecast(pos, pos + (0, 0, 1), 32, contents, undefined, "physicsquery_all");

    foreach(result in results) {
      if(result["entity"] && result["entity"].targetname == "OutOfBounds") {
        var_23016e2ab64c7ba6 = 0;
        break;
      }

      if(result["hittype"] == "hittype_world") {
        var_23016e2ab64c7ba6 = 0;
        break;
      }
    }

    if(var_23016e2ab64c7ba6) {
      return pos;
    }

    waitframe();
  }

  if(level.var_70237f9b8c8ecc5d) {
    return [[level.var_70237f9b8c8ecc5d]]();
  }
}

function private function_c7e3f4d15d3b0e2f() {
  var_8a905bc37c60c7dc = randomintrange(0, int(level.mapsize * 0.5)) * vectorNormalize(anglesToForward((0, randomint(360), 0)));
  zoffset = randomintrange(-500, 500);
  point = (level.var_654ffd608d133350 ?? level.mapcenter) + var_8a905bc37c60c7dc + (0, 0, zoffset);
  point = function_edfcfce7db5baa4e(point);

  if(!point) {
    return;
  }

  point += (0, 0, 80);
  return point;
}

function function_e927db442d59ccb(params) {
  var_b720e108ea382ac0 = getEntArray("flag_primary", #targetname);

  foreach(flag in var_b720e108ea382ac0) {
    if(flag.script_label == "_b") {
      level.var_654ffd608d133350 = flag.origin;
      break;
    }
  }
}

function private function_1f2b9af3c18c5f1b() {
  if(level.var_654ffd608d133350) {
    point = function_edfcfce7db5baa4e(level.var_654ffd608d133350);

    if(point) {
      point += (0, 0, 80);
    }

    return point;
  }
}

function private function_edfcfce7db5baa4e(point) {
  if(!point) {
    return;
  }

  point = getclosestpointonnavmesh(point, "human", 0, 0, 1, 1, 0);

  if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", point)) {
      return;
    }
  }

  return point;
}

function function_ba23381f89a3f0cd(var_5a805780cfe22e90, var_307efe85f8c808b1, var_12124b8ed0032655) {
  game_type = game_utility::getgametype() ?? "";
  map_name = game_utility::getmapname() ?? "";
  playlist_id = getplaylistid() ?? 0;
  playlist_name = getplaylistname() ?? "";
  time = matchdata::gettimefrommatchstart(gettime());
  time = int(clamp(time, 0, 2147483647));
  aestringref = var_5a805780cfe22e90.aestringref ?? "";
  stringref = var_5a805780cfe22e90.stringref ?? "";
  pos_x = var_5a805780cfe22e90.visual.origin[0] ?? var_5a805780cfe22e90.origin[0] ?? 0;
  pos_y = var_5a805780cfe22e90.visual.origin[1] ?? var_5a805780cfe22e90.origin[1] ?? 0;
  pos_z = var_5a805780cfe22e90.visual.origin[2] ?? var_5a805780cfe22e90.origin[2] ?? 0;
  var_982e3bf4d0c8eba3 = istrue(var_5a805780cfe22e90.var_982e3bf4d0c8eba3);
  var_de2cd6dfc0a11cc = var_307efe85f8c808b1 ? "collected" : "expired";
  client_uno_id = "";

  if(var_12124b8ed0032655) {
    client_uno_id = var_12124b8ed0032655 getplayerunoid();
  }

  dlog_recordevent("dlog_event_killdrop_destroy", ["game_type", game_type, "map_name", map_name, "playlist_id", playlist_id, "playlist_name", playlist_name, "matchtime_ms", time, "pos_x", pos_x, "pos_y", pos_y, "pos_z", pos_z, "killdrop_ae_string_ref", aestringref, "killdrop_sub_string_ref", stringref, "from_pinata", var_982e3bf4d0c8eba3, "destroy_reason", var_de2cd6dfc0a11cc, "client_uno_id", client_uno_id]);
}

function function_3f2ce224daffdb48(var_b6c5b49b8adb4c73) {
  if(self.var_6d758f0d37e445b5) {
    assertmsg("<dev string:xd5>");
    return;
  }

  if(!var_b6c5b49b8adb4c73) {
    assertmsg("<dev string:x11c>");
    return;
  }

  var_e2c9cea2fba0bb9f = var_b6c5b49b8adb4c73.bundle;

  if(!var_e2c9cea2fba0bb9f) {
    assertmsg("<dev string:x153>");
    return;
  }

  self.var_6d758f0d37e445b5 = {};
  self.var_6d758f0d37e445b5.var_ded73796da737367 = var_e2c9cea2fba0bb9f.var_feb70c795ed13b63 ?? 0.85;
  self.var_6d758f0d37e445b5.var_ded73796da737367 = getdvarfloat(@ "hash_35ade10974c1a9b0", self.var_6d758f0d37e445b5.var_ded73796da737367);
  self.var_6d758f0d37e445b5.dropchance = var_e2c9cea2fba0bb9f.dropchance ?? 0.3;
  self.var_6d758f0d37e445b5.dropchance = getdvarfloat(@ "hash_3dc3dbbe175267f0", self.var_6d758f0d37e445b5.dropchance);
  self.var_6d758f0d37e445b5.var_a20b05324052a6b = var_e2c9cea2fba0bb9f.var_92681e79ce6e5f1b ?? 0.01;
  self.var_6d758f0d37e445b5.var_a20b05324052a6b = getdvarfloat(@ "hash_8cc96e344f2e48e4", self.var_6d758f0d37e445b5.var_a20b05324052a6b);
  self.var_6d758f0d37e445b5.var_2b6a1609554f72dd = var_e2c9cea2fba0bb9f.var_e85f0379fa34a71d ?? 1;
  self.var_6d758f0d37e445b5.var_2b6a1609554f72dd = getdvarfloat(@ "hash_447e613a7f5ec846", self.var_6d758f0d37e445b5.var_2b6a1609554f72dd);
  self.var_6d758f0d37e445b5.inittime = gettime();
  self.var_6d758f0d37e445b5.var_9447147fe32c2486 = 0;

  if(!var_e2c9cea2fba0bb9f.var_fd890a7329eb0683) {
    return;
  }

  if(!isDefined(self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1)) {
    self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1 = [];
  }

  foreach(var_f4686e34d12a1fdb in var_e2c9cea2fba0bb9f.var_fd890a7329eb0683) {
    self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[var_f4686e34d12a1fdb.aicategory] = var_f4686e34d12a1fdb.dropchance ?? self.var_6d758f0d37e445b5.dropchance;

    switch (var_f4686e34d12a1fdb.aicategory) {
      case #"normal":
        dvarvalue = @ "hash_85159d44b5aea90a";
        break;
      case #"special":
        dvarvalue = @ "hash_8c3601e276a1c9b8";
        break;
      case #"elite":
        dvarvalue = @ "hash_651cd17f6ac795c";
        break;
      default:
        break;
    }

    self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[var_f4686e34d12a1fdb.aicategory] = getdvarfloat(dvarvalue, self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[var_f4686e34d12a1fdb.aicategory]);
  }
}

function function_141003841eb44dfe(var_e7523a254b7f2b20) {
  return (gettime() - var_e7523a254b7f2b20.inittime) * 0.001 * 0.0167 / var_e7523a254b7f2b20.var_9447147fe32c2486;
}

function function_96120de1a46b9110(attacker, var_e7523a254b7f2b20) {
  if(var_e7523a254b7f2b20.var_9447147fe32c2486 == 0) {
    attacker function_58b75b898bf4426c(0.01);
    return;
  }

  var_fcdf4980f55628ef = function_141003841eb44dfe(var_e7523a254b7f2b20);

  if(var_fcdf4980f55628ef < var_e7523a254b7f2b20.var_ded73796da737367 - var_e7523a254b7f2b20.var_ded73796da737367 * 0.05) {
    attacker function_58b75b898bf4426c(-0.01);
  } else if(var_fcdf4980f55628ef > var_e7523a254b7f2b20.var_ded73796da737367 + var_e7523a254b7f2b20.var_ded73796da737367 * 0.05) {
    attacker function_58b75b898bf4426c(0.01);
  }

  if(isDefined(level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_63c4e9bff80aa931"])) {
    attacker[[level.sharedfuncs[#"hash_fb941646c46755dd"][#"hash_63c4e9bff80aa931"]]](var_fcdf4980f55628ef, var_e7523a254b7f2b20.var_9447147fe32c2486);
  }
}

function function_c04b8561103a725e(bundlexhash, var_ebe17497781d41a1, var_2c0a656dc113b5c, var_4830ebfcbafaca03) {
  var_e2c9cea2fba0bb9f = getscriptbundle(bundlexhash);

  if(!var_e2c9cea2fba0bb9f) {
    assertmsg("<dev string:x1a9>");
    return;
  }

  level.var_562b9cb9017884c[bundlexhash].var_feb70c795ed13b63 = var_e2c9cea2fba0bb9f.var_feb70c795ed13b63;
  level.var_562b9cb9017884c[bundlexhash].var_d78cac68b6333b51 = var_e2c9cea2fba0bb9f.var_d78cac68b6333b51;
}

function private function_58b75b898bf4426c(dropamount) {
  if(!isDefined(dropamount)) {
    assertmsg("<dev string:x1f6>");
    return;
  }

  self.var_6d758f0d37e445b5.dropchance += dropamount;

  if(dropamount > 0) {
    self.var_6d758f0d37e445b5.dropchance = min(self.var_6d758f0d37e445b5.dropchance, self.var_6d758f0d37e445b5.var_2b6a1609554f72dd);
  } else {
    self.var_6d758f0d37e445b5.dropchance = max(self.var_6d758f0d37e445b5.dropchance, self.var_6d758f0d37e445b5.var_a20b05324052a6b);
  }

  println("<dev string:x239>" + self.var_6d758f0d37e445b5.dropchance);

  if(!self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1) {
    return;
  }

  foreach(aicategory, dropchance in self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1) {
    self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory] += dropamount;

    if(dropamount > 0) {
      self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory] = min(self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory], self.var_6d758f0d37e445b5.var_2b6a1609554f72dd);
    } else {
      self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory] = max(self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory], self.var_6d758f0d37e445b5.var_a20b05324052a6b);
    }

    println("<dev string:x265>" + getxhashsourcename(aicategory) + "<dev string:x29a>" + self.var_6d758f0d37e445b5.var_e64a4b9feecd6ef1[aicategory]);
  }
}