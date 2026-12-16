/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75be2c45d5dd5a6c.gsc
**********************************************/

#using scripts\mp\talking_gun.gsc;
#using script_34d8cc089bba023e;
#using script_3bfb44b9a43a83f8;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_5181bc20b17bf91;
#using scripts\common\status_effects\status_tracking.gsc;
#using script_74b851b7aa1ef32d;
#using scripts\mp\health_chunks.gsc;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\shellshock_utility;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\gametypes\common;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerhealth;
#using scripts\mp\telemetry_mp;
#using scripts\mp\weapons;

#namespace adrenaline;

function autoexec main() {
  level callback::add(#"equipment_init", &adrenaline_init);
}

function adrenaline_init(params) {
  var_dfa5a04691b3ed99 = equipment_mp::function_c90a9aa89b223dd7("equip_adrenaline");
  level.adrenalinesettings = {};
  level.adrenalinesettings.var_51887fa14c49986a = var_dfa5a04691b3ed99.var_bb29895c3faff1cb ?? 160;
  level.adrenalinesettings.var_6e4937e8a613688f = var_dfa5a04691b3ed99.var_5025d4ca9f4cba3c ?? 0;
  level.adrenalinesettings.var_eda22c68624dc5a9 = var_dfa5a04691b3ed99.var_baac991c9e0659e6 ?? 0.03;
  level.adrenalinesettings.var_8490b6e9e7bd449c = var_dfa5a04691b3ed99.var_692989684b036199 ? var_dfa5a04691b3ed99.var_8128ad33c3e4ebc8 ?? 0.03 : level.adrenalinesettings.var_eda22c68624dc5a9;
  level.adrenalinesettings.var_ee2b8e5bbb1eafba = var_dfa5a04691b3ed99.var_7e5932481ecad49e ?? 5;
  level.adrenalinesettings.duration = var_dfa5a04691b3ed99.adrenaline_duration ?? 1;
  level.adrenalinesettings.var_8472c8f25aa97105 = var_dfa5a04691b3ed99.var_2c0f5710df0cb961 ?? 5;
  level.adrenalinesettings.speedsuit = var_dfa5a04691b3ed99.var_869c6eb7541ddcb1;
  level.adrenalinesettings.lootid = var_dfa5a04691b3ed99.lootid;
  level.adrenalinesettings.var_e0782c1878e8614d = var_dfa5a04691b3ed99.var_893209c7d24000ab ?? #"hash_95d183c8c1031543";
  level.adrenalinesettings.var_5639f33ce00d26f = utility::function_48f723fdc612ec65(@ "hash_89f237ca61667415", 0.6, var_dfa5a04691b3ed99.var_4afde7cfeace1e62);

  if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_9ffa0ab20d4a8815") {
    if(function_985d3d3463cfc510(#"hash_e230937b3df8064b")) {
      level.adrenalinesettings.var_e0782c1878e8614d = #"hash_95d183c8c1031543";
    }

    if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_9ffa0ab20d4a8815") {
      level.adrenalinesettings.var_325e62660a466f46 = var_dfa5a04691b3ed99.var_5b060df359752fc7 ?? 0.5;

      if(level.adrenalinesettings.var_325e62660a466f46 < 0) {
        level.adrenalinesettings.var_325e62660a466f46 = level.adrenalinesettings.var_6e4937e8a613688f;
      }

      assert(level.adrenalinesettings.var_325e62660a466f46 >= 0);
    }
  }

  var_1c85ba908305cc4b = getdvarint(@ "hash_3b85029cf1af7129", -1);
  var_5f931e73865a6956 = getdvarint(@ "hash_d94cba8f8128ba00", -1);

  if(var_1c85ba908305cc4b >= 0) {
    level.adrenalinesettings.var_51887fa14c49986a = var_1c85ba908305cc4b;
  }

  if(var_5f931e73865a6956 >= 0) {
    level.adrenalinesettings.var_6e4937e8a613688f = var_5f931e73865a6956;
  }

  equipment_mp::registercallback("equip_adrenaline", "onFired", &onequipmentfired);
  equipment_mp::registercallback("equip_adrenaline", "onTake", &onequipmenttaken);

  if(level.var_47dc93bc4166ba18) {
    foreach(entry in var_dfa5a04691b3ed99.var_8f21800662496353) {
      var_c42d0bfe9ef2e956 = level.equipment.protable[getxhashasset(entry.proasset)].bundle;
      equipment_mp::registercallback(var_c42d0bfe9ef2e956.var_a4f8ae3bf93f2bee, "onFired", &onequipmentfired);
      equipment_mp::registercallback(var_c42d0bfe9ef2e956.var_a4f8ae3bf93f2bee, "onTake", &onequipmenttaken);
    }
  }

  utility::registersharedfunc(#"adrenaline", #"gethealthpersec", &gethealthpersec);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #equipref: "equip_adrenaline"});
  level callback::add(#"game_ended", &ongameended);
  level callback::add(#"hash_71d665c8900d8802", &function_2f9a54ccc96fd099);
}

function private gethealthpersec() {
  return level.adrenalinesettings.var_51887fa14c49986a;
}

function private onequipmentfired(equipmentref, slot, objweapon) {
  self painvisionoff();
  var_dfa5a04691b3ed99 = equipment_mp::getequipmentbundlefromweaponname(objweapon.basename);

  if(var_dfa5a04691b3ed99.var_bf567eca025ceda3 && isDefined(var_dfa5a04691b3ed99.var_bbc10c7647ec8d58)) {
    pbgpostfxbundlestart(self, var_dfa5a04691b3ed99.var_bbc10c7647ec8d58);
  }

  if(self isthrowingbackgrenade()) {
    self function_4bdf2fa26c2d815d();

    if(isDefined(objweapon)) {
      ammo = self getweaponammoclip(objweapon);
      newammo = int(max(ammo - 1, 0));
      self setweaponammoclip(objweapon, newammo);
    }
  }

  eventdata = utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #equipref: equipmentref, #attacker: self, #einflictor: objweapon
  });
  useadrenaline(equipmentref, objweapon);
  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #attacker: self, #eventid: eventdata.eventid
  });
}

