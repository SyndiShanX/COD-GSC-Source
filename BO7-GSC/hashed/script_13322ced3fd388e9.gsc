/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_13322ced3fd388e9.gsc
**********************************************/

#using script_4ccf8f7e270f2426;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ad703e086558d464;

function private autoexec __init__system__() {
  system::register("respin_cycle", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("respin_cycle", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
  magicbox::function_1b154b89e87377fa(&function_bf0a20dea694ba5a);
  magicbox::function_cdf03392d756db87(&function_50b499fb02124867);
}

function function_817d950dda3d14a() {
  self endon(#"disconnect");

  foreach(magicbox in level.var_1bbb5557537e2c0c) {
    if(magicbox.var_37f3a4cd8252c9f0 === self && isDefined(magicbox.var_aaebed696583903c.interact)) {
      magicbox.var_aaebed696583903c.interact notify(#"force_respin");
    }
  }
}

function validation() {
  foreach(magicbox in level.var_1bbb5557537e2c0c) {
    if(magicbox.var_37f3a4cd8252c9f0 === self && isDefined(magicbox.var_aaebed696583903c.interact)) {
      return true;
    }
  }

  return false;
}

function function_bf0a20dea694ba5a(player, var_3fd9c86439f67e64, var_4b076b5c2a1741db) {
  if(player bgb::is_enabled("respin_cycle") || var_3fd9c86439f67e64 != "ultra" && var_4b076b5c2a1741db) {
    return level.var_54989577c4e434aa;
  }
}

function function_50b499fb02124867(player, var_7d1e4a14aabf85b3) {
  var_3fd9c86439f67e64 = undefined;

  if(var_7d1e4a14aabf85b3 == "force_respin") {
    switch (self.var_b6ab38b21959c7ec) {
      case #"hash_209fa8900070d83d":
      case #"hash_778bb52ecd08072d":
        var_3fd9c86439f67e64 = utility::choose_from_weighted_array(["blue", "purple", "orange"], [50, 90, 100]);
        break;
      case #"hash_598a30e44f53045f":
      case #"hash_95068103fe897bc8":
        var_3fd9c86439f67e64 = utility::choose_from_weighted_array(["purple", "orange"], [80, 100]);
        break;
      case #"hash_35bb3bd014c77f4b":
      case #"hash_d6c98e710a88aa4a":
        var_3fd9c86439f67e64 = "orange";
        break;
      case #"hash_22aea56c1711fd5":
        var_3fd9c86439f67e64 = "ultra";
        break;
      default:
        var_3fd9c86439f67e64 = utility::choose_from_weighted_array(["green", "blue", "purple", "orange"], [50, 80, 95, 100]);
        break;
    }
  }

  return var_3fd9c86439f67e64;
}

function private function_4354f2d91058a846(player) {}