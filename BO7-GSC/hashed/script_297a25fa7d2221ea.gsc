/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_297a25fa7d2221ea.gsc
**********************************************/

#using scripts\mp\chaff_debuff.gsc;
#using script_194f8050b4a6d3a1;
#using script_2d110487966779fc;
#using script_3c8ea7f78632414c;
#using script_40ba88e19d658263;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\elevators;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\analyticslog;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\hud_message;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace sonar_pulse;

function autoexec main() {
  sonarpulse_init();
}

function sonarpulse_init() {
  utility::flag_wait("supers_initialized");
  weapons::registerusedcallback("sonar_pulse", &sonarpulse_used);
}

function sonarpulse_used(grenade) {
  grenade endon(#"death");
  self endon(#"disconnect");

  print::printgameaction("<dev string:x24>", self);

  grenade.superref = "super_sonar_pulse";
  grenade ent_manager::registerspawn(1, &sonarpulse_destroy);
  bundle = supers_mp::function_5ffd3dfa9cc1e8de("super_sonar_pulse");
  thread weapons::monitordisownedgrenade(self, grenade);
  grenade setscriptablepartstate("visibility", "show", 0);
  grenade waittill(#"missile_stuck", stuckto);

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
  grenade.issuper = 1;
  grenade.superid = level.superglobals.staticsuperdata["super_sonar_pulse"].id;
  grenade.usedcount = 0;
  grenade.deployingplayer = self;
  grenade.headiconid = entityheadicons::setheadicon_equipment(grenade);
  grenade.bundle = bundle;
  weapons::onequipmentplanted(grenade, "sonar_pulse_mp", &sonarpulse_destroy);
  level thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Tactical_Static", self);
  maxhealth = grenade.bundle.var_935e2b0bb83b8649 ?? 75;
  var_780303e63ea9cec8 = isDefined(self.perks["specialty_rugged_eqp"]);

  if(var_780303e63ea9cec8) {
    maxhealth = grenade.bundle.var_2176f8a6178d2954 ?? 150;
  }

  if(isDefined(self.perks["specialty_mod_health_max"])) {
    maxhealth = grenade.bundle.var_2176f8a6178d2954 ?? 150;
  }

  grenade thread damage::monitordamage(maxhealth, "hitequip", &function_196b419c00b48060, &function_efe8617bc01242ac, 0);
  grenade emp_debuff::set_apply_emp_callback(&function_a38366dd072dc88a);
  grenade emp_debuff::function_6e0986f750cd4259(&function_1b9ee0feef8370e8);
  grenade haywire::function_7f69a1eb3d590f76(&function_5082781ce102a38b);
  grenade haywire::function_d7496c23fe4085d4(&function_46e6ea1119bbec0a);

  if(level.killstreak_emp_initialized) {
    grenade.ksempapplycallback = &sonarpulse_empapplied;
  }

  if(level.killstreak_emp_initialized) {
    grenade.ksempclearcallback = &sonarpulse_empcleared;
  }

  grenade chaff_debuff::function_3860212a5ec36b56(&function_ed98571e2819869a);
  grenade chaff_debuff::function_324dd42a2703bc25(&function_32321d3e2e404485);
  grenade function_a4ebfb83ec0621b9(&sonarpulse_destroy);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  if(isPlayer(stuckto)) {
    grenade.owner weapons::grenadestuckto(grenade, stuckto);
    grenade thread function_d63873d0aed644af(stuckto);
  }

  var_32745f1dee3c9ef3 = 0;

  if(isDefined(self.perks["specialty_uav_buff"])) {
    var_32745f1dee3c9ef3 = 1;
  }

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    grenade[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](grenade);
  }

  utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", grenade, &function_d3fb867d76466364, &function_bfd507244175de3a);
  grenade thread function_751ed5602a0ee46b(var_32745f1dee3c9ef3);
  grenade thread function_daa401762c9dc6b1(var_32745f1dee3c9ef3);
  grenade sonarpulse_enable();
  grenade supers_mp::function_75a8cc70a1a5d51f(&sonarpulse_destroy);
  challenges::function_4fd386d590e901d8(grenade, #"hash_c50cf868c6994df3", #"use");
  var_d688e00f6cfaa9e5 = {
    #var_5d07cd20f83ad137: "super_sonar_pulse", #var_36b1322197cbf723: grenade, #var_ed563b14e3256429: grenade.owner
  };
  callback::callback(#"hash_2af4adf11224c49a", var_d688e00f6cfaa9e5);
}

function function_d63873d0aed644af(playerstuckto) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  playerstuckto waittill(#"death_or_disconnect");
  self unlink();
}

function function_751ed5602a0ee46b(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_776174ecccebe6e");
    thread function_8d83b19606f24577(var_32745f1dee3c9ef3);
  }
}

function function_8d83b19606f24577(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon(#"hash_40fe203af69aece3");
  level endon(#"game_ended");
  wait 0.5;

  while(true) {
    if(self.chaffstunned || self.var_d3130663423ace4b) {
      wait self.bundle.var_41ab36337938bbaa ?? 2;
      continue;
    }

    radarradius = self.bundle.var_fd1586b308e3533 ?? 650;
    var_9e9471f9b493b3b7 = self.bundle.var_c925fa651a362afa ?? 1;
    radarradius = int(radarradius * (level.var_2ab3ff8456131beb ?? 1));
    thread sonarpulse_playFX(var_9e9471f9b493b3b7);
    thread function_ef8e6b3bd7b2c631();

    if(isbrgamemode()) {
      uav_bigmap::function_c0b3b2a1f1e2ac5e(self.owner.team, self.origin, radarradius, 2.05);
    }

    if(!game_utility::function_6bf4f7f554c07a7f(self)) {
      var_ee045b40336757c7 = int(var_9e9471f9b493b3b7 * 1000);

      if(level.teambased) {
        players = teams::getteamdata(self.owner.team, "players");

        foreach(player in players) {
          player.var_7b9ca6eae0591db8 = gettime();
          player.var_d84690daf210c17d = gettime() + var_ee045b40336757c7;
          player.var_543ebeda38aa9b7f = radarradius;
          player.var_484517e462eeec53 = self.origin;
          player.var_5a9f8ade4d7872c9 = self.owner;
        }

        triggerportableradarpingteam(self.origin, self.owner.team, radarradius, var_ee045b40336757c7);
        level notify(#"hash_a933076aaaf7d216", self.origin, self.owner.team, radarradius, var_ee045b40336757c7);
      } else {
        self.owner.var_7b9ca6eae0591db8 = gettime();
        self.owner.var_d84690daf210c17d = gettime() + var_ee045b40336757c7;
        self.owner.var_543ebeda38aa9b7f = radarradius;
        self.owner.var_484517e462eeec53 = self.origin;
        triggerportableradarping(self.origin, self.owner, radarradius, var_ee045b40336757c7);
        level notify(#"hash_bee82b6419665d82", self.origin, self.owner, radarradius, var_ee045b40336757c7);
      }
    }

    wait 2;
  }
}

function sonarpulse_playFX(var_9e9471f9b493b3b7) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  self setscriptablepartstate("pulse", "active", 0);
  wait min(0.1, var_9e9471f9b493b3b7 - 0.5);
  self setscriptablepartstate("pulse", "neutral", 0);
}

function function_ef8e6b3bd7b2c631() {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  self setscriptablepartstate("anims", "open", 0);
  wait function_ee3bffa751da0219();
  self setscriptablepartstate("anims", "close", 0);
}

#using_animtree("scriptables");

function function_ee3bffa751da0219() {
  return getanimlength(%wm_sonar_pulse_ground_open);
}

function function_daa401762c9dc6b1(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  waittime = self.bundle.var_d3ad804cf04a1ba2 ?? 20;

  if(var_32745f1dee3c9ef3) {
    waittime = 20 * (level.var_1099f076e66a8a09 ?? 1);
  }

  wait waittime;
  sonarpulse_destroy();
}

function function_bcb419ddfcab5534(player) {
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

function function_efe8617bc01242ac(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  modifieddamage = utility::handlemeleedamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage, attacker);
  weapons::equipmenthit(self.owner, attacker, objweapon, type);
  return modifieddamage;
}

function function_196b419c00b48060(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }

  sonarpulse_destroy(data);
}

function sonarpulse_destroy(data) {
  hasattacker = 0;

  if(isDefined(data) && isDefined(data.attacker)) {
    hasattacker = 1;
    function_80f603957427ec3e(data.attacker);
  }

  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }

  thread sonarpulse_delete(hasattacker);
  self setscriptablepartstate("destroy", "active", 0);
  self notify(#"destroyed");
}

function sonarpulse_delete(wasdestroyed) {
  self endon(#"death");

  if(!isDefined(self)) {
    iprintln("<dev string:x38>");
  }

  utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);
  self.exploding = 1;
  sonarpulse_disable();

  if(isDefined(self.owner)) {
    analyticslog::logevent_fieldupgradeexpired(self.owner, self.superid, self.usedcount, istrue(wasdestroyed));
    self.owner weapons::removeequip(self);
  }

  wait self.bundle.var_d5a8e744ce3d9b29 ?? 2;
  ent_manager::deregisterspawn();

  if(isDefined(self)) {
    self delete();
  }
}

function function_80f603957427ec3e(attacker) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function function_a38366dd072dc88a(data) {
  data.victim endon(#"destroyed");
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim sonarpulse_disable();

  if(self.bundle.var_65eabebec1161fd2) {
    sonarpulse_destroy(data);
  }

  wait self.bundle.var_716b4f7a76e5bc0c ?? 6;
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim sonarpulse_enable();
}

function function_1b9ee0feef8370e8(data) {
  data.damage = 1000;
  self dodamage(data.damage, data.attacker.origin, data.attacker, data.objweapon, "MOD_EXPLOSIVE", data.objweapon, "none", undefined, 524288, undefined);
}

function function_5082781ce102a38b(data) {
  data.victim endon(#"destroyed");
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim sonarpulse_disable();

  if(!data.victim.ishaywire) {
    data.victim.ishaywire = 1;
  }
}

function function_46e6ea1119bbec0a(data) {
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim sonarpulse_enable();
}

function function_d3fb867d76466364(var_4bdd8e3bb91ca60f) {
  var_4bdd8e3bb91ca60f setscriptablepartstate("empd", "active", 0);
  var_4bdd8e3bb91ca60f.var_d3130663423ace4b = 1;
}

function function_bfd507244175de3a(var_4bdd8e3bb91ca60f) {
  var_4bdd8e3bb91ca60f setscriptablepartstate("empd", "neutral", 0);
  var_4bdd8e3bb91ca60f.var_d3130663423ace4b = undefined;
}

function sonarpulse_empapplied(data) {
  data.victim endon(#"destroyed");
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim sonarpulse_disable();
}

function sonarpulse_empcleared(data) {
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim sonarpulse_enable();
}

function function_ed98571e2819869a(data) {
  self setscriptablepartstate("empd", "active", 0);
  self.chaffstunned = 1;
}

function function_32321d3e2e404485(data) {
  self setscriptablepartstate("empd", "neutral", 0);
  self.chaffstunned = 0;
}

function sonarpulse_enable() {
  if(isDefined(self.owner)) {
    if(level.tier1modeenabled) {
      self.owner player::showminimap();
    }
  }

  thread function_19cea45f93b27f0b("on", 0.5);
  self notify(#"hash_776174ecccebe6e");
}

function sonarpulse_disable() {
  if(isDefined(self.owner)) {
    if(level.tier1modeenabled) {
      self.owner player::hideminimap();
    }
  }

  function_19cea45f93b27f0b("off");
  self setscriptablepartstate("pulse", "neutral", 0);
  self notify(#"hash_40fe203af69aece3");
}

function private function_19cea45f93b27f0b(state, delay) {
  self endon(#"death");

  if(delay) {
    wait delay;
  }

  game_utility::function_5af8fb9297d3a787(self, state, 8);
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}