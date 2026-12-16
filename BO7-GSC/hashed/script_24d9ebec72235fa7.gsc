/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_24d9ebec72235fa7.gsc
**********************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using script_4b11abe9ede11aac;
#using scripts\common\utility;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\ai_reinforcements;
#using scripts\mp\damage;
#using scripts\mp\utility\killstreak_utility;

#namespace namespace_713b743aa2c32177;

function function_65308382b6efbc80(poiname) {
  fakeowner = ai_mp_controller::function_3d6581dd2c928fbc(agent_utils::function_25b40f5accbca0dd("merc"));
  streakinfo = killstreak_utility::createstreakinfo("uav", fakeowner);

  if(!isDefined(level.activeuavs[fakeowner.team])) {
    level.activeuavs[fakeowner.team] = 0;
  }

  function_f8cece82680077db("uav", poiname, fakeowner);
}

function function_f8cece82680077db(uavtype, poiname, owner) {
  poiorigin = utility::callsharedfunc(#"poi", #"hash_fc858bd1017130aa", poiname);
  uavmodel = spawn("script_model", poiorigin + (0, 0, 5000));
  settings = level.uavsettings["uav"];
  maxhealth = settings.maxhealth;
  uavmodel setModel(settings.modelbase);
  uavrig = spawn("script_model", poiorigin);
  uavrig setModel("tag_origin");
  uavrig.angles = (0, 115, 0);
  uavrig.uavtype = "uav";
  uavrig hide();
  uavrig thread function_a830ea27df12d40(70);
  angle = randomint(360);
  xoffset = cos(angle) * 4000;
  yoffset = sin(angle) * 4000;
  zoffset = 6000;
  anglevector = vectorNormalize((xoffset, yoffset, zoffset));
  anglevector *= zoffset;
  uavmodel linkTo(uavrig, "tag_origin", anglevector, (0, angle + 90, 0));
  uavmodel.rig = uavrig;
  uavmodel.damagestate = 0;
  uavmodel.poi = poiname;
  uavmodel setscriptablepartstate("lights", "on", 0);
  uavmodel setscriptablepartstate("objective", "on", 0);
  uavmodel thread damage::monitordamage(maxhealth, "hitequip", &function_21d06ec4f42b9f86, undefined);
  uavmodel thread function_db04c9118e499d44(10);
}

function function_a830ea27df12d40(rotatetime) {
  self endon(#"death");
  yawangle = 360;

  while(true) {
    self rotateYaw(yawangle, rotatetime);
    wait rotatetime;
  }
}

function function_21d06ec4f42b9f86(data) {
  self setscriptablepartstate("lights", "off", 0);
  self setscriptablepartstate("explode", "on", 0);
  self notify(#"explode", data.attacker);
  wait 5;
  self notify(#"death");
  self.rig delete();
  self delete();
}

function function_db04c9118e499d44(var_8dcc2c1f8b2bb1fe) {
  self endon(#"death");
  chance = var_8dcc2c1f8b2bb1fe;

  while(true) {
    wait 5;
    players = namespace_e4f074fad347a61a::function_401d5b95f7e26b6f(self.poi, 3);

    foreach(player in players) {
      if(utility::percent_chance(clamp(chance, 0, 100))) {
        chance = var_8dcc2c1f8b2bb1fe;
        ai_reinforcements::function_d0a9530035c6dc35(player.origin, 5000, undefined, 2);
        break;
      }

      chance += var_8dcc2c1f8b2bb1fe;
    }
  }
}

function function_7a1d37537907d843(data) {
  currenthealth = self.health - data.damage;

  switch (self.damagestate) {
    case 0:
      if(currenthealth < self.maxhealth * 0.65) {
        self.damagestate = 1;
        self setscriptablepartstate("body_damage_light", "on", 0);
      }

      break;
    case 1:
      if(currenthealth < self.maxhealth * 0.25) {
        self.damagestate = 2;
        self setscriptablepartstate("body_damage_medium", "on", 0);
      }

      break;
    case 2:
      if(currenthealth < self.maxhealth * 0.05) {
        self.damagestate = 3;
        self setscriptablepartstate("body_damage_heavy", "on", 0);
      }

      break;
    case 3:
    default:
      break;
  }

  return data.damage;
}