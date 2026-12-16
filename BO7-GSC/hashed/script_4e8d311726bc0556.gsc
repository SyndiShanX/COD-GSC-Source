/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e8d311726bc0556.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3ceee332bf1eaf4b;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace br_gametype_mini;

function main() {
  level.var_dd10333ade220938 = &init;
  br::main();
}

function init() {
  level thread brmini_initfeatures();
  level thread brmini_initpostmain();
  level thread brmini_initdialog();
  level thread brmini_initexternalfeatures();
  setdvarifuninitialized(@ "hash_e84ce12f7a01a55a", 0);

  setdevdvarifuninitialized(@ "hash_16bd795a6d0dd17c", 0);

  level.quest_domdistmin = getdvarint(@ "hash_17a688fddae58969", 2000);
  level.quest_domdistmax = getdvarint(@ "hash_17837afddabf22e7", 4000);
  level.quest_assdistmin = getdvarint(@ "hash_cd101811114c12be", 2500);
  level.quest_assdistmax = getdvarint(@ "hash_cced2a111125f29c", 5500);
  level.quest_scavdistmin = getdvarint(@ "hash_e44264bcea496a40", 2000);
  level.quest_scavdistmax = getdvarint(@ "hash_e41f7abcea2352ea", 4000);
}

function brmini_initfeatures() {
  if(getdvarint(@ "hash_16bd795a6d0dd17c", 0) == 1) {
    br_gametypes::disablefeature(#"gulag");
    br_gametypes::disablefeature(#"dropbag");
    br_gametypes::disablefeature(#"onelife");
    br_gametypes::enablefeature(#"allowlatejoiners");
  }

  level.tabletreplacefrequency = getdvarfloat(@ "hash_c94de79c063c5a28", 3);
  br_gametypes::disablefeature(#"plundersites");
  br_gametypes::disablefeature(#"randomizecirclecenter");
  br_gametypes::disablefeature(#"planesnaptooob");
  br_gametypes::disablefeature(#"movingcircle");
  br_gametypes::enablefeature(#"tabletreplace");
  br_gametypes::enablefeature(#"planeusecircleradius");
  br_gametypes::enablefeature(#"circleearlystart");
}

function brmini_initpostmain() {
  utility::registersharedfunc(#"gametype", #"createc130pathstruct", &brmini_createc130pathstruct);
  utility::registersharedfunc(#"gametype", #"addtoc130infil", &brmini_addtoc130infil);
  utility::registersharedfunc(#"gametype", #"playerwelcomesplashes", &brmini_playerwelcomesplashes);
  level.brgametype.dropplanedelay = getdvarint(@ "hash_96c9be1f54511dfc", 375);
  level.brgametype.dropbagdelay = getdvarint(@ "hash_96796b8396b643a4", 350);
  waittillframeend();
  level.ontimelimit = &brmini_ontimelimit;
  brmini_cleanupents();
  level.validautoassignquests = [];
  level.validautoassignquests[0] = "assassination";
  level.validautoassignquests[1] = "domination";
  level.validautoassignquests[2] = "scavenger";
  level waittill(#"br_circle_set", circleindex);
  level waittill(#"br_circle_set", circleindex);
  thresholdradius = getdvarfloat(@ "scr_br_circle_object_cleanup_threshold", 1000);
  dangercircleorigin = br_circle::getdangercircleorigin();
  dangercircleradius = br_circle::getdangercircleradius();

  if(isDefined(level.contractmanager) && isDefined(level.contractmanager.activetablets)) {
    if(level.contractmanager.activetablets.size > 0) {
      activetablets = level.contractmanager.activetablets;

      foreach(tablet in activetablets) {
        if(distance2dsquared(dangercircleorigin, tablet.origin) > dangercircleradius * dangercircleradius) {
          pickups::loothide(tablet);
          br_plunder::modify_plunder_itemsinworld("brloot_mission_tablet", -1);
        }
      }
    }
  }

  br_contract_manager::dangercircletick(dangercircleorigin, dangercircleradius, thresholdradius);
}

function brmini_initdialog() {
  level endon(#"game_ended");
  level waittill(#"hash_bb95e0eb0e85637");
}

function brmini_cleanupents() {
  game_utility::removematchingents_bykey("delete_on_load", "targetname");
  game_utility::removematchingents_bymodel("door_prison_cell_metal_mp", 1);
  game_utility::removematchingents_bymodel("door_wooden_panel_mp_01", 1);
  game_utility::removematchingents_bymodel("me_electrical_box_street_01", 1);
}

function brmini_initexternalfeatures() {}

function brmini_playerwelcomesplashes(data) {
  self endon(#"disconnect");
  self waittill(#"spawned_player");
  wait 1;
  hud_message::showsplash("br_gametype_mini_prematch_welcome");

  if(!self.infil_landing_done) {
    self waittill(#"hash_fe6807262d8f0a22");
  }

  wait 1;
  br_public::brleaderdialogplayer("primary_objective", self, 0);
}

function brmini_ontimelimit() {
  if(isDefined(level.numendgame)) {
    level thread br::startendgame(1);
  }

  level.numendgame = undefined;
}

function brmini_createc130pathstruct() {
  assert(isDefined(level.br_level) && isDefined(level.br_level.br_circlecenters) && isDefined(level.br_level.br_circleradii), "<dev string:x24>");
  originoverride = (level.br_level.br_circlecenters[1][0], level.br_level.br_circlecenters[1][1], 0);
  radiusoverride = level.br_level.br_circleradii[1] + getdvarint(@ "hash_b76e93e6fdfaf3b", 0);
  c130pathstruct = br_c130::createtestc130path(originoverride, radiusoverride);
  return c130pathstruct;
}

function brmini_addtoc130infil() {
  thread br_public::kickplayersatcircleedge(&function_1ebd5edd9f958dee);
}

function function_1ebd5edd9f958dee() {
  var_ce3d40110cc6c5b4 = 1;

  if(level.var_326746b41ba6efe1) {
    var_ce3d40110cc6c5b4 = 2;
  }

  return var_ce3d40110cc6c5b4;
}