function private useadrenaline(equipmentref, var_69d05cd0785caf1d) {
  self endon(#"disconnect");
  self notify(#"hash_2065b6f88f3eecb4");
  self notify(#"hash_8b605d80865f1bc5");
  self notify(#"hash_c4700f9ace6b3e19");
  var_dfa5a04691b3ed99 = equipment_mp::function_c90a9aa89b223dd7(equipmentref);

  if(var_dfa5a04691b3ed99.var_c7709714d768097c && var_69d05cd0785caf1d hasattachmenthash(var_dfa5a04691b3ed99.var_c7709714d768097c)) {
    thread shellshock_utility::_stopshellshock();
    player::hidehudclear();
    emp_debuff::clear_emp();
    emp_debuff::clear_emp_scramble();

    if(self.ksempd) {
      utility::callsharedfunc(#"emp", #"hash_6781b1898af33d91");
    }

    var_35a846a6bc3711bd = var_dfa5a04691b3ed99.var_498e4d5abade4e71 ?? 3;
    thread namespace_2ea00bc8db8e2b91::function_780612a55bca1527(var_35a846a6bc3711bd);

    if(var_dfa5a04691b3ed99.var_2d86725d99bc8890) {
      thread namespace_2ea00bc8db8e2b91::function_737a6ab503796ece(var_35a846a6bc3711bd);
    }
  }

  if(var_dfa5a04691b3ed99.var_2489f5a1752e9cb3 || var_dfa5a04691b3ed99.var_e36b84555e7df1d3 && var_69d05cd0785caf1d hasattachmenthash(var_dfa5a04691b3ed99.var_e36b84555e7df1d3)) {
    thread speedboost(var_dfa5a04691b3ed99);
  }

  if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_9ffa0ab20d4a8815") {
    thread function_f299f0cd4e2178a1(var_dfa5a04691b3ed99.var_575703d6c4d54130 ?? 8);
  }

  self refreshsprinttime();
  talking_gun::talkinggun_event(self, #"self_apply");

  if(!isai(self)) {
    self playsoundtoplayer("plr_stim_shot", self, self);
  }

  status_tracking::function_820d05797324eca0(self, #"hash_b028df5cbe70fa3b");
  thread status_tracking::function_67efe0a002b0b0a5(self, #"hash_b028df5cbe70fa3b", 2);
  status_tracking::function_820d05797324eca0(self, #"hash_a650256449dd2e95");
  thread status_tracking::function_be3ac604aeea243c(self, #"hash_a650256449dd2e95", self, #"removeadrenaline");
  thread function_4f986d42f0da9494(var_69d05cd0785caf1d);
  self notify(#"adrenaline_used");
  callback::callback(#"hash_91e20fc675ced952");
  thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, 1, "shots");
  wait level.adrenalinesettings.var_6e4937e8a613688f;

  if(self.health > 0 && self.health < self.maxhealth || level.adrenalinesettings.var_e0782c1878e8614d == #"hash_9ffa0ab20d4a8815") {
    challenges::function_3d7a169dbae062fb(equipmentref, self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
    self.var_4d4846a416f04721 = self.health;
    playerhealth::function_bdfdee3e2bcb10d8(&function_66a1524e828ee51e);

    if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_95d183c8c1031543") {
      if(!callback::exists(#"hash_42a51c712c475d6", &onfullhealth)) {
        callback::add(#"hash_42a51c712c475d6", &onfullhealth);
      }
    }

    if(!callback::exists(#"player_damaged", &function_c211e83a78915079)) {
      callback::add(#"player_damaged", &function_c211e83a78915079);
    }

    foreach(attacker in self.attackers) {
      if(attacker == self) {
        continue;
      }

      hasattacker = 1;
      break;
    }

    if(hasattacker) {
      if(isDefined(level.sharedfuncs[#"radiation"][#"hash_4a15807eba7b42d9"])) {
        inradiation = [[level.sharedfuncs[#"radiation"][#"hash_4a15807eba7b42d9"]]](self.origin);
      }

      if(!inradiation) {
        namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "adrenalineHeal", 15, {
          #objweapon: var_69d05cd0785caf1d
        });
      }
    }

    utility::function_a9cdce367aa4fef5(#"hash_29a97a3a45b445e4", 2, #"death_or_disconnect");
  }

  self.var_cf4cee668305d845 = 0;

  if(common_item::items_isenabled() && health_chunks::isenabled()) {
    itembundle = common_item::function_b202b16941992cca(level.adrenalinesettings.lootid);
    thread namespace_b321b11c40ceb45e::function_eddb0aeb3f2d9019(undefined, itembundle, level.adrenalinesettings.lootid, 1);
  }

  if(var_dfa5a04691b3ed99.var_9bea1715f015b0c8 && self.health >= self.maxhealth) {
    var_f707281bd40d9a81 = var_dfa5a04691b3ed99.var_68ad2fc8f9274bf8 ?? 50;
    utility::callsharedfunc(#"health", #"hash_291dc25cfb86af01", self, equipmentref, var_f707281bd40d9a81);
  }

  self.adrenalinepoweractive = 1;

  if(self.health > 0 && self.health < self.maxhealth) {
    callbackparams = {
      #var_ac2192c213bb9582: 1
    };
    callback::callback(#"hash_83a1950e73246811", callbackparams);
    playerhealth::forcehealthregen(self, undefined, callbackparams.var_ac2192c213bb9582);
  }

  gamelogic_mp::sethasdonecombat(self, 1);
  return true;
}

function private function_4f986d42f0da9494(var_69d05cd0785caf1d) {
  self notify(#"hash_149d2871fbb88f67");
  self endon(#"hash_149d2871fbb88f67");
  self endon(#"disconnect");

  if(!callback::exists(#"hash_244314ef9125e636", &function_a34aef984160a893)) {
    callback::add(#"hash_244314ef9125e636", &function_a34aef984160a893);
    callback::add(#"hash_d878d6ba342dc1b", &function_d3c1ffdaa4969af2);
  }

  utility::waittill_any_timeout(2, #"death");
  callback::remove(#"hash_244314ef9125e636", &function_a34aef984160a893);
  callback::remove(#"hash_d878d6ba342dc1b", &function_d3c1ffdaa4969af2);

  if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_95d183c8c1031543") {
    callback::remove(#"hash_42a51c712c475d6", &onfullhealth);
    callback::remove(#"player_damaged", &function_c211e83a78915079);
  }

  if(self.var_149e2992305e7112 >= 2) {
    thread points::doscoreevent(#"double_stim", var_69d05cd0785caf1d);
    self.var_149e2992305e7112 = undefined;
  }

  if(level.adrenalinesettings.var_e0782c1878e8614d == #"hash_95d183c8c1031543") {
    removeadrenaline();
  }
}

function private onequipmenttaken(equipmentref, slot) {
  removeadrenaline();
}

function private removeadrenaline() {
  self notify(#"removeadrenaline");
  self.adrenalinepoweractive = undefined;
  self.var_cf4cee668305d845 = undefined;

  if(self.var_4d4846a416f04721 && self.health - self.var_4d4846a416f04721 >= 10) {
    challenges::function_3d7a169dbae062fb("equip_adrenaline", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.health - self.var_4d4846a416f04721);
  }

  self.var_4d4846a416f04721 = undefined;
  playerhealth::function_bb4ad93e7c8b503(&function_66a1524e828ee51e);
}

function private function_66a1524e828ee51e(amounthealed) {
  var_69d05cd0785caf1d = self.var_e6d8cfcc28a79324["secondary"];

  if(!var_69d05cd0785caf1d) {
    assertmsg("<dev string:x24>");
    return;
  }

  if(isDefined(self.var_cf4cee668305d845)) {
    self.var_cf4cee668305d845 += amounthealed;

    if(self.var_cf4cee668305d845 >= 10) {
      if(getcodegate(#"hash_2a0fdaf2d3f83dd3")) {
        var_302678f9997488d4 = gettime();
        bundle = equipment::function_3637cad9a44ab42("equip_adrenaline");

        if(bundle.var_153f17041a32dd7c > 0) {
          timeout_ms = bundle.var_153f17041a32dd7c * 1000;

          if(isDefined(self.lastdamagedtime) && var_302678f9997488d4 - self.lastdamagedtime < timeout_ms) {
            var_b52c60914e97b097 = 1;
          }
        }

        var_d688e00f6cfaa9e5 = {
          #var_b52c60914e97b097: var_b52c60914e97b097, #equipmentref: "equip_adrenaline", #amounthealed: self.var_cf4cee668305d845, #player: self
        };
        callback::callback(#"hash_5cffa491bb24a913", var_d688e00f6cfaa9e5);
      }

      self.var_cf4cee668305d845 = undefined;
      thread points::doscoreevent(#"hash_2ee002365969d014", var_69d05cd0785caf1d);
    }
  }

  thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, amounthealed, "buff_assists");
}

function private function_3ac491257714db42() {
  removeadrenaline();
}

function private ongameended(params) {
  foreach(player in level.players) {
    if(status_tracking::statusactive(player, player, #"hash_a650256449dd2e95")) {
      player function_3ac491257714db42();
    }
  }
}

function private speedboost(bundle) {
  self notify(#"hash_5cd89780885c2f3");
  self endon(#"hash_5cd89780885c2f3");
  self notify(#"hash_61d980afe5f6f4de");
  self endon(#"disconnect");
  level endon(#"game_ended");

  if(!common::function_8ff835bf23198a0("adrenaline")) {
    common::function_ac4bf3256b2545e3("adrenaline", 0);
  } else {
    common::function_a0f5c85d465c5f0a("adrenaline", 0);
  }

  self.var_923f8270632d115c = 0;

  if(bundle.var_efdf5a135934f2e8) {
    thread function_74c8fe9c0ddc23a();
  }

  self lerpfovbypreset("zombiedefault");
  self setclientomnvar("ui_speedboost_overlay", 0);

  for(i = 0; i < level.adrenalinesettings.var_ee2b8e5bbb1eafba; i++) {
    common::function_473eb5f3e0662540("adrenaline", level.adrenalinesettings.var_8490b6e9e7bd449c);
    self.var_923f8270632d115c += level.adrenalinesettings.var_8490b6e9e7bd449c;
    weapons::updatemovespeedscale();
    wait 0.2;
  }

  wait level.adrenalinesettings.duration;
  self lerpfovbypreset("default_2seconds");

  if(isDefined(level.sharedfuncs[#"super_deadsilence"][#"hash_60bfd404a240812e"])) {
    self[[level.sharedfuncs[#"super_deadsilence"][#"hash_60bfd404a240812e"]]]();
  }

  for(i = 0; i < level.adrenalinesettings.var_8472c8f25aa97105; i++) {
    common::function_473eb5f3e0662540("adrenaline", level.adrenalinesettings.var_eda22c68624dc5a9 * -1);
    self.var_923f8270632d115c -= level.adrenalinesettings.var_eda22c68624dc5a9;
    weapons::updatemovespeedscale();
    wait 0.2;
  }

  common::function_d85a92c557ea5a52("adrenaline");
  weapons::updatemovespeedscale();
  self.var_923f8270632d115c = undefined;
}

function private function_74c8fe9c0ddc23a() {
  if(isDefined(level.sharedfuncs[#"gametype"][#"hash_50796d7d1b7c251a"])) {
    self[[level.sharedfuncs[#"gametype"][#"hash_50796d7d1b7c251a"]]]();
    return;
  }

  self notify(#"hash_78ff16d7864f9a7e");
  self endon(#"disconnect");
  level endon(#"game_ended");
  prevsuit = self.suit;
  var_a06741aa9800b56c = utility::function_e02da4fab371fbcf();
  player::_setsuit(var_a06741aa9800b56c);

  iprintln("<dev string:xab>" + self.suit + "<dev string:xb2>" + prevsuit);

  self endon(#"hash_78ff16d7864f9a7e");
  utility::waittill_any_ents_or_timeout_return(level.adrenalinesettings.duration, self, "death");

  if(self.suit == var_a06741aa9800b56c) {
    if(prevsuit == utility::function_f825237e0eda5adf()) {
      player::_setsuit(prevsuit);
    } else if(prevsuit == var_a06741aa9800b56c) {
      player::_setsuit(prevsuit);
    }
  }

  iprintln("<dev string:xab>" + self.suit);
}

function private onfullhealth(params) {
  playerhealth::function_bb4ad93e7c8b503(&function_66a1524e828ee51e);
  callback::remove(#"hash_42a51c712c475d6", &onfullhealth);
}

function private function_c211e83a78915079(damagedata) {
  if(isbrgamemode() && (damagedata.smeansofdeath == "MOD_TRIGGER_HURT" || damagedata.smeansofdeath == "MOD_UNKNOWN")) {
    return;
  }

  switch (level.adrenalinesettings.var_e0782c1878e8614d) {
    case #"hash_95d183c8c1031543":
    default:
      damagedata.victim playerhealth::function_bb4ad93e7c8b503(&function_66a1524e828ee51e);
      damagedata.victim callback::remove(#"player_damaged", &function_c211e83a78915079);
      break;
    case #"hash_9ffa0ab20d4a8815":
      damagedata.victim thread playerhealth::function_1d5af83d27328bf7(damagedata.victim, 0, level.adrenalinesettings.var_325e62660a466f46);
      break;
  }
}

function private function_f299f0cd4e2178a1(duration) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  if(!callback::exists(#"player_death", &function_41a3b0b744556508)) {
    callback::add(#"player_death", &function_41a3b0b744556508);
  }

  wait duration;

  if(self) {
    function_3b3686c3ffbdecfd();
  }
}

function private function_41a3b0b744556508(params) {
  profilestart();
  params.victim function_3b3686c3ffbdecfd();
  profilestop();
}

function private function_3b3686c3ffbdecfd() {
  profilestart();
  playerhealth::function_bb4ad93e7c8b503(&function_66a1524e828ee51e);
  callback::remove(#"hash_42a51c712c475d6", &onfullhealth);
  callback::remove(#"player_damaged", &function_c211e83a78915079);
  callback::remove(#"player_death", &function_41a3b0b744556508);
  removeadrenaline();
  profilestop();
}

function private function_2f9a54ccc96fd099(deathdata) {
  var_b34c05272986df41 = deathdata.downedby;

  if(!var_b34c05272986df41.var_e9e48c11dfcafd0a || !arraycontains(var_b34c05272986df41.var_e9e48c11dfcafd0a, deathdata.victim)) {
    return;
  }

  victim = deathdata.victim;
  var_b34c05272986df41.var_e9e48c11dfcafd0a = arrayremove(var_b34c05272986df41.var_e9e48c11dfcafd0a, victim);

  if(!var_b34c05272986df41.var_e9e48c11dfcafd0a.size) {
    var_b34c05272986df41.var_e9e48c11dfcafd0a = undefined;
  }

  var_69d05cd0785caf1d = var_b34c05272986df41.var_e6d8cfcc28a79324["secondary"];
  var_b34c05272986df41 thread points::doscoreevent(#"hash_dacd1969cd263815", var_69d05cd0785caf1d);
  var_b34c05272986df41 thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, 1, "buff_kills");
  victim thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, 1, "killed_by", undefined, var_b34c05272986df41);
}

function private function_d3c1ffdaa4969af2(var_14a0e48c721ff4ff) {
  var_b34c05272986df41 = var_14a0e48c721ff4ff.attacker;
  var_b34c05272986df41.var_149e2992305e7112 = (var_b34c05272986df41.var_149e2992305e7112 ?? 0) + 1;

  if(!isDefined(var_b34c05272986df41.var_e9e48c11dfcafd0a)) {
    var_b34c05272986df41.var_e9e48c11dfcafd0a = [];
  }

  var_b34c05272986df41.var_e9e48c11dfcafd0a[var_b34c05272986df41.var_e9e48c11dfcafd0a.size] = var_14a0e48c721ff4ff.victim;
}

function private function_a34aef984160a893(deathdata) {
  attacker = deathdata.attacker;
  victim = deathdata.victim;
  var_c12dab43886044d9 = deathdata.attacker.var_2bee526696230275[#"hash_b028df5cbe70fa3b"];

  if(!isDefined(var_c12dab43886044d9) || attacker == victim) {
    return;
  }

  var_69d05cd0785caf1d = attacker.var_e6d8cfcc28a79324["secondary"];
  attacker thread points::doscoreevent(#"hash_dacd1969cd263815", var_69d05cd0785caf1d);
  attacker.var_ecbbdda6352284db = 1;

  if(!attacker.var_e9e48c11dfcafd0a || !arraycontains(attacker.var_e9e48c11dfcafd0a, victim)) {
    attacker.var_149e2992305e7112 = (attacker.var_149e2992305e7112 ?? 0) + 1;
    attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, 1, "buff_kills");
    attacker telemetry_mp::function_89a5d8fb8ed3a4fe(undefined, attacker, var_c12dab43886044d9, var_69d05cd0785caf1d);
    victim thread gamelogic_mp::threadedsetweaponstatbyname(var_69d05cd0785caf1d, 1, "killed_by", undefined, attacker);
  }
}