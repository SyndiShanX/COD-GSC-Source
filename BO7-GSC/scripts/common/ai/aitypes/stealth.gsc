/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\stealth.gsc
*************************************************/

#using script_260830c4068c44eb;
#using script_29adfedafc8723b8;
#using script_51b5b9b62c387798;
#using script_5a1384dc05b4b87f;
#using script_614a6922f8440723;
#using script_7540b06028fffa17;
#using scripts\asm\asm;
#using scripts\asm\asm_bb;
#using scripts\common\utility;

#namespace stealth;

function initstealthfunctions() {
  self.fnsetstealthstate = &scrsetstealthstate;
  self.fnisinstealthidle = &isidle;
  self.fnisinstealthinvestigate = &isinvestigating;
  self.fnisinstealthhunt = &ishunting;
  self.fnisinstealthcombat = &iscombating;
  self.fnisinstealthidlescriptedanim = &isidlescriptedanim;
  self.fnstealthupdatevisionforlighting = &updatevisionforlighting;
  self.fnstealthisidlecurious = &isidlecurious;
  self.fnclearstealthvolume = &clearstealthvolume;
  self.var_d52986426f8538e6 = &function_3980c8cb1378f68;
}

function isidlescriptedanim() {
  return isDefined(self.stealth) && self.stealth_bsmstate == 0 && self._blackboard.idlenodeisvalid;
}

function isidle() {
  return isDefined(self.stealth) && self.stealth_bsmstate == 0;
}

function isinvestigating() {
  return isDefined(self.stealth) && self.stealth_bsmstate == 1;
}

function ishunting() {
  return isDefined(self.stealth) && self.stealth_bsmstate == 2;
}

function iscombating() {
  return isDefined(self.stealth) && self.stealth_bsmstate == 3;
}

function stealth_initfriendly(taskid) {
  friendly::main();
  return anim.success;
}

function stealth_terminatefriendly(taskid) {
  self.stealth = undefined;
  self.stealth_enabled = 0;
}

function stealth_initneutral(taskid) {
  neutral::main();
  return anim.success;
}

function isinlight(lightvalue) {
  if(!isDefined(lightvalue)) {
    return !level.is_dark;
  }

  return lightvalue >= 0.5;
}

function updatevisionforlighting() {}

function forceflashlightplayercanseeifnecessary() {
  if(self.flashlight) {
    var_99fd02cbdd7551fa = 0.1;

    foreach(player in level.players) {
      if(isDefined(player.nvg) && player.nvg.lightmeter > var_99fd02cbdd7551fa && isDefined(player.nvg.prevlightmeter) && player.nvg.lightmeter - player.nvg.prevlightmeter > 0.01) {
        if(self aipointinfov(player.origin) && !self cansee(player)) {
          self cansee(player, 0);
        }
      }
    }
  }
}

function function_ab851521b1a6db4(taskid) {
  shouldupdatelightmeter = utility::ent_flag_exist("react_to_dynolights") && utility::ent_flag("react_to_dynolights");

  if(shouldupdatelightmeter && !isDefined(self.lightmeter)) {
    utility::update_light_meter();
    shouldupdatelightmeter = 0;
  }

  updatelightbasedflashlight(self.stealth_bsmstate, 0.5);

  if(shouldupdatelightmeter) {
    entnum = self getentitynumber();
    frametime = level.frameduration;
    assert(isDefined(frametime));

    if(gettime() / frametime % 5 == entnum % 5) {
      utility::update_light_meter();
    }
  }

  forceflashlightplayercanseeifnecessary();
  return anim.success;
}

function function_335632da6b2501b3() {
  if(!self isinscriptedstate()) {
    if(self.var_ea2c66a2a4a218b0) {
      self.gunposeoverride_internal = "gun_down";
      return;
    }

    self.gunposeoverride_internal = "ready";
  }
}

function updatelightbasedflashlight(state, var_cd4803c3e9f0630d) {
  if(self isinscriptedstate()) {
    return;
  }

  if(gettime() == self.starttime) {
    return;
  }

  lightmeter = self.lightmeter;

  if(getdvarint(@ "hash_7cbaa1208f238b77", 0)) {
    lightmeter = 0;
  }

  if(isDefined(self._blackboard.bflashlight)) {
    var_d0d064abaf2c2b53 = self._blackboard.bflashlight;
  } else {
    var_d0d064abaf2c2b53 = 0;
  }

  if(isDefined(self.flashlightoverride)) {
    self._blackboard.bflashlight = self.flashlightoverride;
  } else if(self.noflashlight) {
    self._blackboard.bflashlight = 0;
  } else if(isDefined(lightmeter)) {
    var_cfdff92731186f3c = 0.1;

    if(self._blackboard.bflashlight) {
      if(lightmeter > var_cd4803c3e9f0630d + var_cfdff92731186f3c) {
        self._blackboard.bflashlight = 0;
      }
    } else {
      self._blackboard.bflashlight = lightmeter < var_cd4803c3e9f0630d;
    }
  } else if(level.is_dark) {
    self._blackboard.bflashlight = 1;
  } else {
    self._blackboard.bflashlight = 0;
  }

  if(var_d0d064abaf2c2b53 != self._blackboard.bflashlight) {
    if(asm::asm_getdemeanor() != "patrol" && !self.asmflashlight) {
      assert(isDefined(self.fnstealthflashlighton) && isDefined(self.fnstealthflashlightoff));

      if(self._blackboard.bflashlight) {
        self[[self.fnstealthflashlighton]]();
        return;
      }

      self[[self.fnstealthflashlightoff]]();
    }
  }
}

