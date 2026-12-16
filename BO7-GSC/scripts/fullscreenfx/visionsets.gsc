/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\fullscreenfx\visionsets.gsc
***********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace visionsets;

function autoexec preinit() {
  level callback::add(#"register_fullscreenfx", &function_5afd63dbfb26da35);

  if(!isDefined(level.fullscreenfx)) {
    level.fullscreenfx = {};
  }
}

function function_5afd63dbfb26da35(params) {
  fullscreenfxtechnique = level.gamemodebundle.fullscreenfxtechnique ?? #"visionset";

  if(fullscreenfxtechnique != #"visionset") {
    return;
  }

  utility::registersharedfunc(#"fullscreenfx", #"setpain", &setpain);
  utility::registersharedfunc(#"fullscreenfx", #"setdeath", &setdeath);
  utility::registersharedfunc(#"fullscreenfx", #"setdamagecolor", &setdamagecolor);
  utility::registersharedfunc(#"fullscreenfx", #"setdamagedistortion", &setdamagedistortion);
  utility::registersharedfunc(#"fullscreenfx", #"hash_967b2afe3d37405", &function_211a3eda70958666);
  utility::registersharedfunc(#"fullscreenfx", #"senddamageevent", &senddamageevent);
  utility::registersharedfunc(#"fullscreenfx", #"hash_d6d2b1e7868b8f30", &function_66ecfca4f507c47d);
  utility::registersharedfunc(#"fullscreenfx", #"hash_fd9af8d6ec7cc6fb", &function_50b3e738efd3cd3e);
  level.var_e074450cda2222d1 = fullscreenfxtechnique;
}

function setpain(params) {
  if(isDefined(params.visionsetname)) {
    if(isDefined(params.transitiontime)) {
      visionsetpain(params.visionsetname, params.transitiontime);
      return;
    }

    visionsetpain(params.visionsetname);
  }
}

function setdeath(params) {
  if(isDefined(params.visionsetname)) {
    visionsetdeath(params.visionsetname);
  }
}

function setdamagecolor(params) {
  if(isDefined(params.visionsetname)) {
    function_6b12ecc764eb6d2e(params.visionsetname);
  }
}

function setdamagedistortion(params) {
  if(isDefined(params.visionsetname)) {
    function_d5fa91c604007c78(params.visionsetname);
  }
}

function function_211a3eda70958666() {
  if(isDefined(level.var_9f4dbac8a741d0a4)) {
    deathvision = level.var_9f4dbac8a741d0a4;
  } else {
    deathvision = level.gamemodebundle.visionset_death ?? "death";
  }

  setpain({
    #visionsetname: level.gamemodebundle.visionset_pain
  });
  setdeath({
    #visionsetname: deathvision
  });
  setdamagecolor({
    #visionsetname: level.gamemodebundle.var_5d3483afb22992d9 ?? "damage_severe"});
  setdamagedistortion({
    #visionsetname: level.gamemodebundle.var_4fb6ffe844bd36b9 ?? "damage_radial"});
}

function senddamageevent(damageevent) {
  damageevent.player function_2c28e7684376dcc6(damageevent.eventtype);
  damageevent.player function_190b2e3379f9a500(damageevent.eventtype);
}

function function_66ecfca4f507c47d(params) {
  if(isDefined(params.visionsetname)) {
    namespace_9d8e359c3b1041e5::killstreak_setmainvisionsharedfunc(params.visionsetname);
    self.currentvisionset = params.visionsetname;
  }
}

function function_50b3e738efd3cd3e(params) {
  namespace_9d8e359c3b1041e5::killstreak_setmainvisionsharedfunc("");
  self.currentvisionset = undefined;
}