/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\mp_agent.gsc
**************************************/

#using script_169d47bdecd29782;
#using script_2e61bcf54eaedd23;
#using scripts\mp\mtx_weapon.gsc;
#using script_4f69ac46e7de953a;
#using script_5560f3066718e34c;
#using scripts\asm\asm;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_collision;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\events;
#using scripts\mp\gametypes\common;

#namespace mp_agent;

function setupweapon(primaryweaponobject) {
  assert(isweapon(primaryweaponobject), "<dev string:x24>");
  self.weapon = primaryweaponobject;
  self giveweapon(self.weapon);
  self setspawnweapon(self.weapon);
  self.bulletsinclip = weaponclipsize(self.weapon);
  self.primaryweapon = self.weapon;
  self.grenadeweapon = nullweapon();
  self.grenadeammo = 0;
}

function spawnnewagentaitype(aitype, position, angles, team, characterlistname, gender, var_4f627fa582a17e0f, var_cae8263562118c46) {
  if(!isstartstr(aitype, "actor_")) {
    aitype = "actor_" + aitype;
  }

  if(isDefined(level.var_1e2c07e345d293d1)) {
    aitype = [[level.var_1e2c07e345d293d1]](aitype);
  }

  if(!isaitypenamevalid(aitype)) {
    assertmsg("<dev string:x5d>" + aitype + "<dev string:x5f>");
    return;
  }

  agent = spawnnewagent(aitype, team, position, angles, undefined, characterlistname, gender, var_4f627fa582a17e0f, var_cae8263562118c46);
  return agent;
}

function spawnnewagent(agent_type, spawn_team, spawn_position, spawn_angles, var_156fc0c2ef9088cb, characterlistname, gender, var_4f627fa582a17e0f, var_cae8263562118c46) {
  agent = dospawnaitype(agent_type, spawn_position, spawn_angles, 0, 0, 1, 0, spawn_team, characterlistname, gender, var_4f627fa582a17e0f, var_cae8263562118c46);
  return agent;
}

