/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43ab82a549bad267.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\utility;
#using scripts\mp\ent_manager;

#namespace bombardment_smoke;

function autoexec main() {
  utility::flag_init("bombardment_smoke_initialized");
  killstreak_shared::registerkillstreakinitfunction(getxhash("bombardment_smoke"), &init);
}

function init() {
  namespace_9d8e359c3b1041e5::registerkillstreaksharedfunc("bombardment_smoke", &function_60b2c0080907385d);
  bundle = level.streakglobals.streakbundles["bombardment_smoke"];
  utility::flag_set("bombardment_smoke_initialized");
  thread function_ca7642ac3cd22d57(bundle);
}

function function_ca7642ac3cd22d57(bundle) {
  level endon(#"game_ended");

  while(!utility::flag_exist("bombardment_common_initialized") || !utility::flag("bombardment_common_initialized")) {
    waitframe();
  }

  utility::callsharedfunc(#"hash_991025bf19406b8a", #"register", "bombardment_smoke", bundle.bcdata, &function_9e17699244861696, &function_cb413cc7d1b83efb);
}

function function_9e17699244861696(streakinfo, var_ff2c40cf5f0d3cc8, var_d0b84b2215b34610, var_2bfd178bc84d73d7, var_e563c7b55d6eb727, var_56aff40dfda39956) {
  bcdata = streakinfo.bundle.bcdata;
  var_eecf95ece1804abb = bcdata.var_194854519aefd830;
  var_3013d5773ca1f3c0 = var_56aff40dfda39956;
  playerangles = streakinfo.var_37a67976b515ddf;
  linelength = 2 * var_d0b84b2215b34610;
  var_686e02f81a17fa5d = linelength / var_eecf95ece1804abb;
  var_72de4512767467f6 = var_686e02f81a17fa5d / 4;
  t = 1 / (var_eecf95ece1804abb - 1) * var_3013d5773ca1f3c0;

  if(!getdvarint(@ "hash_7f32924c20b023ec", 0)) {
    x1 = var_ff2c40cf5f0d3cc8[0];
    y1 = var_ff2c40cf5f0d3cc8[1];
    forward = anglesToForward(playerangles);
    v2 = (x1, y1, var_ff2c40cf5f0d3cc8[2]) + var_d0b84b2215b34610 * forward;
    x2 = v2[0];
    y2 = v2[1];
    finalpoint = ((1 - t) * (x1, y1, 0)[0] + t * (x2, y2, 0)[0], (1 - t) * (x1, y1, 0)[1] + t * (x2, y2, 0)[1], 0);
    a3 = playerangles[1] + 90 * (var_3013d5773ca1f3c0 % 2 == 0 ? -1 : 1);
    var_9398d532947915b7 = var_72de4512767467f6;
  } else {
    a1 = -90 + playerangles[1];
    x1 = var_ff2c40cf5f0d3cc8[0] + var_d0b84b2215b34610 * cos(a1);
    y1 = var_ff2c40cf5f0d3cc8[1] + var_d0b84b2215b34610 * sin(a1);
    a2 = 90 + playerangles[1];
    x2 = var_ff2c40cf5f0d3cc8[0] + var_d0b84b2215b34610 * cos(a2);
    y2 = var_ff2c40cf5f0d3cc8[1] + var_d0b84b2215b34610 * sin(a2);
    finalpoint = ((1 - t) * (x1, y1, 0)[0] + t * (x2, y2, 0)[0], (1 - t) * (x1, y1, 0)[1] + t * (x2, y2, 0)[1], 0);
    a3 = playerangles[1];
    var_9398d532947915b7 = var_3013d5773ca1f3c0 % 2 == 0 ? -1 * var_72de4512767467f6 : var_72de4512767467f6;
  }

  var_e84dba253d793a53 = finalpoint[0] + var_9398d532947915b7 * cos(a3);
  var_3d5e4ab844dccc6e = finalpoint[1] + var_9398d532947915b7 * sin(a3);
  return (var_e84dba253d793a53, var_3d5e4ab844dccc6e, var_ff2c40cf5f0d3cc8[2]);
}

function function_cb413cc7d1b83efb(pos, streakinfo, missile) {
  thread spawnsmoke(pos, streakinfo);
}

function spawnsmoke(pos, streakinfo) {
  level endon(#"game_ended");
  bundle = level.streakglobals.streakbundles["bombardment_smoke"];
  var_43f793739fd275a8 = spawnscriptable(bundle.var_467fc15f214d4af9 ?? "wz_bombardment_smoke", pos);
  trigger = spawntrigger(pos, streakinfo);
  duration = bundle.var_3afb65845fc8ae3e;
  var_4e9283b0a7d994aa = utility::callsharedfunc(#"hash_d17d31abbd59d905", #"register", trigger, trigger.origin, trigger.radius, trigger.height, duration * 1000);
  wait duration;
  var_43f793739fd275a8 freescriptable();
  var_43f793739fd275a8 notify(#"death");
  utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_8f0ee43079ae77e3", var_4e9283b0a7d994aa);
}

function spawntrigger(pos, streakinfo) {
  bundle = streakinfo.bundle;
  radius = streakinfo.bundle.var_35568154ed5601b0;
  height = 100;
  duration = bundle.var_3afb65845fc8ae3e;
  trigger = spawn("trigger_radius", pos, 0, radius, height);
  trigger.smokebundle = bundle;
  trigger.height = height;
  trigger.radius = radius;
  trigger.duration = duration;
  trigger ent_manager::registerspawn(1, &sweepsmoke);
  trigger thread function_1346a2db00e12bc5();
  trigger thread function_48e766055a63fe7d();
  trigger endon(#"death");
  trigger.owner = self;
  trigger.team = self.team;

  if(getdvarint(@ "hash_bb931cd5c94cc5ad", 0)) {
    thread function_6c07e8d852573aa1(trigger, streakinfo.bundle.var_3afb65845fc8ae3e);
  }

  trigger thread function_79d0b426941eb5cc(duration);
  return trigger;
}

function private function_6c07e8d852573aa1(trigger, duration) {
  trigger endon(#"death");
  radius = trigger.radius;
  height = trigger.height;
  durationms = duration * 1000;
  elapsedtime = 0;
  var_fcc09246ffb62bb7 = getframeduration();

  while(elapsedtime < durationms) {
    cylinder(trigger.origin, trigger.origin + (0, 0, height), radius);
    waitframe();
    elapsedtime += var_fcc09246ffb62bb7;
  }
}

function private function_1346a2db00e12bc5() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(!player) {
      continue;
    }

    if(self.playersintrigger[player getentitynumber()]) {
      continue;
    }

    if(isPlayer(player)) {
      self.playersintrigger[player getentitynumber()] = player;
      player thread function_2f8f4035dbef1137(self);
    }
  }
}

function private function_48e766055a63fe7d() {
  self endon(#"death");

  while(true) {
    foreach(id, player in self.playersintrigger) {
      if(!player) {
        self.playersintrigger[id] = undefined;
        continue;
      }

      if(!player isreallyalive()) {
        continue;
      }

      if(player istouching(self)) {
        continue;
      }

      self.playersintrigger[player getentitynumber()] = undefined;
      player function_a80b8d8fca3bcb57(self);
    }

    waitframe();
  }
}

function function_2f8f4035dbef1137(trigger) {
  entnum = trigger getentitynumber();

  if(!isDefined(self.var_f7d4c6d621ac90af)) {
    self.var_f7d4c6d621ac90af = [];
  }

  self.var_f7d4c6d621ac90af[entnum] = trigger;

  if(!isDefined(self.var_a81548e57f6802f0)) {
    self.var_a81548e57f6802f0 = [];
  }

  if(isagent(self)) {
    self.var_616dfb87dac698a6 = 1;
  }

  if(self.var_a81548e57f6802f0.size == 0) {
    foreach(perk in ["specialty_blindeye", "specialty_snapshot_counter_smoke"]) {
      utility::callsharedfunc(#"perk", #"giveperk", perk);
      self.var_a81548e57f6802f0[self.var_a81548e57f6802f0.size] = perk;
    }
  }

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    callback::callback(#"hash_68c2b2b3fda7e07f", {
      #bundle: trigger.smokegrenadebundle, #trigger: trigger, #player: self
    });
  } else if(trigger.smokegrenadebundle.var_9e40ef6aa8652378) {
    utility::callsharedfunc(#"molotov", #"hash_4083464def81198e", 1);
    utility::callsharedfunc(#"napalm_strike", #"hash_50a3e263ce95377", 0.1, 1);
  }

  return entnum;
}

function function_a80b8d8fca3bcb57(trigger) {
  if(self.var_f7d4c6d621ac90af) {
    self.var_f7d4c6d621ac90af[trigger getentitynumber()] = undefined;
  }

  var_db1fe4d80ea397e6 = self.var_f7d4c6d621ac90af && self.var_f7d4c6d621ac90af.size > 0;

  if(isagent(self)) {
    self.var_616dfb87dac698a6 = var_db1fe4d80ea397e6;
  }

  if(!var_db1fe4d80ea397e6 && self.var_a81548e57f6802f0.size > 0) {
    foreach(perk in ["specialty_blindeye", "specialty_snapshot_counter_smoke"]) {
      utility::callsharedfunc(#"perk", #"removeperk", perk);
    }

    self.var_a81548e57f6802f0 = undefined;
  }

  callback::callback(#"hash_94c378f17366e439", {
    #trigger: trigger, #player: self
  });
}

function isreallyalive() {
  return utility::issharedfuncdefined(#"player", #"isreallyalive") ? utility::callsharedfunc(#"player", #"isreallyalive") : isalive(self);
}

function private function_2a04d0def1953772() {
  foreach(player in self.playersintrigger) {
    if(!player) {
      continue;
    }

    self.playersintrigger[player getentitynumber()] = undefined;
    player function_a80b8d8fca3bcb57(self);
  }

  ent_manager::deregisterspawn();

  if(self) {
    if(self.owner.var_76859c7605be8ce0) {
      self.owner.var_76859c7605be8ce0 = arrayremove(self.owner.var_76859c7605be8ce0, self);
    }

    self delete();
  }

  if(level.var_9f723c1b2e8c3484 && isarray(level.var_9f723c1b2e8c3484)) {
    level.var_9f723c1b2e8c3484 = function_5713d46873b29625(level.var_9f723c1b2e8c3484);
  }
}

function private function_79d0b426941eb5cc(delaytime, var_7bf155b448f3de04) {
  self endon(#"death");

  if(self.owner) {
    self.owner utility::waittill_notify_or_timeout("disconnect", delaytime);
  } else {
    wait delaytime;
  }

  if(var_7bf155b448f3de04) {
    self notify(var_7bf155b448f3de04);
  }

  thread function_2a04d0def1953772();
}

function private sweepsmoke() {
  thread function_2a04d0def1953772();
}

function function_80571fd11fc278e4() {
  streakinfo = namespace_9d8e359c3b1041e5::createstreakinfosharedfunc("bombardment_smoke", self);
  return function_60b2c0080907385d(streakinfo);
}

function function_60b2c0080907385d(streakinfo) {
  return utility::callsharedfunc(#"hash_991025bf19406b8a", #"use", streakinfo);
}