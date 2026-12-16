/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_definition_utils.gsc
******************************************************************/

#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\mp\rank;
#using scripts\ob\activities\ob_objective_rewards;

#namespace ob_activity_definition_utils;

function function_e92f5b64dd1e72f7(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return var_144de98b63c7a63b.mission;
}

function function_5842f61e253fec32(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return var_144de98b63c7a63b.var_3209f1248a0917d2 ?? 0;
}

function function_a15439dc6ab1f3a2(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return var_144de98b63c7a63b.var_f5e6321f57f1fd5a ?? 1;
}

function function_9d86869e58e36d0d(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return var_144de98b63c7a63b.var_9d8e78acc49a185 ?? 0;
}

function function_7ad375d94d76c6dd(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return var_144de98b63c7a63b.var_7d1b376308cbed65 ?? 0;
}

function function_b6096bc924663393(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  var_34a7c20640a74f0 = [];

  if(isDefined(var_144de98b63c7a63b.var_da1336f4ecdf2862)) {
    foreach(var_3e84485b605d2865 in var_144de98b63c7a63b.var_da1336f4ecdf2862) {
      var_ca21418e617c2723 = namespace_9085ae059032a84f::function_4e0655e047df12b8(var_3e84485b605d2865);
      var_34a7c20640a74f0[var_34a7c20640a74f0.size] = var_ca21418e617c2723;
    }
  }

  if(var_34a7c20640a74f0.size == 0) {
    iprintln("<dev string:x24>");
  }

  return var_34a7c20640a74f0;
}

function function_b0e28b51d80eaa2c(var_e0bbf417e9178e6, difficultytier = 0) {
  var_208d4703b355998 = function_cc0a551aeddbf39f(var_e0bbf417e9178e6, difficultytier);

  if(isDefined(var_208d4703b355998.score)) {
    return int(var_208d4703b355998.score);
  }
}

function function_8cae82a5766f87d5(var_e0bbf417e9178e6, difficultytier = 0) {
  var_208d4703b355998 = function_cc0a551aeddbf39f(var_e0bbf417e9178e6, difficultytier);

  if(isDefined(var_208d4703b355998.playerxp)) {
    return int(var_208d4703b355998.playerxp);
  }
}

function function_ee700758cb24d61f(activityvariantname, var_e0bbf417e9178e6) {
  difficultytier = undefined;

  for(var_5f90846289fec35a = activity_common::function_d54f02a6971bb9ab(activityvariantname); !isDefined(difficultytier) && isDefined(var_5f90846289fec35a); var_5f90846289fec35a = undefined) {
    difficultytier = var_5f90846289fec35a.variantstruct.var_bf3e93c4275b67e8;

    if(isstring(var_5f90846289fec35a.variantstruct.parent)) {
      var_5f90846289fec35a = activity_common::function_d54f02a6971bb9ab(var_5f90846289fec35a.variantstruct.parent);
      continue;
    }
  }

  if(!isDefined(difficultytier)) {
    if(!isDefined(var_e0bbf417e9178e6)) {
      var_e0bbf417e9178e6 = namespace_9085ae059032a84f::getactivitydefinition(activityvariantname);
    }

    difficultytier = function_8c9d01de760456ce(var_e0bbf417e9178e6);
  }

  difficultytier = difficultytier ?? 0;
  return int(difficultytier);
}

function function_8c9d01de760456ce(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  difficultytier = var_144de98b63c7a63b.difficultytier ?? 0;
  return int(difficultytier);
}

function function_e55fda458ce2c4cc(activityinstance) {
  difficulty = function_811f0cd70af471de(activityinstance);

  if(!difficulty) {
    assertmsg("<dev string:x89>" + activityinstance.varianttag);
    return false;
  }

  scoreevent = namespace_34bb2a33b8502c64::function_b7dd2fa1d3efacc(activityinstance, difficulty);

  if(!scoreevent) {
    assertmsg("<dev string:xac>" + activityinstance.varianttag);
    return false;
  }

  return rank::getscoreinfovalue(scoreevent) ?? 0;
}

function function_811f0cd70af471de(activityinstance) {
  difficulty = activityinstance.var_546e4eb5269dbafa ?? activityinstance.difficulty_region;

  if(!difficulty) {
    return;
  }

  return difficulty;
}

