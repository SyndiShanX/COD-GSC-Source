/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\shellshock_utility.gsc
*************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\utility;
#using scripts\common\values;

#namespace shellshock_utility;

function init() {
  level._effect["melee_spray"] = loadfxasset(level.gamemodebundle.var_a6fad0bfb41724f5);
  level._effect["melee_spray_3d"] = loadfxasset(level.gamemodebundle.var_7769079bc3899d62);
  level.enableshellshockfunc = &enableshellshockfunc;
  level.disableshellshockfunc = &disableshellshockfunc;
  level.shockpriorities = [];
  level.shockpriorities[#"top"] = 0;
  level.shockpriorities[#"flash"] = 1;
  level.shockpriorities[#"stun"] = 2;
  level.shockpriorities[#"gas"] = 3;
  level.shockpriorities[#"poison"] = 4;
  level.shockpriorities[#"explosion"] = 5;
  level.shockpriorities[#"damage"] = 6;
  level.shockpriorities[#"bottom"] = 7;
  level.shockinterruptdelayfuncs[#"top"] = &shellshock_interruptdelayfunc;
  level.shockinterruptdelayfuncs[#"flash"] = &shellshock_flashinterruptdelayfunc;
  level.shockinterruptdelayfuncs[#"stun"] = &shellshock_stuninterruptdelayfunc;
  level.shockinterruptdelayfuncs[#"gas"] = &shellshock_gasinterruptdelayfunc;
  level.shockinterruptdelayfuncs[#"poison"] = &shellshock_gasinterruptdelayfunc;
  level.shockinterruptdelayfuncs[#"explosion"] = &shellshock_interruptdelayfunc;
  level.shockinterruptdelayfuncs[#"damage"] = &shellshock_damageinterruptdelayfunc;
  level.shockinterruptdelayfuncs[#"bottom"] = &shellshock_nointerruptdelayfunc;
}

function _shellshock(name, category, duration, animationresponse, interruptdelayms) {
  if(!isDefined(interruptdelayms)) {
    if(isDefined(level.shockinterruptdelayfuncs[category])) {
      interruptdelayms = [[level.shockinterruptdelayfuncs[category]]](name, duration);

      if(!isDefined(interruptdelayms)) {
        assertmsg("<dev string:x24>" + getxhashsourcename(name) + "<dev string:x44>" + getxhashsourcename(category) + "<dev string:x54>");
        interruptdelayms = 0;
      }
    } else {
      assertmsg("<dev string:x69>" + getxhashsourcename(category) + "<dev string:x9f>");
      interruptdelayms = 0;
    }
  }

  var_a14652a58d8856be = gettime() + interruptdelayms;

  if(category != "top") {
    if(!val::get("shellshock")) {
      return 0;
    }
  }

  if(isDefined(self.shockcategory)) {
    curpriority = level.shockpriorities[self.shockcategory];
    newpriority = level.shockpriorities[category];

    if(!isDefined(newpriority)) {
      assert(isDefined(level.shockpriorities), "<dev string:xa1>");
      assert(isxhash(category), "<dev string:xd6>");
      assert(isDefined(level.shockpriorities[category]), "<dev string:x10f>");
      newpriority = 0;
    }

    if(newpriority > curpriority) {
      if(gettime() < self.shockinterrupttime) {
        return 0;
      }
    } else if(newpriority == curpriority) {
      if(var_a14652a58d8856be < self.shockinterrupttime) {
        return 0;
      }
    }
  }

  self.shockname = name;
  self.shockcategory = category;
  self.shockinterrupttime = var_a14652a58d8856be;
  assert(isxhashasset(self.shockname));
  var_1be66dbfcdfae631 = 0;

  if(isDefined(self.perks["specialty_dauntless"]) || self.perks["specialty_poise_stagger_immunity"] || self.var_b4300d21ff2d6a8e) {
    var_1be66dbfcdfae631 = 1;
  }

  if(isDefined(animationresponse)) {
    self shellshock(name, duration, animationresponse, var_1be66dbfcdfae631);
  } else {
    self shellshock(name, duration, 0, var_1be66dbfcdfae631);
  }

  thread shellshock_cleanup(duration);
}

function private shellshock_cleanup(duration) {
  self notify(#"hash_f045ad0473abce11");
  self endon(#"hash_f045ad0473abce11");
  self endon(#"disconnect");
  self endon(#"_stopshellshock");
  wait duration;
  self.shockname = undefined;
  self.shockcategory = undefined;
  self.shockinterrupttime = undefined;
}

function _stopshellshock(fromdeath) {
  if(!isDefined(self)) {
    return;
  }

  self notify(#"_stopshellshock");

  if(!fromdeath) {
    self stopshellshock();
  }

  self.shockname = undefined;
  self.shockcategory = undefined;
  self.shockinterrupttime = undefined;
}

function enableshellshockfunc() {}

function disableshellshockfunc() {
  _stopshellshock(namespace_9d8e359c3b1041e5::isalivesharedfunc());
}

function shellshock_interruptdelayfunc(name, duration) {
  return 250;
}

function shellshock_flashinterruptdelayfunc(name, duration) {
  interruptdelay = undefined;

  switch (name) {
    case % "flash_grenade_mp":
      if(utility::issharedfuncdefined(#"shellshock", #"flashinterruptdelayfunc")) {
        interruptdelay = [[utility::getsharedfunc(#"shellshock", #"flashinterruptdelayfunc")]](duration);
      }

      break;
    default:
      assertmsg("<dev string:x188>");
      break;
  }

  return interruptdelay;
}

function shellshock_stuninterruptdelayfunc(name, duration) {
  interruptdelay = undefined;

  switch (name) {
    case % "hash_100dc26b14e0f9f":
    case % "rex_akilo_radiation_wave":
    case % "zm_ai_callisto_stun_shock":
    case % "sound_veil_reduced_mp":
    case % "concussion_grenade_mp":
    case % "hash_2c54c3375bf797cb":
    case % "concussion_grenade_tac_mask_mp":
    case % "sound_veil_mp":
    case % "concussion_grenade_flashed_mp":
    case % "emp":
    case % "rex_poison_mp":
    case % "hash_56e9bc574acd9d63":
    case % "suppression_rounds_mp":
    case % "bomb_stun_mp":
    case % "hash_6a0f96eeec41b5b6":
    case % "hash_6a78e0ea87d21472":
    case % "hash_6a78e1ea87d21625":
    case % "hash_7086cdd1816e7832":
    case % "sat_concussion_grenade_mp":
      if(utility::issharedfuncdefined(#"shellshock", #"concussioninterruptdelayfunc")) {
        interruptdelay = [[utility::getsharedfunc(#"shellshock", #"concussioninterruptdelayfunc")]](duration);
      }

      break;
    case % "thermobaric_grenade":
      if(utility::issharedfuncdefined(#"thermobaric_grenade", #"thermobaric_shellshock_interrupt_delay")) {
        interruptdelay = [[utility::getsharedfunc(#"thermobaric_grenade", #"thermobaric_shellshock_interrupt_delay")]](duration);
      }

      break;
    default:
      assertmsg("<dev string:x1c8>");
      break;
  }

  return interruptdelay;
}

function shellshock_gasinterruptdelayfunc(name, duration) {
  interruptdelay = undefined;

  switch (name) {
    case % "gas_grenade_light_mp":
    case % "gas_grenade_heavy_mp":
      if(utility::issharedfuncdefined(#"shellshock", #"gasinterruptdelayfunc")) {
        interruptdelay = [[utility::getsharedfunc(#"shellshock", #"gasinterruptdelayfunc")]](duration);
      }

      break;
    default:
      interruptdelay = shellshock_interruptdelayfunc(duration);
      break;
  }

  return interruptdelay;
}

function shellshock_damageinterruptdelayfunc(name, duration) {
  interruptdelay = undefined;

  switch (name) {
    case % "last_stand_mp":
      if(utility::issharedfuncdefined(#"shellshock", #"laststandinterruptdelayfunc")) {
        interruptdelay = [[utility::getsharedfunc(#"shellshock", #"laststandinterruptdelayfunc")]](duration);
      }

      break;
    default:
      interruptdelay = shellshock_interruptdelayfunc(duration);
      break;
  }

  return interruptdelay;
}

function shellshock_nointerruptdelayfunc(name, duration) {
  return false;
}

function bloodmeleeeffect(objweapon, position) {
  self endon(#"disconnect");

  if(!isdismembermentenabled()) {
    return;
  }

  scriptablestate = usescriptablemeleeblood(objweapon);

  if(isDefined(scriptablestate)) {
    thread activatemeleeblood(scriptablestate);
    return;
  }

  if(!function_ddf16b3ce5089ee()) {
    string_array = ["death", "disconnect"];

    if(isDefined(position)) {
      thread play_fx_with_entity(level._effect["melee_spray_3d"], string_array, 1.5, position);
      return;
    }

    thread play_fx_with_entity(level._effect["melee_spray"], string_array, 1.5, self getEye());
  }
}

function usescriptablemeleeblood(objweapon) {
  if(!(isDefined(objweapon) && isDefined(objweapon.receiver))) {
    return;
  }

  if(function_533fe8b97a62433f(objweapon)) {
    return "bloodFXNova";
  }

  if(isdoomchainsaw(objweapon)) {
    return "bloodFXDoom";
  }

  if(objweapon.receiver == "iw9_me_sword01") {
    return "bloodFX";
  }

  return;
}

function function_533fe8b97a62433f(weapon) {
  if(!isDefined(weapon)) {
    return false;
  }

  if(!(isDefined(weapon.basename) && isDefined(weapon.variantid))) {
    return false;
  }

  if(weapon.basename == "iw9_me_sword01_mp" && weapon.variantid == 2) {
    return true;
  }

  return false;
}

function isdoomchainsaw(weapon) {
  if(isDefined(weapon) && isDefined(weapon.receiver)) {
    if(weapon.receiver == "rec_pickaxe" && weapon.receivervarindex == 2) {
      return true;
    }
  }

  return false;
}

function activatemeleeblood(state) {
  self endon(#"disconnect");
  self setscriptablepartstate("meleeBlood", state);
  waitframe();
  waitframe();
  self setscriptablepartstate("meleeBlood", "neutral");
}

function play_fx_with_entity(fx, string_array, timeout, position) {
  var_7841cb48614d9df4 = namespace_9d8e359c3b1041e5::spawnfxforclientsharedfunc(fx, position, self);
  triggerfx(var_7841cb48614d9df4);
  var_7841cb48614d9df4 namespace_9d8e359c3b1041e5::setfxkilldefondeletesharedfunc();
  utility::waittill_any_in_array_or_timeout(string_array, timeout);

  if(isDefined(var_7841cb48614d9df4)) {
    var_7841cb48614d9df4 delete();
  }
}