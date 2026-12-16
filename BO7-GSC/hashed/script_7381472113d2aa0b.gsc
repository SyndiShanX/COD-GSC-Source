/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7381472113d2aa0b.gsc
**********************************************/

#using script_685ed28b9335d913;
#using script_764691b6e910fd4;

#namespace analytics;

function init() {
  if(false) {
    return;
  }

  var_915884b697f87ded = function_176388295614e543();

  if(!var_915884b697f87ded) {
    return;
  }

  var_f967a08b24aac8fb = getdvarint(@ "hash_1db220c08cce912b", 1);

  if(!var_f967a08b24aac8fb) {
    return;
  }

  level.var_f72e312e8d48a549 = 1;
  assert(level.var_f72e312e8d48a549, "<dev string:x24>");
  level.delayedeventtypes = [];

  if(true) {
    analyticsreset();
  }

  analytics_player::init();
  analytics_ai::init();
  level thread onendgame();
}

function function_9c8e2881a39732fb(info, var_5c371065f365077d) {
  if(isdedicatedserver()) {
    setDvar(@ "hash_bd87b6ef2da571db", info);
  }

  if(var_5c371065f365077d) {
    logstring("[KEY_MOMENT] " + info);
  }
}

function geteventtimestamp() {
  time = gettime();
  return time;
}

function function_d31c748cc33a7667(type, origin, state, time, data, entnum) {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  if(!isstring(data)) {
    data = "";
  }

  if(true) {
    analyticsaddevent(origin, type, state, time, data, entnum);
  }

  if(0 && type != "breadcrumb") {
    logstring("[GAE]," + time + "," + entnum + "," + origin[0] + "," + origin[1] + "," + type + "," + state + "," + data);
  }
}

function addevent(type, origin, state, data, ent) {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  if(!isDefined(origin)) {
    origin = (0, 0, 0);
  }

  if(!isDefined(state)) {
    state = 0;
  }

  if(!isDefined(data)) {
    data = "";
  }

  entnum = -1;

  if(isDefined(ent)) {
    entnum = ent getentitynumber();
  }

  time = geteventtimestamp();
  function_d31c748cc33a7667(type, origin, state, time, data, entnum);

  if(isDefined(ent)) {
    ent updatebreadcrumb(time);
  }
}

function function_4bbfa25d7918b8d8(type, ent) {
  if(!isDefined(ent)) {
    return;
  }

  addevent(type, ent.origin, 0, "", ent);
}

function function_8a366d2fb782aedb(type, ent, state, data) {
  if(!isDefined(ent)) {
    return;
  }

  addevent(type, ent.origin, state, data, ent);
}

function addeventdelayed(type, origin, ent, data) {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  assert(isDefined(level.delayedeventtypes));
  assert(isDefined(type));
  assert(isDefined(origin));
  assert(isDefined(ent));

  if(!isDefined(data)) {
    data = "";
  }

  if(!isDefined(level.delayedeventtypes[type])) {
    level.delayedeventtypes[type] = [];
  }

  evt = spawnStruct();
  evt.type = type;
  evt.origin = origin;
  evt.ent = ent;
  evt.data = data;
  evt.state = 0;
  evt.time = geteventtimestamp();
  evtindex = level.delayedeventtypes[type].size;
  level.delayedeventtypes[type][evtindex] = evt;
}

function seteventdelayedstate(type, ent, state) {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  if(!(isDefined(type) && isDefined(ent) && isDefined(level.delayedeventtypes[type]))) {
    return;
  }

  foreach(evt in level.delayedeventtypes[type]) {
    if(evt.ent == ent) {
      evt.time = geteventtimestamp();
      evt.state = state;
      return;
    }
  }
}

