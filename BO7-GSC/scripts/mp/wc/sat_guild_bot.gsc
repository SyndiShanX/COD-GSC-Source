/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\wc\sat_guild_bot.gsc
*******************************************/

#using script_16ea1b94f0f381b3;
#using scripts\anim\battlechatter;
#using scripts\anim\squadmanager;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace sat_guild_bot;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_d700faf141f3f558)) {
    return;
  }

  level.var_d700faf141f3f558 = 1;
  var_a7504a3b26becde1 = function_d4f1a66123a91e7(aitypescriptbundle);

  if(var_a7504a3b26becde1.explosionvfx) {
    level._effect["guild_bot_death_explosion"] = loadfxasset(var_a7504a3b26becde1.explosionvfx);
  }

  if(var_a7504a3b26becde1.disabledvfx) {
    level._effect["guild_bot_disabled"] = loadfxasset(var_a7504a3b26becde1.disabledvfx);
  }

  level callback::add("on_agent_spawned", &function_29187d83fc8b1650);
}

function private function_29187d83fc8b1650(params) {
  agent = params.agent;

  if(!issubstr(agent.agent_type, "guild_bot") || issubstr(agent.agent_type, "ally_guild_bot")) {
    return;
  }

  agent setcanusecover(0);
  self.goalradius = 4096;

  if(self.var_e404556cbd0d36fd) {
    self.var_5ee871ef271a9323 = self.var_e404556cbd0d36fd;
  }

  self.var_e404556cbd0d36fd = &function_8f6d340ee3e19bb4;
  self.minpaindamage = 15;
  self.var_c21cefdb0d231840 = 1000;
  self.var_1db1f2ef9c7f9036 = randomintrange(800, 1400);
  self.var_aaf12cbad4692c1b = randomintrange(250, 500);
  self.var_47627bac27bc94ff = self.var_aaf12cbad4692c1b + 100;
  self.var_e5d5b423587e876 = self.var_aaf12cbad4692c1b;
  self.var_bd7dc728ded0f3d = self.var_aaf12cbad4692c1b - 50;
  self.var_de04c2fb38eec74a = 1;
  self.var_7bd2fc702f01b407 = 1;
  self.dontmeleeme = 0;
  self.var_8ec107c571aa0b8d = &function_179da564dd4b5795;
  self.var_ea900b480a55e803 = &function_56c130576c33f272;
  self.var_4fb7740c7ac5d31d = 0.35;
  self function_74b305f055e8341d("metal_thick");
  self.stealth_idledemeanor = "combat";
  self.var_b52fca22f7f1e144 = "combat";
  agent thread squadmanager::addtosquad();

  if(isDefined(self.battlechatter)) {
    self.battlechatter.charoverride = "guib";
  }

  utility::registersharedfunc(#"ai_guild_bot", #"hack", &hack);
  utility::registersharedfunc(#"ai_guild_bot_advanced", #"hack", &hack);
  utility::registersharedfunc(#"ai_guild_bot_advanced_short", #"hack", &hack);
  namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(self, &function_6370ac38d5ee2ad8);
  callback::callback("GuildBotInitOverride");
  thread function_10447fee576b73ef();
}

function function_179da564dd4b5795() {
  if(utility::ent_flag("scene_active")) {
    return false;
  }

  return true;
}

function private function_10447fee576b73ef() {
  self endon(#"death");
  self waittill(#"bc_deploy_bots");
  battlechatter::broadcastnotify(self.origin, 1000, "deploy_equipment", "deploy_bots", {
    #team: self.team, #otherent: self
  });
}

function private function_8f6d340ee3e19bb4(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  var_bbc233d318bfc401 = idamage;

  if(self.var_5ee871ef271a9323) {
    var_bbc233d318bfc401 = [[self.var_5ee871ef271a9323]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
  }

  var_d0d96cbefa22f420 = self.health - var_bbc233d318bfc401;
  healthpercent = var_d0d96cbefa22f420 / self.maxhealth;

  if(healthpercent <= 0.3) {
    utility::function_32b24db3127bff40("body_damage", "heavy");
  } else if(healthpercent <= 0.6) {
    utility::function_32b24db3127bff40("body_damage", "medium");
  } else if(healthpercent <= 0.9) {
    utility::function_32b24db3127bff40("body_damage", "light");
  } else {
    utility::function_32b24db3127bff40("body_damage", "off");
  }

  if(var_d0d96cbefa22f420 <= 0) {
    emp = 0;

    if(shitloc == "head" || shitloc == "helmet" || shitloc == "neck") {
      if(randomint(100) < 30) {
        emp = 1;
      }
    }

    if(getdvarint(@ "hash_635b025bdda2582", 0)) {
      emp = 1;
    }

    thread function_eb7827f7cd420018(eattacker, emp);
  }

  return var_bbc233d318bfc401;
}

function private function_eb7827f7cd420018(eattacker, emp) {
  self.var_cdccaeccd04688e4 = eattacker;

  if(isPlayer(eattacker) && emp) {
    self.var_ea900b480a55e803 = &function_9a2c15647feb00c5;
  }
}

function private function_d4f1a66123a91e7(aitypescriptbundle) {
  aisettingsbundle = getscriptbundle("aisettingsbundle:" + aitypescriptbundle.aisettingsbundle);

  if(!aisettingsbundle.var_c72b569453167cda) {
    return;
  }

  var_a7504a3b26becde1 = getscriptbundle(aisettingsbundle.var_c72b569453167cda);
  return var_a7504a3b26becde1;
}

function private hack(hackeffect, attacker) {
  if(!hackeffect.var_96829da7e36878f0) {
    var_553af1de928adf4a = hackeffect.hackduration * 0.001;
    function_25f1fd8939782480(attacker, var_553af1de928adf4a);
  }
}

function private function_25f1fd8939782480(attacker, var_553af1de928adf4a) {
  self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, var_553af1de928adf4a);
  var_dd419f15ad3783a8 = utility::getfx("guild_bot_disabled");

  if(var_dd419f15ad3783a8) {
    playFX(var_dd419f15ad3783a8, self.origin);
  }
}

function private function_9a2c15647feb00c5(corpseent) {
  corpseent endon(#"death");
  attacker = self.var_cdccaeccd04688e4;
  center = self.origin + (0, 0, 40);
  wait 0.9;

  if(isPlayer(attacker)) {
    magicgrenademanual("sat_guild_bot_death_emp_grenade_ob", center, (0, 0, 0), 0, attacker);
    return;
  }

  magicgrenademanual("sat_guild_bot_death_emp_grenade_ob", center, (0, 0, 0), 0);
}

function private function_56c130576c33f272(corpseent) {
  corpseent endon(#"death");
  attacker = self.var_cdccaeccd04688e4;
  classname = self.classname;
  origin = self.origin;
  wait 1.5;
  explode(attacker, origin, classname);

  if(corpseent) {
    corpseent delete();
  }
}

function private explode(attacker, origin, classname) {
  aitypescriptbundle = getaitypescriptbundle(classname);
  var_a7504a3b26becde1 = function_d4f1a66123a91e7(aitypescriptbundle);

  if(!var_a7504a3b26becde1) {
    assertmsg("<dev string:x24>");
    return;
  }

  earthquake(var_a7504a3b26becde1.earthquakescale, var_a7504a3b26becde1.earthquakeduration, origin, var_a7504a3b26becde1.earthquakeradius);

  if(!isPlayer(attacker)) {
    attacker = undefined;
  }

  radiusdamage(origin, var_a7504a3b26becde1.explosionradius, var_a7504a3b26becde1.explosionmaxdamage, var_a7504a3b26becde1.explosionmindamage, attacker);
  explosionfx = utility::getfx("guild_bot_death_explosion");

  if(explosionfx) {
    playFX(explosionfx, origin);
  }

  playsoundatpos(origin + (0, 0, 5), #"exp_guild_bot_death");
}

function private function_6370ac38d5ee2ad8(data) {
  self.var_b98e9791f01fb72d = 1;
  self.stunduration = randomintrange(3000, 5000);
  self dodamage(data.damage, self.origin);
  utility::function_32b24db3127bff40(#"emp", #"on");
  self.stunduration = 0;
  thread function_8fa21fcad4c8b402();
}

function private function_8fa21fcad4c8b402() {
  self endon(#"death");

  if(self.stunendtime) {
    delaysec = (self.stunendtime - gettime()) * 0.001;

    if(delaysec > 0) {
      wait delaysec;
    }

    utility::function_32b24db3127bff40(#"emp", #"off");
  }
}