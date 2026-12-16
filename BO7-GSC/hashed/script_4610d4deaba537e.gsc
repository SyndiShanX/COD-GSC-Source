/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4610d4deaba537e.gsc
*********************************************/

#using script_11083f13727030d8;
#using script_1847cd33f2e06647;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_4ce55cfc81c444ad;
#using script_5151aa1c43d055dc;
#using script_530d9da948e14e79;
#using script_54a05cbb2455bc6f;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3d206415c2287a2b;

function private autoexec __init__system__() {
  system::register(#"hash_21c60714b66585a8", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"chicken", #"use", &function_aec6b5e0b03cc43c);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"chicken", #"hash_1f119304435ec399", &function_6d67434c1c46df29);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"chicken", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_chicken", #"hash_1f119304435ec399", &function_30149567ccbf022f);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_chicken", #"hash_7e229a719d57bfe1", &function_c2243f35e77648b2);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"big_chicken", #"hash_3836c356bfe5bc30", &function_2c983537c15e53e7);
  initanims();
  namespace_c6844df2197438db::function_4ac735395b173fe("chicken_intro_OS", "evt_ztron_pickup_chicken_squawk");
  namespace_c6844df2197438db::function_4ac735395b173fe("chicken_death_OS", "evt_ztron_pickup_chicken_explode");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_chicken_despawn", "evt_ztron_pickup_chicken_explode");
  namespace_c6844df2197438db::function_4ac735395b173fe("chicken_spinout", "evt_ztron_pickup_chicken_squawk_spinout");
}

#using_animtree("script_model");

function initanims() {
  level.scr_animtree["chicken"] = #animtree;
  level.scr_anim["chicken"]["idle1"] = % ai_sat_zm_a_chicken_idle;
  level.scr_anim["chicken"]["idle2"] = % ai_sat_zm_a_chicken_idle_a;
  level.scr_anim["chicken"]["idle3"] = % ai_sat_zm_a_chicken_idle_peck;
  level.scr_anim["chicken"]["dance"] = % ai_sat_zm_a_chicken_react_to_front_notrans;
  level.scr_anim["chicken"]["up_down"] = % ai_sat_zm_a_chicken_react_up_down;
  level.scr_anim["chicken"]["move"] = % ai_sat_zm_a_chicken_run;
  level.scr_animtree["big_chicken"] = #animtree;
  level.scr_anim["big_chicken"]["idle1"] = % ai_sat_zm_a_chicken_idle_big;
  level.scr_anim["big_chicken"]["idle2"] = % ai_sat_zm_a_chicken_idle_a_big;
  level.scr_anim["big_chicken"]["idle3"] = % ai_sat_zm_a_chicken_idle_peck_big;
  level.scr_anim["big_chicken"]["dance"] = % ai_sat_zm_a_chicken_react_to_front_notrans_big;
}

function private function_ced3baf8f447828a(owner, duration) {
  duration = owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(duration);

  if(owner namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(3)) {
    duration += 60;
  }

  if(owner.ztron.var_2588c7465d7536b2 & 1) {
    duration = int(duration * 1.25);
  }

  return int(duration);
}

function private function_aec6b5e0b03cc43c(params) {
  player = params.player;
  itemdata = namespace_bf36a39c10a995db::function_998f2b10462afbf4(params.bundle);
  chicken = player function_56174afd2deafca0(0, itemdata.duration);
  return chicken;
}

function private function_6d67434c1c46df29(item, params) {
  item thread function_1ecd1b11f1360d39();
  namespace_c6844df2197438db::function_877f67a87f79e14d("chicken_intro_OS", item.origin);
}

function private function_2c983537c15e53e7(params) {
  params.var_5325ac948384b241 = 0;
  return params;
}

function function_2af6c4919b45de97(var_cfc38d5860d824a9 = 0) {
  foreach(chicken in self.ztron.chickens) {
    if(!isDefined(chicken)) {
      continue;
    }

    if(chicken.special && !var_cfc38d5860d824a9) {
      continue;
    }

    if(chicken.var_ed7b368e7cdc57d2 == 0 && !var_cfc38d5860d824a9) {
      continue;
    }

    chicken function_5f1cfa83192ddc65();
  }
}

function private function_3d6efafc07468d96() {
  self notify(#"hash_15ff69352b999983");
  self endon(#"hash_15ff69352b999983");
  msg = utility::waittill_any_return("death", "disconnect", "laststand");
  var_cfc38d5860d824a9 = 0;

  if(msg == "laststand" && self.ztron.var_8487be91b45f17c5) {
    thread function_3d6efafc07468d96();
    return;
  } else if(msg == "death" || msg == "disconnect") {
    var_cfc38d5860d824a9 = 1;
  }

  function_2af6c4919b45de97(var_cfc38d5860d824a9);
}

function private function_ece805392fec369d() {
  return self.lifetime ?? 0;
}

function function_56174afd2deafca0(Fated, time = 30, var_ed7b368e7cdc57d2 = 1, var_b7f5e49ecc16e85 = 0, var_f75a378d34a18294 = 0, var_4f41655560136ded = 0) {
  profilestart();

  if(!isDefined(self.ztron.chickens)) {
    self.ztron.chickens = [];
  }

  thread function_3d6efafc07468d96();
  model = Fated ? "ztron_fated_chicken" : "ztron_chicken";
  chicken = utility::spawn_model(model, self.origin + (0, 0, 30), self.angles);

  if(!isDefined(chicken)) {
    profilestop();
    return;
  }

  chicken.var_ed7b368e7cdc57d2 = var_ed7b368e7cdc57d2;
  chicken notsolid();
  chicken enablelinkTo();
  chicken forcenetfieldhighlod(1);
  chicken setmoverantilagged(1);
  chicken markkeyframedmover();
  orb = utility::spawn_model("tag_origin", self.origin + (0, 0, 30), self.angles);

  if(!isDefined(orb)) {
    chicken delete();
    profilestop();
    return;
  }

  orb notsolid();
  chicken linkTo(orb);
  chicken.orb = orb;
  chicken.owner = self;
  chicken.var_3323c137c3f19de1 = 1;
  chicken.killcount = 0;
  chicken.team = self.team;
  chicken.special = Fated;
  chicken.weapon = function_1699e3c5c5730d82(self);
  chicken thread function_1ecd1b11f1360d39();

  if(!chicken.special) {
    chicken thread function_f5df1bf6b9db4f49(self);
  }

  if(!var_4f41655560136ded) {
    time = function_ced3baf8f447828a(self, time);
  }

  if(var_f75a378d34a18294) {
    save = spawnStruct();
    save.ref = "ztron_store_chicken_5min";
    save.entity = chicken;
    save.var_c93abd0f18db7640 = &function_ece805392fec369d;
    thread namespace_4b0a1786c7f90781::function_70c11aca4f83fcda(save);
  }

  chicken thread function_27674391a60e5bc(self, time);
  chicken thread function_7e29896a37779d4f(self);
  chicken thread function_20746f1a073a5c00();
  chicken thread function_d5d1529f241960bb();
  chicken thread function_f47ace3260211293();

  if(var_b7f5e49ecc16e85) {
    chicken thread function_997935e5c9771d1f();
  }

  if(Fated) {
    chicken thread function_d5962942419dae8f();
  }

  function_788ac8f58867dd47(chicken);
  chicken thread function_106754af6e624ec0(self);

  if(!isDefined(self.ztron.var_fefb4fe9ce470900)) {
    self.ztron.var_fefb4fe9ce470900 = 0;
  }

  self.ztron.var_fefb4fe9ce470900 += 1;
  stats::setextrascore3(self.ztron.var_fefb4fe9ce470900);
  profilestop();
  return chicken;
}

function function_997935e5c9771d1f() {
  self endon(#"death");

  if(!isDefined(self.lifetime)) {
    return;
  }

  self.var_63c94fe1b2260b34 = 1;
  self.var_818c06f9a89fb0ba = 4;
  self.var_36dfdbd7ab796f0f = 5;
  self.var_7f36f7ec71efe8b1 = 1;
  self.var_cce7c67ea2da8902 = self.lifetime;
  self.var_d165d33ad4f00e17 = self.var_cce7c67ea2da8902;

  while(self.var_cce7c67ea2da8902 >= 0 && !self.var_82806948cff8f56c) {
    wait 1;
    self.var_cce7c67ea2da8902 = self.lifetime;
  }

  self.var_84ad1d867b318609 = 1;
  self.var_63c94fe1b2260b34 = 0;
}

function function_5f1cfa83192ddc65() {
  if(self.special) {
    owner = self.owner;
    self delete();

    if(isPlayer(owner)) {
      owner function_45920a7a5797b159();
    }

    return;
  }

  self notify(#"spin_out");
}

function function_45920a7a5797b159(reset = 1) {
  if(!isDefined(self.ztron.chickens)) {
    return;
  }

  self.ztron.chickens = function_5713d46873b29625(self.ztron.chickens);
  self.var_59393117e387a377 = reset;
  var_bca1077cebed3d7a = self;
  stackindex = 0;

  foreach(chicken in self.ztron.chickens) {
    if(chicken.var_82806948cff8f56c) {
      continue;
    }

    var_bca1077cebed3d7a.var_fcc3a91f6f6c80db = chicken;
    chicken.var_5ee0a880aeee1f9d = var_bca1077cebed3d7a;
    chicken.stackindex = stackindex;
    chicken.var_59393117e387a377 = reset;
    var_bca1077cebed3d7a = chicken;
    stackindex++;
  }
}

function private function_1ecd1b11f1360d39() {
  self notify(#"hash_87b1ef8f2d5eabba");
  self endon(#"hash_87b1ef8f2d5eabba");
  self endon(#"death");
  self useanimtree(#animtree);
  self.animname = "chicken";
  curanim = "idle1";

  while(isDefined(self)) {
    if(self.var_82806948cff8f56c || self.var_872d8089fdf42151) {
      curanim = "up_down";
    } else if(self.ismoving) {
      curanim = "move";
    }

    if(isDefined(self.orb)) {
      self.angles = self.orb.angles;
    }

    thread animation::anim_single_solo(self, curanim);
    waittime = getanimlength(level.scr_anim["chicken"][curanim]);
    utility::waittill_any_timeout(waittime, "anim_interrupt", "spinning_out");
    self stopanimScripted();

    switch (randomint(3)) {
      case 0:
        curanim = "idle1";
        break;
      case 1:
        curanim = "idle2";
        break;
      case 2:
        curanim = "idle3";
        break;
    }
  }
}

function function_42b365e741b732ea(var_a9f2652a24b67b90 = 5) {
  self notify(#"hash_806c55fb8379008e");
  self endon(#"hash_806c55fb8379008e");
  self.ztron.chickens = function_5713d46873b29625(self.ztron.chickens);

  do {
    var_93ad8d7cd29d0d42 = self.ztron.chickens.size;
    var_615c43aaba525a73 = var_93ad8d7cd29d0d42 - var_a9f2652a24b67b90;

    if(var_615c43aaba525a73 > 0) {
      foreach(chicken in self.ztron.chickens) {
        if(chicken.special) {
          continue;
        }

        if(chicken.var_82806948cff8f56c) {
          assertmsg("<dev string:x24>");
          var_615c43aaba525a73--;
          continue;
        }

        chicken function_5f1cfa83192ddc65();
        var_615c43aaba525a73--;
        break;
      }

      function_45920a7a5797b159();
      waitframe();
    }
  }
  while(var_615c43aaba525a73 > 0);
}

function private function_788ac8f58867dd47(chicken) {
  self.ztron.chickens = function_5713d46873b29625(self.ztron.chickens);

  if(chicken.special && self.ztron.chickens.size > 0) {
    arrayinsert(self.ztron.chickens, chicken, 0);
  } else {
    self.ztron.chickens[self.ztron.chickens.size] = chicken;
  }

  function_45920a7a5797b159();

  if(self.ztron.chickens.size == 5) {
    callback::callback(#"hash_6c71d319dc089c27", {
      #player: self, #event: #"sat_doa_fowlfivepiece"});
  }

  if(self.ztron.chickens.size > 5) {
    thread function_42b365e741b732ea();
  }
}

function private function_f5df1bf6b9db4f49(player) {
  self notify(#"hash_8249f5efc9b0c622");
  self endon(#"hash_8249f5efc9b0c622");
  self endon(#"death");
  self waittill(#"spin_out");
  assert(!self.special, "<dev string:x5f>");
  namespace_9b1aa3bb57fcf203::debugmsg("Chicken spinning out");
  self.var_82806948cff8f56c = 1;
  self notify(#"spinning_out");
  self.var_11d4d57853df9333 = 0;
  self.var_5ee0a880aeee1f9d = undefined;

  if(isDefined(player)) {
    self.orb.origin = (self.orb.origin[0], self.orb.origin[1], player.origin[2] + 12);
    player.ztron.chickens[self.stackindex] = undefined;

    if(isint(self.stackindex)) {
      function_cdc669dbc8ea2101(player.ztron.chickens);
    }

    player function_45920a7a5797b159();
    namespace_9b1aa3bb57fcf203::debugmsg("\t chicken owned by player: " + player.ztron.color);
    weapon = function_1699e3c5c5730d82(player);

    if(isnullweapon(weapon)) {
      weapon = self.weapon;
    }

    assert(!isnullweapon(weapon), "<dev string:x8b>");
    self.var_11d4d57853df9333 = randomfloatrange(5, 8);
    self.orb rotatevelocity((0, 180, 0), self.var_11d4d57853df9333);

    while(self.var_11d4d57853df9333 > 0) {
      extrawait = weaponfire(player, weapon);
      interval = 0.15 + extrawait;
      namespace_c6844df2197438db::function_877f67a87f79e14d("chicken_spinout", self.origin, self);
      wait interval;
      self.var_11d4d57853df9333 -= interval;
    }
  }

  playFX(utility::getfx("chicken_explode"), self.origin);
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  namespace_c6844df2197438db::function_877f67a87f79e14d("chicken_death_OS", self.origin);

  if(isDefined(self.orb)) {
    self.orb delete();
  }

  if(isDefined(self)) {
    self delete();
  }
}

function private function_1699e3c5c5730d82(player) {
  weaponLevel = player.ztron.weaponLevel;

  if(level.ztron.var_821569a51a0437ae) {
    if(player.ztron.var_2588c7465d7536b2 & 274877906944) {
      weaponLevel = 2;
    } else if(player.ztron.var_2588c7465d7536b2 & 137438953472) {
      weaponLevel = max(1, weaponLevel);
    }
  }

  if(self.special) {
    if(self.owner namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(3, 2)) {
      weaponLevel = 2;
    } else if(self.owner namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(3, 1)) {
      weaponLevel = max(1, weaponLevel);
    }

    if(player.ztron.var_1e1a895196cdfff7.var_860deaeca058d557) {
      return player.ztron.var_1e1a895196cdfff7.var_860deaeca058d557[weaponLevel];
    }
  }

  if(player.ztron.var_1e1a895196cdfff7.var_b426227aa2f5b2ad) {
    return player.ztron.var_1e1a895196cdfff7.var_b426227aa2f5b2ad[weaponLevel];
  }

  return player.ztron.var_1e1a895196cdfff7.weaponobj[weaponLevel];
}

function private weaponfire(player, weapon) {
  if(self.var_872d8089fdf42151) {
    return 0;
  }

  extrawait = 0;
  angles = (self.angles[0], self.angles[1], 0);

  if(isDefined(player)) {
    if(player.ztron.var_a4c2f70bbc713f98) {
      viewangles = player getplayerangles();
      angles = (viewangles[0], self.angles[1], 0);
    }
  }

  forward = anglesToForward(angles);
  offset = forward * 12 + (0, 0, 20);
  start = self.origin + offset;
  end = start + forward * 256;
  assert(!isnullweapon(weapon), "<dev string:x8b>");

  if(player.ztron.var_1e1a895196cdfff7.var_b154c382310b3535) {
    stacksize = 1;

    if(isDefined(player)) {
      stacksize = player.ztron.chickens.size;
    }

    if(stacksize > player.ztron.var_1e1a895196cdfff7.var_b154c382310b3535 && self.stackindex >= player.ztron.var_1e1a895196cdfff7.var_b154c382310b3535) {
      if(self.special) {
        weapon = player.ztron.var_1e1a895196cdfff7.var_c2e4b5f9b21824c4[player.ztron.weaponLevel];
      } else {
        weapon = player.ztron.var_1e1a895196cdfff7.var_68dc3f96a6b65d1c[player.ztron.weaponLevel];
      }

      assert(isDefined(weapon), "<dev string:xa1>");
    }
  }

  scriptmodelsetweapon(self, weapon);
  namespace_9b1aa3bb57fcf203::debugmsg("\t Chicken Weapon: " + weapon.basename + " start: " + start + " end: " + end);

  if(isDefined(self.owner)) {
    projectile = magicbullet(weapon, start, end, self.owner, self);
  }

  if(isDefined(projectile)) {
    projectile.chicken = self;
  }

  return extrawait;
}

function private function_27674391a60e5bc(player, time) {
  self notify(#"hash_deeffa69cedb13b3");
  self endon(#"hash_deeffa69cedb13b3");
  level endon(#"ztron_game_is_over");
  self endon(#"spinning_out");
  self endon(#"death");

  if(self.special) {
    return;
  }

  self.lifetime = time;

  while(self.lifetime > 0) {
    while(!namespace_bf36a39c10a995db::function_4b0636e7b2fc461f()) {
      waitframe();
      continue;
    }

    wait 1;
    self.lifetime -= 1;
  }

  function_5f1cfa83192ddc65();
}

function private function_7e29896a37779d4f(player) {
  self notify(#"hash_68ef4c0ee8ce031c");
  self endon(#"hash_68ef4c0ee8ce031c");
  self endon(#"death");
  self endon(#"spinning_out");
  player endon(#"disconnect");
  thread function_812972cc94d84d17(player);

  while(true) {
    self waittill(#"chicken_fire");
    weapon = function_1699e3c5c5730d82(player);
    extrawait = weaponfire(player, weapon);
    extrawait += weapon.firetime - 0.05;

    if(extrawait > 0) {
      wait extrawait;
      continue;
    }

    waitframe();
  }
}

function private function_812972cc94d84d17(player) {
  player endon(#"disconnect");
  self endon(#"death");

  while(isDefined(self) && !self.var_82806948cff8f56c) {
    if(isDefined(player.ztron.vehicle)) {
      msg = player.ztron.vehicle utility::waittill_any_timeout(0.1, "weapon_fired", "missile_fire", "heli_bomb_dropped", "death");
    } else {
      msg = player utility::waittill_any_timeout(0.1, "weapon_fired");
    }

    if(isDefined(player.ztron.vehicle) && player.ztron.vehicle.var_36c9b449d0f1069d && (msg == "missile_fire" || msg == "heli_bomb_dropped")) {
      function_be9d7ce58e86fd9b(player);
      continue;
    }

    if(msg == "weapon_fired" && player isshooting()) {
      var_8ca4f32f09590cd3 = level.ztron.var_8a9067aa4cd65369.name == "rail_shooter";

      if(!var_8ca4f32f09590cd3) {
        self notify(#"chicken_fire");
      }
    }
  }
}

function private function_be9d7ce58e86fd9b(player) {
  currenttime = gettime();

  if(!isDefined(self.var_aa725789043e7c4e) || currenttime - self.var_aa725789043e7c4e > 2000) {
    player namespace_394d9d635c80d34::function_22d75d7639272b3(player.ztron.vehicle, self.origin);
    self.var_aa725789043e7c4e = currenttime;
  }
}

function private function_20746f1a073a5c00() {}

function private function_d5d1529f241960bb() {
  self endon(#"death");
  wait 0.25;
  namespace_c6844df2197438db::function_877f67a87f79e14d("chicken_intro_OS", undefined, self);
}

function private function_106754af6e624ec0(player) {
  self notify(#"hash_f7d3d7ce66b68f3f");
  self endon(#"hash_f7d3d7ce66b68f3f");
  self endon(#"death", #"spinning_out");
  player endon(#"disconnect");
  self.var_5ee0a880aeee1f9d.var_59393117e387a377 = 1;
  force = 0;
  var_ac4454a7bf468d9f = 0;
  var_926452512344204d = squared(72);

  while(isDefined(self.var_5ee0a880aeee1f9d)) {
    if(self.var_5ee0a880aeee1f9d.var_59393117e387a377) {
      offset = isDefined(self.var_5ee0a880aeee1f9d.ztron.vehicle) ? 100 : 25;
      self.var_26bdce36543409fc = [];
      self.var_26bdce36543409fc[0] = self.var_5ee0a880aeee1f9d.origin + anglesToForward(self.var_5ee0a880aeee1f9d.angles) * offset * -1;
      self.var_5ee0a880aeee1f9d.var_59393117e387a377 = 0;
      thread function_58a2f9f80b4e7286(self.var_5ee0a880aeee1f9d);
      movetime = 0.2;
      self.orb moveTo(self.var_26bdce36543409fc[0], movetime);
      wait movetime;
    }

    if(isPlayer(self.var_5ee0a880aeee1f9d)) {
      angles = self.var_5ee0a880aeee1f9d getplayerangles();
    } else {
      angles = self.var_5ee0a880aeee1f9d.angles;
    }

    self.orb.angles = (angles[0], angles[1], 0);

    if(self.var_872d8089fdf42151) {
      waitframe();
      continue;
    }

    movetime = 0.04;
    moving = 0;
    var_6e7c34d37edf1d3b = 0;
    var_2f5accac37b9a660 = isDefined(self.var_5ee0a880aeee1f9d.ztron.vehicle) ? 10 : 5;

    if(distancesquared(self.origin, self.var_5ee0a880aeee1f9d.origin) > var_926452512344204d && self.var_26bdce36543409fc.size > 0) {
      var_6e7c34d37edf1d3b = 1;
      moving = 1;
    } else if(self.var_26bdce36543409fc.size > var_2f5accac37b9a660 || self.var_eb733ec80c6ac589 > 0) {
      movetime = function_638d781c402d38e2();
      moving = 1;
    }

    if(self.ismoving != moving) {
      self notify(#"anim_interrupt");
    }

    self.ismoving = moving;
    point = self.var_26bdce36543409fc[0];

    if(self.ismoving && isDefined(point)) {
      self.var_26bdce36543409fc = arrayremove(self.var_26bdce36543409fc, point);

      if(var_6e7c34d37edf1d3b && self.var_26bdce36543409fc.size == 0) {
        offset = isDefined(self.var_5ee0a880aeee1f9d.ztron.vehicle) ? 100 : 25;
        point = vectorNormalize(self.origin - self.var_5ee0a880aeee1f9d.origin) * offset + self.var_5ee0a880aeee1f9d.origin;
      }

      self.orb moveTo(point, movetime);
      wait movetime;
      continue;
    }

    waitframe();
  }
}

function private function_638d781c402d38e2() {
  movetime = 0.04;
  var_60463555c5e9158a = 0;

  if(isPlayer(self.var_5ee0a880aeee1f9d)) {
    self.var_eb733ec80c6ac589 = length2d(self.var_5ee0a880aeee1f9d getnormalizedmovement());
    var_60463555c5e9158a = 1;
  } else if(isDefined(self.var_5ee0a880aeee1f9d.var_eb733ec80c6ac589)) {
    self.var_eb733ec80c6ac589 = self.var_5ee0a880aeee1f9d.var_eb733ec80c6ac589;
    var_60463555c5e9158a = 1;
  }

  if(var_60463555c5e9158a) {
    behind = self.var_26bdce36543409fc.size - 5;
    magnitude = clamp(self.var_eb733ec80c6ac589 + behind * 0.2, 0, 1);
    movetime = mapfloat(0, 1, 0.04, 0.2, 1 - magnitude);
  }

  return movetime;
}

function private function_58a2f9f80b4e7286(leader) {
  self notify(#"hash_255da96ad0d29b0a");
  self endon(#"hash_255da96ad0d29b0a");
  self endon(#"death");
  self endon(#"spinning_out");
  var_e8d6037ed42403b6 = isPlayer(leader);

  if(var_e8d6037ed42403b6) {
    leader endon(#"disconnect");
  } else {
    leader endon(#"death");
    leader endon(#"spinning_out");
  }

  waitframe();
  var_4b6ae423904aaa67 = self.origin;

  while(isDefined(leader)) {
    if(self.var_26bdce36543409fc.size <= 10 && distance2dsquared(leader.origin, var_4b6ae423904aaa67) > squared(3) && !leader.inlaststand) {
      var_4b6ae423904aaa67 = leader.origin;

      if(var_e8d6037ed42403b6) {
        zoffset = leader.ztron.var_a4c2f70bbc713f98 ? 10 : 30;
        var_4b6ae423904aaa67 += (0, 0, zoffset);
      }

      self.var_26bdce36543409fc[self.var_26bdce36543409fc.size] = var_4b6ae423904aaa67;
    }

    waitframe();
  }
}

function private function_f47ace3260211293() {
  self notify(#"hash_5d63a9815f3eb514");
  self endon(#"hash_5d63a9815f3eb514");
  self endon(#"death");
  level utility::waittill_any("ztron_game_is_over", "clear_active_item");
  function_5f1cfa83192ddc65();
}

function private function_d5962942419dae8f() {
  self notify(#"hash_f93055d837a68fc1");
  self endon(#"hash_f93055d837a68fc1");
  self endon(#"death", #"spinning_out");

  while(true) {
    var_d58fdb2e9a90197c = randomintrange(720, 1800);

    if(self.owner namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(3, 3)) {
      var_d58fdb2e9a90197c = randomintrange(600, 1800);
    }

    while(var_d58fdb2e9a90197c > 0) {
      while(level.ztron.var_291105dfc6b5a9b8 != 1 || level utility::flag("ztron_round_paused") || !level utility::flag("ztron_round_spawning") || level.hostmigrationtimer) {
        waitframe();
      }

      wait 1;
      var_d58fdb2e9a90197c--;
    }

    self.var_872d8089fdf42151 = 1;
    wait 5;
    roll = randomint(100);
    wait 0.6;

    if(self.owner namespace_8ab6993a2b4bab2::function_c93d5c389d532c34(3, 3)) {
      roll -= 15;
    }

    if(roll < 15) {
      spawnitem = "ztron_golden_egg";
    } else {
      spawnitem = "ztron_egg";
    }

    bundlename = namespace_bf36a39c10a995db::function_71e133b37011bee6(spawnitem);
    offset = (0, 0, self.owner.ztron.var_a4c2f70bbc713f98 ? 10 : 30);
    spot = namespace_52aba2f352ef9408::function_3fe38741460a4a49(self.origin, 80) + offset;
    namespace_bf36a39c10a995db::function_af944a15bb37bdc9(bundlename, self.origin);
    self unlink();
    self.var_872d8089fdf42151 = undefined;
    self.orb.origin = spot;
    self linkTo(self.orb);
    self.origin = self.orb.origin;
    self stopanimScripted();
    self notify(#"anim_interrupt");
    self.owner function_45920a7a5797b159(1);
  }
}

function private function_30149567ccbf022f(item, params) {
  item thread function_5e712e2808c3c9c3();
  item thread function_64d909ced69f1577();
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fidolina_saved");
  namespace_c6844df2197438db::function_877f67a87f79e14d("chicken_intro_OS", item.origin);
}

function private function_c2243f35e77648b2(params) {
  return false;
}

function private function_64d909ced69f1577() {
  self notify(#"hash_a9d6eb37d3381dda");
  self endon(#"hash_a9d6eb37d3381dda");
  self endon(#"death");
  wait 2;
  var_10df1186bf9265d9 = randomint(3) + 1;
  ref = "ztron_big_chicken_0" + var_10df1186bf9265d9;
  var_9c7a163c635cb17b = getxhash(ref);
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(var_9c7a163c635cb17b, 0, 0);
}

function private function_5e712e2808c3c9c3() {
  self notify(#"hash_211d4796efba4f8");
  self endon(#"hash_211d4796efba4f8");
  self endon(#"death");
  self useanimtree(#animtree);
  self.animname = "big_chicken";
  curanim = "dance";

  while(isDefined(self)) {
    thread animation::anim_single_solo(self, curanim);
    waittime = getanimlength(level.scr_anim["big_chicken"][curanim]);
    utility::waittill_any_timeout(waittime, "anim_interrupt", "spinning_out");
  }
}