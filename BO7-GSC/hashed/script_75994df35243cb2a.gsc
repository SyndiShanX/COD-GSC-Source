/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75994df35243cb2a.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_46a67238111daff0;
#using script_5151aa1c43d055dc;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_778531fe28c80026;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_33e886a9a5b55137;

function private autoexec __init__system__() {
  system::register(#"hash_bea982fb7d035b30", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boost", #"use", &function_c21ab6cad052f40c);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boost", #"hash_7e229a719d57bfe1", &function_27464e2f1d09b8e1);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boost", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"boost", #"hash_87300e1dbd3aa856", &function_27464e2f1d09b8e1);
  namespace_c6844df2197438db::function_4ac735395b173fe("player_boost", "evt_ztron_player_dash");
}

function private function_c21ab6cad052f40c(params) {
  item = params.scriptable;

  if(item.inuse) {
    return;
  }

  level notify(#"item_picked_up", {
    #player: params.player, #item: params.scriptable
  });
  owner = params.player;
  owner function_1b82715a32cd1380();
  item namespace_bf36a39c10a995db::function_f580915d21ddba69(owner);
}

function private function_27464e2f1d09b8e1(params) {
  return function_a4ca73e22464e330() < namespace_bb872699c4855b6e::function_5bde26bff303d7bc();
}

function private function_2c983537c15e53e7(params) {
  params.var_8bb8a5f40b911466 = 1;
  return params;
}