function event_handler[event_b192d133229c627e] function_10e07eeaed776810(data) {
  agent = data.agent;
  agent_type = data.agenttype;
  spawn_team = data.team;
  agent.connecttime = gettime();
  agent.spawntime = agent.connecttime;
  level.var_147ae5306edffb63 = agent.connecttime;
  agent function_6738ffd6b25763ed(agent_type, spawn_team);
  agent function_5ac49c42e2e2e31c();
  agent namespace_e4660467b9c59405::addtocharactersarray();
  agent function_181b28818ecc4bf1(agent.agent_type);
  agent activateagent();
  agent utility::set_ai_number();
  agent utility::function_15cfbb3a3522e14b();
  agent notify(#"post_spawn");
  callback::callback("on_agent_spawned", {
    #agent: agent
  });
}

function function_5ac49c42e2e2e31c() {
  if(!isDefined(level.agent_funcs[self.agent_type])) {
    level.agent_funcs[self.agent_type] = [];
    assign_agent_func("on_damaged", &default_on_damage);
    assign_agent_func("on_damaged_finished", &default_on_damage_finished);
    assign_agent_func("on_killed", &default_on_killed);
  }
}

function assign_agent_func(var_32e813a1a1a3b5db, default_func) {
  assert(!isDefined(level.agent_funcs[self.agent_type][var_32e813a1a1a3b5db]));
  level.agent_funcs[self.agent_type][var_32e813a1a1a3b5db] = default_func;
}

function function_9006ab1cb02c35cf(var_32e813a1a1a3b5db, var_a7b26daee63d35b3) {
  assert(isDefined(level.agent_funcs[self.agent_type][var_32e813a1a1a3b5db]));
  level.agent_funcs[self.agent_type][var_32e813a1a1a3b5db] = var_a7b26daee63d35b3;
}

function event_handler[event_bade264588c1dc83] function_25313ee526445083(data) {
  agent_type = data.agenttype;
  var_cae8263562118c46 = data.var_cae8263562118c46;
  aitypescriptbundle = getaitypescriptbundle(agent_type);
  var_b4b63fa7ec9ccda7 = getscriptbundle(hashcat(%"hash_138dab78b1b28a0f", aitypescriptbundle.subclass));
  self.agent_type = agent_type;
  self.var_cae8263562118c46 = var_cae8263562118c46;

  if(isDefined(var_b4b63fa7ec9ccda7) && isDefined(level.var_92f18b2d64c2fd53[var_b4b63fa7ec9ccda7.name])) {
    self[[level.var_92f18b2d64c2fd53[var_b4b63fa7ec9ccda7.name]]]();
    return;
  }

  initagentscriptvariables();
}

function initagentscriptvariables() {
  self.pers = [];
  self.hasdied = 0;
  self.isactive = 0;
  self.isagent = 1;
  self.agent_teamparticipant = 0;
  self.agent_gameparticipant = 0;
  self.agentname = undefined;
  self detachall();
  self.headmodel = undefined;
  initplayerscriptvariables();
}

function initplayerscriptvariables() {
  self.class = undefined;
  self.movespeedscaler = undefined;

  if(common::function_8ff835bf23198a0("moveSpeedScaler")) {
    common::function_d85a92c557ea5a52("moveSpeedScaler");
  }

  self.avoidkillstreakonspawntimer = undefined;
  self.guid = undefined;
  self.name = undefined;
  self.perks = undefined;
  self.weaponlist = undefined;
  self.objectivescaler = undefined;
  self.sessionteam = undefined;
  self.sessionstate = undefined;
  val::nuke("weapon");
  val::nuke("weapon_switch");
  val::nuke("offhand_weapons");
  val::nuke("usability");
  self.nocorpse = undefined;
  self.ignoreme = 0;
  self.ignoreall = istrue(level.var_df336712f37ebfc0);
  self.command_given = undefined;
  self.current_icon = undefined;
  self.do_immediate_ragdoll = undefined;

  if(isDefined(level.gametype_agent_init)) {
    self[[level.gametype_agent_init]]();
  }
}

function function_6738ffd6b25763ed(agent_type, spawn_team) {
  if(!isDefined(spawn_team)) {
    aitypescriptbundle = getaitypescriptbundle(agent_type);

    if(isDefined(aitypescriptbundle)) {
      spawn_team = aitypescriptbundle.team;
    } else {
      spawn_team = "axis";
    }
  }

  self.pers["team"] = spawn_team;
}

function set_agent_health(health) {
  self.health = health;
  self.maxhealth = health;
}

function is_friendly_damage(agent, attacker, smeansofdeath, objweapon) {
  if(isDefined(attacker) && isDefined(agent) && isDefined(agent.team) && !attacker.allowfriendlyfire) {
    if(agent.aisettings.var_48e1c5af483f698d && (agent.owner == attacker || agent.owner == attacker.owner)) {
      return false;
    }

    if(attacker.team == agent.team) {
      return true;
    }

    if(isDefined(attacker.owner) && attacker.owner.team == agent.team) {
      return true;
    }

    if(isDefined(attacker.vehicle) && attacker.vehicle.team == agent.team) {
      return true;
    }
  }

  if(isDefined(attacker) && isDefined(agent) && attacker vehicle::is_vehicle() && vehicle_collision::function_898c68dd6412f983(attacker, agent, smeansofdeath, objweapon)) {
    return true;
  }

  return false;
}

function default_on_damage(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  victim = self;
  func = undefined;
  self.modifiedidflags = idflags;

  if(isDefined(self.var_e404556cbd0d36fd)) {
    idamage = self[[self.var_e404556cbd0d36fd]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
  }

  if(isDefined(self.unittype) && isDefined(level.agent_funcs[self.unittype])) {
    func = level.agent_funcs[self.unittype]["gametype_on_damaged"];
  }

  if(isDefined(func)) {
    [[func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname);
  } else if(isDefined(self.agent_type)) {
    func = level.agent_funcs[self.agent_type]["gametype_on_damaged"];

    if(isDefined(func)) {
      [[func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname);
    }
  }

  if(is_friendly_damage(victim, einflictor, smeansofdeath, objweapon)) {
    return;
  }

  weapon_utility::function_926700ffa3fbe9e(idamage, eattacker, victim, smeansofdeath, shitloc, einflictor, vpoint);

  if(victim.agentdamagefeedback && eattacker) {
    biskillstreakweapon = 0;

    if(utility::issharedfuncdefined(#"killstreak", #"iskillstreakweapon")) {
      biskillstreakweapon = isDefined(objweapon) && [[utility::getsharedfunc(#"killstreak", #"iskillstreakweapon")]](objweapon.basename);

      if(utility::issharedfuncdefined(#"damage", #"hash_f1088336953cf1b9")) {
        eattacker[[utility::getsharedfunc(#"damage", #"hash_f1088336953cf1b9")]](einflictor, eattacker, victim, idamage, smeansofdeath, objweapon, shitloc, idflags, 0, 0, biskillstreakweapon);
      }
    }
  }

  idflags = self.modifiedidflags;

  if(isDefined(victim.unittype) && isDefined(level.agent_funcs[victim.unittype]["on_damaged_finished"])) {
    victim[[level.agent_funcs[victim.unittype]["on_damaged_finished"]]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, 0, modelindex, partname, var_6e998899533df3cf);
    return;
  }

  if(isDefined(victim.agent_type)) {
    assert(isDefined(level.agent_funcs[victim.agent_type]["<dev string:xbb>"]));
    victim[[level.agent_funcs[victim.agent_type]["on_damaged_finished"]]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, 0, modelindex, partname, var_6e998899533df3cf);
  }
}

function default_on_damage_finished(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname, var_6e998899533df3cf, armorhit) {
  prevhealth = self.health;
  objweapon = sweapon;
  self.damagedby = eattacker;
  self.damagetime = gettime();
  self.damagepoint = vpoint;

  if(isDefined(self.var_62591663e6a187ce) && !self.var_62591663e6a187ce) {
    if(idamage >= self.health) {
      idamage = int(self.health - 1);
    }
  }

  assert(self.isactive);
  var_d7dce04b4edc2c74 = idflags ?? 0;
  idamage = int(clamp(idamage, -2.68435e+08, 2.68435e+08));
  var_6b87500226de662a = self.difficulty;
  var_407c65c25802195b = namespace_56c17948148b183f::function_feef09f91455fd5a();
  self finishagentdamage(einflictor, eattacker, idamage, var_d7dce04b4edc2c74, smeansofdeath, objweapon, vpoint, vdir, shitloc, timeoffset, 0, modelindex, partname, var_6e998899533df3cf, istrue(armorhit));

  if(self.health > 0 && self.health < prevhealth) {
    self notify(#"pain");
    asm::function_e4caaa59f812360f(0, 1);
  }

  if(isalive(self)) {
    if(isDefined(self.var_85111bb9ad8b0dba)) {
      foreach(func in self.var_85111bb9ad8b0dba) {
        self[[func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname);
      }
    }

    if(isDefined(self.unittype) && isDefined(level.agent_funcs[self.unittype]["gametype_on_damage_finished"])) {
      func = level.agent_funcs[self.unittype]["gametype_on_damage_finished"];

      if(isDefined(func)) {
        [[func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname);
      }
    } else if(isDefined(self.agent_type)) {
      func = level.agent_funcs[self.agent_type]["gametype_on_damage_finished"];

      if(isDefined(func)) {
        [[func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, stun_fraction, modelindex, partname);
      }
    }
  }

  if(isweapon(einflictor.glgrenadeparent)) {
    sweapon = einflictor.glgrenadeparent;
  }

  if(!isalive(self) && level.var_36cf9f43f205635c && isPlayer(eattacker)) {
    var_bb95857351e63cde = 0;

    if(!isDefined(self.difficulty)) {
      self.difficulty = var_6b87500226de662a;
      var_bb95857351e63cde = 1;
    }

    thread utility::callsharedfunc(#"ai", #"hash_943a38c7079b79ec", var_407c65c25802195b);
    eattacker thread events::function_bba84859d9ef63c0(self, einflictor, idamage, idflags, smeansofdeath, sweapon, shitloc);

    if(var_bb95857351e63cde) {
      self.difficulty = undefined;
    }
  }

  if(eattacker.var_f3f3e16847bb9f5e) {
    weaponname = sweapon.basename;
    eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_damagedealt", weaponname, 12, idamage);
    var_f485a2c9a458e19a = eattacker.pers["weap_shotFired"][weaponname] ?? 0;

    if(!isDefined(eattacker.pers["weap_shotHit"][weaponname])) {
      eattacker.pers["weap_shotHit"][weaponname] = 0;
    }

    eattacker.pers["weap_shotHit"][weaponname]++;
    shothit = eattacker.pers["weap_shotHit"][weaponname];
    var_cef9affae1f4ddd3 = shothit / max(var_f485a2c9a458e19a, 1) * 100;
    eattacker thread namespace_9f83e1fc3fb8a496::function_83a6a8db9fcbb065("weap_accuracy", objweapon.basename, 12, var_cef9affae1f4ddd3);
  }
}

function default_on_killed(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration) {
  if(isDefined(self.on_zombie_agent_killed_common)) {
    self[[self.on_zombie_agent_killed_common]](einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration, 0);
  } else {
    on_humanoid_agent_killed_common(einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration, 0);
  }

  if(isDefined(self.unittype) && isDefined(level.agent_funcs[self.unittype]["gametype_on_killed"])) {
    func = level.agent_funcs[self.unittype]["gametype_on_killed"];

    if(isDefined(func)) {
      self[[func]](einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration);
    }
  } else {
    func = level.agent_funcs[self.agent_type]["gametype_on_killed"];

    if(isDefined(func)) {
      self[[func]](einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration);
    }
  }

  params_struct = spawnStruct();
  params_struct.einflictor = einflictor;
  params_struct.eattacker = eattacker;
  params_struct.idamage = idamage;
  params_struct.idflags = idflags;
  params_struct.smeansofdeath = smeansofdeath;
  params_struct.sweapon = objweapon;
  params_struct.vdir = vdir;
  params_struct.shitloc = shitloc;
  params_struct.timeoffset = timeoffset;
  params_struct.deathanimduration = deathanimduration;
  params_struct.victim = self;
  callback::callback(#"hash_2efd4eae7229b871", params_struct);
  callback::callback(#"on_ai_killed", params_struct);

  if(isDefined(eattacker)) {
    eattacker.var_4820067d5f8a5cb4 = 1;
  }

  params_struct.event = #"on_ai_killed";
  callback::callback(#"hash_6c71d319dc089c27", params_struct);
  thread utility::callsharedfunc(#"ai", #"droplootonagentdeath", params_struct);

  if(isDefined(eattacker) && isDefined(eattacker.vehicle) && isDefined(eattacker.vehicle.var_952cf197d2d0f4f3)) {
    [[eattacker.vehicle.var_952cf197d2d0f4f3]](eattacker.vehicle, self, params_struct);
  } else if(isDefined(einflictor) && isDefined(einflictor.var_952cf197d2d0f4f3) && smeansofdeath == "MOD_CRUSH") {
    [[einflictor.var_952cf197d2d0f4f3]](einflictor, self, params_struct);
  }

  if(eattacker.var_f3f3e16847bb9f5e) {
    if(self.on_zombie_agent_killed_common) {
      eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_special_kills", objweapon.basename, 8);
    } else {
      eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_kills", objweapon.basename, 8);
    }

    if(self.last_dmg_struct.biscritical) {
      eattacker namespace_9f83e1fc3fb8a496::function_383cde919fd850c4("critical_kills", 8);
      eattacker namespace_9f83e1fc3fb8a496::function_3b8d40426c725ea0("weap_critical_kills", objweapon.basename, 8);
    }

    var_247242a4b35ed3d6 = eattacker.pers["weap_kills"][objweapon.basename] ?? 0;
    var_4f35aee76195a79b = eattacker.pers["weap_special_kills"][objweapon.basename] ?? 0;
    var_f710fbadb972b85b = eattacker.pers["weap_critical_kills"][objweapon.basename] ?? 0;
    var_5a685d5f5429b84a = var_f710fbadb972b85b / max(var_4f35aee76195a79b + var_247242a4b35ed3d6, 1) * 100;
    eattacker namespace_9f83e1fc3fb8a496::function_83a6a8db9fcbb065("weap_critical_accuracy", objweapon.basename, 8, var_5a685d5f5429b84a, 0);
  }
}

function getnumactiveagents(type = "all") {
  agents = getactiveagentsoftype(type);
  return agents.size;
}

function getactiveagentsoftype(type) {
  assert(isDefined(type));

  if(!isDefined(level.agentarray)) {
    return [];
  }

  agents = [];

  foreach(agent in level.agentarray) {
    if(agent.isactive) {
      if(type == "all" || agent.agent_type == type) {
        agents[agents.size] = agent;
      }
    }
  }

  return agents;
}

function getaliveagentsofteam(team) {
  var_d2b2c4970d4ff726 = [];

  foreach(agent in level.agentarray) {
    if(isalive(agent) && isDefined(agent.team) && agent.team == team) {
      var_d2b2c4970d4ff726[var_d2b2c4970d4ff726.size] = agent;
    }
  }

  return var_d2b2c4970d4ff726;
}

function activateagent() {
  if(!self.isactive) {
    assert(self.connecttime == gettime(), "<dev string:xcf>");
  }

  self.isactive = 1;
}

function ai_washitbyvehicle(meansofdeath, attacker) {
  if(meansofdeath != "MOD_CRUSH") {
    return false;
  }

  if(!isDefined(attacker)) {
    return false;
  }

  if(!attacker vehicle::is_vehicle()) {
    return false;
  }

  return true;
}

function on_humanoid_agent_killed_common(einflictor, eattacker, idamage, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration, dropweapons) {
  var_7c86477462f5fe91 = ai_washitbyvehicle(smeansofdeath, einflictor);

  if(self.var_f654ebe2aeab29f7) {
    if(!self.var_fd5c989cd241b6c4) {
      self asmdodeathtransition(self.asmname);
    }
  } else {
    self asmdodeathtransition(self.asmname);
  }

  if(isDefined(self.deathanimduration)) {
    deathanimduration = self.deathanimduration;
  } else if(deathanimduration == 0) {
    deathanimduration = 500;
  }

  if(isDefined(self.fncleanupbt)) {
    self[[self.fncleanupbt]]();
  }

  if(isDefined(self.nocorpse)) {
    if(isPlayer(eattacker)) {
      eattacker mtx_weapon::function_ba18c5b844baaeae(self, objweapon, smeansofdeath);
    }

    return;
  }

  victim = self;

  if(level.var_5e4d3c587acb273d) {
    namespace_42ba9ebe1013e7b5::function_627158859ffddc38();
  }

  callback::callback("pre_killed_body_cloned");

  if(self.noragdoll || self.script_noragdoll) {
    iscorpsefalling = self.iscorpsefalling ?? 1;

    if(self.var_fd5c989cd241b6c4) {
      iscorpsefalling = 0;
    }

    self.body = self cloneagent(deathanimduration, 1, iscorpsefalling, 1, eattacker);
  } else if(ai::function_4dfef669cb588e3f(self)) {
    self.body = self cloneagent(deathanimduration, 1, 1, 0, eattacker, objweapon);
  } else {
    self.body = self cloneagent(deathanimduration, 0, 1, 0, eattacker, objweapon);
  }

  if(!isDefined(self.body)) {
    return;
  }

  if(!isDefined(self.body.team)) {
    self.body.team = self.team;
  }

  if(isDefined(self.var_16e99c168b31e75d)) {
    self.body.var_16e99c168b31e75d = self.var_16e99c168b31e75d;
  }

  self.body.aicategory = self.aicategory;

  if(mtx_weapon::function_31632334e41cf319(eattacker, objweapon, smeansofdeath, shitloc, einflictor)) {
    return;
  }

  var_8a9153cbbf758937 = spawnStruct();
  var_8a9153cbbf758937.body = self.body;
  var_8a9153cbbf758937.eattacker = eattacker;
  var_8a9153cbbf758937.smeansofdeath = smeansofdeath;
  var_8a9153cbbf758937.script_parameters = self.script_parameters;
  var_8a9153cbbf758937.objweapon = objweapon;
  callback::callback("killed_body_cloned", var_8a9153cbbf758937);

  if(self.var_2726e44ca10e0a06 && !self isintraverse()) {
    death_anim = self.body getcorpseanim();
    stand_death = animhasnotetrack(death_anim, "stand_death");

    if(self.var_df03542cdd7c5f0b && stand_death) {
      up = (0, 0, 1);
    } else {
      up = self function_4f4e3354d6089d6d();
    }

    if(lengthsquared(up) > 0) {
      var_4660f0e6cdf245db = anglesToForward(self.angles);
      right = vectorcross(var_4660f0e6cdf245db, up);
      forward = vectorcross(up, right);
      self.body.angles = axistoangles(forward, right, up);
    }
  }

  self.weapondroporigin = self gettagorigin("tag_weapon_right", 1);
  self.weapondropangles = self gettagangles("tag_weapon_right", 1);

  if(isDefined(self._blackboard.currentvehicle)) {
    if(smeansofdeath == "MOD_FIRE") {
      self.ragdoll_directionscale = 0;
    }

    if(self.burningtodeath) {
      if(self isscriptable() && self.body isscriptable()) {
        currentstate = self getscriptablepartstate("burn_to_death_by_molotov", 1);

        if(currentstate == "active") {
          self.body setscriptablepartstate("burn_to_death_by_molotov", "active", 1);
          thread updateburningtodeath(self.body);
        }
      }
    }

    if(!self._blackboard.invehicle || self._blackboard.chosenvehicleanimpos_deathragdoll || self.diedintransition) {
      if(var_7c86477462f5fe91) {
        assert(isDefined(self.lastattacker));
        self.body startragdollfromvehicleimpact(einflictor);
      } else if(ai::should_do_immediate_ragdoll() || self.diedintransition && !isDefined(self._blackboard.vehicledeathwait)) {
        if(isDefined(self.ragdollhitloc) && isDefined(self.ragdollimpactvector)) {
          self.body startragdollfromimpact(self.ragdollhitloc, self.ragdollimpactvector);
        } else {
          do_immediate_ragdoll(self.body);
        }
      } else {
        thread delaystartragdoll(self.body, shitloc, vdir, objweapon, einflictor, smeansofdeath);
      }
    } else {
      thread function_ebcfbef8daff423d(shitloc, objweapon, einflictor, smeansofdeath);
    }
  } else if(self.burningtodeath) {
    if(self isscriptable() && self.body isscriptable()) {
      currentstate = self getscriptablepartstate("burn_to_death_by_molotov", 1);

      if(currentstate == "active") {
        self.body setscriptablepartstate("burn_to_death_by_molotov", "active", 1);
        thread updateburningtodeath(self.body);
        thread delaystartragdoll(self.body, shitloc, vdir, objweapon, einflictor, smeansofdeath);
      }
    }
  } else if(var_7c86477462f5fe91) {
    assert(isDefined(self.lastattacker));

    if(self.var_c837be1b82645ee5) {
      offset = self.var_d910b0444df26d0a ?? (0, 0, 0);
      var_63f18c549207c764 = self.var_d1da80fea1e9d5b7 ?? 1;
      v_launch = (vdir + offset) * var_63f18c549207c764;
      self.body startragdollfromimpact("torso_lower", v_launch);
    } else {
      self.body startragdollfromvehicleimpact(einflictor);
    }
  } else if(ai::should_do_immediate_ragdoll()) {
    if(isDefined(self.body) && isDefined(self.ragdollhitloc) && isDefined(self.ragdollimpactvector)) {
      self.body startragdollfromimpact(self.ragdollhitloc, self.ragdollimpactvector);
    } else {
      do_immediate_ragdoll(self.body);
    }
  } else {
    thread delaystartragdoll(self.body, shitloc, vdir, objweapon, einflictor, smeansofdeath);
  }

  if(self.var_ea900b480a55e803) {
    self thread[[self.var_ea900b480a55e803]](self.body);
  }
}

function private function_ebcfbef8daff423d(shitloc, objweapon, einflictor, smeansofdeath) {
  corpse = self.body;
  var_4d6b2133cd8a07da = self._blackboard.currentvehicle;
  linktoblend = self._blackboard.chosenvehicleanimpos_linktoblend;
  sittag = self._blackboard.chosenvehicleanimpos_sittag;
  vehicledeathwait = self._blackboard.vehicledeathwait;
  var_71428418ed821f7d = self._blackboard.var_25799974c1f2939b;
  deathanim = corpse getcorpseanim();
  ragdollnotetracks = getnotetracktimes(deathanim, "start_ragdoll");
  shouldragdoll = ragdollnotetracks.size > 0;

  if(level.var_c533d12f2be6403 && self._blackboard.currentvehicle vehicle::is_destroyed()) {
    var_4d6b2133cd8a07da = var_4d6b2133cd8a07da vehicle::function_821726d09177a949();
  }

  if(!isDefined(var_4d6b2133cd8a07da) && isDefined(corpse)) {
    corpse delete();
    return;
  }

  corpse enablelinkTo();

  if(linktoblend) {
    corpse linktoblendtotag(var_4d6b2133cd8a07da, sittag, 0);
  } else {
    corpse linktomoveoffset(var_4d6b2133cd8a07da, sittag);
  }

  if((isDefined(vehicledeathwait) || shouldragdoll) && !self._blackboard.invehicle) {
    thread delaystartragdoll(corpse, shitloc, objweapon, einflictor, smeansofdeath);
    return;
  }

  corpse thread ragdoll_on_vehicle_death(var_4d6b2133cd8a07da);
  seatid = vehicle_ai::function_e8b43c6c2dbe7832(var_4d6b2133cd8a07da, var_71428418ed821f7d);

  if(isDefined(seatid)) {
    thread function_bc6f746dcad17dcb(corpse, var_4d6b2133cd8a07da, seatid, 1);
  }
}

function function_bc6f746dcad17dcb(corpse, vehicle, seatid, deleteonseatenter) {
  corpse endon(#"death");
  corpse endon(#"hash_90390294110c14bc");

  if(!vehicle.isdestroyed) {
    vehicle_occupancy::function_7730eb57fd31aeea(corpse, vehicle, seatid, deleteonseatenter);
  }

  vehicle waittill(#"death");

  if(isDefined(corpse)) {
    corpse delete();
  }
}

function ragdoll_on_vehicle_death(vehicle) {
  self endon(#"entitydeleted");

  if(!self || self isragdoll()) {
    return;
  }

  if(isDefined(vehicle)) {
    while(true) {
      if(!isDefined(self)) {
        return;
      }

      if(!isDefined(vehicle) || vehicle vehicle_code::vehicle_iscorpse()) {
        self unlink();
        self startragdoll();
        return;
      }

      waitframe();
    }
  }
}

function do_immediate_ragdoll(agent_body) {
  if(!isDefined(agent_body)) {
    return;
  }

  if(isDefined(agent_body.ragdollhitloc) && isDefined(agent_body.ragdollimpactvector)) {
    agent_body startragdollfromimpact(agent_body.ragdollhitloc, agent_body.ragdollimpactvector);
    return;
  }

  initialimpulse = 10;
  damagetype = utility::getdamagetype(self.damagemod);

  if(isPlayer(self.attacker) && damagetype == #"melee") {
    initialimpulse = 5;
  }

  damagetaken = self.damagetaken;

  if(damagetype == #"bullet" || self.damagemod == "MOD_FIRE") {
    damagetaken = min(damagetaken, 300);
  }

  directionscale = initialimpulse * damagetaken;
  directionup = max(0.3, self.damagedir[2]);
  direction = (self.damagedir[0], self.damagedir[1], directionup);

  if(isDefined(self.ragdoll_directionscale)) {
    direction *= self.ragdoll_directionscale;
  } else {
    direction *= directionscale;
  }

  if(self.forceragdollimmediate) {
    direction += self.prevanimdelta * 20 * 10;
  }

  if(isDefined(self.ragdoll_start_vel)) {
    direction += self.ragdoll_start_vel * 10;
  }

  damagelocation = self.damagelocation;

  if(isDefined(self.ragdoll_damagelocation_none) && damagelocation == "none") {
    damagelocation = self.ragdoll_damagelocation_none;
  }

  agent_body startragdollfromimpact(damagelocation, direction);
}

function delaystartragdoll(ent, shitloc, vdir, objweapon, einflictor, smeansofdeath) {
  if(isDefined(ent)) {
    deathanim = ent getcorpseanim();

    if(animhasnotetrack(deathanim, "ignore_ragdoll")) {
      return;
    }

    if(animhasnotetrack(deathanim, "annihilate")) {
      times = getnotetracktimes(deathanim, "annihilate");
      waittime = times[0] * getanimlength(deathanim);
      params = spawnStruct();
      params.corpse = ent;
      params.annihilate_time = waittime;
      callback::callback("on_corpse_annihilated", params);

      if(waittime > 0) {
        wait waittime;
      }

      if(isDefined(ent)) {
        ent delete();
      }

      return;
    }
  }

  if(isDefined(level.noragdollents) && level.noragdollents.size) {
    foreach(norag in level.noragdollents) {
      if(distancesquared(ent.origin, norag.origin) < 65536) {
        return;
      }
    }
  }

  var_4b1f4a1f1d71aec = undefined;

  if(isDefined(self._blackboard.vehicledeathwait)) {
    var_4b1f4a1f1d71aec = self._blackboard.vehicledeathwait;
  }

  var_ad83b2bd98328f4f = self.noragdoll || self.script_noragdoll;
  waitframe();

  if(!isDefined(ent)) {
    return;
  }

  if(ent isragdoll() || var_ad83b2bd98328f4f) {
    return;
  }

  deathanim = ent getcorpseanim();

  if(animisleaf(deathanim)) {
    startfrac = 0.35;
    waittime = 0;

    if(isDefined(var_4b1f4a1f1d71aec)) {
      waittime = var_4b1f4a1f1d71aec;
    } else {
      var_79b56970fd006bda = 0;
      times = getnotetracktimes(deathanim, "StartRagdoll");

      if(!times.size) {
        times = getnotetracktimes(deathanim, "start_ragdoll");
      }

      if(times.size > 0) {
        var_c2cec8045fc8e072 = isDefined(ent.var_16e99c168b31e75d) ? minint(ent.var_16e99c168b31e75d, times.size - 1) : 0;
        startfrac = times[var_c2cec8045fc8e072];
        var_79b56970fd006bda = 1;
      } else {
        times = getnotetracktimes(deathanim, "vehicle_death_ragdoll");

        if(times.size > 0) {
          startfrac = times[0];
          var_79b56970fd006bda = 1;
        }
      }

      waittime = startfrac * getanimlength(deathanim) - level.frameduration / 1000;

      if(!var_79b56970fd006bda && waittime > 0.2) {
        waittime = 0.2;
      }
    }

    if(waittime > 0) {
      wait waittime;
    }
  }

  if(isDefined(ent)) {
    ent unlink();

    if(isDefined(ent.ragdollhitloc) && isDefined(ent.ragdollimpactvector)) {
      ent startragdollfromimpact(ent.ragdollhitloc, ent.ragdollimpactvector);
      return;
    }

    ent startragdoll();
  }
}

function updateburningtodeath(corpse) {
  wait 0.7;

  if(!isDefined(corpse)) {
    return;
  }

  corpse setcorpsemodel("burntbody_male_cp", 1);
  corpse dontinterpolate();
  wait 0.95;

  if(!isDefined(corpse)) {
    return;
  }

  corpse setscriptablepartstate("burn_to_death_by_molotov", "inactive");
}

function agent_hack(hackeffect, attacker) {
  stunduration = hackeffect.hackduration * 0.001;
  var_d70b6e1d3d832b04 = [];

  if(hackeffect.radiuseffect) {
    var_d70b6e1d3d832b04 = getaiarrayinradius(self.origin, hackeffect.radiuseffect);
  } else {
    var_d70b6e1d3d832b04[var_d70b6e1d3d832b04.size] = self;
  }

  for(i = 0; i < var_d70b6e1d3d832b04.size; i++) {
    if(!var_d70b6e1d3d832b04[i] function_4de5a741f5baa1c4(attacker, self, hackeffect)) {
      continue;
    }

    tiernumber = var_d70b6e1d3d832b04[i] namespace_56c17948148b183f::function_93ea8042dfa88681();

    if(var_d70b6e1d3d832b04[i] function_bea36bbf42cd9ef2(hackeffect, tiernumber)) {
      var_c54499ef1638be1a = var_d70b6e1d3d832b04[i] == self;
      var_d70b6e1d3d832b04[i] function_b9db4da0435f78c6(attacker, stunduration);
      var_d70b6e1d3d832b04[i] thread shock_fx(stunduration, var_c54499ef1638be1a);
    }

    if(!hackeffect.var_47082987d0ec87bc || tiernumber <= hackeffect.var_47082987d0ec87bc) {
      var_d70b6e1d3d832b04[i] function_d568862d5233ca9e(hackeffect, attacker, self);
    }
  }
}

function function_b9db4da0435f78c6(attacker, stunduration) {
  if(self.type == "human") {
    self notify(#"flashbang", self.origin, 1, undefined, attacker, attacker.team, stunduration);
    return;
  }

  if(self.type == "zombie") {
    utility::callsharedfunc(#"zombie", #"stunzombie", stunduration, "stunned_on");
  }
}

function shock_fx(stunduration, var_3a999dcddbba9472) {
  self endon(#"death");
  firstshock = gettime() > self._blackboard.var_ba9517cfc0287af8 + stunduration;
  self._blackboard.var_ba9517cfc0287af8 = gettime();

  if(self asmhaspainstate(self.asmname) && firstshock) {
    self asmevalpaintransition(self.asmname);
  }

  function_a66ea1eb4963bfe2(stunduration, var_3a999dcddbba9472);
}

function function_a66ea1eb4963bfe2(stunduration, var_3a999dcddbba9472) {
  var_956093347680623 = var_3a999dcddbba9472 ? "areaShockVfx" : "shockStickVfx";
  self setscriptablepartstate(var_956093347680623, "vfx_start", 0);
  wait stunduration;

  if(self getscriptablehaspart(var_956093347680623)) {
    self setscriptablepartstate(var_956093347680623, "off", 0);
  }
}

function private function_d568862d5233ca9e(hackeffect, attacker, var_b78430391bc88d6b) {
  if(self == var_b78430391bc88d6b) {
    return;
  }

  if(self.type == "human") {
    damage = hackeffect.var_398a78eb264487c3;
  }

  if(self.type == "zombie") {
    damage = hackeffect.var_80d4290702cc01dc;
  }

  if(damage) {
    self dodamage(damage, self.origin, attacker);
  }
}

function private function_4de5a741f5baa1c4(attacker, var_67ccc474ab998ba7, hackeffect) {
  if(!isalive(self)) {
    return false;
  }

  if(self.team == attacker.team) {
    return false;
  }

  if(var_67ccc474ab998ba7 == self) {
    return true;
  }

  return true;
}

function private function_bea36bbf42cd9ef2(hackeffect, tiernumber) {
  var_92a1730c6ab8a04c = self.type == "human" && hackeffect.var_58062cd20f70e709;
  var_1d073b07cc05e913 = self.type == "zombie" && hackeffect.var_26c551d2cb58f72c;
  var_e2fcfe6649c4c5d4 = !hackeffect.var_f9d25cb8241a9af1 || tiernumber <= hackeffect.var_f9d25cb8241a9af1;

  if(var_e2fcfe6649c4c5d4 && (var_92a1730c6ab8a04c || var_1d073b07cc05e913)) {
    return true;
  }

  return false;
}