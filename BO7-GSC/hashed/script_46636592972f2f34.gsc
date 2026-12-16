/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_46636592972f2f34.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using scripts\common\callbacks;

#namespace sentinel;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_9d3a1e2263faaa27);
}

function function_9d3a1e2263faaa27(params) {
  bundle = level.perkbundles["specialty_sentinel"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_sentinel", &setsentinel, &unsetsentinel);
  }

  if(isDefined(params.var_5109b530c69d18a1)) {
    level[[params.var_5109b530c69d18a1]]("specialty_sentinel", &sentinelonkill);
  }

  var_ec3f9f1b6f06edac = [];

  foreach(scoreeventstruct in bundle.var_ec3f9f1b6f06edac) {
    var_ec3f9f1b6f06edac[var_ec3f9f1b6f06edac.size] = scoreeventstruct.scoreevent;
  }

  level.var_ec3f9f1b6f06edac = var_ec3f9f1b6f06edac;
}

function sentinelonkill(params) {
  if(!self.var_7a44face12042213) {
    return;
  }

  thread points::doscoreevent(#"sentinel_kill_bonus");
}

function function_e70124bb42e890b5(params) {
  if(self.var_7a44face12042213) {
    return;
  }

  if(!arraycontains(level.var_ec3f9f1b6f06edac, params.event)) {
    return;
  }

  self.var_7a44face12042213 = 1;
  bundle = level.perkbundles["specialty_sentinel"];
  var_2c124e2ccc1e8842 = level.sharedfuncs[#"perk"][#"notifyperkbuffactive"];

  if(isDefined(var_2c124e2ccc1e8842)) {
    self[[var_2c124e2ccc1e8842]](bundle, %"hash_64b98a7a0e74cda5");
  }

  thread function_4d94ec7647d9b6d6();
}

function setsentinel() {
  self.var_7a44face12042213 = 0;
  callback::add(#"hash_fa7263897b3164e", &function_e70124bb42e890b5);
}

function unsetsentinel() {
  self.var_7a44face12042213 = 0;
  callback::remove(#"hash_fa7263897b3164e", &function_e70124bb42e890b5);
}

function function_4d94ec7647d9b6d6() {
  self endon(#"death_or_disconnect");
  bundle = level.perkbundles["specialty_sentinel"];
  buffduration = bundle.var_1ba056704c2c2b91 ?? 10;
  wait buffduration;
  self.var_7a44face12042213 = 0;
}