/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_66b105542a37cb43.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\utility\player;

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

function function_eb85c4c7ec93169d(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"plate_regen"][rarity];
  self.var_9140dbc16576749c = {
    #var_e5b8b5bc30d70c4c: skillbundle.var_647020bd38d222a6, #var_b2cd1e6f47798bb4: skillbundle.var_a8b15cb9c88208be, #var_8922f36e8eabdb2: skillbundle.var_e96244edf7eb6afc, #var_8b3804e3b0f205e0: skillbundle.var_192fdea0a09659fa, #var_8d6301a8492d663b: skillbundle.var_3d8befd9818b5ba9, #var_40c931a91d1ac1c9: skillbundle.var_d5dfe79c9dc7ba1f, #var_3c0d9d1235fec4f2: skillbundle.var_9cf36903d273a254
  };
  return true;
}

function function_f05ab3ed3e21363a() {
  if(self.var_9140dbc16576749c) {
    self.var_9140dbc16576749c = undefined;
  }
}

function function_7d520b89a9a7fddf(params) {
  player = params.attacker ?? params.eattacker;

  if(!player.var_9140dbc16576749c) {
    return;
  }

  if(player::isinlaststand(player)) {
    return;
  }

  var_8b3ce2c575703e12 = 0;

  if(isPlayer(self)) {
    if(player.var_9140dbc16576749c.var_40c931a91d1ac1c9) {
      var_8b3ce2c575703e12 += player.var_9140dbc16576749c.var_40c931a91d1ac1c9;
    }

    if(player.var_9140dbc16576749c.var_e5b8b5bc30d70c4c && function_313e8e33212d5ed4(player)) {
      var_8b3ce2c575703e12 += player.var_9140dbc16576749c.var_e5b8b5bc30d70c4c;
    }
  } else {
    if(player.var_9140dbc16576749c.var_3c0d9d1235fec4f2) {
      var_8b3ce2c575703e12 += player.var_9140dbc16576749c.var_3c0d9d1235fec4f2;
    }

    if(player.var_9140dbc16576749c.var_8d6301a8492d663b && function_7fafeec5c97662bb(player)) {
      var_8b3ce2c575703e12 += player.var_9140dbc16576749c.var_8d6301a8492d663b;
    }
  }

  if(var_8b3ce2c575703e12 > 0) {
    currentarmor = player armor::function_7cab715322b410f3();
    player armor::setarmorhealth(currentarmor + var_8b3ce2c575703e12);
  }
}

function private function_313e8e33212d5ed4(player) {
  return self.powertier >= player.var_9140dbc16576749c.var_b2cd1e6f47798bb4;
}

function private function_7fafeec5c97662bb(player) {
  var_93732d4d5fac914 = namespace_56c17948148b183f::function_93ea8042dfa88681();

  if(self.type == "zombie") {
    return (var_93732d4d5fac914 >= player.var_9140dbc16576749c.var_8b3804e3b0f205e0);
  }

  if(self.type == "human") {
    return (var_93732d4d5fac914 >= player.var_9140dbc16576749c.var_8922f36e8eabdb2);
  }

  return false;
}