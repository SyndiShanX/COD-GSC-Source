/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a34e6e05805c9de.gsc
*********************************************/

#using script_16ea1b94f0f381b3;
#using script_33e3590e7eb028f3;
#using script_49e4a4c208f44b76;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;

#namespace namespace_2bdecc05800910ee;

function init() {
  if(!isDefined(level.var_1b7719e8fe46996d)) {
    level.var_1b7719e8fe46996d = spawn("script_origin", (0, 0, 0));
  }

  load_laser_fx();
  initsentrysettings();
  scriptable::scriptable_addusedcallbackbypart("trap_defuse_object", &function_baa85dc4dfb4d4a);

  level thread function_5a04fbd2319d659();
}

function load_laser_fx() {
  level._effect["vfx_laser_smoke"] = loadfxasset("vfx_iw8_cp_raid_steampipe_explo");
  level._effect["vfx_laser_pointer"] = loadfxasset("vfx_iw8_cp_red_laser");
  level._effect["vfx_laser_pointer_thermal"] = loadfxasset("vfx_iw8_cp_red_laser_thermalonly");
  level._effect["vfx_laser_pointer_nvg"] = loadfxasset("vfx_iw9_cp_red_laser_nvgonly");
  level._effect["vfx_laser_destroy"] = loadfxasset("vfx_iw8_cp_red_laser_destroy");
  level._effect["vfx_laser_burn"] = loadfxasset("vfx_iw8_cp_raid_lava_laser_burn");
  level._effect["vfx_turret_light"] = loadfxasset("vfx_iw9_cp_turret_light");
  level._effect["vfx_c4_explode"] = loadfxasset("vfx_iw9_core_equip_c4_gen_ch");
  level._effect["vfx_turret_light_5"] = loadfxasset("vfx_iw9_cp_turret_light_0_5s");
  level._effect["vfx_turret_light_175"] = loadfxasset("vfx_iw9_cp_turret_light_1_75s");
  level._effect["vfx_turret_light_2"] = loadfxasset("vfx_iw9_cp_turret_light_2_0s");
  level._effect["vfx_turret_light_3"] = loadfxasset("vfx_iw9_cp_turret_light_3_0s");
  level._effect["vfx_laser_destroy_nvg"] = loadfxasset("vfx_iw9_cp_red_laser_nvgonly_die");
  level._effect["vfx_laser_destroy_end"] = loadfxasset("vfx_iw9_core_lasers_laser_nvg_end_die");
}

