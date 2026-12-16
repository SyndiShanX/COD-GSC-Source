/**********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_satellite_truck.gsc
**********************************************************/

#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_functional_poi.gsc;
#using script_7b1e082b2533e255;
#using scripts\mp\br\gametypes\br_plunder.gsc;
#using scripts\common\utility;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;

#namespace br_satellite_truck;

function init() {
  level.br_satellite_truck_enabled = getdvarint(@ "scr_br_satellite_truck", 0) != 0;

  if(!level.br_satellite_truck_enabled) {
    return;
  }

  level._effect["poi_sat_truck_available"] = loadfxasset("vfx_iw8_br_gameplay_poi_satnav_white");
  level._effect["poi_sat_truck_charging"] = loadfxasset("vfx_iw8_br_gameplay_poi_satnav_red");
  level.br_satellitetruck = [];
  level.satellitetruckactivetimeseconds = getdvarfloat(@ "hash_aed581beb83f1b08", 15);
  level.satellitetruckplundercost = getdvarint(@ "hash_e361609d81154a08", 1);
  br_functional_poi::initstatemachineforpoitype("satellite_truck");
  br_functional_poi::registerstatecallbacksforpoitype("satellite_truck", 0, &_onenterdefaultstate, undefined, &_onexitdefaultstate);
  br_functional_poi::registerstatecallbacksforpoitype("satellite_truck", 1, &_onenterchargingstate, undefined, &_onexitchargingstate);
  br_functional_poi::registerstatecallbacksforpoitype("satellite_truck", 2, &_onenteractivestate, undefined, &_onexitactivestate);
  br_functional_poi::registerstatecallbacksforpoitype("satellite_truck", 3, &_onenterscanningstate, undefined, &_onexitscanningstate);
  br_functional_poi::registerstatecallbacksforpoitype("satellite_truck", 4, &_onentercooldownstate, undefined, undefined);
}

function spawnsatellitetruck(struct) {
  if(!level.br_satellite_truck_enabled) {
    return;
  }

  var_fe1f36aacc51f07 = spawn("script_model", struct.origin);

  if(isDefined(struct.angles)) {
    var_fe1f36aacc51f07.angles = struct.angles;
  }

  var_fe1f36aacc51f07 setModel("veh8_mil_lnd_mkilo23_skud_static2");
  var_bb2a1fb53206a0d3 = utility::getStruct(struct.target, "targetname");

  if(!isDefined(var_fe1f36aacc51f07.satellitekeyboard)) {
    satellitekeyboard = spawn("script_model", var_bb2a1fb53206a0d3.origin);

    if(isDefined(var_bb2a1fb53206a0d3.angles)) {
      satellitekeyboard.angles = var_bb2a1fb53206a0d3.angles;
    }

    satellitekeyboard setModel("electrical_elevator_access_keypad_01");
    satellitekeyboard setCursorHint("HINT_NOICON");
    satellitekeyboard setuseholdduration("duration_medium");
    satellitekeyboard sethintdisplayfov(120);
    satellitekeyboard setusefov(120);
    satellitekeyboard setuserange(80);
    satellitekeyboard setusepriority(-1);
    var_fe1f36aacc51f07.satellitekeyboard = satellitekeyboard;
  }

  satelliteiconid = objidpoolmanager::requestobjectiveid(1);

  if(satelliteiconid != -1) {
    objidpoolmanager::objective_add_objective(satelliteiconid, "active", (0, 0, 0), "hud_icon_br_satellite_truck");
    objidpoolmanager::update_objective_onentity(satelliteiconid, var_fe1f36aacc51f07);
    objidpoolmanager::update_objective_setbackground(satelliteiconid, 1);
    objidpoolmanager::objective_playermask_hidefromall(satelliteiconid);
    var_fe1f36aacc51f07.satelliteiconid = satelliteiconid;
    var_fe1f36aacc51f07 thread _satellitetruckmanageminimapicon();
  } else {
    println("<dev string:x24>");
  }

  level.br_satellitetruck[level.br_satellitetruck.size] = var_fe1f36aacc51f07;
  return var_fe1f36aacc51f07;
}

