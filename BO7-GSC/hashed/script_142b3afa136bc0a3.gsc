/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_142b3afa136bc0a3.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;

#namespace namespace_7f6ac7df92379f8e;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"plate_regen", &init);
}

function init() {
  utility::registersharedfunc(#"plate_regen", #"hash_8b7b39470f2518c2", &function_eb85c4c7ec93169d);
  utility::registersharedfunc(#"plate_regen", #"hash_4aa03f4559ac50a5", &function_f05ab3ed3e21363a);
  callback::add(#"player_death", &function_7d520b89a9a7fddf);
  callback::add(#"on_ai_killed", &function_7d520b89a9a7fddf);
}

function function_eb85c4c7ec93169d(var_337abaf6a67108d0) {
  self.var_db4eb2a82321a5ee = {
    #bundle: var_337abaf6a67108d0
  };
  return true;
}

function function_f05ab3ed3e21363a(var_337abaf6a67108d0) {
  self.var_db4eb2a82321a5ee = undefined;
}

function function_7d520b89a9a7fddf(params) {
  player = params.attacker ?? params.eattacker;

  if(!player.var_db4eb2a82321a5ee) {
    return;
  }

  if(player::isinlaststand(player)) {
    return;
  }

  bundle = player.var_db4eb2a82321a5ee.bundle;
  var_8b3ce2c575703e12 = 0;

  if(isPlayer(self)) {
    if(bundle.var_d5dfe79c9dc7ba1f) {
      var_8b3ce2c575703e12 += bundle.var_d5dfe79c9dc7ba1f;
    }

    if(bundle.var_647020bd38d222a6 && function_313e8e33212d5ed4(bundle)) {
      var_8b3ce2c575703e12 += bundle.var_647020bd38d222a6;
    }
  } else {
    if(bundle.var_9cf36903d273a254) {
      var_8b3ce2c575703e12 += bundle.var_9cf36903d273a254;
    }

    if(bundle.var_3d8befd9818b5ba9 && function_7fafeec5c97662bb(bundle)) {
      var_8b3ce2c575703e12 += bundle.var_3d8befd9818b5ba9;
    }
  }

  if(var_8b3ce2c575703e12 > 0) {
    currentarmor = player armor::function_7cab715322b410f3();
    player armor::setarmorhealth(currentarmor + var_8b3ce2c575703e12);
  }
}

function private function_313e8e33212d5ed4(bundle) {
  return self.powertier >= bundle.var_a8b15cb9c88208be;
}

function private function_7fafeec5c97662bb(bundle) {
  var_93732d4d5fac914 = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(self.type == "zombie") {
    return (var_93732d4d5fac914 >= bundle.var_192fdea0a09659fa);
  }

  if(self.type == "human") {
    return (var_93732d4d5fac914 >= bundle.var_e96244edf7eb6afc);
  }

  return false;
}