/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\agent_common.gsc
**********************************************/

#using scripts\anim\notetracks_mp;
#using scripts\asm\asm;
#using scripts\common\callbacks;

#namespace agent_common;

function event_handler[event_4c93e800bef866d2] function_4c93e800bef866d2() {
  self[[level.initagentscriptvariables]]();
  agentteam = "axis";

  if(level.numagents % 2 == 0) {
    agentteam = "allies";
  }

  level.numagents++;
  self sethitlocdamagetable(%"hash_635afa6edffbf00b");
  self[[level.setagentteam]](agentteam);
  level.agentarray[level.agentarray.size] = self;
}

function event_handler[event_978a4a0ca36424ff] function_978a4a0ca36424ff(data) {
  if(!self.isactive) {
    println("<dev string:x24>" + (self.subclass ?? "<dev string:x56>") + "<dev string:x5b>" + (self.agent_type ?? "<dev string:x56>") + "<dev string:x6a>");
    return;
  }

  einflictor = data.einflictor;
  eattacker = data.eattacker;
  idamage = data.idamage;
  idflags = data.idflags;
  smeansofdeath = data.smeansofdeath;
  objweapon = data.weapon;
  vpoint = data.vpoint;
  vdir = data.vdir;
  shitloc = data.shitloc;
  timeoffset = data.timeoffset;
  modelindex = data.modelindex;
  partname = data.partname;
  var_6e998899533df3cf = data.var_6e998899533df3cf;
  sweapon = objweapon;

  if(isDefined(level.weaponmapfunc)) {
    objweapon = [[level.weaponmapfunc]](objweapon, einflictor);
  }

  params = {
    #var_6e998899533df3cf: var_6e998899533df3cf ?? 0, #var_e978b810a3f209c4: self.helmethealth, #var_426913ab397d3d28: self.armorhealth, #partname: partname, #modelindex: modelindex, #timeoffset: timeoffset, #shitloc: shitloc, #vdir: vdir, #objweapon: objweapon, #smeansofdeath: smeansofdeath, #vpoint: vpoint, #idflags: idflags, #idamage: idamage, #eattacker: eattacker, #einflictor: einflictor
  };
  eattacker = [[level.agentvalidateattacker]](eattacker, einflictor);
  agent_func = self[[level.agentfunc]]("on_damaged");

  if(isDefined(agent_func)) {
    self[[agent_func]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf ?? 0);
  }

  var_7cf07c613689bfc1 = params.idamage;

  callback::callback(#"on_ai_damaged", params);
  assert(var_7cf07c613689bfc1 == params.idamage, "<dev string:x7f>");

  if(eattacker) {
    var_7cf07c613689bfc1 = params.idamage;

    params.victim = self;
    eattacker callback::callback(#"hash_2f7a081cd065e655", params);
    assert(var_7cf07c613689bfc1 == params.idamage, "<dev string:x10a>");
  }
}

function event_handler[event_4b42c400bd809cc5] function_98148e6ced6f6db0(eattacker, var_5bf42dcb704ef501, var_5c1822850207de16) {
  if(!var_5c1822850207de16) {
    return;
  }

  var_d7e38211c9656af0 = self[[level.var_1d67c3e48637c5d6]]("on_damaged_lw");

  if(isDefined(var_d7e38211c9656af0)) {
    self[[var_d7e38211c9656af0]](eattacker, var_5bf42dcb704ef501, var_5c1822850207de16);
  }
}

function event_handler[event_9573d9b4f937eb1a] function_9573d9b4f937eb1a(data) {
  if(isDefined(level.callbackplayerimpaled)) {
    [[level.callbackplayerimpaled]](data.eattacker, data.weapon, data.vpointclient, data.vpoint, data.vdir, data.shitloc, data.spartname, data.var_56243ba4fafee4a5, data.var_ea333e2537a8fa73, data.var_2e6727b4a3db5100, 1);
  }
}

function event_handler[event_770d1dbe74c27ee2] function_770d1dbe74c27ee2(data) {
  if(isDefined(level.var_8f62eac141f8bdb6)) {
    [[level.var_8f62eac141f8bdb6]](data.eattacker, data.weapon, data.vdir, data.magnitude, data.shitloc, 1);
  }
}

function event_handler[event_91d3c2c2bc07dbb1] function_91d3c2c2bc07dbb1(data) {
  self.var_e0e4db18d0d40024 = 1;
  einflictor = data.einflictor;
  eattacker = data.eattacker;
  idamage = data.idamage;
  idflags = data.idflags;
  smeansofdeath = data.smeansofdeath;
  objweapon = data.weapon;
  vdir = data.vdir;
  shitloc = data.shitloc;
  timeoffset = data.timeoffset;
  deathanimduration = data.deathanimduration;

  if(isDefined(level.weaponmapfunc)) {
    objweapon = [[level.weaponmapfunc]](objweapon, einflictor);
  }

  eattacker = [[level.agentvalidateattacker]](eattacker, einflictor);
  agent_func = self[[level.agentfunc]]("on_killed");

  if(isDefined(agent_func)) {
    self thread[[agent_func]](einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vdir, shitloc, timeoffset, deathanimduration);
  }
}

function event_handler[event_ccbfafe92fbf6a91] function_ccbfafe92fbf6a91(data) {}

function init() {
  initagentlevelvariables();
  notetracks_mp::registernotetracks();
  level thread asm::setup_level_ents();
  level thread add_agents_to_game();
}

function connectnewagent(agent_type, team, class) {
  agent = function_a8d80f2e90e9df6f();

  if(isDefined(agent)) {
    agent.connecttime = gettime();

    if(isDefined(team)) {
      agent[[level.setagentteam]](team);
    } else {
      agent[[level.setagentteam]](agent.team);
    }

    if(isDefined(class)) {
      agent.class_override = class;
    }

    if(isDefined(level.agent_funcs[agent_type]["onAIConnect"])) {
      agent[[agent[[level.agentfunc]]("onAIConnect")]]();
    }

    agent[[level.addtocharactersarray]]();
    assert(agent.connecttime == gettime(), "<dev string:x1a6>");
  }

  return agent;
}

function initagentlevelvariables() {
  level.agentarray = [];
  level.numagents = 0;

  if(!isDefined(level.var_b015ccbf2d22a363)) {
    level.var_b015ccbf2d22a363 = 0;
  }
}

function add_agents_to_game() {
  level endon(#"game_ended");
  level waittill(#"connected", player);
  maxagents = getmaxagents();
  println("<dev string:x1ee>" + maxagents + "<dev string:x20c>");
  var_55b86325ccc944de = getdvarint(@ "hash_3c453eaf21ea4a86", -1);

  while(level.agentarray.size < maxagents) {
    if(var_55b86325ccc944de != -1 && level.agentarray.size != 0 && level.agentarray.size % var_55b86325ccc944de == 0) {
      waitframe();
    }

    agent = addagent();

    if(!isDefined(agent)) {
      waitframe();
      continue;
    }
  }

  level.var_f334a2aa4deb0aeb = 1;
}

function set_agent_health(health) {
  self.health = health;
  self.maxhealth = health;
}

function function_9bb8f5332f51c12e(var_f6a149d5f3e673e8) {
  self.poise = var_f6a149d5f3e673e8;
  self.var_c8d875b1d3244a74 = var_f6a149d5f3e673e8;
}

function event_handler[event_9ac9c33709356f06] function_e84a17cebb4017ce() {
  self notify(#"killanimscript");
  self notify(#"terminate_ai_threads");
}