function onprematchdone() {
  foreach(satellitetruck in level.br_satellitetruck) {
    satellitetruck br_functional_poi::gotopoistate("satellite_truck", 0);
  }
}

function _satellitetruckmanageminimapicon() {
  satellitetruck = self;
  satellitetruck endon(#"death");
  updateinterval = 1;
  visibleradius = 5000;
  satellitetruck.playersinrange = [];

  while(true) {
    wait updateinterval;

    if(!level.br_prematchstarted) {
      continue;
    }

    foreach(player in satellitetruck.playersinrange) {
      if(isDefined(player)) {
        objidpoolmanager::objective_playermask_hidefrom(satellitetruck.satelliteiconid, player);
      }
    }

    satellitetruck.playersinrange = player_utility::script_getplayersinradius(satellitetruck.origin, visibleradius);

    foreach(player in satellitetruck.playersinrange) {
      if(player.team == satellitetruck.playerteam && satellitetruck.currentstate == 3) {
        continue;
      }

      objidpoolmanager::objective_playermask_addshowplayer(satellitetruck.satelliteiconid, player);
    }
  }
}

function _satellitetruckstartsound() {
  satellitetruck = self;
  var_f513221d85d0e72 = satellitetruck;
  var_3fa45e747dfc6a1c = satellitetruck.satellitekeyboard;
  assert(isDefined(var_3fa45e747dfc6a1c), "<dev string:x4f>");

  while(true) {
    satellitetruck waittill(#"poi_state_change");
    state = satellitetruck.currentstate;

    if(!isDefined(satellitetruck.audiostate)) {
      satellitetruck.audiostate = state;
    } else if(satellitetruck.audiostate == state) {
      continue;
    }

    satellitetruck.audiostate = state;

    switch (state) {
      default:
        break;
      case 0:
        break;
      case 1:
        var_f513221d85d0e72 playSound("truck_sattruck_initialstartup_os");
        wait 7.5;
        var_f513221d85d0e72 playLoopSound("truck_sattruck_idling_lp");
        break;
      case 2:
        break;
      case 3:
        satellitetruck.isscanning = 1;
        var_3fa45e747dfc6a1c playSound("truck_sattruck_initdeploy_os");
        wait 4;
        var_3fa45e747dfc6a1c playLoopSound("truck_sattruck_scanning_lp");
        break;
      case 4:
        var_f513221d85d0e72 playSound("truck_sattruck_engineoff");

        if(satellitetruck.isscanning) {
          var_3fa45e747dfc6a1c playSound("truck_sattruck_scanning_off");
          satellitetruck.isscanning = undefined;
          wait 0.05;
          var_3fa45e747dfc6a1c stoploopsound();
        }

        wait 0.45;
        var_f513221d85d0e72 stoploopsound();
        break;
    }
  }
}

function _satellitetruckendusethink() {
  satellitetruck = self;
  satellitetruck notify(#"satellitetruckusethinkend");
}

function _satellitetruckusethink() {
  satellitetruck = self;
  satellitetruck endon(#"death");
  satellitetruck _satellitetruckendusethink();
  satellitetruck endon(#"satellitetruckusethinkend");
  satellitetruck thread _satellitetruckstartsound();
  originalstate = satellitetruck br_functional_poi::getcurrentpoistate();

  while(true) {
    satellitetruck.satellitekeyboard waittill(#"trigger", player);

    if(satellitetruck br_functional_poi::getcurrentpoistate() != originalstate) {
      return;
    }

    if(satellitetruck br_functional_poi::getcurrentpoistate() == 0) {
      if(player.plundercount < level.satellitetruckplundercost) {
        player hud_message::showerrormessage(%"mp_br_ingame/not_enough_plunder_activate");
        continue;
      } else {
        player br_plunder::playersetplundercount(player.plundercount - level.satellitetruckplundercost);
      }
    }

    if(originalstate == 0) {
      satellitetruck.playerteam = player.team;
      satellitetruck thread br_functional_poi::gotopoistate("satellite_truck", 1);
      return;
    }

    if(originalstate == 2) {
      satellitetruck.playerteam = player.team;
      satellitetruck thread br_functional_poi::gotopoistate("satellite_truck", 3);
    }
  }
}

function _satellitetruckactivate() {
  satellitetruck = self;
  satellitetruck endon(#"death");
  level thread br::teamsplashbr("br_satellite_truck_active", satellitetruck.player, satellitetruck.playerteam);
  sweepcount = 0;
  sweepspeed = getdvarint(@ "hash_53e16ec28b970932", 500);
  var_67d11960d9f19fcc = getdvarint(@ "hash_d1658ac67eb8d4a8", 2);

  while(sweepcount * var_67d11960d9f19fcc <= level.satellitetruckactivetimeseconds) {
    triggerportableradarpingteam(self.origin, satellitetruck.playerteam, 5000, sweepspeed);
    sweepcount++;
    wait var_67d11960d9f19fcc;
  }

  var_3a2bb369c59948da = getdvarfloat(@ "hash_9a9c532332e3743d", 3);
  br_functional_poi::showmiscmessagetoteam(satellitetruck.playerteam, "br_satellite_truck_cooldown", var_3a2bb369c59948da);
  satellitetruck thread br_functional_poi::gotopoistate("satellite_truck", 4);
}

function _onenterdefaultstate(satellitetruck) {
  outlineasset = br_functional_poi::getinteractiveoutlineasset();
  satellitetruck.satellitekeyboard hudoutlineenable(outlineasset);
  satellitetruck.satellitekeyboard makeusable();
  satellitetruck.satellitekeyboard setHintString(&"mp/br_activate_satellite_truck");
  satellitetruck thread _satellitetruckusethink();
  var_e88935e795659227 = utility::getfx("poi_sat_truck_available");
  playFXOnTag(var_e88935e795659227, satellitetruck, "tag_origin");
}

function _onexitdefaultstate(satellitetruck) {
  satellitetruck.satellitekeyboard hudoutlinedisable();
  satellitetruck _satellitetruckendusethink();
  satellitetruck.satellitekeyboard makeunusable();
  var_e88935e795659227 = utility::getfx("poi_sat_truck_available");
  stopFXOnTag(var_e88935e795659227, satellitetruck, "tag_origin");
}

function _onenterchargingstate(satellitetruck) {
  var_27460bcbd1bfe134 = getdvarfloat(@ "hash_9ecb6742d002ed16", 10);
  satellitetruck thread br_functional_poi::gotopoistateontimer("satellite_truck", 2, var_27460bcbd1bfe134);
  br_functional_poi::showmiscmessagetoteam(satellitetruck.playerteam, "br_satellite_truck_charging", var_27460bcbd1bfe134, int(var_27460bcbd1bfe134 * 1000));
  var_3aeae3482258f1f3 = utility::getfx("poi_sat_truck_charging");
  playFXOnTag(var_3aeae3482258f1f3, satellitetruck, "tag_origin");
}

function _onexitchargingstate(satellitetruck) {
  var_3aeae3482258f1f3 = utility::getfx("poi_sat_truck_charging");
  stopFXOnTag(var_3aeae3482258f1f3, satellitetruck, "tag_origin");
}

function _onenteractivestate(satellitetruck) {
  outlineasset = br_functional_poi::getinteractiveoutlineasset();
  satellitetruck.satellitekeyboard hudoutlineenable(outlineasset);
  satellitetruck.satellitekeyboard makeusable();
  satellitetruck.satellitekeyboard setHintString(&"mp/br_use_satellite_truck");
  satellitetruck thread _satellitetruckusethink();
}

function _onexitactivestate(satellitetruck) {
  satellitetruck.satellitekeyboard hudoutlinedisable();
  satellitetruck _satellitetruckendusethink();
  satellitetruck.satellitekeyboard makeunusable();
}

function _onenterscanningstate(satellitetruck) {
  satellitetruck thread _satellitetruckactivate();
}

function _onexitscanningstate(satellitetruck) {
  satellitetruck.playerteam = undefined;
}

function _onentercooldownstate(satellitetruck) {
  cooldowntimeseconds = getdvarfloat(@ "hash_2333f90f274605a5", 15);
  satellitetruck thread br_functional_poi::gotopoistateontimer("satellite_truck", 0, cooldowntimeseconds);
}