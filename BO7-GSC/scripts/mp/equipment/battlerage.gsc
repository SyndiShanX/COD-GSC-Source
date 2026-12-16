/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\battlerage.gsc
***********************************************/

#using scripts\mp\talking_gun.gsc;
#using script_74b851b7aa1ef32d;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\playerhealth;
#using scripts\mp\supers;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\weapon_utility;

#namespace battlerage;

function autoexec battlerage_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_battlerage", undefined, undefined, &function_cbcfa0e1eeb29efe, &function_eeeeed58090ed956, undefined, undefined, undefined, undefined, undefined);
  utility::registersharedfunc(#"battlerage", #"suspendvisionsets", &function_5b4e4bcbeb7dfa07);
  utility::registersharedfunc(#"battlerage", #"resumevisionsets", &function_9d0194c336e5da3c);
  utility::registersharedfunc(#"battlerage", #"onkill", &battlerage_onkill);
  utility::registersharedfunc(#"battlerage", #"beginuse", &function_cbcfa0e1eeb29efe);
  utility::registersharedfunc(#"battlerage", #"gethealthpersec", &function_2e2c7c8247e191f4);
  equipment_mp::registercallback("equip_battlerage", "onFired", &function_122c968e6c2f1404);
  equipment_mp::registercallback("equip_battlerage", "onTake", &function_949d230d9d5d97aa);
  callback::add(#"hash_ff59cb25cd75d51e", &function_bd161ebde68dbeeb);
  utility::registersharedfunc(#"battlerage", #"hash_87e0ce2b2de1b457", &function_19efaee6fff21bf0);
}

function function_cbcfa0e1eeb29efe(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b) {
  self endon(#"disconnect");

  if(!isDefined(var_f49c68f93bbfec91)) {
    var_f49c68f93bbfec91 = 0;
  }

  if(self.var_6dbd23fe2dd5b33b) {
    battlerage_interrupt();
  }

  function_c800fd63679f9b33();
  thread battlerage_beginsuper(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b);
  function_68e6ef5d62d1932a(1);

  if(var_f49c68f93bbfec91 == 2) {
    thread function_2e1765f76a79f684();
    thread battlerage_watchdeath(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b);
  } else if(var_f49c68f93bbfec91 == 4) {
    thread battlerage_watchdeath(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b);
    thread function_4efed612dfe4a011(var_fa82fbddc7f00c6b);
  }

  talking_gun::talkinggun_event(self, #"self_apply");
  return true;
}

function function_122c968e6c2f1404(equipmentref, slot, objweapon) {
  var_e10352703d59ed28 = self.var_6dbd23fe2dd5b33b && self.var_f49c68f93bbfec91 == 1;
  var_9fb91ade156f5b01 = self.var_6dbd23fe2dd5b33b && self.var_f49c68f93bbfec91 != 1;

  if(var_9fb91ade156f5b01) {
    battlerage_interrupt();
  }

  function_c800fd63679f9b33();
  thread function_8f27078a3e911b0e();

  if(var_e10352703d59ed28) {
    defaultduration = getdvarfloat(@ "hash_30001650209bd887", 6) * 1000;
    self.battlerage_endtime = gettime() + defaultduration;
  } else {
    thread function_65a7656a63fc0baa();
    thread function_e0d35e2a70f7d7fb();
    thread function_73a77b9efa618c8f();
  }

  function_68e6ef5d62d1932a(1);
  return true;
}

function private function_68e6ef5d62d1932a(binit) {
  if(binit) {
    self.var_1df4cb162da5b972 = &function_a505cdfba75c83c6;
    self.var_feac7068b038689e = &function_f8a0fd73622e2ee2;
    playerhealth::function_bdfdee3e2bcb10d8(&function_3913721fc81d6e67);
    return;
  }

  self.var_1df4cb162da5b972 = undefined;
  self.var_feac7068b038689e = undefined;
  playerhealth::function_bb4ad93e7c8b503(&function_3913721fc81d6e67);
}

function private function_c800fd63679f9b33() {
  self.var_634f9f77f9f0a718 = undefined;
  self.var_6dbd23fe2dd5b33b = undefined;
  self.var_afb32715efda7852 = undefined;
  self.var_f49c68f93bbfec91 = undefined;
  self.var_7253af70d06e06a = undefined;
}

function battlerage_beginsuper(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b) {
  self endon(#"disconnect");

  if(var_f49c68f93bbfec91 != 2 && var_f49c68f93bbfec91 != 4) {
    superinfo = supers_mp::getcurrentsuper();
    superinfo.usepercent = 0;
  }

  self notify(#"battleRageStart");
  self.var_6dbd23fe2dd5b33b = 1;
  self.var_f49c68f93bbfec91 = var_f49c68f93bbfec91;
  self.var_7253af70d06e06a = var_fa82fbddc7f00c6b;
  self.superkills = 0;
  namespace_5f4bb62dbf67ff87::doonactionscoreevent(1, "battleRageUsed");

  if(getdvarint(@ "hash_5ecbc2e485434bb5", 0)) {
    playerhealth::forcehealthregen(self);
  }

  gamelogic_mp::sethasdonecombat(self, 1);
  thread function_f55d57e5cc636ea0(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b);

  if(getdvarint(@ "hash_8edd6dd73c1d8ae4", 1)) {
    thread function_e7fe18c98eb91c9c();
  }

  var_6c7bdcee9e091717 = var_f49c68f93bbfec91 == 3 || var_f49c68f93bbfec91 == 4 ? 0.05 : 0.2;
  childthread battlerage_visionsetspainsurge(0.5, var_6c7bdcee9e091717);
  regendelay = getdvarfloat(@ "hash_f7ec6896361f0e48", 0);
  playerhealth::function_fd91e6d94cab77e7("battleRage_beginSuper", regendelay);
  challenges::function_a0936b0e5b4550f3("super_battlerage", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  function_e98f448a47c3c6d0();
}

function private function_8f27078a3e911b0e() {
  self notify(#"battleRageStart");
  self.var_6dbd23fe2dd5b33b = 1;
  self.var_f49c68f93bbfec91 = 1;
  self.var_7253af70d06e06a = undefined;
  self.var_32817ca41f80f8aa = 0;
  namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "battleRageUsed");

  if(getdvarint(@ "hash_5ecbc2e485434bb5", 0)) {
    playerhealth::forcehealthregen(self);
  }

  gamelogic_mp::sethasdonecombat(self, 1);
  thread function_d360a74205ba3a5e();

  if(getdvarint(@ "hash_8edd6dd73c1d8ae4", 1)) {
    thread function_e7fe18c98eb91c9c();
  }

  thread battlerage_visionsetspainsurge(0.5, 0.2);
  regendelay = getdvarfloat(@ "hash_f7ec6896361f0e48", 0);
  playerhealth::function_fd91e6d94cab77e7("battleRage_beginSuper", regendelay);
  challenges::function_3d7a169dbae062fb("equip_battlerage", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  function_e98f448a47c3c6d0();
}

function function_f73ea867311dfe58(var_63d10af87acc2b1a) {
  self notify(#"hash_c82bb8ca230ab7bc");

  if(!var_63d10af87acc2b1a) {
    self setscriptablepartstate("battleRageVfx", "off", 0);
  }

  if(!self.var_1f363107fbac2ca) {
    self visionsetnakedforplayer("", 0.5);
  }
}

function function_2e2c7c8247e191f4() {
  var_8155a4f10dac622f = getdvarint(@ "hash_25f7326c9fb11c5b", 0);
  return var_8155a4f10dac622f;
}

function battlerage_onkill(attacker, victim) {
  var_da7932e22db79808 = isDefined(victim) && isPlayer(attacker) && attacker != victim;

  if(isDefined(attacker) && isDefined(victim) && !var_da7932e22db79808) {
    return;
  }

  function_d6bf8a75f4114824();
  self.superkills++;

  if(getdvarint(@ "hash_fa795fa5ac66dd8c", 1)) {
    self notify(#"force_regeneration");
  }

  if(self.var_6dbd23fe2dd5b33b) {
    thread points::doscoreevent(#"super_battlerage_extend");
  }
}

function private function_d6bf8a75f4114824() {
  if(!isDefined(self.var_634f9f77f9f0a718)) {
    self.var_634f9f77f9f0a718 = 0;
  }

  var_d943b991cdc2bf21 = getdvarfloat(@ "hash_7e8c0274f6a1d8ac", 0.01);
  var_97538ebee05f1cef = getdvarfloat(@ "hash_b9c50a6287359eb0", 10);

  if(var_d943b991cdc2bf21 <= 0) {
    return;
  }

  var_5994842eea64448e = self.var_634f9f77f9f0a718 + var_d943b991cdc2bf21;
  var_9224097075ad172d = var_97538ebee05f1cef <= 0;
  var_8e3bed3b73edb8fc = var_5994842eea64448e < var_97538ebee05f1cef;

  if(var_9224097075ad172d || var_8e3bed3b73edb8fc) {
    self.var_634f9f77f9f0a718 += var_d943b991cdc2bf21;
    supers_mp::function_55f1ba3202014e0b(var_d943b991cdc2bf21);
  } else {
    var_255baa54152e9223 = var_97538ebee05f1cef - self.var_634f9f77f9f0a718;
    var_255baa54152e9223 = max(var_255baa54152e9223, 0);

    if(var_255baa54152e9223 <= 0) {
      return;
    }

    self.var_634f9f77f9f0a718 += var_255baa54152e9223;
    supers_mp::function_55f1ba3202014e0b(var_255baa54152e9223);
  }

  assert(self.var_634f9f77f9f0a718 <= var_97538ebee05f1cef || var_9224097075ad172d);
}

function private function_b2a07619756b1568() {
  var_dfa032887c2f487a = getdvarint(@ "hash_e2b1912f2da8b4b5", 0.2);
  var_b9569622dddfa871 = var_dfa032887c2f487a > 0;
  var_5ff433ba24c3edd7 = getdvarint(@ "hash_a5dd59d7c6441104", 0);

  if(var_5ff433ba24c3edd7 <= 0) {
    return;
  }

  if(var_b9569622dddfa871) {
    function_5cfeaff55bb4378c(var_5ff433ba24c3edd7);
    return;
  }

  function_2cba5a0839837895(var_5ff433ba24c3edd7);
}

function private function_5cfeaff55bb4378c(incomingheal) {
  basemaxhealth = getmatchrulesdata("commonOption", "maxHealth");
  var_2c2f676d156e87d4 = getdvarfloat(@ "hash_e2b1912f2da8b4b5", 0.2);
  var_842ed535b26bf6bd = basemaxhealth + basemaxhealth * var_2c2f676d156e87d4;

  if(self.health + incomingheal > basemaxhealth) {
    self.maxhealth = var_842ed535b26bf6bd;
  }

  function_2cba5a0839837895(incomingheal);

  if(function_2d78351667fd8a3d()) {
    thread battlerage_monitoroverheal();
  }
}

function private function_2cba5a0839837895(incomingheal) {
  self.health = int(min(self.maxhealth, self.health + incomingheal));
  function_18baf8431118039c(0.5, 0.5);
}

function private function_2d78351667fd8a3d() {
  basemaxhealth = getmatchrulesdata("commonOption", "maxHealth");
  return self.maxhealth > basemaxhealth;
}

function private battlerage_monitoroverheal() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  self notify(#"battlerage_monitoroverheal");
  self endon(#"battlerage_monitoroverheal");

  while(function_2d78351667fd8a3d()) {
    waitframe();
  }

  function_d738b5c7c1b66ba();
}

function function_eeeeed58090ed956(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b, var_abaa6c7e7ab2cc0f) {
  if(!self.var_6dbd23fe2dd5b33b) {
    return;
  }

  if(getdvarint(@ "vortex_playlist", 0)) {
    if(weapon::isminigunweapon(self getcurrentweapon()) && !killstreak::isjuggernaut()) {
      if(isDefined(self getcurrentweapon()) && self getcurrentweapon() hasattachment("ammo_762n_vortex")) {
        return;
      }
    }
  }

  if(!isDefined(var_f49c68f93bbfec91)) {
    var_f49c68f93bbfec91 = 0;
  }

  if(var_f49c68f93bbfec91 != self.var_f49c68f93bbfec91) {
    return;
  }

  if(var_f49c68f93bbfec91 == 4 && var_fa82fbddc7f00c6b != self.var_7253af70d06e06a) {
    return;
  }

  self notify(#"hash_89c6f8707c9326a3");
  function_f73ea867311dfe58();
  self.var_6dbd23fe2dd5b33b = undefined;
  self.var_f49c68f93bbfec91 = undefined;
  self.var_7253af70d06e06a = undefined;
  self.superkills = undefined;
  function_d738b5c7c1b66ba();
  var_6852219d9be3d044 = getdvarint(@ "hash_55316648a7be13d", 0);
  var_60ea1fb2c3911d86 = getdvarint(@ "hash_cf91c5d3c93671ad", 0);

  if(isDefined(self.var_634f9f77f9f0a718)) {
    challenges::function_a0936b0e5b4550f3("super_battlerage", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), int(round(self.var_634f9f77f9f0a718)));
  }

  if(!var_abaa6c7e7ab2cc0f && !level.gameended && player::isaliveandnotinlaststand(self)) {
    function_db617173332bb681(var_6852219d9be3d044, var_60ea1fb2c3911d86);
  }

  function_c800fd63679f9b33();
  function_b327ba547660533b();
  function_68e6ef5d62d1932a(0);
  playerhealth::function_b1fb4d148779580e("battleRage_beginSuper");
}

function function_fdcb123f95f99584(var_abaa6c7e7ab2cc0f) {
  if(getdvarint(@ "vortex_playlist", 0)) {
    if(weapon::isminigunweapon(self getcurrentweapon()) && !killstreak::isjuggernaut()) {
      if(isDefined(self getcurrentweapon()) && self getcurrentweapon() hasattachment("ammo_762n_vortex")) {
        return;
      }
    }
  }

  self notify(#"hash_89c6f8707c9326a3");

  if(!self.var_6dbd23fe2dd5b33b || self.var_f49c68f93bbfec91 != 1) {
    return;
  }

  function_f73ea867311dfe58();

  if(isDefined(self.var_634f9f77f9f0a718) || isDefined(self.var_32817ca41f80f8aa)) {
    challenges::function_3d7a169dbae062fb("equip_battlerage", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.var_32817ca41f80f8aa);
  }

  self.var_6dbd23fe2dd5b33b = undefined;
  self.var_f49c68f93bbfec91 = undefined;
  self.var_7253af70d06e06a = undefined;
  self.superkills = undefined;
  self.var_32817ca41f80f8aa = undefined;
  var_dfa032887c2f487a = getdvarint(@ "hash_e2b1912f2da8b4b5", 0.2);
  var_b9569622dddfa871 = var_dfa032887c2f487a > 0;

  if(var_b9569622dddfa871) {
    function_d738b5c7c1b66ba();
  }

  var_6852219d9be3d044 = getdvarint(@ "hash_55316648a7be13d", 0);
  var_60ea1fb2c3911d86 = getdvarint(@ "hash_cf91c5d3c93671ad", 0);
  self.battlerage_endtime = undefined;
  self.var_634f9f77f9f0a718 = undefined;

  if(!var_abaa6c7e7ab2cc0f && !level.gameended && player::isaliveandnotinlaststand(self)) {
    function_db617173332bb681(var_6852219d9be3d044, var_60ea1fb2c3911d86);
  }

  function_c800fd63679f9b33();
  function_b327ba547660533b();
  function_68e6ef5d62d1932a(0);
  playerhealth::function_b1fb4d148779580e("battleRage_beginSuper");
}

function function_949d230d9d5d97aa(equipmentref, slot) {
  self notify(#"hash_61d30df8185e3dc2");
}

function private battlerage_interrupt() {
  assert(self.var_6dbd23fe2dd5b33b, "<dev string:x24>");
  var_abaa6c7e7ab2cc0f = 1;

  if(self.var_f49c68f93bbfec91 == 1) {
    function_fdcb123f95f99584(var_abaa6c7e7ab2cc0f);
    return;
  }

  function_eeeeed58090ed956(self.var_f49c68f93bbfec91, self.var_7253af70d06e06a, var_abaa6c7e7ab2cc0f);
}

function private function_db617173332bb681(var_29dd6332be410fab, blocksprint) {
  if(var_29dd6332be410fab) {
    endhealth = self.maxhealth * 0.2;

    if(self.health > endhealth) {
      var_32c4474b7e5e174d = self.health - endhealth;
      self dodamage(var_32c4474b7e5e174d, self.origin, self, self, "MOD_TRIGGER_HURT", undefined, "torso_upper");
    }
  }

  if(player::isreallyalive(self) && blocksprint) {
    thread function_1748a812731d5ed();
  }
}

function private function_1748a812731d5ed() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  val::set("battleRage", "sprint", 0);
  val::set("battleRage", "supersprint", 0);
  utility::waittill_any_timeout(5, "battleRageStart");
  val::reset_all("battleRage");
}

function private function_f55d57e5cc636ea0(var_f49c68f93bbfec91, var_7253af70d06e06a) {
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  level utility::waittill_any("game_ended", "prematch_cleanup");
  thread function_eeeeed58090ed956(var_f49c68f93bbfec91, var_7253af70d06e06a);
}

function private function_d360a74205ba3a5e() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  level utility::waittill_any("game_ended", "prematch_cleanup");
  thread function_fdcb123f95f99584();
}

function private battlerage_watchdeath(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b) {
  self endon(#"disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  level endon(#"game_ended");
  self waittill(#"death");
  thread function_eeeeed58090ed956(var_f49c68f93bbfec91, var_fa82fbddc7f00c6b);
}

function private function_73a77b9efa618c8f() {
  self endon(#"disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  level endon(#"game_ended");
  self waittill(#"death");
  thread function_fdcb123f95f99584();
}

function private function_4637a3c2f0acdf7b() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_57c7473e6cac95f4");
  hipfireforced = 0;

  while(true) {
    healthpercent = clamp(self.health / self.maxhealth, 0.22, 1);
    self setmovespeedscale(healthpercent);

    if(healthpercent <= 0.3 && !hipfireforced) {
      self notify(#"hash_3aab716aa27d225d");
      hipfireforced = 1;
    }

    waitframe();
  }
}

function private function_6c83bfb330e3a232(deployweaponname) {
  self endon(#"death_or_disconnect");

  if(!isDefined(deployweaponname)) {
    return 0;
  }

  objweapon = makeweapon(deployweaponname);
  inventory_utility::_takeweapon(objweapon);
}

function private function_d75b04f1e4451eb4(deployweaponname) {
  self endon(#"death_or_disconnect");
  objweapon = makeweapon(deployweaponname);
  result = weapon_utility::giveandfireoffhandreliable(objweapon);
  return result;
}

function private function_d738b5c7c1b66ba() {
  var_89d257c0eb008a82 = getmatchrulesdata("commonOption", "maxHealth");

  if(self.maxhealth != var_89d257c0eb008a82 && !self.isjuggernaut) {
    self.maxhealth = var_89d257c0eb008a82;
    function_29c23debfb43e6ef();
    return true;
  }

  return false;
}

function private function_29c23debfb43e6ef() {
  self.health = int(clamp(self.health, 0, self.maxhealth));
}

function private function_e98f448a47c3c6d0() {
  perk::giveperk("specialty_blastshield");
  perk::giveperk("specialty_tac_resist");

  if(getdvarint(@ "hash_18cd69f9e0e0c0f9", 0) || isbrgamemode()) {
    perk::giveperk("specialty_battlerage_reduce_damage");
  }
}

function private function_b327ba547660533b() {
  if(isDefined(self.perks["specialty_blastshield"])) {
    perk::removeperk("specialty_blastshield");
  }

  if(isDefined(self.perks["specialty_tac_resist"])) {
    perk::removeperk("specialty_tac_resist");
  }

  if(isDefined(self.perks["specialty_battlerage_reduce_damage"])) {
    perk::removeperk("specialty_battlerage_reduce_damage");
  }
}

function private function_e7fe18c98eb91c9c() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");

  while(true) {
    wait 0.1;

    if(isDefined(self)) {
      self refreshsprinttime();
    }
  }
}

function private function_83cc42bf8e9b5a11(var_4f4e0014d3ea3975, var_81dd2aad8a11f979) {
  if(!isDefined(var_4f4e0014d3ea3975)) {
    return 0;
  }

  if(self.var_6dbd23fe2dd5b33b && var_81dd2aad8a11f979) {
    if(var_4f4e0014d3ea3975) {
      function_f73ea867311dfe58(1);
    } else {
      function_18baf8431118039c(0.5, 0.5);
    }
  }

  self.var_1f363107fbac2ca = var_4f4e0014d3ea3975;
}

function function_5b4e4bcbeb7dfa07() {
  function_83cc42bf8e9b5a11(1, 1);
}

function function_9d0194c336e5da3c() {
  function_83cc42bf8e9b5a11(0, 1);
}

function private battlerage_visionsetspainsurge(fblendtime, var_8f643fef3f8a5b54) {
  self notify(#"hash_c82bb8ca230ab7bc");
  self endon(#"hash_c82bb8ca230ab7bc");
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  self earthquakeforplayer(0.3, fblendtime, self.origin, 50);

  if(!self.var_1f363107fbac2ca) {
    self visionsetnakedforplayer("battlerage-low-health", fblendtime);
  }

  if(!player::isinlaststand(self)) {
    self playlocalsound("plr_breath_pain_init");
  }

  wait var_8f643fef3f8a5b54;
  self setscriptablepartstate("battleRageVfx", "vfx_start", 0);
  function_18baf8431118039c(0.5, 0.5);
}

function private function_18baf8431118039c(var_99a25f438b1a4613, var_2519709721c06e48) {
  if(self.var_1f363107fbac2ca) {
    return 0;
  }

  if(self.health <= 0) {
    return;
  }

  var_1255cfda9dbcb4ef = self.health / self.maxhealth;

  if(var_1255cfda9dbcb4ef < 0.9) {
    self visionsetnakedforplayer("battlerage-low-health", var_99a25f438b1a4613);
  }

  if(var_1255cfda9dbcb4ef >= 0.9) {
    self visionsetnakedforplayer("battlerage-full-health", var_2519709721c06e48);
  }
}

function function_a505cdfba75c83c6() {
  function_18baf8431118039c(0.5, 0.5);
}

function function_3913721fc81d6e67(amounthealed) {
  function_18baf8431118039c(0.5, 0.5);
}

function function_f8a0fd73622e2ee2() {
  function_18baf8431118039c(0.5, 0.5);
}

function function_bd161ebde68dbeeb() {
  function_18baf8431118039c(0.5, 0.5);
}

function function_65a7656a63fc0baa() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  level endon(#"game_ended");
  defaultduration = getdvarfloat(@ "hash_30001650209bd887", 6) * 1000;
  self.battlerage_endtime = int(gettime() + defaultduration);

  while(gettime() < self.battlerage_endtime) {
    wait 0.25;
  }

  thread function_fdcb123f95f99584();
}

function function_e0d35e2a70f7d7fb() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");

  while(true) {
    self waittill(#"killed_enemy");
    function_dd0df5b8eeb7a712();
    self.var_32817ca41f80f8aa++;

    if(self.var_6dbd23fe2dd5b33b) {
      thread points::doscoreevent(#"equip_battlerage_extend");
    }
  }
}

function function_19efaee6fff21bf0(istactical) {
  if(istactical) {
    function_dd0df5b8eeb7a712();
    return;
  }

  function_d6bf8a75f4114824();
}

function function_dd0df5b8eeb7a712() {
  if(!isDefined(self.var_634f9f77f9f0a718)) {
    self.var_634f9f77f9f0a718 = 0;
  }

  var_d943b991cdc2bf21 = getdvarfloat(@ "hash_7e8c0274f6a1d8ac", 0.01);
  var_97538ebee05f1cef = getdvarfloat(@ "hash_b9c50a6287359eb0", 10);

  if(var_d943b991cdc2bf21 <= 0) {
    return;
  }

  var_5994842eea64448e = self.var_634f9f77f9f0a718 + var_d943b991cdc2bf21;
  var_9224097075ad172d = var_97538ebee05f1cef <= 0;
  var_8e3bed3b73edb8fc = var_5994842eea64448e < var_97538ebee05f1cef;

  if(var_9224097075ad172d || var_8e3bed3b73edb8fc) {
    self.var_634f9f77f9f0a718 += var_d943b991cdc2bf21;
    self.battlerage_endtime += var_d943b991cdc2bf21 * 1000;
  } else {
    var_255baa54152e9223 = var_97538ebee05f1cef - self.var_634f9f77f9f0a718;
    var_255baa54152e9223 = max(var_255baa54152e9223, 0);

    if(var_255baa54152e9223 > 0) {
      self.var_634f9f77f9f0a718 += var_255baa54152e9223;
      self.battlerage_endtime += var_255baa54152e9223 * 1000;
    }
  }

  if(getdvarint(@ "hash_fa795fa5ac66dd8c", 1)) {
    self notify(#"force_regeneration");
  }

  assert(self.var_634f9f77f9f0a718 <= var_97538ebee05f1cef || var_9224097075ad172d);
}

function function_2e1765f76a79f684() {
  self endon(#"death_or_disconnect");
  self endon(#"killed_player");
  self endon(#"stopped_self_revive");
  self endon(#"hash_89c6f8707c9326a3");
  level endon(#"game_ended");
  var_e4e89e6a84a566c9 = level.superglobals.staticsuperdata["super_battlerage"];
  var_db5704f9e45e3b90 = var_e4e89e6a84a566c9.usetime;
  secondselapsed = 0;
  self waittill(#"last_stand_revived");
  self playlocalsound("plr_breath_pain_init");

  while(secondselapsed < var_db5704f9e45e3b90) {
    if(secondselapsed >= var_db5704f9e45e3b90) {
      break;
    }

    if(!player::isaliveandnotinlaststand(self) && secondselapsed > 0) {
      break;
    }

    waitframe();
    secondselapsed += level.framedurationseconds;
  }

  thread function_eeeeed58090ed956(2);
}

function function_76e76e836599e978() {
  thread battlerage_visionsetspainsurge(0.5, 0.2);
}

function function_4efed612dfe4a011(var_fa82fbddc7f00c6b) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_89c6f8707c9326a3");
  var_ac1be39197afde56 = getentbynum(var_fa82fbddc7f00c6b);

  if(!isDefined(var_ac1be39197afde56) || var_ac1be39197afde56.team != self.team) {
    return;
  }

  while(true) {
    self waittill(#"killed_enemy");

    if(getdvarint(@ "hash_fa795fa5ac66dd8c", 1)) {
      self notify(#"force_regeneration");
    }

    thread points::doscoreevent(#"super_battlerage_extend");

    if(isDefined(var_ac1be39197afde56) && var_ac1be39197afde56.var_6dbd23fe2dd5b33b && var_ac1be39197afde56.var_f49c68f93bbfec91 == 3) {
      var_ac1be39197afde56 function_d6bf8a75f4114824();
    }
  }
}