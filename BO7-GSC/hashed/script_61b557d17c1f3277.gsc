/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61b557d17c1f3277.gsc
**********************************************/

#using scripts\autotests\autotests;
#using scripts\common\ae_utility;

#namespace namespace_d2caee0067bc660c;

function function_ec5150f285dadced(player) {
  curweapon = player getcurrentweapon();
  return {
    #idflags: 0, #shitloc: "none", #sweapon: curweapon, #einflictor: player, #eattacker: player
  };
}

function function_8b505f893e829f0d(player, bitfield, bitname) {
  var_dce570af1aafe537 = function_75bd15d1eac906f9(player, bitfield);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6((var_dce570af1aafe537 ? "Succeeded" : "Failed") + " to find kill bitfield for " + bitfield, var_dce570af1aafe537, "scripts/autotests/mp/autotests_utility_challenges.gsc", 29);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_dfeff6d3f5644ccf = ae_utility::function_2d1565a236387b2(getxhash(bitfield), getxhash(bitname));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could find ae event bit " + bitname, isDefined(var_dfeff6d3f5644ccf), "scripts/autotests/mp/autotests_utility_challenges.gsc", 33);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6((isbitset(var_dfeff6d3f5644ccf, var_dce570af1aafe537) ? "Succeeded" : "Failed") + " to set bit for " + bitfield + " with name " + bitname, isbitset(var_dfeff6d3f5644ccf, var_dce570af1aafe537), "scripts/autotests/mp/autotests_utility_challenges.gsc", 35);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function function_563ec914068ea0e6(player, bitfield, bitname) {
  var_dce570af1aafe537 = function_75bd15d1eac906f9(player, bitfield);

  if(!var_dce570af1aafe537) {
    return;
  }

  var_dfeff6d3f5644ccf = ae_utility::function_2d1565a236387b2(getxhash(bitfield), getxhash(bitname));
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Could find ae event bit " + bitname + "?", isDefined(var_dfeff6d3f5644ccf), "scripts/autotests/mp/autotests_utility_challenges.gsc", 55);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_ae5837f8e14d9b71((isbitset(var_dfeff6d3f5644ccf, var_dce570af1aafe537) ? "Succeeded" : "Failed") + " to set bit for " + bitfield + " with name " + bitname, isbitset(var_dfeff6d3f5644ccf, var_dce570af1aafe537), "scripts/autotests/mp/autotests_utility_challenges.gsc", 57);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_75bd15d1eac906f9(player, bitfield) {
  var_53f3777ecc086490 = 0;

  switch (bitfield) {
    case #"hash_7261e53b095a681a":
      var_53f3777ecc086490 = player.modifiers["mask"];
      break;
    default:
      break;
  }

  return var_53f3777ecc086490;
}

function private isbitset(var_6c9c9f992eee4117, value) {
  mask = 1 << var_6c9c9f992eee4117;
  return value &mask;
}