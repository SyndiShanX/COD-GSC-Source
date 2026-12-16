/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3dd4276fd1dbbd5e.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades_energy_mine.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\zombie_base\zombie_base_dismemberment.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\entityheadicons;
#using scripts\mp\supers;

#namespace namespace_6c6e094bd905d79d;

function private autoexec __init__system__() {
  system::register(#"hash_d7514c631e560ea", undefined, &function_e824124c91f597e2, undefined);
}

function function_e824124c91f597e2() {
  if(!level.var_1dff0459b58198e9) {
    return;
  }

  level.var_4d9d577c9d55e314 = throttle::throttle_initialize("energy_mine_carousel", 2, level.framedurationseconds ?? 0.1);
  level._effect["energy_mine_sm"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_idle_sm");
  level._effect["energy_mine_sm_explo"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_explo_sm");
  level._effect["energy_mine_split"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_deleting_cover");
  level._effect["energy_mine_carousel"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_idle_base");
  level._effect["energy_mine_carousel_explo"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_explo_base");
  level._effect["energy_mine_spire"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_spire_projectiles");
  level._effect["energy_mine_spire_flash"] = loadfxasset("vfx_t10_gameplay_zm_fld_energy_mine_projectiles_emit_flash");
  level.var_1396219cb00cd905 = [];
  callback::add(#"player_connect", &function_23d282e90609c60c);
  callback::add("base_energy_mine_landed", &base_energy_mine_landed);
  callback::add("field_upgrade_edit_notify", &function_d93a558ed06975f3);
  utility::registersharedfunc(#"zombie", #"energy_mine_scatter", &function_d1f13c16d3625ced);
  utility::registersharedfunc(#"zombie", #"energy_mine_spire", &energy_mine_spire);
  utility::registersharedfunc(#"zombie", #"energy_mine_smart_mine", &function_b9923dcdbf9c0f08);
}

function function_23d282e90609c60c(sparams) {
  callback::add("energy_mine_fired", &energy_mine_fired);
}

function base_energy_mine_landed(sparams) {
  if(isPlayer(sparams.player)) {
    if(sparams.player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_siren")) {
      var_2c3d88b57e7c5da3 = spawnStruct();
      var_2c3d88b57e7c5da3.origin = self.origin;
      self.var_2c3d88b57e7c5da3 = var_2c3d88b57e7c5da3;
      attractor = zombie_attractor_manager::add_attractor(var_2c3d88b57e7c5da3, 1, 500, 0, undefined, &function_da44d4725c32bb46, 0, undefined, 1);
      attractor.var_9bc09bc79f28a18e = 1;
      var_2c3d88b57e7c5da3.owner = sparams.player;
      var_2c3d88b57e7c5da3 thread function_f1ea1fb8f65779c9(5);
    }

    if(sparams.player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_recycle")) {
      self.var_212f34c4bfd68c6e = interaction::register_interact(self.origin, 92, &function_9dd0f08c56f3b4f0);
      self.var_212f34c4bfd68c6e interaction::function_316e9b54139e4683(&function_58fdf3c835920880);
      self.var_212f34c4bfd68c6e.var_6fdd2f80be44e1bf = self;
      self.var_212f34c4bfd68c6e.owner = sparams.player;
    }
  }
}

function energy_mine_fired(sparams) {
  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_carousel")) {
    if(isDefined(self.var_5c9d96024495be98) && self.var_5c9d96024495be98.size > 0) {
      foreach(mine in self.var_5c9d96024495be98) {
        function_ea2cb0f1b4637ca7(mine);
      }

      function_d8df69352bfd35b6();
      self notify(#"hash_a89b1b00ca92235e");
      self notify(#"hash_b9ba78ffcf84dc6a");
      callback::callback("energy_mine_carousel_ended", {
        #ref: "super_energy_mine"});
    }

    thread energy_mine_carousel();
    thread function_393eb6b594bd81be();

    if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_siren")) {
      if(!isDefined(self.var_a0fae4fbe4b7dd2c)) {
        self notify(#"hash_cf6eb801aab36302");

        if(isDefined(self.var_a0fae4fbe4b7dd2c)) {
          zombie_attractor_manager::remove_attractor(self.var_a0fae4fbe4b7dd2c);
          self.var_a0fae4fbe4b7dd2c = undefined;
        }

        self.var_a0fae4fbe4b7dd2c = zombie_attractor_manager::add_attractor(self, 1, 500, 0, undefined, &function_da44d4725c32bb46, 0, undefined, 1);
        self.var_a0fae4fbe4b7dd2c.var_9bc09bc79f28a18e = 1;
        self.var_a0fae4fbe4b7dd2c thread function_f1ea1fb8f65779c9(5, self);
      }
    }
  }
}

function function_da44d4725c32bb46(attractor, ai) {
  return isDefined(ai) && ai.aicategory == "normal" && !ai.var_840153567385cc6b;
}

function function_f1ea1fb8f65779c9(duration = 0, player) {
  level endon(#"game_ended");

  if(isPlayer(player)) {
    player endon(#"hash_cf6eb801aab36302");
  }

  if(isDefined(self.origin)) {
    playsoundatpos(self.origin, #"eqp_fug_energymine_alarm_oneshot");
  }

  utility::waittill_any_timeout(duration, "end_siren_attractor");
  zombie_attractor_manager::remove_attractor(self);

  if(isPlayer(player) && isDefined(player.var_a0fae4fbe4b7dd2c)) {
    player.var_a0fae4fbe4b7dd2c = undefined;
  }
}

function function_393eb6b594bd81be() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b9ba78ffcf84dc6a");
  self.var_3d65179b0a499993 = [];

  while(true) {
    var_67c309bc773379da = self.origin;

    if(self isvehicleactive() && isDefined(self.vehicle)) {
      var_67c309bc773379da = self.vehicle.origin;
    }

    zombies = getaiarrayinradius(var_67c309bc773379da, 104);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      zombies = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](zombies, self);
    }

    zombies = sortbydistance(zombies, var_67c309bc773379da);
    self.var_3d65179b0a499993 = zombies;
    throttle::throttle_wait_in_queue(level.var_4d9d577c9d55e314, self);
  }
}

function private function_51bc5c57da854127() {
  level endon(#"game_ended");
  self endon(#"hash_a89b1b00ca92235e");
  self waittill(#"death_or_disconnect");
  mines = self.var_5c9d96024495be98;
  var_901159638986f97d = self.var_901159638986f97d;
  function_d8df69352bfd35b6(mines, var_901159638986f97d);
}

function function_d8df69352bfd35b6(mines, var_901159638986f97d) {
  level endon(#"game_ended");

  if(isPlayer(self) && isDefined(self.var_5c9d96024495be98) && isDefined(self.var_901159638986f97d)) {
    foreach(mine in self.var_5c9d96024495be98) {
      if(isDefined(mine.scriptable)) {
        mine.scriptable freescriptable();
        mine delete();
      }
    }

    self.var_5c9d96024495be98 = [];
    self.var_901159638986f97d delete();
    return;
  }

  if(isDefined(mines) && isDefined(var_901159638986f97d)) {
    foreach(mine in mines) {
      mine.scriptable freescriptable();
      mine delete();
    }

    var_901159638986f97d delete();
  }
}

function energy_mine_carousel() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_b9ba78ffcf84dc6a");
  thread function_51bc5c57da854127();
  nummines = 3;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
    nummines++;
  }

  anglestep = int(360 / nummines);
  var_191ddd823e275324 = spawn("script_model", self.origin);
  var_191ddd823e275324 setModel("tag_origin");
  var_5c9d96024495be98 = [];
  var_87a1157d14c160d3 = 0;

  for(i = 0; i < nummines; i++) {
    mine = spawn("script_model", self.origin);
    mine setModel("tag_origin");
    playFXOnTag(utility::getfx("energy_mine_carousel"), mine, "tag_origin");
    var_d50054fc3bb38f83 = spawnscriptable("super_energymine_ball", mine.origin);
    var_d50054fc3bb38f83 scriptablesetparententity(mine);
    mine.scriptable = var_d50054fc3bb38f83;
    mine.scriptable setscriptablepartstate("audio", "planted");
    mine.team = self.team;
    var_54690619157b5666 = function_dfbb94c411dbcae2(var_191ddd823e275324.origin, 72, var_87a1157d14c160d3);
    var_54690619157b5666 -= mine.origin;
    mine linkTo(var_191ddd823e275324, "tag_origin", var_54690619157b5666, (0, 0, 0));
    var_5c9d96024495be98[var_5c9d96024495be98.size] = mine;
    var_87a1157d14c160d3 += anglestep;
    mine callback::callback("energy_mine_subtype_landed", {
      #subtype: "carousel", #ref: "super_energy_mine", #player: self
    });
  }

  var_c5ca2dc4ca0d2b77 = 0;
  var_98ea319d81b47c45 = 5;
  var_191ddd823e275324.origin = (self.origin[0], self.origin[1], self.origin[2] + 32);
  self.var_901159638986f97d = var_191ddd823e275324;
  self.var_5c9d96024495be98 = var_5c9d96024495be98;

  for(var_6379ef2852dd13c7 = gettime(); self.var_5c9d96024495be98.size > 0; var_6379ef2852dd13c7 = gettime()) {
    waitframe();

    if(self isvehicleactive() && isDefined(self.vehicle)) {
      var_191ddd823e275324.origin = (self.vehicle.origin[0], self.vehicle.origin[1], self.vehicle.origin[2] + 64);
      var_191ddd823e275324.angles = (var_191ddd823e275324.angles[0], var_191ddd823e275324.angles[1] + 5, var_191ddd823e275324.angles[2]);
    } else if(self isonascender()) {
      var_46e46e7e7783a5e4 = self getvelocity();
      var_46e46e7e7783a5e4 = vectorNormalize(var_46e46e7e7783a5e4);
      var_46e46e7e7783a5e4 *= 32;
      var_191ddd823e275324.origin = (self.origin[0] + var_46e46e7e7783a5e4[0], self.origin[1] + var_46e46e7e7783a5e4[1], self.origin[2] + var_46e46e7e7783a5e4[2] + 32);
      var_191ddd823e275324.angles = (var_191ddd823e275324.angles[0], var_191ddd823e275324.angles[1] + 5, var_191ddd823e275324.angles[2]);
    } else {
      var_191ddd823e275324.origin = (self.origin[0], self.origin[1], self.origin[2] + 32);
      var_191ddd823e275324.angles = (var_191ddd823e275324.angles[0], var_191ddd823e275324.angles[1] + 5, var_191ddd823e275324.angles[2]);
    }

    if(isDefined(self.var_3d65179b0a499993) && self.var_3d65179b0a499993.size > 0) {
      if(gettime() - var_6379ef2852dd13c7 > 1000 || gettime() - var_6379ef2852dd13c7 == 0) {
        self.var_5c9d96024495be98 = sortbydistance(self.var_5c9d96024495be98, self.var_3d65179b0a499993[0].origin);
        var_123d6a6e2fdc8164 = self.var_5c9d96024495be98[0];
        self.var_5c9d96024495be98 = arrayremove(self.var_5c9d96024495be98, var_123d6a6e2fdc8164);
        thread function_ea2cb0f1b4637ca7(var_123d6a6e2fdc8164);
      }
    }
  }

  wait 1;
  var_191ddd823e275324 delete();

  if(!isDefined(self)) {
    return;
  }

  callback::callback("energy_mine_carousel_ended", {
    #ref: "super_energy_mine"});
  self notify(#"hash_b9ba78ffcf84dc6a");
}

function function_ea2cb0f1b4637ca7(mine) {
  if(!isDefined(mine)) {
    return;
  }

  mine endon(#"death");
  mine namespace_4ace059a22241a23::play_vfx("energy_mine_carousel_explo");
  mine namespace_4ace059a22241a23::play_vfx("energy_mine_sm_explo");

  if(isDefined(mine.scriptable)) {
    mine.scriptable setscriptablepartstate("audio", "tripped");
  }

  wait 0.1;

  if(isPlayer(self) && isDefined(mine.scriptable)) {
    mine.scriptable setscriptablepartstate("audio", "explosion");
    mine childthread namespace_4ace059a22241a23::function_8ad36b9f50d770db(self);
  }

  wait 0.2;

  if(isDefined(mine.scriptable)) {
    mine.scriptable freescriptable();
  }

  if(isDefined(mine)) {
    mine delete();
  }
}

function function_d1f13c16d3625ced(spawnorigin) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(level.energy_mine_scatter_mine_throttle)) {
    level.energy_mine_scatter_mine_throttle = throttle::throttle_initialize("energy_mine_scatter_mine_throttle", 1, level.framedurationseconds);
  }

  playFX(utility::getfx("energy_mine_split"), spawnorigin);
  spawnorigin = (spawnorigin[0], spawnorigin[1], spawnorigin[2] + 32);
  var_a33990d84700b4c8 = "energy_mine_ball_mp_small";
  var_1979ac119f740244 = [];
  var_f43661ca65d55477 = 0;
  nummines = 3;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
    nummines++;
  }

  anglestep = int(360 / nummines);

  for(i = 0; i < nummines; i++) {
    var_75934c3563029d10 = function_dfbb94c411dbcae2(spawnorigin, 256, var_f43661ca65d55477);
    var_46e46e7e7783a5e4 = vectorNormalize(spawnorigin - var_75934c3563029d10);
    var_46e46e7e7783a5e4 *= 256;
    var_1979ac119f740244[var_1979ac119f740244.size] = function_9dd10c3588838afa(spawnorigin, var_46e46e7e7783a5e4, var_a33990d84700b4c8);
    var_f43661ca65d55477 += anglestep;
  }

  foreach(var_a8f2df42df8b58df in var_1979ac119f740244) {
    thread function_e1fb32f80e5bdd56(var_a8f2df42df8b58df);
  }
}

function private function_ad4d1326048461a7(var_6fdd2f80be44e1bf) {
  var_6fdd2f80be44e1bf endon(#"death");

  if(!isPlayer(self)) {
    if(isDefined(var_6fdd2f80be44e1bf.scriptable)) {
      var_6fdd2f80be44e1bf.scriptable freescriptable();
    }

    if(isDefined(var_6fdd2f80be44e1bf)) {
      var_6fdd2f80be44e1bf delete();
    }

    return;
  }

  var_f6a8fadde02a1385 = namespace_4ace059a22241a23::function_c287671a696a9f67("energy_mine_deploy_limit");

  if(isDefined(var_f6a8fadde02a1385)) {
    var_f6a8fadde02a1385 *= 3;

    if(!isDefined(self.var_895ddef3135379f4)) {
      self.var_895ddef3135379f4 = [];
    }

    self.var_895ddef3135379f4[self.var_895ddef3135379f4.size] = var_6fdd2f80be44e1bf;

    if(self.var_895ddef3135379f4.size > var_f6a8fadde02a1385) {
      var_ff4f266f87210854 = utility::array_get_first_item(self.var_895ddef3135379f4);
      var_ff4f266f87210854.var_ab7ed321b7eab6e3 = 1;
      self.var_895ddef3135379f4 = arrayremove(self.var_895ddef3135379f4, var_ff4f266f87210854);
    }
  }

  var_ea1ecf4f46089b63 = 0.2;
  var_fec056fdf1d8fbe9 = 1;
  var_bac341e41f9c413f = namespace_4ace059a22241a23::function_c287671a696a9f67("energy_mine_ai_proximity_distance");
  var_6fdd2f80be44e1bf namespace_4ace059a22241a23::function_b9fadf90493f85a(self, var_bac341e41f9c413f);
  var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "tripped");

  if(isDefined(var_6fdd2f80be44e1bf)) {
    var_6fdd2f80be44e1bf namespace_4ace059a22241a23::stop_vfx("energy_mine_sm");
    var_6fdd2f80be44e1bf namespace_4ace059a22241a23::play_vfx("energy_mine_sm_explo");
    wait var_ea1ecf4f46089b63;

    if(isPlayer(self)) {
      var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "explosion");
      var_6fdd2f80be44e1bf childthread namespace_4ace059a22241a23::function_8ad36b9f50d770db(self);
    }

    wait var_fec056fdf1d8fbe9;

    if(isDefined(self.var_895ddef3135379f4)) {
      self.var_895ddef3135379f4 = arrayremove(self.var_895ddef3135379f4, var_6fdd2f80be44e1bf);
    }

    var_6fdd2f80be44e1bf.scriptable freescriptable();
    var_6fdd2f80be44e1bf delete();
  }
}

function private function_c62f46831f3f5363() {
  movingplatforminfo = utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo) && isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles)) {
    if(isDefined(self.linkedparent)) {
      self.linkedparent linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
      return;
    }

    self linkTo(movingplatforminfo.groundent, "", movingplatforminfo.localorigin, movingplatforminfo.localangles);
  }
}

function function_7a10dd393b16633a() {
  self endon(#"death");

  if(!isDefined(self)) {
    return;
  }

  offset = (0, 0, 8);
  ent = utility::spawn_tag_origin(self.origin + offset, (0, 0, 0));
  ent show();
  var_d50054fc3bb38f83 = self.scriptable;
  var_d50054fc3bb38f83 scriptableclearparententity();
  waitframe();
  var_d50054fc3bb38f83 scriptablesetparententity(ent);
  ent.scriptable = var_d50054fc3bb38f83;
  ent.scriptable setscriptablepartstate("audio", "planted");
  playFXOnTag(utility::getfx("energy_mine_sm"), ent, "tag_origin");
  return ent;
}

function function_e1fb32f80e5bdd56(var_a8f2df42df8b58df) {
  level endon(#"game_ended");
  var_181b14bb07adf969 = var_a8f2df42df8b58df.origin + (1, 1, 1);
  var_fd3661837ef84f7f = undefined;

  while(true) {
    if(!isDefined(var_a8f2df42df8b58df)) {
      return 0;
    }

    var_9ea2aedbb79faf73 = var_a8f2df42df8b58df utility::function_7c45b71b8e0d3cff();

    if(isDefined(var_9ea2aedbb79faf73)) {
      if(!isDefined(var_fd3661837ef84f7f)) {
        var_fd3661837ef84f7f = var_9ea2aedbb79faf73.worldorigin;
      }

      var_ee9151b9ea94d147 = var_a8f2df42df8b58df.origin - var_181b14bb07adf969;
      var_1217a697fd9e2801 = var_9ea2aedbb79faf73.worldorigin - var_fd3661837ef84f7f;

      if(distancesquared(var_1217a697fd9e2801, var_ee9151b9ea94d147) > 0) {
        var_181b14bb07adf969 = var_a8f2df42df8b58df.origin;
        var_fd3661837ef84f7f = var_9ea2aedbb79faf73.worldorigin;
      } else {
        break;
      }
    } else if(distancesquared(var_a8f2df42df8b58df.origin, var_181b14bb07adf969) > 0) {
      var_181b14bb07adf969 = var_a8f2df42df8b58df.origin;
    } else {
      break;
    }

    wait 0.4;
  }

  waitframe();

  if(!isDefined(var_a8f2df42df8b58df)) {
    return 0;
  }

  newent = var_a8f2df42df8b58df function_7a10dd393b16633a();

  if(!isDefined(newent)) {
    if(isDefined(var_a8f2df42df8b58df.scriptable)) {
      var_a8f2df42df8b58df.scriptable freescriptable();
    }

    if(isDefined(var_a8f2df42df8b58df)) {
      var_a8f2df42df8b58df delete();
    }

    return 0;
  }

  if(isDefined(var_a8f2df42df8b58df)) {
    var_a8f2df42df8b58df delete();
  }

  var_a8f2df42df8b58df = newent;
  var_a8f2df42df8b58df.team = self.team;
  var_a8f2df42df8b58df thread function_c62f46831f3f5363();
  thread function_ad4d1326048461a7(var_a8f2df42df8b58df);
  var_a8f2df42df8b58df callback::callback("energy_mine_subtype_landed", {
    #subtype: "scatter", #ref: "super_energy_mine", #player: self
  });
}

function private function_dfbb94c411dbcae2(center, radius, deg) {
  x = cos(deg);
  x *= radius;
  x += center[0];
  y = sin(deg);
  y *= radius;
  y += center[1];
  z = center[2];
  return (x, y, z);
}

function private function_9dd10c3588838afa(location, var_8eb93aaf975c2c0d, var_bdb5ee0e261f1a32) {
  if(!isPlayer(self)) {
    return;
  }

  var_6fdd2f80be44e1bf = magicgrenademanual(var_bdb5ee0e261f1a32, location, var_8eb93aaf975c2c0d, 99999, self);
  var_6fdd2f80be44e1bf.var_9eb0e951b21fa1ff = 1;
  var_d50054fc3bb38f83 = spawnscriptable("super_energymine_ball_small", var_6fdd2f80be44e1bf.origin);
  var_d50054fc3bb38f83 scriptablesetparententity(var_6fdd2f80be44e1bf);
  var_6fdd2f80be44e1bf.scriptable = var_d50054fc3bb38f83;
  var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "fired");
  var_6fdd2f80be44e1bf.team = self.team;
  return var_6fdd2f80be44e1bf;
}

function energy_mine_spire(spawnorigin) {
  if(!isDefined(self.var_1396219cb00cd905)) {
    self.var_1396219cb00cd905 = [];
  }

  if(!isDefined(spawnorigin)) {
    return;
  }

  offset = (0, 0, 0);
  ent = utility::spawn_tag_origin(spawnorigin + offset, (0, 0, 0));
  ent show();
  var_d50054fc3bb38f83 = spawnscriptable("super_energymine_ball", ent.origin);
  var_d50054fc3bb38f83 scriptableclearparententity();
  ent function_c62f46831f3f5363();
  waitframe();
  var_d50054fc3bb38f83 scriptablesetparententity(ent);
  ent.scriptable = var_d50054fc3bb38f83;
  ent.scriptable setscriptablepartstate("audio", "planted");
  playFXOnTag(utility::getfx("energy_mine_spire"), ent, "tag_origin");
  ent.owner = self;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_siren")) {
    attractor = zombie_attractor_manager::add_attractor(ent, 1, 500, 0, undefined, &function_da44d4725c32bb46, 0, undefined, 1);
    attractor.var_9bc09bc79f28a18e = 1;
    ent thread function_f1ea1fb8f65779c9(5);
  }

  bundle = namespace_4ace059a22241a23::function_1342da225794c0f8();

  if(bundle.var_9526fd5c44eee510 && bundle.headicon_enable) {
    ent.superref = "super_energy_mine";
    ent.team = self.team;
    ent.headiconid = entityheadicons::setheadicon_fieldupgrade(ent, undefined, ent.origin + (0, 0, 70));
  }

  ent.var_70a66aa95cde3b7f = 20;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
    ent.var_70a66aa95cde3b7f = int(ent.var_70a66aa95cde3b7f * 1.33);
  }

  ent.var_2bcaa2e4c1296b = ent.var_70a66aa95cde3b7f;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_recycle")) {
    ent.var_212f34c4bfd68c6e = interaction::register_interact(ent.origin, 92, &function_9dd0f08c56f3b4f0);
    ent.var_212f34c4bfd68c6e interaction::function_316e9b54139e4683(&function_58fdf3c835920880);
    ent.var_212f34c4bfd68c6e.spire = ent;
    ent.var_212f34c4bfd68c6e.owner = self;
  }

  ent callback::callback("energy_mine_subtype_landed", {
    #subtype: "spire", #ref: "super_energy_mine", #player: self
  });
  self.var_1396219cb00cd905[self.var_1396219cb00cd905.size] = ent;
  level.var_1396219cb00cd905[level.var_1396219cb00cd905.size] = ent;

  if(level.var_1396219cb00cd905.size >= 6) {
    var_50c6e5db12d300a7 = 0;
    var_ee0c41f96e7b70e2 = level.var_1396219cb00cd905[0];
    var_3fa4413437815484 = var_ee0c41f96e7b70e2.origin;

    foreach(player in level.players) {
      if(isDefined(player.var_1396219cb00cd905)) {
        foreach(index, spire in player.var_1396219cb00cd905) {
          if(spire == var_ee0c41f96e7b70e2) {
            var_50c6e5db12d300a7 = 1;
            level.var_1396219cb00cd905[0] = undefined;
            function_cdc669dbc8ea2101(level.var_1396219cb00cd905);
            player.var_1396219cb00cd905[index] = undefined;

            if(isint(index)) {
              function_cdc669dbc8ea2101(player.var_1396219cb00cd905);
            }

            if(isDefined(player)) {
              player callback::callback("energy_mine_delay_ended", {
                #var_47c3df8697d4f26: spire, #delay_time: 0, #ref: "super_energy_mine"});
            }

            if(isDefined(var_3fa4413437815484)) {
              playFX(utility::getfx("energy_mine_split"), var_3fa4413437815484);
            }

            if(isDefined(var_ee0c41f96e7b70e2.scriptable)) {
              var_ee0c41f96e7b70e2.scriptable freescriptable();
            }

            if(isDefined(var_ee0c41f96e7b70e2)) {
              var_ee0c41f96e7b70e2 delete();
            }

            break;
          }
        }

        if(var_50c6e5db12d300a7) {
          break;
        }
      }
    }
  }

  if(self.var_1396219cb00cd905.size > 3) {
    var_ee0c41f96e7b70e2 = self.var_1396219cb00cd905[0];
    var_3fa4413437815484 = var_ee0c41f96e7b70e2.origin;
    self.var_1396219cb00cd905[0] = undefined;
    function_cdc669dbc8ea2101(self.var_1396219cb00cd905);
    callback::callback("energy_mine_delay_ended", {
      #var_47c3df8697d4f26: var_ee0c41f96e7b70e2, #delay_time: 0, #ref: "super_energy_mine"});

    if(isDefined(var_3fa4413437815484)) {
      playFX(utility::getfx("energy_mine_split"), var_3fa4413437815484);
    }

    if(isDefined(var_ee0c41f96e7b70e2) && isDefined(var_ee0c41f96e7b70e2.scriptable)) {
      var_ee0c41f96e7b70e2.scriptable freescriptable();
    }

    if(isDefined(var_ee0c41f96e7b70e2)) {
      var_ee0c41f96e7b70e2 delete();
    }
  }

  thread function_f15d679b482a7fe5(ent);
}

function function_e025a8fe8247a9c(origin, zombies) {
  var_5663bc8051ba1404 = 0;
  var_f726d4c25f1fc503 = undefined;

  foreach(index, zombie in zombies) {
    if(var_5663bc8051ba1404 == 0) {
      var_5663bc8051ba1404 = index;
      var_f726d4c25f1fc503 = distance2dsquared(origin, zombie.origin);
      continue;
    }

    distance = distance2dsquared(origin, zombie.origin);

    if(distance < var_f726d4c25f1fc503) {
      var_5663bc8051ba1404 = index;
      var_f726d4c25f1fc503 = distance;
    }
  }

  return zombies[var_5663bc8051ba1404];
}

function function_f15d679b482a7fe5(spire) {
  spire endon(#"death");
  var_f66a5aeff1b71f8c = level.zombie_augments[#"energy_mine_spire"].var_c52236b3c0a6bddc ?? -1;
  start_time = gettime();

  while(spire.var_70a66aa95cde3b7f > 0 && isPlayer(self) && (var_f66a5aeff1b71f8c < 0 || !utility::time_has_passed(start_time, var_f66a5aeff1b71f8c))) {
    zombies = getaiarrayinradius(spire.origin, 600);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      zombies = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](zombies, self);
    }

    var_2f0e7e6815a92743 = getplayersinradius(spire.origin, 600, undefined, 1, [self]);

    foreach(player in var_2f0e7e6815a92743) {
      if(player.team == self.team) {
        continue;
      }

      if(player.var_1136ead1ffb2b240) {
        continue;
      }

      var_f701773818298fb4 = 1;

      if(utility::issharedfuncdefined(#"zm", #"hash_95f8b65e45fc2ef4")) {
        var_f701773818298fb4 = level[[utility::getsharedfunc(#"zm", #"hash_95f8b65e45fc2ef4")]](self, player);
      }

      if(!var_f701773818298fb4) {
        continue;
      }

      zombies[zombies.size] = player;
    }

    if(!isDefined(spire.var_5ee8186680a16125)) {
      foreach(zombie in zombies) {
        if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
          zombies = arrayremove(zombies, zombie);
        } else if(zombie.team == self.team) {
          zombies = arrayremove(zombies, zombie);
        }

        if(zombie.var_75df36ef28a0d2cc && !zombie.var_9686e1897a9ce028) {
          zombies = arrayremove(zombies, zombie);
        }
      }

      if(zombies.size > 0) {
        var_88f817d755d2b49c = function_e025a8fe8247a9c(spire.origin, zombies);

        if(isalive(var_88f817d755d2b49c)) {
          spire.var_5ee8186680a16125 = var_88f817d755d2b49c;
          trace_contents = trace::create_default_contents(1);
          fireorigin = (spire.origin[0], spire.origin[1], spire.origin[2] + 44);
          targetorigin = (spire.var_5ee8186680a16125.origin[0], spire.var_5ee8186680a16125.origin[1], spire.var_5ee8186680a16125.origin[2] + 44);
          traceresults = trace::ray_trace(fireorigin, targetorigin, undefined, trace_contents);

          if(traceresults["fraction"] >= 1) {
            spire thread function_408ce6f1fd290dea(self);
          }
        }
      }
    } else {
      foreach(zombie in zombies) {
        if(zombie zombie_utils::function_bf1464d09f4e4b40()) {
          zombies = arrayremove(zombies, zombie);
          continue;
        }

        if(zombie.team == self.team) {
          zombies = arrayremove(zombies, zombie);
        }
      }

      if(zombies.size > 0) {
        var_88f817d755d2b49c = function_e025a8fe8247a9c(spire.origin, zombies);

        if(isalive(var_88f817d755d2b49c) && spire.var_5ee8186680a16125 != var_88f817d755d2b49c) {
          spire notify(#"hash_73ae9221f8881c95");
          spire.var_5ee8186680a16125 = undefined;
          var_7bbdc3618fd421a4 = 0;
        }
      }

      if(isDefined(spire.var_5ee8186680a16125)) {
        trace_contents = trace::create_default_contents(1);
        fireorigin = (spire.origin[0], spire.origin[1], spire.origin[2] + 44);
        targetorigin = (spire.var_5ee8186680a16125.origin[0], spire.var_5ee8186680a16125.origin[1], spire.var_5ee8186680a16125.origin[2] + 44);
        traceresults = trace::ray_trace(fireorigin, targetorigin, undefined, trace_contents);

        if(traceresults["fraction"] < 1) {
          spire notify(#"hash_73ae9221f8881c95");
          spire.var_5ee8186680a16125 = undefined;
          var_7bbdc3618fd421a4 = 0;
        }
      }

      if(isDefined(spire.var_5ee8186680a16125) && (!isalive(spire.var_5ee8186680a16125) || spire.var_5ee8186680a16125 zombie_utils::function_bf1464d09f4e4b40() || spire.var_5ee8186680a16125.var_1136ead1ffb2b240)) {
        spire notify(#"hash_73ae9221f8881c95");
        spire.var_5ee8186680a16125 = undefined;
        var_7bbdc3618fd421a4 = 0;
      }
    }

    wait 0.5;
  }

  if(isPlayer(self)) {
    self.var_1396219cb00cd905 = arrayremove(self.var_1396219cb00cd905, spire);
    callback::callback("energy_mine_delay_ended", {
      #var_47c3df8697d4f26: spire, #delay_time: 0, #ref: "super_energy_mine"});
  }

  playFX(utility::getfx("energy_mine_split"), spire.origin);
  spire hide();
  wait 1;

  if(isDefined(spire) && isDefined(spire.scriptable)) {
    spire.scriptable freescriptable();
  }

  if(isDefined(spire)) {
    spire delete();
  }
}

function function_408ce6f1fd290dea(player) {
  self notify(#"hash_6fb418106135ae45");
  self endon(#"hash_6fb418106135ae45");
  self endon(#"death");
  self endon(#"hash_73ae9221f8881c95");

  if(!isPlayer(player)) {
    return;
  }

  while(self.var_70a66aa95cde3b7f > 0 && isPlayer(player)) {
    if(isPlayer(player) && isDefined(self.var_5ee8186680a16125)) {
      fireorigin = (self.origin[0], self.origin[1], self.origin[2] + 44);

      if(self.var_5ee8186680a16125.var_d868f31e16e155ae) {
        targetorigin = (self.var_5ee8186680a16125.origin[0], self.var_5ee8186680a16125.origin[1], self.var_5ee8186680a16125.origin[2] + self.var_5ee8186680a16125.var_d868f31e16e155ae);
      } else {
        targetorigin = self.var_5ee8186680a16125.origin;
      }

      var_e36080e56d2441a = self.var_5ee8186680a16125 getboundsmidpoint()[2] * 2 < 60;

      if(var_e36080e56d2441a && targetorigin[2] <= self.origin[2] + 16) {
        targetorigin = (targetorigin[0], targetorigin[1], targetorigin[2] - 16);
      }

      if(self.var_5ee8186680a16125 namespace_b76ff2659823e89d::is_crawling()) {
        targetorigin = (targetorigin[0], targetorigin[1], targetorigin[2] - 32);
      }

      if(self.var_5ee8186680a16125.subclass == "zombie_galileo_drone") {
        targetorigin = (targetorigin[0], targetorigin[1], targetorigin[2] - 44);
      }

      var_f32fbd161ca96e3e = targetorigin - self.origin;
      var_f32fbd161ca96e3e = vectorNormalize(var_f32fbd161ca96e3e);
      var_f32fbd161ca96e3e *= 1500;
      playsoundatpos(fireorigin, #"hash_32b0bea28ed7a727");
      playFX(utility::getfx("energy_mine_spire_flash"), fireorigin);
      projectile = magicgrenademanual("energy_mine_ball_mp_spire", fireorigin, var_f32fbd161ca96e3e, 1, player);
      projectile.var_9eb0e951b21fa1ff = 1;
      projectile.team = player.team;
      projectile.angles = vectortoangles(var_f32fbd161ca96e3e);
      var_e5d0ebd3410923f5 = {};
      player thread function_d9faabe2f6849ca2(projectile, self, var_e5d0ebd3410923f5);
      player thread function_d9faabe2f6849ca2(projectile, self, var_e5d0ebd3410923f5, 1);
      player thread function_74bd26bba3b45c6e(projectile, var_e5d0ebd3410923f5);
    }

    wait 0.5;
  }
}

function function_74bd26bba3b45c6e(projectile, var_e5d0ebd3410923f5) {
  level endon(#"game_ended");

  if(!isPlayer(self)) {
    if(projectile) {
      projectile delete();
    }

    var_e5d0ebd3410923f5 notify(#"hash_896f6af737bdd9ab");
    return;
  }

  wait 1;

  if(isDefined(projectile)) {
    projectile delete();
  }

  var_e5d0ebd3410923f5 notify(#"hash_896f6af737bdd9ab");
}

function function_d9faabe2f6849ca2(projectile, spire, var_e5d0ebd3410923f5, var_3bd6e86eb0bdbb4d) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_e5d0ebd3410923f5 endon(#"hash_896f6af737bdd9ab");

  if(!isPlayer(self)) {
    return;
  }

  var_e187a17d58d88a5f = spire.origin;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  var_1a1c333cb875e7e1 = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);

  if(var_3bd6e86eb0bdbb4d) {
    projectile waittill(#"projectile_impact_player", var_4bb0e1fba6e89f7d);
  } else {
    projectile waittill(#"hash_e50b8c40b03d37fc", var_4bb0e1fba6e89f7d);
  }

  if(isPlayer(var_4bb0e1fba6e89f7d)) {
    if(!isDefined(level.zombie_augments[#"energy_mine_spire"].energyMineSpireFixedPlayerDamage)) {
      level.zombie_augments[#"energy_mine_spire"].energyMineSpireFixedPlayerDamage = namespace_4ace059a22241a23::function_c287671a696a9f67("energyMineSpireFixedPlayerDamage") ?? 20;
    }

    damage = level.zombie_augments[#"energy_mine_spire"].energyMineSpireFixedPlayerDamage;
  } else {
    aicategory = var_4bb0e1fba6e89f7d.aicategory ?? "none";

    switch (aicategory) {
      case #"hash_84fcf5e68d7230b2":
        damage = int(var_1a1c333cb875e7e1 * 1);
        break;
      case #"hash_8c089e813083e510":
        damage = int(var_1a1c333cb875e7e1 * 0.5);
        break;
      case #"hash_7b0e2f2ed84f34":
        damage = int(var_1a1c333cb875e7e1 * 0.25);
        break;
      default:
        damage = int(var_1a1c333cb875e7e1 * 1);
        break;
    }
  }

  if(isalive(var_4bb0e1fba6e89f7d)) {
    if(damage >= var_4bb0e1fba6e89f7d.health && !isPlayer(var_4bb0e1fba6e89f7d)) {
      var_4bb0e1fba6e89f7d val::set("zm_allow_give_super_point", "allow_give_super_point", 0);
      var_4bb0e1fba6e89f7d utility::ent_flag_set("energy_mine_kill");
    }

    sweapon = level.weaponmetadata[%"energy_mine"].weaponobj;
    attacker = var_4bb0e1fba6e89f7d;

    if(isPlayer(self)) {
      attacker = self;
    }

    inflictor = spire ?? attacker;
    var_4bb0e1fba6e89f7d dodamage(damage, projectile.origin, attacker, inflictor, "MOD_UNKNOWN", sweapon, "none", undefined, 1610678272);

    if(isDefined(spire)) {
      spire.var_70a66aa95cde3b7f--;
    }
  }
}

function function_b9923dcdbf9c0f08(var_6fdd2f80be44e1bf) {
  var_6fdd2f80be44e1bf endon(#"death");
  var_f6a8fadde02a1385 = namespace_4ace059a22241a23::function_c287671a696a9f67("energy_mine_deploy_limit");

  if(isDefined(var_f6a8fadde02a1385)) {
    if(!isDefined(self.var_57436ea3d87868a1)) {
      self.var_57436ea3d87868a1 = [];
    }

    self.var_57436ea3d87868a1[self.var_57436ea3d87868a1.size] = var_6fdd2f80be44e1bf;

    if(self.var_57436ea3d87868a1.size > var_f6a8fadde02a1385) {
      var_ff4f266f87210854 = utility::array_get_first_item(self.var_57436ea3d87868a1);

      if(isDefined(var_ff4f266f87210854)) {
        var_ff4f266f87210854.var_ab7ed321b7eab6e3 = 1;
        self.var_57436ea3d87868a1 = arrayremove(self.var_57436ea3d87868a1, var_ff4f266f87210854);
      }
    }
  }

  var_e356b6c51eb4ed14 = level.zombie_augments[#"energy_mine_smart_mine"].var_8d9a010233fba6e4;
  var_bac341e41f9c413f = namespace_4ace059a22241a23::function_c287671a696a9f67("energy_mine_ai_proximity_distance");
  var_807aa119a03e042c = level.zombie_augments[#"energy_mine_smart_mine"].var_baef56261ababad1;

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_frequency_boost")) {
    var_807aa119a03e042c++;
  }

  var_ea1ecf4f46089b63 = 0.6;
  var_6fdd2f80be44e1bf.var_c7744c7f1d42082c = 0;
  var_6fdd2f80be44e1bf.var_a1beafb04690c830 = var_807aa119a03e042c;

  while(var_6fdd2f80be44e1bf.var_c7744c7f1d42082c < var_807aa119a03e042c) {
    var_6fdd2f80be44e1bf namespace_4ace059a22241a23::function_b9fadf90493f85a(self, var_bac341e41f9c413f, var_e356b6c51eb4ed14);

    if(isDefined(var_6fdd2f80be44e1bf.scriptable)) {
      var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "tripped");
    }

    if(var_6fdd2f80be44e1bf.var_c7744c7f1d42082c == var_807aa119a03e042c - 1) {
      var_6fdd2f80be44e1bf namespace_4ace059a22241a23::stop_vfx("energy_mine_stationary");
    }

    var_6fdd2f80be44e1bf namespace_4ace059a22241a23::play_vfx("energy_mine_explosion1");
    wait var_ea1ecf4f46089b63;

    if(isDefined(var_6fdd2f80be44e1bf.scriptable)) {
      var_6fdd2f80be44e1bf.scriptable setscriptablepartstate("audio", "explosion");

      if(var_6fdd2f80be44e1bf.var_c7744c7f1d42082c != var_807aa119a03e042c - 1) {
        var_6fdd2f80be44e1bf.scriptable utility::delaycall(0.2, &setscriptablepartstate, "audio", "planted");
      }
    }

    if(isDefined(var_6fdd2f80be44e1bf)) {
      var_6fdd2f80be44e1bf childthread namespace_4ace059a22241a23::function_8ad36b9f50d770db(self);
    }

    var_6fdd2f80be44e1bf.var_c7744c7f1d42082c++;
    wait 1;
  }

  if(isDefined(var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e)) {
    var_6fdd2f80be44e1bf.var_212f34c4bfd68c6e delete();
  }

  var_6fdd2f80be44e1bf.scriptable freescriptable();
  var_6fdd2f80be44e1bf delete();
}

function function_9dd0f08c56f3b4f0(player) {
  if(isPlayer(player) && self.owner == player && player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_recycle") && player.super.staticdata.ref == "super_energy_mine") {
    if(isDefined(self.var_6fdd2f80be44e1bf) && !self.var_6fdd2f80be44e1bf.tripped) {
      if(isDefined(player.var_57436ea3d87868a1)) {
        if(isDefined(player.var_57436ea3d87868a1) && isDefined(self.var_6fdd2f80be44e1bf)) {
          player.var_57436ea3d87868a1 = arrayremove(player.var_57436ea3d87868a1, self.var_6fdd2f80be44e1bf);
        }

        player function_45a9b3ccf266ad24(self.var_6fdd2f80be44e1bf);

        if(isDefined(self.var_6fdd2f80be44e1bf.origin)) {
          playFX(utility::getfx("energy_mine_split"), self.var_6fdd2f80be44e1bf.origin);
          playsoundatpos(self.var_6fdd2f80be44e1bf.origin, #"eqp_fug_energymine_recycle");
        }

        if(isDefined(self.var_6fdd2f80be44e1bf) && isDefined(self.var_6fdd2f80be44e1bf.scriptable)) {
          self.var_6fdd2f80be44e1bf.scriptable freescriptable();
        }

        if(isDefined(self.var_6fdd2f80be44e1bf)) {
          self.var_6fdd2f80be44e1bf delete();
        }
      }
    } else if(isDefined(self.spire)) {
      if(isDefined(player.var_1396219cb00cd905)) {
        if(isDefined(player.var_1396219cb00cd905) && isDefined(self.spire)) {
          player.var_1396219cb00cd905 = arrayremove(player.var_1396219cb00cd905, self.spire);
        }

        player function_45a9b3ccf266ad24(self.spire);
        playFX(utility::getfx("energy_mine_split"), self.spire.origin);
        playsoundatpos(self.spire.origin, #"eqp_fug_energymine_recycle");

        if(isDefined(self.spire) && isDefined(self.spire.scriptable)) {
          self.spire.scriptable freescriptable();
        }

        if(isDefined(self.spire)) {
          self.spire delete();
        }
      }
    }

    self delete();
  }
}

function function_58fdf3c835920880(usable, player) {
  if(isDefined(player) && isDefined(usable)) {
    if(usable.owner == player) {
      return {
        #var_26bbd300351fde34: 0, #string: &"shared_hintstrings/energy_mine_recycle", #type: "HINT_BUTTON"};
    } else {
      return {
        #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
    }
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
}

function function_45a9b3ccf266ad24(var_b7e295ff6c42e7c1) {
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

  if(!isalive(self) || !isDefined(var_c0c4324d255baab3)) {
    return;
  }

  if(var_c0c4324d255baab3.staticdata.ref != "super_energy_mine") {
    return;
  }

  var_78d242958109c27c = 1;
  var_d532e397ecea6843 = 0;
  var_76ebd6ade9c8fd2b = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_spire"));
  var_1057dcb625b718ca = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_smart_mine"));

  if(isDefined(var_b7e295ff6c42e7c1.var_70a66aa95cde3b7f) && isDefined(var_b7e295ff6c42e7c1.var_2bcaa2e4c1296b)) {
    var_78d242958109c27c = var_b7e295ff6c42e7c1.var_70a66aa95cde3b7f / var_b7e295ff6c42e7c1.var_2bcaa2e4c1296b;
  } else if(var_1057dcb625b718ca) {
    difference = var_b7e295ff6c42e7c1.var_a1beafb04690c830 - var_b7e295ff6c42e7c1.var_c7744c7f1d42082c;
    var_78d242958109c27c = difference / var_b7e295ff6c42e7c1.var_a1beafb04690c830;
  }

  var_857afd4c6e880e88 = supers_mp::issuperready();

  if(!var_857afd4c6e880e88) {
    var_d532e397ecea6843 = supers_mp::getsuperpointsneeded() - supers_mp::getcurrentsuperpoints();
  }

  if(isDefined(self.perks["specialty_overcharge_field_upgrade"])) {
    var_ec53cb5847b1149b = supers_mp::function_7dcdfecb3848b30e();

    if(var_857afd4c6e880e88 && !var_ec53cb5847b1149b) {
      var_d532e397ecea6843 = supers_mp::getsuperpointsneeded() - self.overclockcharge;
    }
  }

  if(var_d532e397ecea6843 != 0) {
    var_56be6c1e4f1762fe = ceil(var_d532e397ecea6843 / level.superpointsmod);
    var_56be6c1e4f1762fe *= var_78d242958109c27c;
    supers_mp::givesuperpoints(var_56be6c1e4f1762fe);
  }
}

function function_d93a558ed06975f3(sparams) {
  if(sparams.superref == "super_energy_mine" && utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"energy_mine_recycle")) {
    foreach(mine in self.var_57436ea3d87868a1) {
      if(!isDefined(mine.var_212f34c4bfd68c6e)) {
        mine.var_212f34c4bfd68c6e = interaction::register_interact(mine.origin, 92, &function_9dd0f08c56f3b4f0);
        mine.var_212f34c4bfd68c6e interaction::function_316e9b54139e4683(&function_58fdf3c835920880);
        mine.var_212f34c4bfd68c6e.var_6fdd2f80be44e1bf = mine;
        mine.var_212f34c4bfd68c6e.owner = self;
      }
    }

    foreach(spire in self.var_1396219cb00cd905) {
      if(!isDefined(spire.var_212f34c4bfd68c6e)) {
        spire.var_212f34c4bfd68c6e = interaction::register_interact(spire.origin, 92, &function_9dd0f08c56f3b4f0);
        spire.var_212f34c4bfd68c6e interaction::function_316e9b54139e4683(&function_58fdf3c835920880);
        spire.var_212f34c4bfd68c6e.spire = spire;
        spire.var_212f34c4bfd68c6e.owner = self;
      }
    }

    return;
  }

  foreach(mine in self.var_57436ea3d87868a1) {
    if(isDefined(mine.var_212f34c4bfd68c6e)) {
      mine.var_212f34c4bfd68c6e delete();
    }
  }

  foreach(spire in self.var_1396219cb00cd905) {
    if(isDefined(spire.var_212f34c4bfd68c6e)) {
      spire.var_212f34c4bfd68c6e delete();
    }
  }
}