function onendgame() {
  level waittill(#"start_game_ended");

  foreach(typearray in level.delayedeventtypes) {
    foreach(ev in typearray) {
      function_d31c748cc33a7667(ev.type, ev.origin, ev.state, ev.time, ev.data, -1);
    }
  }

  if(true) {
    analyticswritecsv();
  }
}

function function_18b384fcbf135f0e() {
  if(isPlayer(self)) {
    return true;
  }

  if(isagent(self)) {
    return true;
  }

  return false;
}

function function_310556bfd82dfd6a() {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isagent(self)) {
    self endon(#"death");
  }

  entnum = self getentitynumber();
  state = 0;
  data = "";
  nextstate = 0;
  nextdata = "";

  while(true) {
    wait level.gametypebundle.var_46f94aac2d4f85db ?? 30;

    if(!isalive(self)) {
      continue;
    }

    if(isagent(self)) {
      if(isDefined(self.enemy)) {
        nextstate = self.enemy getentitynumber();
      } else {
        nextstate = 0;
      }

      if(isDefined(self.behaviorpackage)) {
        nextdata = self.behaviorpackage.behavior;
      } else if(isDefined(self.agent_type)) {
        nextdata = self.agent_type;
      } else {
        nextdata = "";
      }

      if(isDefined(self.var_104b92bfbd83cbbb)) {
        nextdata += " - Spawn Source: " + self.var_104b92bfbd83cbbb;
      }
    }

    time = geteventtimestamp();

    if(self.var_20e64768236c78cf < time - (level.gametypebundle.var_46f94aac2d4f85db ?? 30) || state != nextstate || data != nextdata) {
      self.var_20e64768236c78cf = time;
      state = nextstate;
      data = nextdata;
      function_d31c748cc33a7667("breadcrumb", self.origin, state, time, data, entnum);
    }
  }
}

function updatebreadcrumb(time) {
  if(!level.var_f72e312e8d48a549) {
    return;
  }

  if(!function_18b384fcbf135f0e()) {
    return;
  }

  if(!isDefined(self.var_20e64768236c78cf)) {
    self.var_20e64768236c78cf = time;
    thread function_310556bfd82dfd6a();
    return;
  }

  self.var_20e64768236c78cf = time;
}

function _getdeathstatecode(deathtype) {
  if(!isDefined(deathtype)) {
    return -1;
  }

  switch (deathtype) {
    case #"hash_fea1e712b5740278":
      data = 6;
      break;
    case #"hash_1184b43822fe56f0":
      data = 3;
      break;
    case #"hash_c03eabf71149f406":
      data = 5;
      break;
    case #"hash_e97320d8279bef45":
      data = 4;
      break;
    case #"hash_ce250de499ae9603":
      data = 2;
      break;
    case #"hash_a9f265ec10b615d":
      data = 1;
      break;
    case #"hash_90436d3d95a3c6b7":
      data = 0;
      break;
    default:
      data = -1;
      break;
  }

  return data;
}

function function_7dd239dfcb717b4b(attacker) {
  return !isDefined(attacker) || !(isagent(attacker) || isPlayer(attacker)) || !isDefined(attacker.classname) || attacker.classname == "worldspawn" || attacker.classname == "script_vehicle" || attacker.classname == "script_model" || attacker.classname == "misc_turret" || attacker.classname == "misc_samsite" || attacker.classname == "trigger_hurt" || attacker.classname == "trigger_multiple" || attacker.classname == "script_origin";
}

function function_b6ed56a5b524eec1(params, attacker) {
  if(isDefined(params.inflictor) && isDefined(params.inflictor.var_ebb661010747899)) {
    return params.inflictor.var_ebb661010747899;
  }

  if(isDefined(params.inflictor) && isDefined(params.inflictor.owner) && isDefined(params.inflictor.owner.var_ebb661010747899)) {
    return params.inflictor.owner.var_ebb661010747899;
  }

  if(isDefined(attacker) && isDefined(attacker.var_ebb661010747899)) {
    return attacker.var_ebb661010747899;
  }

  if(isDefined(attacker) && isDefined(attacker.owner) && isDefined(attacker.owner.var_ebb661010747899)) {
    return attacker.owner.var_ebb661010747899;
  }

  if(isDefined(params.meansofdeath)) {
    switch (params.meansofdeath) {
      case #"hash_b15027ffbdc0ecb":
        return "world_falling";
      case #"hash_e5033ccbb2f0e988":
        return "world_bump";
      case #"hash_abb1587cdc6def23":
        return "world_crush";
      case #"hash_8fdafd3a15f78cf8":
        return "world_trigger_hurt";
    }
  }

  if(isDefined(params.inflictor) && isDefined(params.inflictor.classname)) {
    return ("world_" + params.inflictor.classname);
  }

  if(isDefined(attacker) && isDefined(attacker.classname)) {
    return ("world_" + attacker.classname);
  }

  return "world";
}

function function_392e3a042a5c9beb() {
  return level.gametypebundle.var_4ef3fd8944a23ac9;
}

function function_70d5ce15078d923a(params, victim, attacker) {
  if(function_392e3a042a5c9beb()) {
    return function_d8ad97e09a9ca2a(params, victim, attacker);
  }

  return function_ddeb5675ed5ed8cc(params, victim, attacker);
}

function function_ddeb5675ed5ed8cc(params, victim, attacker) {
  if(isDefined(victim.var_b6fba264632f0984)) {
    return victim.var_b6fba264632f0984;
  }

  if(function_7dd239dfcb717b4b(attacker)) {
    return function_b6ed56a5b524eec1(params, attacker);
  }

  return function_90cba1b7b711b34e(attacker);
}

function function_d8ad97e09a9ca2a(params, victim, attacker) {
  var_efac3b7792ea6541 = function_89f46e1b2d927b7d(params, victim, attacker);
  attackerentnum = "-1";
  var_d98fe48ed048845e = "";

  if(!function_7dd239dfcb717b4b(attacker)) {
    if(isDefined(attacker)) {
      attackerentnum = "" + attacker getentitynumber();
    }

    var_d98fe48ed048845e = function_90cba1b7b711b34e(attacker);
  }

  return "c=" + var_efac3b7792ea6541 + "|ae=" + attackerentnum + "|w=" + var_d98fe48ed048845e;
}

function function_89f46e1b2d927b7d(params, victim, attacker) {
  if(isDefined(victim.var_b6fba264632f0984)) {
    return victim.var_b6fba264632f0984;
  }

  if(function_7dd239dfcb717b4b(attacker)) {
    return function_b6ed56a5b524eec1(params, attacker);
  }

  return function_43012ec77dcf53cb(attacker);
}

function function_43012ec77dcf53cb(attacker) {
  if(isDefined(attacker) && isPlayer(attacker)) {
    if(isbot(attacker)) {
      return "killer_bot";
    }

    return "killer_player";
  }

  if(isDefined(attacker) && isagent(attacker)) {
    return "killer_agent";
  }

  return "killer_other";
}

function function_90cba1b7b711b34e(attacker) {
  if(!isDefined(attacker)) {
    return "";
  }

  attackerweapon = attacker getcurrentweapon();

  if(isDefined(attackerweapon) && isDefined(attackerweapon.basename)) {
    return attackerweapon.basename;
  }

  return "";
}