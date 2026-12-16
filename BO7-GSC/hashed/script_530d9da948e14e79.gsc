/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_530d9da948e14e79.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_359c9cda9983c8fc;
#using script_380ce71bf263d28b;
#using script_404639602411b94b;
#using script_5151aa1c43d055dc;
#using script_6485a077ba2bd020;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;

#namespace namespace_394d9d635c80d34;

function private autoexec __init__system__() {
  system::register(#"hash_264287452f1bc131", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"hash_c8ba07f17af409f5", #"use", &usehelicopter);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"hash_c8ba07f17af409f5", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  utility::registersharedfunc(%"hash_70928681f4fb1025", #"exitstart", &function_f673263c798b41ca);
}

function private function_c2243f35e77648b2(params) {
  return namespace_4e282cd6c250c6ed::function_c2243f35e77648b2(params);
}

function private function_f673263c798b41ca(vehicle, seatid, newseatid, player, data, specialexit) {
  namespace_4e282cd6c250c6ed::function_f673263c798b41ca(vehicle, seatid, newseatid, player, data, specialexit);
  player notifyonplayercommandremove("side_scroller_vehicle_fire2_press", "+frag");
}

function private usehelicopter(params) {
  level endon(#"ztron_game_is_over");
  owner = params.player;
  owner endon(#"disconnect");

  if(!isDefined(owner) || isDefined(owner.ztron.vehicle) || owner.ztron.var_3a0e59b5edb3607a) {
    return;
  }

  if(!level.ztron.var_74a3707334cfe144) {
    if(owner.ztron.var_a4c2f70bbc713f98) {
      owner notify(#"ztron_playerDumpFPS");
      waitframe();
    }
  }

  if(!isDefined(owner.ztron)) {
    owner.ztron = spawnStruct();
  }

  helicopter = owner function_740b8302665cfa7b();

  if(!isDefined(helicopter)) {
    return;
  }

  owner.ztron.vehicle = helicopter;
  helicopter thread namespace_52aba2f352ef9408::function_1544885c712921f8(owner);
  owner.ztron.var_3a0e59b5edb3607a = 1;
  owner namespace_5dacfe5e65973b06::function_cfec1a67cabe8e3e(1);
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  duration = itemdata.duration ?? 30;
  owner thread function_b2079861dcf45e3f(helicopter);
  owner thread namespace_4e282cd6c250c6ed::function_883e16bfa85e0e1d(duration);
  owner thread namespace_4e282cd6c250c6ed::function_700541b3ad1ae991();

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() != 3) {
    owner namespace_a9612201fa22447e::function_787d89891b886acf("VEH_EXIT_HINT");
  }

  owner notifyonplayercommand("side_scroller_vehicle_fire2_press", "+frag");
}

function private function_740b8302665cfa7b() {
  vehiclespawndata = spawnStruct();
  vehiclespawndata.origin = self.origin + (0, 0, 85);
  vehiclespawndata.angles = (0, 90, 0);
  vehiclespawndata.script_modelname = "xcomp_ztron_sat_mini_heli_light_attack";
  vehiclespawndata.var_305ce2bb6ec0993d = self.ztron.color;
  faildata = spawnStruct();
  helicopter = vehicle::spawn("veh_ztron_mil_us_heli_medium_side_scroller", vehiclespawndata);

  if(!isDefined(helicopter)) {
    namespace_9b1aa3bb57fcf203::debugmsg(" ztron spawnZtronHelicopter failed for player:" + self.name + " reason:" + faildata.fail, 1);
    return;
  }

  helicopter.team = self.team;
  helicopter.owner = self;
  helicopter.var_9ba75406da00630d = 1;
  helicopter.var_849fcb3eb42036fa = 1;
  helicopter.var_f4cb64a84a917d5b = 1;
  helicopter.var_835720ad72ea8a37 = 0;
  helicopter.var_826c7bc2c0346845 = 1;
  helicopter.var_db82627454f19499 = 1;
  helicopter.var_36c9b449d0f1069d = 1;
  level thread vehicle_occupancy::enter(helicopter, "driver", self, undefined, 1);
  namespace_c67400d02dd6cfd9::function_37facbabb748eff2();
  helicopter makeunusable();
  helicopter.health = 9999999;
  vfx = "vehicle_light_" + self.ztron.color;
  playfxontagforclients(utility::getfx(vfx), helicopter, "tag_origin", self);
  return helicopter;
}

function private function_b2079861dcf45e3f(helicopter) {
  self endon(#"disconnect");
  helicopter endon(#"entitydeleted");
  level endon(#"ztron_game_is_over");

  while(true) {
    msg = utility::waittill_any_return("side_scroller_vehicle_fire2_press");
    currenttime = gettime();

    if(!isDefined(helicopter.lastfiretime)) {
      helicopter.lastfiretime = 0;
    }

    if(currenttime - helicopter.lastfiretime > 2000) {
      function_22d75d7639272b3(helicopter);
      helicopter.lastfiretime = currenttime;
      helicopter notify(#"heli_bomb_dropped");
    }
  }
}

function function_22d75d7639272b3(helicopter, var_ace095d8272e7d34 = undefined) {
  velocity = helicopter vehicle_getvelocity();
  bombvelocity = (0, 350, 0);

  if(!isDefined(var_ace095d8272e7d34)) {
    var_ace095d8272e7d34 = helicopter.origin;
  }

  if(velocity[1] > 0) {
    bombvelocity = (0, velocity[1] + 350, 0);
  }

  originoffset = (0, 0, -20);
  originoffset += (0, velocity[1] * 0.15, velocity[2] * 0.15);
  bomb = magicgrenademanual("sat_ztron_side2_helo_grenade", var_ace095d8272e7d34 + originoffset, bombvelocity, 5, self);
  playsoundatpos(var_ace095d8272e7d34 + originoffset, "exp_ztron_choppergunner_bomb_drop");

  foreach(otherplayer in level.players) {
    if(!otherplayer.ztron.vehicle) {
      continue;
    }

    bomb function_9219aa7e250cc209(otherplayer.ztron.vehicle);
  }

  bomb thread namespace_e6756f0c82737c63::function_f7f5dd74398250bc(0.2);
}