/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_48a5b607db42e429.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\mp\common\equipment\mini_sentry.gsc;
#using script_400030cfadc03f31;
#using scripts\mp\common\equipment\smoke_grenade.gsc;
#using script_785265c2027066bf;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_interact;
#using scripts\common\weapon;
#using scripts\mp\ent_manager;
#using scripts\mp\gamelogic;

#namespace elite_ironclad_truck;

function function_a7e2236022afedda(spawnorigin, spawnangles, dropheight) {
  function_fff8803f7fcc8087();
  truck = level namespace_9f3964457e09acb7::function_879c6e5ae52233df("airdrop_vehicle_elite_ironclad_truck", undefined, undefined, {
    #var_aa2bfcf28487c0ca: 0, #dropangles: spawnangles, #droporigin: spawnorigin, #dropheight: dropheight
  })[0];
  truck.animname = "truck";
  truck.var_a751cd5c8001e2f3 = utility::function_1808878d1c511ce8();
  truck.var_64c1ac0c96717e6c = utility::function_1808878d1c511ce8();
  truck.var_64c1ac0c96717e6c.angles += (90, 0, 0);
  truck.var_64c1ac0c96717e6c linkTo(truck, "tag_missile_animate", (-300, 0, 0), (0, 0, 0));
  truck.var_a751cd5c8001e2f3 linkTo(truck, "tag_missile_animate", (-300, 0, 0), (0, 0, 0));
  truck.var_d4ff3764331dc9d1 = truck.var_64c1ac0c96717e6c utility::function_1808878d1c511ce8();
  truck.var_d4ff3764331dc9d1 linkTo(truck.var_64c1ac0c96717e6c, "tag_origin", (30, 0, 0), (0, 0, 0));
  truck.godmode = 1;
  truck.var_dc6529e31dd31da1 = 1;
  truck.bossinstance = 1;
  truck setCanDamage(0);
  truck forcenetfieldhighlod(1);
  truck function_d2b8ee2e1275daaf(1);
  var_477110598cae17b0 = getdvarint(@ "hash_c108eb81d69d34e4", 0) == 1;

  if(vehicle_interact::can_use(truck) && !var_477110598cae17b0) {
    vehicle_interact::allow_use(truck, 0);
  }

  level.elite_ironclad.truck = truck;
  truck thread function_6fbc0b7061af8aa8();
  truck thread function_dd9d78207a4af03e();
  truck.unresolved_collision_func = &function_aa4abef94629f7c5;
  truck vehphys_enablecollisioncallback(1);
}

function function_aa4abef94629f7c5(player, arg1, arg2) {
  if(getdvarint(@ "hash_bba35a8fc314e318", 1) == 1) {
    if(!isDefined(self) || !isDefined(player) || !isPlayer(player) || !isalive(player)) {
      return;
    }

    now = gettime();

    if(isDefined(player.var_1e3f68929d0dd83) && now < player.var_1e3f68929d0dd83) {
      return;
    }

    player.var_1e3f68929d0dd83 = now + 250;
    var_7ae701f2064a961a = vectorNormalize(player.origin - self.origin);

    if(!isDefined(var_7ae701f2064a961a)) {
      var_7ae701f2064a961a = anglesToForward(self.angles);
    }

    player setvelocity(var_7ae701f2064a961a * 450 + (0, 0, 120));
  }
}

