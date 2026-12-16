/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4330b97331107052.gsc
**********************************************/

#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\mp\killstreaks\white_phosphorus.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\killstreaks\killstreak_shared;
#using scripts\mp\killstreaks\killstreaks;
#using scripts\mp\killstreaks\mapselect;
#using scripts\mp\supers\gas_trap;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\shellshock_utility;

#namespace gas_strike;

function autoexec main() {
  killstreak_shared::registerkillstreakinitfunction(getxhash("gas_strike"), &init);
}

function init() {
  bundle = level.streakglobals.streakbundles["gas_strike"];

  if(!isDefined(bundle)) {
    return;
  }

  killstreaks::registerkillstreak("gas_strike", &function_b6ac6b248211db58);
  level function_f9aee26082ae3cbd();
  level function_5024d96473beb1a9();
  var_392e7de132a8e132 = getgameprops();

  if(!isDefined(var_392e7de132a8e132) && isDefined(bundle.var_88221697cc90f289)) {
    setgameprops(bundle.var_88221697cc90f289);
  }
}

function function_f9aee26082ae3cbd() {
  bundle = level.streakglobals.streakbundles["gas_strike"];
  assert(isDefined(bundle));
  assert(isDefined(bundle.var_3eab8702618b8b9a));
  assert(isDefined(bundle.var_26852a444c9ab969));
  assert(isDefined(bundle.var_9ca50a2c0866771d));
  assert(isDefined(bundle.var_71ffa55409b8284a));
  assert(isDefined(bundle.var_80e39cb1d05ca21d));
  assert(isDefined(bundle.var_1fc48e36dcebec52));
  assert(isDefined(bundle.var_6b14dbea25d14738));
  assert(isDefined(bundle.var_50362ba0610dbe3c));
  assert(isDefined(bundle.var_fe329aa36595ceb9));
  assert(isDefined(bundle.var_21e275bf6bac5d36));
  assert(isDefined(bundle.var_6fd3ff6e072c548f));
  assert(isDefined(bundle.var_c6052f43b051c347));
  assert(isDefined(bundle.deployweaponname));
  level.var_7ad4199154e6fc90 = spawnStruct();
  level.var_7ad4199154e6fc90.height = bundle.var_3eab8702618b8b9a;
  level.var_7ad4199154e6fc90.initialradius = bundle.var_26852a444c9ab969;
  level.var_7ad4199154e6fc90.finalradius = bundle.var_9ca50a2c0866771d;
  level.var_7ad4199154e6fc90.var_8bf4ac2a46c4e331 = bundle.var_71ffa55409b8284a;
  level.var_7ad4199154e6fc90.var_8440257504ad2a6a = bundle.var_80e39cb1d05ca21d;
  level.var_7ad4199154e6fc90.var_6e696a92430968ab = bundle.var_1fc48e36dcebec52;
  level.var_7ad4199154e6fc90.damage = bundle.var_6b14dbea25d14738;
  level.var_7ad4199154e6fc90.var_726d42bed223854d = bundle.var_50362ba0610dbe3c;
  level.var_7ad4199154e6fc90.damageperiod = bundle.var_fe329aa36595ceb9;
  level.var_7ad4199154e6fc90.var_b77bec7fa4a6a65b = bundle.var_21e275bf6bac5d36;
  level.var_7ad4199154e6fc90.var_c57316ce07ad6a5e = bundle.var_6fd3ff6e072c548f * 1000;
  level.var_7ad4199154e6fc90.vfx = bundle.var_c6052f43b051c347;
  level.var_7ad4199154e6fc90.deployweaponname = bundle.deployweaponname;
  level.var_7ad4199154e6fc90.bundleid = function_43b5ed5a14a56573(#"scriptbundle_killstreak", bundle.var_d80db24c90d421fb);
  killstreaks::registerkillstreakdamagedealingweapon("gas_strike", bundle.var_8bae5fdc06d1dc42, #"large");
  level.var_d438783f59bffaed = spawnStruct();
  level.var_d438783f59bffaed.projectile = bundle.var_8bae5fdc06d1dc42;
}

function function_b6ac6b248211db58(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(level.var_d438783f59bffaed.active) {
    return false;
  }

  bundle = level.streakglobals.streakbundles["gas_strike"];
  streakinfo.weaponname = bundle.deployweaponname;

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return false;
    }
  }

  if(!isDefined(streakinfo.locationoverride)) {
    deployresult = killstreakdeploy::streakdeploy_doweaponswitchdeploy(streakinfo, makeweapon(level.var_7ad4199154e6fc90.deployweaponname), 1, &function_fcfdcc569faf906d);

    if(!deployresult) {
      return false;
    }
  }

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      return false;
    }
  }

  useresult = function_9bd0974391dd97ac(streakinfo);

  if(!useresult) {
    return false;
  }

  var_7478b2ef0fec03b1 = bundle.usedsplashref;

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    self thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](var_7478b2ef0fec03b1, self);
  }

  killstreak_utility::function_e4f54128963e182(level.var_d438783f59bffaed.projectile);
  return true;
}

