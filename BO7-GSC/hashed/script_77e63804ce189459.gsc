/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77e63804ce189459.gsc
**********************************************/

#using scripts\common\logging\playtest_logger;

#namespace namespace_7aeb49bf61a4f83a;

function function_a03a0535dc1c3af4() {
  level.var_e607236b193eb0c1.var_60fef2e8ce64f16e = playtest_logger::function_81cc4ca859a01d68(@ "hash_f8e7847542ad87b", @ "hash_bfeb32393a504e8f", @ "hash_244177c72e87bc3a", @ "hash_5f935cd5ee9fab40", @ "hash_a76f700f0eb898ea", @ "hash_6059bf7ed76ee50e", @ "hash_64dfae6dacf0c865", "ACTIVITY SPAWNER LOG ");
  return level.var_e607236b193eb0c1.var_60fef2e8ce64f16e;
}

function function_aa43680a6e4d0721(logtext, associateddvar = @ "hash_2d8c42c7641d527", var_67d2d1f57293b4cf = undefined, loglevel = 1) {
  var_f69a60212c696d06 = getdvarint(@ "hash_7ac6de63251d9ee7", 0);
  var_bd0695d8ecfd4739 = !getdvarint(associateddvar, 1);

  if(var_f69a60212c696d06 || var_bd0695d8ecfd4739) {
    return;
  }

  logtext = "( " + gettime() + " ) " + logtext;

  if(isstruct(var_67d2d1f57293b4cf)) {
    logtext += function_c37f5f99c108da30(var_67d2d1f57293b4cf);
  }

  var_60fef2e8ce64f16e = level.var_e607236b193eb0c1.var_60fef2e8ce64f16e;

  if(!isDefined(var_60fef2e8ce64f16e)) {
    var_60fef2e8ce64f16e = function_a03a0535dc1c3af4();
  }

  playtest_logger::function_b3bbbcdc1984dae9(logtext, loglevel, var_60fef2e8ce64f16e);
}

function private function_c37f5f99c108da30(var_67d2d1f57293b4cf) {
  var_657a3abce2509b48 = " activity: category = " + var_67d2d1f57293b4cf.class + " type = " + var_67d2d1f57293b4cf.type + ", variant = " + var_67d2d1f57293b4cf.name;

  if(isDefined(var_67d2d1f57293b4cf.region.index)) {
    var_657a3abce2509b48 = var_657a3abce2509b48 + ", region = " + var_67d2d1f57293b4cf.region.index;
  }

  if(isDefined(var_67d2d1f57293b4cf.var_e43d97c215c8145e)) {
    var_657a3abce2509b48 = var_657a3abce2509b48 + ", activity difficulty tier = " + var_67d2d1f57293b4cf.var_e43d97c215c8145e;
  }

  return var_657a3abce2509b48;
}