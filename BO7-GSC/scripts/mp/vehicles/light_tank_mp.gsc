/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\light_tank_mp.gsc
*************************************************/

#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_60e83c26eb0cc317;
#using script_7b1e082b2533e255;
#using script_d661692006989e6;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_spawn;
#using scripts\common\vehicle_tracking;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\arm_vehicles;
#using scripts\mp\outofbounds;

#namespace light_tank_mp;

function light_tank_mp_init() {
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"activate", &light_tank_mp_activate);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"hash_5344fc85781d6817", &light_tank_mp_startcapture);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"hash_244fcbe8956a9728", &light_tank_mp_endcapture);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"hash_50e564d0131cc7fa", &light_tank_mp_filterdropspawns);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"hash_c6288b0c99f01a83", &light_tank_mp_getdropspawnignorelist);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"spawn", &light_tank_mp_spawncallback);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"initlate", &light_tank_mp_initlate);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"ondeathrespawn", &light_tank_mp_ondeathrespawncallback);
  vehicle_tracking::function_2b4ad1f3a68a848f(%"hash_511d52fb0fdd07c7", 6);
  vehicle_tracking::function_5e28a72fa076ebb8(%"hash_511d52fb0fdd07c7", 3);
  join_team_aggregator::registeronplayerjointeamcallback(utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"hash_e0745233ed3cfcaf"));
  light_tank_mp_initspawning();
  light_tank_mp_initcapture();
}

function light_tank_mp_initlate() {}

function light_tank_mp_initspawning() {
  leveldataforvehicle = vehicle_spawn::get_data(%"hash_511d52fb0fdd07c7");
  leveldataforvehicle.abandonedtimeoutcallback = utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"timeout");

  if(game_utility::getgametype() == "arm") {
    leveldataforvehicle.abandonedtimeoutdelay = 105;
    leveldataforvehicle.respawndelay = level.tankrespawntime;
    return;
  }

  leveldataforvehicle.abandonedtimeoutdelay = 40;
}

function light_tank_mp_initcapture() {
  val::group_register("vehicleCapture", ["offhand_weapons", "weapon", "killstreaks", "supers"]);
}

function light_tank_mp_activate(vehicle) {
  vehicle thread bctracking();
  outofbounds::registerentforoob(vehicle, "vehicle");
}

function light_tank_mp_startcapture(vehicle, owner, team) {
  if(isDefined(owner)) {
    light_tank_mp_createownercaptureobject(vehicle, owner);
  }

  if(level.teambased) {
    light_tank_mp_createothercaptureobject(vehicle);
  }
}

function light_tank_mp_endcapture(vehicle) {
  vehicle light_tank_mp_deletecaptureobjects();
}

function light_tank_mp_createownercaptureobject(vehicle, owner) {
  captureobject = spawn("script_model", vehicle gettagorigin("TAG_PLAYER"));
  captureobject linkTo(vehicle);
  captureobject light_tank_mp_setupcaptureobject(0.5);
  captureobject.vehicle = vehicle;
  vehicle.ownercaptureobject = captureobject;
  captureobject thread light_tank_mp_monitorownercapture(owner, vehicle);
  captureobject thread light_tank_mp_monitorownercapturevisibility(owner);
  return captureobject;
}

function light_tank_mp_createothercaptureobject(vehicle) {
  captureobject = spawn("script_model", vehicle gettagorigin("TAG_PLAYER"));
  captureobject linkTo(vehicle);
  captureobject light_tank_mp_setupcaptureobject(3);
  captureobject.vehicle = vehicle;
  vehicle.othercaptureobject = captureobject;
  captureobject thread light_tank_mp_monitorothercapture(vehicle);
  captureobject thread light_tank_mp_monitorothercapturevisibility();
  return captureobject;
}

function light_tank_mp_setupcaptureobject(usetime) {
  self makeusable();
  self setCursorHint("HINT_BUTTON");

  if(!game_utility::function_d3f8957534dc62af()) {
    self setHintString(&"killstreaks_hints/bradley_capture");
  }

  self sethinttag("none");
  self sethintdisplayrange(200);
  self sethintdisplayfov(360);
  self setuserange(200);
  self setusefov(360);
  self sethintonobstruction("show");
  self setuseholdduration("duration_none");
  self setusehideprogressbar(1);
  self.userate = 1;
  self.curprogress = 0;
  self.usetime = usetime;
  self.inuse = 0;
  self.playerusing = undefined;
  self.id = "care_package";
}

