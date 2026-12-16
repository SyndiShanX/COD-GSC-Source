/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_mobile_armory.gsc
********************************************************/

#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_functional_poi.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\hud_message;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;

#namespace br_mobile_armory;

function init() {
  level.br_mobile_armory_enabled = getdvarint(@ "scr_br_mobile_armory", 0) != 0;

  if(!level.br_mobile_armory_enabled) {
    return;
  }

  level._effect["poi_mobile_armory_available"] = loadfxasset("vfx_iw8_br_gameplay_poi_armory_white");
  level._effect["poi_mobile_armory_charging"] = loadfxasset("vfx_iw8_br_gameplay_poi_armory_red");
  level.br_mobilearmories = [];
  level.mobilearmoryplundercost = getdvarint(@ "hash_9c45dd1e0492ab50", 1);
  br_functional_poi::initstatemachineforpoitype("mobile_armory");
  br_functional_poi::registerstatecallbacksforpoitype("mobile_armory", 0, &_onenterdefaultstate, undefined, &_onexitdefaultstate);
  br_functional_poi::registerstatecallbacksforpoitype("mobile_armory", 1, &_onenterchargingstate, undefined, &_onexitchargingstate);
  br_functional_poi::registerstatecallbacksforpoitype("mobile_armory", 2, &_onenteractivestate, undefined, &_onexitactivestate);
  br_functional_poi::registerstatecallbacksforpoitype("mobile_armory", 3, &_onentercooldownstate, undefined, undefined);
}

function spawnmobilearmory(struct) {
  if(!level.br_mobile_armory_enabled) {
    return;
  }

  mainmodel = spawn("script_model", struct.origin);

  if(isDefined(struct.angles)) {
    mainmodel.angles = struct.angles;
  }

  mainmodel setModel("veh8_mil_lnd_stango_static");
  var_cbd114c317dbbcdf = utility::getStruct(struct.target, "targetname");

  if(!isDefined(mainmodel.interactiveelement)) {
    var_620ef367170fe734 = (0, 0, 3);
    interactiveelement = spawn("script_model", var_cbd114c317dbbcdf.origin + var_620ef367170fe734);

    if(isDefined(var_cbd114c317dbbcdf.angles)) {
      interactiveelement.angles = var_cbd114c317dbbcdf.angles;
    }

    interactiveelement setModel("military_crate_large_stackable_01");
    interactiveelement setCursorHint("HINT_NOICON");
    interactiveelement setuseholdduration("duration_medium");
    interactiveelement sethintdisplayfov(120);
    interactiveelement setusefov(120);
    interactiveelement setuserange(80);
    interactiveelement setusepriority(-1);
    mainmodel.interactiveelement = interactiveelement;
  }

  objectiveiconid = objidpoolmanager::requestobjectiveid(1);

  if(objectiveiconid != -1) {
    objidpoolmanager::objective_add_objective(objectiveiconid, "active", (0, 0, 0), "hud_icon_br_mobile_armory");
    objidpoolmanager::update_objective_onentity(objectiveiconid, mainmodel);
    objidpoolmanager::update_objective_setbackground(objectiveiconid, 1);
    objidpoolmanager::objective_playermask_hidefromall(objectiveiconid);
    mainmodel.objectiveiconid = objectiveiconid;
    mainmodel thread _mobilearmorymanageminimapicon();
  } else {
    println("<dev string:x24>");
  }

  level.br_mobilearmories[level.br_mobilearmories.size] = mainmodel;
  return mainmodel;
}

