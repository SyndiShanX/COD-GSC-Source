/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\equipment\spycam.gsc
*******************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\agents\agent_utility;
#using scripts\mp\battlechatter_mp;
#using scripts\mp\challenges;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\utility\equipment_utility;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;
#using scripts\mp\utility\weapon;
#using scripts\mp\weapons;

#namespace spycam;

function autoexec main() {
  level._effect["vfx_spycam_flash"] = loadfxasset("vfx_t10_core_equip_spy_camera_flash");
  level callback::add(#"hash_87cda323aeaa1d00", &function_a381ba440a9bbc42);
  callback::add(#"hash_244314ef9125e636", &onplayerdeath);
  weapons::registerusedcallback("spycam", &spycam_use);
  utility::flag_wait("equipment_initialized");
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #equipref: "equip_spycam"});
}

function function_a381ba440a9bbc42(params) {
  if(params.objweapon.basename == "t10_spycam") {
    thread function_d6ee5b0cd0d6f4b0();
  }
}

function function_d6ee5b0cd0d6f4b0() {
  self notify(#"hash_ab5892995d19bb65");
  self endon(#"hash_ab5892995d19bb65");

  while(true) {
    results = utility::waittill_any_ents_return_params(level, "game_ended", self, "death", self, "disconnect", self, "offhand_ads_on");

    if(results["message"] != "offhand_ads_on") {
      val::set("spycam", "killstreaks", 1);
      killstreak_shared::function_b3302c4317df36c6();
      break;
    }

    if(results[0].basename != "t10_spycam") {
      continue;
    }

    val::set("spycam", "killstreaks", 0);
    killstreak_shared::function_a402a9f43d6f7512("spycam_shared");
    results = utility::waittill_any_ents_return_params(level, "game_ended", self, "death", self, "disconnect", self, "offhand_ads_off");

    if(results["message"] != "offhand_ads_off") {
      val::set("spycam", "killstreaks", 1);
      killstreak_shared::function_b3302c4317df36c6();
      break;
    }

    if(results[0].basename != "t10_spycam") {
      continue;
    }

    val::set("spycam", "killstreaks", 1);
    killstreak_shared::function_b3302c4317df36c6();
    break;
  }
}

function spycam_use(spycam) {
  ref = equipment_mp::function_fdc4a655fbde0dec(spycam.weapon_name);
  spycam.tableinfo = weapon::getequipmenttableinfo(ref);

  if(!isDefined(spycam.tableinfo.bundle)) {
    assertmsg("<dev string:x24>");
  }

  spycam.owner thread function_a009d21f93497f9e(spycam);
}

function spycam_destroy() {
  thread spycam_delete(0.05);
}

function spycam_delete(deletiondelay) {
  self notify(#"death");
  wait deletiondelay;

  if(isDefined(self)) {
    self delete();
  }
}

function function_a009d21f93497f9e(spycam) {
  self endon(#"death");
  self endon(#"disconnect");
  var_d856775470359410 = self function_375e0d1f1562c608();
  maxdist = spycam.tableinfo.bundle.var_b648e3e449ddab67 ?? 2000;
  maxtargets = spycam.tableinfo.bundle.var_9a52d78cbec1e48b ?? 5;
  markradius = spycam.tableinfo.bundle.spycam_radius ?? 250;
  markfov = self function_35100ddf92a0ae02();
  var_d4efbcc6b2d1cf28 = 83986;
  contents = physics_createcontents(["physicscontents_itemclip", "physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_item", "physicscontents_vehicle", "physicscontents_ainosight"]);
  ents = self function_906f4c75be23ff6c(maxdist, markfov, var_d4efbcc6b2d1cf28, 0, contents);
  var_6511a540416498df = level.sharedfuncs[#"perceptive"][#"incrementcount"];
  targets = [];
  var_39806e7c778189c0 = 0;

  foreach(ent in ents) {
    if(!isDefined(ent)) {
      continue;
    }

    if(ent === self || ent === spycam || ent.owner === self) {
      continue;
    }

    if(isDefined(ent.spycamdebuff)) {
      continue;
    }

    isplayertarget = 0;
    marktarget = 0;

    if(isagent(ent) || isPlayer(ent)) {
      if(ent hasperk("specialty_noscopeoutline")) {
        continue;
      }

      marktarget = 1;
      isplayertarget = 1;
      var_39806e7c778189c0 = 1;

      if(isDefined(var_6511a540416498df)) {
        ent[[var_6511a540416498df]](spycam.entnum ?? utility::get_entity_number(spycam));
      }
    } else if(isDefined(ent.streakname)) {
      marktarget = 1;
    } else {
      if(!isDefined(ent.weapon_name)) {
        continue;
      }

      equipmenttype = weapon::getweapontype(ent.weapon_name);

      if(isDefined(equipmenttype)) {
        switch (equipmenttype) {
          case #"hash_339227cb650975db":
            bundle = equipment_mp::getequipmentbundlefromweaponname(ent.weapon_name);

            if(!bundle.var_b0fbb7a8dab17ef7) {
              marktarget = 1;
            }

            break;
          case #"hash_850999d7864fa3b4":
            bundle = equipment_mp::getequipmentbundlefromweaponname(ent.weapon_name);

            if(!bundle.var_b0fbb7a8dab17ef7) {
              marktarget = 1;
            }

            break;
          case #"hash_e534fd8ec73eafb4":
            bundle = supers::function_5ffd3dfa9cc1e8de(supers_mp::getsuperrefforsuperweapon(ent.weapon_name));

            if(!bundle.var_b0fbb7a8dab17ef7) {
              marktarget = 1;
            }

            break;
          default:
            break;
        }
      }
    }

    if(marktarget) {
      if(level.teambased) {
        if(self.team == ent.team) {
          continue;
        }
      }

      isvisible = spycam spycam_canseetarget(ent, var_d856775470359410, contents);
      isinreticle = function_540ab5d90c03c87a(ent, markfov, markradius);

      if(isvisible && isinreticle) {
        targetstruct = spawnStruct();
        targetstruct.ent = ent;
        targetstruct.isplayertarget = isplayertarget;
        playertoenemy = ent.origin - self getEye();
        targetstruct.dist = abs(vectordot(anglestoright(self getplayerangles()), playertoenemy));

        if(targets.size < maxtargets) {
          targets[targets.size] = targetstruct;
          continue;
        }

        maxdistance = targetstruct.dist;
        maxdistanceindex = 0;
        marktarget = 0;

        for(i = 0; i < targets.size; i++) {
          if(targets[i].dist > maxdistance) {
            maxdistance = targets[i].dist;
            maxdistanceindex = i;
            marktarget = 1;
          }
        }

        if(marktarget) {
          targets[maxdistanceindex] = targetstruct;
        }
      }
    }
  }

  if(targets.size == 0) {
    self playlocalsound(spycam.tableinfo.bundle.var_7b2843cc8ca431c9 ?? "eqp_spycam_nomark", undefined, undefined, 1);
    hud_message::showerrormessage(%"mp/no_valid_targets");
  } else {
    playFXOnTag(utility::getfx("vfx_spycam_flash"), spycam, "tag_fx");
    self playlocalsound("eqp_spycam_marked", undefined, undefined, 1);
    spycam function_3a4846014eb6a209(targets);

    if(!spycam.tableinfo.bundle.var_d36732d38484e182) {
      ref = spycam.tableinfo.ref;
      currentammo = equipment_mp::getequipmentammo(ref);
      equipment_mp::setequipmentammo(ref, currentammo - 1);
    }

    if(var_39806e7c778189c0) {
      level thread battlechatter_mp::trysaylocalsound(self, spycam.tableinfo.bundle.var_bed164ed1d9c68a6);
    }
  }

  spycam spycam_destroy();
}

function private function_3a4846014eb6a209(targets) {
  var_82d87e958df746c0 = self.tableinfo.bundle.var_b1e6a33329dee0e9 ?? 5;
  outlineduration = self.tableinfo.bundle.var_3a194872ce1dd019 ?? 5;
  var_852df4c54bcc0efa = self.tableinfo.bundle.var_3dcd7ee433d9ea34 ?? 5;
  warningsound = self.tableinfo.bundle.var_e3ebef0e353f448b ?? #"eqp_spycam_marked";
  outlineasset = self.tableinfo.bundle.var_163cce697ff78a56 ?? "spycam";
  var_232456e818f9142d = self.tableinfo.bundle.var_e123d291bd943f71;
  var_c2fcbd1ef18eb7e8 = self.tableinfo.bundle.var_2e5653856d07d0f4;
  var_7ac4550afe2c353 = level.sharedfuncs[#"perceptive"][#"decrementcount"];

  foreach(target in targets) {
    target.ent.spycamdebuff = 1;

    if(level.teambased) {
      target.outlineid = outline::outlineenableforteam(target.ent, self.team, outlineasset, "equipment_lesser");
    } else {
      target.outlineid = outline::outlineenableforplayer(target.ent, self.owner, outlineasset, "equipment_lesser");
    }

    if(target.isplayertarget) {
      if(var_232456e818f9142d) {
        self.owner thread points::doscoreevent(var_232456e818f9142d, self.weapon_object);
      }

      target.ent thread function_59eb180bf9b3693e(var_82d87e958df746c0, self.owner, self.weapon_object);
      target.ent thread function_1464b9d4dd89d753(var_852df4c54bcc0efa);
      target.ent playlocalsound(warningsound, undefined, undefined, 1);
      target.ent.var_7d3f6f02c5ac5df9[self.owner.team] = gettime() + outlineduration * 1000;
      self.owner function_1c61beac19953e27(target.ent);
      thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
        #victim: target.ent, #attacker: self.owner, #grenade: self
      });
    } else {
      if(var_c2fcbd1ef18eb7e8) {
        self.owner thread points::doscoreevent(var_c2fcbd1ef18eb7e8, self.weapon_object);
      }

      target.ent thread function_322963d601ec33f3(var_82d87e958df746c0, self.owner);
    }

    target.ent notify(#"hash_da55c34320981525", self.owner);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self.owner))) {
      if(isDefined(self.owner.leaderboarddata["spycamMarks"])) {
        self.owner.leaderboarddata["spycamMarks"] = self.owner.leaderboarddata["spycamMarks"] + 1;
      }

      if(isDefined(level.leaderboardfunc["spycamMarks"])) {
        [[level.leaderboardfunc["spycamMarks"]]](self.owner, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x3f>");

      if(isDefined(self.owner.pers["spycamMarks"])) {
        self.owner.pers["spycamMarks"] = self.owner.pers["spycamMarks"] + 1;
      }
    }

    target.ent thread function_db6df036d59a2848(var_82d87e958df746c0, var_7ac4550afe2c353, target.isplayertarget, self.owner, self);
  }

  challenges::function_3d7a169dbae062fb("equip_spycam", self.owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"), targets.size);
  thread function_8ccefa9d98c2cee0(outlineduration, targets);
}

function function_8ccefa9d98c2cee0(outlineduration, targets) {
  owner = self.owner;
  owner.var_ac5db97304e5c267 = 1;
  wait outlineduration;

  foreach(target in targets) {
    if(isDefined(target.ent)) {
      outline::outlinedisable(target.outlineid, target.ent);
    }
  }

  if(isDefined(owner)) {
    owner.var_ac5db97304e5c267 = 0;
  }
}

function private function_db6df036d59a2848(var_82d87e958df746c0, var_7ac4550afe2c353, isplayertarget, owner, spycam) {
  self endon(#"disconnect");
  result = utility::waittill_notify_or_timeout_return("spycam_debuff_killed", var_82d87e958df746c0);

  if(result == "timeout") {
    if(isDefined(owner)) {
      owner function_c97471ab3263d759(self);
    }

    if(!isbrgamemode() || !player::isinlaststand(self)) {
      self notify(#"hash_d9db67dd4cc1069d");
    }

    if(isplayertarget && isDefined(var_7ac4550afe2c353) && isDefined(spycam)) {
      self[[var_7ac4550afe2c353]](spycam.entnum ?? utility::get_entity_number(spycam));
    }
  }

  self.spycamdebuff = undefined;
}

function function_1464b9d4dd89d753(var_852df4c54bcc0efa) {
  self endon(#"disconnect");

  if(self.spycamdebuff == 1) {
    self function_e14fdd5017e6463f(var_852df4c54bcc0efa);
  }

  result = utility::waittill_notify_or_timeout_return("spycam_debuff_killed", var_852df4c54bcc0efa);

  if(result == "timeout") {
    self notify(#"spycam_enemy_ping_expired");
  }

  self.spycamdebuff = undefined;
}

function function_59eb180bf9b3693e(duration, owner, var_8d27dcedd6cd5de8) {
  self endon(#"disconnect");
  self endon(#"hash_d9db67dd4cc1069d");

  if(isbrgamemode()) {
    self endon(#"laststand_revived");
  }

  thread function_b916058b725ab191(owner);
  victim = self;
  victim.var_2ab6cdec1b1462c9 = var_8d27dcedd6cd5de8;
  self waittill(#"death", attacker);

  if(player_utility::playersareenemies(attacker, victim)) {
    if(attacker == owner) {
      attacker thread gamelogic_mp::threadedsetweaponstatbyname(var_8d27dcedd6cd5de8, 1, "debuff_kills");
    } else {
      owner thread points::doscoreevent(#"spycam_target_eliminated", var_8d27dcedd6cd5de8);
      owner thread gamelogic_mp::threadedsetweaponstatbyname(var_8d27dcedd6cd5de8, 1, "debuff_assists");
    }
  }

  self notify(#"spycam_debuff_killed");
}

function function_b916058b725ab191(owner) {
  self endon(#"disconnect");
  hud_message::showerrormessage(%"hash_11a2e6520a1e3d23");

  if(utility::callsharedfunc(#"jamming_system", #"hash_f3a152be2dbc14b9")) {
    return;
  }

  minimapicon = equipment_utility::function_43352e2ff32f9a9c("equip_spycam") ?? "ui_icon_minimap_alarm";
  objectid = objidpoolmanager::requestobjectiveid(1);
  objidpoolmanager::objective_add_objective(objectid, "current", self.origin, minimapicon);
  objidpoolmanager::objective_mask_showtoplayerteam(objectid, owner);
  objective_setminimapiconsize(objectid, "icon_small");
  objective_setbackground(objectid, 1);
  objective_settint(objectid, 255, 100, 100);
  function_ac9886e0e2860e18(objectid, 20000, 15000);
  objective_setplayintro(objectid, 0);
  utility::waittill_any("spycam_debuff_killed", "spycam_enemy_ping_expired");
  objective_state(objectid, "invisible");
  objective_delete(objectid);
}

function function_322963d601ec33f3(duration, owner) {
  self endon(#"disconnect");
  self endon(#"hash_d9db67dd4cc1069d");
  self waittill(#"hash_59d20f63d8740ef8", attacker);

  if(isDefined(attacker) && attacker.team == owner.team) {
    owner thread points::doscoreevent(#"hash_f0b95bafe4e2d9f0");
  }

  self notify(#"spycam_debuff_killed");
}

function spycam_canseetarget(target, var_d856775470359410, contents) {
  if(!isDefined(target)) {
    return false;
  }

  playerhead = self.owner utility::function_f02ebab438642e16();
  defaultorigin = target.origin;
  tracepoints = [defaultorigin];

  if(isPlayer(target)) {
    headpos = (0, 0, 0);

    if(player::isreallyalive(target)) {
      headpos = target utility::function_f02ebab438642e16();
    }

    centerpos = (0, 0, 0);

    if(player::isreallyalive(target)) {
      centerpos = target utility::function_68061c3d21a6d57a();
    }

    tracepoints = [headpos, centerpos, defaultorigin];
  } else if(isagent(target)) {
    tracepoints = [defaultorigin + (0, 0, 1)];
  }

  ignorelist = [self, self.owner, target];

  if(isDefined(target.colmodel)) {
    ignorelist[ignorelist.size] = target.colmodel;
  }

  for(i = 0; i < tracepoints.size; i++) {
    if(!trace::ray_trace_passed(playerhead, tracepoints[i], ignorelist, contents)) {
      return false;
    }

    if(!var_d856775470359410 && outline::outlineoccluded(playerhead, tracepoints[i])) {
      return false;
    }

    return true;
  }

  return false;
}

function function_540ab5d90c03c87a(scantarget, scanfov, var_aa7184ffa413de37) {
  if(!isDefined(scantarget)) {
    return false;
  }

  targetorigin = scantarget.origin;
  scanpoints = [targetorigin];

  if(isPlayer(scantarget)) {
    headpos = scantarget utility::function_f02ebab438642e16();
    centerpos = scantarget utility::function_68061c3d21a6d57a();
    scanpoints = [targetorigin, headpos, centerpos];
  } else if(isagent(scantarget)) {
    centerpos = scantarget agent_utility::function_305eb563bc53733d();
    headpos = scantarget agent_utility::function_fa6ba9e10b560337();
    scanpoints = [targetorigin + (0, 0, 1), centerpos, headpos];
  }

  foreach(point in scanpoints) {
    if(self worldpointinreticle_circle(point, scanfov, var_aa7184ffa413de37)) {
      return true;
    }
  }

  return false;
}

function private function_1c61beac19953e27(targetplayer) {
  if(!isDefined(self.var_d574e0265e4e6d8b[targetplayer.guid])) {
    self.var_d574e0265e4e6d8b[targetplayer.guid] = [];
  }

  self.var_d574e0265e4e6d8b[targetplayer.guid][self.var_d574e0265e4e6d8b[targetplayer.guid].size] = targetplayer.guid;
}

function private function_c97471ab3263d759(targetplayer) {
  if(!isplayerdebuffed(targetplayer)) {
    return;
  }

  self.var_d574e0265e4e6d8b[targetplayer.guid][0] = undefined;
  function_cdc669dbc8ea2101(self.var_d574e0265e4e6d8b[targetplayer.guid]);

  if(!isplayerdebuffed(targetplayer)) {
    self.var_d574e0265e4e6d8b[targetplayer.guid] = undefined;
  }
}

function private isplayerdebuffed(targetplayer) {
  return self.var_d574e0265e4e6d8b[targetplayer.guid].size > 0;
}

function private onplayerdeath(params) {
  attacker = params.attacker;
  victim = params.victim;
  var_2a29a3ba31cc3d43 = victim.var_2ab6cdec1b1462c9;
  victim.var_2ab6cdec1b1462c9 = undefined;

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(isDefined(var_2a29a3ba31cc3d43)) {
    victim thread gamelogic_mp::threadedsetweaponstatbyname(var_2a29a3ba31cc3d43, 1, "killed_while_debuffed_by", undefined, attacker);
  }

  if(!attacker isplayerdebuffed(victim)) {
    return;
  }

  attacker.var_7dfa8e416c7d2d06 = 1;
  attacker function_c97471ab3263d759(victim);
}