function light_tank_mp_deletecaptureobject() {
  if(isDefined(self.playerusing)) {
    light_tank_mp_playerstopcapture(self.playerusing);
  }

  self delete();
}

function light_tank_mp_deletecaptureobjects() {
  if(isDefined(self.ownercaptureobject)) {
    self.ownercaptureobject light_tank_mp_deletecaptureobject();
  }

  if(isDefined(self.othercaptureobject)) {
    self.othercaptureobject light_tank_mp_deletecaptureobject();
  }
}

function light_tank_mp_monitorownercapture(owner, vehicle) {
  self endon(#"death");
  owner endon(#"disconnect");
  self.vehicle = vehicle;

  while(true) {
    self waittillmatch(#"trigger", owner);

    if(light_tank_mp_canstartcapture(owner)) {
      self.playerusing = owner;
      self.inuse = 1;
      light_tank_mp_playerstartcapture(owner);
      captured = light_tank_mp_monitorcaptureinternal();
      self.playerusing = undefined;
      self.curprogress = 0;
      self.inuse = 0;
      light_tank_mp_playerstopcapture(owner);

      if(captured && utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"capture")) {
        thread[[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"capture")]](vehicle, owner);
      }

      waitframe();
    }
  }
}

function light_tank_mp_monitorothercapture(vehicle) {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(light_tank_mp_canstartcapture(player)) {
      self.playerusing = player;
      self.inuse = 1;
      light_tank_mp_playerstartcapture(player);
      captured = light_tank_mp_monitorcaptureinternal();
      self.playerusing = undefined;
      self.curprogress = 0;
      self.inuse = 0;

      if(isDefined(player)) {
        light_tank_mp_playerstopcapture(player);
      }

      if(captured && utility::issharedfuncdefined(%"hash_511d52fb0fdd07c7", #"capture")) {
        thread[[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"capture")]](vehicle, player);
      }

      waitframe();
    }
  }
}

function light_tank_mp_monitorcaptureinternal() {
  self.playerusing endon(#"death_or_disconnect");

  while(light_tank_mp_cankeepcapturing()) {
    self.curprogress += level.framedurationseconds * self.userate;

    if(self.curprogress >= self.usetime) {
      return 1;
    }

    self.playerusing gameobjects::updateuiprogress(self, 1);
    waitframe();
  }
}

function light_tank_mp_monitorownercapturevisibility(owner) {
  self endon(#"death");

  while(isDefined(owner)) {
    foreach(player in level.players) {
      self disableplayeruse(player);

      if(player == owner) {
        if(isDefined(self.playerusing)) {
          if(light_tank_mp_cankeepcapturing()) {
            self enableplayeruse(owner);
          }

          continue;
        }

        if(light_tank_mp_canstartcapture(owner)) {
          self enableplayeruse(owner);
        }
      }
    }

    wait 0.1;
  }

  thread light_tank_mp_deletecaptureobject();
}

function light_tank_mp_monitorothercapturevisibility() {
  self endon(#"death");

  while(true) {
    if(isDefined(self.playerusing)) {
      foreach(player in level.players) {
        self disableplayeruse(player);

        if(player == self.playerusing) {
          if(light_tank_mp_cankeepcapturing()) {
            self enableplayeruse(player);
          }
        }
      }
    } else {
      foreach(player in level.players) {
        self disableplayeruse(player);

        if(light_tank_mp_canstartcapture(player)) {
          self enableplayeruse(player);
        }
      }
    }

    wait 0.1;
  }
}

function light_tank_mp_canstartcapture(player) {
  if(self.vehicle.isdestroyed) {
    return false;
  }

  if(!isDefined(player)) {
    return false;
  }

  if(!player player::isreallyalive()) {
    return false;
  }

  if(player.team == "spectator") {
    return false;
  }

  if(!player val::get("vehicle_use")) {
    return false;
  }

  if(!vehicle_interact::function_a6656fc74b98d1c9(player, self.vehicle)) {
    return false;
  }

  return true;
}

function light_tank_mp_cankeepcapturing() {
  if(self.vehicle.isdestroyed) {
    return false;
  }

  if(!self.playerusing val::get("vehicle_use")) {
    return false;
  }

  if(!vehicle_interact::function_a6656fc74b98d1c9(self.playerusing, self.vehicle)) {
    return false;
  }

  if(!self.playerusing useButtonPressed()) {
    return false;
  }

  if(self.playerusing isonladder()) {
    return false;
  }

  if(self.playerusing meleeButtonPressed()) {
    return false;
  }

  if(distancesquared(self.playerusing.origin, self.origin) > 90000) {
    return false;
  }

  return true;
}

function light_tank_mp_playerstartcapture(player) {
  player val::group_set("vehicleCapture", 0);
  player gameobjects::updateuiprogress(self, 0);
}

function light_tank_mp_playerstopcapture(player) {
  if(player player::isreallyalive()) {
    player val::group_reset("vehicleCapture");
  }

  player gameobjects::updateuiprogress(self, 0);
}

function light_tank_mp_shouldawardattacker(vehicle, attacker) {
  if(!isDefined(attacker)) {
    return false;
  }

  if(level.teambased && attacker.team == vehicle.team) {
    return false;
  }

  if(attacker == vehicle.owner) {
    return false;
  }

  return true;
}

function bctracking() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    if(team_utility::isgameplayteam(self.team)) {
      nearplayers = utility::playersinsphere(self.origin, 3000);

      foreach(player in nearplayers) {
        validplayer = player player::isreallyalive() && player_utility::isenemy(player);

        if(!validplayer) {
          continue;
        }

        playerfacingdir = anglesToForward(player getplayerangles());
        var_a6ee23013a5b6099 = math::anglebetweenvectors(playerfacingdir, self.origin - player.origin);

        if(var_a6ee23013a5b6099 <= 60) {
          if(self sightconetrace(player getEye(), self) > 0.1) {}

          waitframe();
        }
      }
    }

    wait 0.1;
  }
}

function light_tank_mp_spawncallback(spawndata, faildata) {
  assert(vehicle::is_loaded(%"hash_511d52fb0fdd07c7"));
  [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"initspawndata")]](spawndata);

  if(!isDefined(spawndata.spawnmethod)) {
    spawndata.spawnmethod = "place_at_position_unsafe";
  }

  if(!isDefined(spawndata.showheadicon)) {
    spawndata.showheadicon = 0;
  }

  spawndata.cantimeout = 0;
  vehicle = [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"hash_872110efb4d498e4")]](spawndata, faildata);
  return vehicle;
}

