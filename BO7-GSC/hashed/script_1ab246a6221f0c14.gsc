/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ab246a6221f0c14.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using script_400030cfadc03f31;
#using scripts\common\anim;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_387207b4de5baeea;

function private autoexec __init__system__() {
  system::register(#"hash_7a2896597cf2dd7", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_28a0b953fe991701", #"chopper", &function_9d2ddface95ca292);
}

function private function_9d2ddface95ca292(var_43afd42204b001ce) {
  level endon(#"game_ended");
  function_a10d80ee740d67bc(var_43afd42204b001ce);
  dropdestination = function_726ccd5458b4693c(var_43afd42204b001ce);

  if(!dropdestination || !function_f7089182e1c931c9(dropdestination)) {
    return [];
  }

  owner = function_1a84e77c255a657b(var_43afd42204b001ce);
  team = function_64b9c20cb9c13b3d(var_43afd42204b001ce, owner);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  packagetype = var_9515ae8f5098529b.type;
  behaviorsettings = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_80bfe8b1a7e67c58 = var_43afd42204b001ce.var_80bfe8b1a7e67c58;
  helipos = (dropdestination[0], dropdestination[1], -5000);
  package = utility::callsharedfunc(#"hash_c0543f4480543c68", packagetype, var_43afd42204b001ce, helipos, dropdestination, (0, 0, 0), undefined, 0);

  if(!package) {
    script::demoforcesre("Failed to create airdrop package of type " + packagetype + " for chopper drop: " + var_80bfe8b1a7e67c58);
    return [];
  }

  flightangles = function_5a22b3bfdd3d0da3(var_43afd42204b001ce);
  dropdata = {
    #var_fd2ab891d645a196: behaviorsettings.choppermodel, #var_a9a8df5367d9ad4b: behaviorsettings.choppervehicle, #crateoverride: package, #var_80bfe8b1a7e67c58: var_80bfe8b1a7e67c58
  };
  scenenode = airdrop::dropcratefromscriptedheli(owner, team, var_80bfe8b1a7e67c58, dropdestination, flightangles, dropdestination, dropdata);

  if(!scenenode) {
    package delete();
    return [];
  }

  function_86741b6bfd5c1be8(package, scenenode, packagetype);

  while(true) {
    if(!(isDefined(scenenode) && isDefined(package))) {
      return [];
    }

    if(scenenode.ownerdisconnected || scenenode.ownerjoinedteam) {
      return [];
    }

    if(packagetype == #"vehicle" || packagetype == #"loot_cache") {
      if(scenenode.heli.isdestroyed || gettime() >= package.animdroptime) {
        if(isDefined(package.var_fe2a17068a3c0fa6)) {
          package[[package.var_fe2a17068a3c0fa6]]();
        } else {
          package unlink();
        }

        package.scenenode = undefined;
        return [package];
      }
    } else if(!package.scenenode) {
      return [package];
    }

    waitframe();
  }
}

function private function_a10d80ee740d67bc(var_43afd42204b001ce) {
  if(namespace_9f3964457e09acb7::function_db12c5dff94a61c5(var_43afd42204b001ce)) {
    return;
  }

  var_9879959f256d5c55 = namespace_9f3964457e09acb7::function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);

  if(var_9879959f256d5c55) {
    var_43afd42204b001ce.var_838640e7c9cf34be = {
      #radius: 1, #origin: var_9879959f256d5c55
    };
  }
}

function private function_3e3306551f89f25b(scenenode) {
  firstkey = getfirstarraykey(scenenode.ropes);

  if(!isDefined(firstkey)) {
    return;
  }

  return scenenode.ropes[firstkey];
}

function private function_726ccd5458b4693c(var_43afd42204b001ce) {
  if(namespace_9f3964457e09acb7::function_db12c5dff94a61c5(var_43afd42204b001ce)) {
    return (function_3bddc8485c671822(var_43afd42204b001ce, var_43afd42204b001ce.var_838640e7c9cf34be.origin) ?? var_43afd42204b001ce.var_838640e7c9cf34be.origin);
  }

  var_9879959f256d5c55 = namespace_9f3964457e09acb7::function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);
  var_7237854e3be197ca = var_9879959f256d5c55;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return function_3bddc8485c671822(var_43afd42204b001ce, var_43afd42204b001ce.var_838640e7c9cf34be.origin);
}

function private function_3bddc8485c671822(var_43afd42204b001ce, var_94561f115ed95ac4) {
  if(namespace_9f3964457e09acb7::function_db12c5dff94a61c5(var_43afd42204b001ce)) {
    return (namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_94561f115ed95ac4 + (0, 0, 12000), 1, 0) ?? var_94561f115ed95ac4);
  }

  if(function_47a1cf76c5dcb2d3(var_43afd42204b001ce.var_838640e7c9cf34be, var_94561f115ed95ac4)) {
    dropdestination = namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_94561f115ed95ac4 + (0, 0, 12000), 0, 1);
    var_7237854e3be197ca = dropdestination;

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  var_9879959f256d5c55 = namespace_9f3964457e09acb7::function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);
  var_7237854e3be197ca = var_9879959f256d5c55;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_94561f115ed95ac4 + (0, 0, 12000), 0, 0);
}

