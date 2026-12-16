/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dbbe09cc1906d63.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\mp\common\field_upgrades\field_upgrades.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\supers;

#namespace namespace_776b2af7d6f3950;

function private autoexec __init__system__() {
  system::register(#"mary_paris", undefined, undefined, &init);
}

function init() {
  superbundle = field_upgrades::function_1fcc83f10e7752e5("super_mary_paris");

  if(!isDefined(superbundle)) {
    return;
  }

  level._effect["mary_paris_amb"] = loadfxasset("vfx_t10_zm_mister_peeks_body_amb");
  level._effect["mary_paris_spawn"] = loadfxasset("vfx_t10_zm_mister_peeks_spawn");
  level._effect["mary_paris_disappear"] = loadfxasset("vfx_t10_zm_mister_peeks_disappear");
  level._effect["mary_paris_attack_trail"] = loadfxasset("vfx_t10_zm_mister_peeks_moving_trail");
  level._effect["mary_paris_spawn_trail"] = loadfxasset("vfx_t10_zm_mister_peeks_spawn_trail");
  level._effect["mary_paris_impact"] = loadfxasset("vfx_t10_zm_mister_peeks_hit_impact");
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_mary_paris", &function_891cdd995c4b36b0, &function_44e80965c8ae8463, &function_8f9c9909259c9cbf, &function_cfdb71427e89ce4f, undefined, &function_891cdd995c4b36b0);
  callback::add(#"hash_9741c7ee14b21924", &function_f42befff8694ebf1);
  callback::add(#"hash_8a9074faaf7b732f", &on_revived);

  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::add_devgui_command("<dev string:x3a>", "<dev string:x4a>");
  devgui::add_devgui_command("<dev string:x76>", "<dev string:x89>");
  devgui::function_77df7fe7dd273e10();
}

function function_891cdd995c4b36b0() {}

function function_44e80965c8ae8463() {
  if(isDefined(self.var_87e9b1896b9a4e5f)) {
    self.super.staticdata.usetime = self.var_87e9b1896b9a4e5f;
  }
}

function function_8f9c9909259c9cbf() {
  if(isDefined(level.var_926e98bf69477553["super_mary_paris"])) {
    var_266493faa440f098 = level.var_926e98bf69477553["super_mary_paris"].offhandweapon;
    deploysuccess = field_upgrades::function_82a172dd661bf010(var_266493faa440f098, "super_mary_paris");

    if(deploysuccess) {
      currentweapon = self getcurrentweapon();

      if(!currentweapon.isdualwield) {
        utility::function_7c10ea82c1e305b8("wand_fx", "wand_on_mp");
      }

      thread function_e22ab520288a5787();
      return true;
    }
  }

  return false;
}

function function_cfdb71427e89ce4f(fromdeath, attacker) {
  return false;
}

function function_dfea4dcb9882c788(finalpos) {
  if(utility::issharedfuncdefined(#"zombie", #"hash_bad01cbc996e3dba")) {
    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", finalpos)) {
      forward = anglesToForward(self.angles);
      forward = vectorNormalize(forward);
      forward *= 128;
      droppos = self.origin - forward;
      finalpos = getclosestpointonnavmesh(droppos);
    }

    if(!utility::callsharedfunc(#"zombie", #"hash_bad01cbc996e3dba", finalpos)) {
      finalpos = getclosestpointonnavmesh(self.origin);
    }
  }

  return finalpos;
}

function function_e22ab520288a5787() {
  if(!isPlayer(self) || !isalive(self)) {
    return;
  }

  if(isDefined(self.var_fdcbfd6a003e7629)) {
    var_3bfc1a88b1fd428a = (self.var_fdcbfd6a003e7629.origin[0], self.var_fdcbfd6a003e7629.origin[1], self.var_fdcbfd6a003e7629.origin[2] + 4);
    self.var_fdcbfd6a003e7629 thread function_df75122456564c8a(var_3bfc1a88b1fd428a);
  }

  forward = anglesToForward(self.angles);
  forward = vectorNormalize(forward);
  forward *= 128;
  var_a1c71f64fd5808f6 = (self.angles[0], self.angles[1] + 180, self.angles[2]);
  droppos = self.origin + forward;
  var_e3c0c488254efa06 = utility::spawn_model(%"tag_origin", droppos, var_a1c71f64fd5808f6);
  movingplatforminfo = var_e3c0c488254efa06 utility::function_7c45b71b8e0d3cff();

  if(isDefined(movingplatforminfo) && isDefined(movingplatforminfo.groundent) && isDefined(movingplatforminfo.localorigin) && isDefined(movingplatforminfo.localangles) && !movingplatforminfo.groundent vehicle::is_vehicle()) {
    var_e3c0c488254efa06 linkTo(movingplatforminfo.groundent);
  } else {
    var_e3c0c488254efa06 delete();
  }

  finalpoint = getclosestpointonnavmesh(droppos);
  finalpoint = function_dfea4dcb9882c788(finalpoint);
  startpos = (finalpoint[0], finalpoint[1], finalpoint[2] + 256);
  var_9348ab4b28e58ab8 = 0;
  tracecontents = trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1, 0, 1);
  traceresults = trace::ray_trace(finalpoint, startpos, level.players, tracecontents);

  if(traceresults["fraction"] < 1) {
    startpos = traceresults["position"] + (0, 0, -32);
    var_9348ab4b28e58ab8 = 1;
  }

  if(var_9348ab4b28e58ab8) {
    var_33bc801eccfa2774 = distancesquared(startpos, finalpoint);
  }

  var_fdcbfd6a003e7629 = function_91822968828d3804(startpos, var_a1c71f64fd5808f6);
  var_fdcbfd6a003e7629.var_c256a5dce9297dce = 1;

  if(isDefined(var_e3c0c488254efa06)) {
    var_fdcbfd6a003e7629.var_2992f4500b84bf59 = var_e3c0c488254efa06;
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_party_animal")) {
    self playsoundtoplayer("eqp_fug_mus_mary_paris_dance_mix_17s", self, var_fdcbfd6a003e7629);
  } else {
    self playsoundtoplayer("eqp_fug_mus_mary_paris_dance_mix", self, var_fdcbfd6a003e7629);
  }

  if(isDefined(level._effect["mary_paris_spawn_trail"])) {
    var_d8463c532dddccad = playFXOnTag(utility::getfx("mary_paris_spawn_trail"), var_fdcbfd6a003e7629, "tag_origin");
  }

  var_fdcbfd6a003e7629 motionwarpcancel();
  var_33bc801eccfa2774 = 65536;
  droptime = var_33bc801eccfa2774 / 360000;
  droptime *= droptime;
  droptime = clamp(droptime, 0.2, 2);
  var_15ec1da330890eb8 = droptime + 0.15;
  var_fdcbfd6a003e7629 moveTo(finalpoint, droptime, 0.2);
  wait var_15ec1da330890eb8;

  if(isDefined(var_fdcbfd6a003e7629.var_2992f4500b84bf59)) {
    var_fdcbfd6a003e7629.origin = var_fdcbfd6a003e7629.var_2992f4500b84bf59.origin;
    var_fdcbfd6a003e7629.angles = var_a1c71f64fd5808f6;
    var_fdcbfd6a003e7629 linkTo(var_fdcbfd6a003e7629.var_2992f4500b84bf59, "tag_origin", (0, 0, 4), (0, 0, 0));
  }

  if(isDefined(var_d8463c532dddccad)) {
    stopFXOnTag(var_d8463c532dddccad, var_fdcbfd6a003e7629, "tag_origin");
  }

  if(isDefined(level._effect["mary_paris_spawn"])) {
    playFX(level._effect["mary_paris_spawn"], var_fdcbfd6a003e7629.origin);
  }

  if(isDefined(level._effect["mary_paris_blast"])) {
    playFX(utility::getfx("mary_paris_blast"), var_fdcbfd6a003e7629.origin);
  }

  var_82e6ab94f6c4a3f3 = istrue(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_dance_party"));

  if(!var_82e6ab94f6c4a3f3) {
    nearbyenemies = getaiarrayinradius(var_fdcbfd6a003e7629.origin, 256);

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      nearbyenemies = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](nearbyenemies, self);
    }

    foreach(zombie in nearbyenemies) {
      if(isDefined(zombie.team) && zombie.team != self.team) {
        if(zombie.aicategory == "normal") {
          zombie zombie_knockdown::function_6fc167d4a3590991(var_fdcbfd6a003e7629.origin);
          continue;
        }

        if(zombie.aicategory == "special") {
          zombie zombie_stun::stun_ai(2);
        }
      }
    }
  }

  if(isDefined(level._effect["mary_paris_amb"])) {
    playFXOnTag(utility::getfx("mary_paris_amb"), var_fdcbfd6a003e7629, "tag_origin");
  }

  nearbyplayers = getplayersinradius(finalpoint, 512);

  foreach(player in nearbyplayers) {
    player earthquakeforplayer(0.5, 0.75, finalpoint, 512);
  }

  if(!var_82e6ab94f6c4a3f3) {
    wait 1;
  }

  sparams = spawnStruct();
  sparams.misterPeeks = var_fdcbfd6a003e7629;
  callback::callback("mary_paris_started", sparams);

  if(self.var_a8e5d12ea2d63c16) {
    self[[self.var_a8e5d12ea2d63c16]](var_fdcbfd6a003e7629);

    if(!self || self.sessionstate != "playing") {
      if(var_fdcbfd6a003e7629) {
        var_fdcbfd6a003e7629 delete();
      }

      return;
    }
  }

  if(utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_dance_party")) {
    callback::callback("dance_party_started", sparams);
    var_fdcbfd6a003e7629 thread function_e6a660bd7743fd4c(self);
    return;
  }

  var_fdcbfd6a003e7629 thread function_c381382681688be1(self);
}

function function_e6a660bd7743fd4c(player) {
  self endon(#"death");
  self.originalpos = self.origin;
  self.originalangles = self.angles;
  duration = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_201bcdd4eba63761") ?? 10;

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_party_animal")) {
    duration += level.zombie_augments[#"mary_paris_party_animal"].var_444f194b8666c901 ?? 5;
  }

  thread function_15955a244d0d7f8c(player);
  wait duration;
  sparams = spawnStruct();
  sparams.misterPeeks = self;
  player callback::callback("mary_paris_end", sparams);
  player function_f42befff8694ebf1();
  var_3bfc1a88b1fd428a = (self.origin[0], self.origin[1], self.origin[2] + 4);
  function_df75122456564c8a(var_3bfc1a88b1fd428a);
}

function function_3d230fffdb166053(attractor, ai) {
  return isDefined(ai) && (ai.aicategory == "normal" || ai.aicategory == "special") && !ai.var_840153567385cc6b;
}

function function_15955a244d0d7f8c(player) {
  self endon(#"death");
  var_f8c6863208428901 = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_135fb4c9874b80b7") ?? 512;

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_social_butterfly")) {
    var_f8c6863208428901 += var_f8c6863208428901 * (level.zombie_augments[#"mary_paris_social_butterfly"].var_e25ca8b26eaae360 ?? 0.5);
  }

  self.var_c10c9042de077321 = zombie_attractor_manager::add_attractor(self, 1, var_f8c6863208428901, 0, undefined, &function_3d230fffdb166053, 0, undefined, 1);
  self.var_c10c9042de077321.var_9bc09bc79f28a18e = 1;
  var_5da2fc8402b42ed4 = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_3fdab064ed5a0836") ?? 5;
  wait var_5da2fc8402b42ed4;

  if(isDefined(self.var_c10c9042de077321)) {
    zombie_attractor_manager::remove_attractor(self.var_c10c9042de077321);
  }
}

function function_c381382681688be1(player) {
  self endon(#"death");
  self.originalpos = self.origin;
  self.originalangles = self.angles;
  duration = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_201bcdd4eba63761") ?? 10;

  if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_party_animal")) {
    duration += level.zombie_augments[#"mary_paris_party_animal"].var_444f194b8666c901 ?? 5;
  }

  var_a7c29cfa649167e0 = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_30529658626346f6") ?? 256;
  var_8d2325a3c1b80415 = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_fac5194509c03945") ?? 2;
  round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
  zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
  damage = var_8d2325a3c1b80415 * zombie_base_health;
  duration *= 1000;
  start_time = gettime();
  total_time = start_time;
  self.var_226b82e570477802 = start_time;
  thread function_15955a244d0d7f8c(player);
  var_9a6d2d9abe4788c3 = 0;

  while(total_time - start_time < duration && !level.var_215b0c1d0a1d9560) {
    zombies = getaiarrayinradius(self.origin, var_a7c29cfa649167e0);
    var_a6d9f565d71b194f = [];

    foreach(zombie in zombies) {
      if(!zombie zombie_utils::function_bf1464d09f4e4b40() && zombie.aicategory != "boss" && !zombie.var_9759b16e41ec27bf && player.team != zombie.team) {
        var_a6d9f565d71b194f[var_a6d9f565d71b194f.size] = zombie;
      }
    }

    if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
      var_a6d9f565d71b194f = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_a6d9f565d71b194f, player);
    }

    zombies = var_a6d9f565d71b194f;

    if(zombies.size > 0) {
      var_9a6d2d9abe4788c3 = function_ce619cdfb422ed5f(zombies, damage, player, duration);
    } else {
      var_9a6d2d9abe4788c3 = 0;
    }

    if(!var_9a6d2d9abe4788c3) {
      wait 0.2;
    }

    total_time = gettime();
  }

  sparams = spawnStruct();
  sparams.misterPeeks = self;
  player callback::callback("mary_paris_end", sparams);
  player callback::callback("field_upgrade_ended", {
    #ref: "super_mary_paris"});
  wait 1;
  self.isleaving = 1;
  player function_f42befff8694ebf1();
  var_3bfc1a88b1fd428a = (self.origin[0], self.origin[1], self.origin[2] + 4);
  function_df75122456564c8a(var_3bfc1a88b1fd428a);
}

function private function_f42befff8694ebf1(sparams) {}

function private on_revived(sparams) {}

function private function_df75122456564c8a(pos) {
  self endon(#"death");

  if(isDefined(self.var_c10c9042de077321)) {
    zombie_attractor_manager::remove_attractor(self.var_c10c9042de077321);
  }

  if(utility::cointoss()) {
    utility::function_7c10ea82c1e305b8("animation", "leaving1");
  } else {
    utility::function_7c10ea82c1e305b8("animation", "leaving2");
  }

  timeout = 5000;
  state = self getscriptablepartstate("animation");
  lasttime = gettime();
  timenow = gettime();

  while(state != "off" || timenow - lasttime > timeout) {
    timenow = gettime();
    state = self getscriptablepartstate("animation");
    waitframe();
  }

  if(isDefined(self.var_2992f4500b84bf59)) {
    self.var_2992f4500b84bf59 delete();
  }

  self delete();
}

function private function_94c296a9bc53ce5f(zombies) {
  specialzombies = [];
  var_8d475c5850454d68 = [];

  foreach(zombie in zombies) {
    if(isalive(zombie)) {
      if(zombie.aicategory == "special") {
        specialzombies[specialzombies.size] = zombie;
      }

      if(zombie.aicategory == "elite" || zombie.aicategory == "hvt") {
        var_8d475c5850454d68[var_8d475c5850454d68.size] = zombie;
      }
    }
  }

  if(var_8d475c5850454d68.size > 0) {
    zombies = var_8d475c5850454d68;
  }

  if(var_8d475c5850454d68.size == 0 && specialzombies.size > 0) {
    zombies = specialzombies;
  }

  return zombies;
}

function private function_ce619cdfb422ed5f(zombies, damage, player, duration = 0) {
  self endon(#"death");
  var_a7c29cfa649167e0 = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_30529658626346f6") ?? 256;
  var_578d71b7c00fc4ba = field_upgrades::function_5f728868b18ef0c0("super_mary_paris", #"hash_834ffbc68a482dca") ?? 125;
  var_9a6d2d9abe4788c3 = 0;
  currentstate = self getscriptablepartstate("animation");
  var_266493faa440f098 = level.var_926e98bf69477553["super_mary_paris"].offhandweapon;

  if(isDefined(level.weaponmetadata[%"mary_paris"])) {
    if(!isDefined(level.weaponmetadata[%"mary_paris"].weaponobj)) {
      var_266493faa440f098 = makeweapon(level.weaponmetadata[%"mary_paris"].weapon);
      level.weaponmetadata[%"mary_paris"].weaponobj = var_266493faa440f098;
    } else {
      var_266493faa440f098 = level.weaponmetadata[%"mary_paris"].weaponobj;
    }
  }

  if(isDefined(self.var_2992f4500b84bf59)) {
    self unlink();
  }

  if(currentstate != "attack") {
    utility::function_7c10ea82c1e305b8("animation", "idle_to_attack");
  }

  if(isarray(zombies)) {
    if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_apex_hunter")) {
      var_8d2325a3c1b80415 = level.zombie_augments[#"mary_paris_apex_hunter"].var_65626b99be82d688 ?? 3;
      zombies = function_94c296a9bc53ce5f(zombies);
      round_difficulty = namespace_9d8e359c3b1041e5::function_57de0ca2e80536a1(self.origin);
      zombie_base_health = namespace_9d8e359c3b1041e5::function_870440d8340968c0("zombie_base", round_difficulty);
      damage = var_8d2325a3c1b80415 * zombie_base_health;
    }

    var_375c3e35770652f = 0;

    foreach(zombie in zombies) {
      self setscriptablepartstate("particle", "attack");
      targetpos = zombie.origin;

      if(zombie tagexists("head")) {
        targetpos = zombie gettagorigin("head");
      } else {
        targetpos = zombie getcentroid();
      }

      var_929d0623891294a1 = distance2dsquared(targetpos, self.origin);
      attacktime = var_929d0623891294a1 / 360000;
      attacktime *= attacktime;
      attacktime = clamp(attacktime, 0.2, 2);
      var_9f11e6ceea53353d = attacktime + 0.15;
      launchorigin = self.origin;
      rotatetoangle = vectortoangles(targetpos - self.origin);
      rotatetoangle = (rotatetoangle[0] + 45, rotatetoangle[1], rotatetoangle[2]);
      playsoundatpos(self.origin, "eqp_fug_mary_paris_mrpeeks_dash");
      self rotateTo(rotatetoangle, 0.3, 0.1);

      if(isDefined(self.var_2992f4500b84bf59)) {
        self moveTo(targetpos, attacktime / 2, 0.05);

        if(isalive(zombie)) {
          targetpos = zombie.origin;

          if(zombie tagexists("head")) {
            targetpos = zombie gettagorigin("head");
          } else {
            targetpos = zombie getcentroid();
          }
        }

        self moveTo(targetpos, attacktime / 2, 0);
      } else {
        self moveTo(targetpos, attacktime, 0.2);
      }

      wait var_9f11e6ceea53353d;
      params = {
        #zombie: zombie
      };
      player callback::callback("mary_paris_attack_hit", params);
      utility::function_7c10ea82c1e305b8("sound", "attack");

      if(damage < var_578d71b7c00fc4ba) {
        damage = var_578d71b7c00fc4ba;
      }

      if(damage >= zombie.health && !isPlayer(zombie)) {
        zombie utility::ent_flag_init("mary_paris_kill");
        zombie utility::ent_flag_set("mary_paris_kill");
        zombie val::set("insta_kill", "kill_on_damage", 1);
        zombie val::set("zm_allow_give_super_point", "allow_give_super_point", 0);
      }

      zombie dodamage(damage, self.origin, player, self, "MOD_UNKNOWN", var_266493faa440f098, "none", undefined, 1610678272);

      if(!isalive(zombie) && !zombie.var_33df89471a965163) {
        zombie.var_33df89471a965163 = 1;
        v_dir = zombie.origin - launchorigin;
        v_dir = vectorNormalize(v_dir);
        var_24ed309d808c077a = zombie getcorpseentity();

        if(var_375c3e35770652f < 5) {
          if(isDefined(var_24ed309d808c077a)) {
            var_12bed86b076c8833 = clamp(v_dir[0] * 5000, -5000, 5000);
            var_12bed76b076c8600 = clamp(v_dir[1] * 5000, -5000, 5000);
            var_12beda6b076c8c99 = clamp((v_dir[2] + 150) * 5000, 0, 5000);
            v_launch = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
            var_24ed309d808c077a startragdollfromimpact("torso_lower", v_launch);
            var_375c3e35770652f++;
          }
        }
      }

      if(isDefined(level._effect["mary_paris_impact"])) {
        playFX(utility::getfx("mary_paris_impact"), targetpos);
        playsoundatpos(targetpos, "eqp_fug_mary_paris_mrpeeks_attack");
      }

      wait 0.15;

      if(gettime() - self.var_226b82e570477802 >= duration) {
        break;
      }
    }

    if(isDefined(self.var_2992f4500b84bf59)) {
      return_pos = self.var_2992f4500b84bf59.origin;
    } else {
      return_pos = self.originalpos;
    }

    if(zombies.size == 1 && isalive(zombies[0]) && isDefined(zombies[0].origin)) {
      var_da240dd623954f38 = getaiarrayinradius(self.originalpos, var_a7c29cfa649167e0);

      if(utility::issharedfuncdefined(#"zm", #"hash_275603844e04e7ac")) {
        var_da240dd623954f38 = level[[utility::getsharedfunc(#"zm", #"hash_275603844e04e7ac")]](var_da240dd623954f38, player);
      }

      if(player utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"mary_paris_apex_hunter")) {
        var_da240dd623954f38 = function_94c296a9bc53ce5f(var_da240dd623954f38);
      }

      if(var_da240dd623954f38.size == 1 && !var_da240dd623954f38[0] zombie_utils::function_bf1464d09f4e4b40()) {
        return_pos = utility::function_8ae0ea62537eafc5(targetpos, 64);
        return_pos = (return_pos[0], return_pos[1], targetpos[2]);
        var_9a6d2d9abe4788c3 = 1;
      } else {
        var_9a6d2d9abe4788c3 = 0;
      }
    }

    self notify(#"hash_9f231c564e9f94e3");
    attacktime = var_929d0623891294a1 / 360000;
    attacktime *= attacktime;
    attacktime = clamp(attacktime, 0.2, 2);
    var_9f11e6ceea53353d = attacktime + 0.15;
    playsoundatpos(self.origin, "eqp_fug_mary_paris_mrpeeks_dash");

    if(isDefined(self.var_2992f4500b84bf59)) {
      self moveTo(return_pos, attacktime / 2, 0.05);
      return_pos = self.var_2992f4500b84bf59.origin;
      self moveTo(return_pos, attacktime / 2, 0);
    } else {
      self moveTo(return_pos, attacktime, 0.2);
    }

    wait var_9f11e6ceea53353d;

    if(isDefined(self.var_2992f4500b84bf59)) {
      self.origin = self.var_2992f4500b84bf59.origin;
      self linkTo(self.var_2992f4500b84bf59, "tag_origin", (0, 0, 4), (0, 0, 0));
    }

    utility::function_7c10ea82c1e305b8("particle", "off");
    utility::function_7c10ea82c1e305b8("animation", "attack_to_idle");
    self notify(#"hash_e9b92dca96208a08");
    waitframe();
    self.angles = self.originalangles;
  }

  return var_9a6d2d9abe4788c3;
}

function private function_91822968828d3804(origin, angles) {
  self.var_fdcbfd6a003e7629 = utility::spawn_model(%"t10_zm_mystery_box_plinth_bunny_fxanim_super", origin, angles);
  self.var_fdcbfd6a003e7629.owner = self;
  self.var_fdcbfd6a003e7629 utility::function_7c10ea82c1e305b8("animation", "idle");
  self.var_fdcbfd6a003e7629 utility::function_7c10ea82c1e305b8("sound", "activate");
  return self.var_fdcbfd6a003e7629;
}