function light_tank_mp_ondeathrespawncallback() {
  thread light_tank_mp_waitandspawn();
}

function light_tank_mp_waitandspawn() {
  if(!vehicle::is_loaded(%"hash_511d52fb0fdd07c7")) {
    return;
  }

  oldspawndata = vehicle_tracking::function_d2bad728e2163c17();

  if(isDefined(oldspawndata.basevehiclespawndata)) {
    oldspawndata = oldspawndata.basevehiclespawndata;
  }

  spawndata = spawnStruct();
  vehicle_tracking::function_2b6c8c165ab5f521(oldspawndata, spawndata);
  [[utility::getsharedfunc(%"hash_511d52fb0fdd07c7", #"copyspawndata")]](oldspawndata, spawndata);
  faildata = spawnStruct();
  vehicle = vehicle_spawn::function_d9bf163821eb62c6(%"hash_511d52fb0fdd07c7", spawndata, faildata);

  if(isDefined(vehicle)) {
    if(game_utility::getgametype() == "arm") {
      if(flags::gameflag("prematch_done")) {
        arm_vehicles::droptank_playincomingdialog(spawndata);
      }

      foreach(player in level.players) {
        if(player.team == vehicle.team) {
          player lower_message::setlowermessageomnvar("gw_iav_respawn", undefined, 5);
        }
      }
    }
  }
}

function light_tank_mp_filterdropspawns(dropspawns) {
  var_c4363fc686f27130 = dropspawns;

  if(isDefined(level.vehspawnvol)) {
    var_c4363fc686f27130 = [];

    foreach(dropspawn in dropspawns) {
      if(ispointinvolume(dropspawn.origin, level.vehspawnvol)) {
        var_c4363fc686f27130[var_c4363fc686f27130.size] = dropspawn;
      }
    }
  }

  return var_c4363fc686f27130;
}

function light_tank_mp_getdropspawnignorelist(ignorelist) {
  var_83715b3a2aa11f93 = [];
  var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = ignorelist;

  if(isDefined(level.helis)) {
    var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = level.helis;
  }

  if(isDefined(level.littlebirds)) {
    var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = level.littlebirds;
  }

  if(isDefined(level.supportdrones)) {
    var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = level.supportdrones;
  }

  var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = vehicle_tracking::function_ff2863e4171248be("emp_drone");
  var_83715b3a2aa11f93[var_83715b3a2aa11f93.size] = vehicle_tracking::function_ff2863e4171248be("cruise_predator");
  return utility::array_combine_multiple(var_83715b3a2aa11f93);
}