function private function_1a84e77c255a657b(var_43afd42204b001ce) {
  return var_43afd42204b001ce.ownerplayer ?? var_43afd42204b001ce.player;
}

function private function_64b9c20cb9c13b3d(var_43afd42204b001ce, owner) {
  return var_43afd42204b001ce.ownerteam ?? var_43afd42204b001ce.team ?? owner.team ?? "neutral";
}

function private function_5a22b3bfdd3d0da3(var_43afd42204b001ce) {
  return var_43afd42204b001ce.var_ec8f5831d8e9e300.dropangles ?? var_43afd42204b001ce.extradata.var_7b8a9f6eb60021ed ?? (0, randomfloat(360), 0);
}

function private function_86741b6bfd5c1be8(package, scenenode, packagetype) {
  package.scenenode = scenenode;
  crateanim = level.scr_anim["care_package"]["care_package_drop"];
  crateanimtime = getanimlength(crateanim) * 1000;
  now = gettime();
  package.animdroptime = now + getnotetracktimes(crateanim, "carepackage_drop")[0] * crateanimtime;
  package.animstoptrailtime = now + getnotetracktimes(crateanim, "carepackage_trail_end")[0] * crateanimtime;
  package.animendtime = now + crateanimtime;

  if(packagetype == #"crate") {
    if(!isDefined(scenenode.crates)) {
      scenenode.crates = [];
    }

    scenenode.crates[package getentitynumber()] = package;
    package.animname = "care_package";
    package animation::setanimtree();
    scenenode.latestanimendtime = package.animendtime > scenenode.latestanimendtime ? package.animendtime : scenenode.latestanimendtime;
    return;
  }

  if(packagetype == #"vehicle") {
    package thread function_18ad53b4fcd876cd(scenenode);
    return;
  }

  if(packagetype == #"loot_cache") {
    rope = function_3e3306551f89f25b(scenenode);

    if(rope) {
      package linkTo(rope, "wire_mid_jnt_01", (0, 0, 0), (0, 0, 0));
      return;
    }

    package linkTo(scenenode.heli);
  }
}

function private function_18ad53b4fcd876cd(scenenode) {
  self endon(#"death");
  rope = function_3e3306551f89f25b(scenenode);

  while(self.scenenode) {
    if(rope) {
      var_455af557bb8c95d7 = rope gettagorigin("wire_LE_jnt_01");
      var_20ca69f17f566796 = rope gettagorigin("wire_mid_jnt_01");
      var_450c0d57bb361c81 = rope gettagorigin("wire_RI_jnt_01");
      center = (var_455af557bb8c95d7 + var_20ca69f17f566796 + var_450c0d57bb361c81) * 0.333333;
      var_28835cb7cb4adf18 = vectorNormalize(vectorcross(var_450c0d57bb361c81 - var_455af557bb8c95d7, var_20ca69f17f566796 - var_455af557bb8c95d7));

      if(var_28835cb7cb4adf18[2] < 0) {
        var_28835cb7cb4adf18 *= -1;
      }

      vehicleangles = generateaxisanglesfromforwardvector(anglesToForward(scenenode.heli.angles), var_28835cb7cb4adf18);
      self function_df84c23b1e53ff82(center, vehicleangles);
    } else if(scenenode.heli) {
      self function_df84c23b1e53ff82(scenenode.heli.origin, scenenode.heli.angles);
    }

    waitframe();
  }
}

function private function_47a1cf76c5dcb2d3(var_838640e7c9cf34be, point) {
  return distance2dsquared(var_838640e7c9cf34be.origin, point) <= var_838640e7c9cf34be.radius * var_838640e7c9cf34be.radius;
}

function private function_f7089182e1c931c9(position) {
  foreach(exfil in level.var_e584ab91aed38e8c) {
    if(exfil.var_7a3cef3763159f8d && distancesquared(exfil.origin, position) < 562500) {
      return false;
    }
  }

  return true;
}