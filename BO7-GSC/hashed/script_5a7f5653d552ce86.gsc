/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5a7f5653d552ce86.gsc
**********************************************/

#using script_14d76aa023628152;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2304453c69e996e2;
#using script_2a9058c1321cd25d;
#using script_2b51dca51198db31;
#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using script_3455b106458253e7;
#using script_3ab6e780a7cbd499;
#using script_499d04fa6ff12c91;
#using script_60cd1c57e94be8d7;
#using scripts\mp\ob\ob_soldier_util.gsc;
#using script_6e05fdc2c6f5fa06;
#using script_70843a09189799b6;
#using script_7775f591698cd091;
#using script_78c71390bb3043df;
#using script_96d3ed6f46e10f4;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damage;
#using scripts\mp\flags;
#using scripts\mp\objidpoolmanager;

#namespace namespace_ce85cc21d0b1c0d8;

function private autoexec __init__system__() {
  system::register(#"hash_57ca54385f4780d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_HELI_TAKEDOWN", &function_9d6ec7d3ef6fd6f4);

  if(!isDefined(level._effect["gunship_flares"])) {
    level._effect["gunship_flares"] = loadfxasset("vfx_iw8_mp_strk_ac130_flares");
  }
}

function function_9d6ec7d3ef6fd6f4() {
  activity_common::function_944074f3079c1d4e("REV_OB_HELI_TAKEDOWN", 0, &function_be28fdca30786fae);
  activity_common::function_944074f3079c1d4e("REV_OB_HELI_TAKEDOWN", 1, &function_619c1d310f7073d6);
  activity_common::function_944074f3079c1d4e("REV_OB_HELI_TAKEDOWN", 2, &function_4e32465b8060c132);
  activity_common::function_944074f3079c1d4e("REV_OB_HELI_TAKEDOWN", 3, &function_40a50f2aae01d43d);
  activity_common::function_944074f3079c1d4e("REV_OB_HELI_TAKEDOWN", 4, &function_668d79b5bd8dca20);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_2c052c6824ef56b0, "REV_OB_HELI_TAKEDOWN");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_fd5f1e5e3a926fa0, "REV_OB_HELI_TAKEDOWN");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_3759e05d0f006901, "REV_OB_HELI_TAKEDOWN");
  utility::registersharedfunc(#"vtol", #"hack", &function_ba1684c1e73c54b5);
}

