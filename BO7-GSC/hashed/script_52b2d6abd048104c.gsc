/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52b2d6abd048104c.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using scripts\mp\zm\zm_utility.gsc;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace namespace_3b4a83e58739c229;

function private autoexec __init__system__() {
  system::register(#"hash_5b9291da2b8d0764", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"tesla_ball", #"use", &function_29d4daf573152fa9);
  utility::add_fx("ztron_tesla_trail", "vfx_ztron_tesla_arc_trail");
  utility::add_fx("ztron_tesla_death", "vfx_ztron_tesla_shock_death_impact");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_tesla_ball_impact_OS", "evt_ztron_pickup_teslaball_impact");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_tesla_ball_launch_OS", "evt_ztron_pickup_teslaball_active_end");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_tesla_ball_arc", "evt_ztron_pickup_teslaball_arc");
}

function function_29d4daf573152fa9(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  spawnparams = spawnStruct();
  spawnparams.duration = itemdata.duration;
  function_5255819465a67973(player, spawnparams);
}

function function_5255819465a67973(owner, params) {
  if(isPlayer(owner)) {
    owner endon(#"disconnect");
  }

  var_77506feb0d23356d = namespace_52aba2f352ef9408::function_86d9bcab81b0ff0d("one_tesla_ball_triggered");
  var_217d3724f468ac1f = namespace_52aba2f352ef9408::function_86d9bcab81b0ff0d("all_tesla_balls_triggered");
  var_5150c5cd50e6dec = namespace_52aba2f352ef9408::function_86d9bcab81b0ff0d("kill_tesla_balls");
  var_dc6817d63b166605 = owner function_507221a5b74bdae2(params);
  var_7c4d5294acdb33b4 = namespace_bf36a39c10a995db::function_8b0c01e93664327d(self, "tag_origin", var_dc6817d63b166605, params.var_4eb68ebd215ed4a4 ?? 180);
  var_7c4d5294acdb33b4.var_b5f8f3e0e89d682e = var_dc6817d63b166605.size;

  if(isDefined(params.maxradius) && isDefined(params.expandtime)) {
    foreach(ball in var_dc6817d63b166605) {
      var_57fd78e339af6272 = vectorNormalize(ball.origin - var_7c4d5294acdb33b4.origin) * params.maxradius;
      ball movetolinked(var_57fd78e339af6272, params.expandtime);
    }
  }

  foreach(obj in var_dc6817d63b166605) {
    obj thread function_7b9b3e1daa912b05(owner, var_5150c5cd50e6dec);
    obj thread function_446c20e7ae0f53ca(owner, var_5150c5cd50e6dec, var_77506feb0d23356d, var_7c4d5294acdb33b4);
  }

  owner function_f7acf92089f9869e(owner);
  duration = params.duration ?? 0;

  if(isPlayer(owner)) {
    duration = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration, 1);
  }

  while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
    waitframe();
  }

  owner thread function_baecb991793ae651(var_dc6817d63b166605.size, var_77506feb0d23356d, var_217d3724f468ac1f);
  msg = owner utility::waittill_any_timeout(duration, "kill_shield", "ztron_exit_taken", "clone_shutdown", "ztron_teleporter_taken", "death", "deactive_rune_statue", var_217d3724f468ac1f);
  owner function_eadcf98c166579f5(owner);

  if(msg != var_217d3724f468ac1f) {
    var_3938bba764401841 = 1;

    if(msg == "ztron_exit_taken" || msg == "ztron_teleporter_taken") {
      var_3938bba764401841 = 0;
    }

    foreach(obj in var_dc6817d63b166605) {
      if(isDefined(obj)) {
        obj notify(#"tesla_ball_clean_up", var_3938bba764401841);
      }
    }
  }

  if(params.endnote) {
    owner notify(params.endnote);
  }
}

