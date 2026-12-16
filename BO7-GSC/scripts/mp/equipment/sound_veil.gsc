/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\sound_veil.gsc
***********************************************/

#using scripts\mp\equipment\haywire.gsc;
#using scripts\anim\combat_utility;
#using scripts\common\ae_utility;
#using scripts\common\elevators;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\hud_message;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\shellshock;
#using scripts\mp\supers;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\print;
#using scripts\mp\utility\shellshock_utility;
#using scripts\mp\weapons;

#namespace sound_veil;

function autoexec main() {
  soundveil_init();
}

function soundveil_init() {
  utility::flag_wait("supers_initialized");

  setdevdvarifuninitialized(@ "hash_7ab7001b47624fdc", 0);
  setdevdvarifuninitialized(@ "hash_aa851e1cd1444734", 0);

  weapons::registerusedcallback("sound_veil", &soundveil_used);
}

function soundveil_used(grenade) {
  grenade endon(#"death");
  self endon(#"disconnect");

  print::printgameaction("<dev string:x24>", self);

  if(!isDefined(level.var_b64827726493f59d)) {
    level.var_b64827726493f59d = 0;
  }

  grenade ent_manager::registerspawn(1, &soundveil_destroy);
  thread weapons::monitordisownedgrenade(self, grenade);
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade waittill(#"missile_stuck", stuckto);

  if(isDefined(stuckto) && stuckto vehicle::is_vehicle()) {
    grenade.vehicle_stuck = 1;
  }

  if(isDefined(level.var_59abd25eeb5b2fed)) {
    canplant = grenade[[level.var_59abd25eeb5b2fed]]();

    if(!canplant) {
      supers_mp::refundsuper();
      hud_message::showerrormessage(%"equipment/plant_failed");
      grenade delete();
      return;
    }
  }

  grenade setscriptablepartstate("plant", "active", 0);
  grenade setotherent(self);
  grenade setnodeploy(1);
  grenade setnonstick(1);
  grenade.issuper = 1;
  grenade.superid = level.superglobals.staticsuperdata["super_sound_veil"].id;
  grenade.usedcount = 0;
  grenade.deployingplayer = self;
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  grenade.activetargets = [];
  trigger = spawn("trigger_rotatable_radius", grenade.origin, 0, 80, 300);
  trigger.angles = grenade.angles;
  grenade.trigger = trigger;
  trigger enablelinkTo();
  trigger linkTo(grenade);
  var_780303e63ea9cec8 = isDefined(self.perks["specialty_rugged_eqp"]);
  weapons::onequipmentplanted(grenade, "sound_veil_mp", &soundveil_destroy);
  level thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Tactical_Static", self);
  maxhealth = var_780303e63ea9cec8 ? 225 : 150;

  if(isDefined(self.perks["specialty_mod_health_max"])) {
    maxhealth = 225;
  }

  grenade thread damage::monitordamage(maxhealth, "hitequip", &function_8102a84d96c40f93, &function_d6f3cf98d23e35dd, 0);
  grenade emp_debuff::set_apply_emp_callback(&function_e60b3460048e2f3b);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &soundveil_empapplied;
  }

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &soundveil_empcleared;
  }

  grenade haywire::function_7f69a1eb3d590f76(&function_6cfe31269400c80a);
  grenade function_a4ebfb83ec0621b9(&soundveil_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  grenade soundveil_enable();
  challenges::function_a0936b0e5b4550f3("super_sound_veil", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function function_aa4f22db8c717b04(timeout, var_7ca82e2137d3005d) {
  self endon(#"destroyed");
  self notify(#"hash_3e0716093f9001f0");
  self endon(#"hash_3e0716093f9001f0");
  level endon(#"game_ended");
  result = utility::waittill_any_timeout(timeout, "death");

  if(var_7ca82e2137d3005d) {
    function_e24d36d5426767f8();
    return;
  }

  soundveil_destroy();
}

function function_87f78ea8b7bf57c7(player) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon(#"missile_stuck");
  player endon(#"disconnect");
  msg = utility::waittill_any_timeout(2, "touching_platform");

  if(msg == "timeout") {
    return;
  }

  groundentity = undefined;
  ignoreents = vehicle_getarrayinradius(self.origin, 500, 500);
  ignoreents[ignoreents.size] = self;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 0, 1);
  tracestart = self.origin;
  var_fbaf852c9cb6dff8 = -2000;
  traceend = self.origin + (0, 0, var_fbaf852c9cb6dff8);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);
  groundentity = traceresults["entity"];

  if(isDefined(groundentity)) {
    if(utility::function_c88d082fda96f51b(groundentity)) {
      self.origin += (0, 0, 1.6);
      self linkTo(groundentity);
    }
  }
}

function function_d6f3cf98d23e35dd(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  modifieddamage = utility::handlemeleedamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage, attacker);

  if(!isagent(attacker)) {
    weapons::equipmenthit(self.owner, attacker, objweapon, type);
  }

  return modifieddamage;
}

function function_8102a84d96c40f93(data) {
  attacker = data.attacker;

  if(isPlayer(attacker) && player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }

  soundveil_destroy(data);
}

function soundveil_destroy(data) {
  if(!isDefined(self)) {
    return;
  }

  hasattacker = 0;

  if(isDefined(data) && isDefined(data.attacker)) {
    hasattacker = 1;
    function_f6a692036d42f623(data.attacker);
  }

  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }

  if(isDefined(self.navobstacle)) {
    destroynavobstacle(self.navobstacle);
  }

  function_5def8499aa94fcf3();
  thread soundveil_delete(hasattacker);
  self setscriptablepartstate("activate", "neutral", 0);
  self setscriptablepartstate("destroy", "active", 0);
  self notify(#"destroyed");
}

function soundveil_delete(wasdestroyed) {
  self endon(#"death");

  if(!isDefined(self)) {
    iprintln("<dev string:x37>");
  }

  self.exploding = 1;

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  if(isPlayer(self.owner)) {
    self.owner challenges::function_a0936b0e5b4550f3("super_sound_veil", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"end"), self.usedcount);
    analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
    self.owner weapons::removeequip(self);
  }

  wait 2;
  ent_manager::deregisterspawn();

  if(isDefined(self)) {
    self delete();
  }
}

function function_f6a692036d42f623(attacker) {
  if(isPlayer(attacker) && player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function function_e60b3460048e2f3b(data) {
  if(!(isDefined(data) && isDefined(data.victim))) {
    return;
  }

  data.victim endon(#"death");
  data.victim endon(#"destroyed");
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim soundveil_disable();
  wait 6;
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim soundveil_enable();
}

function soundveil_empapplied(data) {
  if(!(isDefined(data) && isDefined(data.victim))) {
    return;
  }

  data.victim endon(#"death");
  data.victim endon(#"destroyed");
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim soundveil_disable();
}

function soundveil_empcleared(data) {
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim soundveil_enable();
}

function function_6cfe31269400c80a(data) {
  soundveil_destroy(data);
}

function soundveil_enable() {
  self notify("enable_" + "super_sound_veil");
  self setscriptablepartstate("arm", "active", 0);

  if(!self.var_90732c8e0fed98f5 && !self.ignoretimeout) {
    defaulttimeout = 60;

    if(isbrgamemode()) {
      defaulttimeout = 480;
    }

    timeoverride = getdvarint(@ "hash_aa851e1cd1444734", 0);

    if(timeoverride > 0) {
      defaulttimeout = timeoverride;
    }

    thread function_aa4f22db8c717b04(defaulttimeout);
  }

  if(self.triggered) {
    self setscriptablepartstate("activate", "active", 0);
  }

  thread function_e85fdf1793e44252();
  self.var_90732c8e0fed98f5 = 1;
}

function function_e85fdf1793e44252() {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");
  self.triggeredents = [];

  while(true) {
    self.trigger waittill(#"trigger", triggeredent);
    teamtocheck = triggeredent.team;

    if(!isDefined(teamtocheck) && isagent(triggeredent) && isDefined(triggeredent.agentteam)) {
      teamtocheck = triggeredent.agentteam;
    }

    if(teamtocheck == self.owner.team) {
      continue;
    }

    if(isagent(triggeredent) && !arraycontains(self.triggeredents, triggeredent)) {
      if(self.var_4e0442d9d220816e && !function_c47e5b7eefc84b7e(triggeredent)) {
        continue;
      }

      self.triggeredents[self.triggeredents.size] = triggeredent;
      triggeredent combat_utility::flashbangstart(3);
    }

    if(!self.triggered) {
      if(!function_d0bee71cefc698b7(triggeredent)) {
        continue;
      }

      self.triggered = 1;
      thread function_aa4f22db8c717b04(20, istrue(self.ignoretimeout));

      if(triggeredent.var_c5bc305e9193319f) {
        weapons::explosivetrigger(triggeredent, 0);
      }

      self setscriptablepartstate("trigger", "active", 0);
      wait 0.35;
      self setscriptablepartstate("activate", "active", 0);
      shellshock::grenade_earthquakeatposition(self.origin, 0.25);

      if(!isDefined(self.vehicle_stuck) && !isDefined(self.navobstacle)) {
        half_height = 150;
        half_depth = 20;
        up_vec = anglestoup(self.angles);
        shape_center = self.origin + up_vec * half_height - up_vec * half_depth;

        if(game_utility::getgametype() == "koth_horde") {
          badplace_teams = ["axis", "allies"];
          self.navobstacle = createnavbadplacebyshape(shape_center, self.angles, 8, 90, half_height + 40, badplace_teams);
        } else {
          self.navobstacle = createnavbadplacebyshape(shape_center, self.angles, 8, 90, half_height + 40);
        }
      }

      continue;
    }

    function_f2424dc679d6e00b(triggeredent);
  }
}

function function_d0bee71cefc698b7(potentialtarget) {
  if(potentialtarget vehicle::is_vehicle()) {
    if(!isDefined(potentialtarget.streakinfo)) {
      vehicle = potentialtarget;
      vehicleoccupants = vehicle_occupancy::get_all_occupants(vehicle);
      var_2feff2edc6221bf5 = 0;

      if(vehicleoccupants.size > 0) {
        foreach(occupant in vehicleoccupants) {
          if(!function_cf4206e77f466733(occupant, 1)) {
            continue;
          }

          var_2feff2edc6221bf5 = 1;
          break;
        }
      }

      if(!var_2feff2edc6221bf5) {
        return false;
      }
    } else {
      return false;
    }
  } else if(!function_cf4206e77f466733(potentialtarget)) {
    return false;
  }

  return true;
}

function function_cf4206e77f466733(potentialtarget, ignoresight, var_748446359a497159) {
  if(!function_b6fa0487aac491a1(potentialtarget, var_748446359a497159)) {
    return false;
  }

  if(function_edbf33e037c889d7(potentialtarget)) {
    return false;
  }

  if(!function_b36dcabb590d213b(potentialtarget) && !ignoresight) {
    return false;
  }

  if(!function_86d81c8c153446a1(potentialtarget)) {
    return false;
  }

  return true;
}

function function_edbf33e037c889d7(potentialtarget) {
  return istrue(potentialtarget.var_15ebf31c939a06a6);
}

function function_b36dcabb590d213b(potentialtarget) {
  if(!isDefined(potentialtarget)) {
    return false;
  }

  return potentialtarget sightconetrace(self.origin, self) > 0;
}

function function_86d81c8c153446a1(potentialtarget) {
  if((isPlayer(potentialtarget) || isagent(potentialtarget)) && potentialtarget vehicle::is_in_vehicle()) {
    potentialtarget = potentialtarget vehicle::get_vehicle();
  }

  if(!potentialtarget istouching(self.trigger)) {
    return false;
  }

  return true;
}

function function_dc024ac69e0e4718(potentialtarget, var_748446359a497159, var_d604f86de893c726) {
  if(!player::isreallyalive(potentialtarget)) {
    return false;
  }

  if(level.teambased) {
    if(potentialtarget.team == self.owner.team) {
      if(potentialtarget == self.owner) {
        if(var_748446359a497159 || var_d604f86de893c726) {
          return true;
        }
      }
    } else {
      return true;
    }
  } else if(potentialtarget == self.owner) {
    if(var_748446359a497159 || var_d604f86de893c726) {
      return true;
    }
  } else {
    return true;
  }

  return false;
}

function function_c47e5b7eefc84b7e(potentialtarget) {
  if(isDefined(potentialtarget.agent_type) && issubstr(potentialtarget.agent_type, "civilian")) {
    return false;
  }

  if(!potentialtarget.isactive) {
    return false;
  }

  teamtocheck = potentialtarget.team;

  if(!isDefined(teamtocheck) && isagent(potentialtarget) && isDefined(potentialtarget.agentteam)) {
    teamtocheck = potentialtarget.agentteam;
  }

  if(isDefined(teamtocheck) && potentialtarget.team == self.owner.team) {
    return false;
  }

  return true;
}

function function_b6fa0487aac491a1(potentialtarget, var_748446359a497159) {
  var_d604f86de893c726 = 0;

  var_d604f86de893c726 = getdvarint(@ "hash_7ab7001b47624fdc", 0);

  if(!isDefined(potentialtarget)) {
    return false;
  }

  if(isPlayer(potentialtarget) && !function_dc024ac69e0e4718(potentialtarget, var_748446359a497159, var_d604f86de893c726)) {
    return false;
  }

  if(isagent(potentialtarget) && !function_c47e5b7eefc84b7e(potentialtarget)) {
    return false;
  }

  return true;
}

function function_f2424dc679d6e00b(enemytarget) {
  shocktargets = [];

  if(enemytarget vehicle::is_vehicle()) {
    if(!isDefined(enemytarget.streakinfo)) {
      vehicleoccupants = vehicle_occupancy::get_all_occupants(enemytarget);

      if(vehicleoccupants.size > 0) {
        foreach(occupant in vehicleoccupants) {
          if(function_cf4206e77f466733(occupant, 1, 1)) {
            shocktargets[shocktargets.size] = occupant;
          }
        }
      }
    } else {
      return;
    }
  } else if(function_cf4206e77f466733(enemytarget, undefined, 1)) {
    shocktargets[shocktargets.size] = enemytarget;
  }

  foreach(target in shocktargets) {
    if(!isDefined(target)) {
      continue;
    }

    function_90ec6f7d2bf6ba7e(target);
    enemytargetid = function_d6c5175620a270a0(target);
    function_62487d71d6dc99b0(target, enemytargetid);
    thread function_a10fb4a590302ecc(target, enemytargetid);

    if(isPlayer(target) && !isbot(target)) {
      function_3e6fc8f47953e593(target, enemytargetid);
    }
  }
}

function function_d6c5175620a270a0(target) {
  level.var_b64827726493f59d++;
  enemytargetid = 0;

  if(isPlayer(target) && !isbot(target)) {
    enemytargetid = target getxuid();
  } else {
    enemytargetid = target getentitynumber();
  }

  return enemytargetid + "_" + level.var_b64827726493f59d;
}

function function_a10fb4a590302ecc(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("lost_target_" + enemytargetid);
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");
  var_d604f86de893c726 = 0;

  var_d604f86de893c726 = getdvarint(@ "hash_7ab7001b47624fdc", 0);

  if(var_d604f86de893c726 == 2) {
    return;
  }

  if(isPlayer(enemytarget) && isPlayer(self.owner) && enemytarget != self.owner) {
    self.owner thread points::doscoreevent(#"sound_veil_effect");
  }

  while(isDefined(enemytarget)) {
    shockfile = % "sound_veil_mp";

    if(isPlayer(enemytarget)) {
      if(isDefined(enemytarget.perks["specialty_tac_resist"]) || isDefined(enemytarget.perks["specialty_tac_resist_br"])) {
        shockfile = % "sound_veil_reduced_mp";
      }
    }

    if(isPlayer(enemytarget) || isagent(enemytarget)) {
      enemytarget shellshock_utility_cpmp::_shellshock(shockfile, #"stun", 0.5, 0);
    }

    if(isDefined(self.owner)) {
      enemytarget dodamage(1, self.origin, self.owner, self, "MOD_EXPLOSIVE", self.weapon_object, "torso_upper");
    }

    wait 0.5;
  }
}

function function_3e6fc8f47953e593(enemytarget, enemytargetid) {
  if(enemytarget utility::isusingremote()) {
    thread function_700be5cb9bbf091e(enemytarget, enemytargetid);
    return;
  }

  thread function_ad6af304c6bb34bc(enemytarget, enemytargetid);
}

function function_700be5cb9bbf091e(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("lost_target_" + enemytargetid);
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");

  while(isDefined(enemytarget) && enemytarget utility::isusingremote()) {
    waitframe();
  }

  thread function_ad6af304c6bb34bc(enemytarget, enemytargetid);
}

function function_ad6af304c6bb34bc(enemytarget, enemytargetid) {
  level endon(#"game_ended");
  var_d604f86de893c726 = 0;

  var_d604f86de893c726 = getdvarint(@ "hash_7ab7001b47624fdc", 0);

  if(var_d604f86de893c726 == 2) {
    return;
  }

  shakeoverride = "player_soundveil_shake_mp";
  var_1d38d06d1b0dc98 = 5;

  if(isDefined(enemytarget.perks["specialty_tac_resist"])) {
    shakeoverride = "player_soundveil_shake_reduced_mp";
    var_1d38d06d1b0dc98 = 3;
  }

  player_utility::function_99d180c3f0ca93b8(enemytarget, shakeoverride, 1);
  enemytarget emp_debuff::play_emp_scramble(var_1d38d06d1b0dc98);
  level utility::waittill_any_ents(self, "death", self, "destroyed", self, "lost_target_" + enemytargetid, self, "disable_" + "super_sound_veil");

  if(isDefined(enemytarget)) {
    player_utility::function_c14762bb6e0b4edb(enemytarget);
    enemytarget emp_debuff::stop_emp_scramble(var_1d38d06d1b0dc98);
  }
}

function function_62487d71d6dc99b0(enemytarget, enemytargetid) {
  thread function_6345b8f65c38f78b(enemytarget, enemytargetid);
  thread function_855222dc86396ca0(enemytarget, enemytargetid);
  thread function_1bf5daf17558bcd0(enemytarget, enemytargetid);
  thread function_1406cb05a6997336(enemytarget, enemytargetid);
}

function function_855222dc86396ca0(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("lost_target_" + enemytargetid);
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");

  if(isPlayer(enemytarget)) {
    enemytarget utility::waittill_any("death_or_disconnect", "killed_player");
  } else {
    enemytarget waittill(#"death");
  }

  self notify("lost_target_" + enemytargetid);
}

function function_1bf5daf17558bcd0(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("lost_target_" + enemytargetid);
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");

  while(isDefined(enemytarget)) {
    if(!isDefined(enemytarget.vehicle)) {
      if(!function_b36dcabb590d213b(enemytarget)) {
        break;
      }
    }

    if(!function_86d81c8c153446a1(enemytarget)) {
      break;
    }

    waitframe();
  }

  self notify("lost_target_" + enemytargetid);
}

function function_1406cb05a6997336(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon("lost_target_" + enemytargetid);
  self endon("disable_" + "super_sound_veil");
  level endon(#"game_ended");
  enemytarget waittill(#"using_remote");
  self notify("lost_target_" + enemytargetid);
}

function function_6345b8f65c38f78b(enemytarget, enemytargetid) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  utility::waittill_any("lost_target_" + enemytargetid, "disable_" + "super_sound_veil");
  function_59a6644c2ce364d9(enemytarget);
}

function soundveil_disable() {
  self notify("disable_" + "super_sound_veil");
  self setscriptablepartstate("activate", "neutral", 0);
  self setscriptablepartstate("arm", "neutral", 0);
}

function function_e24d36d5426767f8() {
  self setscriptablepartstate("arm", "active", 0);
  self setscriptablepartstate("activate", "neutral", 0);
  self setscriptablepartstate("trigger", "neutral", 0);
}

function function_90ec6f7d2bf6ba7e(enemytarget) {
  enemytarget.var_15ebf31c939a06a6 = 1;
  self.usedcount++;
  self.activetargets[self.activetargets.size] = enemytarget;
}

function function_1825a0e6de36dbd9(enemytarget) {
  if(isDefined(self) && self.activetargets.size > 0) {
    foreach(target in self.activetargets) {
      if(target == enemytarget) {
        return true;
      }
    }
  }

  return false;
}

function function_59a6644c2ce364d9(enemytarget) {
  if(isDefined(enemytarget)) {
    enemytarget.var_15ebf31c939a06a6 = undefined;
    self.activetargets = arrayremove(self.activetargets, enemytarget);
  }
}

function function_5def8499aa94fcf3() {
  if(isDefined(self.activetargets)) {
    foreach(target in self.activetargets) {
      function_59a6644c2ce364d9(target);
    }
  }
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}