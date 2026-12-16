/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\powerups\nuke.gsc
***********************************************/

#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\common\powerups\powerups;

#namespace nuke;

function autoexec main() {
  function_e7d1bc712fe46da8();
}

function function_e7d1bc712fe46da8() {
  powerups::register_powerup("nuke", &function_abd449c71a89e094, &function_d95c5e0ac923c785);
  callback::add(#"player_death", &on_player_killed);
}

function private function_d95c5e0ac923c785() {
  if(utility::flag("powerup_disable_nuke")) {
    return false;
  }

  return true;
}

function function_abd449c71a89e094(str_powerup, ent_powerup, var_a5b3002b18febc71, var_88c9fd15f0aedd9b, var_5bada4ac9c423d19, var_76dd3a32b75e3e9e, var_871c4349ff245c97, var_d3a5661e94ea2efd) {
  root = powerups::function_8ee77fc699f9d8c3();

  if(isDefined(ent_powerup)) {
    v_origin = ent_powerup.origin;
  } else {
    v_origin = self.origin;
  }

  a_players = powerups::function_d9e236f6cd5a99a4(str_powerup, v_origin);
  var_5b0382437832b7ed = powerups::function_7dc56e4550f62595(str_powerup);
  var_112be41eced88a7d = powerups::function_f8915bbacc690486(str_powerup).var_d1da02398305301e;
  var_59269dfece2702c2 = powerups::function_f8915bbacc690486(str_powerup).var_5b6d23ffea9a8603;

  if(function_891d9c0d343ba117(a_players, root)) {
    return;
  }

  level thread function_52f07262daa3795f(str_powerup);
  a_ai = [];

  if(var_59269dfece2702c2) {
    var_615c404270c6c4a3 = getaiarray();

    foreach(ai in var_615c404270c6c4a3) {
      if(isPlayer(ai.enemy) && arraycontains(a_players, ai.enemy) && (!isDefined(var_112be41eced88a7d) || var_112be41eced88a7d == 0 || distance(ai.enemy.origin, ai.origin) <= var_112be41eced88a7d)) {
        a_ai[a_ai.size] = ai;
      }
    }
  } else if(var_112be41eced88a7d > 0) {
    foreach(player in a_players) {
      a_ai = arraycombineunique(a_ai, getaiarrayinradius(player.origin, var_112be41eced88a7d));
    }
  } else if(var_5b0382437832b7ed > 0) {
    a_ai = getaiarrayinradius(v_origin, var_5b0382437832b7ed);
  } else {
    a_ai = getaiarray();
  }

  var_1974ce20e84d09c4 = [];

  foreach(player in a_players) {
    player notify(#"nuke_triggered");

    if(player val::get("enable_nuke_flash_and_sound")) {
      player playsoundevent(%"sndevent_powerup_nuke");
    }

    if(!var_871c4349ff245c97) {
      player thread function_a17bb0ff89d17835();
    }

    if(!var_88c9fd15f0aedd9b) {
      player thread namespace_567218689409ed7a::function_52318afc13635e7c(str_powerup);
    }

    foreach(ai in a_ai) {
      if(ai.team == player.team || ai.team == "neutral" || arraycontains(var_1974ce20e84d09c4, ai)) {
        continue;
      }

      var_1974ce20e84d09c4[var_1974ce20e84d09c4.size] = ai;
    }
  }

  level notify(#"powerup_nuke_pickup", self);
  params = spawnStruct();
  params.player = self;
  callback::callback("on_powerup_nuke_pickup", params);

  if(!isDefined(var_d3a5661e94ea2efd)) {
    function_6c5906115e825d8f(v_origin, var_1974ce20e84d09c4, str_powerup, var_5bada4ac9c423d19);
  } else {
    function_6c5906115e825d8f(v_origin, var_d3a5661e94ea2efd, str_powerup, var_5bada4ac9c423d19);
  }

  if(isDefined(ent_powerup)) {
    ent_powerup notify(#"picked_up");
  }

  level notify(#"nuke_complete");

  if(isDefined(root.var_f7fa4db43a2eba8e) && !var_a5b3002b18febc71) {
    foreach(player in a_players) {
      player[[root.var_f7fa4db43a2eba8e]](#"powerup_nuke");
    }
  }
}

function function_6c5906115e825d8f(v_location, var_590aef121c9fb611, str_powerup, var_5bada4ac9c423d19, var_78b14ca573cbb2ad) {
  foreach(ai in var_590aef121c9fb611) {
    if(isalive(ai) && !ai.var_7ee152b43c7188e1 && !ai.var_5fd54450fc8a5f1f) {
      ai function_8ae905e64d316e5e(10);
    }
  }

  foreach(ai in var_590aef121c9fb611) {
    if(isalive(ai) && !ai.var_7ee152b43c7188e1 && !ai.var_5fd54450fc8a5f1f) {
      ai function_669ed7a96571422b();
      waitframe();
    }
  }

  wait 0.5;
  var_3a2b5579a914fb1b = function_46f9072493651dc9(var_590aef121c9fb611);

  if(!isDefined(v_location)) {
    v_location = self.origin;
  }

  var_3a2b5579a914fb1b = utility::get_array_of_closest(v_location, var_3a2b5579a914fb1b);
  var_c6117cf0d813ee31 = [];

  foreach(ai in var_3a2b5579a914fb1b) {
    if(!isalive(ai)) {
      continue;
    }

    if(ai val::get("damageshield_allow_delete")) {
      ai utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    var_3cd2eba2b7ff6812 = 0;

    if(ai.var_190f8e8daa83f8c || ai.var_7ee152b43c7188e1 || ai.magic_bullet_shield || ai.damageshield) {
      var_3cd2eba2b7ff6812 = 1;
    }

    if(ai.marked_for_death) {
      var_3cd2eba2b7ff6812 = 1;
    }

    if(isDefined(ai.var_17e346ced9ac7924)) {
      ai thread[[ai.var_17e346ced9ac7924]]();
      var_3cd2eba2b7ff6812 = 1;
    }

    if(var_3cd2eba2b7ff6812) {
      if(!ai.var_7ee152b43c7188e1 && !ai.var_5fd54450fc8a5f1f) {
        ai function_62a77223fa83d822();
      }

      continue;
    }

    ai function_8ae905e64d316e5e(100);
    ai.marked_for_death = 1;

    if(!ai.nuked) {
      ai.nuked = 1;
      ai.no_powerups = 1;
      ai.var_a13bed1ac47e1b2c = 1;
      ai.full_gib = 1;
      ai.var_65522105f3bdca37 = 1;
      ai.var_df2a1c1213d8ce81 = 1;

      if(level.gametype == "zm_rb") {
        ai.var_65522105f3bdca37 = 0;
      }

      var_c6117cf0d813ee31[var_c6117cf0d813ee31.size] = ai;

      if(utility::issharedfuncdefined(#"zombie_utils", #"setmovespeed")) {
        ai utility::callsharedfunc(#"zombie_utils", #"setmovespeed", "walk", "nuke", 27);
      }
    }
  }

  nuke_ent = undefined;

  foreach(var_b4993495b85b42ac in var_c6117cf0d813ee31) {
    wait randomfloatrange(0.1, 0.3);

    if(!isalive(var_b4993495b85b42ac)) {
      continue;
    }

    if(!var_b4993495b85b42ac.var_5fd54450fc8a5f1f) {
      var_b4993495b85b42ac function_62a77223fa83d822();
    }

    if(var_b4993495b85b42ac.magic_bullet_shield || var_b4993495b85b42ac.damageshield) {
      continue;
    }

    var_b4993495b85b42ac playSound("evt_zm_core_powerup_nuke_soul");
    var_d8b0d1d8a5ba3663 = undefined;

    if(isDefined(var_b4993495b85b42ac.aicategory) && !var_5bada4ac9c423d19) {
      if(var_b4993495b85b42ac.aicategory == "special") {
        var_d8b0d1d8a5ba3663 = var_b4993495b85b42ac.maxhealth * (powerups::function_f8915bbacc690486(str_powerup).var_146aa95142eb3e6e ?? 0);
      } else if(var_b4993495b85b42ac.aicategory == "elite" || var_b4993495b85b42ac.aicategory == "hvt") {
        var_d8b0d1d8a5ba3663 = var_b4993495b85b42ac.maxhealth * (powerups::function_f8915bbacc690486(str_powerup).var_250113d020d500ea ?? 0);
      } else if(var_b4993495b85b42ac.aicategory == "boss") {
        var_d8b0d1d8a5ba3663 = var_b4993495b85b42ac.maxhealth * (powerups::function_f8915bbacc690486(str_powerup).var_f1512e0d65a6bf26 ?? 0);
      }
    }

    if(isagent(var_b4993495b85b42ac) && isDefined(var_b4993495b85b42ac.unittype) && var_b4993495b85b42ac.unittype == "soldier") {
      var_b4993495b85b42ac notify(#"flashbang", var_b4993495b85b42ac.origin, 1, 1, self, self.team);
      var_d8b0d1d8a5ba3663 = 0;
    }

    if(var_d8b0d1d8a5ba3663 < var_b4993495b85b42ac.health) {
      if(!isDefined(nuke_ent)) {
        nuke_ent = spawn("script_model", v_location);
      }

      if(var_d8b0d1d8a5ba3663 > 0) {
        var_b4993495b85b42ac dodamage(int(var_d8b0d1d8a5ba3663), var_b4993495b85b42ac.origin, self ?? undefined, nuke_ent, "MOD_UNKNOWN", "none", "none", undefined, 65536);
      }

      var_b4993495b85b42ac.marked_for_death = 0;
      var_b4993495b85b42ac.nuked = 0;
      var_b4993495b85b42ac.var_65522105f3bdca37 = 0;
      var_b4993495b85b42ac.no_powerups = 0;
      var_b4993495b85b42ac.var_a13bed1ac47e1b2c = 0;
      var_b4993495b85b42ac.full_gib = 0;
      continue;
    }

    if(isfunction(var_78b14ca573cbb2ad)) {
      [[var_78b14ca573cbb2ad]](var_b4993495b85b42ac);
    }

    if(var_b4993495b85b42ac.var_62591663e6a187ce == 0 && var_b4993495b85b42ac.takedamage) {
      var_b4993495b85b42ac dodamage(var_b4993495b85b42ac.health, v_location);
      continue;
    }

    if(var_b4993495b85b42ac.damageshield || var_b4993495b85b42ac.magic_bullet_shield) {
      iprintln("<dev string:x24>" + istrue(var_b4993495b85b42ac.damageshield) + "<dev string:x5e>" + istrue(var_b4993495b85b42ac.magic_bullet_shield));
    }

    var_b4993495b85b42ac namespace_b76ff2659823e89d::dismember_head(1);
    var_b4993495b85b42ac kill();

    if(issubstr(var_b4993495b85b42ac.subclass, "zombie_base")) {
      var_24ed309d808c077a = var_b4993495b85b42ac getcorpseentity();

      if(isDefined(var_24ed309d808c077a)) {
        var_24ed309d808c077a thread function_fc12a24729ef4e67();
      }
    }
  }

  if(isDefined(nuke_ent)) {
    nuke_ent delete();
  }
}

function private function_fc12a24729ef4e67() {
  level endon(#"game_ended");
  utility::function_32b24db3127bff40("burned", "burned_on");
  wait 3;
  var_80f3576404b5eba0 = 0;

  if(isDefined(self)) {
    var_80f3576404b5eba0 = utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  }

  if(var_80f3576404b5eba0) {
    return;
  }

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_dead");
  }

  wait 3;

  if(isDefined(self)) {
    utility::function_7c10ea82c1e305b8("burned", "burned_off");
  }
}

function private function_52f07262daa3795f(str_powerup) {
  level endon(#"game_ended");
  function_a62746745a02d3b6(1);
  level waittill(#"nuke_complete");
  var_98f1781cd56e76c3 = powerups::function_f8915bbacc690486(str_powerup).var_483aed10ea213a95 ?? 1;
  level utility::waittill_notify_or_timeout("abort_nuke", var_98f1781cd56e76c3);
  function_a62746745a02d3b6(0);
}

function private function_6e29460f3c86ace4(var_fee80461cdcb0ff6) {
  self.var_17e346ced9ac7924 = &function_17e346ced9ac7924;
  self.var_cc5d6e3419df0c21 = var_fee80461cdcb0ff6;
}

function private function_17e346ced9ac7924() {
  self endon(#"death");
  wait randomfloatrange(0.1, 0.7);
  self dodamage(self.maxhealth * self.var_cc5d6e3419df0c21, self.origin);
}

function private function_61a240f1bd03847d() {
  self endon(#"disconnect");
  var_24c3037417857a23 = 0.5;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
    self.var_893a22cc81088643.alpha = 0;
  }

  wait var_24c3037417857a23;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
  }
}

function private on_player_killed(deathdata) {
  if(isDefined(self.var_893a22cc81088643)) {
    function_61a240f1bd03847d();
  }
}

function private function_a17bb0ff89d17835() {
  if(!val::get("enable_nuke_flash_and_sound")) {
    return;
  }

  self notify(#"hash_31f34c053e21f6c3");
  self endon(#"death_or_disconnect");
  self endon(#"hash_31f34c053e21f6c3");

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;
    self.var_893a22cc81088643 setshader("white", 640, 480);
    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.alpha = 0;
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
    self.var_893a22cc81088643.scramblerdisabled = 1;
  }

  var_24c3037417857a23 = 0.2;
  n_target_alpha = 0.8;
  self.var_893a22cc81088643 fadeovertime(var_24c3037417857a23);
  self.var_893a22cc81088643.alpha = n_target_alpha;
  wait 0.5;
  function_61a240f1bd03847d();
}

function private function_3a3937eca3559f35(screen_alpha) {
  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643.alpha = clamp(screen_alpha, 0, 1);
  }
}

function private function_a62746745a02d3b6(var_ea2388c8f39e62f6) {
  root = powerups::function_8ee77fc699f9d8c3();

  if(!isDefined(root.var_743c1cbd2bf5eb79)) {
    return;
  }

  foreach(listener in root.var_743c1cbd2bf5eb79) {
    level[[listener]](var_ea2388c8f39e62f6);
  }
}

function private function_8ae905e64d316e5e(n_dur) {
  if(utility::issharedfuncdefined(#"zombie", #"stunzombie")) {
    utility::callsharedfunc(#"zombie", #"stunzombie", n_dur);
  }
}

function private function_669ed7a96571422b() {
  utility::ent_flag("burned");
  params = spawnStruct();
  params.attacker = undefined;
  params.var_cdcbf96fc2d0074b = gettime();
  callback::callback("burned", params);
}

function private function_62a77223fa83d822() {
  if(isDefined(self)) {
    if(utility::issharedfuncdefined(#"zombie", #"clearstunzombie")) {
      utility::callsharedfunc(#"zombie", #"clearstunzombie");
    }

    if(self.nuked && utility::issharedfuncdefined(#"zombie_utils", #"setmovespeed")) {
      utility::callsharedfunc(#"zombie_utils", #"setmovespeed", undefined, "nuke", 27);
    }

    params = spawnStruct();
    params.attacker = undefined;
    params.var_cdcbf96fc2d0074b = gettime();
    callback::callback("burned_end", params);
  }
}

function function_da3f6806a9d04f42(var_c5d531f1ae010d9d) {
  root = powerups::function_8ee77fc699f9d8c3();

  if(!isDefined(root.var_743c1cbd2bf5eb79)) {
    root.var_743c1cbd2bf5eb79 = [];
  }

  root.var_743c1cbd2bf5eb79[root.var_743c1cbd2bf5eb79.size] = var_c5d531f1ae010d9d;
}

function function_6e3073b22b57b4f1(var_3a6b121416b9ff1) {
  root = powerups::function_8ee77fc699f9d8c3();
  root.var_27fcb260da34865a = var_3a6b121416b9ff1;
}

function function_793f52c28e9c0afd() {
  root = powerups::function_8ee77fc699f9d8c3();

  if(!isDefined(root.var_27fcb260da34865a)) {
    return 1;
  }

  return root.var_27fcb260da34865a;
}

function function_891d9c0d343ba117(a_players, root) {
  if(isDefined(level.var_637d95206b711c69)) {
    foreach(func in level.var_637d95206b711c69) {
      return self[[func]](a_players, root);
    }
  }

  return 0;
}

function function_5fc13fc2a1497523(var_1366eadedac007dc) {
  if(!isDefined(level.var_637d95206b711c69)) {
    level.var_637d95206b711c69 = [];
  }

  level.var_637d95206b711c69 = arraycombineunique(level.var_637d95206b711c69, [var_1366eadedac007dc]);
}