function function_7b9b3e1daa912b05(owner, var_5150c5cd50e6dec) {
  self notify(#"hash_7f7dee53e90ce7e8");
  self endon(#"hash_7f7dee53e90ce7e8");
  self endon(#"death");

  if(isPlayer(owner)) {
    owner waittill(#"disconnect");
    self notify(var_5150c5cd50e6dec);
    return;
  }

  return;
}

function function_f7acf92089f9869e(owner) {
  if(!isDefined(owner.var_1cdb943212a11a58)) {
    owner.var_1cdb943212a11a58 = 0;
  }

  owner.var_1cdb943212a11a58++;

  if(!isDefined(owner.var_9ee17dc0a71be2b0)) {
    owner.var_9ee17dc0a71be2b0 = spawnscriptable("ztron_audio_tesla_ball_powerup", owner.origin, owner.angles);
  }
}

function function_eadcf98c166579f5(owner) {
  if(!isDefined(owner.var_1cdb943212a11a58)) {
    owner.var_1cdb943212a11a58 = 0;
  }

  owner.var_1cdb943212a11a58--;

  if(owner.var_1cdb943212a11a58 <= 0) {
    owner.var_1cdb943212a11a58 = 0;

    if(isDefined(owner.var_9ee17dc0a71be2b0)) {
      owner.var_9ee17dc0a71be2b0 freescriptable();
      owner.var_9ee17dc0a71be2b0 = undefined;
    }
  }
}

function private function_baecb991793ae651(count, var_ce3ec0f00b21086e, var_44e9b603b55dba23) {
  self endon(#"disconnect");
  self endon(#"death");

  while(count > 0) {
    self waittill(var_ce3ec0f00b21086e);
    count--;
  }

  self notify(var_44e9b603b55dba23);
}

function private function_446c20e7ae0f53ca(owner, var_5150c5cd50e6dec, var_704b73c2965ee206, var_7c4d5294acdb33b4) {
  self notify(#"hash_b564e75a9033aeed");
  self endon(#"hash_b564e75a9033aeed");
  self endon(#"death");
  utility::waittill_any_return("tesla_ball_clean_up", var_5150c5cd50e6dec);
  thread function_db5d43adb005fd60(1, var_7c4d5294acdb33b4);

  if(isDefined(owner)) {
    owner notify(var_704b73c2965ee206);
  }
}

function private function_db5d43adb005fd60(var_3938bba764401841, var_7c4d5294acdb33b4) {
  self endon(#"death");

  if(isDefined(self.trigger)) {
    self.trigger delete();
  }

  centerpos = var_7c4d5294acdb33b4.origin;
  movedir = vectorNormalize(self.origin - centerpos + (0, 0, 50));
  namespace_bf36a39c10a995db::function_21c3b4ab8aa7468d([self]);
  var_7c4d5294acdb33b4.var_b5f8f3e0e89d682e--;

  if(var_7c4d5294acdb33b4.var_b5f8f3e0e89d682e <= 0) {
    namespace_bf36a39c10a995db::function_39d7023e3666b11e(var_7c4d5294acdb33b4);
  }

  if(var_3938bba764401841) {
    force = 260;

    if(isDefined(self.params.force)) {
      force = self.params.force;
    }

    thread function_896b7f98c0fd0aa7(centerpos, movedir * force);
    wait 5;
  }

  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  self delete();
}

function private function_896b7f98c0fd0aa7(origin, force) {
  self endon(#"death");
  self unlink();
  self solid();

  if(!self.var_9195747405f6efd4) {
    self moveTo(origin, 0.5);
    utility::waittill_notify_or_timeout("movedone", 1);
  }

  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_tesla_ball_launch_OS", undefined, self);
  self physicslaunchserver(self.origin, force);
}

function private function_507221a5b74bdae2(params) {
  angle = 0;

  if(isDefined(params.angle)) {
    angle = params.angle;
  } else {
    angle = randomint(360);
  }

  num = 4;

  if(isDefined(params.num)) {
    num = params.num;
  }

  deltaangle = 360 / num;
  var_dc6817d63b166605 = [];

  for(i = 0; i < num; i++) {
    ball = function_598658c31c876f18(angle + i * deltaangle, params);

    if(isDefined(ball)) {
      var_dc6817d63b166605[var_dc6817d63b166605.size] = ball;
    }
  }

  return var_dc6817d63b166605;
}

function private function_598658c31c876f18(angle, params) {
  ball = utility::spawn_model("ztron_tesla_ball", self.origin);

  if(!isDefined(ball)) {
    return;
  }

  ball notsolid();
  ball enablelinkTo();
  ball forcenetfieldhighlod(1);
  ball setmoverantilagged(1);
  ball markkeyframedmover();
  trigger = spawn("trigger_radius", ball.origin, 1, 18, 50);

  if(!isDefined(trigger)) {
    ball delete();
    return;
  }

  trigger enablelinkTo();
  trigger linkTo(ball);
  trigger thread function_57f90ab322c65c4f(self);
  trigger.ball = ball;
  ball.trigger = trigger;
  ball.params = params;
  ball.var_9195747405f6efd4 = params.var_9195747405f6efd4;
  radius = 60;

  if(isDefined(params.radius)) {
    radius = params.radius;
  }

  ball.origin = self.origin + rotatepointaroundvector((0, 0, 1), (radius, 0, params.zoffset ?? 30), angle);
  return ball;
}

function private function_57f90ab322c65c4f(owner) {
  level endon(#"ztron_game_is_over");
  self endon(#"death");

  while(isDefined(self) && isDefined(owner)) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) || ent vehicle::is_vehicle() && isPlayer(ent.owner)) {
      continue;
    }

    if(ent.team == owner.team || ent.var_75835af1fcabfd02 || ent.var_996ee8f80635b135 || ent.ztron.boss) {
      continue;
    }

    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_tesla_ball_impact_OS", ent.origin);
    ent thread function_f371fa9b0bab6a4a(owner);
    self.ball.var_9195747405f6efd4 = 1;
    self.ball notify(#"tesla_ball_clean_up", 0);
  }
}

function function_f371fa9b0bab6a4a(owner) {
  if(!isDefined(owner)) {
    return;
  }

  if(isPlayer(owner)) {
    owner endon(#"disconnect");
  }

  owner endon(#"death");
  owner.var_2d5a632e4ce8a2e4 = 1;
  function_26c16a173b019739(self, owner, 0);
  owner.var_2d5a632e4ce8a2e4 = 0;
}

function private function_26c16a173b019739(var_bf20097aa52b4e9, owner, var_35be43743657b0d6) {
  enemies = function_20d3567797076c78(self.origin, 300 - 20 * var_35be43743657b0d6);
  function_dfb67dbee08d8a70(enemies, 1);
  thread function_8d0eefcc847e34cd(var_bf20097aa52b4e9, var_35be43743657b0d6, owner);
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_tesla_ball_arc", self.origin);

  foreach(guy in enemies) {
    if(guy == self) {
      continue;
    }

    if(guy.var_8bcbcd2d64209a90 || guy.ztron.boss) {
      continue;
    }

    if(function_2a6a80d070b97183(var_35be43743657b0d6 + 1, owner.var_2d5a632e4ce8a2e4)) {
      function_dfb67dbee08d8a70(guy, 0);
      continue;
    }

    owner.var_2d5a632e4ce8a2e4++;
    guy thread function_26c16a173b019739(self, owner, var_35be43743657b0d6 + 1);
  }
}

function private function_dfb67dbee08d8a70(enemy, hit) {
  if(!isDefined(enemy)) {
    return;
  }

  if(isarray(enemy)) {
    for(i = 0; i < enemy.size; i++) {
      enemy[i].var_75835af1fcabfd02 = hit;
    }

    return;
  }

  enemy.var_75835af1fcabfd02 = hit;
}

function private function_20d3567797076c78(origin, distance) {
  if(!isDefined(origin)) {
    return [];
  }

  var_feb3c72680ce55d3 = getaiarrayinradius(origin, distance, zm_utility::function_bd2c15d9f0354e97());
  var_feb3c72680ce55d3 = utility::get_array_of_closest(origin, var_feb3c72680ce55d3);
  enemies = [];

  for(i = 0; i < var_feb3c72680ce55d3.size; i++) {
    if(!isDefined(var_feb3c72680ce55d3[i]) || var_feb3c72680ce55d3[i].var_75835af1fcabfd02) {
      continue;
    }

    enemies[enemies.size] = var_feb3c72680ce55d3[i];
  }

  return enemies;
}

function function_8d0eefcc847e34cd(var_bf20097aa52b4e9, var_35be43743657b0d6, owner) {
  if(isPlayer(owner)) {
    owner endon(#"disconnect");
  }

  timetowait = 0.2 * var_35be43743657b0d6;

  if(timetowait > 0) {
    wait timetowait;
  }

  if(!isalive(self)) {
    return;
  }

  if(isDefined(var_bf20097aa52b4e9) && var_bf20097aa52b4e9 != self) {
    var_bf20097aa52b4e9 function_8f4b2f7c6a5b3c33(self);
  }

  if(!isalive(self) || self.ztron.boss) {
    return;
  }

  self.var_996ee8f80635b135 = 1;
  playFX(utility::getfx("ztron_tesla_death"), self.origin);

  if(!self.nogib) {
    namespace_b76ff2659823e89d::dismember_head();
  }

  source = undefined;

  if(isPlayer(owner)) {
    source = owner;
  }

  self dodamage(self.health, self.origin, source, source, "MOD_ELEMENTAL_ELEC");
}

function private function_2a6a80d070b97183(var_35be43743657b0d6, var_48048d2d340adf45) {
  if(var_35be43743657b0d6 >= 5) {
    return true;
  }

  if(var_48048d2d340adf45 >= 20) {
    return true;
  }

  var_b9a4928b1e0a6d9e = 20 * var_35be43743657b0d6;

  if(300 - var_b9a4928b1e0a6d9e <= 0) {
    return true;
  }

  return false;
}

function private function_8f4b2f7c6a5b3c33(target) {
  if(!isDefined(self) || !isDefined(target)) {
    wait 0.05;
    return;
  }

  origin = self getEye();
  targetorigin = target getEye();
  var_1d57322b17d52eaa = distancesquared(origin, targetorigin) / squared(128);
  timemove = var_1d57322b17d52eaa * 0.05;
  timemove = timemove >= 0.2 ? timemove : 0.2;
  fxorg = utility::spawn_model("tag_origin", origin);

  if(isDefined(fxorg)) {
    playFXOnTag(utility::getfx("ztron_tesla_trail"), fxorg, "tag_origin");
    fxorg moveTo(targetorigin, timemove);
    fxorg utility::waittill_any_timeout(timemove + 1, "movedone");
    fxorg delete();
  }
}