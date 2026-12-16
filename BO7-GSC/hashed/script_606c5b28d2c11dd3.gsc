/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_606c5b28d2c11dd3.gsc
**********************************************/

#using script_10f6fed49001c470;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_208a12cbcccbfa63;
#using scripts\mp\interaction.gsc;
#using script_294e8d1ebcb1de03;
#using script_31daebb3d39a2b9;
#using script_48a5b607db42e429;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_tracking;
#using scripts\mp\final_killcam;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_66d2304510c46347;

function private autoexec __init__system__() {
  system::register(#"hash_660b8b25ad0b3389", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("WZ_CONTRACT_IRONCLAD_TRUCK_PHASE", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TRUCK_PHASE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TRUCK_PHASE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TRUCK_PHASE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("WZ_CONTRACT_IRONCLAD_TRUCK_PHASE", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_3ec6415954bbb346", "ELITE_JAILBREAK_VARIANT");
  function_e561987fac5310a8();
  init_dev_gui();
  level.elite_ironclad.var_dc2d8c66e9fbafd7 = getdvarint(@ "hash_c2fddb1d24e09833", 1);
  level.elite_ironclad.var_e93bbac657881858 = getdvarfloat(@ "hash_e748bf5c79002880", 600);
  level.elite_ironclad.var_88c711f4240b7059 = getdvarfloat(@ "hash_503f460804a16921", 200);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance.analytics = {};

  level.elite_ironclad.var_d0a537b6b1bae3cf = activity_instance;

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.analytics.start_time = gettime();
  activity_instance function_3124d02baf827eb6();
}

function activity_ended() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance function_7092dcd78054e094();
  activity_instance.analytics.ended_time = gettime();
  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(activity_instance);

  if(activity_succeeded) {
    level.elite_ironclad.endingdetonated = 1;
    return;
  }

  if(activity_instance.var_fb30b66e38f251b7) {
    level.elite_ironclad.var_1f3bb3cf02895b4e = activity_instance.var_5bfc66666c61d99f;
    function_752b0a26ef315196(activity_instance.var_5bfc66666c61d99f[1]);
  }
}

function private function_752b0a26ef315196(var_b7975095f75d7509) {
  level.elite_ironclad.var_706955d5a439edfa = 1;
  level.shownonspectatingwinnersplash = 1;

  if(getdvarint(@ "hash_3ed094168951c6b0", 0)) {
    level.br_ending_delay = 8.5;
    setomnvar("ui_br_use_bink_for_post_game_results", 1);
  } else {
    level.br_ending_delay = 11;
    setomnvar("ui_br_use_bink_for_post_game_results", 0);
  }

  setomnvar("ui_br_elite_ironclad_show_endgame_splash_to_losers", 1);
  level thread gamelogic_mp::endgame(var_b7975095f75d7509, game["end_reason"]["nuke_end"], undefined, 0, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance function_7092dcd78054e094();
  a = activity_instance.analytics;
  var_ca2dfeed96b309ab = level.elite_ironclad.truck.origin;
  dlog_recordevent("dlog_event_br_elite_ironclad_truck", ["start_time", a.start_time ?? 0, "isotope_inserted_time", a.isotope_inserted_time ?? 0, "isotope_inserted_player", a.isotope_inserted_player ?? 0, "escort_finished_time", a.escort_finished_time ?? 0, "missile_armed_time", a.missile_armed_time ?? 0, "sabotage_player_1", a.var_d8d0f37b60b3dae7[0] ?? 0, "sabotage_player_2", a.var_d8d0f37b60b3dae7[1] ?? 0, "ended_time", a.ended_time ?? 0, "ended_reason", a.ended_reason ?? "unknown", "truck_x_initial", a.var_1e86a2bc8b0290a7[0] ?? 0, "truck_y_initial", a.var_1e86a2bc8b0290a7[1] ?? 0, "truck_z_initial", a.var_1e86a2bc8b0290a7[2] ?? 0, "truck_x_final", var_ca2dfeed96b309ab[0] ?? 0, "truck_y_final", var_ca2dfeed96b309ab[1] ?? 0, "truck_z_final", var_ca2dfeed96b309ab[2] ?? 0]);
}

function private function_7092dcd78054e094() {
  activity_instance = self;
  function_5ae9f710d1eb5526();
  function_a854cc6f5d5224d1();

  if(level.elite_ironclad.truck) {
    level.elite_ironclad.truck elite_ironclad_truck::function_d96ad411c7647a7d();
  }

  activity_instance game_utility::questcircle_delete();
}

function private function_e561987fac5310a8() {
  level._effect["vfx_cq_scud_isotope_insertion"] = loadfxasset("vfx_saw_gameplay_scud_launcher_isotope_insertion");
  level._effect["vfx_cq_scud_launcher_fail"] = loadfxasset("vfx_saw_gameplay_cq_scud_launcher_fail_aftermath");
}

function private function_3124d02baf827eb6() {
  activity_instance = self;
  var_f09be2a980a6f423 = activity_instance.var_332f929de1894b2b.var_cd559e8dec966d18 ?? "elite_ironclad_truck";
  var_44febbeb0102da2c = activity_instance.var_332f929de1894b2b.var_ead42b00abc2922b ?? 1000;
  level.elite_ironclad.var_449fbce3a1386b34.state = 9;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  activity_instance game_utility::questcircle_create(var_f09be2a980a6f423, level.elite_ironclad.truck.origin, var_44febbeb0102da2c);
  activity_instance game_utility::questcircle_showtoall();
  activity_instance function_f3b3230525b790e0();
}

function private function_f3b3230525b790e0() {
  activity_instance = self;
  activity_instance namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_scud_arm");

  if(activity_instance.var_332f929de1894b2b.var_8a8b1c9a6ef08ccb) {
    hud_util::showsplashtoteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_8a8b1c9a6ef08ccb, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  if(getdvarint(@ "hash_7f616782009d1ded", 1) == 1) {
    activity_instance function_d169b4b2c7b5bb6f(function_9711f99f0eee7ef8(activity_instance.team, 0));
    return;
  }

  activity_instance function_9423d0e55acbecbd(function_9711f99f0eee7ef8(activity_instance.team, 0));
}

function private function_9423d0e55acbecbd(var_987b997a8663695b) {
  truck = level.elite_ironclad.truck;
  activity_instance = self;
  var_da5b5ecdf31f537e = activity_instance.var_332f929de1894b2b.var_1870f01053b604d3;
  var_a89bc83f15301e7 = var_da5b5ecdf31f537e.var_134d66b48760a417 ?? "tag_isotope";
  assert(isDefined(truck), "<dev string:x24>");
  assert(truck tagexists(var_a89bc83f15301e7), "<dev string:x6d>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_ea425a4d8a6949eb = {
    #activity_instance: activity_instance, #var_7da3449557fc7289: &function_238ec49363d014e7, #callback: &function_b4b1e1962eef29f4, #var_f3e424b1f19e337c: (0, -90, 0), #var_a89bc83f15301e7: var_a89bc83f15301e7, #angles: truck.angles + (0, -90, 0), #origin: truck gettagorigin(var_a89bc83f15301e7)
  };
  var_74a60e71df43b98 = function_9f162f3d9e0c63ed(var_ea425a4d8a6949eb, var_da5b5ecdf31f537e, var_987b997a8663695b);
  level.elite_ironclad.var_fccf0746e01fc5d1 = [var_74a60e71df43b98];
  function_ff00cbf5d28eb319(var_74a60e71df43b98, var_da5b5ecdf31f537e.var_b1b156133108a14f, activity_instance.team, 0);
}

function private function_d169b4b2c7b5bb6f(var_987b997a8663695b) {
  truck = level.elite_ironclad.truck;
  activity_instance = self;
  var_da5b5ecdf31f537e = activity_instance.var_332f929de1894b2b.var_1870f01053b604d3;
  var_a89bc83f15301e7 = "tag_missile_hatch_animate";
  assert(isDefined(truck), "<dev string:xf1>");
  assert(truck tagexists(var_a89bc83f15301e7), "<dev string:x140>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_ea425a4d8a6949eb = {
    #activity_instance: activity_instance, #var_7da3449557fc7289: &function_238ec49363d014e7, #callback: &function_84bb46bead62a27b, #var_f3e424b1f19e337c: (0, 0, 0), #var_6723ba7fdd3a97b0: (-15, 0, 0), #var_a89bc83f15301e7: var_a89bc83f15301e7, #angles: truck.angles + (0, 0, 0), #origin: truck gettagorigin(var_a89bc83f15301e7)
  };
  var_74a60e71df43b98 = function_9f162f3d9e0c63ed(var_ea425a4d8a6949eb, var_da5b5ecdf31f537e, var_987b997a8663695b);
  level.elite_ironclad.var_fccf0746e01fc5d1 = [var_74a60e71df43b98];
  function_ff00cbf5d28eb319(var_74a60e71df43b98, var_da5b5ecdf31f537e.var_b1b156133108a14f, activity_instance.team, 0);
}

function private function_238ec49363d014e7(interact, player) {
  if(player.team != level.elite_ironclad.var_d87e380efda88326) {
    return {
      #interactable: 0, #string: &"", #type: "HINT_NODISPLAY"};
  }

  var_4f37fc1b0c79ec2f = !player function_7f926062a103a6c0();

  if(level.elite_ironclad.var_a9c6204649207507) {
    var_4f37fc1b0c79ec2f = 0;
  }

  if(var_4f37fc1b0c79ec2f) {
    return {
      #interactable: 0, #string: &"BR_ELITE_IRONCLAD/IRONCLAD_ISOTOPE_REQUIRED", #type: "HINT_NOBUTTON"};
  }

  level.elite_ironclad.var_449fbce3a1386b34.state = 10;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  return {
    #string: &"BR_ELITE_IRONCLAD/IRONCLAD_INSERT_ISOTOPE", #type: "HINT_BUTTON"};
}

function private function_b4b1e1962eef29f4(player) {
  interact = self;
  activity_instance = interact.activity_instance;
  var_e566975e821b79f6 = player function_7f926062a103a6c0();
  var_9b3e71f56964da23 = 0;

  if(level.elite_ironclad.var_a9c6204649207507) {
    var_9b3e71f56964da23 = 1;
  }

  if(!var_e566975e821b79f6 && !var_9b3e71f56964da23) {
    return;
  }

  level.elite_ironclad.var_449fbce3a1386b34.state = 11;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();

  if(!var_9b3e71f56964da23) {
    player function_dcc22f07fa1c7f6a(var_e566975e821b79f6);
  }

  player thread isotope_core::function_a30381907703515c();
  activity_instance.analytics.isotope_inserted_time = gettime();
  activity_instance.analytics.isotope_inserted_player = player getplayerunoid();
  activity_instance.analytics.var_1e86a2bc8b0290a7 = level.elite_ironclad.truck.origin;
  playFXOnTag(utility::getfx("vfx_cq_scud_isotope_insertion"), level.elite_ironclad.truck, "tag_keypad");
  wait 2;
  function_40881c04723df34e(level.elite_ironclad.var_fccf0746e01fc5d1);
  level.elite_ironclad.var_fccf0746e01fc5d1 = undefined;
  level.elite_ironclad.truck setscriptablepartstate(#"keypad_material", #"ready");
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_payload_isotope_delivered", #scope: 1
  });
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_payload_enemy_isotope_delivered", #scope: 2
  });
  activity_instance function_d4b353bda298fa5c();
}

function private function_84bb46bead62a27b(player) {
  interact = self;
  activity_instance = interact.activity_instance;
  truck = level.elite_ironclad.truck;
  var_e566975e821b79f6 = player function_7f926062a103a6c0();
  var_9b3e71f56964da23 = 0;

  if(level.elite_ironclad.var_a9c6204649207507) {
    var_9b3e71f56964da23 = 1;
  }

  if(!var_e566975e821b79f6 && !var_9b3e71f56964da23) {
    return;
  }

  level.elite_ironclad.var_449fbce3a1386b34.state = 11;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();

  if(!var_9b3e71f56964da23) {
    player function_dcc22f07fa1c7f6a(var_e566975e821b79f6);
  }

  player thread isotope_core::function_a30381907703515c();
  activity_instance.analytics.isotope_inserted_time = gettime();
  activity_instance.analytics.isotope_inserted_player = player getplayerunoid();
  activity_instance.analytics.var_1e86a2bc8b0290a7 = level.elite_ironclad.truck.origin;
  truck thread elite_ironclad_truck::function_24717faf99601fae();
  truck playSound("evt_br_portable_nuke_device_open");
  wait 1;
  scriptable = spawnscriptable("brloot_killstreak_isotope_core", (-57, 1, 120), (90, 0, 0), truck);
  scriptable setscriptablepartstate("brloot_killstreak_isotope_core", "visible_outline_unusable");
  playFX(utility::getfx("vfx_cq_scud_isotope_insertion"), scriptable.origin, (0, 0, 1));
  function_40881c04723df34e(level.elite_ironclad.var_fccf0746e01fc5d1);
  level.elite_ironclad.var_fccf0746e01fc5d1 = undefined;
  level.elite_ironclad.truck setscriptablepartstate(#"keypad_material", #"ready");
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_payload_isotope_delivered", #scope: 1
  });
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: "elite_ironclad_payload_enemy_isotope_delivered", #scope: 2
  });
  wait 2;
  scriptable freescriptable();
  activity_instance function_d4b353bda298fa5c();
}

