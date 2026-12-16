/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_288f44ad5a5fd07f.gsc
**********************************************/

#using script_2c28d75c9b3045b8;
#using script_3b191b2e09722437;
#using script_e1cbd57dcf68b4c;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\utility\game;

#namespace gameobjects_shared;

function activate(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    game_object gameobjects::enableobject();
    return;
  }

  gameobjects_common::activate(game_object);
}

function deactivate(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    game_object gameobjects::disableobject();
    return;
  }

  gameobjects_common::deactivate(game_object);
}

function is_activated(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_6d4a88740ad5cdc6();
  }

  return gameobjects_common::is_activated(game_object);
}

function function_ec6a6f9ce27e00d6(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object.objectivekey;
  }

  return gameobjects_common::function_ec6a6f9ce27e00d6(game_object);
}

function function_66b85bbb5fcd2fb1(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object.trigger;
  }

  return gameobjects_common::function_66b85bbb5fcd2fb1(game_object);
}

function get_origin(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getorigin();
  }

  return gameobjects_common::get_origin(game_object);
}

function function_63e25df7cfbb206f(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object.trigger.angles;
  }

  return gameobjects_common::function_63e25df7cfbb206f(game_object);
}

function function_2052dd40d382a114(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getownerteam();
  }

  return gameobjects_common::function_2052dd40d382a114(game_object);
}

function function_e858bc2478d0444(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getusetime();
  }

  return gameobjects_common::function_e858bc2478d0444(game_object);
}

function function_889b1ef3d023e24c(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_b0c3f102b9d11f5e();
  }

  return gameobjects_common::function_889b1ef3d023e24c(game_object);
}

function function_5e4346091ac030c0(game_object, player) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::caninteractwith(player.pers["team"], player);
  }

  return gameobjects_common::function_5e4346091ac030c0(game_object, player);
}

function function_b9ac5f2d0410c31c(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_6f8e6c2be9ba58e1();
  }

  return gameobjects_common::function_b9ac5f2d0410c31c(game_object);
}

function function_de2f4638a165d21c(game_object, var_700470cda22fe04b) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_2c38b77b2ae4bfc5(var_700470cda22fe04b);
  }

  /
  #
    /
    #
  if(!isDefined(var_700470cda22fe04b == "<dev string:x24>" || var_700470cda22fe04b == "<dev string:x28>" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_700470cda22fe04b) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_700470cda22fe04b) ? #"hash_ce911e3bbe99421f" : var_700470cda22fe04b == "<dev string:x2c>" || var_700470cda22fe04b == "<dev string:x31>" ? #"hash_bb332da19f9944df" : undefined)) {
    var_c26c9ecec69b2f8 = "<dev string:x39>" + "<dev string:x48>" + "<dev string:x76>" + "<dev string:x79>" + var_700470cda22fe04b + "<dev string:x9d>" + "<dev string:x9f>" + game_object.objective_key + "<dev string:xa2>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  var_c68e9f43ed9cc918 = var_700470cda22fe04b == "all" || var_700470cda22fe04b == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_700470cda22fe04b) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_700470cda22fe04b) ? #"hash_ce911e3bbe99421f" : var_700470cda22fe04b == "none" || var_700470cda22fe04b == "neutral" ? #"hash_bb332da19f9944df" : undefined;
  return gameobjects_common::function_de2f4638a165d21c(game_object, var_c68e9f43ed9cc918);
}

function function_c3218a3e4808e36c(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    var_5e1116b38518519b = game_object gameobjects::function_6f8e6c2be9ba58e1();
    var_5a66aec5c083cd9a = [];

    foreach(players in var_5e1116b38518519b) {
      var_5a66aec5c083cd9a = arraycombine(var_5a66aec5c083cd9a, players);
    }

    return var_5a66aec5c083cd9a;
  }

  return gameobjects_common::function_c3218a3e4808e36c(game_object);
}

function function_d071a38f7d43555a(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getclaimteam();
  }

  return namespace_277c922f0d0dc523::function_9024e13e8e6f1367(game_object);
}

function function_b94c7e25e2a759f7(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getlastclaimteam();
  }

  return namespace_277c922f0d0dc523::function_3deac49163837186(game_object);
}

function function_623b07f4735aecb2(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getownerteam();
  }

  return namespace_277c922f0d0dc523::function_52e09358f9555a79(game_object);
}

function function_55c8ebe2dd649ae5(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_70f36e1166a5877b();
  }

  return namespace_277c922f0d0dc523::function_6f5941c8ee118d52(game_object);
}

function function_c4931586039098d6(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    var_5eed089f6a03218e = game_object gameobjects::getownerteam();
    return (var_5eed089f6a03218e != "none" && var_5eed089f6a03218e != "neutral" && var_5eed089f6a03218e != "all");
  }

  return namespace_277c922f0d0dc523::function_79ed8dd2c414e8ed(game_object);
}

