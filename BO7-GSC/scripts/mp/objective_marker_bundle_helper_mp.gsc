/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\objective_marker_bundle_helper_mp.gsc
************************************************************/

#using scripts\common\objective_marker_bundle_helper;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace objective_marker_bundle_helper_mp;

function private autoexec __init__system__() {
  system::register(#"objective_marker_bundle_helper_mp", undefined, &function_48e00e00713c881e, undefined);
}

function private function_48e00e00713c881e() {
  utility::registersharedfunc(#"objective_marker_bundle_helper", #"createobjectivemarkerfrombundlexhash", &mp_createobjectivemarkerfrombundlexhash);
}

function mp_createobjectivemarkerfrombundlexhash(bundlexhash, cache) {
  if(!objective_marker_bundle_helper::function_276df282305685bb()) {
    objective_marker_bundle_helper::function_aded78d14325f551();
  }

  objectivemarkerbundle = function_5a72ef0b7b724172(bundlexhash, cache);

  if(isDefined(objectivemarkerbundle)) {
    objectivemarkerid = objidpoolmanager::requestobjectiveid(0);

    if(objectivemarkerid == -1) {
      assertmsg("<dev string:x24>" + getxhashsourcename(bundlexhash) + "<dev string:x87>");
      return -1;
    }

    function_31bfe34edc7da63d(objectivemarkerbundle, objectivemarkerid);
    function_7d81afbc7684683a(objectivemarkerbundle, objectivemarkerid);
    function_8c801ad3990ce621(objectivemarkerbundle, objectivemarkerid);
    function_8bd8dfe54f451d79(objectivemarkerbundle, objectivemarkerid);
    function_5a0a5b7362437fe4(objectivemarkerbundle, objectivemarkerid);
    return objectivemarkerid;
  }

  assertmsg("<dev string:x97>" + getxhashsourcename(bundlexhash) + "<dev string:xb8>");
  return -1;
}

function private function_5a72ef0b7b724172(bundlexhash, cache) {
  objectivemarkerbundle = level.var_b70a8d52419dae00[bundlexhash];

  if(!isDefined(objectivemarkerbundle)) {
    objectivemarkerbundle = getscriptbundle(bundlexhash);

    if(isDefined(objectivemarkerbundle) && cache) {
      if(!isDefined(level.var_b70a8d52419dae00)) {
        level.var_b70a8d52419dae00 = [];
      }

      level.var_b70a8d52419dae00[bundlexhash] = objectivemarkerbundle;
    }
  }

  return objectivemarkerbundle;
}

function private function_31bfe34edc7da63d(objectivemarkerbundle, objectivemarkerid) {
  generalsettings = objectivemarkerbundle.generalsettings;
  objective_icon(objectivemarkerid, generalsettings.var_7aed872ac463b234);
  objective_state(objectivemarkerid, generalsettings.state);
  objective_setisoptional(objectivemarkerid, generalsettings.isoptional);
  objective_setownerteam(objectivemarkerid, generalsettings.ownerteam);
  backgroundoption = level.var_fdb512e0da2d2fc7.backgroundoptions[generalsettings.background];
  objective_setbackground(objectivemarkerid, backgroundoption);

  if(isDefined(generalsettings.var_dc10495f590deded)) {
    var_dc10495f590deded = (0, 0, 0);
    var_dc01b6bac8d24e0 = generalsettings.var_dc10495f590deded;
    var_21f669501225774f = strtok(var_dc01b6bac8d24e0, " ");

    if(var_21f669501225774f.size == 4) {
      var_dc10495f590deded = (float(var_21f669501225774f[0]) * 255, float(var_21f669501225774f[1]) * 255, float(var_21f669501225774f[2]) * 255);
    }

    objective_settint(objectivemarkerid, int(var_dc10495f590deded[0]), int(var_dc10495f590deded[1]), int(var_dc10495f590deded[2]));
  }

  function_2cc2af8943549bb9(objectivemarkerid, generalsettings.var_dbf3b8752a1c3b35);
}

function private function_7d81afbc7684683a(objectivemarkerbundle, objectivemarkerid) {
  minimapsettings = objectivemarkerbundle.minimapsettings;
  objective_setminimapiconsize(objectivemarkerid, minimapsettings.minimapsize);
  function_2b8e3d3ae2a6414a(objectivemarkerid, minimapsettings.hideonminimap);
  function_44a344c68a68f28d(objectivemarkerid, minimapsettings.hideonminimapwhenclipped);
  function_8af0b8f18059cd2(objectivemarkerid, minimapsettings.playrevealaniminminimap);
  objective_setrotateonminimap(objectivemarkerid, minimapsettings.var_173d6b2a5b0c211f);
}

function private function_8c801ad3990ce621(objectivemarkerbundle, objectivemarkerid) {
  tacmapsettings = objectivemarkerbundle.tacmapsettings;
  function_59c2c5d8363fbea0(objectivemarkerid, tacmapsettings.var_9c62f4aa15e546c5);
  function_d8515d9148d4388(objectivemarkerid, tacmapsettings.var_9b9011be55d95bfd);
  function_382097d8732a0c41(objectivemarkerid, tacmapsettings.playrevealanimintacmap);
  objective_sethideelevation(objectivemarkerid, tacmapsettings.hideelevation);
}

function private function_8bd8dfe54f451d79(objectivemarkerbundle, objectivemarkerid) {
  compasssettings = objectivemarkerbundle.compasssettings;
  objective_setshowoncompass(objectivemarkerid, compasssettings.showoncompass);
}

function private function_5a0a5b7362437fe4(objectivemarkerbundle, objectivemarkerid) {
  hudsettings = objectivemarkerbundle.hudsettings;
  objective_setpulsate(objectivemarkerid, hudsettings.var_53a5b997ab02eb81);
  objective_setshowprogress(objectivemarkerid, hudsettings.showprogressbar);
  objective_setplayintro(objectivemarkerid, hudsettings.var_f779b90197fe825b);
  objective_setplayoutro(objectivemarkerid, hudsettings.var_b211cd4ac71330ce);
  objective_setshowdistance(objectivemarkerid, hudsettings.showdistance);
  objective_setzoffset(objectivemarkerid, hudsettings.zoffset);

  if(isDefined(hudsettings.var_ee7bc8b53cebd37e) && hudsettings.var_1e1ecace3b3c2a63 > 0 && hudsettings.var_ee7bc8b53cebd37e > 0) {
    function_ac9886e0e2860e18(objectivemarkerid, hudsettings.var_1e1ecace3b3c2a63, hudsettings.var_ee7bc8b53cebd37e);
  }

  if(isDefined(hudsettings.hudtext.label) && hudsettings.hudtext.label != &"") {
    objective_setlabel(objectivemarkerid, hudsettings.hudtext.label);
  }

  if(isDefined(hudsettings.hudtext.friendlylabel) && hudsettings.hudtext.friendlylabel != &"") {
    objective_setfriendlylabel(objectivemarkerid, hudsettings.hudtext.friendlylabel);
  }

  if(isDefined(hudsettings.hudtext.enemylabel) && hudsettings.hudtext.enemylabel != &"") {
    objective_setenemylabel(objectivemarkerid, hudsettings.hudtext.enemylabel);
  }

  if(isDefined(hudsettings.hudtext.neutrallabel) && hudsettings.hudtext.neutrallabel != &"") {
    objective_setneutrallabel(objectivemarkerid, hudsettings.hudtext.neutrallabel);
  }

  if(isDefined(hudsettings.hudtext.description) && hudsettings.hudtext.description != &"") {
    objective_setdescription(objectivemarkerid, hudsettings.hudtext.description);
  }
}