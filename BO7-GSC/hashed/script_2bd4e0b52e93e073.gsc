/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bd4e0b52e93e073.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;

#namespace bombardment_gas;

function autoexec main() {
  utility::flag_init("bombardment_gas_initialized");
  killstreak_shared::registerkillstreakinitfunction(getxhash("bombardment_gas"), &init);
}

function init() {
  namespace_9d8e359c3b1041e5::registerkillstreaksharedfunc("bombardment_gas", &function_e9e643f2f37e4ac5);
  bundle = level.streakglobals.streakbundles["bombardment_gas"];
  utility::flag_set("bombardment_gas_initialized");
  thread function_ca7642ac3cd22d57(bundle);
}

function function_ca7642ac3cd22d57(bundle) {
  while(!utility::flag_exist("bombardment_common_initialized") || !utility::flag("bombardment_common_initialized")) {
    waitframe();
  }

  utility::callsharedfunc(#"hash_991025bf19406b8a", #"register", "bombardment_gas", bundle.bcdata, &function_9e17699244861696, &function_cb413cc7d1b83efb);

  if(utility::callsharedfunc(#"gas", #"hash_43bf0d88a1c3c9b8", bundle)) {
    gasbundle = getscriptbundle(bundle.gassettings);

    if(!utility::callsharedfunc(#"gas", #"hash_72b9083857205f79", "bombardment_gas")) {
      utility::callsharedfunc(#"gas", #"hash_b1acc2201b601807", "bombardment_gas", gasbundle);
    }
  }
}

function function_9e17699244861696(streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  bcdata = streakinfo.bundle.bcdata;
  var_eecf95ece1804abb = bcdata.var_194854519aefd830;
  var_3013d5773ca1f3c0 = function_3c618cb17219ea2c(streakinfo, var_e563c7b55d6eb727, var_56aff40dfda39956);
  playerangles = streakinfo.var_37a67976b515ddf;
  var_41bd6d69932e1440 = streakinfo.bundle.var_d99ac5958c933355 ?? 300;
  angle = 360 / var_eecf95ece1804abb * var_3013d5773ca1f3c0 + playerangles[1];
  x = var_ff2c40cf5f0d3cc8[0] + var_d0b84b2215b34610 * cos(angle);
  y = var_ff2c40cf5f0d3cc8[1] + var_d0b84b2215b34610 * sin(angle);
  t = (var_d0b84b2215b34610 + var_41bd6d69932e1440 * var_e563c7b55d6eb727) / var_d0b84b2215b34610;
  finalpoint = ((1 - t) * var_ff2c40cf5f0d3cc8[0] + t * (x, y, var_ff2c40cf5f0d3cc8[2])[0], (1 - t) * var_ff2c40cf5f0d3cc8[1] + t * (x, y, var_ff2c40cf5f0d3cc8[2])[1], 0);
  return (finalpoint[0], finalpoint[1], var_ff2c40cf5f0d3cc8[2]);
}

function function_3c618cb17219ea2c(streakinfo, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  bcdata = streakinfo.bundle.bcdata;
  var_eecf95ece1804abb = bcdata.var_194854519aefd830;

  if(!isDefined(streakinfo.var_bfdb279bcb573687)) {
    streakinfo.var_bfdb279bcb573687 = [];
  }

  if(!streakinfo.var_bfdb279bcb573687[var_e563c7b55d6eb727]) {
    availableindexes = [];

    for(i = 0; i < var_eecf95ece1804abb; i++) {
      availableindexes[availableindexes.size] = i;
    }

    var_4d0b6d3a9c9710e7 = [];

    for(i = 0; i < var_eecf95ece1804abb; i++) {
      index = utility::array_random(availableindexes);
      var_4d0b6d3a9c9710e7[var_4d0b6d3a9c9710e7.size] = index;
      availableindexes = arrayremove(availableindexes, index);
    }

    streakinfo.var_bfdb279bcb573687[var_e563c7b55d6eb727] = var_4d0b6d3a9c9710e7;
  }

  return streakinfo.var_bfdb279bcb573687[var_e563c7b55d6eb727][var_56aff40dfda39956];
}

function function_cb413cc7d1b83efb(pos, streakinfo, missile) {
  thread function_8388f06847231eda(pos, streakinfo);
}

function function_8388f06847231eda(pos, streakinfo) {
  bundle = level.streakglobals.streakbundles["bombardment_gas"];
  gassettings = getscriptbundlefieldvalues(bundle.gassettings, [#"duration", #"radius", #"height"]);
  var_2cf49c620396dd3c = utility::getsharedfunc(#"gas", #"hash_87b583f48f67914e");
  trigger = [[var_2cf49c620396dd3c]]("bombardment_gas", pos, self, self.team, gassettings.duration, 1, gassettings.radius, gassettings.height, undefined, streakinfo);

  if(getdvarint(@ "hash_8b17514ed1412081", 0)) {
    thread function_6c07e8d852573aa1(trigger, gassettings.duration);
  }

  var_5e5035b07519bfa8 = spawnscriptable(bundle.var_bbc749bbd5a4c701 ?? "wz_bombardment_gas", trigger.origin, trigger.angles);
  mapcircle = spawnquestcircle("NovaGas_Br", trigger.origin[0], trigger.origin[1], trigger.radius, self);
  mapcircle show();
  trigger waittill(#"death");
  var_5e5035b07519bfa8 freescriptable();
  var_5e5035b07519bfa8 notify(#"death");
  mapcircle delete();
}

function private function_6c07e8d852573aa1(trigger, duration) {
  trigger endon(#"death");
  radius = trigger.radius;
  height = trigger.height;
  durationms = duration * 1000;
  elapsedtime = 0;
  var_fcc09246ffb62bb7 = getframeduration();

  while(elapsedtime < durationms) {
    cylinder(trigger.origin, trigger.origin + (0, 0, height), radius);
    waitframe();
    elapsedtime += var_fcc09246ffb62bb7;
  }
}

function function_a0507dd99433a3ac() {
  streakinfo = namespace_9d8e359c3b1041e5::createstreakinfosharedfunc("bombardment_gas", self);
  return function_e9e643f2f37e4ac5(streakinfo);
}

function function_e9e643f2f37e4ac5(streakinfo) {
  return utility::callsharedfunc(#"hash_991025bf19406b8a", #"use", streakinfo);
}