function function_4c8f03b9f50dcad5(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return (game_object.curprogress ?? 0);
  }

  return namespace_277c922f0d0dc523::function_7ed0697b0eea44f8(game_object);
}

function function_980fa9c1a5dc91e1(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return (game_object.usetime != 0 ? game_object.curprogress / game_object.usetime : 0);
  }

  return namespace_277c922f0d0dc523::function_558c4b429ff652e4(game_object);
}

function function_3d275bfdb7872815(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::iscontested();
  }

  return namespace_277c922f0d0dc523::function_c849c18a5dce9088(game_object);
}

function function_90a33d23016ebce8(game_object, player) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return (game_object gameobjects::getcarrier() == player);
  }

  return gameobjects_carryobject::function_db5c2dd66c8671a9(game_object, player);
}

function function_27b41162412d1d4a(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::getcarrier();
  }

  return gameobjects_carryobject::function_c4ee22bf08509215(game_object);
}

function function_855bff02ac882f59(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return game_object gameobjects::function_7a09c690be7cc095();
  }

  return gameobjects_carryobject::function_7154cc4d85d2918c(game_object);
}

function function_5a2d24ac6af6b087(game_object, player, ...) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    game_object gameobjects::setpickedup(player, flat_args(vararg, varargcount));
    return;
  }

  gameobjects_carryobject::function_5944a1baea0c4a66(game_object, player);
}

function function_5b1b4ae21511e18e(game_object) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    game_object gameobjects::setdropped();
    return;
  }

  gameobjects_carryobject::function_b13de5e9932320b7(game_object);
}

function function_579ac2f7e66ed64f(game_object, skip) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    return;
  }

  gameobjects_common::function_579ac2f7e66ed64f(game_object, skip);
}

function function_888ee960e9b05c6a(game_object, var_700470cda22fe04b) {
  if(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    var_700470cda22fe04b = var_700470cda22fe04b == "<dev string:x2c>" ? "<dev string:x31>" : var_700470cda22fe04b;
    game_object gameobjects::setownerteam(var_700470cda22fe04b);
    return;
  }

  /
  #
  if(!isDefined(var_700470cda22fe04b == "<dev string:x24>" || var_700470cda22fe04b == "<dev string:x28>" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_700470cda22fe04b) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_700470cda22fe04b) ? #"hash_ce911e3bbe99421f" : var_700470cda22fe04b == "<dev string:x2c>" || var_700470cda22fe04b == "<dev string:x31>" ? #"hash_bb332da19f9944df" : undefined)) {
    var_c26c9ecec69b2f8 = "<dev string:x39>" + "<dev string:xa4>" + "<dev string:x76>" + "<dev string:x79>" + var_700470cda22fe04b + "<dev string:x9d>" + "<dev string:x9f>" + game_object.objective_key + "<dev string:xa2>";
    assertmsg(var_c26c9ecec69b2f8);

    foreach(var_b6c30ed15d528827 in level.players) {
      var_b6c30ed15d528827 iprintlnbold(var_c26c9ecec69b2f8);
    }
  }

  var_c68e9f43ed9cc918 = var_700470cda22fe04b == "<dev string:x24>" || var_700470cda22fe04b == "<dev string:x28>" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_700470cda22fe04b) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_700470cda22fe04b) ? #"hash_ce911e3bbe99421f" : var_700470cda22fe04b == "<dev string:x2c>" || var_700470cda22fe04b == "<dev string:x31>" ? #"hash_bb332da19f9944df" : undefined;
  namespace_277c922f0d0dc523::function_7c0688f56c9f3dc5(game_object, var_c68e9f43ed9cc918);
}

function private autoexec __init__() {
  utility::registersharedfunc(#"gameobjects_shared", #"hash_c01b9c3b31e617fa", &get_origin);
  utility::registersharedfunc(#"gameobjects_shared", #"hash_97db60d016bf64fa", &function_3d275bfdb7872815);
  utility::registersharedfunc(#"gameobjects_shared", #"hash_637104255b0d73c9", &function_5b1b4ae21511e18e);

  utility::registersharedfunc(#"gameobjects_shared", #"hash_d7f5cf7eefee4ed7", &function_888ee960e9b05c6a);
}

function private function_1c67f1c11934c45(game_object, team_name) {
  assert(!isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"]), "<dev string:xd8>");

  if(team_name == "none" || team_name == "codcaster") {
    return team_name;
  }

  if(team_name == "all") {
    return "any";
  }

  var_5eed089f6a03218e = game_object gameobjects::getownerteam();

  if(team_name == var_5eed089f6a03218e) {
    return "friendly";
  }

  return "enemy";
}