function function_a74c120ee76094a2(activityinstance) {
  difficultystr = function_811f0cd70af471de(activityinstance);

  if(!isDefined(difficultystr)) {
    return;
  }

  if(!level.region_difficulty_manager.var_532918cb2247b170) {
    assertmsg("<dev string:xd0>");
    return;
  }

  difficulty = level.region_difficulty_manager.var_532918cb2247b170[difficultystr];

  if(!isDefined(difficulty)) {
    return;
  }

  return difficulty;
}

function function_f23bdcfc447427ae(playerlist, var_29047ddb8e61612d, maxprogress) {
  namespace_9085ae059032a84f::updateprogress(var_29047ddb8e61612d, self, maxprogress, {
    #players: playerlist
  });
  rewardamount = function_e55fda458ce2c4cc(self);
  namespace_9085ae059032a84f::function_37c078e2f8ea7dc(rewardamount, self, {
    #players: playerlist
  });
}

function function_34024c4b393d3065(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;

  if(!isDefined(var_144de98b63c7a63b.var_7e8538682484a1e6)) {
    return 0;
  }

  return var_144de98b63c7a63b.var_7e8538682484a1e6;
}

function function_3b4776b96de74fb9(activityinstance) {
  if(!activity_participation::function_5d733a45bcf51ef1(activityinstance)) {
    return false;
  }

  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(activityinstance);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return istrue(var_144de98b63c7a63b.var_e41dffe16875b1e1);
}

function private function_cc0a551aeddbf39f(var_e0bbf417e9178e6, difficultytier = 0) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  var_208d4703b355998 = undefined;

  switch (difficultytier) {
    case 0:
      var_208d4703b355998 = var_144de98b63c7a63b.var_8fd0e552c0151a9b;
      break;
    case 1:
      var_208d4703b355998 = var_144de98b63c7a63b.var_8fd0e452c0151868;
      break;
    case 2:
      var_208d4703b355998 = var_144de98b63c7a63b.var_8fd0e752c0151f01;
      break;
    case 3:
      var_208d4703b355998 = var_144de98b63c7a63b.var_8fd0e652c0151cce;
      break;
    case 4:
      var_208d4703b355998 = var_144de98b63c7a63b.var_8fd0e952c0152367;
      break;
    default:
      assertmsg("<dev string:x119>" + difficultytier + "<dev string:x131>");
      break;
  }

  return var_208d4703b355998;
}

function function_e0417ab27e1c8990(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  return istrue(var_144de98b63c7a63b.var_f10d313a8e39dbda);
}

function function_b56b6f51a8627848(var_e0bbf417e9178e6) {
  var_144de98b63c7a63b = namespace_9085ae059032a84f::function_e9cffc15e34b2ea3(var_e0bbf417e9178e6);
  var_144de98b63c7a63b = var_144de98b63c7a63b.var_733d5dc436b56f2e;
  var_b6d4b39a3d555217 = var_144de98b63c7a63b.var_a333c37d22e3412e;

  if(var_b6d4b39a3d555217.size) {
    return var_b6d4b39a3d555217[0].variant_object;
  }
}

function function_5620c3a2241ef9c5(activityinstance, var_b1fa80e8a41b41ed) {
  if(!activityinstance) {
    assertmsg("<dev string:x1a2>");
    return;
  }

  if(!var_b1fa80e8a41b41ed) {
    assertmsg("<dev string:x1c0>");
    return;
  }

  difficulty = function_a74c120ee76094a2(activityinstance);

  if(isDefined(difficulty)) {
    var_8f6ba110cb8ff3b4 = hashcat(var_b1fa80e8a41b41ed, "_", difficulty);
    var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", var_8f6ba110cb8ff3b4);

    if(isDefined(var_69d5f874185e2a53)) {
      return var_69d5f874185e2a53;
    } else {
      iprintln("Get difficulty hovercard bundle varinat failed for difficulty [" + difficulty + "]");
    }
  }

  var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", var_b1fa80e8a41b41ed);
  assert(isDefined(var_69d5f874185e2a53), "<dev string:x1e2>" + getxhashsourcename(var_b1fa80e8a41b41ed));
  return var_69d5f874185e2a53;
}