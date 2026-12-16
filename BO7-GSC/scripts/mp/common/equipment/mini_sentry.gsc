/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\mini_sentry.gsc
*******************************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_2d7afcaab397c334;
#using script_3c8ea7f78632414c;
#using script_7b1e082b2533e255;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\turret;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\damagefeedback;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\equipment_interact;
#using scripts\mp\gamelogic;
#using scripts\mp\rank;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace mini_sentry;

function private autoexec function_7bf6690198c72eb1() {
  level callback::add("init_grenade", &init);
  level callback::add(#"player_damaged", &on_player_damaged);
  level callback::add(#"hash_244314ef9125e636", &onplayerdeath);
  level callback::add(#"hash_2709fd1dd4cef88d", &function_38cf8364e4d8e652);
  level callback::add(#"hash_eb54ccc016130a88", &function_6d7acbafb1f4d32d);
}

function init(params) {
  weapons::registerusedcallback(#"mini_sentry", &used);
  utility::registersharedfunc(#"mini_sentry", #"hack", &function_a025fb5773af6d23);
  utility::registersharedfunc(#"mini_sentry", #"hash_7d3657a712f9688b", &function_89f707e20802847);
  utility::registersharedfunc(#"mini_sentry", #"destroy", &function_ec8447ff35a8ead4);
  utility::registersharedfunc(#"mini_sentry", #"hash_a9e1364097df0db4", &function_57ac0b1f27d0d191);
  tableinfo = weapon::getequipmenttableinfo("equip_mini_sentry");
  bundle = tableinfo.bundle;
  level thread register_on_kill_medal(bundle.var_aaf67e9cf3144f71, bundle.var_755d79c556cea859, bundle.var_ae2654ce2b54cb04);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #var_5552a43f1597f9ff: 1, #customhit: 1, #equipref: "equip_mini_sentry"});
  thread function_11477fda3d7e5956();
}

function function_11477fda3d7e5956() {
  bundle = level.equipment.table["equip_mini_sentry"].bundle;

  if(!bundle.equipmentinteractions) {
    return;
  }

  utility::registersharedfunc(getxhash("equip_mini_sentry"), #"interactdisable", &function_dcc1fb830fc5f6e);
  utility::registersharedfunc(getxhash("equip_mini_sentry"), #"interactenable", &function_1b370507dd7e53e5);
  utility::registersharedfunc(getxhash("equip_mini_sentry"), #"interactdestroy", &function_ec8447ff35a8ead4);
}

function function_dcc1fb830fc5f6e(data) {
  self.isjammed = 1;
  function_a2e263ee0a04a97d(self);
}

function function_1b370507dd7e53e5(data) {
  self.isjammed = undefined;
  function_a2e263ee0a04a97d(self);
}

function private function_89f707e20802847(player, var_6f14b85249fac4dd, origin, angles, var_3ec7444e5bce7d0a, var_8a46384df14b6704) {
  var_6f52b311a125f260 = player launchgrenade(var_6f14b85249fac4dd, origin, (0, 0, 0), 0);

  if(var_6f52b311a125f260) {
    var_6f52b311a125f260.team_override = var_3ec7444e5bce7d0a;
    var_6f52b311a125f260.var_45f2cc590a123798 = var_8a46384df14b6704;
    var_6f52b311a125f260.origin_override = origin;
    var_6f52b311a125f260.var_249f099637807e7b = angles;
  } else {
    assertmsg("<dev string:x24>" + var_6f14b85249fac4dd + "<dev string:x46>");
  }

  return var_6f52b311a125f260;
}

function used(grenade) {
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  grenade.tableinfo = weapon::getequipmenttableinfo(ref);
  grenade.owner = self;

  if(!isDefined(grenade.tableinfo.bundle)) {
    assertmsg("<dev string:x48>");
  }

  grenade thread function_57ac0b1f27d0d191();
}

function function_eccae5899c99c584(var_3a192a973caa417a, var_fa2bbaf8a34e430f, grenade_angles) {
  var_2613624faabf1b44 = anglestoup(grenade_angles);
  var_d5532d894994bcc1 = var_3a192a973caa417a - var_fa2bbaf8a34e430f;
  var_b04baefd7f170493 = vectorNormalize((var_d5532d894994bcc1[0], var_d5532d894994bcc1[1], 0));
  var_cf82991539de2810 = var_2613624faabf1b44 * -1;
  var_488eb4d2780b4275 = vectorcross(var_cf82991539de2810, var_b04baefd7f170493);
  var_a22eba8c4060194a = vectorcross(var_488eb4d2780b4275, var_cf82991539de2810);
  var_cddeaa294700b521 = axistoangles(var_a22eba8c4060194a, var_488eb4d2780b4275, var_cf82991539de2810);
  return var_cddeaa294700b521;
}

function function_86a041114a8f6953(grenade_angles, var_8fa8bbc05f4571f0, var_7419703c53eea246, var_7608ae5cfd96ad11) {
  var_2613624faabf1b44 = anglestoup(grenade_angles);
  var_7a3f5aa0d7b7cfc0 = vectordot(var_2613624faabf1b44, (0, 0, 1));

  if(var_7a3f5aa0d7b7cfc0 < -0.75) {
    return var_7608ae5cfd96ad11;
  } else if(var_7a3f5aa0d7b7cfc0 < 0.75) {
    return var_7419703c53eea246;
  }

  return var_8fa8bbc05f4571f0;
}

function private function_c06822a28edd60b7() {
  self notify(#"hash_b3f9713100b92473");
  self endon(#"hash_b3f9713100b92473");
  self endon(#"death");
  self endon(#"missile_stuck");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  msg = utility::waittill_any_timeout(5, "mini_sentry_kill_border_impact");

  if(msg == "timeout") {
    return;
  }

  self notify(#"mini_sentry_destroy_impact");
  thread explode();
}

function function_57ac0b1f27d0d191() {
  self endon(#"mini_sentry_destroy_impact");
  self endon(#"death");
  thread function_c06822a28edd60b7();
  thread weapons::function_ebd8ed8df8f93076("mini_sentry_kill_border_impact", "mini_sentry_destroy_impact");
  thread equipment_mp::function_81b73085ebfc1bd("mini_sentry_kill_border_impact", "mini_sentry_destroy_impact");
  thread function_7cf3bc2f71ff62a();
  stuckto = undefined;

  if(!self.origin_override) {
    self waittill(#"missile_stuck", stuckto);
  }

  bundle = self.tableinfo.bundle;
  var_8fa8bbc05f4571f0 = bundle.var_aaf67e9cf3144f71;
  var_7419703c53eea246 = bundle.var_755d79c556cea859;
  var_7608ae5cfd96ad11 = bundle.var_ae2654ce2b54cb04;
  max_health = bundle.mini_sentry_max_health ?? 100;
  var_1d7db852c9f1d31c = self.team_override ?? self.owner.team;
  var_f995dea0c1f7e7a4 = isDefined(self.team_override);

  if(isDefined(self.var_45f2cc590a123798)) {
    var_45f2cc590a123798 = self.var_45f2cc590a123798;
  } else {
    var_45f2cc590a123798 = bundle.var_c8c7e389bfb5ee7c ?? 0;
  }

  var_1a57729622ae43be = 0;

  if(!var_f995dea0c1f7e7a4) {
    var_1a57729622ae43be = bundle.var_907e1c3c5838b58a ?? 0;
  }

  var_50f3e061f79a7687 = function_86a041114a8f6953(self.angles, var_8fa8bbc05f4571f0, var_7419703c53eea246, var_7608ae5cfd96ad11);
  angles = self.angles;

  if(bundle.var_c7709714d768097c && self.weapon_object hasattachmenthash(bundle.var_c7709714d768097c)) {
    var_8c66bacb5ac760be = "veh_sat_pro_mini_sentry_stats_1";
    var_73a1175e0884121d = "veh_sat_pro_mini_sentry_stats_1";
  } else {
    var_8c66bacb5ac760be = bundle.mini_sentry_vehicle_type ?? "veh_mini_sentry";
    var_73a1175e0884121d = "veh_sat_mini_sentry";
  }

  grenadeorigin = (round(self.origin[0]), round(self.origin[1]), round(self.origin[2]));
  spawndata = {
    #angles: angles, #targetname: var_73a1175e0884121d, #vehicletype: var_8c66bacb5ac760be, #origin: grenadeorigin
  };

  if(!var_f995dea0c1f7e7a4) {
    spawndata.owner = self.owner;
  }

  faildata = spawnStruct();
  turret = vehicle_tracking::spawn_vehicle(spawndata, faildata);

  if(!turret) {
    self delete();
    return;
  }

  blueprintindex = self.weapon_object.variantid;

  if(blueprintindex > 0) {
    modelname = namespace_de7b719e85d98dcc::function_4854a08f7de8f427(namespace_de7b719e85d98dcc::function_9800c005d17e1d42(self.bundle, blueprintindex), #"xmodel", "projModel");
    turret setModel(modelname);
  }

  vehicle_tracking::register_instance(turret);
  turret.var_30656af96b2ac2a4 = [];
  turret.add_buff = &add_buff;
  turret.remove_buff = &remove_buff;
  turret.bundle = bundle;
  turret setnonstick(1);

  if(!isDefined(stuckto)) {
    stuckto = self getlinkedparent();
  }

  if(isent(stuckto) && stuckto ismovingplatform()) {
    turret linkTo(stuckto);
    turret thread watch_stuck(stuckto);
  }

  turret setscriptablepartstate(#"plant", #"on");
  turret.team = var_1d7db852c9f1d31c;
  turret.weapon_name = self.weapon_name;
  turret.owner = self.owner;

  if(!var_f995dea0c1f7e7a4) {
    turret setotherent(turret.owner);
  }

  turret setvehicleteam(var_1d7db852c9f1d31c);
  turret setnodeploy(1);
  turret setturretscriptcontrolled(1, 0);
  var_d257bee18510ef6b = (turret.origin[0] - turret.owner.origin[0], turret.origin[1] - turret.owner.origin[1], 0);
  forwardangles = combineanglesinverted(turret.angles, vectortoangles(var_d257bee18510ef6b));
  turret setturrettargetlocalangles(forwardangles, 0, 1);
  imageoverride = turret.var_30656af96b2ac2a4.size > 0 ? turret.bundle.buffedheadicon : undefined;
  headiconid = entityheadicons::setheadicon_equipment(turret, imageoverride);

  if(!turret) {
    self delete();
    return;
  }

  turret.headiconid = headiconid;
  turret.isequipment = self.isequipment;
  turret.equipmentref = self.equipmentref;
  turret.var_aa3dc1c1665433b7 = bundle.var_baa8294d54590bc0 ?? 1;
  turret.var_f468780bc04d014a = 1;
  turret.var_b64b26e847c5c482 = [];
  turret.var_b1da4201d3c28d7 = bundle.var_881507b7d3b65e41 ?? 0.5;
  turret.var_6cf31019566682a1 = turret.var_b1da4201d3c28d7;
  turret.var_63279540775ac1c4 = (bundle.var_12cffe8f56e3a6e4 ?? 1.5) * 1000;
  turret.var_a52c077503665e13 = bundle.var_cda282411f2240b7 ?? 0;
  turret.weapon_fire_time = weaponfiretime(var_50f3e061f79a7687) ?? 0.2;
  turret.teamfriendlyto = turret.owner.team;
  vehicle_occupancy::register_instance(turret);
  turret enableplayeruseforallplayers();
  turret setscriptablepartstate(#"lights", #"on");
  turret setscriptablepartstate(#"visibility", #"show");
  turret setCanDamage(1);
  turret function_2f313755dddc4f5e(1);
  turret thread damage::monitordamage(max_health, "none", &function_ec8447ff35a8ead4, &on_damage, undefined, undefined, undefined, bundle.var_846fc53bddfb5b31 ?? 0);
  turret sentientpoolmanager::registersentient("Lethal_Static", turret.owner, 1);
  utility::function_969f9f5596dba07a(turret, &function_ec8447ff35a8ead4);

  if(var_45f2cc590a123798) {
    lifetime = bundle.mini_sentry_lifetime ?? 45;
    turret thread function_f9898ebb6f7839d1(lifetime);
  }

  if(var_1a57729622ae43be) {
    turret.var_1a57729622ae43be = 1;
    turret thread function_7727ab39be4177c2();
    self.owner callback::add("onPlayerSpawn_destroyEquipment", &function_84b488fd3ef62caf, {
      #var_6d65f9137a5a3edd: self
    });
  }

  turret namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(turret, &function_f434bdbb0381a21a);

  if(level.killstreak_emp_initialized) {
    turret.ksempapplycallback = &function_f434bdbb0381a21a;
  }

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_ca0042e3cac99672")) {
    turret[[utility::getsharedfunc(#"jamming_system", #"hash_ca0042e3cac99672")]](turret, &function_a2e263ee0a04a97d, &function_a2e263ee0a04a97d);
  }

  turret.elevatordoorsclosecallback = &explode;
  turret thread function_8da11c3ee52e7f40();
  turret thread turret::function_9b1f535339c80a4();

  if(var_50f3e061f79a7687 == var_7419703c53eea246) {
    turret turret::function_e2d699d813d8eac1((0, 0, 0));
    turret turret::function_42ec7ba446a3e025((180, 0, 0));
    turret turret::function_3ca888c6dfade34b(&turret::function_3ce881663be017aa, &turret::function_8d530d727f476a04, &function_1db326f7b0949be8);
  } else {
    turret turret::function_3ca888c6dfade34b(undefined, &turret::function_4913664506477ce0, &function_1db326f7b0949be8);
  }

  turret.waypointicon = bundle.var_17bd43e4c0230183 ?? "sat_hud_equipment_mini_sentry_indicator";
  turret.var_9bf3b2daa73ef740 = bundle.var_ec1c25515c588a0 ?? 5;
  turret.owner weapons::onequipmentplanted(turret, "equip_mini_sentry", &function_ec8447ff35a8ead4, bundle.var_fade67dbfd55b33f);

  if(level.var_ee980b280f978ae) {
    turret thread function_6e09018aa2e60c03();
  }

  turret turret::function_fa954b6b6aadaec0();
  turret turret::function_2e0a246d12d5e047(&function_d327ab4c0ad1af1);
  turret utility::ent_flag_set("mini_sentry_deployed");
  turret thread equipment_interact::remoteinteractsetup(&function_ec8447ff35a8ead4, 1, 1);
  turret thread function_f791bea8691562c1();
  self delete();
}

function function_6e09018aa2e60c03() {
  turret = self;
  eventdata = utility::callsharedfunc(#"analytics", #"hash_22a37c3ed1cf5035", {
    #equipref: "equip_mini_sentry", #attacker: turret.owner, #einflictor: turret
  });

  if(eventdata) {
    turret.eventid = eventdata.eventid;
  }
}

function function_1db326f7b0949be8(turretindex) {
  if(!self.isjammed) {
    bundle = self.bundle;
    var_8fa8bbc05f4571f0 = bundle.var_aaf67e9cf3144f71;
    var_7419703c53eea246 = bundle.var_755d79c556cea859;
    var_7608ae5cfd96ad11 = bundle.var_ae2654ce2b54cb04;
    var_50f3e061f79a7687 = function_86a041114a8f6953(self.angles, var_8fa8bbc05f4571f0, var_7419703c53eea246, var_7608ae5cfd96ad11);

    if(var_50f3e061f79a7687 == var_7419703c53eea246) {
      turret::function_d5e5609d2823a59(turretindex);
    } else {
      turret::function_29d8d1f12d502d4d(turretindex);
    }

    return;
  }

  self.var_89ee8a2a5206fad6 = 1;
}

function function_7cf3bc2f71ff62a() {
  bundle = self.tableinfo.bundle;

  if(!bundle.var_61b6e61b18a676f5) {
    return;
  }

  self endon(#"mini_sentry_destroy_impact");
  self endon(#"death");
  self endon(#"missile_stuck");
  var_47a9d9dd7a982d61 = 0;
  var_31b178606939ef0e = 0;
  var_56e09312cc38730e = bundle.var_944f297d2a5616b7;

  while(true) {
    self.angles = (var_47a9d9dd7a982d61, self.angles[1] + var_56e09312cc38730e * level.framedurationseconds, var_31b178606939ef0e);
    waitframe();
  }
}

function function_da1e161b57c54708(turret, var_8046793bb76e3de8) {
  waypoint = newclienthudelem(var_8046793bb76e3de8);
  waypoint setshader(turret.waypointicon, 8, 8);
  waypoint setwaypoint(0, 1, 0, 0);
  waypoint linkwaypointtotargetwithoffset(turret, (0, 0, 35));
  waypoint function_fb75b884d498153f();
  waypoint.alpha = 1;
  waypoint.color = (0.5, 0, 0);
  return waypoint;
}

function function_fd961d0a5d3bc9dd(turret) {
  if(turret.var_c16174aa58192789) {
    foreach(data in turret.var_c16174aa58192789) {
      if(isDefined(data.waypoint)) {
        data.waypoint destroy();
      }
    }
  }

  turret.var_c16174aa58192789 = undefined;
}

function on_player_damaged(params) {
  if(params.eattacker && params.victim && params.objweapon.basenamehash == % "sat_mini_sentry_turret") {
    if(!isbot(self)) {
      thread function_a80d003b36239928(params.eattacker, self);
    }

    if(params.eattacker.owner && isPlayer(params.eattacker.owner)) {
      attackerowner = params.eattacker.owner;
      hitmarkersoundalias = utility::callsharedfunc(#"hud", #"hash_785d65fc31ffd85", 0);

      if(hitmarkersoundalias) {
        attackerowner playlocalsound(hitmarkersoundalias);
      }

      info = {
        #hittime: gettime(), #objweapon: params.objweapon, #player: attackerowner
      };

      if(!isDefined(params.victim.var_340d38bed23b43df)) {
        params.victim.var_340d38bed23b43df = [];
      }

      attackerentnum = attackerowner.entnum ?? utility::get_entity_number(attackerowner);
      params.victim.var_340d38bed23b43df[attackerentnum] = info;
    }

    thread utility::callsharedfunc(#"analytics", #"hash_c7076e2f7f3569a0", {
      #armordamage: params.lightarmordamage, #healthdamage: params.healthdamage, #victim: params.victim, #attacker: params.eattacker.owner, #grenade: params.eattacker, #equipref: "equip_mini_sentry"});
  }
}

function onplayerdeath(data) {
  foreach(entry in data.victim.var_340d38bed23b43df) {
    attacker = entry.player;

    if(!attacker) {
      continue;
    }

    if(data.objweapon == entry.objweapon) {
      continue;
    }

    if(isnumber(entry.hittime) && gettime() - entry.hittime < 5000) {
      attacker thread gamelogic_mp::threadedsetweaponstatbyname(entry.objweapon, 1, "kills");
    }
  }
}

function function_38cf8364e4d8e652(params) {
  inflictor = params.inflictor;

  if(inflictor.isequipment && inflictor.equipmentref == "equip_mini_sentry") {
    if(!isDefined(inflictor.var_b5a854829ef7a0f)) {
      inflictor.var_b5a854829ef7a0f = 0;
    }

    inflictor.var_b5a854829ef7a0f++;

    if(inflictor.var_b5a854829ef7a0f == 2 && inflictor.owner) {
      inflictor.owner.modifiers["3_sentry_kills"] = 1;
    }
  }

  if(equipment_mp::getequipmentreffromweapon(params.objweapon) != "equip_mini_sentry") {
    if(params.victim.attackerdata[self.guid].damagesources["equip_mini_sentry"]) {
      self.modifiers[#"hash_2afd08ec31e0a82"] = 1;
      self.modifiers["mask5"] = challenges::function_a23641f33e985edb(self.modifiers["mask5"], ae_utility::function_2d1565a236387b2(#"hash_7f94e41c1787f8ae", #"hash_2afd08ec31e0a82"));
    }
  }
}

function function_6d7acbafb1f4d32d(params) {
  if(self.modifiers["3_sentry_kills"]) {
    thread points::doscoreevent(#"mini_sentry_3_kills");
  }

  if(self.modifiers[#"hash_2afd08ec31e0a82"]) {
    thread points::doscoreevent(#"hash_991aa42e975c1dce", self.var_e6d8cfcc28a79324["primary"], undefined, undefined, params.victim);
  }
}

function function_a80d003b36239928(turret, victim) {
  level endon(#"game_ended");
  self endon(#"death");

  if(turret.var_9bf3b2daa73ef740 <= 0) {
    return;
  }

  victimentnum = victim getentitynumber();

  if(!isDefined(turret.var_c16174aa58192789[victimentnum])) {
    turret.var_c16174aa58192789[victimentnum] = spawnStruct();
    turret.var_c16174aa58192789[victimentnum].victim = victim;
  }

  waypointdata = turret.var_c16174aa58192789[victimentnum];
  var_ea37a8ad41387350 = gettime();
  waypointdata.lastdamagetime = var_ea37a8ad41387350;

  if(!isDefined(waypointdata.waypoint)) {
    waypointdata.waypoint = function_da1e161b57c54708(turret, victim);
  }

  wait turret.var_9bf3b2daa73ef740;

  if(waypointdata.lastdamagetime == var_ea37a8ad41387350 && isDefined(waypointdata.waypoint)) {
    waypointdata.waypoint destroy();
    waypointdata.waypoint = undefined;
  }
}

function function_8da11c3ee52e7f40() {
  self endon(#"death");

  while(true) {
    if(self.isjammed) {
      self clearturrettarget();
      waitframe();
      continue;
    }

    current_target = self getturrettargetEnt();

    if(isPlayer(current_target)) {
      function_cfeabec723da32ef(current_target);
    }

    self.var_7c58c9a8fee43a3c = current_target;
    waitframe();
  }
}

function function_cfeabec723da32ef(current_target) {
  if(!isDefined(current_target)) {
    return;
  }

  if(current_target == self.var_7c58c9a8fee43a3c) {
    return;
  }

  if(!isDefined(current_target.var_946dca606c68fb9a)) {
    current_target.var_946dca606c68fb9a = 0;
  }

  if(gettime() > current_target.var_946dca606c68fb9a) {
    current_target playsoundtoplayer(#"eqp_mini_sentry_alert_target", current_target, self);
    current_target.var_946dca606c68fb9a = gettime() + self.var_63279540775ac1c4;
  }
}

function function_2f313755dddc4f5e(var_411637252b10b896) {
  if(self.var_a52c077503665e13) {
    if(var_411637252b10b896) {
      self laseron();
      return;
    }

    self laseroff();
  }
}

function function_d38bc85a054031ee(owner, attacker) {
  if(!isDefined(attacker)) {
    return;
  }

  result = undefined;

  if(isPlayer(attacker)) {
    result = attacker;
  } else if(isPlayer(attacker.owner)) {
    result = attacker.owner;
  }

  if(!(isDefined(result) && isDefined(owner))) {
    return;
  }

  if(!player_utility::playersareenemies(owner, result)) {
    return;
  }

  return result;
}

function on_damage(damage_data) {
  if(!self.isdamaged) {
    self.isdamaged = 1;
    self setscriptablepartstate("damaged", "on", 0);
  }

  if(damage_data.attacker && isPlayer(damage_data.attacker)) {
    hitmarkersoundalias = utility::callsharedfunc(#"hud", #"hash_785d65fc31ffd85", 0);

    if(hitmarkersoundalias) {
      damage_data.attacker playlocalsound(hitmarkersoundalias);
    }
  }

  return damage_data.damage;
}

function function_a2e263ee0a04a97d(turret) {
  if(turret.isjammed) {
    self laseroff();
    return;
  }

  self laseron();
}

function function_f434bdbb0381a21a(damage_data) {
  if(self.isdying) {
    return;
  }

  thread function_ec8447ff35a8ead4(damage_data);
}

function function_84b488fd3ef62caf(params, fields) {
  fields.var_6d65f9137a5a3edd function_ec8447ff35a8ead4(undefined);
  callback::remove("onPlayerSpawn_destroyEquipment", &function_84b488fd3ef62caf, fields);
}

function private function_7727ab39be4177c2() {
  self notify(#"hash_e5215d1f310230a");
  self endon(#"hash_e5215d1f310230a");
  level endon(#"game_ended");
  self endon(#"hash_e78a81b571901528");
  self.owner utility::waittill_any("disconnect", "joined_team");

  if(isDefined(self) && !self.isdying) {
    thread function_ec8447ff35a8ead4(undefined);
  }
}

function private function_f9898ebb6f7839d1(duration) {
  self notify(#"hash_70681cca93c952b4");
  self endon(#"hash_70681cca93c952b4");
  level endon(#"game_ended");
  self endon(#"death");
  wait duration;

  if(isDefined(self) && !self.isdying) {
    thread function_ec8447ff35a8ead4(undefined);
  }
}

function private watch_stuck(var_59f28bc546c68ddc) {
  self notify(#"hash_bc37d477c6ce74cf");
  self endon(#"hash_bc37d477c6ce74cf");
  level endon(#"game_ended");
  self endon(#"death");

  if(var_59f28bc546c68ddc) {
    var_59f28bc546c68ddc waittill(#"death");
    thread function_ec8447ff35a8ead4(undefined);
  }
}

function function_ec8447ff35a8ead4(damage_data) {
  self notify(#"hash_2445e77d0d90ff23");
  self endon(#"hash_2445e77d0d90ff23");

  if(!isDefined(self)) {
    return;
  }

  self notify(#"death");
  self.isdying = 1;
  utility::ent_flag_clear("mini_sentry_deployed");

  if(isDefined(self.headiconid)) {
    entityheadicons::setheadicon_deleteicon(self.headiconid);
  }

  function_fd961d0a5d3bc9dd(self);

  if(self.killcament) {
    self.killcament delete();
  }

  if(damage_data.attacker) {
    var_1f79005287503a96 = 1;
    damage_data.attacker thread damagefeedback::updatedamagefeedback("hitequip", var_1f79005287503a96);
  }

  var_6927b27a68eccd9e = function_d38bc85a054031ee(self.owner, damage_data.attacker);

  if(isDefined(var_6927b27a68eccd9e)) {
    var_6927b27a68eccd9e thread points::doscoreevent(#"hash_c26628e09fdf862c", damage_data.objweapon);
  }

  self setscriptablepartstate("damaged", "off", 0);
  self setCanDamage(0);
  weapon::deregistermine();

  if(utility::issharedfuncdefined(#"jamming_system", #"hash_c33ceb91d0ca7a9d")) {
    self[[utility::getsharedfunc(#"jamming_system", #"hash_c33ceb91d0ca7a9d")]](self);
  }

  thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
    #position: self.origin, #equipref: "equip_mini_sentry", #owner: self.owner, #ent: self
  });
  thread explode();
}

function explode() {
  self notify(#"hash_4c1d4441ee1f2584");
  self endon(#"hash_4c1d4441ee1f2584");
  self setscriptablepartstate("destroyed", "on", 0);
  wait 0.1;

  if(isDefined(self)) {
    if(vehicle::get_ref()) {
      vehicle_tracking::deregister_instance(self);
      vehicle_tracking::delete_vehicle(self);
      return;
    }

    self delete();
  }
}

function private function_6286e18607c6b779() {
  while(true) {
    origin = self gettagorigin(#"tag_flash");
    angles = self gettagangles(#"tag_flash");
    debugaxis(origin, angles);

    if(isDefined(self.var_7c58c9a8fee43a3c)) {
      target_origin = self.var_7c58c9a8fee43a3c utility::function_f02ebab438642e16();
      line(origin, target_origin);
      sphere(target_origin, 3, (1, 0, 0));
      distance = distance(origin, target_origin) * 0.0254;
      print3d(self.origin + (0, 0, -20), distance + "<dev string:x69>", (1, 1, 0), 1, 0.5, undefined, 1);
    }

    waitframe();
  }
}

function function_a025fb5773af6d23(hackeffect, attacker) {
  self notify(#"hash_e78a81b571901528");

  if(!hackeffect.var_30e7de3d76d5a085) {
    return;
  }

  self.owner thread equipment_utility::function_364a1a0e0c018518(self.equipmentref, #"stolen_hacked");
  equipment_mp::hackequipment(attacker, hackeffect.var_fe6111ff085b2063);
  self setvehicleteam(attacker.team);
  self.teamfriendlyto = attacker.team;
  self clearturrettarget();
  self setscriptablepartstate(#"hacked", #"stolen");
  self.owner callback::remove("onPlayerSpawn_destroyEquipment", &function_84b488fd3ef62caf, {
    #var_6d65f9137a5a3edd: self
  });

  if(self.var_1a57729622ae43be) {
    thread function_7727ab39be4177c2();
    self.owner callback::add("onPlayerSpawn_destroyEquipment", &function_84b488fd3ef62caf, {
      #var_6d65f9137a5a3edd: self
    });
  }

  if(self.var_45f2cc590a123798 || (self.bundle.var_c8c7e389bfb5ee7c ?? 0)) {
    lifetime = self.bundle.mini_sentry_lifetime ?? 45;
    thread function_f9898ebb6f7839d1(lifetime);
  }
}

function add_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    self.var_30656af96b2ac2a4[self.var_30656af96b2ac2a4.size] = params.combatlink;

    if(!self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()]) {
      basepoints = rank::getscoreinfovalue(#"hash_994bf43aa4598a26") ?? 0;
      params.combatlink.owner thread points::doscoreevent(#"hash_994bf43aa4598a26", params.combatlink.weapon_object, basepoints * params.combatlink.var_352099d9d2836866);

      if(!isDefined(self.var_2695e71ddf32816c)) {
        self.var_2695e71ddf32816c = [];
      }

      self.var_2695e71ddf32816c[params.combatlink.owner getentitynumber()] = 1;
    }

    if(params.combatlink.owner != self.owner && !self.var_2b2f786d6b12c032) {
      self.owner thread points::doscoreevent(#"hash_25e1629f3588e56f", params.combatlink.weapon_object);
      self.var_2b2f786d6b12c032 = 1;
    }

    if(self.var_30656af96b2ac2a4.size == 1) {
      var_97d4945882daf6b9 = params.bundle.var_38bca9290ba0e411 ?? 0.1;
      self.var_6cf31019566682a1 -= var_97d4945882daf6b9;

      if(isDefined(self.headiconid) && isDefined(self.bundle.buffedheadicon)) {
        setheadiconimage(self.headiconid, self.bundle.buffedheadicon, 1);
      }
    }
  }
}

function remove_buff(params) {
  if(isarray(self.var_30656af96b2ac2a4)) {
    if(arraycontains(self.var_30656af96b2ac2a4, params.combatlink)) {
      self.var_30656af96b2ac2a4 = arrayremove(self.var_30656af96b2ac2a4, params.combatlink);

      if(self.var_30656af96b2ac2a4.size <= 0) {
        self.var_6cf31019566682a1 = self.var_b1da4201d3c28d7;

        if(isDefined(self.headiconid) && isDefined(level.gamemodebundle.var_251a2102c50e4fb6)) {
          setheadiconimage(self.headiconid, level.gamemodebundle.var_251a2102c50e4fb6, 1);
        }
      }
    }
  }
}

function private function_d327ab4c0ad1af1(target, turretindex) {
  if(isPlayer(target)) {
    if(isDefined(target.perks["specialty_blindeye"])) {
      return false;
    }

    if(self.bundle.var_4399e890e0cb1761 && target.isjuggernaut) {
      return false;
    }
  }

  if(self.isjammed) {
    return false;
  }

  if(self.bundle.var_f24e80f1d50b083a && isagent(target)) {
    return false;
  }

  if(utility::issharedfuncdefined(#"zm", #"hash_8e5cbc74839b479b")) {
    if(self.owner && isagent(target) && !level[[utility::getsharedfunc(#"zm", #"hash_8e5cbc74839b479b")]](self.owner, target)) {
      return false;
    }
  }

  return true;
}

function private register_on_kill_medal(floor, wall, ceiling) {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", floor, &function_9c37dab83025b0c2);
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", wall, &function_9c37dab83025b0c2);
    utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", ceiling, &function_9c37dab83025b0c2);
  }
}

function private function_9c37dab83025b0c2(victim, einflictor, smeansofdeath, sweapon) {
  if(!isDefined(einflictor)) {
    return;
  }

  if(!isDefined(einflictor.var_725a79cc71ecfd4a)) {
    einflictor.var_725a79cc71ecfd4a = 0;
  }

  einflictor.var_725a79cc71ecfd4a++;

  if(einflictor.var_725a79cc71ecfd4a == 10) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_usemoregun");
  }
}

function function_f791bea8691562c1() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    self waittill(#"hash_138b53b405e8ab", hacker);
    function_a025fb5773af6d23({
      #var_30e7de3d76d5a085: 1
    }, hacker);
  }
}