function isidlecurious() {
  return self.stealthidlecurious;
}

function idle_init(taskid) {
  self setlongdeathblocked(1, "bt");
  event::event_escalation_clear();

  if(isDefined(self.stealth.funcs["hidden"])) {
    callbacks::stealth_call_thread("hidden");
  }

  var_2461cb001ec39abd = utility::function_d0d7f079256093cf();

  if(!var_2461cb001ec39abd && isDefined(self.target)) {
    self.goalradius = 32;

    if(isDefined(self.fnstealthgotonode)) {
      self thread[[self.fnstealthgotonode]](undefined, undefined, undefined, undefined);
    }
  }

  return anim.success;
}

function idle_terminate(taskid) {
  self notify(#"stop_going_to_node");
  self setlongdeathblocked(0, "bt");
  utility::save_last_goal();
  self.last_set_goalnode = undefined;
  self.last_set_goalent = undefined;
  self.moveplaybackrate = 1;
  return anim.success;
}

function hunt_custom_init(taskid) {
  utility::set_patrol_style("cqb");

  if(isDefined(self.stealth.funcs["hunt_custom_init"])) {
    self thread[[self.stealth.funcs["hunt_custom_init"]]]();
  }

  return anim.success;
}

function hunt_custom_update(taskid) {
  if(!self.Stealth_Hunt_IsCustom) {
    return anim.failure;
  }

  if(isDefined(self.stealth.funcs["hunt_custom_update"])) {
    bresult = self[[self.stealth.funcs["hunt_custom_update"]]]();

    if(isDefined(bresult)) {
      if(bresult) {
        return anim.running;
      } else {
        return anim.failure;
      }
    }
  }

  return anim.running;
}

function hunt_custom_terminate(taskid) {
  if(isDefined(self.stealth.funcs["hunt_custom_terminate"])) {
    self thread[[self.stealth.funcs["hunt_custom_terminate"]]]();
  }

  return anim.success;
}

function hunt_active_terminate(taskid) {
  utility::clearsmartobject(asm_bb::bb_getrequestedsmartobject());
  self clearbtgoal(3);
}

function function_8999d100efc720dd(taskid) {
  return anim.failure;
}

function function_84e29b8ca80839d1(taskid) {
  return anim.failure;
}

function function_12f39c972e03a1c2(taskid) {
  return anim.failure;
}

function function_b97abf039b71eaa2(taskid) {
  return anim.failure;
}

function function_5a04d4d7ec0b2ecf(taskid) {
  return "ReturnSuccess";
}

function function_3f6c8441336bf3a5(taskid) {
  return anim.failure;
}

function function_79e71916e536a43e(taskid) {}

function function_b054f03049b980bb() {
  self.var_fb8a7aa17ec3708 = 0;
  self.var_51c18c65e845d655 = undefined;
  self.var_167039c96910edfa = undefined;
}

function clearstealthvolume() {
  if(isDefined(level.stealth.combat_volumes[self.script_stealthgroup]) && iscombating() || isDefined(level.stealth.hunt_volumes[self.script_stealthgroup]) && ishunting()) {
    self clearbtgoal(0);
  }
}

function function_39be4d693b907f5c(event) {
  assert(isDefined(event.typeorig));

  if(isDefined(self.stealth) && self.stealth_enabled) {
    self.stealth.investigateevent = event;
    self.var_e6969704da389ed1 = event.typeorig;
    self.var_41029b06299a2523 = event.entity;
    self.var_a7971d3c7cf8dba5 = event.receiver;
    self.var_5f2e4dbdcea0a9b0 = event.type;
    self.var_243af3aae47f2694 = 0;

    if(isDefined(event.position)) {
      self.var_feefceafd0a53d2b = event.position;
    }

    if(isDefined(event.investigate_pos)) {
      self.var_5438c8fb68e8c20e = event.investigate_pos;
    }

    if(isDefined(event.look_pos)) {
      self.var_9f01a7f92637a956 = event.look_pos;
    }
  }
}

function function_3980c8cb1378f68() {
  if(!(isDefined(self.var_e6969704da389ed1) && isDefined(self.stealth.investigateevent))) {
    return;
  }

  self.stealth.investigateevent.typeorig = self.var_e6969704da389ed1;
  self.stealth.investigateevent.position = self.var_feefceafd0a53d2b;
  self.stealth.investigateevent.entity = self.var_41029b06299a2523;
  self.stealth.investigateevent.receiver = self.var_a7971d3c7cf8dba5;
  self.stealth.investigateevent.type = self.var_5f2e4dbdcea0a9b0;
  self.stealth.investigateevent.investigate_pos = self.var_5438c8fb68e8c20e;
  self.stealth.investigateevent.look_pos = self.var_9f01a7f92637a956;
  return self.stealth.investigateevent;
}

function scrsetstealthstate(statename, e) {
  if(!utility::flag("stealth_enabled") || !isDefined(self.stealth) || !self.stealth_enabled) {
    return;
  }

  if(!isalive(self)) {
    return;
  }

  self setstealthstate(statename, e);
}