function initsentrysettings() {
  level.sentrysettings["bs_laser"] = spawnStruct();
  level.sentrysettings["bs_laser"].health = 999999;
  level.sentrysettings["bs_laser"].maxhealth = 350;
  level.sentrysettings["bs_laser"].burstmin = 20;
  level.sentrysettings["bs_laser"].burstmax = 120;
  level.sentrysettings["bs_laser"].pausemin = 0.15;
  level.sentrysettings["bs_laser"].pausemax = 0.35;
  level.sentrysettings["bs_laser"].maxrange = 4000000;
  level.sentrysettings["bs_laser"].laserrange = 7562500;
  level.sentrysettings["bs_laser"].lockstrength = 2;
  level.sentrysettings["bs_laser"].sentrymodeon = "manual";
  level.sentrysettings["bs_laser"].sentrymodeoff = "sentry_offline";
  level.sentrysettings["bs_laser"].ammo = 200;
  level.sentrysettings["bs_laser"].timeout = 999999;
  level.sentrysettings["bs_laser"].spinuptime = 0.65;
  level.sentrysettings["bs_laser"].overheattime = 8;
  level.sentrysettings["bs_laser"].cooldowntime = 0.1;
  level.sentrysettings["bs_laser"].fxtime = 0.3;
  level.sentrysettings["bs_laser"].streakname = "sentry_gun";
  level.sentrysettings["bs_laser"].weaponinfo = "laser_trap_nvg";
  level.sentrysettings["bs_laser"].playerweaponinfo = "laser_trap_nvg";
  level.sentrysettings["bs_laser"].scriptable = "ks_sentry_turret_mp";
  level.sentrysettings["bs_laser"].modelbasecover = "electronics_ir_laser_device_assembly_nogeo";
  level.sentrysettings["bs_laser"].modelbaseground = "electronics_ir_laser_device_assembly_nogeo";
  level.sentrysettings["bs_laser"].modeldestroyedcover = "electronics_ir_laser_device_assembly_nogeo";
  level.sentrysettings["bs_laser"].modeldestroyedground = "electronics_ir_laser_device_assembly_nogeo";
  level.sentrysettings["bs_laser"].placementhintstring = &"killstreaks_hints/sentry_gun_place";
  level.sentrysettings["bs_laser"].ownerusehintstring = &"killstreaks_hints/sentry_use";
  level.sentrysettings["bs_laser"].otherusehintstring = &"killstreaks_hints/sentry_other_use";
  level.sentrysettings["bs_laser"].dismantlehintstring = &"killstreaks_hints/sentry_dismantle";
  level.sentrysettings["bs_laser"].headicon = 1;
  level.sentrysettings["bs_laser"].teamsplash = "used_sentry_gun";
  level.sentrysettings["bs_laser"].destroyedsplash = "callout_destroyed_sentry_gun";
  level.sentrysettings["bs_laser"].shouldsplash = 1;
  level.sentrysettings["bs_laser"].votimeout = "sentry_shock_timeout";
  level.sentrysettings["bs_laser"].vodestroyed = "sentry_shock_destroy";
  level.sentrysettings["bs_laser"].scorepopup = "destroyed_sentry";
  level.sentrysettings["bs_laser"].lightfxtag = "tag_fx";
  level.sentrysettings["bs_laser"].iskillstreak = 1;
  level.sentrysettings["bs_laser"].headiconoffset = (0, 0, 75);
  level.sentrysettings["bs_laser"].ignoreownerteam = 0;
  level.sentrysettings["bs_laser"].var_c0e7bd1402ecc2ca = 2;
  level.sentrysettings["bs_laser"].laserexplosion = 1;
  level.sentrysettings["bs_laser"].trapmindamage = 100;
  level.sentrysettings["bs_laser"].trapmaxdamage = 200;
  level.sentrysettings["bs_laser"].var_da48ab24dd1cf92e = 384;
  level.sentrysettings["bs_laser"].trapdamageweapon = "frag_grenade_mp";
  level.sentrysettings["bs_laser"].trapmeansofdeath = "MOD_EXPLOSIVE";
}

function function_430f49b9f6e449ac(config, struct, team, model, weapon) {
  turret = spawnturret("misc_turret", struct.origin, weapon);
  turret.team = team;
  turret setturretteam(team);
  turret.angles = struct.angles;
  turret.health = config.maxhealth;
  turret.maxhealth = config.maxhealth;
  turret.momentum = 0;
  turret.heatlevel = 0;
  turret.overheated = 0;
  turret.cooldownwaittime = 2;
  turret.maxrange = config.maxrange;
  turret.laserrange = config.laserrange;

  if(isDefined(struct.radius)) {
    maxdistsq = struct.radius * struct.radius;
    turret.maxrange = int(maxdistsq - maxdistsq * 0.1);
    turret.laserrange = int(maxdistsq);
  }

  turret setModel(model);
  turret makeunusable();
  turret setnodeploy(1);
  turret setdefaultdroppitch(0);
  turret setautorotationdelay(0.2);
  turret maketurretinoperable();
  turret setleftarc(180);
  turret setrightarc(180);
  turret setbottomarc(50);
  turret settoparc(60);
  turret setconvergencetime(0.6, "pitch");
  turret setconvergencetime(0.6, "yaw");
  turret setconvergenceheightpercent(0.65);
  turret setdefaultdroppitch(-89);
  turret setturretmodechangewait(1);
  return turret;
}