function function_f46cb2655e856aa1(location, startradius, finalradius, owner) {
  level.var_d438783f59bffaed.var_6361f46951e07425 = spawn("script_model", (location[0], location[1], startradius));
  level.var_d438783f59bffaed.var_6361f46951e07425.hidden = 0;
  level.var_d438783f59bffaed.var_6361f46951e07425 setotherent(owner);
  setomnvar("ui_gas_strike_ent", level.var_d438783f59bffaed.var_6361f46951e07425);
  setomnvar("gas_strike_xhash_asset_idx", level.var_7ad4199154e6fc90.bundleid);
}

function function_e9774827007eccf(var_6361f46951e07425, radius) {
  decrement = var_6361f46951e07425.origin[2] - radius;
  var_6361f46951e07425.origin -= (0, 0, decrement);
}

function function_fcfdcc569faf906d(streakinfo) {
  mapselect::function_74e31405d43e142(0, 0, "circle_marker", 0, undefined, level.var_7ad4199154e6fc90.finalradius);
  return true;
}

function function_9bd0974391dd97ac(streakinfo) {
  location = function_b20e2f785b1788e6(streakinfo);

  if(!isDefined(location)) {
    return false;
  }

  startradius = streakinfo.var_6f4deb730c0e1d9c ?? level.var_7ad4199154e6fc90.initialradius;
  finalradius = streakinfo.var_c3c4d1c2e7d20554 ?? level.var_7ad4199154e6fc90.finalradius;
  var_8bf4ac2a46c4e331 = streakinfo.var_bc066946c94c8f21 ?? level.var_7ad4199154e6fc90.var_8bf4ac2a46c4e331;
  var_8440257504ad2a6a = streakinfo.var_13d48fdb8c265002 ?? level.var_7ad4199154e6fc90.var_8440257504ad2a6a;
  level.var_d438783f59bffaed.circle = spawn("script_model", location);
  level.var_d438783f59bffaed.circle.streakinfo = streakinfo;
  level.var_d438783f59bffaed.circle setentityowner(self);
  level.var_d438783f59bffaed.circle.origin = (location[0], location[1], 0);
  level.var_d438783f59bffaed.circle.radius = startradius;
  level.var_d438783f59bffaed.owner = self;
  level.var_d438783f59bffaed.active = 1;
  level.var_d438783f59bffaed function_f46cb2655e856aa1(location, startradius, finalradius, level.var_d438783f59bffaed.owner);
  level.var_d438783f59bffaed.circle thread function_a8b2786f5ae383f5();
  level thread function_f4547072f340b76d(startradius, finalradius, var_8bf4ac2a46c4e331, var_8440257504ad2a6a);
  var_df09b0750237d451 = spawnbrcircle(location[0], location[1], startradius);
  var_df09b0750237d451 brcirclemoveTo(location[0], location[1], finalradius, var_8bf4ac2a46c4e331);
  level thread function_d44597fa99e07b82(var_8bf4ac2a46c4e331, var_8440257504ad2a6a, var_df09b0750237d451);
  return true;
}

function function_d44597fa99e07b82(var_8bf4ac2a46c4e331, var_8440257504ad2a6a, var_df09b0750237d451) {
  var_dfac704f421c92f4 = var_8bf4ac2a46c4e331 + var_8440257504ad2a6a;
  wait var_dfac704f421c92f4;
  var_df09b0750237d451 delete();
  level notify(#"hash_94cdd40f23e6a0d9");
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: level.var_d438783f59bffaed.circle.streakinfo
  });
  level destroyemitters(level.var_d438783f59bffaed.var_bef2e5d7bf7de22d);
  level destroyemitters(level.var_d438783f59bffaed.var_137562ebdc0e6fad);
  level destroyemitters(level.var_d438783f59bffaed.var_4e98ba413523b69f);
  level destroyemitters(level.var_d438783f59bffaed.var_514ad9e62df907ad);
  level.var_d438783f59bffaed.active = 0;
  level.var_d438783f59bffaed.var_6361f46951e07425 delete();
}