function private function_d4b353bda298fa5c() {
  activity_instance = self;
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(activity_instance);

  if(var_386bb960de9c1578.var_6680cb1a768b362a && getdvarint(@ "hash_8223aac299f08def", 1) == 1) {
    var_386bb960de9c1578.var_6680cb1a768b362a notify(#"hash_712bc7b5bc2fdeb7");
  }

  activity_instance.var_fb30b66e38f251b7 = activity_instance.var_332f929de1894b2b.var_3f09dc804fa2eff9 ?? 600000;
  level.elite_ironclad.var_449fbce3a1386b34.state = 11;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016();
  var_c4c75c26c8d585ee = utility::function_edc4cc03e9e60b3e(@ "hash_505a93f0eb14b949", 10000, activity_instance.var_332f929de1894b2b.var_6be671db9fb83e70) / 1000;
  activity_instance namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_scud_defend");

  if(activity_instance.var_332f929de1894b2b.var_542a08aac4b07c0d) {
    hud_util::showsplashtoteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_542a08aac4b07c0d, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  activity_instance function_eccd3fb2fad9eb83();
  activity_instance function_30a9abd926c91cdb(activity_instance.team);
  activity_instance function_99846750895b045e(activity_instance.team);
  activity_instance function_7892c5f3a9bac7ad();
  activity_instance function_77b0f57e589bb2c0();
  activity_instance function_709f40d6f5f083cd();
  level.elite_ironclad.truck setscriptablepartstate(#"capture_radius", #"show");
  level.elite_ironclad.truck setCanDamage(0);
  activity_instance function_3c081279290c0482(var_c4c75c26c8d585ee);
}

function private function_709f40d6f5f083cd() {
  if(!level.elite_ironclad.var_dc2d8c66e9fbafd7) {
    return;
  }

  foreach(interact in level.elite_ironclad.var_bd2ec8e8f888d6a2) {
    function_a658977639e11f16(interact, level.elite_ironclad.truck);
  }

  function_41d37c016b583ab0(level.elite_ironclad.truck.angles[1], level.elite_ironclad.truck);
  function_41d37c016b583ab0(level.elite_ironclad.truck.angles[1] + 180, level.elite_ironclad.truck);
  function_41d37c016b583ab0(level.elite_ironclad.truck.angles[1], level.elite_ironclad.truck, 400, 800);
}

function private function_179a95e96746de03() {
  if(getdvarint(@ "hash_4929d31d5362f179", -1) >= 0) {
    return level.elite_ironclad.var_e8e812daceba215f[getdvarint(@ "hash_4929d31d5362f179")];
  }

  truck = level.elite_ironclad.truck;
  contentoverride = trace::create_contents(0, 1, 0, 1, 1, 1, 1);

  for(i = 0; i < level.elite_ironclad.var_e8e812daceba215f.size; i++) {
    ent = level.elite_ironclad.var_e8e812daceba215f[i];
    trace = trace::ray_trace(ent gettagorigin("tag_flash"), level.elite_ironclad.var_8986f2401df91150 + (0, 0, 30), [truck], contentoverride);

    if(trace["fraction"] == 1) {
      return ent;
    }
  }

  return level.elite_ironclad.var_e8e812daceba215f[level.elite_ironclad.var_e8e812daceba215f.size - 1];
}

function private function_eccd3fb2fad9eb83() {
  var_1c56251400e18c21 = utility::function_edc4cc03e9e60b3e(@ "hash_995a1247331b534b", 1, self.var_332f929de1894b2b.var_1c56251400e18c21);

  if(!var_1c56251400e18c21) {
    return;
  }

  var_aa3b197b26662c21 = utility::function_48f723fdc612ec65(@ "hash_2fbd37e8c5b0d29b", 3, self.var_332f929de1894b2b.var_94a183eee0687360);

  if(var_aa3b197b26662c21 > 0) {
    wait var_aa3b197b26662c21;
  }

  activity_instance_common::function_9b387cb1af0d5b4b("ELITE_JAILBREAK_VARIANT", undefined, {
    #var_ff53b0d10938c04e: [self.team]
  });
}

function private function_30a9abd926c91cdb(var_d87e380efda88326) {
  truck = level.elite_ironclad.truck;
  activity_instance = self;
  var_85d7fce451f6a760 = activity_instance.var_332f929de1894b2b.var_514613d89a85e81;
  var_a89bc83f15301e7 = var_85d7fce451f6a760.var_134d66b48760a417 ?? "tag_door_front_left";
  assert(isDefined(truck), "<dev string:x1bb>");
  assert(utility::hastag(truck.model, var_a89bc83f15301e7), "<dev string:x202>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_f36ed0df5d04aa1b = utility::function_edc4cc03e9e60b3e(@ "hash_2cff37cd5d08e40c", 0, activity_instance.var_332f929de1894b2b.var_bd5b6d3017bc28b6.var_547c6f7863c07aee);
  truck.var_1cb645692f33f854 = gettime() + var_f36ed0df5d04aa1b;
  var_836e02b5a3131c17 = {
    #activity_instance: activity_instance, #var_7da3449557fc7289: &"BR_ELITE_IRONCLAD/LAUNCH_SMOKE", #callback: &function_4cfcc1fde63ced9e, #var_f3e424b1f19e337c: (0, 90, 0), #var_6723ba7fdd3a97b0: (0, 8, -2), #var_a89bc83f15301e7: var_a89bc83f15301e7, #angles: truck.angles + (0, 90, 0), #origin: truck gettagorigin(var_a89bc83f15301e7)
  };
  var_987b997a8663695b = function_9711f99f0eee7ef8(var_d87e380efda88326, 0);
  var_3ce9a8114bf6bdce = function_9f162f3d9e0c63ed(var_836e02b5a3131c17, var_85d7fce451f6a760, var_987b997a8663695b);
  var_3ce9a8114bf6bdce thread function_a02cf11e62d1a7cb();
  level.elite_ironclad.var_ec9a5b0a0fa346a7 = [var_3ce9a8114bf6bdce];

  if(var_85d7fce451f6a760.var_b1b156133108a14f) {
    function_ff00cbf5d28eb319(var_3ce9a8114bf6bdce, var_85d7fce451f6a760.var_b1b156133108a14f, activity_instance.team, 0);
  }

  var_3ce9a8114bf6bdce function_b6e03794bbf4e38e(truck elite_ironclad_truck::function_18603e0eb7d8bb55());
  elite_ironclad_truck::function_3d6089f52f827069(activity_instance.var_332f929de1894b2b.var_bd5b6d3017bc28b6.var_2b0d8b8e36dadf31 ?? "vfx_iw8_mp_equip_smoke_grenade_gren_ch");
}

function private function_4cfcc1fde63ced9e(player) {
  truck = level.elite_ironclad.truck;

  if(!truck || !truck elite_ironclad_truck::function_18603e0eb7d8bb55()) {
    return;
  }

  var_4210443b2e4d4390 = self;
  var_4ce4251ea5a77569 = var_4210443b2e4d4390.activity_instance.var_332f929de1894b2b.var_bd5b6d3017bc28b6;
  cooldown_time = utility::function_edc4cc03e9e60b3e(@ "hash_6a6475f5e8b18abf", 0, var_4ce4251ea5a77569.cooldowntime);
  duration_ms = utility::function_edc4cc03e9e60b3e(@ "hash_da82137b98adf010", 30000, var_4ce4251ea5a77569.duration);
  assert(cooldown_time >= duration_ms, "<dev string:x273>" + cooldown_time + "<dev string:x332>" + duration_ms);

  if(cooldown_time < duration_ms) {
    cooldown_time = duration_ms;
  }

  truck.var_1cb645692f33f854 = gettime() + cooldown_time;
  var_4210443b2e4d4390 function_b6e03794bbf4e38e(0);
  truck thread elite_ironclad_truck::function_2b0962ff066f1ca4(var_4ce4251ea5a77569, duration_ms, player);
}

function private function_a02cf11e62d1a7cb() {
  level endon(#"game_ended");
  self endon(#"death");
  truck = level.elite_ironclad.truck;
  var_4210443b2e4d4390 = self;
  var_399785093a315f09 = 0;

  while(isDefined(self)) {
    var_ec248cf79437ccaf = truck elite_ironclad_truck::function_18603e0eb7d8bb55();

    if(var_ec248cf79437ccaf != var_399785093a315f09) {
      var_399785093a315f09 = var_ec248cf79437ccaf;
      var_4210443b2e4d4390 function_b6e03794bbf4e38e(var_ec248cf79437ccaf);
    }

    wait 0.1;
  }
}

function private function_b6e03794bbf4e38e(var_ec248cf79437ccaf) {
  var_4210443b2e4d4390 = self;
  var_4210443b2e4d4390 function_3c3f6cea61874f43(var_ec248cf79437ccaf, var_4210443b2e4d4390.activity_instance.team);
  var_4210443b2e4d4390 disableplayeruseforallplayers();

  if(var_ec248cf79437ccaf) {
    var_4210443b2e4d4390 function_6ed8ca78245957da(function_9711f99f0eee7ef8(var_4210443b2e4d4390.activity_instance.team, 0));
  }
}

function private function_99846750895b045e(var_d87e380efda88326) {
  truck = level.elite_ironclad.truck;
  activity_instance = self;
  level.elite_ironclad.var_bd2ec8e8f888d6a2 = [];
  assert(isDefined(truck), "<dev string:x344>");
  callback = &function_39d4eed12332f770;
  var_836e02b5a3131c17 = {
    #var_7da3449557fc7289: &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_SCUD_DISARM_HINT", #activity_instance: activity_instance, #callback: callback
  };
  var_1f2177f7df874910 = activity_instance.var_332f929de1894b2b.var_e84107a41dbd40e8;
  var_a89bc83f15301e7 = var_1f2177f7df874910.var_134d66b48760a417 ?? "tag_sabotage02";
  assert(utility::hastag(truck.model, var_a89bc83f15301e7), "<dev string:x385>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_836e02b5a3131c17.origin = truck gettagorigin(var_a89bc83f15301e7);
  var_836e02b5a3131c17.angles = truck.angles + (0, -90, 0);
  var_836e02b5a3131c17.var_a89bc83f15301e7 = var_a89bc83f15301e7;
  var_836e02b5a3131c17.var_6723ba7fdd3a97b0 = (0, 10, 0);
  var_836e02b5a3131c17.var_f3e424b1f19e337c = (0, -90, 0);
  var_987b997a8663695b = function_9711f99f0eee7ef8(var_d87e380efda88326, 1);
  interact = function_9f162f3d9e0c63ed(var_836e02b5a3131c17, var_1f2177f7df874910, var_987b997a8663695b);
  level.elite_ironclad.var_bd2ec8e8f888d6a2[level.elite_ironclad.var_bd2ec8e8f888d6a2.size] = interact;
  function_ff00cbf5d28eb319(interact, var_1f2177f7df874910.var_b1b156133108a14f, activity_instance.team, 1);
  var_e225f5d8821f38d7 = activity_instance.var_332f929de1894b2b.var_e8410aa41dbd4781;
  var_a89bc83f15301e7 = var_e225f5d8821f38d7.var_134d66b48760a417 ?? "tag_sabotage01";
  assert(utility::hastag(truck.model, var_a89bc83f15301e7), "<dev string:x385>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_836e02b5a3131c17.origin = truck gettagorigin(var_a89bc83f15301e7);
  var_836e02b5a3131c17.angles = truck.angles + (0, 90, 0);
  var_836e02b5a3131c17.var_a89bc83f15301e7 = var_a89bc83f15301e7;
  var_836e02b5a3131c17.var_6723ba7fdd3a97b0 = (0, -10, 0);
  var_836e02b5a3131c17.var_f3e424b1f19e337c = (0, 90, 0);
  interact = function_9f162f3d9e0c63ed(var_836e02b5a3131c17, var_e225f5d8821f38d7, var_987b997a8663695b);
  level.elite_ironclad.var_bd2ec8e8f888d6a2[level.elite_ironclad.var_bd2ec8e8f888d6a2.size] = interact;
  function_ff00cbf5d28eb319(interact, var_e225f5d8821f38d7.var_b1b156133108a14f, activity_instance.team, 1);
}

function private function_41d37c016b583ab0(yaw, truck, var_f58774f820380bdc, overrideheight) {
  if(!level.elite_ironclad.var_dc2d8c66e9fbafd7) {
    return;
  }

  org = truck.origin + (0, 0, 30);
  radius = var_f58774f820380bdc ?? level.elite_ironclad.var_e93bbac657881858;
  height = overrideheight ?? level.elite_ironclad.var_88c711f4240b7059;
  angle = yaw;
  offset = (radius * cos(angle), radius * sin(angle), 0);
  var_5851edffe5815f9d = org + offset + (0, 0, height);
  dir = org - var_5851edffe5815f9d;
  var_8afbafff4e2b5e77 = vectortoangles(dir);
  function_db64258bc8fbeeaf(var_5851edffe5815f9d, var_8afbafff4e2b5e77, truck);
}

function private function_a658977639e11f16(interact, truck) {
  if(!level.elite_ironclad.var_dc2d8c66e9fbafd7) {
    return;
  }

  var_66a229452ac8bc52 = interact.origin;
  radius = level.elite_ironclad.var_e93bbac657881858;
  height = level.elite_ironclad.var_88c711f4240b7059;
  angle = interact.angles[1];
  offset = (radius * cos(angle), radius * sin(angle), 0);
  var_5851edffe5815f9d = var_66a229452ac8bc52 + offset + (0, 0, height);
  dir = var_66a229452ac8bc52 - var_5851edffe5815f9d;
  var_8afbafff4e2b5e77 = vectortoangles(dir);
  function_db64258bc8fbeeaf(var_5851edffe5815f9d, var_8afbafff4e2b5e77, truck);
}

function private function_db64258bc8fbeeaf(var_5851edffe5815f9d, var_8afbafff4e2b5e77, truck) {
  if(!level.elite_ironclad.var_dc2d8c66e9fbafd7) {
    return;
  }

  spawndata = {
    #angles: var_8afbafff4e2b5e77, #targetname: "veh_sat_mini_sentry", #vehicletype: "veh_mini_sentry_sat_wz", #origin: var_5851edffe5815f9d, #modelname: "tag_turret"};
  faildata = spawnStruct();
  killcament = vehicle_tracking::spawn_vehicle(spawndata, faildata);
  killcament hide(1);
  killcament.angles = var_8afbafff4e2b5e77;

  if(!isDefined(level.elite_ironclad.var_e8e812daceba215f)) {
    level.elite_ironclad.var_e8e812daceba215f = [];
  }

  level.elite_ironclad.var_e8e812daceba215f[level.elite_ironclad.var_e8e812daceba215f.size] = killcament;
  killcament linkTo(truck);
}

function private function_39d4eed12332f770(player) {
  truck = level.elite_ironclad.truck;
  assert(isDefined(truck), "<dev string:x3f3>");
  var_dbb3c535223bde2d = self;

  if(!isDefined(self.activity_instance.var_5bfc66666c61d99f)) {
    self.activity_instance.var_5bfc66666c61d99f = [];
  }

  self.activity_instance.var_5bfc66666c61d99f[self.activity_instance.var_5bfc66666c61d99f.size] = player.team;

  if(!isDefined(self.activity_instance.analytics.var_d8d0f37b60b3dae7)) {
    self.activity_instance.analytics.var_d8d0f37b60b3dae7 = [];
  }

  self.activity_instance.analytics.var_d8d0f37b60b3dae7[self.activity_instance.analytics.var_d8d0f37b60b3dae7.size] = player getplayerunoid();
  var_f3e424b1f19e337c = var_dbb3c535223bde2d.var_f3e424b1f19e337c ?? (0, 0, 0);
  var_6723ba7fdd3a97b0 = var_dbb3c535223bde2d.var_6723ba7fdd3a97b0 ?? (0, 0, 0);
  var_1569e115afc2d92c = vectorNormalize(var_6723ba7fdd3a97b0);
  var_a9fabced987bb0ad = truck gettagorigin(var_dbb3c535223bde2d.var_70602b6b031f6266) + var_1569e115afc2d92c * 4;
  var_5c528c8666ab6e6d = var_1569e115afc2d92c * 4;
  var_9117aa4392fbbe95 = var_f3e424b1f19e337c + (0, 90, 0);
  bomb = spawn("script_model", var_a9fabced987bb0ad);
  bomb setModel("offhand_wm_c4_br_safe");
  bomb.angles = truck.angles + var_9117aa4392fbbe95;
  bomb linkTo(truck, var_dbb3c535223bde2d.var_70602b6b031f6266, var_5c528c8666ab6e6d, var_9117aa4392fbbe95);

  if(!isDefined(level.elite_ironclad.var_dd60bea50115143c)) {
    level.elite_ironclad.var_dd60bea50115143c = [];
  }

  level.elite_ironclad.var_dd60bea50115143c[level.elite_ironclad.var_dd60bea50115143c.size] = bomb;
  var_3d5b45f716852725 = self.activity_instance function_4679864001e48dbf();

  if(var_3d5b45f716852725) {
    hud_util::showsplashtoteam(self.activity_instance.team, var_3d5b45f716852725, undefined, player, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  level.elite_ironclad.var_bd2ec8e8f888d6a2 = arrayremove(level.elite_ironclad.var_bd2ec8e8f888d6a2, self);
  function_40881c04723df34e([self]);

  if(!level.elite_ironclad.var_bd2ec8e8f888d6a2 || level.elite_ironclad.var_bd2ec8e8f888d6a2.size == 0) {
    level.elite_ironclad.var_bd2ec8e8f888d6a2 = undefined;
    self.activity_instance function_a854cc6f5d5224d1();
    self.activity_instance.var_7c49fe798bf1b9c2 = player getentitynumber();
    function_40881c04723df34e(level.elite_ironclad.var_ec9a5b0a0fa346a7);
    level.elite_ironclad.var_ec9a5b0a0fa346a7 = undefined;
    self.activity_instance function_9c82804953b9326f(player);
    playFXOnTag(utility::getfx("vfx_cq_scud_launcher_fail"), level.elite_ironclad.truck, "tag_sabotage01_vfx");
    playFXOnTag(utility::getfx("vfx_cq_scud_launcher_fail"), level.elite_ironclad.truck, "tag_sabotage02_vfx");

    if(self.activity_instance.analytics) {
      self.activity_instance.analytics.ended_reason = "sabotage";
    }
  }
}

function private function_4679864001e48dbf() {
  var_5174ac76a44dc2ab = self.var_332f929de1894b2b.var_1031868a166f4d60;

  if(!var_5174ac76a44dc2ab) {
    return;
  }

  var_bc044c79d797627f = level.elite_ironclad.var_dd60bea50115143c.size ?? 0;
  return var_5174ac76a44dc2ab + "_" + var_bc044c79d797627f;
}

function private function_9c82804953b9326f(player) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");

  foreach(bomb in level.elite_ironclad.var_dd60bea50115143c) {
    bomb thread function_49682768a4469560(activity_instance);
  }

  while(level.elite_ironclad.var_dd60bea50115143c && level.elite_ironclad.var_dd60bea50115143c.size > 0) {
    waitframe();
  }

  if(level.elite_ironclad.var_dc2d8c66e9fbafd7 && level.elite_ironclad.var_8986f2401df91150 && level.elite_ironclad.var_e8e812daceba215f && level.elite_ironclad.var_e8e812daceba215f.size > 0) {
    killcament = function_179a95e96746de03();
    player.deathtime = gettime();
    level.elite_ironclad.truck.deathtime = gettime();
    final_killcam::recordfinalkillcam(5, player, player, player getentitynumber(), player, killcament getentitynumber(), 0, 0, player getcurrentprimaryweapon(), 0, "MOD_EXPLOSIVE", 1);
    setomnvar("ui_br_elite_ironclad_destroy_cam", 1);
  } else {
    setomnvar("ui_br_elite_ironclad_destroy_cam", 0);
  }

  level notify(#"hash_e2c7de5c40160453");

  if(activity_instance.var_332f929de1894b2b.var_60aeb86cfc1ebd93) {
    var_1f3bb3cf02895b4e = activity_instance.var_5bfc66666c61d99f;
    namespace_8aff24d5f9f2964::function_86e69830b4062c31({
      #team: var_1f3bb3cf02895b4e[0], #var_22392512aa68e918: activity_instance.var_332f929de1894b2b.var_60aeb86cfc1ebd93, #scope: 3
    });

    if(var_1f3bb3cf02895b4e[0] != var_1f3bb3cf02895b4e[1]) {
      namespace_8aff24d5f9f2964::function_86e69830b4062c31({
        #team: var_1f3bb3cf02895b4e[1], #var_22392512aa68e918: activity_instance.var_332f929de1894b2b.var_60aeb86cfc1ebd93, #scope: 3
      });
    }
  }

  if(activity_instance.var_332f929de1894b2b.var_59a56f208ee4daa5) {
    namespace_8aff24d5f9f2964::function_86e69830b4062c31({
      #var_22392512aa68e918: activity_instance.var_332f929de1894b2b.var_59a56f208ee4daa5, #scope: 2
    });
  }

  client_id = activity_instance.var_7c49fe798bf1b9c2;

  if(activity_instance.var_332f929de1894b2b.var_9365f40ba5fb23e) {
    hud_util::showsplashtoteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_9365f40ba5fb23e, client_id, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  if(activity_instance.var_332f929de1894b2b.var_993320debf4209b1) {
    hud_util::showsplashtoallexceptteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_993320debf4209b1, client_id, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  level.elite_ironclad.truck elite_ironclad_truck::function_8c4af3992f36d9a4();
  level.elite_ironclad.truck vehicle_turnengineoff();
  wait getdvarfloat(@ "hash_ac08a1af3a5a2de7", 2);
  activity_instance_common::endactivity(activity_instance, 0);
}

function private function_49682768a4469560(activity_instance) {
  level endon(#"game_ended");
  self endon(#"death");
  self setscriptablepartstate("effects", "plant");
  fuse_time = activity_instance.var_332f929de1894b2b.var_482e9b0841b4ead2 ?? 10000;
  thread function_4c57309378fe1983(fuse_time);
  wait fuse_time / 1000;
  self setscriptablepartstate("effects", "explodeWall");
  level.elite_ironclad.truck utility::playsoundontag("evt_elite_ironclad_scud_explosion", "tag_sabotage01_vfx");
  wait 0.2;
  level.elite_ironclad.var_8986f2401df91150 = self.origin;
  level.elite_ironclad.var_dd60bea50115143c = arrayremove(level.elite_ironclad.var_dd60bea50115143c, self);
  self delete();
}

function private function_4c57309378fe1983(var_935cae850bbf2464) {
  level endon(#"game_ended");
  self endon(#"death");
  bomb = self;

  if(soundexists("breach_c4_plant_05")) {
    bomb playSound("breach_c4_plant_05");
  }

  ticktime = 0.5;
  starttime = gettime();
  endtime = starttime + var_935cae850bbf2464;
  now = starttime;

  while(now < endtime) {
    now = gettime();
    var_f4f3f0356fef8102 = endtime - now;

    if(var_f4f3f0356fef8102 <= 1000 && soundexists("breach_warning_beep_05")) {
      bomb playSound("breach_warning_beep_05");
      ticktime = 0.05;
    } else if(var_f4f3f0356fef8102 <= 2000 && soundexists("breach_warning_beep_04")) {
      bomb playSound("breach_warning_beep_04");
      ticktime = 0.25;
    } else if(var_f4f3f0356fef8102 <= 3000 && soundexists("breach_warning_beep_03")) {
      bomb playSound("breach_warning_beep_03");
      ticktime = 0.5;
    } else if(var_f4f3f0356fef8102 <= 4000 && soundexists("breach_warning_beep_02")) {
      bomb playSound("breach_warning_beep_02");
    } else if(soundexists("breach_warning_beep_01")) {
      bomb playSound("breach_warning_beep_01");
    }

    wait ticktime;
  }
}

function private function_11da7715f213e225(var_c4c75c26c8d585ee) {
  waypoints = [];

  if(getdvarint(@ "hash_139cba7ab3acacf5", 0) == 1) {
    waypoints = function_d7e0979094ff2e8c();
  } else if(level.elite_ironclad.var_53863d27d68e9a31) {
    waypoints = elite_ironclad_truck::function_e081d140efbeb2b4(level.elite_ironclad.var_53863d27d68e9a31);
  } else {
    waypoints = elite_ironclad_truck::function_4e3cabfb53aa6261(self.origin);
  }

  var_ae5be1a2238765f3 = 0.5;
  path_accuracy = 0.5;
  total_dist = 0;
  point_i = 1;

  while(point_i < waypoints.size) {
    total_dist += distance(waypoints[point_i - 1], waypoints[point_i]);
    point_i += 1;
  }

  times = [];
  point_i = 1;

  while(point_i < waypoints.size) {
    times[times.size] = distance(waypoints[point_i - 1], waypoints[point_i]) / total_dist * var_c4c75c26c8d585ee;
    point_i += 1;
  }

  times[times.size] = level.framedurationseconds;
  tension = clamp(1 - var_ae5be1a2238765f3, 0.01, 1);
  alpha = clamp(path_accuracy, 0, 1);
  splineid = function_53253e8ea222ed60(waypoints, times, 0, tension, alpha, 0);
  return splineid;
}

function private function_7f57e798490578b0() {
  activity_instance = self;

  if(!isDefined(level.elite_ironclad.var_2b795fe07af24bc8)) {
    return 0;
  }

  if(getdvarint(@ "hash_438f0dd08b2bcfc3", 0) == 1) {
    return 0;
  }

  var_5f7dafe5c5cf302 = getdvarfloat(@ "hash_3c9f35ca8eca2ac2", 2);
  var_de6d6205aa146911 = getdvarfloat(@ "hash_a573aa65bfc1242b", 1);
  var_a74ee86280464df5 = getdvarint(@ "hash_d00f3c7508ffb21", 1);
  var_a6ba9993fcf11798 = level.elite_ironclad.var_2b795fe07af24bc8.size;
  var_5cbd6270fffb41fe = level.elite_ironclad.var_8e5a1f1880e15da2.size;

  if(level.elite_ironclad.var_9a8c3a80c80ddf18 === 1) {
    var_5cbd6270fffb41fe += 1;
  }

  if(var_a74ee86280464df5 && var_5cbd6270fffb41fe > 0) {
    return 0;
  }

  if(var_a6ba9993fcf11798 == 0 && var_de6d6205aa146911 > 0) {
    return var_de6d6205aa146911;
  }

  if(var_a6ba9993fcf11798 == 0) {
    return 0;
  }

  if(var_a6ba9993fcf11798 >= 1 && var_5f7dafe5c5cf302 > 0) {
    return var_5f7dafe5c5cf302;
  }

  if(var_a6ba9993fcf11798 == 1) {
    return activity_instance.var_332f929de1894b2b.var_e2d93827ae5af8b8.oneplayer;
  }

  if(var_a6ba9993fcf11798 == 2) {
    return activity_instance.var_332f929de1894b2b.var_e2d93827ae5af8b8.var_ed7a89e32b79c986;
  }

  if(var_a6ba9993fcf11798 == 3) {
    return activity_instance.var_332f929de1894b2b.var_e2d93827ae5af8b8.var_ac3cf687b34de4ec;
  }

  if(var_a6ba9993fcf11798 >= 4) {
    return activity_instance.var_332f929de1894b2b.var_e2d93827ae5af8b8.var_180d5139782e0018;
  }
}

function private function_6d71824eb19a4abc(spline_id, var_c4c75c26c8d585ee, var_1f64ce5306c6b814) {
  waypoints = [];
  current_time = 0;

  while(current_time <= var_c4c75c26c8d585ee) {
    waypoint = {
      #time: current_time, #angles: function_7062a9ae37ef4c8b(spline_id, current_time), #origin: function_2bf2352736fc6ac8(spline_id, current_time)
    };

    if(waypoints.size > 0) {
      waypoint.var_eb15fd34151cc90e = distance(waypoint.origin, waypoints[waypoints.size - 1].origin) + waypoints[waypoints.size - 1].var_eb15fd34151cc90e;
    } else {
      waypoint.var_eb15fd34151cc90e = 0;
    }

    waypoints[waypoints.size] = waypoint;
    current_time += var_1f64ce5306c6b814;
  }

  if(waypoints.size == 0 || waypoints[waypoints.size - 1].time < var_c4c75c26c8d585ee) {
    var_df7d112f4eeae71c = {
      #time: var_c4c75c26c8d585ee, #angles: function_7062a9ae37ef4c8b(spline_id, var_c4c75c26c8d585ee), #origin: function_2bf2352736fc6ac8(spline_id, var_c4c75c26c8d585ee)
    };
    var_df7d112f4eeae71c.var_eb15fd34151cc90e = distance(var_df7d112f4eeae71c.origin, waypoints[waypoints.size - 1].origin) + (waypoints.size > 0 ? waypoints[waypoints.size - 1].var_eb15fd34151cc90e : 0);
    waypoints[waypoints.size] = var_df7d112f4eeae71c;
  }

  return waypoints;
}

function private function_bf38edb021b9559e(waypoints, var_c4c75c26c8d585ee) {
  if(waypoints.size < 2 || var_c4c75c26c8d585ee <= 0) {
    return 0;
  }

  total_distance = waypoints[waypoints.size - 1].var_eb15fd34151cc90e;
  var_f75dc213ffcc88d9 = total_distance / var_c4c75c26c8d585ee;
  return var_f75dc213ffcc88d9;
}

function private function_a9da58370629565b(truck, var_c4c75c26c8d585ee, spline_id) {
  activity_instance = self;

  if(getdvarint(@ "hash_4ed3d12b9974d7a0", 0) == 1) {
    activity_instance childthread utility::function_9f777c9a7fffb9fc(spline_id, var_c4c75c26c8d585ee, "<dev string:x42c>");
  }

  var_4734771fdb4ddd0 = 10;
  waypoints = function_6d71824eb19a4abc(spline_id, var_c4c75c26c8d585ee, var_4734771fdb4ddd0);

  if(waypoints.size == 0) {
    activity_instance notify(#"hash_3a67688599d723ea");
    return;
  }

  var_665da0eb80fef582 = function_bf38edb021b9559e(waypoints, var_c4c75c26c8d585ee);
  var_665da0eb80fef582 = max(var_665da0eb80fef582, getdvarfloat(@ "hash_accd33200ebdc3f6", 44));
  total_distance = waypoints[waypoints.size - 1].var_eb15fd34151cc90e;
  truck vehicle_turnengineon();
  truck vehicle_paths::function_53e592e2d38c05ca(1, 0, 1, 0, 50, getdvarfloat(@ "hash_f808d8eaf94350ab", 0.5), getdvarfloat(@ "hash_9a14d46b38f94480", 52.8), 1, getdvarfloat(@ "hash_5213a21386020fb0", 1), getdvarfloat(@ "hash_fd0f7c9ee48f6c90", 1));
  truck.var_d76defc30f11dfe4 = 0;
  truck.var_2165bb1cb8b6e0ad = 1;
  truck function_eb88c4e66edbc855("p2p", "goalPoint", waypoints[1].origin);
  truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
  truck function_eb88c4e66edbc855("p2p", "pause", 1);
  activity_instance childthread function_9d9a9e374921d898(truck, waypoints);
  activity_instance childthread function_c9bb06b452b66f77(truck, var_665da0eb80fef582, waypoints, total_distance);
  activity_instance waittill(#"hash_866d31ec6d55f303");
  truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
  truck removecomponent("p2p");
  activity_instance notify(#"hash_3a67688599d723ea");
}

function private function_9d9a9e374921d898(truck, waypoints) {
  activity_instance = self;
  activity_instance endon(#"hash_866d31ec6d55f303");

  while(truck.var_2165bb1cb8b6e0ad < waypoints.size - 1) {
    truck thread function_8efbb1965b3d271c(waypoints);
    truck waittill(#"near_goal");
    truck.var_d76defc30f11dfe4 = truck.var_2165bb1cb8b6e0ad;
    truck.var_2165bb1cb8b6e0ad += 1;
    truck function_eb88c4e66edbc855("p2p", "goalPoint", waypoints[truck.var_2165bb1cb8b6e0ad].origin);
  }

  truck waittill(#"near_goal");
  activity_instance notify(#"hash_866d31ec6d55f303");
}

function private function_8efbb1965b3d271c(waypoints) {
  self endon(#"near_goal");

  if(getdvarint(@ "hash_a5f07fcd19e4b243", 1) == 0) {
    return;
  }

  current_node = waypoints[self.var_2165bb1cb8b6e0ad].origin;
  last_node = waypoints[self.var_d76defc30f11dfe4].origin;
  target_dir = vectornormalize2(current_node - last_node);

  while(true) {
    var_76dfa3966562a426 = cos(getdvarfloat(@ "hash_f762273140d2cf0e", 80));
    var_f37181a0b7197bb = cos(getdvarfloat(@ "hash_ca39a696e79048f3", 80));
    dir = anglesToForward((0, self.angles[1], 0));
    var_687d79617b5b4c80 = vectornormalize2(current_node - self.origin);
    dot = vectordot(dir, target_dir);
    var_ec1e17cc8494d5f0 = vectordot(var_687d79617b5b4c80, target_dir);

    color = (0, 1, 0);

    if(dot < var_76dfa3966562a426) {
      if(getdvarint(@ "hash_762dcb3b2b1af4d9", 0)) {
        self vehicle_teleport(last_node, vectortoangles(target_dir));
      }

      color = (1, 0, 0);
    }

    if(var_ec1e17cc8494d5f0 < var_f37181a0b7197bb) {
      if(getdvarint(@ "hash_7d411328bef47b30", 1)) {
        self vehicle_teleport(last_node, vectortoangles(target_dir));
      }

      color = (1, 0, 0);
    }

    if(!function_8d2b54e3df5e24e(self.origin, self.angles[1], current_node)) {
      if(getdvarint(@ "hash_6c0106b5feadfb3c", 1)) {
        self vehicle_teleport(last_node, vectortoangles(target_dir));
      }

      color = (1, 0, 0);
    }

    circle(current_node, 50, (0, 0, 1), color);
    circle(last_node, 50, (0, 0, 1), (1, 1, 0));

    waitframe();
  }
}

function function_8d2b54e3df5e24e(startpoint, startangle, destinationpoint) {
  goal_radius = 50;
  minradius = getdvarint(@ "hash_a1ba67cb792698a1", 550);
  xa = startpoint[0];
  ya = startpoint[1];
  xb = destinationpoint[0];
  yb = destinationpoint[1];

  circle(destinationpoint, minradius - goal_radius);

  var_5b577ee630b2f0dd = xa - minradius * sin(startangle);
  var_d1ca753f7011bb96 = ya + minradius * cos(startangle);
  var_5b5780e630b2f543 = xa + minradius * sin(startangle);
  var_d1ca6f3f7011ae64 = ya - minradius * cos(startangle);

  line(destinationpoint, (var_5b577ee630b2f0dd, var_d1ca753f7011bb96, startpoint[2]), (1, 1, 0));
  line(destinationpoint, (var_5b5780e630b2f543, var_d1ca6f3f7011ae64, startpoint[2]), (0, 1, 1));

  var_dd016ba15f2aed00 = function_c4d1fb3e0ccd2ef0(xb - var_5b577ee630b2f0dd, yb - var_d1ca753f7011bb96);
  var_dd0189a15f2b2efa = function_c4d1fb3e0ccd2ef0(xb - var_5b5780e630b2f543, yb - var_d1ca6f3f7011ae64);

  if(var_dd016ba15f2aed00 < minradius - goal_radius - 0.1 || var_dd0189a15f2b2efa < minradius - goal_radius - 0.1) {
    return false;
  }

  return true;
}

function private function_c4d1fb3e0ccd2ef0(a, b) {
  return sqrt(a * a + b * b);
}

function private function_c9bb06b452b66f77(truck, var_665da0eb80fef582, waypoints, total_distance) {
  activity_instance = self;
  activity_instance endon(#"hash_866d31ec6d55f303");
  var_939d30d2de7c648a = 0;
  var_2946fe88a25581f5 = gettime();
  var_58167e3a811673f0 = 0;

  while(true) {
    if(getdvarint(@ "hash_a12fb79fbe2fe79e", 0) == 1) {
      activity_instance notify(#"hash_866d31ec6d55f303");
      return;
    }

    var_3c6e807ed3e7d6cd = activity_instance function_7f57e798490578b0();

    if(var_3c6e807ed3e7d6cd > 0) {
      truck function_eb88c4e66edbc855("p2p", "resume", 1);
      truck function_eb88c4e66edbc855("p2p", "manualSpeed", var_665da0eb80fef582 * var_3c6e807ed3e7d6cd);
    } else {
      truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
      truck function_eb88c4e66edbc855("p2p", "pause", 1);
    }

    last_node = truck.var_d76defc30f11dfe4;
    current_node = truck.var_2165bb1cb8b6e0ad;
    current_distance = waypoints[last_node].var_eb15fd34151cc90e;

    if(current_node < waypoints.size) {
      segment_start = waypoints[last_node].origin;
      segment_end = waypoints[current_node].origin;
      var_b17636cb3775e117 = segment_end - segment_start;
      var_9401940b7a6be604 = length(var_b17636cb3775e117);

      if(var_9401940b7a6be604 > 0) {
        var_187406f580508b51 = truck.origin - segment_start;
        var_e326c4bfa8c86629 = vectorNormalize(var_b17636cb3775e117);
        var_c339d75f1c5c6990 = vectordot(var_187406f580508b51, var_e326c4bfa8c86629);
        var_6be1f8bca5a1edcb = clamp(var_c339d75f1c5c6990 / var_9401940b7a6be604, 0, 1);
        var_bf90c6397fe88ad3 = waypoints[current_node].var_eb15fd34151cc90e - waypoints[last_node].var_eb15fd34151cc90e;
        current_distance += var_6be1f8bca5a1edcb * var_bf90c6397fe88ad3;
      }
    }

    if(var_3c6e807ed3e7d6cd > 0) {
      if(current_distance - var_58167e3a811673f0 > 1) {
        var_2946fe88a25581f5 = gettime();
      } else if(gettime() - var_2946fe88a25581f5 > getdvarfloat(@ "hash_8eac7ec93b426499", 3) * 1000) {
        truck function_eb88c4e66edbc855("p2p", "resume", 1);
        truck function_eb88c4e66edbc855("p2p", "manualSpeed", var_665da0eb80fef582 * getdvarfloat(@ "hash_50bac522400db7de", 2));
        truck vehphys_force((getdvarfloat(@ "hash_2722e50f29c0773d", 100000), 0, 0), (0, 0, 0));
      }
    } else {
      var_2946fe88a25581f5 = gettime();
    }

    var_58167e3a811673f0 = current_distance;
    var_b7d53c6e2ec52c8b = int(clamp(current_distance / total_distance, 0, 1) * 100);
    var_b7d53c6e2ec52c8b = max(var_b7d53c6e2ec52c8b, var_939d30d2de7c648a);
    var_939d30d2de7c648a = var_b7d53c6e2ec52c8b;
    activity_instance game_utility::questcircle_move(truck.origin);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_37ae6307d0ac97e3(0, var_b7d53c6e2ec52c8b);
    waitframe();
  }
}

function private function_69825929fb79b9b3() {
  activity_instance = self;
  truck = level.elite_ironclad.truck;
  assert(isDefined(truck), "<dev string:x43f>");
  trigger_radius = activity_instance.var_332f929de1894b2b.var_5f66f066b115119f.radius ?? 500;
  trigger_height = activity_instance.var_332f929de1894b2b.var_5f66f066b115119f.height ?? 200;
  trigger = spawn("trigger_radius", truck.origin, 0, trigger_radius, trigger_height);
  trigger enablelinkTo();
  trigger linkTo(truck);
  level.elite_ironclad.var_9fd296e7dea2ca74 = trigger;
  level.elite_ironclad.var_2b795fe07af24bc8 = [];
  level.elite_ironclad.var_8e5a1f1880e15da2 = [];

  if(getdvarint(@ "hash_f7a88888a56abf5f", 0) == 1) {
    trigger childthread function_6efd8c9e87815593(trigger_radius, trigger_height);
  }

  activity_instance childthread function_32c858505f23f43c(trigger);
}

function private function_7892c5f3a9bac7ad() {
  activity_instance = self;
  truck = level.elite_ironclad.truck;
  assert(isDefined(truck), "<dev string:x480>");
  activity_instance function_bde762c03af9a959();
  marker = activity_instance.var_332f929de1894b2b.var_89c07aa6989a3bb0 ?? activity_instance.var_332f929de1894b2b.var_e8410aa41dbd4781.var_b1b156133108a14f;
  var_3eb895bbf3efb660 = activity_instance.var_332f929de1894b2b.var_c1a4aadaa6b3b8a6 ?? 150;
  objective = objidpoolmanager::requestobjectiveid();
  objidpoolmanager::objective_add_objective(objective, "current", truck.origin, marker, "icon_large");
  objidpoolmanager::update_objective_setzoffset(objective, var_3eb895bbf3efb660);
  objidpoolmanager::update_objective_onentity(objective, truck);
  function_3c746b7761c313f6(objective);

  if(!level.elite_ironclad.var_1ac9081036be7ca4) {
    function_edb089d68b6da18f(objective, activity_instance.team);
  }

  activity_instance.var_606cf710727bbc6e = objective;
}

function private function_77b0f57e589bb2c0() {
  activity_instance = self;
  truck = level.elite_ironclad.truck;
  assert(isDefined(truck), "<dev string:x4c9>");

  if(isDefined(activity_instance.var_ee6c25c868205305)) {
    activity_instance.var_ee6c25c868205305 delete();
  }

  var_de881022054cdb16 = activity_instance.var_332f929de1894b2b.var_12cc6bee5ee2be5b ?? activity_instance.var_332f929de1894b2b.var_5f66f066b115119f;
  trigger_radius = var_de881022054cdb16.radius ?? 500;
  trigger_height = var_de881022054cdb16.height ?? 200;
  trigger = spawn("trigger_radius", truck.origin, 0, trigger_radius, trigger_height);
  trigger enablelinkTo();
  trigger linkTo(truck);
  activity_instance.var_ee6c25c868205305 = trigger;
  activity_instance.var_53d2b57332231baa = [];
  activity_instance function_f0d0b5cbe3d523a8(trigger);
  trigger::makeenterexittrigger(trigger, &function_ae10974390bf7f52, &function_ea830db70bc03bc4, undefined, undefined, undefined, activity_instance);
}

function private function_ae10974390bf7f52(player, trigger, activity_instance) {
  if(!isPlayer(player) || player.team == activity_instance.team && !level.elite_ironclad.var_1ac9081036be7ca4) {
    return;
  }

  if(!arraycontains(activity_instance.var_53d2b57332231baa, player)) {
    activity_instance.var_53d2b57332231baa[activity_instance.var_53d2b57332231baa.size] = player;
  }

  activity_instance function_126d54f994956f36(player, 1);
}

function private function_ea830db70bc03bc4(player, trigger, activity_instance) {
  if(!isPlayer(player) || player.team == activity_instance.team && !level.elite_ironclad.var_1ac9081036be7ca4) {
    return;
  }

  if(arraycontains(activity_instance.var_53d2b57332231baa, player)) {
    activity_instance.var_53d2b57332231baa = arrayremove(activity_instance.var_53d2b57332231baa, player);
  }

  activity_instance function_126d54f994956f36(player, 0);
}

function private function_f0d0b5cbe3d523a8(trigger) {
  activity_instance = self;

  foreach(player in level.players) {
    if(!isPlayer(player) || player.team == activity_instance.team && !level.elite_ironclad.var_1ac9081036be7ca4) {
      continue;
    }

    var_a4d893b5ca820cc0 = player istouching(trigger);

    if(var_a4d893b5ca820cc0) {
      if(!arraycontains(activity_instance.var_53d2b57332231baa, player)) {
        activity_instance.var_53d2b57332231baa[activity_instance.var_53d2b57332231baa.size] = player;
      }
    } else if(arraycontains(activity_instance.var_53d2b57332231baa, player)) {
      activity_instance.var_53d2b57332231baa = arrayremove(activity_instance.var_53d2b57332231baa, player);
    }

    activity_instance function_126d54f994956f36(player, var_a4d893b5ca820cc0);
  }
}

function private function_126d54f994956f36(player, var_992bb5df0e166d0c) {
  activity_instance = self;

  if(!isPlayer(player) || player.team == activity_instance.team && !level.elite_ironclad.var_1ac9081036be7ca4) {
    return;
  }

  var_1039dd0852aa32c7 = activity_instance.var_606cf710727bbc6e;

  if(isDefined(var_1039dd0852aa32c7)) {
    if(var_992bb5df0e166d0c) {
      function_8fc5b69f2286a194(var_1039dd0852aa32c7, player);
    } else {
      function_62aeffe6ee7577e9(var_1039dd0852aa32c7, player);
    }
  }

  foreach(interact in level.elite_ironclad.var_bd2ec8e8f888d6a2) {
    if(var_992bb5df0e166d0c) {
      function_62aeffe6ee7577e9(interact.objective, player);
      continue;
    }

    function_8fc5b69f2286a194(interact.objective, player);
  }
}

function private function_3c746b7761c313f6(objective) {
  function_fd9ed552c76d6299(objective);
  objective_showtoplayersinmask(objective);
}

function private function_61e2e973fa3ed054(objective) {
  function_38b84cb3d4357dd7(objective);
  objective_showtoplayersinmask(objective);
}

function private function_62aeffe6ee7577e9(objective, player) {
  objective_addclienttomask(objective, player);
  objective_showtoplayersinmask(objective);
}

function private function_8fc5b69f2286a194(objective, player) {
  objective_removeclientfrommask(objective, player);
  objective_showtoplayersinmask(objective);
}

function private function_6a001f103fc1d5c6(objective, team) {
  function_38b84cb3d4357dd7(objective);
  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_addclienttomask(objective, player);
  }

  objective_showtoplayersinmask(objective);
}

function private function_edb089d68b6da18f(objective, team) {
  function_fd9ed552c76d6299(objective);
  players = teams::getfriendlyplayers(team);

  foreach(player in players) {
    objective_removeclientfrommask(objective, player);
  }

  objective_showtoplayersinmask(objective);
}

function private function_32c858505f23f43c(trigger) {
  while(isDefined(trigger)) {
    trigger waittill(#"trigger", var_1ac125f24db12fc8);
    var_cbb840b873d7c838 = function_6a6797326f85c556(var_1ac125f24db12fc8);

    foreach(ent in var_cbb840b873d7c838) {
      function_9bcde0e06fd9894e(trigger, ent);
    }
  }
}

function private function_6a6797326f85c556(var_1ac125f24db12fc8) {
  var_5f07592ed8683f1f = [];

  if(isPlayer(var_1ac125f24db12fc8)) {
    var_5f07592ed8683f1f[var_5f07592ed8683f1f.size] = var_1ac125f24db12fc8;
  } else if(var_1ac125f24db12fc8 vehicle::is_vehicle()) {
    var_5f07592ed8683f1f = vehicle_occupancy::function_8ed9bcd8e9ea74f5(var_1ac125f24db12fc8);
  }

  return var_5f07592ed8683f1f;
}

function private function_9bcde0e06fd9894e(trigger, ent) {
  activity_instance = self;

  if(ent.team != activity_instance.team) {
    if(!arraycontains(level.elite_ironclad.var_8e5a1f1880e15da2, ent)) {
      if(level.elite_ironclad.var_8e5a1f1880e15da2.size == 0) {
        setomnvar("ui_br_elite_contract_payload_contested", 1);
      }

      level.elite_ironclad.var_8e5a1f1880e15da2[level.elite_ironclad.var_8e5a1f1880e15da2.size] = ent;
      activity_instance childthread function_bcfad2cdd73e8a0a(ent, trigger);
    }

    return;
  }

  if(!arraycontains(level.elite_ironclad.var_2b795fe07af24bc8, ent)) {
    level.elite_ironclad.var_2b795fe07af24bc8[level.elite_ironclad.var_2b795fe07af24bc8.size] = ent;
    activity_instance childthread function_d952965b3f89e463(ent, trigger);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_282f2cca3997a1f2(ent, 1, 1);
  }
}

function private function_bcfad2cdd73e8a0a(player, trigger) {
  self endon(#"hash_3a67688599d723ea");

  while(isDefined(trigger) && isDefined(player) && player player::isreallyalive() && player istouching(trigger)) {
    wait 0.1;
  }

  if(isDefined(player)) {
    level.elite_ironclad.var_8e5a1f1880e15da2 = arrayremove(level.elite_ironclad.var_8e5a1f1880e15da2, player);
  } else {
    level.elite_ironclad.var_8e5a1f1880e15da2 = function_5713d46873b29625(level.elite_ironclad.var_8e5a1f1880e15da2);
  }

  if(level.elite_ironclad.var_8e5a1f1880e15da2.size == 0) {
    setomnvar("ui_br_elite_contract_payload_contested", 0);
  }
}

function private function_d952965b3f89e463(player, trigger) {
  self endon(#"hash_3a67688599d723ea");

  while(isDefined(trigger) && isDefined(player) && player player::isreallyalive() && player istouching(trigger)) {
    wait 0.1;
  }

  if(isDefined(player)) {
    level.elite_ironclad.var_2b795fe07af24bc8 = arrayremove(level.elite_ironclad.var_2b795fe07af24bc8, player);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_282f2cca3997a1f2(player, 1, 0);
    return;
  }

  level.elite_ironclad.var_2b795fe07af24bc8 = function_5713d46873b29625(level.elite_ironclad.var_2b795fe07af24bc8);
}

function private function_5aaf56208ce5bdce(params) {
  if(params.player && arraycontains(level.elite_ironclad.var_2b795fe07af24bc8, params.player)) {
    level.elite_ironclad.var_2b795fe07af24bc8 = arrayremove(level.elite_ironclad.var_2b795fe07af24bc8, params.player);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_282f2cca3997a1f2(params.player, 1, 0);
    return;
  }

  if(params.player && arraycontains(level.elite_ironclad.var_8e5a1f1880e15da2, params.player)) {
    level.elite_ironclad.var_8e5a1f1880e15da2 = arrayremove(level.elite_ironclad.var_8e5a1f1880e15da2, params.player);

    if(level.elite_ironclad.var_8e5a1f1880e15da2.size == 0) {
      setomnvar("ui_br_elite_contract_payload_contested", 0);
    }
  }
}

function private function_a854cc6f5d5224d1() {
  activity_instance = self;

  if(isDefined(activity_instance.var_ee6c25c868205305)) {
    activity_instance.var_ee6c25c868205305 delete();
    activity_instance.var_ee6c25c868205305 = undefined;
  }

  activity_instance function_bde762c03af9a959();
  activity_instance.var_53d2b57332231baa = undefined;
  level.elite_ironclad.truck setscriptablepartstate(#"capture_radius", #"hide");
}

function private function_bde762c03af9a959() {
  activity_instance = self;
  var_1039dd0852aa32c7 = activity_instance.var_606cf710727bbc6e;

  if(!isDefined(var_1039dd0852aa32c7)) {
    return;
  }

  objidpoolmanager::returnobjectiveid(var_1039dd0852aa32c7);
  activity_instance.var_606cf710727bbc6e = undefined;
}

function private function_2b9f33e409b5720b() {
  function_40881c04723df34e(level.elite_ironclad.var_ec9a5b0a0fa346a7);
  level.elite_ironclad.var_ec9a5b0a0fa346a7 = undefined;
  function_a854cc6f5d5224d1();

  if(isDefined(level.elite_ironclad.var_9fd296e7dea2ca74)) {
    level.elite_ironclad.var_9fd296e7dea2ca74 delete();
    level.elite_ironclad.var_9fd296e7dea2ca74 = undefined;
  }

  level.elite_ironclad.truck setscriptablepartstate(#"capture_radius", #"hide");
  level.elite_ironclad.var_2b795fe07af24bc8 = undefined;
  level.elite_ironclad.var_8e5a1f1880e15da2 = undefined;

  if(isDefined(level.elite_ironclad.var_1be81e6961128189)) {
    spline_destroy(level.elite_ironclad.var_1be81e6961128189);
  }

  level.elite_ironclad.var_1be81e6961128189 = undefined;
  setomnvar("ui_br_elite_contract_payload_contested", 0);
}

function private function_3c081279290c0482(var_7ee37f0b606f2544) {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  truck = level.elite_ironclad.truck;
  level.elite_ironclad.var_1be81e6961128189 = truck function_11da7715f213e225(var_7ee37f0b606f2544);

  if(!level callback::exists(#"player_disconnect", &function_5aaf56208ce5bdce)) {
    level callback::add(#"player_disconnect", &function_5aaf56208ce5bdce);
  }

  activity_instance function_69825929fb79b9b3();

  if(getdvarint(@ "hash_67b1eaa3247d660d", 1) == 1) {
    activity_instance function_a9da58370629565b(truck, var_7ee37f0b606f2544, level.elite_ironclad.var_1be81e6961128189);
  } else {
    activity_instance function_7fbf90f1a1fa6b84(truck, var_7ee37f0b606f2544, level.elite_ironclad.var_1be81e6961128189);
  }

  level callback::remove(#"player_disconnect", &function_5aaf56208ce5bdce);
  function_2b9f33e409b5720b();
  activity_instance.analytics.escort_finished_time = gettime();
  activity_instance function_716610140eac0bfa();
}

function private function_716610140eac0bfa() {
  activity_instance = self;
  var_c8cc79af333256d7 = activity_instance.var_332f929de1894b2b.var_eb0ff52e315a914.var_2d1dede249e5718b;

  if(var_c8cc79af333256d7 > 0) {
    activity_instance namespace_5c4d20478f7c27fb::function_4e9e312232df58ab("elite_ironclad_scud_launch");
    level.elite_ironclad.var_449fbce3a1386b34.state = 12;
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016(0, 100);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_37ae6307d0ac97e3(0, 100);

    if(activity_instance.var_332f929de1894b2b.var_8a8b1c9a6ef08ccb) {
      hud_util::showsplashtoteam(activity_instance.team, activity_instance.var_332f929de1894b2b.var_8a8b1c9a6ef08ccb, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
    }

    activity_instance function_a97fa7207e1f197e();
    return;
  }

  activity_instance function_3f1ec2f159992170(undefined);
}

function private function_a97fa7207e1f197e() {
  truck = level.elite_ironclad.truck;
  activity_instance = self;
  var_343254140fe8c7a3 = activity_instance.var_332f929de1894b2b.var_eb0ff52e315a914;
  var_a89bc83f15301e7 = var_343254140fe8c7a3.var_134d66b48760a417 ?? "tag_isotope";
  function_40881c04723df34e(level.elite_ironclad.var_dc8ced33eea5b3f7);
  level.elite_ironclad.var_dc8ced33eea5b3f7 = undefined;
  assert(isDefined(truck), "<dev string:x513>");
  assert(utility::hastag(truck.model, var_a89bc83f15301e7), "<dev string:x548>" + truck.model + "<dev string:xe2>" + var_a89bc83f15301e7);
  var_836e02b5a3131c17 = {
    #var_7da3449557fc7289: &"BR_ELITE_IRONCLAD/ELITE_IRONCLAD_SCUD_LAUNCH_HINT", #activity_instance: activity_instance, #callback: &function_3f1ec2f159992170, #var_f3e424b1f19e337c: (0, -90, 0), #var_a89bc83f15301e7: var_a89bc83f15301e7, #angles: truck.angles + (0, -90, 0), #origin: truck gettagorigin(var_a89bc83f15301e7)
  };
  var_ae818561664ab925 = function_9f162f3d9e0c63ed(var_836e02b5a3131c17, var_343254140fe8c7a3, function_9711f99f0eee7ef8(activity_instance.team, 0));
  function_ff00cbf5d28eb319(var_ae818561664ab925, var_343254140fe8c7a3.var_b1b156133108a14f, activity_instance.team, 0);
  level.elite_ironclad.var_dc8ced33eea5b3f7 = [var_ae818561664ab925];
  level.elite_ironclad.truck setscriptablepartstate(#"keypad_material", #"launch");
}

function private function_3f1ec2f159992170(player) {
  if(!isDefined(player) || player::isinlaststand(player)) {
    return;
  }

  interact = self;
  activity_instance = interact.activity_instance;
  function_40881c04723df34e(level.elite_ironclad.var_dc8ced33eea5b3f7);
  level.elite_ironclad.var_dc8ced33eea5b3f7 = undefined;

  if(activity_instance.var_332f929de1894b2b.var_4eb28fe92645d24a) {
    hud_util::showsplashtoall(activity_instance.var_332f929de1894b2b.var_4eb28fe92645d24a, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  activity_instance.analytics.missile_armed_time = gettime();
  activity_instance function_127c3402cb4c2cc5();
}

function private function_127c3402cb4c2cc5() {
  level endon(#"game_ended");
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  activity_instance endon(#"activity_ended");
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: activity_instance.var_332f929de1894b2b.var_262729a77914fde7, #scope: 1
  });
  namespace_8aff24d5f9f2964::function_86e69830b4062c31({
    #var_22392512aa68e918: activity_instance.var_332f929de1894b2b.var_398f25f5d76736e8, #scope: 2
  });
  level.elite_ironclad.truck thread elite_ironclad_truck::function_4b7f47dea0a5b722();
  var_79b2386441ab64ae = int((activity_instance.var_332f929de1894b2b.var_b6fa84881ef5cd4 ?? 10000) / 1000);
  level.elite_ironclad.var_449fbce3a1386b34.state = 13;
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_d8f0bed02cdc016(var_79b2386441ab64ae);
  level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_37ae6307d0ac97e3(var_79b2386441ab64ae);
  wait var_79b2386441ab64ae;

  if(activity_instance.var_332f929de1894b2b.var_f906ee8730a2960f) {
    hud_util::showsplashtoall(activity_instance.var_332f929de1894b2b.var_f906ee8730a2960f, undefined, undefined, undefined, undefined, "splash_list_br_contract_elite_ironclad");
  }

  activity_instance.analytics.ended_reason = "nuke_launched";
  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_9f162f3d9e0c63ed(var_1ce878498c641855, var_c1d10a2f7991e2e2, var_987b997a8663695b) {
  truck = level.elite_ironclad.truck;
  anchor = spawn("script_origin", var_1ce878498c641855.origin);
  anchor.angles = var_1ce878498c641855.angles;
  var_6723ba7fdd3a97b0 = var_1ce878498c641855.var_6723ba7fdd3a97b0 ?? (0, 0, 0);
  var_f3e424b1f19e337c = var_1ce878498c641855.var_f3e424b1f19e337c ?? (0, 0, 0);
  anchor linkTo(truck, var_1ce878498c641855.var_a89bc83f15301e7, var_6723ba7fdd3a97b0, var_f3e424b1f19e337c);
  interact = interaction::register_interact(anchor, var_c1d10a2f7991e2e2.var_6ff8377feda0d7e8, var_1ce878498c641855.callback, var_1ce878498c641855.var_7da3449557fc7289, undefined, undefined, 1);
  interact.angles = var_1ce878498c641855.angles;
  interact.var_70602b6b031f6266 = var_1ce878498c641855.var_a89bc83f15301e7;
  interact.var_6723ba7fdd3a97b0 = var_6723ba7fdd3a97b0;
  interact.var_f3e424b1f19e337c = var_f3e424b1f19e337c;
  interact.var_435e50fb98584d9b = anchor;
  interact.activity_instance = var_1ce878498c641855.activity_instance;

  if(!isDefined(level.elite_ironclad.var_76132cf8cf94e2ed)) {
    level.elite_ironclad.var_76132cf8cf94e2ed = [];
  }

  level.elite_ironclad.var_76132cf8cf94e2ed[level.elite_ironclad.var_76132cf8cf94e2ed.size] = interact;

  if(getdvarint(@ "hash_bf2e7370689de6a1", 0) == 1) {
    interact thread function_2c51fb6761d261d3(interact);
  }

  interact function_5382739f74bbda99(var_c1d10a2f7991e2e2, var_987b997a8663695b);
  return interact;
}

function private function_5382739f74bbda99(var_c1d10a2f7991e2e2, var_987b997a8663695b) {
  self setCursorHint("HINT_BUTTON");

  if(var_c1d10a2f7991e2e2.var_2d1dede249e5718b > 0) {
    self setuseholdduration(var_c1d10a2f7991e2e2.var_2d1dede249e5718b);
  }

  self setuserange(var_c1d10a2f7991e2e2.var_6ff8377feda0d7e8);
  self setusefov(var_c1d10a2f7991e2e2.var_fe0b56c2b96f6825);
  self setusepriority(-2);
  self sethintdisplayrange(var_c1d10a2f7991e2e2.var_7a3ca8513c161ac4);

  if(var_c1d10a2f7991e2e2.interactionicon) {
    self sethinticon(var_c1d10a2f7991e2e2.interactionicon);
  }

  self disableplayeruseforallplayers();
  thread function_6ed8ca78245957da(var_987b997a8663695b);
}

function private function_6ed8ca78245957da(var_987b997a8663695b) {
  foreach(player in var_987b997a8663695b) {
    self enableplayeruse(player);
  }
}

function private function_40881c04723df34e(interacts) {
  if(!isDefined(interacts)) {
    return;
  }

  var_c086a4f2916e21c = arraycopy(interacts);

  foreach(interact in var_c086a4f2916e21c) {
    function_be12902f61c860b5(interact);
    level.elite_ironclad.var_76132cf8cf94e2ed = arrayremove(level.elite_ironclad.var_76132cf8cf94e2ed, interact);
    interact delete();
  }

  if(level.elite_ironclad.var_76132cf8cf94e2ed && level.elite_ironclad.var_76132cf8cf94e2ed.size == 0) {
    level.elite_ironclad.var_76132cf8cf94e2ed = undefined;
  }
}

function private function_5ae9f710d1eb5526() {
  function_40881c04723df34e(level.elite_ironclad.var_76132cf8cf94e2ed);
  level.elite_ironclad.var_fccf0746e01fc5d1 = undefined;
  level.elite_ironclad.var_ec9a5b0a0fa346a7 = undefined;
  level.elite_ironclad.var_bd2ec8e8f888d6a2 = undefined;
  level.elite_ironclad.var_dc8ced33eea5b3f7 = undefined;
  level.elite_ironclad.var_76132cf8cf94e2ed = undefined;
}

function private function_7f926062a103a6c0() {
  player = self;
  var_e566975e821b79f6 = {};

  if(player common_inventory::function_383caa18a4383073(139837)) {
    var_e566975e821b79f6.var_c6c0aa445411f617 = 1;
    return var_e566975e821b79f6;
  }

  itemtype = common_item::function_9deb822f286163b1(139837);
  var_8fb8e1fb220cca48 = player common_item::function_c4c43ebb7aa636dc(itemtype, spawnStruct(), 0);
  var_a2672ae7bbf183 = 0;

  if(isDefined(var_8fb8e1fb220cca48) && isDefined(var_8fb8e1fb220cca48.name)) {
    currentlootid = common_item::function_b01955b20c77371d(var_8fb8e1fb220cca48.name);
    var_a2672ae7bbf183 = currentlootid == 139837;

    if(var_a2672ae7bbf183) {
      var_e566975e821b79f6.itemtype = itemtype;
      return var_e566975e821b79f6;
    }
  }
}

function private function_dcc22f07fa1c7f6a(var_e566975e821b79f6) {
  player = self;

  if(var_e566975e821b79f6.var_c6c0aa445411f617) {
    player common_inventory::function_d1993196b2bcf62d(139837, 1);
    return;
  }

  assert(var_e566975e821b79f6.itemtype, "<dev string:x5af>");
  player common_item::function_bbba261e6fdc7e52(var_e566975e821b79f6.itemtype, {
    #count: 1
  }, 0);
}

function private function_9711f99f0eee7ef8(team, var_4c7fc825ec2df838) {
  if(!isDefined(team)) {
    return level.players;
  }

  if(level.elite_ironclad.var_1ac9081036be7ca4 === 1) {
    return level.players;
  }

  teammates = teams::getteamdata(team, "players");
  var_987b997a8663695b = teammates;

  if(var_4c7fc825ec2df838) {
    var_987b997a8663695b = arraycopy(level.players);
    var_987b997a8663695b = arrayremove(var_987b997a8663695b, teammates);
  }

  return var_987b997a8663695b;
}

function private function_ff00cbf5d28eb319(interact, marker, team, hidefromteam) {
  if(!interact.objective) {
    interact.objective = objidpoolmanager::requestobjectiveid();
    objidpoolmanager::objective_add_objective(interact.objective, "current", interact.origin, marker, "icon_large");
    objidpoolmanager::function_373aaf492aabde6f(interact.objective, 246, 192, 72, 1);
    objidpoolmanager::update_objective_onentity(interact.objective, interact.var_435e50fb98584d9b ?? interact);
  }

  interact function_3c3f6cea61874f43(1, team, hidefromteam);
}

function private function_3c3f6cea61874f43(is_visible, team, hidefromteam) {
  interact = self;

  if(!interact.objective) {
    return;
  }

  if(!is_visible) {
    function_61e2e973fa3ed054(interact.objective);
    return;
  }

  var_931951788c02c9b5 = level.elite_ironclad.var_1ac9081036be7ca4;

  if(var_931951788c02c9b5) {
    function_3c746b7761c313f6(interact.objective);
    return;
  }

  if(hidefromteam) {
    function_edb089d68b6da18f(interact.objective, team);
    return;
  }

  function_6a001f103fc1d5c6(interact.objective, team);
}

function private function_be12902f61c860b5(interact) {
  if(interact.objective) {
    objidpoolmanager::returnobjectiveid(interact.objective);
    interact.objective = undefined;
  }
}

function private function_7fbf90f1a1fa6b84(truck, var_c4c75c26c8d585ee, spline_id) {
  activity_instance = self;

  if(getdvarint(@ "hash_4ed3d12b9974d7a0", 0) == 1) {
    activity_instance childthread utility::function_9f777c9a7fffb9fc(spline_id, var_c4c75c26c8d585ee, "<dev string:x42c>");
  }

  var_4734771fdb4ddd0 = 10;
  waypoints = function_6d71824eb19a4abc(spline_id, var_c4c75c26c8d585ee, var_4734771fdb4ddd0);

  if(waypoints.size == 0) {
    activity_instance notify(#"hash_3a67688599d723ea");
    return;
  }

  var_665da0eb80fef582 = function_bf38edb021b9559e(waypoints, var_c4c75c26c8d585ee);
  var_665da0eb80fef582 = max(var_665da0eb80fef582, getdvarfloat(@ "hash_accd33200ebdc3f6", 44));
  total_distance = waypoints[waypoints.size - 1].var_eb15fd34151cc90e;
  var_a6de21387b026e5c = 1;
  var_c2b6401f26b30063 = 0;
  var_939d30d2de7c648a = 0;
  truck vehicle_turnengineon();
  truck vehicle_paths::function_53e592e2d38c05ca(1, 0, 1, 0, 50);

  if(waypoints.size > 1) {
    truck function_eb88c4e66edbc855("p2p", "goalPoint", waypoints[var_a6de21387b026e5c].origin);
  }

  truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
  truck function_eb88c4e66edbc855("p2p", "pause", 1);
  truck function_eb88c4e66edbc855("p2p", "stuckTime", 5);
  truck function_eb88c4e66edbc855("p2p", "stuckSpeedThreshold", 0);
  truck function_eb88c4e66edbc855("p2p", "stuckDistanceThreshold", 0);
  var_2946fe88a25581f5 = gettime();
  var_58167e3a811673f0 = 0;

  while(var_c2b6401f26b30063 < waypoints.size - 1) {
    if(getdvarint(@ "hash_a12fb79fbe2fe79e", 0) == 1) {
      var_c2b6401f26b30063 = waypoints.size - 1;
      break;
    }

    var_3c6e807ed3e7d6cd = activity_instance function_7f57e798490578b0();

    if(var_3c6e807ed3e7d6cd > 0) {
      truck function_eb88c4e66edbc855("p2p", "resume", 1);
      truck function_eb88c4e66edbc855("p2p", "manualSpeed", var_665da0eb80fef582 * var_3c6e807ed3e7d6cd);
    } else {
      truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
      truck function_eb88c4e66edbc855("p2p", "pause", 1);
    }

    current_distance = waypoints[var_c2b6401f26b30063].var_eb15fd34151cc90e;

    if(var_a6de21387b026e5c < waypoints.size) {
      segment_start = waypoints[var_c2b6401f26b30063].origin;
      segment_end = waypoints[var_a6de21387b026e5c].origin;
      var_b17636cb3775e117 = segment_end - segment_start;
      var_9401940b7a6be604 = length(var_b17636cb3775e117);

      if(var_9401940b7a6be604 > 0) {
        var_187406f580508b51 = truck.origin - segment_start;
        var_e326c4bfa8c86629 = vectorNormalize(var_b17636cb3775e117);
        var_c339d75f1c5c6990 = vectordot(var_187406f580508b51, var_e326c4bfa8c86629);
        var_6be1f8bca5a1edcb = clamp(var_c339d75f1c5c6990 / var_9401940b7a6be604, 0, 1);
        var_bf90c6397fe88ad3 = waypoints[var_a6de21387b026e5c].var_eb15fd34151cc90e - waypoints[var_c2b6401f26b30063].var_eb15fd34151cc90e;
        current_distance += var_6be1f8bca5a1edcb * var_bf90c6397fe88ad3;

        if(var_c339d75f1c5c6990 > var_9401940b7a6be604 - 50) {
          var_c2b6401f26b30063 = var_a6de21387b026e5c;
          var_a6de21387b026e5c++;

          if(var_a6de21387b026e5c < waypoints.size) {
            truck function_eb88c4e66edbc855("p2p", "goalPoint", waypoints[var_a6de21387b026e5c].origin);
          }
        }
      }
    }

    if(var_3c6e807ed3e7d6cd > 0) {
      if(current_distance - var_58167e3a811673f0 > 1) {
        var_2946fe88a25581f5 = gettime();
      } else if(gettime() - var_2946fe88a25581f5 > getdvarfloat(@ "hash_8eac7ec93b426499", 1) * 1000) {
        truck function_eb88c4e66edbc855("p2p", "resume", 1);
        truck function_eb88c4e66edbc855("p2p", "manualSpeed", var_665da0eb80fef582 * getdvarfloat(@ "hash_50bac522400db7de", 3));
        truck vehphys_force((getdvarfloat(@ "hash_2722e50f29c0773d", 100000), 0, 0), (0, 0, 0));
      }
    } else {
      var_2946fe88a25581f5 = gettime();
    }

    var_58167e3a811673f0 = current_distance;
    var_b7d53c6e2ec52c8b = int(clamp(current_distance / total_distance, 0, 1) * 100);
    var_b7d53c6e2ec52c8b = max(var_b7d53c6e2ec52c8b, var_939d30d2de7c648a);
    var_939d30d2de7c648a = var_b7d53c6e2ec52c8b;
    activity_instance game_utility::questcircle_move(truck.origin);
    level.elite_ironclad.var_449fbce3a1386b34 namespace_59f63cf8cb6ba727::function_37ae6307d0ac97e3(0, var_b7d53c6e2ec52c8b);
    waitframe();
  }

  truck function_eb88c4e66edbc855("p2p", "manualSpeed", 0);
  truck removecomponent("p2p");
  activity_instance notify(#"hash_3a67688599d723ea");
}

function private init_dev_gui() {
  devgui::function_9082edeb5db93280("<dev string:x619>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x662>", "<dev string:x67f>", &function_18aa432716c7d1b0, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x68b>", "<dev string:x6a5>", &function_9b3e71f56964da23, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x6bf>", "<dev string:x6d0>", &function_c504e8363240b41a, 0, 1);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x6e1>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x72f>", "<dev string:x757>", &function_c6f4c390cfd8ff2c, 0, 2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x776>", "<dev string:x793>", &function_1869776f10a94802, 0, 4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7b0>", "<dev string:x7d0>", &function_e08c281f6aa4c565, 0, 5);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x7f0>", "<dev string:x805>", &function_598afbb7a4fd762a, 0, 6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x81a>", "<dev string:x82e>", &function_d44eebe1517ed7f1, 0, 7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x842>", "<dev string:x85b>", &function_bc25f2db761781bf, 0, 8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x86a>", "<dev string:x883>", &function_bc25f3db761783f2, 0, 9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x892>", "<dev string:x8a4>", &function_c2d0e4caac316b7d, 0, 10);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x8b6>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8e4>", "<dev string:x8f6>", &function_692f127980101c29);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x908>", "<dev string:x91d>", &function_f7792ad2765a7e20);
  devgui::function_77df7fe7dd273e10();
}

function private function_a7e2236022afedda() {
  if(level.elite_ironclad.truck) {
    return;
  }

  elite_ironclad_truck::function_ead720925ab4cf83();
}

function private function_18aa432716c7d1b0() {
  level.elite_ironclad.var_1ac9081036be7ca4 = 1;
  interactions = level.elite_ironclad.var_76132cf8cf94e2ed ?? [];

  foreach(interact in interactions) {
    interact function_6ed8ca78245957da(level.players);
    function_ff00cbf5d28eb319(interact, undefined, undefined, 0);
  }
}

function private function_9b3e71f56964da23() {
  level.elite_ironclad.var_a9c6204649207507 = 1;
}

function private function_c504e8363240b41a() {
  current_value = level.elite_ironclad.var_9a8c3a80c80ddf18 === 1;
  level.elite_ironclad.var_9a8c3a80c80ddf18 = !current_value;
}

function private function_598afbb7a4fd762a() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(!activity_instance) {
    return;
  }

  activity_instance function_99846750895b045e(activity_instance.team);

  foreach(interact in level.elite_ironclad.var_bd2ec8e8f888d6a2) {
    interact function_39d4eed12332f770(undefined);
  }
}

function private function_d44eebe1517ed7f1() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(!activity_instance) {
    return;
  }

  activity_instance function_a97fa7207e1f197e();

  foreach(interact in level.elite_ironclad.var_dc8ced33eea5b3f7) {
    interact function_3f1ec2f159992170(undefined);
  }
}

function private function_bc25f2db761781bf() {
  if(!isDefined(level.var_6944daf01c00102b)) {
    level.var_6944daf01c00102b = 0;
  }

  level.elite_ironclad.truck elite_ironclad_truck::function_a79bb4cd2c983fb9("<dev string:x932>", level.var_6944daf01c00102b);
  level.var_6944daf01c00102b += 0.2;

  if(level.var_6944daf01c00102b >= 1) {
    level.var_6944daf01c00102b = 0;
  }
}

function private function_bc25f3db761783f2() {
  if(!isDefined(level.var_6944daf01c00102b)) {
    level.var_6944daf01c00102b = 0;
  }

  level.elite_ironclad.truck elite_ironclad_truck::function_a79bb4cd2c983fb9("<dev string:x944>", level.var_6944daf01c00102b);
  level.var_6944daf01c00102b += 0.2;

  if(level.var_6944daf01c00102b >= 1) {
    level.var_6944daf01c00102b = 0;
  }
}

function private function_c2d0e4caac316b7d() {
  level.elite_ironclad.truck elite_ironclad_truck::function_a79bb4cd2c983fb9("<dev string:x956>");
}

function function_c6f4c390cfd8ff2c() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(!activity_instance) {
    return;
  }

  function_5ae9f710d1eb5526();
  activity_instance function_d4b353bda298fa5c();
}

function private function_1869776f10a94802() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(!activity_instance) {
    return;
  }

  setDvar(@ "hash_a12fb79fbe2fe79e", 1);
  function_5ae9f710d1eb5526();
  activity_instance function_716610140eac0bfa();
}

function private function_e08c281f6aa4c565() {
  activity_instance = level.elite_ironclad.var_d0a537b6b1bae3cf;

  if(!activity_instance) {
    return;
  }

  function_5ae9f710d1eb5526();
  activity_instance function_127c3402cb4c2cc5();
}

function private function_6efd8c9e87815593(trigger_radius, trigger_height) {
  self endon(#"hash_3a67688599d723ea");
  upvector = vectorNormalize(anglestoup(self.angles)) * trigger_height;

  while(true) {
    if(!level.elite_ironclad.var_9fd296e7dea2ca74) {
      return;
    }

    if(getdvarint(@ "hash_f7a88888a56abf5f", 0) == 1) {
      cylinder(self.origin, self.origin + upvector, trigger_radius, (1, 1, 0), 0);
    }

    waitframe();
  }
}

function private function_2c51fb6761d261d3(interact) {
  if(!isDefined(interact)) {
    return;
  }

  drawframes = 15;
  color = (0, 1, 0);

  while(isDefined(interact)) {
    origin = interact.origin;
    cylinder(origin, origin + (0, 0, interact.var_cfb168905b4e59ca), interact.var_cfb168905b4e59ca, color, 0, drawframes);
    forward = anglesToForward(interact.angles);
    var_fad22e3fec496af4 = origin + forward * interact.var_cfb168905b4e59ca * 1.5;
    line(origin, var_fad22e3fec496af4, (1, 0, 0), 1, 0, drawframes);
    wait level.framedurationseconds * drawframes;
  }
}

function private function_d7e0979094ff2e8c() {
  num_points = 10;
  start_pos = getclosestpointonnavmesh(self.origin);
  start_angles = self.angles;
  forward = anglesToForward(start_angles);
  var_95b49e3ddbe7568f = 10000;
  end_pos = start_pos + forward * var_95b49e3ddbe7568f;
  var_95b49e3ddbe7568f = distance(start_pos, end_pos);
  waypoints = [];

  for(i = 0; i < num_points; i++) {
    t = i / (num_points - 1);
    point = start_pos + forward * var_95b49e3ddbe7568f * t;
    point = getclosestpointonnavmesh(point);
    waypoints[waypoints.size] = point;
  }

  return waypoints;
}

function function_f7792ad2765a7e20() {
  host = gamelogic_mp::gethostplayer();

  if(!isDefined(host)) {
    return;
  }

  foreach(player in level.players) {
    if(!isDefined(player)) {
      continue;
    }

    player.ignoredeathsdoor = 1;
    player player::_freezecontrols(1, undefined, "<dev string:x95c>");
    player utility::hidehudenable();
  }

  function_752b0a26ef315196(level.players[0].team);
}

function function_692f127980101c29() {
  host = gamelogic_mp::gethostplayer();

  if(!isDefined(host)) {
    return;
  }

  owner = undefined;

  foreach(player in level.players) {
    if(player.team != host.team) {
      owner = player;
      break;
    }
  }

  if(!isDefined(owner)) {
    return;
  }

  function_752b0a26ef315196(owner.team);
}

# /