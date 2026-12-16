/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\deployablebox_vest.gsc
*********************************************************/

#using scripts\common\utility;
#using scripts\mp\killstreaks\deployablebox;
#using scripts\mp\lightarmor;
#using scripts\mp\perks\perkfunctions;

#namespace deployablebox_vest;

function init() {
  var_c4f5dd9e93589565 = spawnStruct();
  var_c4f5dd9e93589565.id = "deployable_vest";
  var_c4f5dd9e93589565.weaponinfo = "deployable_vest_marker_mp";
  var_c4f5dd9e93589565.modelbase = "prop_ballistic_vest_iw6";
  var_c4f5dd9e93589565.modelbombsquad = "prop_ballistic_vest_iw6_bombsquad";
  var_c4f5dd9e93589565.hintstring = &"killstreaks_hints_light_armor_pickup";
  var_c4f5dd9e93589565.capturingstring = &"killstreaks_box_getting_vest";
  var_c4f5dd9e93589565.event = "deployable_vest_taken";
  var_c4f5dd9e93589565.streakname = "deployable_vest";
  var_c4f5dd9e93589565.splashname = "used_deployable_vest";
  var_c4f5dd9e93589565.shadername = "compass_objpoint_deploy_friendly";
  var_c4f5dd9e93589565.headiconoffset = 20;
  var_c4f5dd9e93589565.lifespan = 90;
  var_c4f5dd9e93589565.usexp = 50;
  var_c4f5dd9e93589565.scorepopup = "destroyed_vest";
  var_c4f5dd9e93589565.vodestroyed = "ballistic_vest_destroyed";
  var_c4f5dd9e93589565.deployedsfx = "mp_vest_deployed_ui";
  var_c4f5dd9e93589565.onusesfx = "ammo_crate_use";
  var_c4f5dd9e93589565.onusecallback = &onusedeployable;
  var_c4f5dd9e93589565.canusecallback = &canusedeployable;
  var_c4f5dd9e93589565.usetime = 1000;
  var_c4f5dd9e93589565.maxhealth = 220;
  var_c4f5dd9e93589565.damagefeedback = "deployable_bag";
  var_c4f5dd9e93589565.deathvfx = loadfxasset("vfx_iw7_requests_mp_generic_equip_explo");
  var_c4f5dd9e93589565.allowmeleedamage = 1;
  var_c4f5dd9e93589565.allowgrenadedamage = 0;
  var_c4f5dd9e93589565.maxuses = 4;
  var_c4f5dd9e93589565.canuseotherboxes = 0;
  level.boxsettings["deployable_vest"] = var_c4f5dd9e93589565;
  assertmsg("<dev string:x24>");
  level.deployable_box["deployable_vest"] = [];
}

function tryusedeployablevest(lifeid, streakname) {
  result = deployablebox::begindeployableviamarker(lifeid, "deployable_vest");

  if(!result) {
    return false;
  }

  utility::trycall(level.matchdata_logkillstreakevent, "deployable_vest", self.origin);
  return true;
}

function canusedeployable(boxent) {
  return !lightarmor::haslightarmor(self);
}

function onusedeployable(boxent) {
  perkfunctions::setlightarmor();
}

function get_adjusted_armor(existing_armor, rank) {
  if(existing_armor + level.deployablebox_vest_rank[rank] > level.deployablebox_vest_max) {
    return level.deployablebox_vest_max;
  }

  return existing_armor + level.deployablebox_vest_rank[rank];
}