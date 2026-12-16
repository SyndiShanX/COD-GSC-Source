/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_8fe716a3deff381.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace looper;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_cac16087e3f93b6);
}

function function_cac16087e3f93b6(params) {
  bundle = level.perkbundles["specialty_looper"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_looper", &setlooper, &unsetlooper);
  }
}

function setlooper() {
  bundle = level.perkbundles["specialty_looper"];
  self.var_3954d804557beb55 = bundle.var_1e9d79c3b9584677 ?? 999;
  self.var_bbcb5b8525f16f4b[1] = 0;
  self.var_bbcb5b8525f16f4b[2] = 0;
  self.var_bbcb5b8525f16f4b[3] = 0;
  callback::add(#"killstreak_activated", &function_837c8de566c5a461);
}

function unsetlooper() {
  callback::remove(#"killstreak_activated", &function_837c8de566c5a461);
}

function private function_837c8de566c5a461(params) {
  if(!isDefined(self.var_bbcb5b8525f16f4b[params.streakslot])) {
    return;
  }

  self.var_bbcb5b8525f16f4b[params.streakslot]++;

  if(self.var_bbcb5b8525f16f4b[params.streakslot] >= self.var_3954d804557beb55) {
    self setclientomnvar(level.streakglobals.var_4c3d20e7c093163[params.streakslot], 1);
  }
}