function private function_dd9d78207a4af03e() {
  level endon(#"game_ended");

  self endon(#"death");

  waittillframeend();
  assert(isDefined(self.var_9d70672cd175fbcd));

  while(self) {
    var_6aad939ff5b2bc7c = getdvarint(@ "hash_f3a308938678104b", 350);
    entities = getentarrayinradius(undefined, undefined, self.origin, var_6aad939ff5b2bc7c);

    foreach(ent in entities) {
      if(ent && ent.model && ent.model == "military_carepackage_01_br_loadout") {
        ent thread airdrop::destroycrate();
      }
    }

    scriptables = getentitylessscriptablearray(undefined, undefined, self.origin, var_6aad939ff5b2bc7c);

    foreach(scriptable in scriptables) {
      if(scriptable && scriptable scriptableislootcache() && scriptable getscriptableisreserved()) {
        scriptable freescriptable();
      }
    }

    waitframe();
  }
}

function private function_6fbc0b7061af8aa8() {
  level endon(#"game_ended");

  self endon(#"death");

  var_c453e4e801d0deb2 = self getboundshalfsize();
  var_a98f742b563a2ea8 = self getboundsmidpoint();
  self.var_9d70672cd175fbcd = spawn("trigger_box", self.origin, 0, var_c453e4e801d0deb2, var_c453e4e801d0deb2);
  self.var_9d70672cd175fbcd enablelinkTo();
  self.var_9d70672cd175fbcd linkTo(self, "tag_origin", var_a98f742b563a2ea8, (0, 0, 0));
  self.var_9d70672cd175fbcd.var_c453e4e801d0deb2 = var_c453e4e801d0deb2;

  while(self) {
    vehicles = getentarrayinradius("script_vehicle", "classname", self.origin, var_c453e4e801d0deb2[0] * 2);

    foreach(veh in vehicles) {
      if(!veh || veh == self) {
        continue;
      }

      if(veh.equipmentref && veh.equipmentref == "equip_mini_sentry" && veh islinked()) {
        continue;
      }

      if(veh.targetname && veh.targetname == "veh_sat_mini_sentry" && veh islinked()) {
        continue;
      }

      if(veh istouching(self.var_9d70672cd175fbcd) && !veh.isdestroyed) {
        veh explode_vehicle(self);
      }
    }

    waitframe();
  }
}

function private explode_vehicle(inflictor) {
  if(self.rcxdtype && utility::issharedfuncdefined(#"killstreak_rcxd", #"explode")) {
    utility::callsharedfunc(#"killstreak_rcxd", #"explode");
    return;
  }

  damage_data = spawnStruct();
  damage_data.inflictor = inflictor;
  damage_data.objweapon = undefined;
  damage_data.meansofdeath = "MOD_UNKNOWN";
  damage_data.attacker = inflictor;

  if(self.helperdronetype && helper_drone::function_cdb02c8d3e1593c0(self.helperdronetype)) {
    thread helper_drone::helperdrone_explode(1, 0, 0, 1, damage_data);
    return;
  }

  if(self.targetname && self.targetname == "veh_sat_mini_sentry" && !self.isdying) {
    thread mini_sentry::function_ec8447ff35a8ead4(undefined);
    return;
  }

  vehicle::explode(damage_data, 1);
  waitframe();
  self delete();
}

function private function_fff8803f7fcc8087() {
  level._effect["vfx_cq_scud_prelaunch"] = loadfxasset("vfx_saw_gameplay_scud_launcher_prelaunch");
  level._effect["vfx_cq_scud_trail"] = loadfxasset("vfx_saw_gameplay_scud_launcher_trail");
  level._effect["vfx_cq_scud_buildup"] = loadfxasset("vfx_saw_gameplay_scud_launcher_buildup");
  level._effect["vfx_cq_scud_flare"] = loadfxasset("vfx_t10_levels_mp_wz2_sierra_scud_flare");
}

function function_4e3cabfb53aa6261(position) {
  var_cb22460b75dff198 = 3.40282e+38;
  assert(isDefined(level.elite_ironclad.var_daa9e10f4d3ee5b6), "<dev string:x24>");

  foreach(path in level.elite_ironclad.var_daa9e10f4d3ee5b6) {
    var_ef31b7fef5ff60f7 = path[0].origin;
    var_a185081f0f647800 = distancesquared(position, var_ef31b7fef5ff60f7);

    if(var_a185081f0f647800 < var_cb22460b75dff198) {
      var_cb22460b75dff198 = var_a185081f0f647800;
      var_acb5ff389724617d = path;
    }
  }

  assert(isDefined(var_acb5ff389724617d), "<dev string:x63>");

  if(!isDefined(var_acb5ff389724617d)) {
    return;
  }

  return function_e081d140efbeb2b4(var_acb5ff389724617d);
}

function function_e081d140efbeb2b4(path) {
  waypoints = [];

  foreach(node in path) {
    waypoint = getclosestpointonnavmesh(node.origin);
    waypoints[waypoints.size] = waypoint;
  }

  return waypoints;
}

function function_3d6089f52f827069(var_7b90d05d2338d6bb) {
  level._effect["smoke_effect"] = loadfxasset(var_7b90d05d2338d6bb);
}

function function_2b0962ff066f1ca4(data, duration_ms, player) {
  self notify(#"hash_4baaaa539989c169");
  self endon(#"hash_4baaaa539989c169");
  self endon(#"death");
  level endon(#"game_ended");
  truck = self;
  truck function_666e0346caf006a6(data, duration_ms, player);
  var_762b9bc7a7712bac = utility::function_edc4cc03e9e60b3e(@ "hash_bf98bd551ff4eb88", 1000, data.var_dea9bc54c721a3de);
  truck childthread function_1e8e630c85d2bf32(data, duration_ms, var_762b9bc7a7712bac);
  truck waittill(#"hash_fdf532b557b79b3f");
  truck function_d96ad411c7647a7d(data);
}

function private function_666e0346caf006a6(data, duration_ms, player) {
  truck = self;
  assert(!truck.var_1e0ff8b78f0a265f, "<dev string:xa9>");
  radius = utility::function_48f723fdc612ec65(@ "hash_88809474a381e60d", 200, data.radius);
  height = utility::function_48f723fdc612ec65(@ "hash_513c4b4a82ea6e50", 150, data.height);
  var_a89bc83f15301e7 = "tag_origin";
  bundle = weapon::getequipmenttableinfo("equip_smoke").bundle;
  assert(isDefined(bundle), "<dev string:xfb>");
  truck.var_1e0ff8b78f0a265f = spawn("trigger_radius", truck gettagorigin(var_a89bc83f15301e7), 0, radius, height);
  truck.var_1e0ff8b78f0a265f ent_manager::registerspawn(1, &function_4d4aab85654b0c2b);
  truck.var_1e0ff8b78f0a265f.radius = radius;
  truck.var_1e0ff8b78f0a265f.height = height;
  truck.var_1e0ff8b78f0a265f.owner = player;
  truck.var_1e0ff8b78f0a265f.grenade = truck;
  truck.var_1e0ff8b78f0a265f.smokegrenadebundle = bundle;
  truck.var_1e0ff8b78f0a265f.playersintrigger = [];
  truck.var_1e0ff8b78f0a265f enablelinkTo();
  truck.var_1e0ff8b78f0a265f linkTo(truck, var_a89bc83f15301e7, (140, 0, 0), (0, 0, 0));

  if(utility::issharedfuncdefined(#"game", #"makeenterexittrigger")) {
    [[utility::getsharedfunc(#"game", #"makeenterexittrigger")]](truck.var_1e0ff8b78f0a265f, &function_aea65a985ffaf2ea, &function_c83aea94a33a8f5c);
  }

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    utility::callsharedfunc(#"hash_d17d31abbd59d905", #"register", truck.var_1e0ff8b78f0a265f, undefined, radius, height, duration_ms);
  }

  if(!isDefined(truck.var_10c97f5f5008ef41)) {
    truck.var_10c97f5f5008ef41 = utility::function_1808878d1c511ce8();
    truck.var_10c97f5f5008ef41 linkTo(truck, var_a89bc83f15301e7, (140, 0, -100), (0, 0, 0));
  }
}

function function_d96ad411c7647a7d(data) {
  truck = self;

  if(!truck) {
    return;
  }

  truck notify(#"hash_26978444b0755964");

  if(truck.var_1e0ff8b78f0a265f) {
    truck.var_1e0ff8b78f0a265f function_ccb750b822054b1e();
    truck.var_1e0ff8b78f0a265f = undefined;
  }

  if(isDefined(truck.var_10c97f5f5008ef41)) {
    if(truck.var_1f38c5b0d5222c3a) {
      stopFXOnTag(utility::getfx("smoke_effect"), truck.var_10c97f5f5008ef41, "tag_origin");
      truck.var_1f38c5b0d5222c3a = 0;
    }

    truck.var_10c97f5f5008ef41 delete();
    truck.var_10c97f5f5008ef41 = undefined;
  }

  if(truck.playing_sound) {
    truck stoploopsound();
    truck.playing_sound = 0;
    thread utility::play_sound_in_space(data.var_17f7cd9aefaf17d8 ?? "eqp_smoke_grenade_lp_end", truck.origin);
  }
}

function private function_1e8e630c85d2bf32(data, duration_ms, var_762b9bc7a7712bac) {
  self endon(#"hash_26978444b0755964");
  truck = self;
  vfx = utility::getfx("smoke_effect");
  assert(vfx, "<dev string:x134>");
  thread utility::play_sound_in_space(data.var_cd49a721e49fc3d6 ?? "eqp_smoke_grenade_exp", truck.origin);
  truck playLoopSound(data.var_2a302dc673dde92c ?? "eqp_smoke_grenade_lp");
  truck.playing_sound = 1;
  end_time = gettime() + duration_ms;

  while(gettime() < end_time) {
    if(truck.var_1f38c5b0d5222c3a) {
      stopFXOnTag(vfx, truck.var_10c97f5f5008ef41, "tag_origin");
    }

    if(vfx) {
      playFXOnTag(vfx, truck.var_10c97f5f5008ef41, "tag_origin");
      truck.var_1f38c5b0d5222c3a = 1;
    }

    wait var_762b9bc7a7712bac * 0.001;
  }

  truck notify(#"hash_fdf532b557b79b3f");
}

function function_18603e0eb7d8bb55() {
  truck = self;

  if(!truck) {
    return false;
  }

  var_b3bda98608369a71 = truck.var_1cb645692f33f854 ?? 0;
  return gettime() >= var_b3bda98608369a71;
}

function private function_aea65a985ffaf2ea(player, trigger) {
  smoke_grenade::function_56ca448dca08569d(player, trigger);
}

function private function_c83aea94a33a8f5c(player, trigger) {
  smoke_grenade::function_449ca741441193f5(player, trigger);
}

function private function_4d4aab85654b0c2b() {
  function_ccb750b822054b1e();
}

function private function_ccb750b822054b1e() {
  foreach(player in self.playersintrigger) {
    if(!isDefined(player)) {
      continue;
    }

    player thread smoke_grenade::function_6b627e558ba57716(self, 1);
  }

  ent_manager::deregisterspawn();

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe") && isDefined(self.var_4e9283b0a7d994aa)) {
    utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_8f0ee43079ae77e3", self);
  }

  self delete();
}

function function_4b7f47dea0a5b722() {
  level endon(#"game_ended");
  level endon(#"hash_e2c7de5c40160453");
  thread function_7d2b10d1e5b0125b((-18056, -36763, 6199), "evt_ironclad_nuke_siren_dist", 18);
  thread function_7d2b10d1e5b0125b((3456, 48128, 5760), "evt_ironclad_nuke_siren_dist", 21);
  function_170769d041561d59();
  function_f0d642706c3cd210();
}

function private function_170769d041561d59() {
  truck = self;
  var_296cadc80e15dba5 = getEnt("missile_scud_01", #targetname);
  var_296cadc80e15dba5 linkTo(self, "tag_missile_animate", (0, 0, 0), (90, 0, 0));
  truck thread scene::play([truck], "low_idle", "wz_br_cer_cq_missile_truck");
  wait 2;
  truck thread scene::play([truck], "raise_missile", "wz_br_cer_cq_missile_truck");
  wait 30;
  truck thread scene::play([truck], "up_idle", "wz_br_cer_cq_missile_truck");
  level notify(#"hash_ae3dd776684e8aff");
}

function private function_f0d642706c3cd210() {
  truck = self;
  playFX(utility::getfx("vfx_cq_scud_prelaunch"), truck.var_64c1ac0c96717e6c.origin, (-1, 0, 0));
  wait 5;
  truck thread scene::play([truck], "launch_missile");
  stopFXOnTag(utility::getfx("vfx_cq_scud_prelaunch"), truck.var_a751cd5c8001e2f3, "tag_origin");
  playFX(utility::getfx("vfx_cq_scud_buildup"), truck.var_64c1ac0c96717e6c.origin, (-1, 0, 0));
  wait 1.75;
  playFXOnTag(utility::getfx("vfx_cq_scud_trail"), truck.var_64c1ac0c96717e6c, "tag_origin");
  level notify(#"missile_launched");
}

function private function_7d2b10d1e5b0125b(origin, soundalias, delay = 0) {
  wait delay;
  ent = spawn("script_model", origin);
  ent forcenetfieldhighlod(1);
  waitframe();
  ent playLoopSound(soundalias);
  level utility::waittill_any_timeout(40, "game_ended");
  ent stoploopsound();
  waitframe();
  ent delete();
}

function function_8c4af3992f36d9a4() {
  truck = self;
  var_e20ffa255584b56a = truck scene::function_30ae5e4baf26ba77("raise_missile");
  var_a1b321fabbfbfa24 = truck scene::function_30ae5e4baf26ba77("up_idle");
  startfrac = 1;

  if(isDefined(var_e20ffa255584b56a)) {
    if(var_e20ffa255584b56a < 0.5) {
      startfrac = var_e20ffa255584b56a * 2;
      shot = "missile_destroy_a";
    } else {
      startfrac = (var_e20ffa255584b56a - 0.5) * 2;
      shot = "missile_destroy_c";
    }
  } else if(isDefined(var_a1b321fabbfbfa24)) {
    shot = "missile_destroy_b";
  } else {
    return;
  }

  truck thread scene::play([truck], shot, "wz_br_cer_cq_missile_truck", startfrac);
}

function function_24717faf99601fae() {
  truck = self;
  truck thread scene::play([truck], "hatch", "wz_br_cer_cq_missile_truck");
}

function function_9dc09fade0547110() {
  truck = self;
  truck scene::stop();
}

function function_ead720925ab4cf83() {
  if(level.elite_ironclad.truck) {
    return;
  }

  host = gamelogic_mp::gethostplayer();

  if(!isDefined(host)) {
    return;
  }

  spawnorigin = host.origin + anglesToForward(host.angles) * 1000 + (0, 0, 10);
  spawnangles = host.angles * (0, 1, 0);
  overridestruct = {};
  overridestruct.droporigin = spawnorigin;
  overridestruct.dropangles = spawnangles;
  function_a7e2236022afedda(spawnorigin, spawnangles);
}

function function_a79bb4cd2c983fb9(shot, startfrac) {
  truck = self;
  truck thread scene::play([truck], shot, "<dev string:x170>", startfrac);
}

# /