function function_be28fdca30786fae() {
  function_fb53b392296c145c();
  activityvariantdefinition = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_91c91f4a631c481d = activityvariantdefinition;
  self.var_75490d36516029ee = activityvariantdefinition.takeoffdelay ?? 20;
  self.var_18910046ae5f697 = utility::getStruct(self.varianttag, "targetname");
  assert(isDefined(self.var_18910046ae5f697), "<dev string:x24>" + self.varianttag);
  self.start_location = undefined;
  self.var_2a47db6ce749f4a9 = undefined;
  self.var_5b3a4570324587cd = undefined;
  self.var_f783b83a4994c799 = undefined;
  self.var_60b447a299da4eca = undefined;
  self.var_223e3733b267b175 = [];
  self.var_98a4a9cc1110cb97 = [];

  if(flags::gameflagexists("prematch_done")) {
    flags::gameflagwait("prematch_done");
  }

  self.start_location = self.var_18910046ae5f697 namespace_be3150865da9d2f1::get_linked_struct();
  function_b87502f500f8c6e1();
  function_7e4c27cb65d41473();
  thread function_78df2951bc6b1cef();
  function_d8f71a79967aa396();
  thread function_acc404a695902264();
  waitframe();
  namespace_20068dc888f24d36::function_32cfd42b1e17145d();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_619c1d310f7073d6() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_2a47db6ce749f4a9 endon(#"death");
  utility::waittill_any("combat", "player_in_takeoff_distance");
  utility::waittill_any_timeout(self.var_75490d36516029ee, "takeoff_at_once");
  thread function_43dfd86524c78b6d();
  function_95401236ea7e4f70();
  self.var_2a47db6ce749f4a9.state = "hover";
  self.var_2a47db6ce749f4a9.var_c3c4d711e69d5ab9 = 0;
  wait 10;

  if(self.var_2a47db6ce749f4a9.var_70e5107fa80844df >= 1) {
    wait self.var_2a47db6ce749f4a9.var_2e202280347d2700;
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolwarning");
  function_e016f8e40b55e835();
}

function function_ba1684c1e73c54b5(hackeffect, attacker) {
  utility::function_32b24db3127bff40("hide_body", "off");
  function_dbcbd62d080e141(hackeffect);
}

function private function_dbcbd62d080e141(hackeffect) {
  self notify(#"hash_8b35b8b20be3c2e9");
  self endon(#"hash_8b35b8b20be3c2e9");
  self endon(#"death", #"activity_ended", #"game_ended", #"hash_ff9b08bee38daa45");
  namespace_7482da0ef97c9b6::function_c0127e2aa29fa8b7();
  var_2e202280347d2700 = hackeffect.hackduration * 0.001;

  if(self.state == "hover") {
    wait var_2e202280347d2700;
  } else {
    self.var_d2ee6f4983e478b = 1;
    self.var_af22f742bd257db6 = hackeffect.speedscale;
    var_623260f8db9ddcc1 = self vehicle_getspeed();
    self vehicle_setspeedimmediate(var_623260f8db9ddcc1 * hackeffect.speedscale);

    if(self.state == "climb") {
      thread function_5074251e544bb75c(hackeffect.hackduration, hackeffect.speedscale);
    }

    wait var_2e202280347d2700;

    if(self.state == "climb") {
      self vehicle_setspeed(level.var_60312a4146f172ee, level.var_328258b5444888ed, level.var_595350916585c0f8);
    }

    if(self.state == "escape") {
      var_e7f2701ea9b21a51 = self.var_677dfac95a9a8a5f ?? level.var_4211d1e162e82fb2;
      self vehicle_setspeed(var_e7f2701ea9b21a51, level.var_76d7e14e4d6491e9, level.var_6110fc2f90352874);
    }

    self.var_d2ee6f4983e478b = undefined;
    self.var_af22f742bd257db6 = undefined;
    self.var_677dfac95a9a8a5f = undefined;
  }

  namespace_7482da0ef97c9b6::function_719a8b957386c2a6(1);
}

function private function_5074251e544bb75c(var_2e202280347d2700, var_af22f742bd257db6) {
  self endon(#"death", #"activity_ended");
  var_9a799714757a0cb3 = gettime() + var_2e202280347d2700;

  while(gettime() < var_9a799714757a0cb3) {
    if(self.state == "escape" && self.var_d2ee6f4983e478b) {
      self vehicle_setspeedimmediate(level.var_328258b5444888ed * var_af22f742bd257db6);
    }

    wait 0.1;
  }
}

function function_4e32465b8060c132() {
  thread namespace_76de21d55cf80789::function_ef590f5a067bcaf5();
  namespace_d6b7e33ec877018f::function_36bad4a225ab3edb();
}

function function_40a50f2aae01d43d() {
  if(isDefined(self.var_60b447a299da4eca)) {
    badplace_delete(self.var_60b447a299da4eca);
  }

  if(isDefined(self.var_2a47db6ce749f4a9) && self.var_2a47db6ce749f4a9.state != "flee") {
    self.var_2a47db6ce749f4a9 notify(#"choppersupport_gone");
    self.var_2a47db6ce749f4a9.dontspawnhusk = 1;

    if(self.var_2a47db6ce749f4a9.Ramp) {
      self.var_2a47db6ce749f4a9.Ramp delete();
    }

    level thread vehicle::death(self.var_2a47db6ce749f4a9);
  }

  if(isDefined(self.var_5b3a4570324587cd)) {
    self.var_5b3a4570324587cd freescriptable();
  }

  if(self.var_da9112fb5199f4a2.size > 0) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_da9112fb5199f4a2);
  }

  namespace_20068dc888f24d36::function_efed3b94b1f93a();
}

function function_be29b3206f10bd28() {}

function function_7e4c27cb65d41473() {
  self endon(#"activity_ended");
  var_7f004681c2f2f2d3 = utility::getStruct(self.varianttag + "_RADIANT", "targetname");
  var_3543973e66a36661 = var_7f004681c2f2f2d3.target;

  if(var_3543973e66a36661) {
    self.var_f783b83a4994c799 = namespace_76de21d55cf80789::function_92b671064b0b1ce2(var_3543973e66a36661, 1, 1, 1, 2);

    if(isDefined(self.var_f783b83a4994c799)) {
      namespace_76de21d55cf80789::function_52d1342183200a8f(self.var_f783b83a4994c799, &function_254b3fbce32336a, self);
      namespace_76de21d55cf80789::function_6bf4ff2fbde584ee(self.var_f783b83a4994c799, &function_479f79b7006d76df, self);
      function_1a9d724a960fa19d(self.var_f783b83a4994c799, region_difficulty_manager::function_e95a73996d4d3229(self.start_location.origin), 1);
    }

    return;
  }

  assertmsg("<dev string:x6b>" + self.varianttag);
  activity_instance_common::function_9aeeabe50fc9cc3e(self);
}

function function_254b3fbce32336a(requestid, userdata, agent, data) {
  agent endon(#"death");

  if(isalive(agent)) {
    namespace_20068dc888f24d36::function_e71ebb740229bec2(agent);
    activityinstance = userdata;
    activityinstance endon(#"activity_ended");
    activityinstance.var_223e3733b267b175[activityinstance.var_223e3733b267b175.size] = agent;
    var_5a1054ece784d718 = undefined;
    var_e77567b7ebad286 = "sg_" + activityinstance.varianttag + "_" + requestid;
    var_5a1054ece784d718 = function_ff2498f19618e5fa(var_e77567b7ebad286);

    if(!isDefined(var_5a1054ece784d718)) {
      var_5a1054ece784d718 = stealthinitgroup(var_e77567b7ebad286);
    }

    stealthaddtogroup(var_e77567b7ebad286, agent);
    agent thread function_afaafc0114d56ae8(activityinstance);

    if(arraycontains(strtok(agent.classname, "_"), "rocketeer")) {
      agent.var_e94a0381e288005e = #"vtol_takedown_rocketeer";
    }
  }
}

function function_479f79b7006d76df(requestid, userdata, data) {
  activityinstance = userdata;

  if(isDefined(activityinstance.var_2a47db6ce749f4a9)) {
    activityinstance.var_2a47db6ce749f4a9.var_e038900b11ddf286 = 1;
  }
}

function function_78df2951bc6b1cef() {
  self endon(#"activity_ended");
  var_ec53abb317948a11 = undefined;

  while(true) {
    self waittill(#"hash_bb9dcf4235959acb", player);
    self.lastattackedtime = gettime();

    if(isDefined(player)) {
      if(player == var_ec53abb317948a11) {
        wait 1;
        continue;
      }

      self.var_223e3733b267b175 = utility::array_removedead_or_dying(self.var_223e3733b267b175);

      foreach(soldier in self.var_223e3733b267b175) {
        if(isDefined(soldier) && !isDefined(soldier.enemy)) {
          soldier notify(#"startCombatRush");
          soldier aieventlistenerevent("combat", player, player.origin);
          soldier.favoriteenemy = player;
          soldier getenemyinfo(player);
          soldier forcethreatupdate();
          waitframe();
        }
      }

      var_ec53abb317948a11 = player;
    }

    wait 1;
  }
}

function function_afaafc0114d56ae8(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance endon(#"heli_escaped");
  self endon(#"death");

  while(true) {
    self waittill(#"damage", amount, attacker);
    activityinstance notify(#"combat");

    if(arraycontains(level.players, attacker)) {
      activityinstance notify(#"hash_bb9dcf4235959acb", attacker);
    }

    wait 1;
  }
}

function function_8213dd7f1c1f55b2() {}

function function_fb53b392296c145c() {
  level.var_60312a4146f172ee = getdvarint(@ "hash_4ed011e73d5fe128", 20);
  level.var_328258b5444888ed = getdvarint(@ "hash_8e9196a150ff178b", 5);
  level.var_595350916585c0f8 = getdvarint(@ "hash_a0faa1bae8a03262", 5);
  level.var_4211d1e162e82fb2 = getdvarint(@ "hash_4cbf527d204f6c90", 40);
  level.var_76d7e14e4d6491e9 = getdvarint(@ "hash_b73bf2c1f68b9363", 5);
  level.var_6110fc2f90352874 = getdvarint(@ "hash_4e3ef6c3a26505a", 10);
}

function function_b87502f500f8c6e1(heli_ref = % "hash_3de08ee4ce53144f", var_ce77771bd81d50c7 = 1, var_35224d1c6db47d27 = 0) {
  self endon(#"activity_ended");
  assert(isDefined(self.start_location), "<dev string:x99>" + self.varianttag);
  self.start_location.origin += (0, 0, 10);
  self.var_2a47db6ce749f4a9 = namespace_28acf6540b1bc740::function_6e45a2d6c3928441(self.start_location, heli_ref, !var_35224d1c6db47d27, 1);
  self.var_2a47db6ce749f4a9.maxarmorhealth = -1;
  self.var_2a47db6ce749f4a9.var_8839162ef17bfbc1 = 1;
  self.var_2a47db6ce749f4a9.flaresreservecount = 3;
  self.var_2a47db6ce749f4a9.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    self.var_2a47db6ce749f4a9 thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_95a0f194fa02e69c);
  }

  self.var_2a47db6ce749f4a9 forcenetfieldhighlod(1);
  self.var_2a47db6ce749f4a9 vehicleshowonminimap(0);
  self.var_2a47db6ce749f4a9 thread function_ff5870f68a2a6d1f(1, var_35224d1c6db47d27);

  if(!function_951559308f6feaf6()) {
    self.var_2a47db6ce749f4a9.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3("ob_heli_takedown_marker", 1, 0);
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.start_location.origin);
    var_69d5f874185e2a53 = namespace_4a69edc3725e741::function_5620c3a2241ef9c5(self, %"hovercard:hovercard_sat_ob_vtol_takedown_objective_marker");
    objidpoolmanager::function_1a27e9b999215f16(self.var_2a47db6ce749f4a9.objidnum, var_69d5f874185e2a53);
    objidpoolmanager::update_objective_onentity(self.var_2a47db6ce749f4a9.objidnum, self.var_2a47db6ce749f4a9);
  }

  if(!isDefined(self.var_2a47db6ce749f4a9.deathcallbacks)) {
    self.var_2a47db6ce749f4a9.deathcallbacks = [];
  }

  var_c2db3f700f9526da = getdvarint(@ "hash_6267a8a5f190914a", 0);

  if(var_c2db3f700f9526da == 1) {
    self.var_2a47db6ce749f4a9.health = int(self.var_2a47db6ce749f4a9.health * 0.25);
  }

  self.var_2a47db6ce749f4a9 setmaxpitchroll(15, 15);
  self.var_2a47db6ce749f4a9 setneargoalnotifydist(128);
  self.var_2a47db6ce749f4a9 setturningability(0.02);
  self.var_2a47db6ce749f4a9.var_cba0a291b124c7cb = 0;
  self.var_2a47db6ce749f4a9.heightoffset = (0, 0, 0);
  self.var_2a47db6ce749f4a9.damagestate = 0;
  self.var_2a47db6ce749f4a9.var_c3c4d711e69d5ab9 = 1;
  healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_6ed4fde0ed0bcf9b");
  self.var_2a47db6ce749f4a9.healthbarsettingsid = healthbarsettingsid;
  self.var_2a47db6ce749f4a9.var_24954f14e27b448d = 1;
  waitframe();
  self.var_5b3a4570324587cd = self.var_2a47db6ce749f4a9 function_78633a5ecb80b183(self);
  self.var_2a47db6ce749f4a9.crate = self.var_5b3a4570324587cd;
  self.var_2a47db6ce749f4a9.Ramp = self.var_2a47db6ce749f4a9 function_809b5ea6d595f54c();
  vehicleref = self.var_2a47db6ce749f4a9 vehicle::get_ref();
  vehicle_damage::set_post_mod_damage_callback(vehicleref, &function_be2e13be460159ba);

  if(var_ce77771bd81d50c7) {
    if(!function_951559308f6feaf6()) {
      thread activity_participation::function_d041ee0ec570299d(self.var_2a47db6ce749f4a9);
      self.var_2a47db6ce749f4a9 thread function_652e2a9f2312e37a(self);
    }

    self.var_2a47db6ce749f4a9 thread function_8096d41efe549f14(self);
    self.var_2a47db6ce749f4a9 thread function_80560cff98222b02(self);
    self.var_2a47db6ce749f4a9 thread function_5ef0d9a6be31142e(self);
    namespace_10644456bd81b45c::function_48d484295fa706f6(self.var_2a47db6ce749f4a9);
  }
}

function function_bbf2651b65359bdb(oldstateref, data) {}

function function_ff5870f68a2a6d1f(delay, var_35224d1c6db47d27) {
  self endon(#"death");

  if(!var_35224d1c6db47d27) {
    wait delay;
  }

  self setscriptablepartstate("blinking_lights", "on", 0);
  self setscriptablepartstate("interior_light", "on", 0);
  self setscriptablepartstate("pilot_cockpit_light", "on", 0);
  self setscriptablepartstate("co_pilot_cockpit_light", "on", 0);

  if(!var_35224d1c6db47d27) {
    self setscriptablepartstate("landing_gear", "down", 1);
    self setscriptablepartstate("thrusters", "vertical", 1);
    return;
  }

  self setscriptablepartstate("engine", "booster", 0);
}

function function_652e2a9f2312e37a(activityinstance) {
  activityinstance endon(#"activity_ended");
  self endon(#"death");
  var_b9c46960e2711e67 = (self.var_b9c46960e2711e67 ?? 3000) * 3000;

  while(true) {
    foreach(player in activityinstance.playerparticipants) {
      if(distance2dsquared(player.origin, self.origin) < var_b9c46960e2711e67) {
        activityinstance notify(#"player_in_takeoff_distance");
        return;
      }
    }

    wait 0.5;
  }
}

function function_78633a5ecb80b183(activityinstance) {
  activityinstance endon(#"activity_ended");
  var_928e9de386aacb29 = "tag_interior";
  var_a93248e0ef403f61 = -110;
  var_d13f8e99f37cdf51 = self gettagorigin(var_928e9de386aacb29) + (0, 0, var_a93248e0ef403f61);
  crate = spawnscriptable("sat_ob_vtol_crate_attached", var_d13f8e99f37cdf51);
  crate.angles = self.angles;
  var_61f05a26f7857951 = coordtransformtranspose(var_d13f8e99f37cdf51, self.origin, self.angles);
  crate scriptablesetparententity(self, var_61f05a26f7857951, (0, 0, 0));
  return crate;
}

function function_8096d41efe549f14(activityinstance) {
  activityinstance endon(#"activity_ended");
  var_6cae0d23eff456e6 = 384;

  if(isDefined(activityinstance.var_18910046ae5f697.radius)) {
    var_6cae0d23eff456e6 = activityinstance.var_18910046ae5f697.radius;
  }

  activityinstance.var_60b447a299da4eca = "bp_" + activityinstance.varianttag;
  badplace_cylinder(activityinstance.var_60b447a299da4eca, -1, activityinstance.var_18910046ae5f697.origin, var_6cae0d23eff456e6, 256, "team_hundred_ninety", "team_two_hundred");
  utility::waittill_any("death", "takeoff");
  badplace_delete(activityinstance.var_60b447a299da4eca);
}

function function_43dfd86524c78b6d() {
  self endon(#"activity_ended");
  self.var_2a47db6ce749f4a9 endon(#"death");
  wait 120;
  self.var_2a47db6ce749f4a9 notify(#"leaving");
}

function function_95401236ea7e4f70() {
  self.var_2a47db6ce749f4a9 endon(#"death");
  self.var_2a47db6ce749f4a9 setrotorsactive(1);
  self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_main", 0);
  self.var_2a47db6ce749f4a9 playSound("veh_vtol_ob_takeoff_far");
  wait 1.5;
  self.var_2a47db6ce749f4a9 vehicle_occupancy::function_b901181db6fc2774();
  self.var_2a47db6ce749f4a9 vehicle_occupancy::function_474d87fe62493d22();
  self.var_2a47db6ce749f4a9 setrotorsactive(1);
  var_636d2bfbffbd07e1 = self.start_location.origin + (0, 0, 300);
  self.var_2a47db6ce749f4a9 setyawspeed(10, 10);
  self.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_636d2bfbffbd07e1, 1, undefined, 1, self.var_2a47db6ce749f4a9.angles[1] + 45, 1, 5, 5, undefined, undefined, 1);
  self.var_2a47db6ce749f4a9 sethoverparams(35, 35, 35);
  self.var_2a47db6ce749f4a9 setscriptablepartstate("thrusters", "dynamic", 0);
  childthread function_79384fadf2c4cf26();
  self.var_2a47db6ce749f4a9 waittill(#"goal");
}

function function_79384fadf2c4cf26() {
  wait 1;
  self.var_2a47db6ce749f4a9 setrotorsactive(1);
  wait 3;
  self.var_2a47db6ce749f4a9 setscriptablepartstate("landing_gear", "up", 0);
  self.var_2a47db6ce749f4a9 setscriptablepartstate("flaps", "on", 0);
}

function function_e016f8e40b55e835() {
  self.var_2a47db6ce749f4a9 endon(#"death");

  iprintlnbold("<dev string:xed>");

  var_f0a264ca52a727a1 = utility::getStruct(self.start_location.target, "targetname");
  self.var_2a47db6ce749f4a9 notify(#"takeoff");
  self.var_2a47db6ce749f4a9 setyawspeed(100, 25, 25, 0.1);
  self.var_2a47db6ce749f4a9.var_66985f8f48b0cef7 = 0;
  self.var_2a47db6ce749f4a9 setscriptablepartstate("flaps", "off", 0);
  self.var_2a47db6ce749f4a9.state = "climb";
  self.var_2a47db6ce749f4a9.var_c3c4d711e69d5ab9 = 0;
  self.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f0a264ca52a727a1, 0, undefined, 1, self.var_2a47db6ce749f4a9.angles[1], 0, level.var_60312a4146f172ee, level.var_328258b5444888ed);
  self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "on_all", 0);
  self.var_2a47db6ce749f4a9 setscriptablepartstate("thrusters", "horizontal", 0);
  self.var_2a47db6ce749f4a9.speed = level.var_4211d1e162e82fb2;
  self.var_2a47db6ce749f4a9.state = "escape";

  if(!self.var_2a47db6ce749f4a9.var_d2ee6f4983e478b) {
    self.var_2a47db6ce749f4a9 vehicle_setspeed(level.var_4211d1e162e82fb2, level.var_76d7e14e4d6491e9, level.var_6110fc2f90352874);
  }

  self.var_2a47db6ce749f4a9 vehicle_allowplayerstandon(0);
  self.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_f0a264ca52a727a1, undefined, undefined, undefined, 1);
  self.var_2a47db6ce749f4a9 utility::waittill_any("leaving", "follow_path_complete");
  self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "booster", 0);
  self.var_2a47db6ce749f4a9 thread vehicle::godon();
  waitframe();
  self notify(#"heli_escaped");
  self.var_2a47db6ce749f4a9.state = "flee";
  self.var_2a47db6ce749f4a9 thread function_ec2bfddde8f4bf8d();

  iprintlnbold("<dev string:x10d>");

  if(activity_instance_common::getactivitytype(self) == "REV_OB_HELI_TAKEDOWN") {
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolfail");
    activity_instance_common::endactivity(self, 0);
  }
}

function function_38600f3ed402332f() {
  self endon(#"activity_ended");
  self.var_2a47db6ce749f4a9 endon(#"death");

  if(self.var_2a47db6ce749f4a9.var_d74745d8ad920b40) {
    iprintlnbold("<dev string:x12a>");
    return;
  }

  iprintlnbold("<dev string:xed>");

  if(self.var_27472d560718a142) {
    self.var_2a47db6ce749f4a9 setscriptablepartstate("engine", "booster", 0);
    wait 2;
  }

  var_f0a264ca52a727a1 = utility::getStruct(self.start_location.target, "targetname");
  self.var_2a47db6ce749f4a9.state = "climb";
  self.var_2a47db6ce749f4a9.var_c3c4d711e69d5ab9 = 0;
  self.var_2a47db6ce749f4a9.speed = level.var_60312a4146f172ee;
  self.var_2a47db6ce749f4a9 vehicle_setspeed(level.var_60312a4146f172ee, level.var_328258b5444888ed, level.var_595350916585c0f8);
  self.var_2a47db6ce749f4a9 notify(#"takeoff");
  self.var_2a47db6ce749f4a9.var_66985f8f48b0cef7 = 0;
  self.var_2a47db6ce749f4a9 namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_f0a264ca52a727a1, 0, undefined, 1);
  self.var_2a47db6ce749f4a9.speed = level.var_60312a4146f172ee;
  self.var_2a47db6ce749f4a9.state = "escape";
  self.var_2a47db6ce749f4a9 vehicle_setspeed(level.var_4211d1e162e82fb2, level.var_76d7e14e4d6491e9, level.var_6110fc2f90352874);

  if(self.var_27472d560718a142) {
    self.var_2a47db6ce749f4a9 setscriptablepartstate("engine_vector", "horizontal", 0);
    self.var_2a47db6ce749f4a9 setscriptablepartstate("flaps", "off", 0);
  }

  self.var_2a47db6ce749f4a9 thread namespace_28acf6540b1bc740::function_5960ece031d4d1de(var_f0a264ca52a727a1);
  self.var_2a47db6ce749f4a9 utility::waittill_any("leaving", "follow_path_complete");
  self.var_2a47db6ce749f4a9 thread vehicle::godon();

  iprintlnbold("<dev string:x10d>");

  self.var_2a47db6ce749f4a9.state = "flee";
  waitframe();
  self notify(#"heli_escaped");
  self.var_2a47db6ce749f4a9 notify(#"heli_escaped");
  self.var_2a47db6ce749f4a9 thread function_ec2bfddde8f4bf8d();

  if(activity_instance_common::getactivitytype(self) == "REV_OB_HELI_TAKEDOWN") {
    activity_instance_common::endactivity(self, 0);
  }
}

function function_ec2bfddde8f4bf8d() {
  self endon(#"death");
  self.var_c3c4d711e69d5ab9 = 1;

  if(self.var_2a47db6ce749f4a9.var_d2ee6f4983e478b) {
    self notify(#"hash_ff9b08bee38daa45");
    namespace_7482da0ef97c9b6::function_719a8b957386c2a6(1);
    self.var_d2ee6f4983e478b = undefined;
    self.var_af22f742bd257db6 = undefined;
    self.var_677dfac95a9a8a5f = undefined;
  }

  var_bc91c47077ce6461 = anglesToForward(self.angles) * 30000;
  var_1bec7f7a50506bdd = self.origin + (var_bc91c47077ce6461[0], var_bc91c47077ce6461[1], 750);
  namespace_28acf6540b1bc740::function_7fb408948b1225e0(var_1bec7f7a50506bdd, 0, undefined, 1, undefined, 0, 800, 100);
  thread vehicle::godoff();
  waitframe();

  if(isDefined(self.crate)) {
    self.crate freescriptable();
  }

  self notify(#"choppersupport_gone");
  self.dontspawnhusk = 1;

  if(self.Ramp) {
    self.Ramp delete();
  }

  level thread vehicle::death(self);
}

function function_80560cff98222b02(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"heli_escaped");
  self waittill(#"death", attacker, meansofdeath);

  iprintlnbold("<dev string:x15b>");

  activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("directhit");
  var_a6c472c7f8fa4121 = namespace_28acf6540b1bc740::function_ef3d6f49b43160f6(self.origin);

  if(isDefined(self.crate)) {
    var_9a77cc5a4611d58 = self.crate.origin;
    v_angles = self.crate.angles;
    self.crate freescriptable();
  } else {
    var_9a77cc5a4611d58 = self.origin + (0, 0, -30);
    v_angles = self.angles;

    if(!isDefined(v_angles)) {
      v_angles = (0, 0, 0);
    }
  }

  iprintlnbold("<dev string:x179>");

  if(!isDefined(attacker)) {
    if(isDefined(activityinstance.playerparticipants) && activityinstance.playerparticipants.size > 0) {
      attacker = activityinstance.playerparticipants[0];
    } else {
      attacker = level.players[0];
    }
  }

  data = spawnStruct();
  data.streakname = "precision_airstrike";
  data.supportsreroll = 0;
  namespace_9085ae059032a84f::updateprogress(1, activityinstance);
  self waittill(#"explode");
  namespace_20068dc888f24d36::function_e7b18ae1138556ae(activityinstance, "activity_vtol_takedown");

  if(self.Ramp) {
    self.Ramp delete();
  }

  waitframe();

  if(activity_instance_common::getactivitytype(activityinstance) == "REV_OB_HELI_TAKEDOWN") {
    activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolsuccess", undefined, undefined, undefined, undefined, &function_b1e030f72cee040e);
    activity_instance_common::endactivity(activityinstance, 1);
  }
}

function function_b1e030f72cee040e(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcavtolsuccess_kagan" || var_73f4f05f29c6770a == "wcavtolsuccess_razor") {
    return ["activitiesvtolclapback", "activitiesvtollastword"];
  }
}

function function_acc404a695902264() {
  self endon(#"activity_ended");
  struct_array = utility::getStructArray("s_veh_" + self.varianttag, "targetname");

  if(struct_array.size > 0) {
    if(struct_array.size > 1) {
      var_6b00940759c5fb05 = int(min(struct_array.size, 1));
      var_ba84e478a8db9213 = int(min(struct_array.size, 3));

      if(var_ba84e478a8db9213 > var_6b00940759c5fb05) {
        var_a3ac6fb908f611b0 = randomintrange(var_6b00940759c5fb05, var_ba84e478a8db9213);
      } else {
        var_a3ac6fb908f611b0 = var_6b00940759c5fb05;
      }

      var_49b1d4c03abc1262 = arrayrandomize(struct_array);
      var_5e04ae23afbe9c4f = utility::array_slice(var_49b1d4c03abc1262, 0, var_a3ac6fb908f611b0);
    } else {
      var_5e04ae23afbe9c4f = struct_array;
    }

    namespace_20068dc888f24d36::function_4ad66bfa02812252("veh_sat_medium_truck_ob", var_5e04ae23afbe9c4f, 3000);
  }
}

function function_9d85e36cee9bd6bd(data) {
  var_5888bde8eef47085 = 125;
  var_33b5b37d59099f58 = var_5888bde8eef47085 * 0.5;
  var_c7beb966f4f78b7f = var_5888bde8eef47085 * var_5888bde8eef47085;
  tagoffset = anglestoright(self.angles) * var_33b5b37d59099f58;
  var_f7620ec70e55c31e = self gettagorigin("tag_engine_ri_rotate_animate") + tagoffset;
  var_f76218c70e55d91c = self gettagorigin("tag_engine_le_rotate_animate") - tagoffset;

  var_4a177ab31c96cdef = getdvarint(@ "hash_c9c5ab8ba6684356", 0) == 1;

  var_9a7859ec3774529a = getdvarfloat(@ "hash_249bdfb019027017", 2);

  if(distancesquared(data.point, var_f7620ec70e55c31e) < var_c7beb966f4f78b7f) {
    if(var_4a177ab31c96cdef) {
      sphere(var_f7620ec70e55c31e, var_5888bde8eef47085, (1, 1, 1), 1, 300);
      iprintlnbold("<dev string:x198>");
    }

    data.damage *= var_9a7859ec3774529a;
    return;
  }

  if(distancesquared(data.point, var_f76218c70e55d91c) < var_c7beb966f4f78b7f) {
    if(var_4a177ab31c96cdef) {
      sphere(var_f76218c70e55d91c, var_5888bde8eef47085, (1, 1, 1), 1, 300);
      iprintlnbold("<dev string:x19f>");
    }

    data.damage *= var_9a7859ec3774529a;
  }
}

function function_be2e13be460159ba(data) {
  function_9d85e36cee9bd6bd(data);
  damage_utility::function_723dcec170ec23be(data.attacker);
  return true;
}

function function_95a0f194fa02e69c(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget) || !isDefined(missiletarget.var_66985f8f48b0cef7)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);
    current_time = gettime();

    if(curdist < 4000 && missiletarget.flaresreservecount > 0 && current_time - missiletarget.var_66985f8f48b0cef7 > 20000) {
      missiletarget.var_66985f8f48b0cef7 = current_time;
      missiletarget.flaresreservecount--;
      missiletarget thread function_6723a9bc88dc2035(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function function_6723a9bc88dc2035(fxtagoverride) {
  self endon(#"death");
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
  wait 2.5;
  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
  wait 2.5;
  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function function_35df7482fb3f81() {
  self endon(#"death");
  wait 10;
  self.var_3336f45888f9c216 = 1;
  self.var_66985f8f48b0cef7 = -20000;
}

function function_f38fa020c9a104ae() {}

function function_668d79b5bd8dca20() {
  return isDefined(self.var_2a47db6ce749f4a9) ? self.var_2a47db6ce749f4a9.origin : undefined;
}

function function_5ef0d9a6be31142e(activityinstance) {
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  activityinstance endon(#"heli_escaped");
  self endon(#"death");
  var_120aa7d8a42087f6 = self.health * 0.3;
  var_bbc2f9e64b280be8 = self.health * 0.6;
  var_e27b40fc7b9fa533 = self.health * 0.3;
  var_9d54813ab10bf96a = 0;
  var_280d2ed48e35b13c = 0;
  var_f254106b536f51c7 = 0;

  if(!isDefined(activityinstance.var_fda2b8f23081ab7e)) {
    activityinstance.var_fda2b8f23081ab7e = [];
  }

  while(true) {
    self waittill(#"damage", amount, attacker);
    activityinstance notify(#"combat");
    current_time = gettime();

    if(arraycontains(level.players, attacker)) {
      activityinstance notify(#"hash_bb9dcf4235959acb", attacker);

      if(!activityinstance function_951559308f6feaf6()) {
        if(!arraycontains(activityinstance.playerparticipants, attacker)) {
          if(!arraycontains(activityinstance.var_fda2b8f23081ab7e, attacker)) {
            activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolbrief", [attacker]);
            activityinstance.var_fda2b8f23081ab7e[activityinstance.var_fda2b8f23081ab7e.size] = attacker;
          } else {
            activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolfight", [attacker]);
          }

          activity_participation::function_bc67362dace4370c(activityinstance, attacker, "PlayerJoinedDamage");
        }

        assert(self == activityinstance.var_2a47db6ce749f4a9);
        var_208f606caafb4ad1 = attacker squad_utility::getsquadmembers();
        var_62194e33f1e2cad9 = -100000;

        foreach(var_f8492c50ad17a298 in var_208f606caafb4ad1) {
          if(var_f8492c50ad17a298.var_22e4698c606f56f3 > var_62194e33f1e2cad9) {
            var_62194e33f1e2cad9 = var_f8492c50ad17a298.var_22e4698c606f56f3;
          }
        }

        if(current_time - var_62194e33f1e2cad9 > utility::function_4b74c15943231980(120)) {
          attacker calloutmarkerping::function_5d7b7302e94b97c2(self.objidnum, self.origin);
          attacker.var_22e4698c606f56f3 = current_time;
        }
      }
    }

    if(!var_280d2ed48e35b13c && self.health < var_bbc2f9e64b280be8 && !activityinstance.var_f642f2383c933550) {
      activityinstance namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtollow");
      activityinstance.var_f642f2383c933550 = 1;
    }

    if(!var_f254106b536f51c7 && self.health <= var_e27b40fc7b9fa533) {
      activityinstance notify(#"takeoff_at_once");
      var_f254106b536f51c7 = 1;
    }
  }
}

function function_f53fcc31f8f76f72(var_e555084b18a3253a) {
  var_7a9514a516d8f9ef = ["c_sat_ava_opforce_grunt_guild_body_1", "c_sat_ava_opforce_grunt_guild_body_1"];
  var_e882642c5a8f5ac9 = ["iw9_mp_heli_palfa_seat_0_idle", "iw9_heli_palfa_seat_1_idle"];
  var_e95121c0e4dc8c10 = ["tag_seat_0", "tag_seat_1"];
  self.pilots = [];
  var_e555084b18a3253a = isDefined(var_e555084b18a3253a) ? min(var_e555084b18a3253a, var_e95121c0e4dc8c10.size) : var_e95121c0e4dc8c10.size;
  var_60028551cd6c9b70 = 0;

  foreach(i, var_40d811ae13304e9a in var_7a9514a516d8f9ef) {
    if(var_60028551cd6c9b70 >= var_e555084b18a3253a) {
      break;
    }

    var_90d8386c4be2a54c = exfil::function_1ed3863eb7edf534(i, var_e95121c0e4dc8c10[i], var_e882642c5a8f5ac9[i], var_40d811ae13304e9a, "c_sat_ava_opforce_grunt_guild_head_1");

    if(isDefined(var_90d8386c4be2a54c)) {
      self.pilots[self.pilots.size] = var_90d8386c4be2a54c;
      var_60028551cd6c9b70++;
    }
  }
}

function function_76fe109b4453884a(activityinstance) {
  utility::waittill_any_ents(self, "death", activityinstance, "heli_escaped", activityinstance, "activity_ended", activityinstance, "instance_destroyed");

  foreach(pilot in self.pilots) {
    if(isent(pilot)) {
      if(pilot.head) {
        pilot.head delete();
      }

      pilot delete();
    }
  }
}

function function_a14483b98fdc7e3() {}

function function_2c052c6824ef56b0(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(undefined, 0, 1);

  foreach(player in player_list) {
    if(isPlayer(player)) {
      if(var_99e714060e093089 == "PlayerJoinedProximity") {
        self notify(#"player_proximity", player);
        continue;
      }

      if(var_99e714060e093089 == "PlayerJoinedDamage") {
        self notify(#"hash_bb9dcf4235959acb", player);
      }
    }
  }
}

function function_fd5f1e5e3a926fa0(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
}

function function_3759e05d0f006901(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(!isDefined(self.var_fda2b8f23081ab7e)) {
    self.var_fda2b8f23081ab7e = [];
  }

  foreach(player in player_list) {
    if(!arraycontains(self.var_fda2b8f23081ab7e, player)) {
      namespace_20068dc888f24d36::function_894ac80e038636c5("wcavtolbrief", [player]);
      self.var_fda2b8f23081ab7e[self.var_fda2b8f23081ab7e.size] = player;
    }
  }
}

function function_d8f71a79967aa396() {
  self endon(#"activity_ended");

  if(isDefined(self.varianttag)) {
    var_edd0cb6e9ee724e9 = "heli_takedown_cover_" + self.varianttag;
    self.var_da9112fb5199f4a2 = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_edd0cb6e9ee724e9);
  }
}

function private function_951559308f6feaf6() {
  return self.type == "REV_OB_SUPPLY_CHAIN";
}

function private function_809b5ea6d595f54c() {
  var_c2e1e07fa4abfd = self gettagorigin("tag_ramp_lower_animate");
  var_188150528118979a = self gettagangles("tag_ramp_lower_animate");
  Ramp = spawn("script_model", var_c2e1e07fa4abfd);
  Ramp.angles = var_188150528118979a;
  Ramp setModel(%"veh_sat_mil_air_vtol_buzzard_ramp_lower");
  Ramp linkTo(self, "tag_ramp_lower_animate");
  Ramp.parent = self;
  Ramp thread damage::monitordamage(self.maxhealth, "none", &namespace_cf9a4f547edbca10::function_16e6097399a5dc2c, &namespace_cf9a4f547edbca10::function_16e6097399a5dc2c, 1);
  return Ramp;
}

function function_15d39375b20ff24a(var_636d2bfbffbd07e1, ground_pos) {
  level endon(#"game_ended");
  self endon(#"activity_ended");

  while(true) {
    sphere(var_636d2bfbffbd07e1, 120, (1, 1, 1), 0);
    sphere(ground_pos, 20, (1, 0, 0), 0);
    waitframe();
  }
}

function function_e7691700dab27162() {
  self endon(#"death");
  var_5de21a10a873b53b = 0;
  var_5f9f663db6f0dea8 = 0;
  var_9f60eaf7ca90150b = 0;

  while(true) {
    if(getdvarint(@ "hash_9eb98fc4a75a6dd1", -1) >= 0 || getdvarint(@ "hash_e03afb921342d89e", -1) >= 0 || getdvarint(@ "hash_4071d301502f7a1d", -1) >= 0) {
      r = getdvarint(@ "hash_9eb98fc4a75a6dd1", -1);
      s = getdvarint(@ "hash_e03afb921342d89e", -1);
      a = getdvarint(@ "hash_4071d301502f7a1d", -1);
      var_5de21a10a873b53b = r >= 0 ? r : var_5de21a10a873b53b;
      var_5f9f663db6f0dea8 = s >= 0 ? s : var_5f9f663db6f0dea8;
      var_9f60eaf7ca90150b = a >= 0 ? a : var_9f60eaf7ca90150b;
      self sethoverparams(var_5de21a10a873b53b, var_5f9f663db6f0dea8, var_9f60eaf7ca90150b);
      setDvar(@ "hash_9eb98fc4a75a6dd1", -1);
      setDvar(@ "hash_e03afb921342d89e", -1);
      setDvar(@ "hash_4071d301502f7a1d", -1);
    }

    wait 0.2;
  }
}

# /