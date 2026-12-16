/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\ob_soldier_util.gsc
******************************************/

#using script_1284b3cfbb3c5dff;
#using script_16ea1b94f0f381b3;
#using script_2304453c69e996e2;
#using scripts\mp\equipment\haywire.gsc;
#using script_4826e8d989e9435b;
#using script_53c2c322b3861114;
#using scripts\mp\killstreaks\airstrike.gsc;
#using script_d8c202a343c56c2;
#using script_f3a280c3232484d;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\targetmarkergroups;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\ai_sentry_turret;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\equipment\at_mine;
#using scripts\mp\equipment\claymore;
#using scripts\mp\equipment_interact;
#using scripts\mp\hostmigration;
#using scripts\mp\killstreaks\helper_drone;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\supers;
#using scripts\mp\utility\damage_utility;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\entity;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\weapons;
#using scripts\stealth\enemy;

#namespace ob_soldier_util;

function private autoexec __init__system__() {
  system::register(#"hash_ac88289665df77b6", undefined, &init, undefined);
}

function init() {
  utility::registersharedfunc("ob_mine", #"hack", &function_de49ecb2b2b3b608);
  utility::registersharedfunc("ob_ai_turret", #"hack", &function_c9b8f31373ec12e4);
  var_f7811845d861eff = getdvarint(@ "hash_fbf1f61ed9e7df9", 3);
  level.var_fb55efbfd68efe25 = throttle::throttle_initialize("ob_toggleable_cover", var_f7811845d861eff);
  level thread function_c28de033c13b351f();
  scriptable::scriptable_addnotifycallback("landmine_damaged", &function_51afb37c31e8f678);
  scriptable::scriptable_addnotifycallback("tripwire_damaged", &function_bdc0dd167b6814f);
}

function function_81d41af40c224b99() {}

function function_2d35e1f7c116b33(aitype, position, angles, team, tier, groupname) {
  if(aitype == "civ") {
    var_ac1107852a4a4547 = "jup_ob_civ_base";
    team = "civilian";
  } else {
    if(isDefined(team) == 0) {
      team = "team_hundred_ninety";
    }

    if(!isDefined(aitype)) {
      aitype = "grunt";
    }

    if(!isDefined(tier)) {
      tier = 1;
    }

    if(aitype == "zombie") {
      var_ac1107852a4a4547 = function_b3988325430ce242("zombie_base");
    } else if(aitype == "armored_zombie") {
      var_ac1107852a4a4547 = function_b3988325430ce242("zombie_base_armored_heavy");
    } else if(team == "allies") {
      var_ac1107852a4a4547 = "jup_ob_ally_" + aitype + "_base";
    } else {
      var_ac1107852a4a4547 = "jup_ob_enemy_" + aitype;
    }
  }

  agent = mp_agent::spawnnewagentaitype(var_ac1107852a4a4547, position, angles, team);

  if(isDefined(agent)) {
    if(isDefined(groupname) && aitype != "civ" && aitype != "zombie") {
      function_c5c27c1046c3cfaa(agent, groupname);
    }

    if(isDefined(agent)) {
      agent.aitype = aitype;
    }

    if(!threatbiasgroupexists(team)) {
      createthreatbiasgroup(team);
    }

    agent setthreatbiasgroup(team);
  }

  return agent;
}

function function_c5c27c1046c3cfaa(agent, groupname) {
  if(isDefined(agent) && isDefined(groupname)) {
    agent.script_stealthgroup = groupname;
    agent thread enemy::main();
  }
}

function function_9efd0a7721577694() {}

function function_5dfdbe19a599ae9d(center, radius) {
  var_168d74e8204c2d47 = getaiarrayinradius(center, radius);
  var_ad63424e4995c52c = [];

  foreach(ai in var_168d74e8204c2d47) {
    if(!function_98c160485389b9a0(ai, var_ad63424e4995c52c, 256)) {
      marker = spawnscriptable("ob_zombie_cleanup_marker", ai.origin);
      marker setscriptablepartstate("target", "on");
      scriptable::scriptable_addnotifycallback("detonate", &function_8d5f333cb82aff48);
      var_ad63424e4995c52c[var_ad63424e4995c52c.size] = ai.origin;
      wait randomfloatrange(0.15, 0.25);
    }
  }

  wait 1;
}

function function_8d5f333cb82aff48(instance, note, param, var_64ffacba090c91be) {
  radiusdamage(instance.origin, 356, 1000, 800, undefined, "MOD_EXPLOSIVE");
}

function function_98c160485389b9a0(ai, var_ad63424e4995c52c, radius) {
  foreach(var_39b98d925d8c4ec9 in var_ad63424e4995c52c) {
    if(utility::ispointinsidecircle(ai.origin, var_39b98d925d8c4ec9, radius)) {
      return true;
    }
  }

  return false;
}

function function_832c84c566bf7390() {}

function function_9e645c16d9c070a7(pos, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820, angles, var_9c3caabdf395474) {
  assert(isDefined(owner), "<dev string:x24>");

  if(level.gametype == "ob") {
    assert(var_9c3caabdf395474 == 1, "<dev string:x3b>");
  }

  if(var_9c3caabdf395474 || getdvarint(@ "hash_7afe2223c479d2f2", 0)) {
    return function_57f0767635eaffda(pos, angles, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820);
  }

  return function_8c713ece744a2965(pos, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820);
}

function function_57f0767635eaffda(origin, angles, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820) {
  if(!angles) {
    angles = (0, 0, 0);
  }

  mine = spawnscriptable("equip_landmine_sat_ob_entless_b", origin + (0, 0, 2), angles);
  assert(isDefined(mine), "<dev string:x6c>");

  if(var_8de6f80b3674ce04) {
    mine thread function_7f20eaac20704cd2(var_8de6f80b3674ce04);
  }

  if(owner) {
    mine.owner = owner;
  }

  mine.var_b8e92a93af2aa003 = 1;
  mine.team = "team_hundred_ninety";
  mine.var_c1089798acb6ddaf = var_bebe2f0ae3cf4820 ? var_bebe2f0ae3cf4820 : 150;
  mine.radius = mine.var_c1089798acb6ddaf;
  mine.attacker = mine.owner;
  mine setscriptablepartstate("visibility", "show", 0);
  mine thread at_mine::at_mine_watch_game_end();
  level thread function_8d3a43bb0cc6c28d(mine, undefined);
  return mine;
}

function function_51afb37c31e8f678(mine, note, param, var_64ffacba090c91be) {
  if(!mine.exploded) {
    mine callback::callback(#"hash_9357451f2536bb84", {
      #attacker: var_64ffacba090c91be
    });

    if(isDefined(var_64ffacba090c91be) && isDefined(mine.owner) && var_64ffacba090c91be != mine.owner) {
      var_64ffacba090c91be thread namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_ae06df7368bd2eda");
    }

    mine thread landmine::function_a135263868e889da(var_64ffacba090c91be);
  }
}

function function_8c713ece744a2965(pos, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820) {
  mine = magicgrenademanual("sat_landmine_ob", pos + (0, 0, 15), (0, 0, 1));
  mine waittill(#"missile_stuck", stuckto, hitent, surfacetype, velocity, position, normal);

  if(isDefined(var_8de6f80b3674ce04)) {
    mine thread function_7f20eaac20704cd2(var_8de6f80b3674ce04);
  }

  if(isDefined(owner)) {
    mine.owner = owner;
  }

  mine.team = "team_hundred_ninety";
  mine.var_c1089798acb6ddaf = var_bebe2f0ae3cf4820 ?? 150;
  mine setscriptablepartstate("visibility", "show", 0);
  mine setscriptablepartstate("floats", "hide", 0);
  mine thread at_mine::at_mine_watch_game_end();

  if(isDefined(stuckto)) {
    mine linkTo(stuckto);
  }

  level thread function_8d3a43bb0cc6c28d(mine, surfacetype);
  return mine;
}

function function_5b25817a9f279a81(pos, var_8de6f80b3674ce04, owner, var_bebe2f0ae3cf4820, angles = (0, 0, 1)) {
  mine = spawnscriptable("equip_claymore_ob", pos + (0, 0, 4), angles);
  mine.bundle = getscriptbundle(%"hash_6cc09ff20508d547");

  if(isDefined(var_8de6f80b3674ce04)) {
    mine thread function_7f20eaac20704cd2(var_8de6f80b3674ce04);
  }

  if(isDefined(owner)) {
    mine.owner = owner;
  }

  mine.team = "team_hundred_ninety";
  mine.var_c1089798acb6ddaf = var_bebe2f0ae3cf4820 ?? 150;
  mine setscriptablepartstate("visibility", "show", 0);
  mine thread claymore::function_53854bd4f3d033d3();
  level thread function_79706c68c38ada(mine);
  return mine;
}

function function_79706c68c38ada(grenade) {
  grenade endon(#"mine_destroyed");
  grenade endon(#"death");
  grenade.equipmentref = "equip_claymore_mp";
  grenade.deletefunc = &claymore::claymore_delete;
  grenade.weapon_name = "claymore_mp";
  level.var_5d17f61f979072ee[grenade.index] = grenade;
  grenade setscriptablepartstate("plant", "active", 0);
  grenade.planted = 1;
  grenade notify(#"hash_fcf7f112146bb8f1");
  grenade emp_debuff::set_apply_emp_callback(&claymore::claymore_empapplied);
  grenade haywire::function_7f69a1eb3d590f76(&claymore::function_a0bd3217832fded7);
  grenade thread ob_mine_trigger();
  grenade thread claymore::claymore_watchfortrigger();
  grenade thread claymore::claymore_explodeonnotify();
  grenade.weapon_name = "claymore_mp";
}

function function_8d3a43bb0cc6c28d(grenade, surfacetype) {
  grenade endon(#"mine_destroyed");
  grenade endon(#"death");
  grenade setscriptablepartstate("plant", "active", 0);

  if(isent(grenade)) {
    grenade missilethermal();
    grenade missileoutline();
    grenade setnodeploy(1);
    grenade enableplayermarks("equipment");
  }

  grenade.equipmentref = "equip_at_mine";
  grenade.deletefunc = &at_mine::at_mine_delete;
  grenade weapon::registermine();
  grenade.var_b39fd266ee8b54ea = getdvarint(@ "hash_b6f86ed8c140d85", 125);
  grenade.damage_min = grenade.var_b39fd266ee8b54ea / 2;
  grenade setscriptablepartstate("plant", "active", 0);

  if(isent(grenade)) {
    grenade enableplayermarks(#"equipment");
  }

  grenade.planted = 1;
  grenade notify(#"hash_fcf7f112146bb8f1");

  if(isent(grenade)) {
    grenade sentientpoolmanager::registersentient("Lethal_Static", "team_hundred_ninety", 1);
    grenade thread weapons::minedamagemonitor();
    wait 0.75;

    if(grenade.touchedmovingplatform) {
      grenade thread landmine::function_7637c9ec1ff2fe30();
    }

    wait 0.75;
    grenade thread equipment_interact::remoteinteractsetup(&landmine::function_a135263868e889da, 1, 1);
  }

  grenade emp_debuff::set_apply_emp_callback(&namespace_4b1502c8e2b1856c::function_d5d1dd9e9993b1ab);
  grenade setscriptablepartstate("arm", "active", 0);
  grenade thread ob_mine_trigger();
  grenade thread landmine::function_bcb65ad5d65b57fd();
  grenade thread landmine::function_163bff4204a0e9cf();
  grenade.weapon_name = "sat_landmine_mp";
  grenade.bundle = namespace_9d8e359c3b1041e5::getsuperbundlefromoffhandweaponnamesharedfunc(grenade.weapon_name);
  iconoffset = 2;
  grenade utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_mine");
}

function function_de49ecb2b2b3b608(var_e47a9edb8bd5d971, attacker) {
  self.team = attacker.team;
  self.headiconid = namespace_9d8e359c3b1041e5::setheadiconfactionimagesharedfunc(1, 2, undefined, undefined, undefined, 0.1, 1, 0, undefined, undefined, level.gamemodebundle.var_23132e4a260bbcc6 ?? "ui_hud_icon_field_upgrade", "icon_small");
  landmine::function_c72d2225423a4874(var_e47a9edb8bd5d971, attacker);
}

function ob_mine_trigger() {
  self endon(#"hash_a849f29c25ca6c9c");
  self endon(#"mine_destroyed");
  self endon(#"death");

  if(!isDefined(level.var_aa514999eb26be09)) {
    level.var_aa514999eb26be09 = throttle::throttle_initialize("ob_mine_trigger", 10, undefined, 500);
  }

  if(!isDefined(level.var_af3b1f1c1cca1a29)) {
    level.var_af3b1f1c1cca1a29 = physics_createcontents(["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_ainosight"]);
  }

  while(true) {
    throttle::throttle_wait_in_queue(level.var_aa514999eb26be09, self);
    var_2cc4f50e7fd8a02 = entity::function_cd55d7a649cb9c44(self.origin, self.var_c1089798acb6ddaf);
    vehicles = vehicle_getarrayinradius(self.origin, 300);

    if(vehicles.size > 0) {
      foreach(vehicle in vehicles) {
        if(isDefined(vehicle.team) && (vehicle.team == self.team || vehicle.team == "neutral")) {
          vehicles = arrayremove(vehicles, vehicle);
        }
      }
    }

    foreach(guy in var_2cc4f50e7fd8a02) {
      if(guy.team == self.team) {
        var_2cc4f50e7fd8a02 = arrayremove(var_2cc4f50e7fd8a02, guy);
        continue;
      }

      canseetarget = trace::ray_trace_passed(self.origin + (0, 0, 10), guy getEye(), undefined, level.var_af3b1f1c1cca1a29);

      if(!canseetarget) {
        var_2cc4f50e7fd8a02 = arrayremove(var_2cc4f50e7fd8a02, guy);
        continue;
      }

      break;
    }

    ents = arraycombine(var_2cc4f50e7fd8a02, vehicles);

    if(ents.size > 0) {
      self notify(#"trigger_grenade", ents);
    }

    wait 0.1;
  }
}

function function_7f20eaac20704cd2(var_8de6f80b3674ce04) {
  badplace_cylinder(var_8de6f80b3674ce04, 0, self.origin, 100, 100, "team_hundred_ninety");
  self waittill(#"death");
  badplace_delete(var_8de6f80b3674ce04);
}

function function_bf886d43eec9d5de(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(eattacker.classname != "worldspawn") {
    instance notify(#"hash_e3701ace4b44fe80", eattacker);
  }
}

function function_bdc0dd167b6814f(trapdevice, note, param, var_64ffacba090c91be) {
  trapdevice.tripwire.trigger notify(#"trigger", var_64ffacba090c91be);
}

function function_d30938a3513d733d() {}

function function_9cd8cc32adbf26c6(struct, using_vehicle_turret = 1) {
  if(!isDefined(level.aisentryturrets)) {
    ai_sentry_turret::init();
  }

  if(using_vehicle_turret) {
    sentry = function_96a9d4af38ce5ca6(struct);
  } else {
    sentry = function_67e02d508a7ee92d(struct);
  }

  level.aisentryturrets.spawnedturrets[level.aisentryturrets.spawnedturrets.size] = sentry;
  return sentry;
}

function function_fc6e58e10547459b(a_structs) {
  assert(isarray(a_structs));
  assert(a_structs.size == 0 || isDefined(a_structs[0].origin));
  activity = self;

  if(!isstruct(activity) || activity == level) {
    activity = {};
    activity.var_41964d9110b1cf5 = namespace_10644456bd81b45c::function_33913e883ed9bb61();
  }

  foreach(struct in a_structs) {
    struct.var_b9ac62a4e325b4be = #"killstreak";
    activity namespace_20068dc888f24d36::function_dc1df167aa3886ac(struct, undefined, undefined, 0, 1);
  }
}

function function_ee2d8b51c96bb64a() {
  if(getdvarint(@ "hash_72b30f1696eedd3f", 1) == 1 && isDefined(level.sentrysettings["ai_sentry_turret"])) {
    level.sentrysettings["ai_sentry_turret"].health = getdvarint(@ "hash_85190757115145bb", 99999);
    level.sentrysettings["ai_sentry_turret"].maxhealth = getdvarint(@ "hash_36397d237d9e8cc4", 450);
    level.sentrysettings["ai_sentry_turret"].burstmin = getdvarint(@ "hash_a46feb5e2592f0f2", 10);
    level.sentrysettings["ai_sentry_turret"].burstmax = getdvarint(@ "hash_a44cf55e256cbf38", 15);
    level.sentrysettings["ai_sentry_turret"].pausemin = getdvarfloat(@ "hash_e20bff747c64b106", 0.5);
    level.sentrysettings["ai_sentry_turret"].pausemax = getdvarfloat(@ "hash_e22f11747c8b2054", 1);
    level.sentrysettings["ai_sentry_turret"].lockstrength = getdvarint(@ "hash_ceced053aef1994e", 2);
    level.sentrysettings["ai_sentry_turret"].spinuptime = getdvarfloat(@ "hash_b61a77e4372e219c", 1.3);
    level.sentrysettings["ai_sentry_turret"].overheattime = getdvarfloat(@ "hash_dcf790014985321b", 8);
    level.sentrysettings["ai_sentry_turret"].cooldowntime = getdvarfloat(@ "hash_fc469fa788fee5e8", 0.3);
    level.sentrysettings["ai_sentry_turret"].burstmaxtime = getdvarint(@ "hash_820588da04a51de4", 4);
    level.sentrysettings["ai_sentry_turret"].var_cb2d3675356e0b50 = getdvarfloat(@ "hash_72f2a62608ca10c1", 1.5);
    level.sentrysettings["ai_sentry_turret"].leftarc = getdvarint(@ "hash_a3e7f06749d721bf", 95);
    level.sentrysettings["ai_sentry_turret"].rightarc = getdvarint(@ "hash_736ea137340a907e", 95);
    level.sentrysettings["ai_sentry_turret"].laserrange = getdvarint(@ "hash_65eca82be2c24432", 7562500);
    level.sentrysettings["ai_sentry_turret"].fxtime = getdvarfloat(@ "hash_531ad70a9ffe2109", 0.3);
    level.sentrysettings["ai_sentry_turret"].targetrange = getdvarint(@ "hash_8f07c50eccf99ef6", 1024);
    level.sentrysettings["ai_sentry_turret"].weaponinfo = getDvar(@ "hash_179a9b0ce9e8095", "sat_sentry_turret_mp");
    level.sentrysettings["ai_sentry_turret"].modelbaseground = "streak_t10_wm_sentry_turret";
    level.sentrysettings["ai_sentry_turret"].modeldestroyedground = "streak_t10_wm_sentry_turret";
    level.sentrysettings["ai_sentry_turret"].fov = 0.7;
    level.sentrysettings["ai_sentry_turret"].var_eab137ea962770b2 = 1;
    level.sentrysettings["ai_sentry_turret"].contentsoverride = trace::create_contents(0, 1, 0, 1, 0, 1, 0, 1, 1);
    level.sentrysettings["ai_sentry_turret"].var_39d44780b528c773 = getdvarint(@ "hash_82f6ce0ef51532f7", 1) == 1;
  }
}

function function_67e02d508a7ee92d(turretstruct) {
  if(getdvarint(@ "scr_ai_sentry_turret", 1) == 0) {
    return;
  }

  config = level.sentrysettings["ai_sentry_turret"];

  if(isDefined(turretstruct.weaponinfo)) {
    config.weaponinfo = turretstruct.weaponinfo;
  }

  turret = spawnturret("misc_turret", turretstruct.origin, config.weaponinfo);

  if(!isDefined(turret)) {
    return;
  }

  turret.angles = turretstruct.angles;
  turret.health = turretstruct.health ?? 9999;
  turret.maxhealth = turretstruct.maxhealth ?? config.maxhealth;
  turret.ammocount = turretstruct.ammo ?? config.ammo;
  turret.timeout = turretstruct.timeout ?? config.timeout;
  turret.momentum = turretstruct.momentum ?? 0;
  turret.heatlevel = turretstruct.heatlevel ?? 0;
  turret.overheated = turretstruct.overheated ?? 0;
  turret.cooldownwaittime = turretstruct.cooldownwaittime ?? 0.1;
  turret.sentrytype = "ai_sentry_turret";
  turret.owningteam = turretstruct.team ?? "team_hundred_ninety";
  turret.team = turretstruct.team ?? "team_hundred_ninety";
  turret.var_3761ee502c4a6baa = turretstruct.var_3761ee502c4a6baa ?? 10;
  turret.var_b712c270b3e6cfd4 = turretstruct.var_b712c270b3e6cfd4 ?? 0;
  turret setModel(turretstruct.modelbaseground ?? config.modelbaseground);
  turret setturretteam(turret.owningteam);
  turret setCanDamage(turretstruct.candamage ?? 1);
  turret makeunusable();
  turret setnodeploy(1);
  turret setdefaultdroppitch(turretstruct.defaultdroppitch ?? 0);
  turret setautorotationdelay(turretstruct.var_caed3116e93cd32e ?? 0.5);
  turret maketurretinoperable();
  leftarc = float(turretstruct.leftarc ?? config.leftarc);
  turret.leftarc = leftarc;
  turret setleftarc(leftarc);
  rightarc = float(turretstruct.rightarc ?? config.rightarc);
  turret.rightarc = rightarc;
  turret setrightarc(rightarc);
  turret setbottomarc(turretstruct.bottomarc ?? 50);
  turret settoparc(turretstruct.toparc ?? 60);
  turret setconvergencetime(turretstruct.var_d006e449308cd90 ?? 1, "pitch");
  turret setconvergencetime(turretstruct.var_7b4cb40f389486c5 ?? 1, "yaw");
  turret setconvergenceheightpercent(turretstruct.var_4251d26ca8a7b89d ?? 0.9);
  turret setdefaultdroppitch(turretstruct.defaultdroppitch ?? -89);
  turret setturretmodechangewait(turretstruct.var_96fd4af3ae816c94 ?? 1);
  turret sentientpoolmanager::registersentient("Killstreak_Ground", turret.team);
  var_39d44780b528c773 = turretstruct.var_39d44780b528c773 ?? config.var_39d44780b528c773;

  if(!var_39d44780b528c773) {
    turret emp_debuff::allow_emp(0);
  }

  if(!turretstruct.var_56a709531b4d8c6d) {
    turret laseron();
  }

  if(turretstruct.var_b9ac62a4e325b4be) {
    turret enableplayermarks(turretstruct.var_b9ac62a4e325b4be);
  }

  turret setscriptablepartstate(#"visibility", #"show");
  turret utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_ai_turret");
  turret emp_debuff::set_start_emp_callback(&aisentryturret_empstarted);
  turret emp_debuff::set_clear_emp_callback(&aisentryturret_empcleared);
  turret thread damage::monitordamage(turret.maxhealth, "hitequip", &ai_sentry_turret::turret_handledeathdamage, &function_7b241e7d01815e4, 1, undefined, undefined, 0);
  turret thread function_c72c8fa0be0f5f50();
  turret thread function_24f94a17ec769b2f();
  turret thread function_e675a7225b4b63d5();
  turret thread ai_sentry_turret::function_a99c369d4ea722b1();
  turret thread ai_sentry_turret::function_f9a3d2f1b2cd1e4d();
  turret.turreton = 1;
  turret setmode(config.sentrymodeon);
  turret.aitypeid = function_43b5ed5a14a56573(#"aitype", %"sat_ob_sentryturret_healthbar");
  turret.subclass_scriptbundle = getscriptbundle(%"ai_subclass:sentryturret_healthbar");
  turret.subclass = turret.subclass_scriptbundle.name;
  turret.turrettype = "ai_sentry_turret";
  turret val::set("turret", "show_healthbar", 1);
  turret.var_24954f14e27b448d = 1;
  turret.var_d165d33ad4f00e17 = turret.maxhealth;
  turret thread function_a30f74f22f7cfee4();
  turret.var_7f36f7ec71efe8b1 = 1;
  turret.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_672ba5a81115a0c7");
  return turret;
}

function function_96a9d4af38ce5ca6(turretstruct) {
  config = level.sentrysettings["ai_sentry_turret"];

  if(isDefined(turretstruct.weaponinfo)) {
    config.weaponinfo = turretstruct.weaponinfo;
  }

  turretangles = turretstruct.angles ?? (0, 0, 0);
  var_e91d40ad7ffc1bf6 = "veh_guild_sentry_turret";
  spawndata = {
    #owner: undefined, #angles: turretangles, #targetname: var_e91d40ad7ffc1bf6, #vehicletype: var_e91d40ad7ffc1bf6, #origin: turretstruct.origin
  };
  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!vehicle::has_data(var_e91d40ad7ffc1bf6)) {
    vehicle::generic_init(var_e91d40ad7ffc1bf6);
  }

  turret callback::add(#"vehicle_damage", &function_87b9928256edb7df);
  vehicle_tracking::register_instance(turret);
  vehicle_occupancy::register_instance(turret);
  turret.maxhealth = turretstruct.maxhealth ?? config.maxhealth;
  turret.owningteam = turretstruct.team ?? "team_hundred_ninety";
  turret.team = turretstruct.team ?? "team_hundred_ninety";
  turret.sentrytype = "ai_sentry_turret";
  turret.var_b712c270b3e6cfd4 = 1;
  turret setvehicleteam(turret.team);
  turret sentientpoolmanager::registersentient("Killstreak_Ground", turret.team);
  var_39d44780b528c773 = turretstruct.var_39d44780b528c773 ?? config.var_39d44780b528c773;

  if(!var_39d44780b528c773) {
    turret emp_debuff::allow_emp(0);
  }

  if(!turretstruct.var_56a709531b4d8c6d) {
    turret laseron();
  }

  if(turretstruct.var_b9ac62a4e325b4be) {
    turret enableplayermarks(turretstruct.var_b9ac62a4e325b4be);
  }

  turret setscriptablepartstate(#"visibility", #"show");
  turret.var_92f27893e3e47b21 = 1;
  turret utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_ai_turret");
  turret emp_debuff::set_start_emp_callback(&aisentryturret_empstarted);
  turret emp_debuff::set_clear_emp_callback(&aisentryturret_empcleared);
  turret thread damage::monitordamage(turret.maxhealth, "hitequip", &ai_sentry_turret::turret_handledeathdamage, &function_7b241e7d01815e4, 1, undefined, undefined, 0);
  turret thread function_24f94a17ec769b2f();
  turret thread function_c72c8fa0be0f5f50();
  turret thread ai_sentry_turret::function_a99c369d4ea722b1();
  turret.streakname = "remote_turret";
  turret.aitypeid = function_43b5ed5a14a56573(#"aitype", %"sat_ob_sentryturret_healthbar");
  turret.subclass_scriptbundle = getscriptbundle(%"ai_subclass:sentryturret_healthbar");
  turret.subclass = turret.subclass_scriptbundle.name;
  turret.turrettype = "ai_sentry_turret";
  turret val::set("turret", "show_healthbar", 1);
  turret.var_24954f14e27b448d = 1;
  turret.var_d165d33ad4f00e17 = turret.maxhealth;
  turret thread function_a30f74f22f7cfee4();
  turret.var_7f36f7ec71efe8b1 = 1;
  turret.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_672ba5a81115a0c7");
  turret thread function_67269135cff268b4();
  return turret;
}

function function_87b9928256edb7df(data) {
  if(isPlayer(data.attacker)) {
    namespace_7738a74603bccaaa::display(data.attacker, data.victim, data.hitloc, data.meansofdeath, data.objweapon, data.damage, data.point, undefined, undefined, undefined, undefined, undefined, undefined, data.inflictor, undefined);
  }
}

function function_67269135cff268b4() {
  self endon(#"kill_turret");
  level endon(#"game_ended");
  momentum = 0;
  var_96cbbf3eaeaca85e = 0;
  updateinterval = 0.1;
  self setturretscriptcontrolled(1, 0);
  self setscriptablepartstate("turret_carry_state", "turret_plant");
  turret::function_2e0a246d12d5e047(&function_d327ab4c0ad1af1);
  turret::function_9a0fa09f3acbc0cd();
  turret::function_9b1f535339c80a4();

  while(true) {
    var_af21fdaa241f1b3f = turret::is_turret_firing();

    if(!var_96cbbf3eaeaca85e && var_af21fdaa241f1b3f) {
      momentum = 0;
    } else if(var_af21fdaa241f1b3f) {
      if(momentum < 1) {
        momentum += updateinterval;

        if(momentum >= 1) {
          self setscriptablepartstate("turret_target_found", "target_found");
        }
      }
    } else if(var_96cbbf3eaeaca85e && !var_af21fdaa241f1b3f) {
      self setscriptablepartstate("turret_target_found", "off");
    }

    var_96cbbf3eaeaca85e = var_af21fdaa241f1b3f;
    wait updateinterval;
  }
}

function private function_d327ab4c0ad1af1(target, turretindex) {
  return function_a83a1b958451a3b6(target);
}

function aisentryturret_empstarted(data) {
  if(isDefined(data.attacker)) {
    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"disabled_sentry_gun");
    }
  }

  aisentryturret_empupdate();
}

function aisentryturret_empcleared(isdeath) {
  if(isdeath) {
    return;
  }

  aisentryturret_empupdate();
}

function aisentryturret_empupdate() {
  if(entity::isturret(self)) {
    function_8c34caa91b7970e9();
    return;
  }

  if(self.classname == "script_vehicle") {
    function_e982c42db0cba7df();
  }
}

function function_8c34caa91b7970e9() {
  if(emp_debuff::is_empd()) {
    self turretfiredisable();
    self setmode(level.sentrysettings[self.sentrytype].sentrymodeoff);
    self laseroff();
    self cleartargetentity();

    if(utility::issharedfuncdefined(#"sentry_gun", #"empstarted")) {
      self[[utility::getsharedfunc(#"sentry_gun", #"empstarted")]]();
    }

    return;
  }

  if(!self.killed) {
    self turretfireenable();
    self setmode(level.sentrysettings[self.sentrytype].sentrymodeon);
    self laseron();

    if(utility::issharedfuncdefined(#"sentry_gun", #"empcleared")) {
      self[[utility::getsharedfunc(#"sentry_gun", #"empcleared")]]();
    }
  }
}

function function_e982c42db0cba7df() {
  if(emp_debuff::is_empd()) {
    self setscriptablepartstate("empd", "on");
    turret::function_9a0fa09f3acbc0cd();

    if(utility::issharedfuncdefined(#"sentry_gun", #"empstarted")) {
      self[[utility::getsharedfunc(#"sentry_gun", #"empstarted")]]();
    }

    return;
  }

  if(!self.killed) {
    self setscriptablepartstate("empd", "off");
    turret::function_9b1f535339c80a4();

    if(utility::issharedfuncdefined(#"sentry_gun", #"empcleared")) {
      self[[utility::getsharedfunc(#"sentry_gun", #"empcleared")]]();
    }
  }
}

function function_a30f74f22f7cfee4() {
  self endon(#"death");
  self endon(#"kill_turret");

  while(true) {
    currenthealth = self.maxhealth - self.damagetaken;

    if(currenthealth < 0) {
      currenthealth = 0;
    }

    self.var_cce7c67ea2da8902 = currenthealth;
    waitframe();
  }
}

function function_7b241e7d01815e4(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  idflags = data.idflags;

  if(self.var_b712c270b3e6cfd4 && isDefined(attacker.team) && self.team == attacker.team) {
    return 0;
  }

  return damage;
}

function private function_24f94a17ec769b2f() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon, origin, angles, normal, inflictor);
    damage_utility::function_723dcec170ec23be(eattacker);
  }
}

function function_c72c8fa0be0f5f50() {
  self waittill(#"kill_turret", skipshutdown, wasdestroyed);
  is_vehicle = 0;

  if(entity::isturret(self)) {
    ai_sentry_turret::turret_setturretmodel("destroyed");
    self setturretowner(undefined);
  } else if(self.classname == "script_vehicle") {
    is_vehicle = !getdvarint(@ "hash_b6c999fb9bb1a01d", 0);
    vehicle_tracking::deregister_instance(self);
    vehicle_occupancy::deregister_instance(self);
  }

  if(!skipshutdown) {
    self playSound("sentry_explode_smoke");
    self setscriptablepartstate("shutdown", "on");
    hostmigration::function_e4966571d4968fe9(2);
    self setscriptablepartstate("explode", "regular");
  } else {
    self setscriptablepartstate("explode", "violent");
  }

  self playSound("mp_equip_destroyed");

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  wait 0.2;

  if(isDefined(level.aisentryturrets.spawnedturrets) && isDefined(level.aisentryturrets.spawnedturrets) && arraycontains(level.aisentryturrets.spawnedturrets, self)) {
    level.aisentryturrets.spawnedturrets = arrayremove(level.aisentryturrets.spawnedturrets, self);
  }

  if(is_vehicle) {
    vehicle_tracking::delete_vehicle(self);
    return;
  }

  self delete();
}

function function_c9b8f31373ec12e4(var_e47a9edb8bd5d971, attacker) {
  if(var_e47a9edb8bd5d971.var_30e7de3d76d5a085) {
    function_21324ceeee6b651(var_e47a9edb8bd5d971, attacker);
    return;
  }

  thread function_cce6efa4a7ad9e03(var_e47a9edb8bd5d971, attacker);
}

function function_21324ceeee6b651(var_e47a9edb8bd5d971, attacker) {
  turret = self;
  turret notify(#"hash_efa77378893bae83");
  turret.empcount = turret.empcount ? turret.empcount - 1 : undefined;
  turret aisentryturret_empupdate();
  turret.owner = attacker;
  turret.team = attacker.team;
  turret.owningteam = attacker.team;
  turret utility::ent_flag_set("turned");

  if(entity::isturret(turret)) {
    turret setturretowner(attacker);
    turret setturretteam(attacker.team);
  } else if(turret.classname == "script_vehicle") {
    turret setotherent(turret.owner);
    turret setvehicleteam(turret.team);
    turret.spawndata.owner = turret.owner;
    turret.nullownerdamagefunc = &function_bfc7e835bd28182e;
    turret setscriptablepartstate("pingable", "off");
  }

  var_b9f71b4d5e5f67be = getdvarint(@ "hash_2db14a52911af4a4", 0);

  if(var_b9f71b4d5e5f67be > 0) {
    turret.damagetaken = 0;
    turret.maxhealth = var_b9f71b4d5e5f67be;
    turret.var_d165d33ad4f00e17 = var_b9f71b4d5e5f67be;
  }

  if(level.teambased) {
    turret filteroutplayermarks(attacker.team);
  } else {
    turret filteroutplayermarks(attacker);
  }

  namespace_9d8e359c3b1041e5::killstreak_dangernotifyplayersinrangesharedfunc(attacker, attacker.team, 2000, turret.streakinfo.streakname);
}

function function_bfc7e835bd28182e(attacker) {
  if(self.var_b712c270b3e6cfd4) {
    return (attacker.team && self.team == attacker.team);
  }

  return false;
}

function function_cce6efa4a7ad9e03(var_e47a9edb8bd5d971, attacker) {
  turret = self;
  turret endon(#"death");
  turret endon(#"game_ended");
  turret endon(#"hash_efa77378893bae83");
  turret.empcount = turret.empcount ? turret.empcount + 1 : 1;
  turret aisentryturret_empupdate();

  if(level.teambased) {
    turret filteroutplayermarks(level.teamnamelist);
  } else {
    turret filteroutplayermarks(level.players);
  }

  wait var_e47a9edb8bd5d971.hackduration * 0.001;
  turret.empcount--;
  turret aisentryturret_empupdate();

  if(level.teambased) {
    turret filterinplayermarks(level.teamnamelist);
    turret filteroutplayermarks(self.owner.team);
    return;
  }

  turret filterinplayermarks(level.players);
  turret filteroutplayermarks(self.owner);
}

function function_e675a7225b4b63d5() {
  self endon(#"death");
  config = level.sentrysettings[self.sentrytype];

  if(!isDefined(level.var_b78505926135f2af)) {
    level.var_b78505926135f2af = throttle::throttle_initialize("ob_sentry_turret_watch", 3);
  }

  while(true) {
    if(!self.turreton || self.turretdisabled) {
      waitframe();
      continue;
    }

    if(utility::issharedfuncdefined(#"turret", #"hash_95ed1ed0bb6d720c")) {
      self.besttarget = utility::callsharedfunc(#"turret", #"hash_95ed1ed0bb6d720c");
    } else {
      self.besttarget = function_a2046fbb99b54fb2();
    }

    istargetalive = 1;

    if(isDefined(self.besttarget)) {
      function_1cc3016dba9c121();
    }

    hostmigration::function_e4966571d4968fe9(config.cooldowntime);
    throttle::throttle_wait_in_queue(level.var_b78505926135f2af, self);
  }
}

function function_1cc3016dba9c121() {
  config = level.sentrysettings[self.sentrytype];

  while(self.turreton && !self.stopfiring && function_bf6e6b11dd886712(self.besttarget)) {
    self settargetentity(self.besttarget);

    if(isPlayer(self.besttarget)) {
      pauseinterval = config.var_d435b063b8c608b2;
    } else {
      pauseinterval = config.var_cb2d3675356e0b50;
    }

    ai_sentry_turret::function_b1685d4bdad9300f(config.burstmaxtime, self.besttarget);
    hostmigration::function_e4966571d4968fe9(pauseinterval);
    self cleartargetentity();
  }
}

function function_a2046fbb99b54fb2() {
  config = level.sentrysettings[self.sentrytype];
  targetrange = config.targetrange;
  var_eab089682021fc7c = targetrange * targetrange;
  startpoint = self gettagorigin(config.bullettag);
  startangles = self gettagangles(config.bullettag);
  potentialplayertargets = getentitiesinradiusfrompartitiongrid(startpoint, targetrange, createentitytypemask(["etype_player"]), [self]);
  var_6cb9200a36f75518 = getentitiesinradiusfrompartitiongrid(startpoint, targetrange, createentitytypemask(["etype_ai"]), [self]);
  potentialtargetlist = arraycombine(potentialplayertargets, var_6cb9200a36f75518);
  potentialtargetlist = sortbydistance(potentialtargetlist, startpoint);
  besttarget = undefined;
  maxtargets = int(min(potentialtargetlist.size, 10));

  for(i = 0; i < maxtargets; i++) {
    validtarget = function_a83a1b958451a3b6(potentialtargetlist[i], startpoint, startangles);

    if(!validtarget) {
      continue;
    }

    besttarget = potentialtargetlist[i];
    break;
  }

  return besttarget;
}

function function_6a078a9b57687dab(potentialtarget, shotorigin) {
  config = level.sentrysettings[self.sentrytype];
  targetpoints = ["tag_origin", "j_mainroot", "j_head"];
  targetdata = spawnStruct();
  targetdata.canseetarget = 0;

  if(!isDefined(shotorigin)) {
    shotorigin = self gettagorigin(config.bullettag);
  }

  foreach(point in targetpoints) {
    var_9aaf5f1fce159b00 = potentialtarget.origin;

    if(point != "tag_origin") {
      var_9aaf5f1fce159b00 = potentialtarget gettagorigin(point, 1);
    }

    if(var_9aaf5f1fce159b00) {
      targetdata.canseetarget = trace::ray_trace_passed(shotorigin, var_9aaf5f1fce159b00, self, config.contentsoverride);

      if(targetdata.canseetarget) {
        if(isDefined(config) && config.var_eab137ea962770b2) {
          targetdata.var_eb33ccdc661877da = point;

          if(targetdata.var_eb33ccdc661877da != "tag_origin") {
            self function_fd0a7d75c84df67c(1);
          } else {
            self function_fd0a7d75c84df67c(0);
          }
        }

        break;
      }
    }
  }

  return targetdata;
}

function function_594f6f9308cc03cc(potentialtarget, shotorigin, var_9aee865251d8f40a, targettag, fov) {
  config = level.sentrysettings[self.sentrytype];

  if(!isDefined(shotorigin)) {
    shotorigin = self gettagorigin(config.bullettag);
  }

  if(!isDefined(var_9aee865251d8f40a)) {
    var_9aee865251d8f40a = self gettagangles(config.bullettag);
  }

  var_a46a0e0fa565ecdd = potentialtarget.origin;

  if(isDefined(targettag)) {
    var_a46a0e0fa565ecdd = potentialtarget gettagorigin(targettag);
  }

  metotarget = vectorNormalize(var_a46a0e0fa565ecdd - shotorigin);
  dotproduct = vectordot(anglesToForward(var_9aee865251d8f40a), metotarget);

  if(!isDefined(fov)) {
    fov = config.fov ?? 0.5;
  }

  return dotproduct > fov;
}

function function_a83a1b958451a3b6(potentialtarget, var_e6c7b6c78b82a868, var_a7f154db0a1f345a) {
  if(self.team == potentialtarget.team) {
    return false;
  }

  if(!isalive(potentialtarget)) {
    return false;
  }

  if(potentialtarget.notarget) {
    return false;
  }

  if(potentialtarget.inlaststand) {
    return false;
  }

  if(!function_594f6f9308cc03cc(potentialtarget, var_e6c7b6c78b82a868, var_a7f154db0a1f345a, undefined, 0)) {
    return false;
  }

  if(entity::isturret(self)) {
    targetdata = function_6a078a9b57687dab(potentialtarget, var_e6c7b6c78b82a868);

    if(!targetdata.canseetarget) {
      return false;
    }
  }

  if(potentialtarget supers_mp::function_60dbd7e2f1b02c22()) {
    return false;
  }

  if(isDefined(targetdata.var_eb33ccdc661877da) && targetdata.var_eb33ccdc661877da != "tag_origin" && !function_594f6f9308cc03cc(potentialtarget, var_e6c7b6c78b82a868, var_a7f154db0a1f345a, targetdata.var_eb33ccdc661877da)) {
    return false;
  }

  if(isDefined(potentialtarget.var_79af01c812a15a4c)) {
    config = level.sentrysettings[self.sentrytype];
    targetrange = config.targetrange;
    var_588b0cfcc02f07e2 = targetrange * potentialtarget.var_79af01c812a15a4c;

    if(distancesquared(self.origin, potentialtarget.origin) > var_588b0cfcc02f07e2 * var_588b0cfcc02f07e2) {
      return false;
    }
  }

  return true;
}

function function_bf6e6b11dd886712(besttarget) {
  config = level.sentrysettings[self.sentrytype];
  maxrangesq = config.targetrange * config.targetrange;

  if(distancesquared(self gettagorigin(config.bullettag), besttarget.origin) > maxrangesq) {
    return false;
  }

  if(!function_a83a1b958451a3b6(besttarget)) {
    return false;
  }

  return true;
}

function function_21f0760ae6c4b749() {}

function function_f8dc64379e93d335(start_node, owner) {
  drone = function_4454cd47572e84ee(start_node, owner);
  drone namespace_28acf6540b1bc740::function_8dde15bdb73a4af3();
  return drone;
}

function function_4454cd47572e84ee(start_node, owner) {
  spawndata = spawnStruct();
  spawndata.origin = start_node.origin;
  spawndata.angles = start_node.angles;
  spawndata.targetname = start_node.targetname;
  spawndata.vehicletype = "veh_jup_ai_recon_drone_mp";
  spawndata.modelname = "veh9_mil_air_cuniform_mp";
  spawndata.owner = owner;
  drone = vehicle_tracking::spawn_helicopter(undefined, spawndata.origin, spawndata.angles, spawndata.vehicletype, spawndata.modelname);

  if(!isDefined(level.supportdrones)) {
    level.supportdrones = [];
  }

  level.supportdrones[level.supportdrones.size] = drone;
  function_5969707d36cbb735(drone, owner, self);
  return drone;
}

function function_5969707d36cbb735(drone, owner, activityinstance) {
  drone.health = 150;
  drone.maxhealth = 150;
  drone.currenthealth = 150;
  drone.hitstokill = 3;
  drone.damagetaken = 0;
  drone.speed = 45;
  drone.accel = 20;
  drone.decel = 20;
  drone.team = "team_hundred_ninety";
  drone setvehicleteam(drone.team);
  drone.helperdronetype = "scrambler_drone_guard";
  drone.stunned = 0;
  drone.inactive = 0;
  drone.ispiloted = 0;

  if(isDefined(owner)) {
    drone.owner = owner;
    drone setotherent(owner);
  }

  drone enableaimassist();
  drone setnodeploy(1);
  drone.vehiclename = "jup_ai_recon_drone";
  drone.streakname = "jup_ai_recon_drone";
  drone.attract_strength = 10000;
  drone.attract_range = 150;
  drone.attractor = missile_createattractorent(drone, drone.attract_strength, drone.attract_range);
  drone function_3a8137b2111328ba(1);
  drone function_6bfd7fe9a2652f52(1);
  drone vehicle_setspeed(drone.speed, drone.accel, drone.decel);
  drone setyawspeedbyname("faster");
  drone setneargoalnotifydist(64);
  drone setmaxpitchroll(25, 50);
  drone sethoverparams(130, 10, 5);
  drone setturningability(1);
  drone setdroneturnparams(50, 1.3, 30, 20);
  drone.aitypeid = function_43b5ed5a14a56573(#"aitype", %"jup_ob_recondrone_healthbar");
  drone.subclass_scriptbundle = getscriptbundle(%"ai_subclass:recon_drone_healthbar");
  drone.subclass = drone.subclass_scriptbundle.name;
  drone sentientpoolmanager::registersentient("Lethal_Moving", self);
  drone setCanDamage(1);
  vehicle_damage::set_vehicle_hit_damage_data(drone.streakname, 1);

  if(utility::issharedfuncdefined(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")) {
    [[utility::getsharedfunc(#"vehicle_damage", #"vehicle_setuphitdamageoverrideforweapon")]]("emp_grenade_mp", 1, 1, drone.streakname);
  }

  if(utility::issharedfuncdefined(#"killstreak", #"killstreaksetpostmoddamagecallback")) {
    drone[[utility::getsharedfunc(#"killstreak", #"killstreaksetpostmoddamagecallback")]](drone.streakname, &helper_drone::function_b6dec9528eb0126c);
  }

  level.vehicles.damagecallbacks.deathcallbacks[drone.streakname] = &function_a52ac34538662f60;

  if(!isDefined(drone.damagestates)) {
    drone.damagestates = [];
    drone.currentdamagestate = 0;
  }

  drone.damagestates[1] = spawnStruct();
  drone.damagestates[1].damageamount = drone.maxhealth * 0.75;
  drone.damagestates[1].damagestatefunc = &helper_drone::function_1a1af8effb6318e7;
  drone.damagestates[2] = spawnStruct();
  drone.damagestates[2].damageamount = drone.maxhealth * 0.5;
  drone.damagestates[2].damagestatefunc = &helper_drone::function_34219a3628f1d9b0;
  drone.damagestates[3] = spawnStruct();
  drone.damagestates[3].damageamount = drone.maxhealth * 0.25;
  drone.damagestates[3].damagestatefunc = &helper_drone::function_db443e2033acaf2e;
  helper_drone::init_helper_drone_anim();
  weapons::function_ef0cb557b1a93af9(drone);
  drone thread function_b40f56b0725e4f39();
  drone thread function_f3a9d90bd61089bd(activityinstance);
  drone thread function_462af03ab2d66440();
  drone setscriptablepartstate("lights", "on", 0);
  drone setscriptablepartstate("glint", "on", 0);
  drone setscriptablepartstate("engine", "on", 0);
}

function function_b40f56b0725e4f39() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"explode");
  level utility::waittill_any("bro_shot_start", "game_ended");
  function_a52ac34538662f60();
}

function function_a52ac34538662f60(data) {
  if(!isDefined(self) || self.isdestroyed) {
    return;
  }

  if(isDefined(data)) {
    thread function_ed8981f34799cf8e(data);
  } else {
    thread function_43104bdcae39763c(1);
  }

  params = spawnStruct();
  params.player = data.attacker;
  callback::callback("on_merc_camp_recon_destroyed", params);
  return 0;
}

function function_ed8981f34799cf8e(data) {
  if(!isDefined(self) || self.isdestroyed) {
    return;
  }

  self.isdestroyed = 1;
  self.var_a680c9885358541d = 1;

  if(self.repeatuse) {
    self.repeatuse = 0;
  }

  var_52d87c59723afeca = 3000;
  contents = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0);
  castend = self.origin + anglestoup(self.angles) * var_52d87c59723afeca * -1 + (randomintrange(-500, 500), 0, randomintrange(-500, 500));
  trace = trace::ray_trace(self.origin, castend, [self]);
  target_origin = trace["position"] + trace["normal"] * 5;
  maxvelocity = getdvarfloat(@ "hash_44e62153228221f", 30.2);
  acceleration = getdvarfloat(@ "hash_cdb03278c6d17e78", 13.8);
  deceleration = getdvarfloat(@ "hash_ed85baf3072c3fff", 17.2);
  var_6705e2570d9c3664 = getdvarfloat(@ "hash_3f6d20d42a18063b", 2500);
  distance = distance(target_origin, self.origin);
  falltime = sqrt(2 * distance / acceleration);
  falltime = min(falltime, 2) - 0.2;
  self vehicle_setspeed(maxvelocity, acceleration, deceleration);
  self setvehgoalpos(target_origin, 0);
  thread helper_drone::function_cc5d71d19cd66107();
  time = 0;

  while(true) {
    if(distancesquared(self.origin, target_origin) <= var_6705e2570d9c3664 || time >= falltime) {
      function_b9f35eef8d0af5b(data);
      break;
    }

    time += level.framedurationseconds;
    waitframe();
  }
}

function function_b9f35eef8d0af5b(data) {
  if(isDefined(data.inflictor) && isDefined(data.inflictor.stuckto)) {
    data.inflictor notify(#"forcedeath");
  }

  if(isDefined(self.var_ad74168cb59251e1)) {
    self.owner cameraunlink();
    self.var_ad74168cb59251e1 delete();
    self.var_ad74168cb59251e1 = undefined;
  }

  thread function_43104bdcae39763c(1);
}

function function_43104bdcae39763c(wasdestroyed, wasexited, wastimedout, wasdetonated) {
  self.isdestroyed = 1;
  weapons::function_d5eafafe8f6a97bf(self);

  if(isDefined(self.targetmarkergroup)) {
    targetmarkergroups::targetmarkergroup_off(self.targetmarkergroup);
    self.targetmarkergroup = undefined;
  }

  if(isDefined(self.minimapid)) {
    objidpoolmanager::returnobjectiveid(self.minimapid);
    self.minimapid = undefined;
  }

  utility::callsharedfunc(#"scrambler_drone_guard", #"endjammedeffect");

  if(utility::issharedfuncdefined(#"game", #"clearoob")) {
    [[utility::getsharedfunc(#"game", #"clearoob")]](self, 1);
  }

  if(isent(self)) {
    explodestate = "on";

    if(self.inwater) {
      if(self getscriptableparthasstate("explode", "water")) {
        explodestate = "water";
      }
    }

    self setscriptablepartstate("explode", explodestate, 0);
  }

  self playSound("radar_drone_explode");
  emp_debuff::clear_emp(1);
  helper_drone::function_e44894e06827a3a9();
  emp_debuff::allow_emp(0);
  self notify(#"explode");
  wait 0.2;
  function_bfb90a0a784a3957(self.helperdronetype, wasdestroyed);
}

function function_bfb90a0a784a3957(dronetype, wasdestroyed, dronevel, dronehealth) {
  if(isDefined(self.radar)) {
    self.radar delete();
  }

  self.ispiloted = undefined;
  self.repeatuse = undefined;

  if(isDefined(self.useobj)) {
    self.useobj delete();
  }

  if(isDefined(self.playersfx)) {
    self.playersfx delete();
  }

  if(isDefined(self.scrambler)) {
    self.scrambler delete();
  }

  if(isDefined(self.enemyobjid)) {
    objidpoolmanager::returnobjectiveid(self.enemyobjid);
  }

  if(isDefined(self.pulsedarts) && self.pulsedarts.size > 0) {
    foreach(pulsedart in self.pulsedarts) {
      pulsedart notify(#"death");
    }
  }

  level.supportdrones = arrayremove(level.supportdrones, self);
  vehicle_tracking::delete_vehicle(self);
}

function function_f3a9d90bd61089bd(activityinstance) {
  if(isDefined(activityinstance)) {
    activityinstance endon(#"activity_ended");
  }

  if(isDefined(self.vehicle_spawner) && isDefined(self.vehicle_spawner.target)) {
    first_node = utility::getStruct(self.vehicle_spawner.target, "targetname");
    vehicle_paths::vehicle_paths_helicopter(first_node);
  }
}

function function_ca55b3bef5c1dab0(drone) {
  self endon(#"disconnect");
  var_f6c9f5d37536a34f = 2547216;

  while(true) {
    var_5685cc7b82b0c7fb = 0;

    if(!isDefined(drone) || !player::isreallyalive()) {
      var_5685cc7b82b0c7fb = 1;
    } else if(drone.isdestroyed) {
      var_5685cc7b82b0c7fb = 1;
    } else {
      distancechecksq = distancesquared(drone.origin, self.origin);

      if(distancechecksq > var_f6c9f5d37536a34f) {
        var_5685cc7b82b0c7fb = 1;
      }

      if(getdvarint(@ "hash_f4f53baf41c812ab", 0)) {
        level thread debug::drawsphere(drone.origin, 1596, 0.5, (1, 0, 0));
      }
    }

    if(var_5685cc7b82b0c7fb) {
      emp_debuff::stop_scramble(5, 0);
      return;
    }

    wait 0.5;
  }
}

function function_462af03ab2d66440() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"explode");
  self endon(#"drop");
  self endon(#"hash_ee1f68bd0482b52d");
  skipteamcheck = 1;
  self.var_54b9b80a3d6bdb93 = 1536;
  self.var_1cc33a06670dae36 = [];

  while(true) {
    if(getdvarint(@ "hash_f4f53baf41c812ab", 0)) {
      level thread debug::drawsphere(self.origin, 1536, 0.5, (0, 1, 0));
    }

    var_6196e49a0c68d478 = utility::playersinsphere(self.origin, 1536);

    foreach(var_c43d879734cad63a in var_6196e49a0c68d478) {
      isimmune = isDefined(var_c43d879734cad63a.perks["specialty_scrambler_resist"]);

      if(isDefined(var_c43d879734cad63a)) {
        if(var_c43d879734cad63a player::isreallyalive() && !isimmune) {
          if(var_c43d879734cad63a utility::isusingremote()) {
            continue;
          }

          if(self.isdestroyed) {
            continue;
          }

          if(var_c43d879734cad63a emp_debuff::function_67d03d9afb12016d(5, 0)) {
            continue;
          }

          var_c43d879734cad63a emp_debuff::play_scramble(5, 0);
          var_c43d879734cad63a thread function_ca55b3bef5c1dab0(self);
          continue;
        }

        if(isDefined(var_c43d879734cad63a.scrambledby) && var_c43d879734cad63a.scrambledby.size > 0 && arraycontains(var_c43d879734cad63a.scrambledby, self)) {
          var_c43d879734cad63a notify("scramble_off" + self getentitynumber());
        }
      }
    }

    wait 0.5;
  }
}

function function_431e4600f98c6a9e() {}

function function_57cd88f3d07d4e3b(var_e942036a8c5d73e6, bomb_radius, var_77018ea10fa8dc22, var_c5c307c352e94f7) {
  level endon(#"game_ended");
  self endon(#"activity_ended");

  if(!isDefined(bomb_radius)) {
    bomb_radius = 384;
  }

  if(!isDefined(var_77018ea10fa8dc22)) {
    var_77018ea10fa8dc22 = 3;
  }

  if(!isDefined(var_c5c307c352e94f7)) {
    var_c5c307c352e94f7 = 96;
  }

  var_190b007ac2e975df = function_6729d90b06ef5283(var_e942036a8c5d73e6);
  var_37682a1bf0164102 = function_3337d91459593fbd(bomb_radius, var_77018ea10fa8dc22, var_c5c307c352e94f7, "inner", var_190b007ac2e975df, var_e942036a8c5d73e6);

  if(var_37682a1bf0164102.size > 0) {
    foreach(var_626aaf1c6856ad8a in var_37682a1bf0164102) {
      level thread function_accbd4e006622a18(var_190b007ac2e975df, var_e942036a8c5d73e6 + var_626aaf1c6856ad8a);
      wait randomfloatrange(0.5, 1.5);
    }

    return;
  }

  iprintln("CLUSTER BOMB cancelled - could not find good offset points");
}

function function_6729d90b06ef5283(var_e942036a8c5d73e6) {
  var_ebb55cdd27aef600 = 0;
  var_190b007ac2e975df = undefined;
  heightent = namespace_9d8e359c3b1041e5::getkillstreakairstrikeheightentsharedfunc();
  heightoffset = 10000;

  if(isDefined(heightent)) {
    heightoffset = heightent.origin[2] + 4000;
  }

  missileoffset = var_e942036a8c5d73e6 + (0, 0, heightoffset);

  while(var_ebb55cdd27aef600 < 360) {
    forwardvector = anglesToForward((0, var_ebb55cdd27aef600, 0));
    var_190b007ac2e975df = missileoffset - forwardvector * 3000;
    trace = trace::ray_trace(var_190b007ac2e975df, var_e942036a8c5d73e6);

    if(trace["fraction"] > 0.9) {
      break;
    }

    var_ebb55cdd27aef600 += 45;
    wait 0.1;
  }

  return var_190b007ac2e975df;
}

function function_accbd4e006622a18(var_190b007ac2e975df, var_9d8312763f2dcc28) {
  clusterbomb = namespace_9d8e359c3b1041e5::magicbulletsharedfunc(makeweapon("hellstorm_cluster_bomb_proj_mp"), var_190b007ac2e975df, var_9d8312763f2dcc28);
  clusterbomb waittill(#"death");
  namespace_9d8e359c3b1041e5::function_5fd1256ae6f663cd(var_9d8312763f2dcc28, 1);
  playsoundatpos(var_9d8312763f2dcc28, "iw9_cruise_missile_exp");
}

function function_3337d91459593fbd(n_radius, var_58e6cf0be8c815ef, var_223cef936fe17d19, var_56f672f6427938fc, var_2950eddd8236c31f, var_dac75f4116c98678) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  var_e574d390f2452be = [];

  if(!isDefined(var_56f672f6427938fc)) {
    var_56f672f6427938fc = "random";
  }

  if(!isDefined(var_2950eddd8236c31f)) {
    var_2950eddd8236c31f = 0;
  }

  var_e088a67bc25a8ba6 = undefined;

  if(isDefined(var_223cef936fe17d19)) {
    var_e088a67bc25a8ba6 = var_223cef936fe17d19 * var_223cef936fe17d19;
  }

  maxtime = var_58e6cf0be8c815ef * 0.5;
  starttime = gettime();
  var_2e02bdb077c2f8c9 = undefined;
  var_2e02bcb077c2f696 = undefined;

  while(var_e574d390f2452be.size < var_58e6cf0be8c815ef) {
    elapsedtime = gettime() - starttime;

    if(utility::function_6f5d2e1f1ff70482(elapsedtime) > maxtime) {
      break;
    }

    offset_x = function_16dee9c862a09127(n_radius, var_56f672f6427938fc, var_2e02bdb077c2f8c9);
    offset_y = function_16dee9c862a09127(n_radius, var_56f672f6427938fc, var_2e02bcb077c2f696);

    if(var_2e02bdb077c2f8c9 && var_2e02bcb077c2f696) {
      var_2e02bdb077c2f8c9 = undefined;
      var_2e02bcb077c2f696 = undefined;
    } else if(utility::cointoss()) {
      var_2e02bdb077c2f8c9 = 1;
    } else {
      var_2e02bcb077c2f696 = 1;
    }

    var_884d8fed7da84c19 = (offset_x, offset_y, 0);
    var_b04d4bb3040e7c23 = 1;

    if(isDefined(var_e088a67bc25a8ba6) && var_e574d390f2452be.size > 0) {
      var_b04d4bb3040e7c23 = function_fafc68edddc0c63d(var_884d8fed7da84c19, var_e574d390f2452be, var_e088a67bc25a8ba6);
    }

    if(isvector(var_2950eddd8236c31f)) {
      var_53493947f16cff07 = var_2950eddd8236c31f;
      var_b04d4bb3040e7c23 = function_2c830e551367c364(var_884d8fed7da84c19 + var_dac75f4116c98678, var_53493947f16cff07);
      waitframe();
    } else if(var_2950eddd8236c31f) {
      var_b04d4bb3040e7c23 = function_2c830e551367c364(var_884d8fed7da84c19 + var_dac75f4116c98678);
      waitframe();
    }

    if(var_b04d4bb3040e7c23) {
      var_e574d390f2452be[var_e574d390f2452be.size] = var_884d8fed7da84c19;
    }

    waitframe();
  }

  return var_e574d390f2452be;
}

function function_16dee9c862a09127(n_radius, var_56f672f6427938fc, var_ad4bade6a5ca37b6) {
  if(var_56f672f6427938fc == "inner") {
    rand = randomfloatrange(0, 1);
    dist = squared(rand) * n_radius;
  } else if(var_56f672f6427938fc == "outer") {
    rand = randomfloatrange(0, 1);
    var_95f52fcb97cf9e1c = squared(rand) * n_radius;
    dist = n_radius - var_95f52fcb97cf9e1c;
  } else {
    dist = randomfloatrange(0, n_radius);
  }

  if(var_ad4bade6a5ca37b6) {
    dist *= -1;
  } else {
    dist = utility::cointoss() ? dist * -1 : dist;
  }

  return dist;
}

function function_fafc68edddc0c63d(var_884d8fed7da84c19, var_e574d390f2452be, var_e088a67bc25a8ba6) {
  foreach(v_offset in var_e574d390f2452be) {
    if(distance2dsquared(v_offset, var_884d8fed7da84c19) > var_e088a67bc25a8ba6) {
      return false;
    }
  }

  return true;
}

function function_2c830e551367c364(var_884d8fed7da84c19, var_53493947f16cff07 = var_884d8fed7da84c19 + (0, 0, 6000)) {
  trace = trace::ray_trace(var_53493947f16cff07, var_884d8fed7da84c19);

  if(trace["fraction"] > 0.9) {
    return true;
  }

  return false;
}

function function_89088b7284c7c5a1() {}

function function_8a94693d3982533a(var_b913626616dfde9a, var_de835b7258198d29, var_341251d96e947a6c, var_4987b1ca3131a617, yaw) {
  level endon(#"game_ended");
  self endon(#"activity_ended");

  if(!isDefined(var_de835b7258198d29)) {
    var_de835b7258198d29 = "precision_airstrike";
  }

  if(!isDefined(var_4987b1ca3131a617)) {
    var_4987b1ca3131a617 = 1;
  }

  if(var_de835b7258198d29 == "quest_airstrike") {
    var_de835b7258198d29 = "fuel_airstrike";
  } else if(var_de835b7258198d29 != "multi_airstrike" || !isDefined(var_341251d96e947a6c)) {
    var_341251d96e947a6c = 2;
  }

  streakinfo = spawnStruct();
  streakinfo.streakname = var_de835b7258198d29;

  if(!isDefined(streakinfo.shots_fired)) {
    streakinfo.shots_fired = 0;
  }

  level.airstrikesettings[streakinfo.streakname].modelbase = "veh8_mil_air_alfa10_east";
  streakinfo.owner = level.players[0];
  animname = level.scr_anim[streakinfo.streakname]["airstrike_flyby"];

  if(utility::issharedfuncdefined(#"killstreak", #"dangernotifyplayersinrange")) {
    streakinfo.owner[[utility::getsharedfunc(#"killstreak", #"dangernotifyplayersinrange")]](var_b913626616dfde9a, 1000, streakinfo.streakname);
  }

  iprintlnbold("<dev string:x82>");

  for(i = 0; i < var_341251d96e947a6c; i++) {
    level thread function_2c3627a7eb51d455(streakinfo.owner, var_b913626616dfde9a, yaw, undefined, streakinfo, animname, undefined, var_4987b1ca3131a617);
    wait randomfloatrange(2, 4);
  }
}

function function_2c3627a7eb51d455(owner, coord, yaw, targetmarker, streakinfo, animname, airstrikeid, var_4987b1ca3131a617) {
  var_52a7c56f48361b92 = 0;
  heightent = killstreak_utility::getkillstreakairstrikeheightent();
  planehalfdistance = 24000;
  planeflyspeed = 6500;
  planeflyheight = 2500;
  var_52a7c56f48361b92 = 1500;

  if(isDefined(heightent)) {
    planeflyheight = heightent.origin[2];
  }

  var_2672c681761eb965 = getdvarint(@ "hash_698613e6c8c52243", 0);
  planeflyheight += var_2672c681761eb965;

  var_52a7c56f48361b92 = airstrike::getexplodedistance(planeflyheight);
  direction = undefined;
  var_2df14d15022f74fc = undefined;

  if(isDefined(yaw)) {
    direction = (0, yaw, 0);
  } else {
    direction = airstrike::callstrike_findoptimaldirection(owner, coord, planeflyheight, planehalfdistance);
    var_2df14d15022f74fc = 1;
  }

  flightpath = airstrike::getflightpath(coord, direction, planehalfdistance, heightent, planeflyheight, planeflyspeed, var_52a7c56f48361b92, streakinfo.streakname, var_2df14d15022f74fc);

  if(streakinfo.streakname == "precision_airstrike") {
    for(i = 0; i < 2; i++) {
      planeflyheight += randomintrange(200, 300);
      level thread function_2394b6f79efb3bc6(coord, flightpath["startPoint"], flightpath["endPoint"], planeflyheight, targetmarker, streakinfo, animname, owner, airstrikeid, var_4987b1ca3131a617);
      wait 3;
    }

    return;
  }

  if(streakinfo.streakname == "multi_airstrike") {
    planeflyheight += randomintrange(200, 300);
  }

  level thread function_2394b6f79efb3bc6(coord, flightpath["startPoint"], flightpath["endPoint"], planeflyheight, targetmarker, streakinfo, animname, owner, airstrikeid, var_4987b1ca3131a617);
}

function function_2394b6f79efb3bc6(targetsite, var_bbcd7c6de5c8f8b, var_4c67c7deb1a274ee, planeflyheight, targetmarker, streakinfo, animname, owner, airstrikeid, var_4987b1ca3131a617) {
  if(!isDefined(owner)) {
    return;
  }

  owner endon(#"disconnect");
  level endon(#"game_ended");
  config = level.airstrikesettings[streakinfo.streakname];
  strikeanimlength = getanimlength(animname);
  var_4b1088f3f528603 = utility::get_notetrack_time(animname, "attack");
  planestartpos = targetsite + (0, 0, planeflyheight);
  var_aa3618dd78b3981d = vectortoangles(var_4c67c7deb1a274ee - var_bbcd7c6de5c8f8b);
  planemodel = config.modelbase;

  if(player_utility::getplayersuperfaction(owner) && isDefined(config.modelbasealt)) {
    planemodel = config.modelbasealt;
  }

  plane = spawn("script_model", planestartpos);
  plane setModel(planemodel);
  plane.angles = var_aa3618dd78b3981d;
  plane.flightdir = anglesToForward(var_aa3618dd78b3981d);
  plane.flightheight = planeflyheight;
  plane.owner = owner;
  var_c23b5f05a73e9de6 = level.isx1ops && level.var_eceaa6f2cd8bf1df == 6;
  plane.team = "team_hundred_ninety";
  plane.lifeid = streakinfo.lifeid;
  plane.streakinfo = streakinfo;
  plane.airstrikeid = airstrikeid;
  plane setotherent(owner);
  plane scriptmoveroutline();
  plane scriptmoverthermal();
  plane scriptmoverplane();

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    plane[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](streakinfo.streakname, "Killstreak_Air", owner, 0, 1, 100);
  }

  if(utility::issharedfuncdefined(#"br", #"challengeevaluator")) {
    paramstruct = spawnStruct();
    paramstruct.plane = plane;
    paramstruct.targetsite = targetsite;
    owner[[utility::getsharedfunc(#"br", #"challengeevaluator")]]("br_mastery_pointBlank_airstrike", paramstruct);
  }

  planeicon = "icon_minimap_airstrike";

  if(streakinfo.streakname == "fuel_airstrike") {
    planeicon = "icon_minimap_fuelairstrike";
  }

  if(utility::issharedfuncdefined(#"game", #"createobjective")) {
    plane.minimapid = plane[[utility::getsharedfunc(#"game", #"createobjective")]](planeicon, plane.team, undefined, 1, 1);
  }

  var_74793eabc3f75fc = var_4b1088f3f528603 - 0.75;
  var_9daf341a437915da = 0.05;
  var_9de01f1a43af76e8 = var_74793eabc3f75fc;
  var_9ac627c2a5aa0173 = 8.596;

  if(streakinfo.streakname == "fuel_airstrike") {
    var_74793eabc3f75fc = var_4b1088f3f528603 + 1;
  }

  var_1cc3597535367267 = config.var_a9893cd64762fe63;

  if(!isDefined(var_1cc3597535367267)) {
    var_1cc3597535367267 = "ks_airstrike_mp";
  }

  plane thread airstrike::airstrike_delayplayscriptable(0.05);
  level thread airstrike::airstrike_playplaneattackfx(plane, var_74793eabc3f75fc, streakinfo);
  level thread airstrike::airstrike_playflyfx(plane, var_1cc3597535367267, var_bbcd7c6de5c8f8b, anglesToForward(var_aa3618dd78b3981d), var_9daf341a437915da, var_9de01f1a43af76e8, var_9ac627c2a5aa0173, strikeanimlength, streakinfo);
  plane.bulletpoint = spawn("script_model", plane.origin);
  var_556918420205e8e4 = "ks_airstrike_target_mp";

  if(var_4987b1ca3131a617) {
    var_556918420205e8e4 = "ks_airstrike_target_ob_ai";
  }

  plane.bulletpoint setModel(var_556918420205e8e4);
  plane.bulletpoint setentityowner(owner);
  plane.bulletpoint.weapon_name = "artillery_mp";
  plane.bulletpoint.streakinfo = streakinfo;
  plane.bulletpoint.angles = plane.angles;
  plane.bulletpoint dontinterpolate();
  plane.animname = streakinfo.streakname;
  plane animation::setanimtree();
  plane.scenenode = spawn("script_model", planestartpos);
  plane.scenenode.angles = plane.angles;
  plane.scenenode setModel("tag_origin");

  airstrikedebugon = getdvarint(@ "scr_debugairstrike", 0);

  if(airstrikedebugon) {
    plane thread airstrike::function_ac811b1e529db5d3(var_bbcd7c6de5c8f8b, var_4c67c7deb1a274ee, (1, 1, 1), 20);
    plane thread airstrike::function_bc7388025d453a4e(planeflyheight, targetsite);
  }

  if(streakinfo.streakname == "precision_airstrike" || streakinfo.streakname == "multi_airstrike") {
    level thread airstrike::callstrike_precisionbulleteffect(plane, var_74793eabc3f75fc, strikeanimlength, targetsite, owner);
  } else if(streakinfo.streakname == "fuel_airstrike") {
    level thread function_a71f9b27299d81d2(plane, var_74793eabc3f75fc, strikeanimlength, targetsite, owner);
  }

  plane.scenenode animation::anim_single_solo(plane, "airstrike_flyby");

  if(isDefined(plane.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](plane.minimapid);
    }
  }

  plane notify(#"delete");

  if(isDefined(plane.turrettarget)) {
    plane.turrettarget delete();
  }

  if(isDefined(plane.bulletpoint)) {
    plane.bulletpoint delete();

    if(isDefined(plane.bulletpoint.killcament)) {
      plane.bulletpoint.killcament delete();
    }
  }

  if(isDefined(plane.scenenode)) {
    plane.scenenode delete();
  }

  if(isDefined(plane)) {
    plane delete();
  }
}

function function_a71f9b27299d81d2(plane, launchtime, strikelength, damagepos, owner) {
  plane endon(#"death");
  planedir = plane.flightdir;
  camdamagepos = damagepos + (0, 0, plane.flightheight + 750);
  killcamstartpos = camdamagepos - planedir * 15000;
  killcamendpos = camdamagepos - planedir * 1000;
  var_2c466f277f13f9b4 = camdamagepos - planedir * 500;
  var_774404a87d1a22d6 = level.isx1ops && level.var_eceaa6f2cd8bf1df == 6;
  killcament = undefined;

  if(!var_774404a87d1a22d6) {
    killcament = spawn("script_model", killcamstartpos);
    killcament thread airstrike::airstrike_killcammove(launchtime - 3, killcamendpos, var_2c466f277f13f9b4);
  }

  hostmigration::function_e4966571d4968fe9(launchtime);

  if(!isDefined(owner)) {
    return;
  }

  if(utility::issharedfuncdefined(#"airstrike", #"addspawninfluencer")) {
    [[utility::getsharedfunc(#"spawn", #"addspawninfluencer")]](#"hash_39046aa32b2153cf", damagepos, owner.team, owner);
  }

  airstrikedebugon = getdvarint(@ "scr_debugairstrike", 0);

  if(airstrikedebugon) {
    sphere(damagepos, 100, (1, 1, 1), 0, 500);
  }

  bombtracestart = damagepos + (0, 0, 2500);
  bombtraceend = damagepos - (0, 0, 10000);
  bombtrace = trace::ray_trace(bombtracestart, bombtraceend, undefined, trace::create_contents(0, 1, 0, 1, 0, 1, 0));
  var_82dbd83cc5863e44 = bombtrace["position"];
  bombtracenormal = bombtrace["normal"];
  bombhitpos = var_82dbd83cc5863e44 + bombtracenormal * 10;

  airstrikedebugon = getdvarint(@ "scr_debugairstrike", 0);

  if(airstrikedebugon) {
    line(bombtracestart, bombhitpos, (1, 0, 0), 1, 0, 1000);
    line(bombhitpos, bombhitpos + bombtracenormal * 50, (0, 1, 0), 1, 0, 500);
    sphere(bombhitpos, 50, (1, 0, 0), 0, 500);
  }

  var_646306ff4db410f2 = bombhitpos + (0, 0, 800);
  var_a42b9910c9af253c = spawn("script_model", var_646306ff4db410f2);
  var_a42b9910c9af253c.angles = plane.angles;
  var_a42b9910c9af253c.streakinfo = plane.streakinfo;
  var_a42b9910c9af253c setModel("ks_fuelstrike_mp");
  var_a42b9910c9af253c setentityowner(owner);

  if(!var_774404a87d1a22d6) {
    var_a42b9910c9af253c.killcament = killcament;
  }

  var_31ac5feb767f50eb = spawn("script_model", bombhitpos);
  var_31ac5feb767f50eb.angles = plane.angles;
  var_31ac5feb767f50eb.streakinfo = plane.streakinfo;
  var_31ac5feb767f50eb setModel("ks_fuelstrike_mp");
  var_31ac5feb767f50eb setentityowner(owner);

  if(!var_774404a87d1a22d6) {
    var_31ac5feb767f50eb.killcament = killcament;
  }

  var_31ac5feb767f50eb setscriptablepartstate("releaseVFX", "on", 0);
  var_a42b9910c9af253c setscriptablepartstate("releaseSFX", "on", 0);
  wait 1.3;
  var_31ac5feb767f50eb setscriptablepartstate("explode", "on", 0);
  var_847f780b10d918e5 = [var_a42b9910c9af253c, var_31ac5feb767f50eb];
  var_1fb686143fa771fc = trace::create_contents(0, 1, 1, 1, 0, 1, 1, 1, 0);
  var_95c1a2ad31be6066 = airstrike::function_1748d90909e99da4(bombhitpos, 750, owner, var_646306ff4db410f2, var_847f780b10d918e5, var_1fb686143fa771fc);
  bombweapon = makeweapon("fuelstrike_proj_mp");
  bombexplodedelay = 0.8;
  plane thread airstrike::function_41722228ebb55980(var_a42b9910c9af253c, var_31ac5feb767f50eb, bombexplodedelay);
  level notify(#"hash_dd56be6de8f71dcb");

  owner thread airstrike::function_86996cb4cc276740(bombexplodedelay, var_31ac5feb767f50eb);

  foreach(enemy in var_95c1a2ad31be6066) {
    enemy thread airstrike::function_83813bbfeb81f148(owner, bombexplodedelay, var_a42b9910c9af253c, var_31ac5feb767f50eb, bombweapon);
    enemy thread function_8db988758e28011a(90, var_31ac5feb767f50eb.origin, owner, var_31ac5feb767f50eb, "MOD_EXPLOSIVE", bombweapon, bombexplodedelay);
  }

  level thread airstrike::delaydeletefxents(var_a42b9910c9af253c, var_31ac5feb767f50eb);
}

function function_8db988758e28011a(damageamount, damageorigin, attacker, inflictor, meansofdeath, weapon, bombexplodedelay) {
  self endon(#"death_or_disconnect");

  if(bombexplodedelay > 0) {
    wait bombexplodedelay;
  }

  if(isDefined(level.quest_airstrike)) {
    self dodamage(damageamount, damageorigin, self, inflictor, meansofdeath, weapon);
    return;
  }

  self dodamage(damageamount, damageorigin, attacker, inflictor, meansofdeath, weapon);
}

function function_b0a99c1a6ea7c7d9() {}

function function_a315cc5d1dee425a(var_ffa9ec4fe50962c4, var_f2e5e4db54322ef6) {
  var_9619e4874be30e30 = utility::getStructArray(var_ffa9ec4fe50962c4, "targetname");

  if(var_9619e4874be30e30.size == 0) {
    return var_9619e4874be30e30;
  }

  return function_ae8fc52786f384b7(var_9619e4874be30e30, var_f2e5e4db54322ef6);
}

function function_ae8fc52786f384b7(var_9619e4874be30e30, var_f2e5e4db54322ef6) {
  if(isDefined(var_f2e5e4db54322ef6)) {
    var_f2e5e4db54322ef6 = int(min(var_f2e5e4db54322ef6, var_9619e4874be30e30.size));

    if(var_f2e5e4db54322ef6 < var_9619e4874be30e30.size) {
      var_9619e4874be30e30 = utility::array_randomize(var_9619e4874be30e30);
      var_9619e4874be30e30 = utility::array_slice(var_9619e4874be30e30, 0, var_f2e5e4db54322ef6);
    }
  }

  for(index = 0; index < var_9619e4874be30e30.size; index++) {
    cover = var_9619e4874be30e30[index];

    if(isDefined(cover.target)) {
      level thread function_54226cc37af388d9(cover);
    }

    if(index % 3 == 0) {
      waitframe();
    }
  }

  return var_9619e4874be30e30;
}

function private function_54226cc37af388d9(cover) {
  cover endon(#"hash_fe17f237c751102d");
  scriptables = getentitylessscriptablearray(cover.target, #targetname, cover.origin, 256);

  if(scriptables) {
    cover.scriptables = scriptables;

    foreach(scriptable in cover.scriptables) {
      var_5f1b6f35404cfe9 = getDvar(@ "hash_a5ee59fbcbb3e5cc", "<dev string:xa3>");

      if(var_5f1b6f35404cfe9 != "<dev string:xa3>") {
        if(scriptable.type == var_5f1b6f35404cfe9) {
          setDvar(@ "hash_920b6d74426fbff3", 1);
        } else {
          return;
        }
      }

      throttle::throttle_wait_in_queue(level.var_fb55efbfd68efe25, {
        #scriptable: scriptable
      });
      scriptable setscriptablepartstate("state", "visible");
    }
  }

  var_c9a0a74c82ecb52e = 1;

  if(cover.script_parameters == "no_nodes") {
    var_c9a0a74c82ecb52e = 0;
  }

  if(var_c9a0a74c82ecb52e) {
    waitframe();
    cover.var_b2f8e5c576d3e25f = function_b22d6720e2975ea(cover.target, cover.origin, 256);

    if(isarray(cover.var_b2f8e5c576d3e25f) && cover.var_b2f8e5c576d3e25f.size > 0) {
      cover childthread function_447f30a1ac8c64d4();
    }
  }

  if(cover.script_noteworthy == "ladder") {
    function_bf3aa4e33d38db6c(cover, 1);
  }
}

function private function_c28de033c13b351f() {
  if(isofflinetoolrun(31)) {
    return;
  }

  var_95a4da9bff985882 = getEntArray("watch_tower_clip", #script_noteworthy);

  foreach(var_19f747989a032bdc in var_95a4da9bff985882) {
    var_19f747989a032bdc.var_dcb135f31149b42c = var_19f747989a032bdc.origin;
    var_19f747989a032bdc.origin = var_19f747989a032bdc.var_dcb135f31149b42c + (0, 0, -1024);
  }
}

function private function_bf3aa4e33d38db6c(var_ecad8eb365146963, enable) {
  if(!var_ecad8eb365146963.var_7f4016b1e5df5533) {
    var_ecad8eb365146963.var_7f4016b1e5df5533 = [];
    var_95a4da9bff985882 = getentarrayinradius(var_ecad8eb365146963.target, #targetname, var_ecad8eb365146963.origin, 1536);

    foreach(var_19f747989a032bdc in var_95a4da9bff985882) {
      if(var_19f747989a032bdc.script_noteworthy == "watch_tower_clip") {
        var_ecad8eb365146963.var_7f4016b1e5df5533[var_ecad8eb365146963.var_7f4016b1e5df5533.size] = var_19f747989a032bdc;
      }
    }
  }

  foreach(var_19f747989a032bdc in var_ecad8eb365146963.var_7f4016b1e5df5533) {
    if(enable) {
      var_19f747989a032bdc.origin = var_19f747989a032bdc.var_dcb135f31149b42c ?? var_19f747989a032bdc.origin;

      if(!var_19f747989a032bdc.docked) {
        var_19f747989a032bdc dockmovingplatform();
        var_19f747989a032bdc.docked = 1;
      }

      if(var_19f747989a032bdc.target) {
        if(!var_19f747989a032bdc.var_c54e19512e275b3e) {
          var_19f747989a032bdc.var_c54e19512e275b3e = [];
          nearby_nodes = getnodesinradius(var_ecad8eb365146963.origin, 512, 0);

          if(nearby_nodes.size > 0) {
            nodes = function_ca0b19e81ba1e683(var_19f747989a032bdc.target, nearby_nodes);

            for(i = 0; i < nodes.size; i++) {
              node = nodes[i];
              node.var_3c71ccab0e77ef30 = "link_" + var_19f747989a032bdc getentitynumber() + "_" + i;
              var_c5e5e64ab6104d4d = function_ca0b19e81ba1e683(node.target, nearby_nodes);
              assert(var_c5e5e64ab6104d4d.size <= 1, "<dev string:xa4>" + var_ecad8eb365146963.targetname + "<dev string:xd8>" + node.origin + "<dev string:xe3>" + var_c5e5e64ab6104d4d.size);

              if(var_c5e5e64ab6104d4d.size) {
                node.target_node = var_c5e5e64ab6104d4d[0];
              } else {
                node.target_node = getnode(node.target, #targetname);
              }

              if(node.target_node) {
                var_f44494c1dfdefeb8 = 133;
                createnavlink(node.var_3c71ccab0e77ef30, node.origin, node.target_node.origin, node, var_f44494c1dfdefeb8, 1, undefined, node.target_node);
                var_19f747989a032bdc.var_c54e19512e275b3e[var_19f747989a032bdc.var_c54e19512e275b3e.size] = node;
                continue;
              }

              script::demoforcesre("[Dynamic Watch Tower] Missing target node! cover:" + var_ecad8eb365146963.targetname + " location:" + node.origin + " target:" + node.target);
            }
          }
        } else {
          foreach(node in var_19f747989a032bdc.var_c54e19512e275b3e) {
            function_30dc1efdafe7681e(node, 1);
          }
        }
      }

      continue;
    }

    if(var_19f747989a032bdc.var_c54e19512e275b3e) {
      foreach(node in var_19f747989a032bdc.var_c54e19512e275b3e) {
        function_30dc1efdafe7681e(node, 0);
      }
    }

    if(var_19f747989a032bdc.docked) {
      var_19f747989a032bdc undockmovingplatform(0);
      var_19f747989a032bdc.docked = 0;
    }

    if(var_19f747989a032bdc.var_dcb135f31149b42c) {
      var_19f747989a032bdc.origin = var_19f747989a032bdc.var_dcb135f31149b42c + (0, 0, -1024);
    }
  }
}

function function_b22d6720e2975ea(targetname, origin, max_radius, min_radius = 0) {
  nodes = getnodesinradius(origin, max_radius, min_radius);
  return function_ca0b19e81ba1e683(targetname, nodes);
}

function private function_ca0b19e81ba1e683(targetname, nodes) {
  result = [];

  foreach(node in nodes) {
    if(node.targetname == targetname) {
      result[result.size] = node;
    }
  }

  return result;
}

function private function_447f30a1ac8c64d4() {
  waitframe();

  foreach(cover_node in self.var_b2f8e5c576d3e25f) {
    cover_node connectnode();
  }
}

function private function_c440d151ed6da7b5() {
  waitframe();
  self.var_b2f8e5c576d3e25f = [];
  var_567703fd470c9f91 = [];

  if(isDefined(self.script_label)) {
    var_567703fd470c9f91 = function_86233dc6785b3842(self.script_label);
  } else if(isDefined(self.scriptable)) {
    var_567703fd470c9f91 = function_86233dc6785b3842(self.scriptable.model);
  }

  foreach(data in var_567703fd470c9f91) {
    if(!isDefined(self.angles)) {
      self.angles = (0, 0, 0);
    }

    var_12ef0eb32b573cf1 = coordtransform(data[0], self.origin, self.angles);
    var_bf3e21e5d4373139 = self.angles + data[1];
    var_4a1ac098d5898640 = spawncovernode(var_12ef0eb32b573cf1, var_bf3e21e5d4373139, data[2]);

    if(isDefined(var_4a1ac098d5898640)) {
      var_4a1ac098d5898640 connectnode();
      self.var_b2f8e5c576d3e25f = arraycombineunique(self.var_b2f8e5c576d3e25f, [var_4a1ac098d5898640]);
    }
  }
}

function function_3604220db3a0a0cf(cover) {
  var_e95f452a1eda7f89 = [];

  if(isstring(cover)) {
    var_e95f452a1eda7f89 = utility::getStructArray(cover, "targetname");
  }

  if(isarray(cover)) {
    var_e95f452a1eda7f89 = cover;
  } else {
    return;
  }

  foreach(struct in var_e95f452a1eda7f89) {
    level thread function_3bdf9eabe8d2f13c(struct);
  }
}

function private function_3bdf9eabe8d2f13c(var_ecad8eb365146963) {
  var_ecad8eb365146963 notify(#"hash_fe17f237c751102d");

  if(isDefined(var_ecad8eb365146963.scriptables)) {
    foreach(scriptable in var_ecad8eb365146963.scriptables) {
      throttle::throttle_wait_in_queue(level.var_fb55efbfd68efe25, {
        #scriptable: scriptable
      });
      scriptable setscriptablepartstate("state", "hidden");

      if(scriptable getscriptablehaspart("vfx")) {
        scriptable setscriptablepartstate("vfx", "off");
      }
    }
  }

  if(isDefined(var_ecad8eb365146963.var_b2f8e5c576d3e25f)) {
    foreach(var_4a1ac098d5898640 in var_ecad8eb365146963.var_b2f8e5c576d3e25f) {
      var_4a1ac098d5898640 disconnectnode();

      if(var_4a1ac098d5898640 isspawnedcovernode()) {
        despawncovernode(var_4a1ac098d5898640);
      }
    }
  }

  if(var_ecad8eb365146963.var_7f4016b1e5df5533) {
    function_bf3aa4e33d38db6c(var_ecad8eb365146963, 0);
  }
}

function private function_86233dc6785b3842(var_1479f07b528e4ff7) {
  var_567703fd470c9f91 = [];

  switch (var_1479f07b528e4ff7) {
    case #"hash_c7e0aaf6e7799aea":
      var_567703fd470c9f91[0] = [(-20, 28, 16), (0, 270, 0), "Cover Crouch"];
      var_567703fd470c9f91[1] = [(20, 28, 16), (0, 270, 0), "Cover Crouch"];
      var_567703fd470c9f91[2] = [(20, -28, 16), (0, 90, 0), "Cover Crouch"];
      var_567703fd470c9f91[3] = [(-20, -28, 16), (0, 90, 0), "Cover Crouch"];
      break;
    case #"hash_3e533e8173a68e96":
      var_567703fd470c9f91[0] = [(-34, 0, 16), (0, 0, 0), "Cover Crouch"];
      var_567703fd470c9f91[1] = [(0, 34, 16), (0, 270, 0), "Cover Crouch"];
      var_567703fd470c9f91[2] = [(34, 0, 16), (0, 180, 0), "Cover Crouch"];
      var_567703fd470c9f91[3] = [(0, -34, 16), (0, 90, 0), "Cover Crouch"];
      break;
    case #"hash_9e5db913883995d":
      var_567703fd470c9f91[0] = [(16, 46, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(46, 16, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-46, 16, 16), (0, 360, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(46, -16, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[4] = [(-16, 46, 16), (0, 360, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(-46, -16, 16), (0, 360, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(16, -46, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[7] = [(-16, -46, 16), (0, 90, 0), "Cover Left"];
      break;
    case #"hash_2051917927d8a8fe":
      var_567703fd470c9f91[0] = [(-40, 0, 16), (0, 360, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(40, 0, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(0, 42, 16), (0, 270, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(0, -44, 16), (0, 90, 0), "Cover Stand"];
      break;
    case #"hash_9f8ac821a3fbb851":
      var_567703fd470c9f91[0] = [(16, 48, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(48, 16, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-48, 16, 16), (0, 360, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(48, -16, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[4] = [(-16, 48, 16), (0, 270, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(-48, -16, 16), (0, 360, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(16, -48, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[7] = [(-16, -48, 16), (0, 90, 0), "Cover Left"];
      break;
    case #"hash_385896730ddac9b":
      var_567703fd470c9f91[0] = [(-20, 82, 16), (0, 270, 0), "Cover Right"];
      var_567703fd470c9f91[1] = [(52, 48, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-52, 8, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(20, -86, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[4] = [(18, 82, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(-52, -52, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(52, -52, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[7] = [(-18, -86, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[8] = [(52, -8, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[9] = [(-52, 48, 16), (0, 0, 0), "Cover Left"];
      break;
    case #"hash_671b50e68da4e3dc":
      var_567703fd470c9f91[0] = [(46, -54, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[1] = [(-2, -52, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(-46, -54, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(-78, -20, 16), (0, 360, 0), "Cover Right"];
      var_567703fd470c9f91[4] = [(-78, 20, 16), (0, 360, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(-46, 54, 16), (0, 270, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(-2, 52, 16), (0, 270, 0), "Cover Stand"];
      var_567703fd470c9f91[7] = [(46, 54, 16), (0, 270, 0), "Cover Left"];
      break;
    case #"hash_35b74b199651346c":
      var_567703fd470c9f91[0] = [(-50, 58, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(-50, -58, 16), (0, 0, 0), "Cover Right"];
      break;
    case #"hash_44f7243fb4c2f7d6":
      var_567703fd470c9f91[0] = [(0, -22, 16), (0, 90, 0), "Cover Crouch"];
      var_567703fd470c9f91[1] = [(0, 22, 16), (0, 270, 0), "Cover Crouch"];
      break;
    case #"hash_7d2b4f6c6cb085ac":
      var_567703fd470c9f91[0] = [(50, 0, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(0, -44, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(-50, 0, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(0, 46, 16), (0, 270, 0), "Cover Stand"];
      break;
    case #"hash_df78bf717608a1dd":
      var_567703fd470c9f91[0] = [(44, -36, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(44, 28, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(14, 60, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(-10, 60, 16), (0, 270, 0), "Cover Right"];
      var_567703fd470c9f91[4] = [(-40, 28, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(-40, -36, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(-10, -68, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[7] = [(14, -68, 16), (0, 90, 0), "Cover Right"];
      break;
    case #"hash_d7c559d4de79bc25":
      var_567703fd470c9f91[0] = [(-34, 16, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(-34, -18, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(0, -50, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(34, -18, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(34, 16, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[5] = [(0, 48, 16), (0, 270, 0), "Cover Stand"];
      break;
    case #"hash_2dbfafe10b0dc6fb":
      var_567703fd470c9f91[0] = [(-86, 18, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(-86, -16, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-54, -48, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(10, -32, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(42, -46, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(74, -14, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[6] = [(72, 14, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[7] = [(42, 46, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[8] = [(10, 34, 16), (0, 270, 0), "Cover Stand"];
      var_567703fd470c9f91[9] = [(-54, 50, 16), (0, 270, 0), "Cover Right"];
      break;
    case #"hash_72a2a68ca2987825":
      var_567703fd470c9f91[0] = [(-42, 36, 16), (0, 38, 0), "Cover Crouch"];
      var_567703fd470c9f91[1] = [(-26, 2, 16), (0, 0, 0), "Cover Crouch"];
      var_567703fd470c9f91[2] = [(-40, -36, 16), (0, 308, 0), "Cover Crouch"];
      var_567703fd470c9f91[3] = [(-2, -66, 16), (0, 136, 0), "Cover Crouch"];
      var_567703fd470c9f91[4] = [(24, 2, 16), (0, 180, 0), "Cover Crouch"];
      var_567703fd470c9f91[5] = [(6, 62, 16), (0, 215, 0), "Cover Crouch"];
      break;
    case #"hash_8db5a88b741a577e":
      var_567703fd470c9f91[0] = [(-44, 0, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(-16, -40, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[2] = [(16, -40, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[3] = [(44, 0, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(16, 40, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(-16, 40, 16), (0, 270, 0), "Cover Right"];
      break;
    case #"hash_abd3702bcd5c566d":
      var_567703fd470c9f91[0] = [(-32, 0, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(0, -32, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(32, 0, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(0, 32, 16), (0, 270, 0), "Cover Stand"];
      break;
    case #"hash_1b9f4f0b9db8b629":
      var_567703fd470c9f91[0] = [(-98, 16, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(-98, -16, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-60, -50, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(52, -46, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(92, -16, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(92, 16, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[6] = [(50, 52, 16), (0, 270, 0), "Cover Stand"];
      var_567703fd470c9f91[7] = [(-62, 48, 16), (0, 270, 0), "Cover Stand"];
      break;
    case #"hash_9788f6a3e338ad4e":
      var_567703fd470c9f91[0] = [(-136, 30, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(-136, -24, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(-102, -60, 16), (0, 90, 0), "Cover Left"];
      var_567703fd470c9f91[3] = [(-52, -60, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(96, -60, 16), (0, 90, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(134, -24, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[6] = [(136, 28, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[7] = [(100, 64, 16), (0, 270, 0), "Cover Left"];
      var_567703fd470c9f91[8] = [(-52, 64, 16), (0, 270, 0), "Cover Stand"];
      var_567703fd470c9f91[9] = [(-102, 64, 16), (0, 270, 0), "Cover Right"];
      break;
    case #"hash_7be737f2812cfd50":
      var_567703fd470c9f91[0] = [(-36, 10, 16), (0, 0, 0), "Cover Left"];
      var_567703fd470c9f91[1] = [(-36, -10, 16), (0, 0, 0), "Cover Right"];
      var_567703fd470c9f91[2] = [(0, -40, 16), (0, 90, 0), "Cover Multi"];
      var_567703fd470c9f91[3] = [(34, -10, 16), (0, 180, 0), "Cover Left"];
      var_567703fd470c9f91[4] = [(34, 10, 16), (0, 180, 0), "Cover Right"];
      var_567703fd470c9f91[5] = [(0, 40, 16), (0, 270, 0), "Cover Multi"];
      break;
    case #"hash_9fc5b4fdb662e731":
      var_567703fd470c9f91[0] = [(-36, 20, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(-36, -20, 16), (0, 0, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(0, -52, 16), (0, 90, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(34, -20, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(34, 20, 16), (0, 180, 0), "Cover Stand"];
      var_567703fd470c9f91[5] = [(0, 54, 16), (0, 270, 0), "Cover Stand"];
      break;
    case #"hash_8a7694022d577db7":
      var_567703fd470c9f91[0] = [(103, 35, 16), (0, 269.2, 0), "Cover Stand"];
      var_567703fd470c9f91[1] = [(23, 35, 16), (0, 269.2, 0), "Cover Stand"];
      var_567703fd470c9f91[2] = [(-88, 5, 16), (0, 290.7, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(103, -26, 16), (0, 89.2, 0), "Cover Stand"];
      var_567703fd470c9f91[4] = [(19, -26, 16), (0, 89.2, 0), "Cover Stand"];
      var_567703fd470c9f91[5] = [(-25, -36, 16), (0, 109.2, 0), "Cover Stand"];
      var_567703fd470c9f91[6] = [(-89, -60, 16), (0, 109.2, 0), "Cover Stand"];
      break;
    case #"hash_ad78b884bcd828d2":
      var_567703fd470c9f91[0] = [(-75, -40, 16), (0, 359.2, 0), "Cover Right"];
      var_567703fd470c9f91[1] = [(-59, 32, 16), (0, 359.2, 0), "Cover Left"];
      var_567703fd470c9f91[2] = [(-11, 105, 16), (0, 269.2, 0), "Cover Stand"];
      var_567703fd470c9f91[3] = [(59, 31, 16), (0, 269.2, 0), "Cover Right"];
      var_567703fd470c9f91[4] = [(75, -40, 16), (0, 179.2, 0), "Cover Left"];
      var_567703fd470c9f91[5] = [(-11, -90, 16), (0, 89.2, 0), "Cover Stand"];
      break;
    case #"hash_d44cb989edc40ab3":
      var_567703fd470c9f91[0] = [(0, 0, 16), (0, 0, 0), "Exposed"];
    default:
      break;
  }

  return var_567703fd470c9f91;
}