function function_3b07dfd81fd12f4d(trigger) {
  self notify(#"hash_c9ba41d9c7c6720d");
  self endon(#"hash_c9ba41d9c7c6720d");
  level endon(#"ztron_game_is_over");

  if(getdvarint(@ "hash_1c4410b0efd8746", 0)) {
    while(isDefined(trigger)) {
      drawtrigger(trigger, (1, 0, 0), 0, 0, 0, (1, 0, 0));
      waitframe();
    }
  }
}

function function_bf4ae7c014acb333(player) {
  self endon(#"death");
  player endon(#"disconnect");

  while(true) {
    self.origin = player.origin + player.ztron.var_47ea3ebeba66111e * 200;
    waitframe();
  }
}

function function_26465602954fa44e(player) {
  player endon(#"disconnect");

  while(isDefined(self)) {
    self waittill(#"trigger", guy);

    if(!isDefined(guy)) {
      continue;
    }

    if(isPlayer(guy)) {
      continue;
    }

    if(!issentient(guy)) {
      continue;
    }

    if(!isalive(guy)) {
      continue;
    }

    if(!guy.takedamage) {
      continue;
    }

    if(guy.ztron.var_92c6ba80d44e900c || guy.ztron.boss) {
      continue;
    }

    if(!isDefined(guy.team)) {
      continue;
    }

    if(guy.team === player.team) {
      continue;
    }

    if(gettime() < guy.ztron.var_4a93660c9368f90b) {
      continue;
    }

    guy function_7f8988ce63c1623d(0);
    player thread namespace_5dacfe5e65973b06::function_9dbd11353321b474("booster", guy.var_945ef487faad2413);
    var_3df44f796978c518 = guy.origin - self.origin;
    guy thread namespace_52aba2f352ef9408::function_afa1f6a404783c8a(var_3df44f796978c518, 10000);
  }
}

function private function_15c88c6dd56764a9() {
  self notify(#"hash_f89765fd41123a3b");
  self endon(#"hash_f89765fd41123a3b");
  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");

  while(self.ztron.isboosting) {
    waitframe();
    time = gettime();

    if(time < self.ztron.var_8fa04884678eac37) {
      self setvelocity(self.ztron.var_d8bce0922d0aee06);
      namespace_9b1aa3bb57fcf203::debugmsg("Player(" + self.ztron.color + ") BOOSTING active");

      if(self.ztron.var_9b2b1b27f628ceb1 < time) {
        level notify(#"boostlane", {
          #origin: self.origin
        });
        self.ztron.var_9b2b1b27f628ceb1 = time + 250;
      }

      continue;
    }

    self.ztron.isboosting = 0;
    thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();

    if(isDefined(self.ztron.var_f566a419af3206df)) {
      self.ztron.var_f566a419af3206df delete();
    }

    self notify(#"hash_396c6bfdf459d055");
    namespace_9b1aa3bb57fcf203::debugmsg("Player(" + self.ztron.color + ") BOOSTING deactivating");
  }
}

function function_c11d82e8b3649f83() {
  self.ztron.var_29e08d3ddcf03140 = 0;

  if(function_a4ca73e22464e330() > 0) {
    self.ztron.isboosting = 1;
    function_744c9d02ea7dbf44();
    self playRumbleOnEntity("heavy_1s");
    thread namespace_5dacfe5e65973b06::function_985a085be4ea0ba4();
    self.ztron.var_47ea3ebeba66111e = anglesToForward(self.angles);
    namespace_c6844df2197438db::function_877f67a87f79e14d("player_boost");
    self.ztron.var_f566a419af3206df = spawn("trigger_radius", self.origin, 0, 60, 60);

    if(isDefined(self.ztron.var_f566a419af3206df)) {
      self.ztron.var_f566a419af3206df.targetname = "triggerBoost";
      self.ztron.var_f566a419af3206df thread namespace_52aba2f352ef9408::function_1544885c712921f8(self);
      self.ztron.var_f566a419af3206df thread namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(0.9);
      self.ztron.var_f566a419af3206df thread function_bf4ae7c014acb333(self);
      self.ztron.var_f566a419af3206df thread function_26465602954fa44e(self);

      level thread function_3b07dfd81fd12f4d(self.ztron.var_f566a419af3206df);
    }

    self.ztron.var_8fa04884678eac37 = gettime() + 300;
    self.ztron.var_d8bce0922d0aee06 = self.ztron.var_47ea3ebeba66111e * 2500;
    self.ztron.var_d8bce0922d0aee06 += (0, 0, 200);
    self setvelocity(self.ztron.var_d8bce0922d0aee06);
    self.ztron.var_d8bce0922d0aee06 -= (0, 0, 200);
    self.ztron.var_9b2b1b27f628ceb1 = 0;
    thread function_15c88c6dd56764a9();

    if(namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(4, 2) || self.ztron.var_2588c7465d7536b2 & 2199023255552) {
      thread function_caa2477883083f2(0.3);
    }

    if(namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(2, 5)) {
      params = spawnStruct();
      params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 400);
      namespace_bf36a39c10a995db::function_d0a061baefd87906(self.origin + (0, 0, 100), 1, 20, undefined, params);
    }
  }
}

function function_bc3ac909cfbb8a9d(owner) {
  self notify(#"hash_c0262dce1172458f");
  self endon(#"hash_c0262dce1172458f");
  self endon(#"death");
  self.var_bc3ac909cfbb8a9d = 1;
  ticks = 8;
  thread namespace_b477ed59276103f8::burn();

  while(ticks) {
    self dodamage(250, self.origin, owner, owner, "MOD_FIRE");
    ticks--;
    wait 0.5;
  }

  wait 0.5;
  self.var_bc3ac909cfbb8a9d = undefined;
  thread namespace_b477ed59276103f8::function_27d6a856062d1adf();
}

function function_a5e079b9bc26888f() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", guy);

    if(guy.ztron.boss) {
      continue;
    }

    if(!isalive(guy)) {
      continue;
    }

    if(!guy.var_bc3ac909cfbb8a9d) {
      guy thread function_bc3ac909cfbb8a9d(self.owner);
    }
  }
}

function function_353b1c649b9da7b5(origin) {
  org = utility::spawn_model("tag_origin", origin);
  org.owner = self;
  org thread namespace_52aba2f352ef9408::function_f7544bfa701db406(self);
  trigger = spawn("trigger_radius", org.origin, 9, 48, 64);
  org.trigger = trigger;
  org.trigger.owner = self;
  org.trigger thread function_a5e079b9bc26888f();
  org.trigger thread namespace_52aba2f352ef9408::function_f7544bfa701db406(org);
  playFXOnTag(utility::getfx("feet_upgrade_firetrailLP"), org, "tag_origin");
  wait 8;

  if(isDefined(org)) {
    stopFXOnTag(utility::getfx("feet_upgrade_firetrailLP"), org, "tag_origin");
    playFX(utility::getfx("feet_upgrade_firetrailDone"), org.origin);
    org delete();
  }

  if(isDefined(trigger)) {
    trigger delete();
  }
}

function function_caa2477883083f2(duration) {
  self endon(#"disconnect", #"hash_396c6bfdf459d055");
  waittime = duration / 6;

  while(true) {
    thread function_353b1c649b9da7b5(self.origin);
    wait waittime;
  }
}

function function_1b82715a32cd1380() {
  self.ztron.score.var_59f1f1595961cbe = clampint(self.ztron.score.var_59f1f1595961cbe + 1, 0, namespace_bb872699c4855b6e::function_5bde26bff303d7bc());
  params = {
    #count: self.ztron.score.var_59f1f1595961cbe, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_5b0ba7dbe42fc385", params);
}

function function_744c9d02ea7dbf44() {
  self.ztron.score.var_59f1f1595961cbe = clampint(self.ztron.score.var_59f1f1595961cbe - 1, 0, namespace_bb872699c4855b6e::function_5bde26bff303d7bc());
  params = {
    #count: self.ztron.score.var_59f1f1595961cbe, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_5b0ba7dbe42fc385", params);
}

function function_992dffefa33a9534(var_933a6ab5f3af6a0, forced = 0) {
  if(forced) {
    self.ztron.score.var_59f1f1595961cbe = var_933a6ab5f3af6a0;
  } else {
    self.ztron.score.var_59f1f1595961cbe = clampint(var_933a6ab5f3af6a0, 0, namespace_bb872699c4855b6e::function_5bde26bff303d7bc());
  }

  params = {
    #count: self.ztron.score.var_59f1f1595961cbe, #squadmemberindex: self.sessionuimemberindex
  };
  level callback::callback(#"hash_5b0ba7dbe42fc385", params);
}

function function_a4ca73e22464e330() {
  return self.ztron.score.var_59f1f1595961cbe;
}