/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\killstreaks\death_switch.gsc
***************************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\hostmigration;
#using scripts\mp\hud_util;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\laststand;
#using scripts\mp\utility\damage;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\weapon;
#using scripts\mp\utility\weapon_utility;

#namespace death_switch;

function init() {
  killstreaks::registerkillstreak("death_switch", &tryusedeathswitchfromstruct);
  val::group_register("laststand_killstreak", ["usability", "weapon_switch", "gesture", "killstreaks", "supers", "fire", "melee", "offhand_primary_weapons", "offhand_secondary_weapons"]);

  setdevdvarifuninitialized(@ "hash_7ea8f7418e6bf019", 1);

  level.killstreak_laststand_func = &deathswitch_startpayloadreleasesequence;
}

function tryusedeathswitch() {
  streakinfo = killstreak_utility::createstreakinfo("death_switch", self);
  return tryusedeathswitchfromstruct(streakinfo);
}

function tryusedeathswitchfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  deployresult = killstreakdeploy::streakdeploy_dogesturedeploy(streakinfo, makeweapon("ks_gesture_vest_mp"));

  if(!deployresult) {
    return false;
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  killstreak_utility::playkillstreaktacomdialog(streakinfo, "use_" + "death_switch", #"use", 1);
  utility::trycall(level.matchdata_logkillstreakevent, "death_switch", self.origin);
  thread hud_util::teamplayercardsplash("used_" + "death_switch", self);
  thread startdeathswitch(streakinfo);
  return true;
}

function weapongivendeathswitch(streakinfo) {
  return true;
}

function startdeathswitch(streakinfo) {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self iprintlnbold("If I go down, I'm taking them with me!");
  perk::giveperk("specialty_pistoldeath");
  self.killstreaklaststand = 1;
  self.deathswitchent = spawn("script_model", self gettagorigin("j_helmet"));
  self.deathswitchent setModel("ks_death_switch_mp");
  self.deathswitchent.angles = self.angles;
  self.deathswitchent linkTo(self, "j_helmet", (0, 0, 0), (0, 0, 0));
  thread deathswitch_loopblinkinglight();
}

function deathswitch_loopblinkinglight() {
  self endon(#"disconnect");
  self endon(#"hash_932f3b443c9396d3");

  while(true) {
    self.deathswitchent setscriptablepartstate("blinking_light", "on", 0);
    wait 0.5;
    self.deathswitchent setscriptablepartstate("blinking_light", "off", 0);
  }
}

function debugloc() {
  self endon(#"death");

  while(true) {
    sphere(self.origin, 5, (1, 0, 0), 0, 1);
    waitframe();
  }
}

function deathswitch_startpayloadreleasesequence() {
  laststandweapon = level.laststandweapon;
  inventory_utility::_giveweapon(laststandweapon, undefined, undefined, 1);
  thread laststand::switchtofists(laststandweapon);
  val::group_set("laststand_killstreak", 0);
  thread deathswitch_payloadrelease(3);
  thread deathswitch_watchbleedout(3);
}

function deathswitch_payloadrelease(var_26948119cb68f746) {
  self endon(#"hash_e6262d948259ca77");
  self endon(#"disconnect");
  level endon(#"game_ended");
  payloadtype = 1;

  payloadtype = getdvarint(@ "hash_7ea8f7418e6bf019", 1);

  projectile = weapon::_launchgrenade("death_switch_blast_mp", self gettagorigin("j_mainroot"), (0, 0, 0), var_26948119cb68f746, 1);
  projectile linkTo(self);
  thread deathswitch_payloadreleaseondeath(payloadtype, projectile);

  for(startingwait = 1; var_26948119cb68f746 > 0; startingwait = 0.05) {
    self iprintlnbold("Death Switch Countdown: " + var_26948119cb68f746);
    var_26948119cb68f746 -= startingwait;
    playsoundatpos(self.origin, "death_switch_beep");
    wait startingwait;
    startingwait -= 0.2;

    if(startingwait < 0.05) {}
  }

  deathswitch_payloadreleasetype(payloadtype, projectile);
}

function deathswitch_payloadreleaseondeath(payloadtype, projectile) {
  self endon(#"hash_e6262d948259ca77");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_c29d758202572f06");
  self endon(#"hash_c29d758202572f06");
  self waittill(#"death");
  deathswitch_payloadreleasetype(payloadtype, projectile);
}

function deathswitch_payloadreleasetype(payloadtype, projectile) {
  if(isDefined(projectile)) {
    projectile delete();
  }

  switch (payloadtype) {
    case 0:
      thread deathswitch_releaselocalexplosion();
      break;
    case 1:
      thread deathswitch_releaseartilleryexplosion();
      break;
    default:
      assertmsg("<dev string:x24>");
      break;
  }

  self.killstreaklaststand = undefined;
  perk::removeperk("specialty_pistoldeath");
  self notify(#"hash_e6262d948259ca77");
}

function deathswitch_releaselocalexplosion() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_932f3b443c9396d3");
  self.deathswitchent setscriptablepartstate("blinking_light", "off", 0);
  self.deathswitchent setscriptablepartstate("explode", "on", 0);
  self.deathswitchent setentityowner(self);
  self.deathswitchent thread script::delayentdelete(5);
}

function deathswitch_releaseartilleryexplosion() {
  self endon(#"disconnect");
  level endon(#"game_ended");
  self notify(#"hash_932f3b443c9396d3");
  launchpoint = self.origin + (0, 0, 20000);
  goalpoint = self.origin;
  missile = weapon_utility::_magicbullet(makeweapon("death_switch_proj_mp"), launchpoint, goalpoint, self);
  self.deathswitchent setscriptablepartstate("blinking_light", "off", 0);
  self.deathswitchent thread script::delayentdelete(5);
}

function deathswitch_watchbleedout(bleedouttime) {
  level endon(#"game_ended");
  level endon(#"death_or_disconnect");
  hostmigration::function_e4966571d4968fe9(bleedouttime);
  damage::_suicide();
}