function function_f4547072f340b76d(startradius, endradius, var_8bf4ac2a46c4e331, var_8440257504ad2a6a) {
  level endon(#"game_ended");
  level endon(#"hash_94cdd40f23e6a0d9");
  wait 0.1;
  starttime = var_8bf4ac2a46c4e331;
  var_4478e41eb0e8866b = startradius - endradius;

  while(true) {
    if(var_8bf4ac2a46c4e331 > 0) {
      pct = var_8bf4ac2a46c4e331 / starttime;
      level.var_d438783f59bffaed.circle.radius = endradius + var_4478e41eb0e8866b * pct;
      level.var_d438783f59bffaed function_e9774827007eccf(level.var_d438783f59bffaed.var_6361f46951e07425, level.var_d438783f59bffaed.circle.radius);
      var_8bf4ac2a46c4e331 -= level.framedurationseconds;
    }

    waitframe();
  }
}

function function_415bc011722768c6(startradius, endradius, var_8bf4ac2a46c4e331, var_8440257504ad2a6a) {
  level endon(#"game_ended");
  level endon(#"hash_94cdd40f23e6a0d9");
  level.var_d438783f59bffaed.var_bef2e5d7bf7de22d = spawnentsincircle(level.var_d438783f59bffaed.circle.origin, level.var_d438783f59bffaed.circle.radius, 35);
  level.var_d438783f59bffaed.var_137562ebdc0e6fad = spawnentsincircle(level.var_d438783f59bffaed.circle.origin, level.var_7ad4199154e6fc90.initialradius * 1.25, 35);
  level.var_d438783f59bffaed.var_4e98ba413523b69f = spawnentsincircle(level.var_d438783f59bffaed.circle.origin, level.var_7ad4199154e6fc90.initialradius * 1.75, 35);
  level.var_d438783f59bffaed.var_514ad9e62df907ad = spawnentsincircle(level.var_d438783f59bffaed.circle.origin, level.var_7ad4199154e6fc90.initialradius * 2.25, 35);
  wait 0.1;
  function_246c243d0545fd1a(level.var_d438783f59bffaed.var_bef2e5d7bf7de22d);
  function_246c243d0545fd1a(level.var_d438783f59bffaed.var_137562ebdc0e6fad);
  function_246c243d0545fd1a(level.var_d438783f59bffaed.var_4e98ba413523b69f);
  function_246c243d0545fd1a(level.var_d438783f59bffaed.var_514ad9e62df907ad);
  starttime = var_8bf4ac2a46c4e331;
  var_f9025f5baadbf04b = 5;
  var_4478e41eb0e8866b = startradius - endradius;

  while(true) {
    if(var_8bf4ac2a46c4e331 > 0) {
      pct = var_8bf4ac2a46c4e331 / starttime;
      level.var_d438783f59bffaed.circle.radius = endradius + var_4478e41eb0e8866b * pct;
      level.var_d438783f59bffaed function_e9774827007eccf(level.var_d438783f59bffaed.var_6361f46951e07425, level.var_d438783f59bffaed.circle.radius);
      var_8bf4ac2a46c4e331 -= level.framedurationseconds;
      updateemitterpositions(level.var_d438783f59bffaed.circle.origin, level.var_d438783f59bffaed.circle.radius, level.var_d438783f59bffaed.var_bef2e5d7bf7de22d);
    }

    if(var_f9025f5baadbf04b <= 0) {
      function_f87dbcadd617b68c(level.var_d438783f59bffaed.var_bef2e5d7bf7de22d);
      function_f87dbcadd617b68c(level.var_d438783f59bffaed.var_137562ebdc0e6fad);
      function_f87dbcadd617b68c(level.var_d438783f59bffaed.var_4e98ba413523b69f);
      function_f87dbcadd617b68c(level.var_d438783f59bffaed.var_514ad9e62df907ad);
      var_f9025f5baadbf04b = 5;
      wait 0.1;
      function_246c243d0545fd1a(level.var_d438783f59bffaed.var_bef2e5d7bf7de22d);
      function_246c243d0545fd1a(level.var_d438783f59bffaed.var_137562ebdc0e6fad);
      function_246c243d0545fd1a(level.var_d438783f59bffaed.var_4e98ba413523b69f);
      function_246c243d0545fd1a(level.var_d438783f59bffaed.var_514ad9e62df907ad);
    }

    var_f9025f5baadbf04b -= level.framedurationseconds;
    waitframe();
  }
}

function function_246c243d0545fd1a(emitters) {
  for(i = 0; i < emitters.size; i++) {
    playFXOnTag(level._effect["vfx_gas_ring_puffy"], emitters[i], "tag_origin");
  }
}

function spawnentsincircle(center, radius, steps) {
  emitters = [];
  stepdegrees = 360 / steps;

  for(i = 0; i < steps; i++) {
    angle = stepdegrees * i;
    y = sin(angle) * radius;
    x = cos(angle) * radius;
    groundpos = center + (x, y, 0);
    emitters[i] = spawn("script_model", groundpos);
    emitters[i] setModel("tag_origin");
    emitters[i].origin = groundpos;
    emitters[i].angles = (0, angle + 180, 0);
  }

  return emitters;
}

function updateemitterpositions(center, newradius, emitters) {
  count = emitters.size;
  stepdegrees = 360 / count;

  for(i = 0; i < count; i++) {
    angle = stepdegrees * i;
    y = sin(angle) * newradius;
    x = cos(angle) * newradius;
    groundpos = center + (x, y, 0);
    emitters[i].origin = groundpos;
    emitters[i].angles = (0, angle + 180, 0);
  }
}

function function_f87dbcadd617b68c(emitters) {
  for(i = 0; i < emitters.size; i++) {
    if(isDefined(emitters[i])) {
      stopFXOnTag(level._effect["vfx_gas_ring_puffy"], emitters[i], "tag_origin");
    }
  }
}

function destroyemitters(emitters) {
  for(i = 0; i < emitters.size; i++) {
    if(isDefined(emitters[i])) {
      stopFXOnTag(level._effect["vfx_gas_ring_puffy"], emitters[i], "tag_origin");
      emitters[i] delete();
    }
  }
}

function function_5024d96473beb1a9() {
  level._effect["vfx_gas_ring_puffy"] = loadfxasset(level.var_7ad4199154e6fc90.vfx);
}

function function_ada3eca343dfee0b() {
  level endon(#"game_ended");
  level endon(#"hash_94cdd40f23e6a0d9");
  circle = self;

  while(true) {
    waitframe();
    center = (circle.origin[0], circle.origin[1], 0);
    line(center, center + (0, 0, 5000), (1, 1, 0), 1, 1, 1);
    cylinder(center, center + (0, 0, 5000), circle.radius, (1, 1, 0), 1, 1);
  }
}

function function_a8b2786f5ae383f5() {
  level endon(#"game_ended");
  level endon(#"hash_94cdd40f23e6a0d9");
  damagetick = level.var_7ad4199154e6fc90.damage;
  var_2018719f1f199d0c = level.var_7ad4199154e6fc90.var_726d42bed223854d;

  while(true) {
    radiussquared = level.var_d438783f59bffaed.circle.radius * level.var_d438783f59bffaed.circle.radius;
    currenttime = gettime();

    foreach(player in level.players) {
      if(!(isDefined(player) && isDefined(player.origin))) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(!level.var_d438783f59bffaed.owner player_utility::isenemy(player)) {
        continue;
      }

      if(distance2dsquared(level.var_d438783f59bffaed.circle.origin, player.origin) >= radiussquared) {
        if(currenttime - player.lastspawntime < level.var_7ad4199154e6fc90.var_c57316ce07ad6a5e) {
          continue;
        }

        if(!isDefined(player.perks["specialty_gas_immunity"])) {
          if(isDefined(player.perks["specialty_gas_grenade_resist"])) {
            player dodamage(var_2018719f1f199d0c, player.origin, level.var_d438783f59bffaed.owner, level.var_d438783f59bffaed.circle, "MOD_TRIGGER_HURT", level.var_d438783f59bffaed.projectile);
          } else {
            player dodamage(damagetick, player.origin, level.var_d438783f59bffaed.owner, level.var_d438783f59bffaed.circle, "MOD_TRIGGER_HURT", level.var_d438783f59bffaed.projectile);
          }
        }

        if(!isDefined(player.perks["specialty_hallucination_immunity"])) {
          if(!player.var_955518e3fd692fbd) {
            player thread function_2784be45c88f07fe();
          }
        }
      }
    }

    wait level.var_7ad4199154e6fc90.damageperiod;
  }
}

function function_2784be45c88f07fe() {
  self notify("d34858705883798c");
  self endon("d34858705883798c");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self.var_955518e3fd692fbd = 1;
  childthread function_f3bf1eea0ce171b7();
  function_bcea4ea5717aad7e();
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_7b49a1b0fa12428c"][#"hash_fafb93cf2eff0b4b"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](level.streakglobals.streakbundles["gas_strike"]);
  }

  childthread function_e4fcae43cfa6ae68();
}

function function_f3bf1eea0ce171b7() {
  waitmsg = utility::waittill_any_timeout(level.var_7ad4199154e6fc90.var_6e696a92430968ab, "death");
  var_b3f6beb774e6fffb = waitmsg == "death";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_7b49a1b0fa12428c"][#"hash_f00f78b8f103a397"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](level.streakglobals.streakbundles["gas_strike"]);
  }

  function_a7b4913761adc9b();
  self.var_955518e3fd692fbd = 0;
}

function function_e4fcae43cfa6ae68() {
  while(self.var_955518e3fd692fbd) {
    gas_trap::function_ecdaac79558cbea0(level.var_d438783f59bffaed.owner);
  }
}

function function_bcea4ea5717aad7e() {
  bundle = level.streakglobals.streakbundles["gas_strike"];
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_382df7654f0561bd"]]]({
    #postfxbundlename: bundle.var_a07a5f015d0081ef ?? % "cer_hallucination_gas"}, 1, 1);
  shellshock_utility_cpmp::_shellshock(%"gas_grenade_light_full_movement_mp", #"gas", 7, 0);
}

function function_a7b4913761adc9b() {
  bundle = level.streakglobals.streakbundles["gas_strike"];
  [[level.sharedfuncs[#"fullscreenfx"][#"hash_494b07757cd511a5"]]]({
    #postfxbundlename: bundle.var_a07a5f015d0081ef ?? % "cer_hallucination_gas"});

  if(!self.var_955518e3fd692fbd) {
    return;
  }
}

function function_2e2251606a04976f() {
  gas_trap::function_b40b196978589f78(0);
  childthread gas_trap::function_cb34c58ba3ad40fb(level.var_d438783f59bffaed.owner, 0);
  white_phosphorus::enableloopingcoughaudio();
}

#using_animtree("script_model");

function function_b885089bc25f1d63() {
  level.scr_animtree["gas_strike"] = #animtree;
  level.scr_anim["gas_strike"]["flyby"] = % mp_alfa10_flyin;
}

function function_b20e2f785b1788e6(streakinfo) {
  var_8224dc8ea3556e1e = undefined;

  if(!isDefined(streakinfo.locationoverride)) {
    mappointinfo = undefined;
    directionalselection = 0;
    self setsoundsubmix("mp_killstreak_overlay");
    mappointinfo = mapselect::function_ec95e9f1b6d329fb(streakinfo, undefined, directionalselection);

    if(!isDefined(mappointinfo)) {
      return;
    }

    self clearsoundsubmix("mp_killstreak_overlay");
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");

    if(!inmapbounds(mappointinfo[0].location)) {
      printtoscreen2d(1000, 500, "<dev string:x24>", (1, 1, 1), 3, 150);

      return;
    }

    var_8224dc8ea3556e1e = mappointinfo[0].location;
  } else {
    var_8224dc8ea3556e1e = streakinfo.locationoverride;
  }

  var_8224dc8ea3556e1e = getclosestpointonnavmesh(var_8224dc8ea3556e1e);
  self notify(#"successful_fire");
  return var_8224dc8ea3556e1e;
}

function inmapbounds(point) {
  var_ece1326a54ace52f = 250;
  contents = physics_createcontents(["physicscontents_trigger"]);
  results = physics_spherecast(point, point, var_ece1326a54ace52f, contents, undefined, "physicsquery_all", undefined, 1);

  foreach(result in results) {
    ent = result["entity"];

    if(isDefined(ent) && ent.targetname == "OutOfBounds") {
      return false;
    }
  }

  return true;
}