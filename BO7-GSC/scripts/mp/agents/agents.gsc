/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\agents\agents.gsc
****************************************/

#using script_353e34c229ca1589;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\mp\mtx_weapon.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5ad24b30e5045cbe;
#using script_66a15b717418650a;
#using scripts\common\callbacks;
#using scripts\common\game_utility;
#using scripts\common\utility;
#using scripts\mp\agents\agent_common;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\bots\bots;
#using scripts\mp\bots\bots_gametype_war;
#using scripts\mp\bots\bots_loadout;
#using scripts\mp\bots\bots_util;
#using scripts\mp\class;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\events;
#using scripts\mp\hostmigration;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\playerhealth;
#using scripts\mp\riotshield;
#using scripts\mp\weapons;

#namespace agents;

function event_handler[event_6bc63778e0d545f4] main() {
  if(level.createfx_enabled) {
    return;
  }

  if(isbrgamemode()) {
    if(!level.gametypebundle.var_c388baef4d3e28e8 && !level.brenableagents && !game_utility::function_c446c60d2979dbfe()) {
      return;
    }
  }

  setup_callbacks();

  level thread function_66a6b3cbc1bd24e8();

  level thread agent_common::init();
}

function setup_callbacks() {
  if(!isDefined(level.agent_funcs)) {
    level.agent_funcs = [];
  }

  level.agent_funcs["player"] = [];
  level.agent_funcs["player"]["spawn"] = &spawn_agent_player;
  level.agent_funcs["player"]["think"] = &bots_gametype_war::bot_war_think;
  level.agent_funcs["player"]["on_killed"] = &on_agent_player_killed;
  level.agent_funcs["player"]["on_damaged"] = &on_agent_player_damaged;
  level.agent_funcs["player"]["on_damaged_finished"] = &agent_damage_finished;

  if(!isDefined(level.var_2ec1901dea093e19)) {
    level.var_2ec1901dea093e19 = [];
  }

  level.var_2ec1901dea093e19["player"] = [];
  level.var_2ec1901dea093e19["player"]["on_damaged_lw"] = &function_bb4f627face4efb2;
  utility::registersharedfunc(#"ai", #"displaydamagenumber_sharedfunc", &mp_agent_damage::function_eb8ba16055d6da7c);
}

function wait_till_agent_funcs_defined() {
  while(!isDefined(level.agent_funcs)) {
    wait 0.05;
  }
}

function function_a2792232b41f679b() {
  teamcounts = [];
  teamcounts["<dev string:x24>"] = 0;
  teamcounts["<dev string:x2b>"] = 0;
  minteam = undefined;

  foreach(player in level.participants) {
    if(!isDefined(teamcounts[player.team])) {
      teamcounts[player.team] = 0;
    }

    if(namespace_e4660467b9c59405::isteamparticipant(player)) {
      teamcounts[player.team]++;
    }
  }

  foreach(team, count in teamcounts) {
    if(team != "<dev string:x30>" && (!isDefined(minteam) || teamcounts[minteam] > count)) {
      minteam = team;
    }
  }

  return minteam;
}

function set_agent_team_participant() {
  self.agent_teamparticipant = 1;
  level.var_62f4f0f64754e5dc = 1;
}

function function_66a6b3cbc1bd24e8() {
  setdevdvarifuninitialized(@ "hash_b725de514a5e641", "<dev string:x3a>");
  setdevdvarifuninitialized(@ "hash_35fa3411ab03151f", "<dev string:x3a>");

  while(level.players.size == 0) {
    wait 0.05;
  }

  for(;;) {
    wait 0.1;
    var_7d73cc537d38e6a2 = getdvarint(@ "hash_b725de514a5e641");
    var_f7fd143d25c0d454 = getdvarint(@ "hash_35fa3411ab03151f");

    if(var_7d73cc537d38e6a2 != 0) {
      setdevdvar(@ "hash_b725de514a5e641", 0);
    }

    if(var_f7fd143d25c0d454 != 0) {
      setdevdvar(@ "hash_35fa3411ab03151f", 0);
    }

    for(i = 0; i < var_7d73cc537d38e6a2; i++) {
      agent = add_humanoid_agent("<dev string:x3c>", function_a2792232b41f679b(), undefined, undefined, undefined, undefined, 1, 1);

      if(isDefined(agent)) {
        agent set_agent_team_participant();
      }
    }

    foreach(agent in level.agentarray) {
      if(!agent.isactive) {
        continue;
      }

      if(agent.isactive && agent.agent_type == "<dev string:x3c>") {
        if(var_f7fd143d25c0d454 > 0) {
          agent agent_utility::deactivateagent();
          agent suicide();
          var_f7fd143d25c0d454--;
        }
      }
    }
  }
}

function add_humanoid_agent(agent_type, team, class, optional_spawnorigin, optional_spawnangles, optional_owner, var_20c0952064b8615c, respawn_on_death, difficulty, classcallback, disableloadout, var_177480d46d82f6f, disablehealthregen, disablebattlechatter) {
  agent = agent_common::connectnewagent(agent_type, team, class);

  if(isDefined(classcallback)) {
    assert(class == "<dev string:x43>", "<dev string:x4c>");
    agent.classcallback = classcallback;
  }

  if(isDefined(agent)) {
    agent thread[[agent agent_utility::agentfunc("spawn")]](optional_spawnorigin, optional_spawnangles, optional_owner, var_20c0952064b8615c, respawn_on_death, difficulty, disableloadout, var_177480d46d82f6f, disablehealthregen, disablebattlechatter);
  }

  return agent;
}

function spawn_agent_player(optional_spawnorigin, optional_spawnangles, optional_owner, var_20c0952064b8615c, respawn_on_death, difficulty, disableloadout, var_177480d46d82f6f, disablehealthregen, disablebattlechatter) {
  self endon(#"disconnect");

  while(!isDefined(level.getspawnpoint)) {
    waitframe();
  }

  if(self.hasdied) {
    wait randomintrange(6, 10);
  }

  agent_utility::initplayerscriptvariables(1);

  if(isDefined(optional_spawnorigin) && isDefined(optional_spawnangles)) {
    spawnorigin = optional_spawnorigin;
    spawnangles = optional_spawnangles;
    self.lastspawnpoint = spawnStruct();
    self.lastspawnpoint.origin = spawnorigin;
    self.lastspawnpoint.angles = spawnangles;
  } else {
    spawnpoint = self[[level.getspawnpoint]]();
    spawnorigin = spawnpoint.origin;
    spawnangles = spawnpoint.angles;
    self.lastspawnpoint = spawnpoint;
  }

  agent_utility::activateagent();
  self.lastspawntime = gettime();
  self.spawntime = gettime();
  phys_trace_start = spawnorigin + (0, 0, 25);
  phys_trace_end = spawnorigin;
  newspawnorigin = playerphysicstrace(phys_trace_start, phys_trace_end);

  if(distancesquared(newspawnorigin, phys_trace_start) > 1) {
    spawnorigin = newspawnorigin;
  }

  assertmsg("<dev string:xaa>");
  namespace_c54aa8935cdfac9f::bot_set_personality("default");

  if(isDefined(difficulty)) {
    namespace_c54aa8935cdfac9f::bot_set_difficulty(difficulty);
  }

  initplayerclass();
  agent_common::set_agent_health(100);

  if(respawn_on_death) {
    self.respawn_on_death = 1;
  }

  if(isDefined(optional_owner)) {
    agent_utility::set_agent_team(optional_owner.team, optional_owner);
  }

  if(isDefined(self.owner)) {
    thread destroyonownerdisconnect(self.owner);
  }

  self enableanimstate(0);
  self takeallweapons();
  self[[level.onspawnplayer]](0);

  if(!disableloadout) {
    class::giveloadout(self.team, self.class, 1);
  }

  thread bots::bot_think_watch_enemy(1);
  thread bots::bot_think_crate();
  thread namespace_e66958b802aa4fc3::function_ca3149966da05d3d();
  self thread[[agent_utility::agentfunc("think")]]();

  if(!self.hasdied) {
    namespace_e4660467b9c59405::addtoparticipantsarray();
  }

  self.hasdied = 0;

  if(!var_177480d46d82f6f) {
    thread weapons::onplayerspawned();
  }

  if(!disablehealthregen) {
    thread playerhealth::manageplayerregen();
  }

  if(!disablebattlechatter) {
    thread battlechatter_mp::onplayerspawned();
  }

  level notify(#"hash_9d131336aa866afd", self);
  level notify(#"hash_84607bf4c2aa7767", self);
  self notify(#"spawned_player");
  callback::callback(#"player_spawned");
}

function destroyonownerdisconnect(owner) {
  self endon(#"death");
  childthread watchownerstatus("disconnect", owner);
  childthread watchownerstatus("joined_team", owner);
  childthread watchownerstatus("joined_spectators", owner);
}

function watchownerstatus(notifymsg, owner) {
  owner waittill(notifymsg);
  self notify(#"hash_f0c97949b80e9b87");

  if(hostmigration::waittillhostmigrationdone()) {
    wait 0.05;
  }

  self suicide();
}

function agent_damage_finished(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_6e998899533df3cf) {
  if(isalive(self)) {
    if(isDefined(einflictor) || isDefined(eattacker)) {
      if(!isDefined(einflictor)) {
        einflictor = eattacker;
      }

      if(isDefined(self.allowvehicledamage) && !self.allowvehicledamage) {
        if(einflictor.classname == "script_vehicle") {
          return 0;
        }
      }

      if(einflictor.classname == "auto_turret") {
        eattacker = einflictor;
      }
    }

    assert(self.isactive);
    idamage = int(clamp(idamage, -2.68435e+08, 2.68435e+08));
    self finishagentdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, 0, modelindex, partname, var_6e998899533df3cf);

    if(!isalive(self) && level.var_36cf9f43f205635c && isPlayer(eattacker)) {
      eattacker thread events::function_bba84859d9ef63c0(self, smeansofdeath);
    }

    return 1;
  }
}

function on_agent_generic_damaged(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_6e998899533df3cf) {
  var_cf8e9b1ae515338 = isDefined(eattacker) && isDefined(self.owner) && self.owner == eattacker;
  var_7111d00ec3ec7af5 = damage::attackerishittingteam(self.owner, eattacker) || var_cf8e9b1ae515338;

  if(!(var_cf8e9b1ae515338 && self.agent_type == "playerProxy")) {
    if(level.teambased && var_7111d00ec3ec7af5 && !level.friendlyfire) {
      return 0;
    }

    if(!level.teambased && var_cf8e9b1ae515338) {
      return 0;
    }
  }

  if(isDefined(einflictor) && smeansofdeath == "MOD_CRUSH" && einflictor.classname == "script_vehicle") {
    return 0;
  }

  if(!isDefined(self) || !player::isreallyalive()) {
    return 0;
  }

  if(isDefined(eattacker) && eattacker.classname == "script_origin" && eattacker.type == "soft_landing") {
    return 0;
  }

  if(sweapon == "killstreak_emp_mp") {
    return 0;
  }

  if(issubstr(sweapon, "throwingknife") && smeansofdeath == "MOD_IMPACT") {
    idamage = self.health + 1;
  }

  if(isDefined(einflictor) && einflictor.stuckenemyentity == self) {
    idamage = self.health + 1;
  }

  if(idamage <= 0) {
    return 0;
  }

  if(isDefined(eattacker) && eattacker != self && idamage > 0 && shitloc != "shield") {
    if(idflags & 16) {
      typehit = "stun";
    } else {
      typehit = "standard";
    }

    eattacker damagefeedback::updatedamagefeedback(typehit, idamage >= self.health);
  }

  if(isDefined(level.modifyplayerdamage)) {
    idamage = [[level.modifyplayerdamage]](einflictor, self, eattacker, idamage, smeansofdeath, sweapon, vpoint, vdir, shitloc);
  }

  return self[[agent_utility::agentfunc("on_damaged_finished")]](einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, var_6e998899533df3cf);
}

function on_agent_player_damaged(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon) {
  var_cf8e9b1ae515338 = isDefined(eattacker) && isDefined(self.owner) && self.owner == eattacker;

  if(!level.teambased && var_cf8e9b1ae515338) {
    return 0;
  }

  objweapon = utility::function_64003742d8f5c781(sweapon);

  if(isDefined(level.weaponmapfunc)) {
    [[level.weaponmapfunc]](objweapon, einflictor);
  }

  damage::callback_playerdamage(einflictor, eattacker, idamage, idflags, smeansofdeath, objweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname);
}

function function_bb4f627face4efb2(eattacker, var_5bf42dcb704ef501, var_5c1822850207de16) {
  damage::function_4aaeed9fade1dcd(eattacker, var_5bf42dcb704ef501, var_5c1822850207de16);
  infopackage = agent_utils::function_d77442145c568a4e(var_5bf42dcb704ef501);
  infopackage callback::callback(#"hash_c9f2f4a513dda6fd");
}

function on_agent_player_killed(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vdir, shitloc, timeoffset, deathanimduration) {
  on_humanoid_agent_killed_common(einflictor, eattacker, idamage, smeansofdeath, sweapon, vdir, shitloc, timeoffset, deathanimduration, 1);

  if(isPlayer(eattacker) && !self.var_f15c9942cad3b3ac && eattacker != self.owner) {
    damage::onkillstreakkilled("squad_mate", eattacker, sweapon, smeansofdeath, idamage, "destroyed_squad_mate");
  }

  thread utility::callsharedfunc(#"specialty_scavenger", #"dropscavengerfordeath", eattacker);

  if(self.isactive) {
    self.hasdied = 1;

    if(game_utility_mp::getgametypenumlives() != 1 && self.respawn_on_death) {
      self thread[[agent_utility::agentfunc("spawn")]]();
      return;
    }

    agent_utility::deactivateagent();
  }
}

function on_humanoid_agent_killed_common(einflictor, eattacker, idamage, smeansofdeath, sweapon, vdir, shitloc, timeoffset, deathanimduration, dropweapons) {
  if(self.hasriotshieldequipped) {
    damage::launchshield(idamage, smeansofdeath);

    if(!dropweapons) {
      item = self dropitem(self getcurrentweapon());

      if(isDefined(item)) {
        item thread weapons::deletepickupafterawhile();
        item.owner = self;
        item.ownersattacker = eattacker;
        item makeunusable();
      }
    }
  }

  if(dropweapons) {
    self[[level.weapondropfunction]](eattacker, smeansofdeath, undefined, idamage);
  }

  riotshield::riotshield_clear();

  if(isDefined(self.nocorpse)) {
    return;
  }

  self.body = self cloneagent(deathanimduration, 0, 1, 0, eattacker);
  self.body.targetname = "agent_corpse";
  self.body.aicategory = self.aicategory;

  if(mtx_weapon::function_31632334e41cf319(eattacker, sweapon, smeansofdeath, shitloc, einflictor)) {
    return;
  }

  if(self.helmetdamaged) {
    self.body setscriptablepartstate("helmet", "damaged");
  } else if(self.helmetbroken) {
    self.body setscriptablepartstate("helmet", "off");
  }

  thread damage::_startragdoll(self.body, smeansofdeath, einflictor);
}

function initplayerclass() {
  if(isDefined(self.class_override)) {
    self.class = self.class_override;
    return;
  }

  if(bots_loadout::function_869a511557a60ad4()) {
    self.class = "callback";
    return;
  }

  self.class = "class1";
}