function setup_sentry(var_2292d657c73fb74, team, damage_type, turret_model, parent_struct, weapon_info) {
  sentrytype = "bs_laser";
  config = level.sentrysettings[sentrytype];

  if(!isDefined(weapon_info)) {
    weapon_info = level.sentrysettings[sentrytype].weaponinfo;
  }

  if(!isDefined(team)) {
    team = "axis";
  }

  if(!isDefined(var_2292d657c73fb74.angles)) {
    var_2292d657c73fb74.angles = (0, 0, 0);
  }

  if(!isDefined(turret_model)) {
    turret_model = "electronics_ir_laser_device_assembly_nogeo";
  }

  turret = function_430f49b9f6e449ac(config, var_2292d657c73fb74, team, turret_model, weapon_info);
  turret.sentrytype = sentrytype;
  turret.turrettype = sentrytype;
  turret.damage_type = damage_type;
  turret emp_debuff::set_start_emp_callback(&sentryturret_empstarted);
  turret emp_debuff::set_clear_emp_callback(&sentryturret_empcleared);
  turret emp_debuff::allow_emp(0);
  var_2292d657c73fb74.turret = turret;
  turret.sentry_struct = var_2292d657c73fb74;
  turret.parent_struct = parent_struct;

  if(!isDefined(level.killstreak_additional_targets)) {
    level.killstreak_additional_targets = [];
  }

  level.killstreak_additional_targets[level.killstreak_additional_targets.size] = turret;

  if(!isDefined(level.var_9102adf30a9660e)) {
    level.var_9102adf30a9660e = [];
  }

  level.var_9102adf30a9660e[level.var_9102adf30a9660e.size] = turret;
  turret setmode(level.sentrysettings[turret.turrettype].sentrymodeon);
  turret emp_debuff::allow_emp(1);
  turret sentryturret_empupdate();
  turret laseron();
  turret thread function_8403b85629cedf8e();
  turret thread function_7c5485c86804c658();
  turret notify(#"hash_5188a4655978bc17");
  return turret;
}

function sentryturret_empstarted(data) {
  if(isPlayer(data.attacker) && game_utility::getgametype() != "wm") {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"dmz_lasertrap_disabled");
    }
  }

  sentryturret_empupdate();
}

function sentryturret_empcleared(isdeath) {
  if(isdeath) {
    return;
  }

  sentryturret_empupdate();
}

function sentryturret_empupdate() {
  if(emp_debuff::is_empd()) {
    self turretfiredisable();
    self setmode(level.sentrysettings[self.turrettype].sentrymodeoff);
    self laseroff();
    return;
  }

  if(!self.killed && !self.defused) {
    self turretfireenable();
    self setmode(level.sentrysettings[self.turrettype].sentrymodeon);
    self laseron();
  }
}

function sentryturret_setinactive(turret) {
  turret setdefaultdroppitch(30);
  turret setmode(level.sentrysettings[turret.turrettype].sentrymodeoff);
}

