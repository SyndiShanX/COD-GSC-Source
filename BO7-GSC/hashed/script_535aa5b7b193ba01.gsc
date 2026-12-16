/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_535aa5b7b193ba01.gsc
**********************************************/

#using script_281f743dd62ba3d7;
#using scripts\mp\loot\common_item_database.gsc;
#using script_56e2519a4d33f9a2;
#using script_6995a3eb7d571a9f;
#using script_aa3bac81ad4fc8e;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\loot\common_item;

#namespace namespace_8c5a195026d2a48c;

function private autoexec __init__system__() {
  system::register("support_group", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("support_group", "activated", 1, undefined, undefined, &validation, &activation);
  callback::add(#"hash_a1314093a84c7a9d", &function_95e61d2b9a202628);
}

function activation() {
  if(item_killstreak::hasanykillstreak()) {
    self.var_315c5a0ed0aca644 = self.streakdata.streaks[1].streakname;
    killstreaks::removekillstreak(1);
    killstreaks::updatekillstreakuislot(1);
  }

  var_76ca26f427aa51d0 = ["rcxd", "mangler_cannon", "remote_turret", "zm_dinj"];

  while(var_76ca26f427aa51d0.size) {
    function_8a8af5e9a286ae88(var_76ca26f427aa51d0[0]);
    var_76ca26f427aa51d0[0] = undefined;
    function_cdc669dbc8ea2101(var_76ca26f427aa51d0);

    while(killstreak_utility::function_a5054fd7c6a8fbf8() || item_killstreak::hasanykillstreak() || level.var_174e613b8723391f) {
      waitframe();
    }
  }

  if(isDefined(self.var_315c5a0ed0aca644) && self.var_315c5a0ed0aca644 != "none") {
    while(killstreak_utility::function_a5054fd7c6a8fbf8() || item_killstreak::hasanykillstreak()) {
      waitframe();
    }

    function_8a8af5e9a286ae88(self.var_315c5a0ed0aca644);
    self.var_315c5a0ed0aca644 = undefined;
  }
}

function disable() {
  self endon(#"disconnect");
  self notify(#"hash_a2c295386c9590df");
}

function validation() {
  if(killstreak_utility::function_a5054fd7c6a8fbf8()) {
    return false;
  }

  if(level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"mangler_cannon_kills" || level.var_8cff5e93e7f5e8.var_c2afe1a671205584 == #"rcxd_kills") {
    return false;
  }

  return true;
}

function function_8a8af5e9a286ae88(var_5660cafa9ff2d2b4) {
  item_bundle_name = common_item_database::function_a4f0a21951180013(var_5660cafa9ff2d2b4);
  scriptable_name = getscriptbundlefieldvalue(item_bundle_name, #"scriptable");

  switch (var_5660cafa9ff2d2b4) {
    case #"hash_6fd2a59c9aaf30b9":
      item_count = 3;
      break;
    case #"hash_18a50be37f8412e4":
      item_count = 10;
      break;
    case #"hash_f52d13c9b43e5098":
      item_count = 30;
      break;
    case #"hash_be9119805c60c78a":
      item_count = 350;
      break;
  }

  var_706753ca54ba727b = {
    #count: item_count ?? 1, #type: scriptable_name
  };
  success = common_item::function_2b5e2ff57d5f392(var_706753ca54ba727b, 0, 1);
}

function function_95e61d2b9a202628(params) {
  self.var_bcfbe523726b098b = 1;
}