/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3401cf8ba2ee045.gsc
*********************************************/

#using script_1847cd33f2e06647;
#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_73e2c42fdcce1e90;

function private autoexec __init__system__() {
  system::register(#"hash_dd386aeeac3ce585", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"barrel", #"use", &function_cdbf3b0c73b08511);
  level.ztron.var_bb74d3987301bf42 = loadfxasset("vfx_core_explo_grenadeexp_default");
  namespace_c6844df2197438db::function_4ac735395b173fe("barrel_explo_OS", "evt_ztron_hazard_redbarrel_explosion");
  namespace_c6844df2197438db::function_4ac735395b173fe("barrel_impact_OS", "evt_ztron_pickup_barrel_active_impact");
  namespace_c6844df2197438db::function_4ac735395b173fe("barrel_launch_OS", "evt_ztron_pickup_barrel_active_end");
}

function function_a84b31d195eeb3b1(owner, duration) {
  if(duration) {
    if(owner.ztron.var_2588c7465d7536b2 & 4) {
      duration = int(duration * 1.25);
    }

    duration = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration, 1);
  }

  return int(duration);
}

function function_cdbf3b0c73b08511(params) {
  owner = params.player;
  var_f75a378d34a18294 = params.scriptable.var_f75a378d34a18294 ?? 0;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  thread function_d8da23372f28695b(owner, itemdata.duration, var_f75a378d34a18294);
}

function function_e2dc036bf709683e() {
  return self.lifetime ?? 0;
}