function function_8403b85629cedf8e() {
  self endon(#"death");
  self endon(#"exit_idle");
  self endon(#"hash_64d9a38e75d4a018");

  if(self.state == "idle") {
    return;
  }

  self stopfiring();
  self.state = "idle";
  self notify(#"hash_e76782adbe0e9760");
  self notify(#"stop_shooting");
  tag = "tag_laser";

  if(!utility::hastag(self.model, tag)) {
    tag = "tag_turret";
  }

  if(isDefined(self.idle_func)) {
    self[[self.idle_func]]();
    return;
  }

  sentry_origin = self.sentry_struct.origin;
  sentry_angles = self.sentry_struct.angles;
  var_e432fe869ef8941a = anglesToForward(sentry_angles);
  var_5f6ef71be6921dfa = anglestoup(sentry_angles);
  var_2a97b2108bfcdbda = anglestoleft(sentry_angles);
  var_68b37b2b4ea5dd55 = anglestoright(sentry_angles);
  maxangle = 15;
  var_fde680674fa81066 = rotatepointaroundvector(var_5f6ef71be6921dfa, var_e432fe869ef8941a, maxangle);
  var_f19044cc6c3a3489 = vectorNormalize(vectorcross(var_fde680674fa81066, var_5f6ef71be6921dfa));
  var_f26c1ac5fac945d4 = vectorcross(var_f19044cc6c3a3489, var_fde680674fa81066);
  var_57b6f12fbe0ce29c = axistoangles(var_fde680674fa81066, var_f19044cc6c3a3489, var_f26c1ac5fac945d4);
  var_8563f5721f6c07b1 = rotatepointaroundvector(var_5f6ef71be6921dfa, var_e432fe869ef8941a, maxangle * -1);
  var_c917f6711bd512f2 = vectorNormalize(vectorcross(var_8563f5721f6c07b1, var_5f6ef71be6921dfa));
  var_cb3a1f5fb09d4d3d = vectorcross(var_c917f6711bd512f2, var_8563f5721f6c07b1);
  var_426b929eec6de853 = axistoangles(var_8563f5721f6c07b1, var_c917f6711bd512f2, var_cb3a1f5fb09d4d3d);
  sentry_angles_up = vectortoangles(var_5f6ef71be6921dfa);
  sentry_angles_fwd = vectortoangles(var_e432fe869ef8941a);
  sentry_angles_left = vectortoangles(var_2a97b2108bfcdbda);
  sentry_angles_right = vectortoangles(var_68b37b2b4ea5dd55);
  self function_a0d3d838694fe8e1(var_e432fe869ef8941a);
  self.aimlocation = self gettagorigin(tag) + anglesToForward(self gettagangles(tag)) * 3000;

  if(getdvarint(@ "hash_388b2c9297bbe819", 0) != 0) {
    debugstar(self gettagorigin(tag), (1, 1, 0), 5000, tag, 0.1);
  }

  raytrace_contents = trace::create_world_contents();

  if(!self.sentry_struct function_ce453bcdefcb861()) {
    sentry_origin = self gettagorigin(tag);
    newdir = anglesToForward(sentry_angles_fwd);
    newpos = sentry_origin + newdir * 2000;
    trace = trace::ray_trace(sentry_origin, newpos, self, raytrace_contents);
    end = trace["position"];
    self.aimlocation = (newpos[0], newpos[1], sentry_origin[2]);
    self function_a0d3d838694fe8e1(self.aimlocation - sentry_origin);
    vmidpoint = (sentry_origin + end) / 2;
    function_c9f65560d0025f19(1, vmidpoint);
    waitframe();

    while(true) {
      function_ac50977193ad7ec8(var_57b6f12fbe0ce29c, 10, "left");
      function_ac50977193ad7ec8(sentry_angles_fwd, 10, "fwd");
      function_ac50977193ad7ec8(var_426b929eec6de853, 10, "right");
      function_ac50977193ad7ec8(sentry_angles_fwd, 10, "fwd");
    }

    return;
  }

  tag = "tag_laser";

  if(!utility::hastag(self.model, tag)) {
    tag = "tag_turret";
  }

  sentry_origin = self gettagorigin(tag);
  newpos = sentry_origin + var_e432fe869ef8941a * 2000;
  trace = trace::ray_trace(sentry_origin, newpos, self, raytrace_contents);
  end = trace["position"];
  self.aimlocation = (end[0], end[1], sentry_origin[2]);
  vmidpoint = (sentry_origin + end) / 2;
  thread function_c9f65560d0025f19(undefined, vmidpoint);
}

function vectortoanglessafe(forward, up) {
  right = vectorcross(forward, up);
  up = vectorcross(right, forward);
  angles = axistoangles(forward, right, up);
  return angles;
}

function function_ac50977193ad7ec8(angles, timehere = 4, debug_text) {
  timemove = timehere * 0.7;
  timestop = timehere - timemove;
  tag = "tag_laser";

  if(!utility::hastag(self.model, tag)) {
    tag = "tag_turret";
  }

  sentry_origin = self gettagorigin(tag);
  newdir = anglesToForward(angles);
  newpos = sentry_origin + newdir * 2000;
  newposfinal = (newpos[0], newpos[1], sentry_origin[2]);
  var_757a5bfcf5cb53f0 = self.aimlocation;
  timestart = gettime();
  timetotal = timemove * 1000;

  while(true) {
    timepass = gettime() - timestart;

    if(timepass > timetotal) {
      break;
    }

    self.aimlocation = vectorlerp(var_757a5bfcf5cb53f0, newposfinal, timepass / timetotal);
    self function_a0d3d838694fe8e1(self.aimlocation - sentry_origin);
    waitframe();
  }

  if(getdvarint(@ "hash_69de6d4d9ba136d1", 0)) {
    if(isDefined(debug_text)) {
      announcement(debug_text);
    }

    level thread debug_utility::drawline(self.origin, newposfinal, timehere, (1, 0, 0));
  }

  wait timestop;
}

function function_f08fb1dede4695bf(struct, turrets, var_9f96afbf0099a58e, owner) {
  scriptablename = var_9f96afbf0099a58e ?? "dmz_lasertrap";
  struct.defuseobj = spawnscriptable(scriptablename, struct.origin, struct.angles);
  struct.defuseobj.turret_structs = utility::getStructArray(struct.target, "targetname");
  struct.defuseobj.parent_struct = struct;

  if(isDefined(owner)) {
    struct.owner = owner;
  }

  if(!isDefined(level.var_fe18ff6ea6360f80)) {
    level.var_fe18ff6ea6360f80 = [];
  }

  level.var_fe18ff6ea6360f80[level.var_fe18ff6ea6360f80.size] = struct;

  if(function_31579636ccaca2a8()) {
    flags::function_2f3408423ccc9b2e("prematch_done");
    waitframe();

    foreach(turret in turrets) {
      turret thread function_bebd673e8e3f2ded(struct);
    }
  }
}

function function_31579636ccaca2a8() {
  if(getdvarint(@ "hash_7693c920bebdb71b", 1) != 0) {
    return true;
  }

  return false;
}

function function_baa85dc4dfb4d4a(instance, part, state, player, bautouse, usestring) {
  if(part == "trap_defuse_object") {
    instance setscriptablepartstate("trap_defuse_object", "off");
    defusestruct = instance.parent_struct;
    spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(defusestruct.origin, defusestruct.angles);
    namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc("brloot_offhand_c4", 1, spawnoptions);
    playsoundatpos(defusestruct.origin, "cp_laser_disable");

    foreach(turret in defusestruct.turrets) {
      sentryturret_setinactive(turret);
      playFX(level._effect["vfx_laser_destroy_nvg"], turret.origin);
      start = turret gettagorigin("tag_laser");
      trace = trace::ray_trace(start, turret.aimlocation);
      end = trace["position"];
      playFX(level._effect["vfx_laser_destroy_end"], start);
      playFX(level._effect["vfx_laser_destroy_end"], end);
      turret setmode("sentry_offline");
      turret laseroff();
      turret.defused = 1;

      if(function_31579636ccaca2a8()) {
        turret thread function_60c21e88d31051fa();
      }

      turret notify(#"hash_64d9a38e75d4a018");

      if(!turret.sentry_struct function_ce453bcdefcb861()) {
        turret function_2e9b676efd2c487(1);
        continue;
      }

      turret function_2e9b676efd2c487();
    }

    if(isDefined(player)) {
      var_d22200b8f07f81cd = utility::getsharedfunc(#"lasertrap", #"hash_d377d80e7543449c");

      if(isDefined(var_d22200b8f07f81cd)) {
        [[var_d22200b8f07f81cd]](player);
        return;
      }

      if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
        player thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"dmz_lasertrap_defused");
      }
    }
  }
}

function function_60c21e88d31051fa() {
  if(isDefined(self.parent_struct.script_index)) {
    if(self.parent_struct.script_index == "0.5") {
      stopFXOnTag(level._effect["vfx_turret_light_5"], self, "tag_fx");
    }

    if(self.parent_struct.script_index == "1.75") {
      stopFXOnTag(level._effect["vfx_turret_light_175"], self, "tag_fx");
    }

    if(self.parent_struct.script_index == "2") {
      stopFXOnTag(level._effect["vfx_turret_light_2"], self, "tag_fx");
    }

    if(self.parent_struct.script_index == "3") {
      stopFXOnTag(level._effect["vfx_turret_light_3"], self, "tag_fx");
    }
  }
}

function function_7c5485c86804c658() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_64d9a38e75d4a018");
  flags::function_2f3408423ccc9b2e("prematch_done");
  var_3de5f77bed49cb9f = level.sentrysettings["bs_laser"];
  delayseconds = var_3de5f77bed49cb9f.var_c0e7bd1402ecc2ca;

  if(delayseconds > 0) {
    wait delayseconds;
  }

  raytrace_contents = trace::create_character_contents();

  while(true) {
    if(emp_debuff::is_empd()) {
      waitframe();
      continue;
    }

    start = self gettagorigin("tag_laser");
    nearby_player = function_47c86977a18df38b(level.players, start, 1024);

    if(isDefined(nearby_player)) {
      waitframe();
      continue;
    }

    trace = trace::ray_trace(start, self.aimlocation);
    end = trace["position"];

    if(getdvarint(@ "hash_388b2c9297bbe819", 0) != 0) {
      line(start, end, (1, 0, 0), 1, 0, 1);
    }

    trace = trace::ray_trace(start, end, [], raytrace_contents);

    if(isDefined(trace["entity"]) && trace["hittype"] == "hittype_entity") {
      if(isPlayer(trace["entity"])) {
        player = trace["entity"];

        if(var_3de5f77bed49cb9f.ignoreownerteam && player.pers["team"] == self.team) {
          waitframe();
          continue;
        }

        defuse_struct = self.parent_struct;

        if(isPlayer(player)) {
          player.var_92571c6ed4c9c936 = 1;
          player.shouldskipdeathsshield = 1;
        }

        playsoundatpos(defuse_struct.origin, "cp_laser_trigger");
        wait 0.65;

        if(game_utility::getgametype() == "wm") {
          var_203ee8626a4c387a = anglesToForward(defuse_struct.angles);

          if(var_203ee8626a4c387a[0] > 0) {
            var_203ee8626a4c387a = (1, var_203ee8626a4c387a[1], 0);
          } else {
            var_203ee8626a4c387a = (-1, var_203ee8626a4c387a[1], 0);
          }

          if(var_203ee8626a4c387a[1] > 0) {
            var_203ee8626a4c387a = (var_203ee8626a4c387a[0], 1, 0);
          } else {
            var_203ee8626a4c387a = (var_203ee8626a4c387a[0], -1, 0);
          }

          playsoundatpos(defuse_struct.origin + (var_203ee8626a4c387a[0], var_203ee8626a4c387a[1], 0) * 10, "cp_laser_expl");
        } else {
          playsoundatpos(defuse_struct.origin, "cp_laser_expl");
        }

        mindamage = getdvarint(@ "hash_ea6e58c378d245e5", var_3de5f77bed49cb9f.trapmindamage);
        maxdamage = getdvarint(@ "hash_d5ff13fe4588f203", var_3de5f77bed49cb9f.trapmaxdamage);
        traprange = getdvarint(@ "hash_db8f6fd15e9a7db6", var_3de5f77bed49cb9f.var_da48ab24dd1cf92e);
        meansofdeath = var_3de5f77bed49cb9f.trapmeansofdeath;
        damageweapon = var_3de5f77bed49cb9f.trapdamageweapon;
        attacker = defuse_struct.owner ?? level.var_1b7719e8fe46996d;

        foreach(turr in defuse_struct.turrets) {
          if(!turr emp_debuff::is_empd() && var_3de5f77bed49cb9f.laserexplosion) {
            level.var_1b7719e8fe46996d radiusdamage(turr.soundorg.origin, traprange, maxdamage, mindamage, attacker, meansofdeath, damageweapon);
          }
        }

        level.var_1b7719e8fe46996d radiusdamage(defuse_struct.origin, traprange, maxdamage, mindamage, attacker, meansofdeath, damageweapon);
        playrumbleonposition("grenade_rumble", defuse_struct.origin);
        earthquake(0.45, 0.7, defuse_struct.origin, 800);
        level notify(#"hash_5fe8b0590cfefa4c");
        playFX(level._effect["vfx_laser_destroy_nvg"], start);
        playFX(level._effect["vfx_laser_destroy_end"], start);
        playFX(level._effect["vfx_laser_destroy_nvg"], end);
        playFX(level._effect["vfx_laser_destroy_end"], end);

        foreach(turret in defuse_struct.turrets) {
          if(!turret.sentry_struct function_ce453bcdefcb861()) {
            turret function_2e9b676efd2c487(1);
          } else {
            turret function_2e9b676efd2c487();
          }

          if(self != turret) {
            thread function_9651333190e090e8(turret);
          }
        }

        if(isDefined(defuse_struct.defuseobj)) {
          defuse_struct.defuseobj setscriptablepartstate("trap_defuse_object", "off");
          playFX(level._effect["vfx_c4_explode"], defuse_struct.defuseobj.origin);
        }

        thread function_9651333190e090e8(self);
        return;
      }
    }

    waitframe();
  }
}

function function_9651333190e090e8(turret) {
  turret playSound("recon_drone_explode");

  if(function_31579636ccaca2a8()) {
    turret thread function_60c21e88d31051fa();
  }

  sentryturret_setinactive(turret);
  turret.killed = 1;
  turret laseroff();
  turret notify(#"hash_64d9a38e75d4a018");
}

function function_ce453bcdefcb861() {
  if(self.script_groupname == "nomove") {
    return true;
  }

  return false;
}

function function_bebd673e8e3f2ded(struct) {
  self endon(#"death");
  self endon(#"hash_64d9a38e75d4a018");

  if(isDefined(struct.script_index)) {
    if(struct.script_index == "0.5") {
      playFXOnTag(level._effect["vfx_turret_light_5"], self, "tag_fx");
      return;
    }

    if(struct.script_index == "1.75") {
      playFXOnTag(level._effect["vfx_turret_light_175"], self, "tag_fx");
      return;
    }

    if(struct.script_index == "2") {
      playFXOnTag(level._effect["vfx_turret_light_2"], self, "tag_fx");
      return;
    }

    if(struct.script_index == "3") {
      playFXOnTag(level._effect["vfx_turret_light_3"], self, "tag_fx");
    }
  }
}

function function_c9f65560d0025f19(var_dfbd063361cf6826, var_62775975f5489e9f) {
  self endon(#"death");

  if(isvector(var_62775975f5489e9f)) {
    self.soundorg = spawn("script_model", var_62775975f5489e9f);
  } else {
    self.soundorg = spawn("script_model", self.origin);
  }

  self.soundorg setModel("tag_origin");
  waitframe();

  if(!var_dfbd063361cf6826) {
    self.soundorg playLoopSound("cp_laser_idle");
    return;
  }

  self.soundorg linkTo(self, "tag_aim_pivot");
  self.soundorg playLoopSound("cp_laser_mvmt");
}

function function_2e9b676efd2c487(var_dfbd063361cf6826) {
  if(!var_dfbd063361cf6826) {
    self.soundorg stoploopsound("cp_laser_idle");
  } else {
    self.soundorg stoploopsound("cp_laser_mvmt");
  }

  self.soundorg delete();
}

function function_5a04fbd2319d659() {
  level endon(#"game_ended");
  setdevdvarifuninitialized(@ "hash_388b2c9297bbe819", 0);

  while(true) {
    if(getdvarint(@ "hash_388b2c9297bbe819", 0) != 0 && isDefined(level.var_fe18ff6ea6360f80)) {
      for(i = 0; i < level.var_fe18ff6ea6360f80.size; i++) {
        trap = level.var_fe18ff6ea6360f80[i];
        sphere(trap.origin, 32, (1, 0, 0), 0, 1);
        text = "<dev string:x24>";

        if(isDefined(trap.defuseobj)) {
          text = "<dev string:x25>" + trap.defuseobj getscriptablepartstate("<dev string:x30>");
          turrets = trap.turrets ?? trap.defuseobj.turret_structs;

          foreach(turret in turrets) {
            if(isDefined(turret)) {
              line(trap.origin, turret.origin, (1, 1, 0), 0.8, 0, 1);
            }
          }
        } else {
          text = "<dev string:x43>";
        }

        print3d(trap.origin, text, (1, 0, 0), 1, 0.7, 1, 0);
      }
    }

    waitframe();
  }
}

# /