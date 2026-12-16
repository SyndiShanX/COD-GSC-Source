/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\snapshot_grenade.gsc
************************************************************/

#using script_14d76aa023628152;
#using script_16703a7a81b5d957;
#using script_16ea1b94f0f381b3;
#using scripts\mp\chaff_debuff.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_4f9ce8d249a99f4a;
#using script_596b87215f1ff115;
#using script_5ad24b30e5045cbe;
#using script_6995a3eb7d571a9f;
#using script_734dce84c468439b;
#using script_74b851b7aa1ef32d;
#using script_7af4b8f37e520205;
#using script_7b1e082b2533e255;
#using script_f11689e279a5173;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\snapshot;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\movers;
#using scripts\mp\weapons;

#namespace snapshot_grenade;

function autoexec main() {
  snapshot_init();
}

function snapshot_init() {
  utility::flag_wait("equipment_initialized");
  perkfunctions::function_deeb2f40153920c7("snapshot_grenade", &function_31d8a948580b1d4e);
  weapons::registerusedcallback("snapshot_grenade", &snapshot_grenade_used);
  equipment_mp::registercallback("equip_snapshot_grenade", "onDestroyedByTrophy", &snapshot_grenade_delete);
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_snap", &snapshot_grenade_used);
  utility::registersharedfunc(#"weapons", #"snapshot_bolt_detect", &snapshot_grenade_detect);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #customhit: 1, #var_b130132e5ed6d96a: 1, #equipref: "equip_snapshot_grenade"});
  level thread function_2540b16d96d228ff();

  level thread function_e562ab0647c70e43();
}

function function_2540b16d96d228ff() {
  bundle = equipment_mp::function_c90a9aa89b223dd7("equip_snapshot_grenade");
  level.var_ca3cd0375de6252e = spawnStruct();
  level.var_ca3cd0375de6252e.bundle = bundle;
  level.var_ca3cd0375de6252e.equipref = "equip_snapshot_grenade";
  level.var_ca3cd0375de6252e.weaponname = bundle.useweapon ?? "snapshot_grenade_mp";
}

function private function_4e69bec0259de504(spawndata) {
  if(self.var_4c3cd1cf9d1bb58b) {
    self.var_4c3cd1cf9d1bb58b = undefined;
  }
}

function function_31d8a948580b1d4e() {
  owner = self.owner;

  if(!isDefined(owner)) {
    return 0;
  }

  owner thread snapshot_grenade_used(self, 0);
  self detonate();
}

function snapshot_grenade_used(grenade, isgl, objweapon) {
  grenade thread script::notifyafterframeend("death", "end_explode");
  grenade endon(#"end_explode");
  grenade thread function_ba3c785f81a99db8();
  challenges::function_3d7a169dbae062fb("equip_snapshot_grenade", self, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
  var_34417a550a2b843e = istrue(grenade.bundle.var_f3c07d25f505a184);

  if(isgl) {
    grenade waittill(#"missile_stuck", ent, hitloc, surfacetype, velocity, position);
  } else {
    grenade setotherent(self);
    grenade thread damage::monitordamage(19, "hitequip", &snapshot_grenade_handle_fatal_damage, &snapshot_grenade_handle_damage);
    emp_debuff::add_emp_ent(grenade);
    grenade emp_debuff::set_apply_emp_callback(&snapshot_grenade_empapplied);

    if(level.killstreak_emp_initialized) {
      grenade.ksempapplycallback = &snapshot_grenade_empapplied;
    }

    grenade thread snapshot_grenade_watch_cleanup();

    if(var_34417a550a2b843e) {
      var_2b8086ab63ddaa1c = spawnStruct();
      grenade thread function_e47060b164df8094(var_2b8086ab63ddaa1c);
    }

    if(grenade.bundle.var_e61d70ffcc482e6) {
      grenade thread function_e1d9f5ad7100ac6b();
    }

    grenade waittill(#"explode", position);
  }

  detectionradius = grenade.bundle.detectionradius;
  duration = grenade.bundle.outlineduration;

  if(isDefined(grenade.weapon_object.weaponcustomsettings)) {
    if(isDefined(grenade.weapon_object.weaponcustomsettings.duration)) {
      duration = grenade.weapon_object.weaponcustomsettings.duration;
    }

    if(isDefined(grenade.weapon_object.weaponcustomsettings.radius)) {
      detectionradius = grenade.weapon_object.weaponcustomsettings.radius;
    }
  }

  thread snapshot_grenade_watch_flight(position, grenade.var_517739915deb876c, detectionradius, duration, grenade.bundle, grenade, var_2b8086ab63ddaa1c.angles, var_34417a550a2b843e);
}

function private function_e1d9f5ad7100ac6b() {
  self endon(#"death");
  childthread function_6dcafcce74288e34();
  childthread function_5a230da6b830456c();
  wait self.bundle.var_74b5c3e640775576 ?? 1;

  if(!self.var_2874eaef985567d9) {
    self waittill(#"hash_724a08250eecd35c");
  }

  self detonate();
}

function private function_6dcafcce74288e34() {
  self.var_7a190e1f418da70b = undefined;

  while(true) {
    oldpos = self.origin;
    waitframe();
    self.var_7a190e1f418da70b = (self.origin - oldpos) / level.framedurationseconds;
  }
}

function private function_5a230da6b830456c() {
  while(true) {
    velocity = self.var_7a190e1f418da70b;

    if(isDefined(velocity) && abs(velocity[2]) <= 10) {
      if(function_b020981f1935f375()) {
        self notify(#"hash_724a08250eecd35c");
        self.var_2874eaef985567d9 = 1;
        return;
      }
    }

    waitframe();
  }
}

function private function_b020981f1935f375() {
  caststart = self.origin + (0, 0, 1);
  castend = caststart + (0, 0, -1) * 5;
  return !trace::ray_trace_passed(caststart, castend, [self]);
}

function private function_ba3c785f81a99db8() {
  self endon(#"death");
  self.owner endon(#"disconnect");
  self endon(#"missile_stuck");
  self waittill(#"missile_water_impact", var_a923b78f4b77f26b, var_68710ac0de0ae982, var_be7ff3c11cc26733);
  self.var_517739915deb876c = 1;
}

function snapshot_get_flight_dest(position, direction, ignorelist) {
  direction = (0, 0, 1);
  caststart = position + direction;
  castend = caststart + direction * 137;
  contents = physics_createcontents(["physicscontents_glass", "physicscontents_item", "physicscontents_vehicle", "physicscontents_missileclip"]);
  castresult = physics_raycast(caststart, castend, contents, ignorelist, 0, "physicsquery_closest", 1);

  if(castresult.size > 0) {
    castend = castresult[0]["position"];

    if(true) {
      castdist = vectordot(castend - caststart, direction);

      if(castdist > 0) {
        if(castdist >= 50) {
          castdist = min(castdist - 25, 112);
        } else {
          castdist /= 2;
        }

        castend = caststart + direction * castdist;
      }
    }
  } else {
    castend = caststart + direction * 112;
  }

  return castend;
}

function entity_movingplatform_update() {
  self endon(#"death");
  self.velocity = (0, 0, 0);

  while(true) {
    old_origin = self.origin;
    wait 0.05;
    self.velocity = 20 * (self.origin - old_origin);
  }
}

function snapshot_grenade_watch_flight(position, var_81bf0d29a147ca16, radius, duration, bundle, throwngrenade, angles, var_34417a550a2b843e) {
  grenade = weapon::_launchgrenade(bundle.useweapon, position, (0, 0, 0), 100, 1);

  if(angles && var_34417a550a2b843e) {
    grenade.angles = angles;
  }

  weapons::grenadeinitialize(grenade, makeweapon(bundle.useweapon), 0, self);
  grenade ent_manager::registerspawn(3, &snapshot_grenade_delete);
  grenade setotherent(self);
  grenade setscriptablepartstate("beacon", "active", 0);
  grenade setscriptablepartstate("anims", "deploy", 0);
  grenade missilehidetrail();
  grenade.equipmentref = "equip_snapshot_grenade";
  grenade.owner = self;
  grenade thread damage::monitordamage(19, "hitequip", &snapshot_grenade_handle_fatal_damage, &snapshot_grenade_handle_damage);
  emp_debuff::add_emp_ent(grenade);
  grenade emp_debuff::set_apply_emp_callback(&snapshot_grenade_empapplied);
  grenade chaff_debuff::function_3860212a5ec36b56(&function_ef50a180a14ee863);
  grenade chaff_debuff::function_324dd42a2703bc25(&function_cf5da3d3b3233ff2);
  grenade thread snapshot_grenade_watch_cleanup();
  grenade endon(#"death");
  grenade endon(#"explode");
  thread utility::callsharedfunc(#"analytics", #"hash_8a1c3c9f6fc3016", {
    #newent: grenade, #eventid: throwngrenade.eventid, #player: self
  });
  var_8b4f75f92d97cef3 = bundle.var_9dc3c9b5ba36adbf ?? "snapshot_grenade_danger_mp";
  dangericon = weapon::_launchgrenade(var_8b4f75f92d97cef3, grenade.origin, (0, 0, 0), 100, 1);
  dangericon.weapon_name = var_8b4f75f92d97cef3;
  dangericon linkTo(grenade);

  if(isPlayer(self)) {
    dangericon hidefromplayer(self);
  }

  grenade thread snapshot_grenade_cleanup_danger_icon(dangericon);
  data = spawnStruct();
  data.skipdeath = 1;
  grenade thread movers::handle_moving_platforms(data);
  mover = spawn("script_model", grenade.origin);
  mover.angles = grenade.angles;
  mover setModel("tag_origin");
  grenade linkTo(mover, "tag_origin", (0, 0, 0), (0, 0, 0));
  grenade thread snapshot_grenade_cleanup_mover(mover);
  waitframe();

  if(grenade.touchedmovingplatform) {
    grenade thread entity_movingplatform_update();
  }

  destdir = (0, 0, 1);
  destpos = snapshot_get_flight_dest(position, destdir, [grenade, dangericon]);
  destdist = vectordot(destpos - position, destdir);
  destangles = (0, 0, 0);

  if(destdist > 0) {
    destratio = destdist / 112;
    desttime = 0.65 * destratio;
    var_f21519752ab42661 = desttime * 0.19;
    var_80c2ce7ffa21100c = desttime * 0.6;
    var_e9c7942b65a4642c = 0.3 * destratio;
    var_a083f24f9e75f7bc = desttime * 0;
    var_4b5052d3b9149865 = desttime * 0.35;

    if(var_34417a550a2b843e) {
      desttime *= 1.4;
      var_2dc9c20f8e8ede23 = desttime * 0.7;
      mover rotateTo(destangles, var_2dc9c20f8e8ede23, var_2dc9c20f8e8ede23 * 0.25, var_2dc9c20f8e8ede23 * 0.75);
    } else {
      mover rotateTo(destangles, var_e9c7942b65a4642c, var_a083f24f9e75f7bc, var_4b5052d3b9149865);
    }

    if(isDefined(grenade.lastmovingplatform)) {
      ismovingplatforment = utility::function_c88d082fda96f51b(grenade.lastmovingplatform);

      if(ismovingplatforment) {
        mover linkTo(grenade.lastmovingplatform);
      }
    }

    if(!var_34417a550a2b843e) {
      wait 0.3;
    }

    if(ismovingplatforment) {
      mover unlink();
      destpos += grenade.velocity * desttime;
    }

    if(var_81bf0d29a147ca16) {
      grenade setscriptablepartstate("water", "active", 0);
    } else {
      grenade setscriptablepartstate("dust", "active", 0);
    }

    grenade setscriptablepartstate("anims", "idle", 0);

    if(var_34417a550a2b843e) {
      mover thread function_8de5188050bb093b(destpos, desttime, grenade);
    } else {
      mover moveTo(destpos, desttime, var_f21519752ab42661, var_80c2ce7ffa21100c);
    }

    grenade childthread equipment::watch_flight_collision();
    grenade utility::waittill_any_timeout(desttime, "collision_with_platform");
  } else {
    mover.angles = destangles;
    wait 0.3;
  }

  if(ismovingplatforment) {
    mover linkTo(grenade.lastmovingplatform);
  }

  detectiondelay = 0;
  wait detectiondelay;
  grenade setscriptablepartstate("detect", "active", 0);
  grenade setscriptablepartstate("anims", "idle", 0);
  grenade setscriptablepartstate("beacon", "neutral", 0);

  if(var_34417a550a2b843e) {
    mover function_fb72bdcc52b1569d(0.25, grenade);
  } else {
    wait 0.5;
  }

  if(utility::issharedfuncdefined(#"chaff", #"add_ent_to_overlapping_chaff_triggers")) {
    grenade[[utility::getsharedfunc(#"chaff", #"add_ent_to_overlapping_chaff_triggers")]](grenade);
  }

  grenade snapshot_grenade_detect(radius, duration, bundle);
  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: position, #attacker: self, #grenade: grenade
  });
  grenade thread snapshot_grenade_destroy();
}

function private function_8de5188050bb093b(destpos, desttime, grenade) {
  grenade endon(#"death");
  grenade endon(#"explode");
  originalpos = self.origin;
  var_f13ee7c64376ba7c = vectorlerp(originalpos, destpos, 0.1);
  var_ff435f1e2486547d = desttime * 0.4;
  self moveTo(var_f13ee7c64376ba7c, var_ff435f1e2486547d, var_ff435f1e2486547d * 0.7, var_ff435f1e2486547d * 0.3);

  var_d4c2c07c21f08e04 = getdvarint(@ "hash_629a554e8dbdf4b", 0);

  if(var_d4c2c07c21f08e04) {
    level thread utility::draw_line_for_time(self.origin + (10, 0, 0), var_f13ee7c64376ba7c + (10, 0, 0), 1, 0, 0, var_ff435f1e2486547d);
  }

  wait var_ff435f1e2486547d * 0.75;
  var_5cc115bf7906564a = destpos;
  var_6709ba7f7e952d6b = desttime * 0.6;
  self moveTo(var_5cc115bf7906564a, var_6709ba7f7e952d6b, var_6709ba7f7e952d6b * 0.6, var_6709ba7f7e952d6b * 0.4);

  if(var_d4c2c07c21f08e04) {
    level thread utility::draw_line_for_time(self.origin + (10, 0, 0), var_5cc115bf7906564a + (10, 0, 0), 1, 0.5, 0, var_6709ba7f7e952d6b);
  }

  wait var_6709ba7f7e952d6b;
}

function private function_fb72bdcc52b1569d(time, grenade) {
  grenade endon(#"explode");
  grenade endon(#"death");
  var_4755e3ccf2267e99 = 1;
  var_4de2d98e683afa60 = time * 2 / var_4755e3ccf2267e99;
  var_7bd4d6f33b8c6521 = self.origin;
  var_45cfbead6fa35566 = self.origin - (0, 0, 6);

  for(i = 0; i < var_4755e3ccf2267e99; i++) {
    goalpos = i % 2 ? var_7bd4d6f33b8c6521 : var_45cfbead6fa35566;
    self moveTo(goalpos, var_4de2d98e683afa60 * 1.25, var_4de2d98e683afa60 * 0.5, var_4de2d98e683afa60 * 0.5);

    var_d4c2c07c21f08e04 = getdvarint(@ "hash_629a554e8dbdf4b", 0);

    if(var_d4c2c07c21f08e04) {
      sphere(goalpos + (10, 0, 0), 5, (1, 1, 1), 0, int(var_4de2d98e683afa60 / level.framedurationseconds));
    }

    wait var_4de2d98e683afa60;
  }
}

function snapshot_grenade_detect(radius, duration, bundle) {
  owner = self.owner;

  if(!isDefined(owner)) {
    return;
  }

  if(self.chaffstunned) {
    return;
  }

  position = self.origin;
  angles = self.angles;
  outlinedata = snapshot_grenade_createoutlinedata(owner, position, bundle);
  stealtheventbroadcastbytacsight("decoy_grenade", self.owner, self.origin, 512);
  raycontents = physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
  detectionradius = radius ?? bundle.detectionradius;
  playertargets = utility::function_1b1340a94b43b874(position, detectionradius);

  foreach(player in playertargets) {
    if(!player::isreallyalive(player)) {
      continue;
    }

    if(!player_utility::function_2b55094fe59356fe(owner, player)) {
      continue;
    }

    if(bundle.requirelos) {
      caststart = position;
      castend = player getEye();
      castresult = physics_raycast(caststart, castend, raycontents, undefined, 0, "physicsquery_closest", 1);

      if(castresult.size > 0) {
        continue;
      }
    }

    challenges::function_3d7a169dbae062fb("equip_snapshot_grenade", owner, undefined, ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"hit"));
    snapshot_grenade_applysnapshot(player, owner, outlinedata, duration, undefined, undefined, bundle);

    if(bundle.var_24747a6fc0869730 && !isDefined(player.perks["specialty_snapshot_immunity"])) {
      function_d85047fac2ce845b(player, owner, bundle.var_6af80484eb814113 ?? 5, bundle);
    }
  }

  if(bundle.pingenabled && isPlayer(owner) && !owner.ksempd) {
    triggerportableradarping(position, owner, detectionradius, 500, "specialty_snapshot_immunity");
  }
}

function snapshot_grenade_createoutlinedata(owner, position, bundle) {
  outlinedata = undefined;

  if(isDefined(bundle) && bundle.outlineenabled) {
    outlinedata = spawnStruct();
    outlinedata.owner = owner;
    outlinedata.position = position;
    outlinedata.isalive = 1;
    outlinedata.targets = [];
    outlinedata.endtimes = [];
    outlinedata.outlineids = [];
  }

  return outlinedata;
}

function snapshot_grenade_applysnapshot(victim, attacker, outlinedata, duration = bundle.outlineduration, var_5ff55f82491e0b69 = 0, skipscoreevents, bundle, isfalseflag, var_4c2575d721828777 = 0, var_85273e21aef2d871 = 0, var_6671f943688540cb = 0) {
  if(isDefined(victim.perks["specialty_snapshot_immunity"])) {
    if(!var_4c2575d721828777) {
      attacker damagefeedback::updatedamagefeedback("hitsnapshotimmunity");
    }

    if(isDefined(victim.perks["specialty_veteran"])) {
      victim namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_veteran");
    } else if(isDefined(victim.var_773b81cf576594e5["specialty_snapshot_immunity"])) {
      victim namespace_9d8e359c3b1041e5::activateperksharedfunc(victim.var_773b81cf576594e5["specialty_snapshot_immunity"]);
    } else {
      victim namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_tac_resist");
    }

    if(!isDefined(self.challengedata)) {
      self.challengedata = {};
    }

    if(!isDefined(self.challengedata.var_6a4ef82c9fb1fcf9)) {
      self.challengedata.var_6a4ef82c9fb1fcf9 = [];
    }

    self.challengedata.var_6a4ef82c9fb1fcf9 = arraycombineunique(self.challengedata.var_6a4ef82c9fb1fcf9, [#"hash_8d307fbbcb09dbc7"]);
    var_d688e00f6cfaa9e5 = {
      #var_7281b8c7ce2d07b0: "snapped", #duration: bundle.duration, #equipmentref: "equip_snapshot_grenade", #var_546340eb02d7811f: self, #victim: attacker, #attacker: victim
    };
    callback::callback(#"hash_10e686549630fd9f", var_d688e00f6cfaa9e5);
    return;
  }

  if(victim utility::ent_flag("snapshot_immunity")) {
    return;
  }

  if(!var_4c2575d721828777) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  if(bundle.outlineenabled) {
    entnum = victim getentitynumber();
    outlinedata.targets[entnum] = victim;
    outlinedata.endtimes[entnum] = gettime() + duration;
    outlineasset = bundle.outlineasset;
    var_1a193288d5a73281 = bundle.var_62221af6bbe14b08 ?? bundle.outlineasset;
    var_928b959fea793dee = function_e5c9a1f4f1c6a2ea(victim);

    if(!isagent(attacker)) {
      if(utility::issharedfuncdefined(#"snapshot", #"override_show_to", 0)) {
        outlinedata.outlineids[entnum] = self[[utility::getsharedfunc(#"snapshot", #"override_show_to")]](victim, attacker.team, outlineasset, "equipment");
      } else if(!level.teambased || var_5ff55f82491e0b69) {} else if(squad_utility::shouldmodesetsquads()) {
        if(var_928b959fea793dee) {
          victim setscriptablepartstate("snapshotVFX", "snapshot");
        } else {
          outlinedata.outlineids[entnum] = outline::outlineenableforsquad(victim, attacker.team, attacker.sessionsquadid, outlineasset, "equipment");
        }
      } else if(var_928b959fea793dee) {
        victim setscriptablepartstate("snapshotVFX", "snapshot");
      } else {
        outlinedata.outlineids[entnum] = snapshot_grenade_outlineenableforteam(victim, attacker.team, outlineasset, "equipment");
      }
    } else if(var_928b959fea793dee) {
      victim setscriptablepartstate("snapshotVFX", "snapshot");
    } else {
      outlinedata.outlineids[entnum] = snapshot_grenade_outlineenableforteam(victim, attacker.team, outlineasset, "equipment");
    }

    if(!var_85273e21aef2d871 && (isPlayer(victim) || isbot(victim))) {
      if(var_928b959fea793dee) {
        victim setscriptablepartstate("snapshotVFX", "snapshot");
      }

      victim outline::_hudoutlineviewmodelenable(var_1a193288d5a73281, 0);
      victim snapshot::function_c802f1ac50040a2c();
    }

    outlinedata thread snapshot_grenade_update_outlines(attacker, bundle);

    if(!skipscoreevents) {
      if(isfalseflag) {
        if(utility::issharedfuncdefined(#"false_flag", #"hash_c0ae39627bbe3330")) {
          self thread[[utility::getsharedfunc(#"false_flag", #"hash_c0ae39627bbe3330")]](victim);
        }
      } else {
        attacker namespace_5f4bb62dbf67ff87::doonactionscoreevent(0, "snapshotTag");
      }
    }
  }

  if(bundle.markerenabled) {
    attacker thread snapshot_grenade_create_marker(victim gettagorigin(bundle.markertag), victim.angles, victim, bundle);
  }

  if(isfalseflag) {
    victim.var_9ae31e49bba9af9a = gettime();
  }

  victim.var_4c3cd1cf9d1bb58b = 1;
  var_d688e00f6cfaa9e5 = {
    #var_7281b8c7ce2d07b0: "snapped", #duration: bundle.duration, #equipmentref: "equip_snapshot_grenade", #var_546340eb02d7811f: self, #victim: victim, #attacker: attacker
  };
  callback::callback(#"hash_10e686549630fd9f", var_d688e00f6cfaa9e5);

  if(isagent(attacker)) {
    foreach(agent in utility::function_1b1340a94b43b874(victim.origin, 800, 0)) {
      if(!(isDefined(attacker) && isDefined(attacker.team))) {
        continue;
      }

      if(!(isDefined(agent) && isDefined(agent.team))) {
        continue;
      }

      if(agent.team != attacker.team) {
        continue;
      }

      if(isDefined(agent.fnisinstealthcombat) && agent[[agent.fnisinstealthcombat]]()) {
        agent getenemyinfo(victim);
        continue;
      }

      agent aieventlistenerevent("player_snapshotted", victim, victim.origin);
    }
  } else if(!skipscoreevents) {
    attacker damage::combatrecordtacticalstat("equip_snapshot_grenade");

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(attacker))) {
      if(isDefined(attacker.leaderboarddata["snapshotHits"])) {
        attacker.leaderboarddata["snapshotHits"] = attacker.leaderboarddata["snapshotHits"] + 1;
      }

      if(isDefined(level.leaderboardfunc["snapshotHits"])) {
        [[level.leaderboardfunc["snapshotHits"]]](attacker, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x24>");

      if(isDefined(attacker.pers["snapshotHits"])) {
        attacker.pers["snapshotHits"] = attacker.pers["snapshotHits"] + 1;
      }
    }
  }

  if(!var_6671f943688540cb) {
    thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
      #victim: victim, #attacker: attacker, #grenade: self
    });
  }
}

function snapshot_grenade_destroy() {
  self setscriptablepartstate("destroy", "active", 0);
  self setscriptablepartstate("beacon", "neutral", 0);
  self setscriptablepartstate("dust", "neutral", 0);
  self setscriptablepartstate("water", "neutral", 0);
  self setscriptablepartstate("detect", "neutral", 0);
  self setscriptablepartstate("anims", "neutral", 0);
  self missilehidetrail();
  thread snapshot_grenade_delete(0.35);
}

function snapshot_grenade_delete(delay) {
  self notify(#"death");
  ent_manager::deregisterspawn();
  self endon(#"death");
  self.exploding = 1;
  self setCanDamage(0);

  if(isDefined(delay)) {
    wait delay;
  }

  self delete();
}

function snapshot_grenade_handle_damage(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  meansofdeath = data.meansofdeath;
  damage = data.damage;

  if(utility::isbulletdamage(meansofdeath)) {
    if(isDefined(objweapon)) {
      hits = 1;

      if(damage >= weapons::minegettwohitthreshold()) {
        hits += 1;
      }

      if(damage::isfmjdamage(objweapon, meansofdeath)) {
        hits *= 2;
      }

      damage = hits * 19;
    }
  }

  weapons::equipmenthit(self.owner, attacker, objweapon, meansofdeath);
  return damage;
}

function snapshot_grenade_handle_fatal_damage(data) {
  attacker = data.attacker;

  if(isDefined(attacker) && player_utility::playersareenemies(self.owner, attacker)) {
    attacker equipment_mp::function_ada7da3083a6c593(self, data.objweapon);
  }

  thread snapshot_grenade_destroy();
}

function snapshot_grenade_empapplied(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker killstreaks::givescoreforequipment(self, undefined, 1);
  }

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  thread snapshot_grenade_destroy();
}

function function_ef50a180a14ee863(data) {
  if(!isDefined(self.owner)) {
    return;
  }

  attacker = data.attacker;

  if(isPlayer(attacker)) {
    attacker damagefeedback::updatedamagefeedback("");
  }

  self.chaffstunned = 1;
}

function function_cf5da3d3b3233ff2(data) {
  self.chaffstunned = 0;
}

function function_e47060b164df8094(var_2b8086ab63ddaa1c) {
  self endon(#"death");

  while(isDefined(self.angles)) {
    var_2b8086ab63ddaa1c.angles = self.angles;
    waitframe();
  }
}

function snapshot_grenade_watch_cleanup() {
  self endon(#"death");
  snapshot_grenade_watch_cleanup_end_early();

  if(isDefined(self)) {
    thread snapshot_grenade_destroy();
  }
}

function snapshot_grenade_watch_cleanup_end_early() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  while(true) {
    waitframe();
  }
}

function snapshot_grenade_cleanup_mover(mover) {
  mover endon(#"death");
  self waittill(#"death");
  wait 1;
  mover delete();
}

function snapshot_grenade_cleanup_danger_icon(dangericon) {
  dangericon endon(#"death");
  self waittill(#"death");

  if(!isDefined(dangericon)) {
    return;
  }

  dangericon delete();
}

function snapshot_grenade_update_outlines(attacker, bundle) {
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  if(!self.isalive) {
    return;
  }

  self notify(#"update");
  self endon(#"update");
  thread snapshot_grenade_watch_cleanup_outlines();

  while(self.targets.size > 0) {
    foreach(id, target in self.targets) {
      if(!target.var_e665110f6dc5ad39[attacker.team]) {
        target.var_21a64ae5aec2ddda = attacker;
        target.var_e665110f6dc5ad39[attacker.team] = gettime() + self.endtimes[id];
      }

      target = self.targets[id];
      endtime = self.endtimes[id];
      outlineid = self.outlineids[id];

      if(!isDefined(target) || !player::isreallyalive(target) || gettime() >= endtime || isDefined(attacker) && attacker.ksempd) {
        if(function_e5c9a1f4f1c6a2ea(target)) {
          target setscriptablepartstate("snapshotVFX", "off");
          target outline::_hudoutlineviewmodeldisable();
          target.var_e665110f6dc5ad39[attacker.team] = undefined;
          target.var_21a64ae5aec2ddda = undefined;
        } else {
          outline::outlinedisable(outlineid, target);

          if(isDefined(target)) {
            target outline::_hudoutlineviewmodeldisable();
            target.var_e665110f6dc5ad39[attacker.team] = undefined;
            target.var_21a64ae5aec2ddda = undefined;
          }
        }

        self.targets[id] = undefined;
        self.endtimes[id] = undefined;
        self.outlineids[id] = undefined;
      }
    }

    waitframe();
  }

  thread snapshot_grenade_clear_outlines();
}

function snapshot_grenade_watch_cleanup_outlines() {
  self endon(#"death");
  self endon(#"update");
  snapshot_grenade_watch_cleanup_outlines_end_early();
  thread snapshot_grenade_clear_outlines();
}

function snapshot_grenade_watch_cleanup_outlines_end_early() {
  self.owner endon(#"death_or_disconnect");
  self.owner endon(#"joined_team");
  self.owner endon(#"joined_spectators");
  level endon(#"game_ended");

  while(true) {
    waitframe();
  }
}

function snapshot_grenade_clear_outlines() {
  self notify(#"death");
  self.isalive = 0;

  foreach(id, target in self.targets) {
    target = self.targets[id];
    outlineid = self.outlineids[id];

    if(function_e5c9a1f4f1c6a2ea(target)) {
      target setscriptablepartstate("snapshotVFX", "off");
      target outline::_hudoutlineviewmodeldisable();
      attacker = target.var_21a64ae5aec2ddda;

      if(attacker.team) {
        target.var_e665110f6dc5ad39[attacker.team] = undefined;
        target.var_21a64ae5aec2ddda = undefined;
      }

      continue;
    }

    outline::outlinedisable(outlineid, target);

    if(isDefined(target) && (isPlayer(target) || isbot(target))) {
      target outline::_hudoutlineviewmodeldisable();
      attacker = target.var_21a64ae5aec2ddda;

      if(attacker.team) {
        target.var_e665110f6dc5ad39[attacker.team] = undefined;
        target.var_21a64ae5aec2ddda = undefined;
      }
    }
  }
}

function snapshot_grenade_outlineenableforteam(var_72bacf1a84917ff4, var_471181657d3e58e6, hudoutlineassetname, prioritygroup) {
  ignorelist = [];
  var_ceca25d4f5eacc9c = getdvarint(@ "hash_10ea538e1c6ce567", 1);

  if(var_ceca25d4f5eacc9c) {
    if(team_utility::isgameplayteam(var_471181657d3e58e6)) {
      playersvisibleto = teams::getteamdata(var_471181657d3e58e6, "players");

      foreach(player in playersvisibleto) {
        if(isDefined(player) && player.sessionstate == "spectator") {
          ignorelist[ignorelist.size] = player;
          player thread function_f202e00a995f2fca(var_72bacf1a84917ff4);
        }
      }
    }
  }

  return outline::outlineenableforteam(var_72bacf1a84917ff4, var_471181657d3e58e6, hudoutlineassetname, prioritygroup, ignorelist);
}

function function_f202e00a995f2fca(var_72bacf1a84917ff4) {
  self endon(#"disconnect");
  var_72bacf1a84917ff4 endon(#"disconnect");
  level endon(#"game_ended");
  var_88774ca18bc40211 = var_72bacf1a84917ff4 getentitynumber();

  if(isPlayer(var_72bacf1a84917ff4) && !isbot(var_72bacf1a84917ff4)) {
    var_88774ca18bc40211 = var_72bacf1a84917ff4 getxuid();
  }

  self notify("force_disable_outline_" + var_88774ca18bc40211);
  self endon("force_disable_outline_" + var_88774ca18bc40211);
  self waittill(#"spawned_player");
  var_72bacf1a84917ff4 hudoutlinedisableforclient(self);
}

function snapshot_grenade_create_marker(position, angles, target, bundle) {
  marker = spawn("script_model", position);
  marker.angles = angles;

  if(isDefined(target) && bundle.liveupdateduration > 0) {
    marker linkTo(target);
  }

  marker setModel(bundle.markermodel);
  marker setotherent(self);
  marker setscriptablepartstate("effects", "active", 0);
  marker snapshot_grenade_watch_marker_end_early(self, bundle.markerduration, target, bundle.liveupdateduration, bundle);
  level.var_5e33afad7cda3ebd = bundle.markerduration;

  if(isDefined(marker)) {
    marker delete();
  }

  target.var_4c3cd1cf9d1bb58b = undefined;
}

function snapshot_grenade_watch_marker_end_early(owner, durationms, target, liveupdatedurationms, bundle) {
  self endon(#"death");
  owner endon(#"death_or_disconnect");
  level endon(#"game_ended");
  endtime = gettime() + durationms;
  liveupdateendtime = bundle.liveupdateduration > 0 ? gettime() + bundle.liveupdateduration : undefined;

  while(endtime > gettime()) {
    if(isDefined(liveupdateendtime)) {
      if(liveupdateendtime < gettime()) {
        self unlink();
        liveupdateendtime = undefined;

        if(isDefined(target)) {
          target.var_4c3cd1cf9d1bb58b = undefined;
        }
      } else if(!isDefined(target)) {
        self unlink();
        liveupdateendtime = undefined;
      } else if(!player::isreallyalive(target)) {
        self unlink();
        liveupdateendtime = undefined;
        target.var_4c3cd1cf9d1bb58b = undefined;
      }
    }

    waitframe();
  }
}

function function_9258113638c21420() {
  return level.var_5e33afad7cda3ebd ?? 0;
}

function private function_d85047fac2ce845b(victim, attacker, duration, bundle) {
  icon = victim entityheadicons::setheadicon_singleimage(attacker.team, bundle.var_6f10f8164a16bc07 ?? "hud_icon_new_marked", 8, 1, 5000, 500, undefined, 1, 1);
  victim.var_f3b3baa8a49ac1e[attacker.team] = gettime() + bundle.var_6af80484eb814113 * 1000;
  victim thread function_3b042cee2067f437(attacker, icon, duration, bundle);
}

function private function_3b042cee2067f437(attacker, icon, duration, bundle) {
  victim = self;
  level endon(#"game_ended");
  victim endon(#"disconnect");
  attacker.var_3f0c71d586a6f3fc = victim;
  utility::waittill_any_ents_or_timeout_return(duration, victim, "death");

  while(bundle.var_20638996ec6d22e5 && isDefined(victim.perks["specialty_snapshot_counter_smoke"])) {
    utility::waittill_any_ents_or_timeout_return(duration, victim, "death");
    continue;
  }

  entityheadicons::setheadicon_deleteicon(icon);
}

function private function_e5c9a1f4f1c6a2ea(victim) {
  bundle = level.var_ca3cd0375de6252e.bundle;
  return bundle.var_13234aec4fed5643 && victim getscriptablehaspart("snapshotVFX");
}

function private function_e562ab0647c70e43() {
  var_cc525dfcf0144734 = undefined;
  bundle = level.var_ca3cd0375de6252e.bundle;

  while(true) {
    if(getdvarint(@ "hash_8e368ea3e2b10ed2", 0)) {
      if(var_cc525dfcf0144734) {
        var_cc525dfcf0144734 snapshot_grenade_clear_outlines();
      }

      host = gamelogic_mp::gethostplayer();
      outlinedata = snapshot_grenade_createoutlinedata(host, host.origin, bundle);

      foreach(player in level.players) {
        if(!player::isreallyalive(player)) {
          continue;
        }

        player snapshot_grenade_applysnapshot(player, host, outlinedata, bundle.duration, undefined, undefined, bundle);
      }

      var_cc525dfcf0144734 = outlinedata;
      setDvar(@ "hash_8e368ea3e2b10ed2", 0);
    }

    waitframe();
  }
}

# /