function function_d8da23372f28695b(owner, duration, var_f75a378d34a18294 = 0, permanent = 0, var_4f41655560136ded = 0) {
  owner notify(#"kill_duplicate_shields");
  owner endon(#"disconnect");
  owner endon(#"kill_duplicate_shields");
  waitframe();
  speed = 180;

  if(owner.ztron.var_2588c7465d7536b2 & 4) {
    speed *= 1.25;
  }

  if(permanent) {
    assert(!isDefined(owner.ztron.var_b318f500ecd06fa3), "<dev string:x24>");
    owner.ztron.var_b318f500ecd06fa3 = function_e8085e6965ff5969(owner, (70, 0, 12), "ztron_nuclear_barrel");
    var_7c4d5294acdb33b4 = namespace_bf36a39c10a995db::function_19da353cdad58904(owner, "tag_origin", owner.ztron.var_b318f500ecd06fa3, speed, (70, 0, 22));
    var_7c4d5294acdb33b4 thread namespace_52aba2f352ef9408::function_36239518d8da65f0(owner.ztron.var_b318f500ecd06fa3, "death");
    owner thread function_372cf918870f18c2(owner.ztron.var_b318f500ecd06fa3);
    return;
  }

  if(!var_4f41655560136ded) {
    duration = function_a84b31d195eeb3b1(owner, duration);
  }

  profilestart();
  barrel1 = function_e8085e6965ff5969(owner, (70, 0, 12));
  barrel1.lifetime = duration;
  barrel2 = function_e8085e6965ff5969(owner, (-70, 0, 12));
  barrel2.lifetime = duration;
  var_4852e5a86dd6e274 = [barrel1, barrel2];
  var_7c4d5294acdb33b4 = namespace_bf36a39c10a995db::function_8b0c01e93664327d(owner, "tag_origin", var_4852e5a86dd6e274, speed);
  owner.var_16e1be7c0a44c9d8 = spawnscriptable("ztron_audio_barrel_powerup", owner.origin, owner.angles);
  owner.var_16e1be7c0a44c9d8 scriptablesetparententity(owner);
  owner thread function_9ba5a064a1be01e(var_f75a378d34a18294);
  owner thread function_3e5f55dbc2250825(var_4852e5a86dd6e274, owner, var_7c4d5294acdb33b4, var_f75a378d34a18294);
  owner thread function_58192dc19bafc4de(var_4852e5a86dd6e274, owner, duration);
  profilestop();

  if(var_f75a378d34a18294) {
    save = spawnStruct();
    save.ref = "ztron_store_sawblade_and_barrel_5min";
    save.entity = barrel1;
    save.var_c93abd0f18db7640 = &function_e2dc036bf709683e;
    owner thread namespace_4b0a1786c7f90781::function_70c11aca4f83fcda(save);
  }
}

function private function_e8085e6965ff5969(owner, origin_offset, model = "decor_barrel_wood_ztron") {
  permanent = model == "ztron_nuclear_barrel";
  barrel = utility::spawn_model(model, owner.origin + origin_offset);
  trigger = spawn("trigger_radius", barrel.origin, 0, 32, 50);
  trigger enablelinkTo();
  trigger linkTo(barrel);
  barrel.trigger = trigger;
  barrel thread function_d028e20a424815a2(trigger, owner, permanent);

  thread function_479d3bb29828dc90(trigger, owner);

  barrel.trigger = trigger;
  barrel thread namespace_52aba2f352ef9408::function_36239518d8da65f0(owner, "game_over_podium_scene");
  barrel thread namespace_52aba2f352ef9408::function_36239518d8da65f0(owner, "disconnect");
  barrel.trigger thread namespace_52aba2f352ef9408::function_36239518d8da65f0(barrel, "death");
  return barrel;
}

function private function_372cf918870f18c2(barrel) {
  self notify(#"hash_c62a550895d2667");
  self endon(#"hash_c62a550895d2667");
  self endon(#"disconnect");
  barrel endon(#"death");

  while(true) {
    msg = utility::waittill_any_return("enter_vehicle", "bonus_room_ready", "outro_start", "game_over_podium_scene");
    barrel hide();
    barrel notsolid();
    barrel.trigger triggerdisable();
    assert(barrel.trigger function_b0b72d20769d0233() == 0, "<dev string:x44>");
    utility::waittill_any("exit_vehicle", "bonus_room_completed");
    barrel show();
    barrel solid();
    barrel.trigger triggerenable();
    assert(barrel.trigger function_b0b72d20769d0233() == 1, "<dev string:x68>");
  }
}

function private function_d028e20a424815a2(trigger, owner, permanent) {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  trigger endon(#"death");

  while(isDefined(trigger)) {
    trigger waittill(#"trigger", ent);

    if(!isPlayer(ent) && ent.team != owner.team) {
      namespace_c6844df2197438db::function_877f67a87f79e14d("barrel_impact_OS", ent.origin);

      if(isPlayer(owner)) {
        owner playRumbleOnEntity("damage_heavy");
      }

      dir = ent.origin - self.origin;
      ent thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(dir, 10000, owner, 0);
    }
  }
}

function private function_5ef24b3bd4f93ba5(force) {
  self solid();
  force *= randomfloatrange(0.5, 1.5);
  namespace_c6844df2197438db::function_877f67a87f79e14d("barrel_launch_OS", self.origin);
  self physicslaunchserver(self.origin, force);
}

function private function_8aea0104401ca56a(owner, var_12b03814720126a5, delay = 4) {
  self endon(#"death");

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  self setModel("decor_barrel_wood_ztron_red");
  movedir = vectorNormalize(self.origin - var_12b03814720126a5 + (0, 0, 150));

  if(isDefined(owner.var_16e1be7c0a44c9d8)) {
    owner.var_16e1be7c0a44c9d8 freescriptable();
    owner.var_16e1be7c0a44c9d8 = undefined;
  }

  player = owner.var_2cc97010b0905848 ? owner.owner : owner;
  thread function_5ef24b3bd4f93ba5(movedir * 2750);
  level utility::waittill_any_timeout(delay + randomfloatrange(0.1, 1), "ztron_exit_taken");
  explosioneffect = spawnfx(level.ztron.var_bb74d3987301bf42, self.origin);
  triggerfx(explosioneffect);
  namespace_c6844df2197438db::function_877f67a87f79e14d("barrel_explo_OS", self.origin);
  namespace_52aba2f352ef9408::function_7e8b8153f3f2566(self.origin, 256, 35 * level.ztron.roundnumber, player);

  if(isPlayer(owner)) {
    owner playRumbleOnEntity("damage_heavy");
  }

  explosioneffect utility::delaycall(1, &delete);
  self delete();
}

function private function_3e5f55dbc2250825(var_4852e5a86dd6e274, owner, var_7c4d5294acdb33b4, var_f75a378d34a18294 = 0) {
  level endon(#"ztron_game_is_over");

  if(var_f75a378d34a18294) {
    result = owner utility::waittill_any_return("barrel_done", "kill_duplicate_shields", "kill_shield", "disconnect", "death", "clear_active_item", "game_over_podium_scene");
  } else {
    result = owner utility::waittill_any_return("barrel_done", "kill_duplicate_shields", "kill_shield", "disconnect", "death", "game_over_podium_scene");
  }

  delay = 4;
  namespace_bf36a39c10a995db::function_21c3b4ab8aa7468d(var_4852e5a86dd6e274);

  foreach(barrel in var_4852e5a86dd6e274) {
    barrel thread function_8aea0104401ca56a(owner, var_7c4d5294acdb33b4.origin, delay);
  }

  namespace_bf36a39c10a995db::function_39d7023e3666b11e(var_7c4d5294acdb33b4);
  owner notify(#"barrel_done");
}

function private function_58192dc19bafc4de(var_4852e5a86dd6e274, owner, duration) {
  level endon(#"ztron_game_is_over");
  owner endon(#"barrel_done");
  owner endon(#"kill_duplicate_shields");
  owner endon(#"game_over_podium_scene");

  if(isPlayer(owner)) {
    owner endon(#"disconnect");
  }

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  var_798c0da379cf5462 = 6;

  while(duration > var_798c0da379cf5462) {
    wait 1;
    duration--;

    foreach(barrel in var_4852e5a86dd6e274) {
      barrel.lifetime = duration;
    }
  }

  foreach(barrel in var_4852e5a86dd6e274) {
    barrel setModel("decor_barrel_wood_ztron_red_no_physics");
  }

  while(duration > 0) {
    wait 1;
    duration--;

    foreach(barrel in var_4852e5a86dd6e274) {
      barrel.lifetime = duration;
    }
  }

  if(isDefined(owner)) {
    owner notify(#"barrel_done");
  }
}

function private function_9ba5a064a1be01e(var_f75a378d34a18294 = 0) {
  level endon(#"ztron_game_is_over");
  self endon(#"barrel_done");
  self endon(#"kill_duplicate_shields");
  self waittill(#"enter_vehicle");

  if(isDefined(self) && !var_f75a378d34a18294) {
    self notify(#"barrel_done");
  }
}

function private function_479d3bb29828dc90(trigger, owner) {
  if(getdvarint(@ "hash_3afbe7e81317cd14", 0)) {
    level endon(#"ztron_game_is_over");
    owner endon(#"barrel_done");
    owner endon(#"kill_duplicate_shields");

    while(isDefined(trigger)) {
      drawtrigger(trigger, (0, 1, 0), 0, 0, 0, (0, 1, 0));
      waitframe();
    }
  }
}

# /