function _mobilearmorymanageminimapicon() {
  mobilearmory = self;
  mobilearmory endon(#"death");
  updateinterval = 1;
  visibleradius = 5000;
  mobilearmory.playersinrange = [];

  while(true) {
    wait updateinterval;

    if(!level.br_prematchstarted) {
      continue;
    }

    foreach(player in mobilearmory.playersinrange) {
      if(isDefined(player)) {
        objidpoolmanager::objective_playermask_hidefrom(mobilearmory.objectiveiconid, player);
      }
    }

    mobilearmory.playersinrange = player_utility::script_getplayersinradius(mobilearmory.origin, visibleradius);

    foreach(player in mobilearmory.playersinrange) {
      objidpoolmanager::objective_playermask_addshowplayer(mobilearmory.objectiveiconid, player);
    }
  }
}

function onprematchdone() {
  foreach(mobilearmory in level.br_mobilearmories) {
    mobilearmory br_functional_poi::gotopoistate("mobile_armory", 0);
  }
}

function _mobilearmoryendusethink() {
  mobilearmory = self;
  mobilearmory notify(#"hash_899faf43f0f112e9");
}

function _mobilearmoryusethink() {
  mobilearmory = self;
  mobilearmory endon(#"death");
  mobilearmory _mobilearmoryendusethink();
  mobilearmory endon(#"hash_899faf43f0f112e9");
  originalstate = mobilearmory br_functional_poi::getcurrentpoistate();
  mobilearmory.recordedusers = [];

  while(true) {
    mobilearmory.interactiveelement waittill(#"trigger", player);

    if(mobilearmory br_functional_poi::getcurrentpoistate() != originalstate) {
      return;
    }

    if(mobilearmory br_functional_poi::getcurrentpoistate() == 0) {
      if(player.plundercount < level.mobilearmoryplundercost) {
        player hud_message::showerrormessage(%"mp_br_ingame/not_enough_plunder_activate");
        continue;
      } else {
        player br_plunder::playersetplundercount(player.plundercount - level.mobilearmoryplundercost);
      }
    }

    if(originalstate == 0) {
      mobilearmory.ownerteam = player.team;
      mobilearmory thread br_functional_poi::gotopoistate("mobile_armory", 1);
      return;
    }

    if(originalstate == 2) {
      var_8d96a11703150e9e = 0;

      foreach(user in mobilearmory.recordedusers) {
        if(user == player) {
          var_8d96a11703150e9e = 1;
          break;
        }
      }

      if(var_8d96a11703150e9e) {
        player hud_message::showerrormessage(%"mp/br_mobile_armory_already_used");
        continue;
      }

      player thread _mobilearmorychooseclass(mobilearmory);
    }
  }
}

function _mobilearmorychooseclass(mobilearmory) {
  player = self;
  player endon(#"death");
  player endon(#"disconnect");
  level endon(#"game_ended");

  if(isai(player)) {
    return;
  }

  if(player isswitchingweapon() || player isreloading() || player ismantling() || player isthrowinggrenade() || player israisingweapon() || player ismeleeing()) {
    player hud_message::showerrormessage(%"mp_br_ingame/mobile_armory_action_error");
    return;
  }

  player setclientomnvar("ui_open_menu_from_script", 2);

  while(true) {
    player waittill(#"luinotifyserver", channel, newclass);

    if(channel != "class_select") {
      continue;
    }

    newclasschoice = menus::getclasschoice(newclass);
    player.pers["class"] = newclasschoice;
    player.class = newclasschoice;
    player class::preloadandqueueclass(newclasschoice);
    player class::swaploadout();
    player.gearchangedfromloadout = 0;
    mobilearmory.recordedusers[mobilearmory.recordedusers.size] = player;
    var_b1b079462f55d233 = 50;
    currentprimaries = player getweaponslistprimaries();

    foreach(weaponobj in currentprimaries) {
      weaponname = getcompleteweaponname(weaponobj);

      if(getsubstr(weaponname, 0, 4) == "alt_") {
        continue;
      }

      clipsize = weaponclipsize(weaponobj);
      var_dd4dc1c18c7fcfda = int(min(var_b1b079462f55d233, clipsize));
      player setweaponammoclip(weaponobj, var_dd4dc1c18c7fcfda);
    }
  }
}

function _onenterdefaultstate(mobilearmory) {
  outlineasset = br_functional_poi::getinteractiveoutlineasset();
  mobilearmory.interactiveelement hudoutlineenable(outlineasset);
  mobilearmory.interactiveelement makeusable();
  mobilearmory.interactiveelement setHintString(&"mp/br_activate_mobile_armory");
  mobilearmory thread _mobilearmoryusethink();
  var_e88935e795659227 = utility::getfx("poi_mobile_armory_available");
  playFXOnTag(var_e88935e795659227, mobilearmory, "tag_origin");
}

function _onexitdefaultstate(mobilearmory) {
  mobilearmory.interactiveelement hudoutlinedisable();
  mobilearmory _mobilearmoryendusethink();
  mobilearmory.interactiveelement makeunusable();
  var_e88935e795659227 = utility::getfx("poi_mobile_armory_available");
  stopFXOnTag(var_e88935e795659227, mobilearmory, "tag_origin");
}

function _onenterchargingstate(mobilearmory) {
  var_27460bcbd1bfe134 = getdvarfloat(@ "hash_718bb8e6fbb6438e", 10);
  mobilearmory thread br_functional_poi::gotopoistateontimer("mobile_armory", 2, var_27460bcbd1bfe134);
  br_functional_poi::showmiscmessagetoteam(mobilearmory.ownerteam, "br_mobile_armory_charging", var_27460bcbd1bfe134, int(var_27460bcbd1bfe134 * 1000));
  var_3aeae3482258f1f3 = utility::getfx("poi_mobile_armory_charging");
  playFXOnTag(var_3aeae3482258f1f3, mobilearmory, "tag_origin");
  mobilearmory playLoopSound("truck_reversebeep_lp");
}

function _onexitchargingstate(mobilearmory) {
  var_3aeae3482258f1f3 = utility::getfx("poi_mobile_armory_charging");
  stopFXOnTag(var_3aeae3482258f1f3, mobilearmory, "tag_origin");
  mobilearmory stoploopsound();
}

function _onenteractivestate(mobilearmory) {
  outlineasset = br_functional_poi::getinteractiveoutlineasset();
  mobilearmory.interactiveelement hudoutlineenable(outlineasset);
  level thread br::teamsplashbr("br_mobile_armory_activate", mobilearmory.player, mobilearmory.ownerteam);
  mobilearmory.interactiveelement makeusable();
  mobilearmory.interactiveelement setHintString(&"mp/br_use_mobile_armory");
  mobilearmory thread _mobilearmoryusethink();
  activetimeseconds = getdvarfloat(@ "hash_e9149bfe8d43e5a0", 15);
  mobilearmory thread br_functional_poi::gotopoistateontimer("mobile_armory", 3, activetimeseconds);
  br_functional_poi::showmiscmessagetoteam(mobilearmory.ownerteam, "br_mobile_armory_active", activetimeseconds, int(activetimeseconds * 1000));
}

function _onexitactivestate(mobilearmory) {
  mobilearmory.interactiveelement hudoutlinedisable();
  mobilearmory _mobilearmoryendusethink();
  mobilearmory.interactiveelement makeunusable();
  br_functional_poi::showmiscmessagetoteam(mobilearmory.ownerteam, "br_mobile_armory_cooldown", 3);
  mobilearmory.ownerteam = undefined;
}

function _onentercooldownstate(mobilearmory) {
  cooldowntimeseconds = getdvarfloat(@ "hash_8f082ed019c7f63d", 120);
  mobilearmory thread br_functional_poi::gotopoistateontimer("mobile_armory", 0, cooldowntimeseconds);
}