/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74b851b7aa1ef32d.gsc
**********************************************/

#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using scripts\mp\rank;

#namespace namespace_5f4bb62dbf67ff87;

function private function_f482ff1e68806249() {
  if(!isDefined(level.var_c31eb6603024ac6a)) {
    level.var_c31eb6603024ac6a = {};
  }

  level.var_c31eb6603024ac6a.var_8be86592ab40d9e4 = getdvarint(hashcat(@ "scr_", game_utility::getgametype(), "_disable_onactionscoreevents"), 0) == 1;
  return level.var_c31eb6603024ac6a.var_8be86592ab40d9e4;
}

function doonactionscoreevent(eventtype, eventname, cooldown, eventinfo) {
  if(level.var_c31eb6603024ac6a.var_8be86592ab40d9e4 ?? function_f482ff1e68806249()) {
    return;
  }

  if(isbrgamemode() && !isDefined(level.prematchendtime)) {
    return;
  }

  var_38ab1a8ecfb1cfbd = gettime();

  if(self.xpcooldowns[eventname] > var_38ab1a8ecfb1cfbd) {
    return;
  }

  if(!isDefined(cooldown)) {
    cooldown = 12;
  }

  self.xpcooldowns[eventname] = var_38ab1a8ecfb1cfbd + cooldown * 1000;

  switch (eventtype) {
    case 0:
      function_9064e4425483d99(eventname, eventinfo.objweapon);
      break;
    case 1:
      function_ddf098056312770f(eventname, eventinfo.objweapon);
      break;
    case 2:
      function_7cce68765f609de9(eventname);
      break;
    default:
      break;
  }
}

function private function_9064e4425483d99(eventname, var_6ed5e82790ed3fb6) {
  function_e9fd42e08bf864c5(hashcat(#"hash_7b86296bccf8ad2e", eventname), var_6ed5e82790ed3fb6);
}

function private function_ddf098056312770f(eventname, var_14715dece1aceaa2) {
  function_e9fd42e08bf864c5(hashcat(#"hash_47311f9adb0427ed", eventname), var_14715dece1aceaa2);
}

function private function_7cce68765f609de9(eventname) {
  function_e9fd42e08bf864c5(hashcat(#"hash_e0041cf80807afae", eventname), undefined);
}

function private function_e9fd42e08bf864c5(var_d92c81ab7ccc0a55, optionalweapon) {
  points = rank::getscoreinfovalue(var_d92c81ab7ccc0a55);

  if(isDefined(points) == 0) {
    return;
  }

  thread points::doscoreevent(var_d92c81ab7ccc0a55, optionalweapon, undefined, undefined, undefined, undefined, undefined, undefined, undefined, undefined, {
    #var_ef32324b503188b8: 1
  });
}