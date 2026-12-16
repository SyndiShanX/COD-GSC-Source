/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3aa124d2660239e3.gsc
**********************************************/

#using script_14d95c611b71b01;
#using scripts\mp\common\field_upgrades\field_upgrades_dark_flare.gsc;
#using script_16ea1b94f0f381b3;
#using script_4714f11e284c32a4;
#using script_53600bb9c82cbdf2;
#using script_5ad24b30e5045cbe;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\powerups;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\common\powerups\insta_kill;
#using scripts\mp\damage;
#using scripts\mp\loot\common_item;
#using scripts\mp\mp_agent_damage;

#namespace namespace_668b9bad66abe04d;
#using_animtree("script_model");

function autoexec init_anims() {
  level.scr_animtree["virgil_totem"] = #animtree;
  level.scr_anim["virgil_totem"]["idle_anim"][0] = % ai_sat_locust_boss_totem_idle;
  level.scr_anim["virgil_totem"]["death_anim"] = % ai_sat_locust_boss_totem_death;
  level.scr_anim["virgil_totem"]["survived_anim"] = % ai_sat_locust_boss_totem_survived;
  level.scr_anim["virgil_totem"]["vulnerable_anim"][0] = % ai_sat_locust_boss_totem_vulnerable;
  level.scr_anim["virgil_totem"]["attack_anim"][0] = % ai_sat_locust_boss_totem_attack;
}

function init() {
  level.var_75e5276e4a1f8b11 = {
    #var_3a0cfe60c8d9c936: getdvarfloat(@ "hash_81d101da5824ecaf", 1.32), #var_7242ed3fe62a0bdf: getdvarfloat(@ "hash_9f8080e8ee968e8", 0.25), #var_6262c9cb60865814: getdvarfloat(@ "hash_d88b1338df9fe75b", 2), #var_1d18afcb9c418ef: getdvarint(@ "hash_2581c11361b8d342", 725), #var_5c846b9af90757b5: getdvarint(@ "hash_b5fe472857c284d6", 40), #var_5ca7559af92d6f0b: getdvarint(@ "hash_b5db5928579c64b4", 20), #var_16bd8fedc9b59f9d: getdvarfloat(@ "hash_111adc4cdfae63c6", 4), #var_757cb3098b2a5df: getdvarfloat(@ "hash_c5b940b5660516da", 16), #var_2dd4de6be4389c86: getdvarfloat(@ "hash_67776556260f81e4", 1), #var_7f012f2bf3e0d457: getdvarint(@ "hash_5c91fc6f626b549f", 20), #var_9918d54d06ba0381: getdvarint(@ "hash_299d840acfbf78e3", 10), #var_6fdab8f884d29e48: [], #var_ce8ef4db4edfa997: getdvarint(@ "hash_a9da3c4ea869a49a", 650), #var_e8459dba1502ee07: getdvarint(@ "hash_747a4300152d4c5a", 25), #var_6f18f3448e0dfc6a: getdvarfloat(@ "hash_35a6bd486273c8ef", 0.25), #var_9097b1a7194c3fbc: getdvarint(@ "hash_bb9fb672c65263b7", 7), #var_5b0e847774790aca: getdvarfloat(@ "hash_fc5328f6a4161b2d", 0.2), #var_d11e6920d8b4caf8: getdvarint(@ "hash_3a59d6f185ca0599", 50), #var_b16c02c22bfe88c0: getdvarint(@ "hash_203f7917f26e3eef", 7200), #var_37ed4b3a35322c5d: getdvarfloat(@ "hash_4940bef03130465e", 0.7), #var_1c763439b7d315c0: getdvarint(@ "hash_853e74165ec0150b", 50), #var_4e3de08e6d773180: getdvarfloat(@ "hash_d7ae596041445629", 1), #var_c0583c1dc7dafd4a: getdvarfloat(@ "hash_e0cab20e9196a919", 8), #var_bd77f82a3b414985: getdvarfloat(@ "hash_e055ddd28df2cf48", 0.2), #var_a8321ef5c8e9afbf: getdvarint(@ "hash_89505b93daf78708", 800), #var_4510b2bdf4c27aeb: getdvarint(@ "hash_a39358cfccc28450", 3), #var_cdaa4ec20c2f50b9: getdvarfloat(@ "hash_c7a4473f2536045e", 2), #var_ec6788fe79287ded: getdvarfloat(@ "hash_183f187d01b72eda", 1), #var_834dea8c9b87bd5a: getdvarfloat(@ "hash_433af5c7520abc91", 5), #var_53c3797ee4ee8a96: getdvarfloat(@ "hash_b957a84710378761", 30), #var_f9293ad7dc46d0d6: getdvarfloat(@ "hash_7dc8ff150ca7725", 0.5), #var_d3bb580e2a1cb8ee: getdvarint(@ "hash_940975a3b07e2afb", 600), #var_6babdcec0565b9a1: getdvarint(@ "hash_bf938375ed184e2e", 20), #var_61348c2179989c2b: getdvarint(@ "hash_f04523cc855b17fa", 50), #var_fe03d68e7bc930b6: getdvarfloat(@ "hash_63bb859575e5480f", 0.65), #var_39b7cffbe2c75833: getdvarfloat(@ "hash_a25eb63982df3fbe", 0.87), #var_4fc96a187500c041: getdvarfloat(@ "hash_efb2f28ab53ca8fa", 0.8), #var_8d3fc913cc53a7ff: getdvarfloat(@ "hash_29784fd74ab54e4c", 4), #var_b90963cfc1fc678f: getdvarfloat(@ "hash_7c9318c43a450eac", 1.75), #var_515df4984d8d2ea7: getdvarfloat(@ "hash_2d9686b5ce84e846", 0.44), #var_b84f1583db1995b4: getdvarfloat(@ "hash_b80e0b5c56115e59", 2), #var_85af1c5c08d7d77b: getdvarfloat(@ "hash_466da2be6c8a91f6", 0.7), #var_d88a837a90276739: getdvarfloat(@ "hash_f4b9471159e95c30", 1.4), #var_9be65b5fa362b286: getdvarfloat(@ "hash_5387e79c5be71d2b", 0), #var_ef775f69d1802043: getdvarint(@ "hash_e39d42c297e65cc6", 100), #var_26c30ad8feba0f40: getdvarint(@ "hash_a8bd886f6417cab5", 0), #var_ab6ea7048fa91057: getdvarint(@ "hash_d1fffb30e45ebf8a", 200), #var_bba1031fe757f20f: getdvarint(@ "hash_17b656ad7861265e", 3), #var_19385bc8b7341373: getdvarfloat(@ "hash_3042235f33cd2236", 0.98), #var_1ef53774075c6625: getdvarfloat(@ "hash_35ad3a40b1f347fe", 0.8), #var_6504ba95a766934e: getdvarfloat(@ "hash_6cc37cd6b349872f", -25), #var_16aed486b51de962: getdvarfloat(@ "hash_391ea7de00981303", 0.4), #var_4f5ab93dc94c9b64: "zm_sat_virgil_totem_drop_list", #var_f86d826c2d71c567: 1, #var_53d215ec8142a66b: [], #var_ff3d96238a23d82a: undefined, #var_4371ad3108375f65: [], #var_e919bed0c1d0ed1b: self
  };
  utility::registersharedfunc(#"hash_936654e0249c4d58", #"hash_63d6664e178c2fb8", &function_94c57584641d3b73);

  level thread function_c274b627f00bf402();
}

function function_a0cc966f5ca655d9(var_76b7be372201674e) {
  var_7fc98722abe8b25c = utility::getStructArray(var_76b7be372201674e.target, "targetname");

  foreach(var_399a0f97e8cb8e0b in var_7fc98722abe8b25c) {
    var_e3396bac71904702 = {
      #var_2c0370cc2a017273: 0, #var_f70ad6bd851af416: int(var_399a0f97e8cb8e0b.var_f70ad6bd851af416), #var_b8dd4a6b8e3704c8: var_399a0f97e8cb8e0b.origin + (0, 0, level.var_75e5276e4a1f8b11.var_6504ba95a766934e), #attack_origin: var_399a0f97e8cb8e0b.origin + (0, 0, level.var_75e5276e4a1f8b11.var_ef775f69d1802043), #id: int(var_399a0f97e8cb8e0b.script_noteworthy), #angles: var_399a0f97e8cb8e0b.angles, #origin: var_399a0f97e8cb8e0b.origin
    };
    var_e3396bac71904702.var_5c69e153a78b5603 = namespace_dba99780c141b678::function_7d4b00914399a657(var_e3396bac71904702.id);
    var_5be7894b325b76fb = "totem_close_proximity_trigger_" + var_399a0f97e8cb8e0b.script_noteworthy;
    var_231c839c3fbb8a08 = "totem_far_proximity_trigger_" + var_399a0f97e8cb8e0b.script_noteworthy;
    [var_e3396bac71904702.var_3ee7b21562594553] = getnoentvolumearray(var_5be7894b325b76fb, #targetname);
    [var_e3396bac71904702.var_c218cae00ebbcbe2] = getnoentvolumearray(var_231c839c3fbb8a08, #targetname);

    if(var_e3396bac71904702.id == 2) {
      level.var_75e5276e4a1f8b11.var_ff3d96238a23d82a = var_e3396bac71904702;
    }

    var_e3396bac71904702.var_9a43692b92416fcc = structcopy(namespace_dba99780c141b678::function_c3c3e337d84f7dd6());
    var_e3396bac71904702.var_9a43692b92416fcc.var_cdfa363b3f6cb01e = var_399a0f97e8cb8e0b.origin;
    var_e3396bac71904702.var_9a43692b92416fcc.var_70bbf852ea79c4ba = 4;
    var_e3396bac71904702.var_5bcb0dbf42a77a2f = structcopy(namespace_dba99780c141b678::function_c3c3e337d84f7dd6());
    var_e3396bac71904702.var_5bcb0dbf42a77a2f.var_cdfa363b3f6cb01e = var_399a0f97e8cb8e0b.origin;
    var_e3396bac71904702.var_223560e58b2f604b = structcopy(namespace_dba99780c141b678::function_60dcd9cbe1cf2d4a());
    var_e3396bac71904702.var_223560e58b2f604b.var_cdfa363b3f6cb01e = var_399a0f97e8cb8e0b.origin;
    var_e3396bac71904702.var_223560e58b2f604b.var_70bbf852ea79c4ba = 3;
    var_e3396bac71904702.var_bae00710b0d53b55 = structcopy(namespace_dba99780c141b678::function_60dcd9cbe1cf2d4a());
    var_e3396bac71904702.var_bae00710b0d53b55.var_cdfa363b3f6cb01e = var_399a0f97e8cb8e0b.origin;
    level.var_75e5276e4a1f8b11.var_4371ad3108375f65[level.var_75e5276e4a1f8b11.var_4371ad3108375f65.size] = var_e3396bac71904702;
  }
}

function function_304a04c4fbfbf30a(var_d88a837a90276739) {
  level.var_75e5276e4a1f8b11.var_d88a837a90276739 = var_d88a837a90276739;
}

function function_34e357f3732346da() {
  level.var_75e5276e4a1f8b11.var_f86d826c2d71c567 = 0;
}

function function_247941e51939c08d() {
  level.var_75e5276e4a1f8b11.var_f86d826c2d71c567 = 1;
}

function function_ea339e07c62792b7(var_5be21b6c6772bacc) {
  level.var_75e5276e4a1f8b11.var_4f5ab93dc94c9b64 = var_5be21b6c6772bacc;
}

function function_8f03a8ff03d4f680(var_acbfdd783fdb6007 = 0) {
  var_e3396bac71904702 = function_874e3394297dfec9(var_acbfdd783fdb6007);

  if(!var_e3396bac71904702) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_b4266deed6dabccd = function_dc420a02edf575a5(var_e3396bac71904702);

  if(!level callback::exists("on_zombie_ai_killed", &function_2d7437304efd638)) {
    level callback::add("on_zombie_ai_killed", &function_2d7437304efd638);
  }

  level.var_75e5276e4a1f8b11.var_53d215ec8142a66b[level.var_75e5276e4a1f8b11.var_53d215ec8142a66b.size] = var_b4266deed6dabccd;
  var_af412aa9eabc1d3a = utility::spawn_model("tag_origin", var_b4266deed6dabccd.origin, var_b4266deed6dabccd.angles);
  var_b4266deed6dabccd linkTo(var_af412aa9eabc1d3a, "tag_origin");
  var_b4266deed6dabccd.var_af412aa9eabc1d3a = var_af412aa9eabc1d3a;
  level thread function_5fa250c3c7d097eb(var_b4266deed6dabccd);
  earthquake(0.2, 5, var_b4266deed6dabccd.var_e3396bac71904702.origin, 1000);
  level thread namespace_dba99780c141b678::function_e4a55a8bbcdb46d2(var_b4266deed6dabccd.var_6f190c31d961897e);

  foreach(var_1ec2f33d88b5ac82 in var_b4266deed6dabccd.var_5c69e153a78b5603) {
    level thread namespace_dba99780c141b678::function_efe887b9ff2ba515(var_1ec2f33d88b5ac82, var_b4266deed6dabccd.var_e3396bac71904702.var_9a43692b92416fcc);
  }

  wait 4;
  var_b4266deed6dabccd setCanDamage(1);
  var_b4266deed6dabccd.var_b087cd196ed80b33 setCanDamage(1);
  var_b4266deed6dabccd thread damage::monitordamage(var_b4266deed6dabccd.health, "hithealth", &function_da61c39dbb372e36, &function_20cb798d997c185a, undefined, undefined);
  var_b4266deed6dabccd.var_b087cd196ed80b33 thread damage::monitordamage(var_b4266deed6dabccd.health, "hithealth", &function_41cb91d7985511b2, &function_b5101da94ae4797e, undefined, undefined, 1);
  namespace_38dab43635f9f620::function_3b554181b86df63c(var_b4266deed6dabccd);
  namespace_38dab43635f9f620::function_3b554181b86df63c(var_b4266deed6dabccd.var_b087cd196ed80b33);
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"arrival");
  wait 0.25;
  var_b4266deed6dabccd setscriptablepartstate(#"model", #"show");

  if(true) {
    var_b4266deed6dabccd.healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_529caa534628ad12");
    var_b4266deed6dabccd.var_24954f14e27b448d = 1;
    var_b4266deed6dabccd.var_7f36f7ec71efe8b1 = 1;
    var_b4266deed6dabccd val::set("show_healthbar", 1);
    namespace_f2acdc78e71b81d5::function_fe8a1246b153d8d9(var_b4266deed6dabccd);
  }

  earthquake(0.8, 1, var_b4266deed6dabccd.var_e3396bac71904702.origin, 1500);
  level thread function_999a1d585e26eb1a(var_b4266deed6dabccd);
}

function private function_5fa250c3c7d097eb(var_b4266deed6dabccd) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  current_angle = 0;
  var_1cef78ce4063dc8e = gettime();
  var_c910bf3474005992 = gettime();

  while(true) {
    var_c910bf3474005992 = gettime();
    var_485197559e458c74 = (var_c910bf3474005992 - var_1cef78ce4063dc8e) * 0.001;
    var_1cef78ce4063dc8e = gettime();
    current_angle = math::wrap(0, 360, current_angle + var_485197559e458c74 * var_b4266deed6dabccd.var_aa5f25a0d7e8777e);
    x = cos(current_angle) + var_b4266deed6dabccd.origin[0];
    y = sin(current_angle) + var_b4266deed6dabccd.origin[1];
    vector = (x, y, 0) - (var_b4266deed6dabccd.origin[0], var_b4266deed6dabccd.origin[1], 0);
    new_angles = vectortoangles(vector);
    var_b4266deed6dabccd.var_af412aa9eabc1d3a.angles = new_angles;
    waitframe();
  }
}

function private function_4b1c72faaf649ab1(var_b4266deed6dabccd, new_speed, immediate = 0) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");

  if(immediate) {
    var_b4266deed6dabccd.var_aa5f25a0d7e8777e = new_speed;
    return;
  }

  var_b98be413fcf64e12 = 0;
  var_a5cf3d3c65f1eb42 = var_b4266deed6dabccd.var_aa5f25a0d7e8777e;
  var_1cef78ce4063dc8e = gettime();
  var_c910bf3474005992 = gettime();

  while(var_b98be413fcf64e12 < 1) {
    var_c910bf3474005992 = gettime();
    var_485197559e458c74 = (var_c910bf3474005992 - var_1cef78ce4063dc8e) * 0.001;
    var_1cef78ce4063dc8e = gettime();
    var_b98be413fcf64e12 = clamp(var_b98be413fcf64e12 + level.var_75e5276e4a1f8b11.var_bba1031fe757f20f * var_485197559e458c74, 0, 1);
    var_b4266deed6dabccd.var_aa5f25a0d7e8777e = math::lerp(var_a5cf3d3c65f1eb42, new_speed, var_b98be413fcf64e12);
    waitframe();
  }
}

function private function_e0210c1df7b56db0(var_b4266deed6dabccd, amplitude, var_8317e8c0be30400b) {
  down_vector = anglestoup(var_b4266deed6dabccd.angles) * -1;
  var_b4266deed6dabccd bobbing(down_vector, amplitude, var_8317e8c0be30400b, 0);
}

function private function_999a1d585e26eb1a(var_b4266deed6dabccd, var_d99a2ec9a4766c80 = 1) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"hash_2ac776b6e383d923", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  function_34a79ffa4131c580(var_b4266deed6dabccd);
  var_b4266deed6dabccd.var_79827ec4f1b6d75b = 1;
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"hash_8e571c37fb87697b");
  var_ef2a788507219565 = level.var_75e5276e4a1f8b11.var_ec6788fe79287ded;

  if(var_d99a2ec9a4766c80) {
    var_e68e9287bacab052 = getanimlength(%ai_sat_locust_boss_totem_survived);
    var_b4266deed6dabccd thread animation::anim_single_solo(var_b4266deed6dabccd, "survived_anim");
    var_ef2a788507219565 = var_e68e9287bacab052;
  }

  var_b4266deed6dabccd setscriptablepartstate(#"mouth", #"active");
  var_b4266deed6dabccd.var_af412aa9eabc1d3a moveTo(var_b4266deed6dabccd.var_e3396bac71904702.attack_origin, level.var_75e5276e4a1f8b11.var_ec6788fe79287ded);
  wait var_ef2a788507219565;
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"shielded");

  if(var_b4266deed6dabccd.var_12aadf5d8bbfdafd) {
    destroynavobstacle(var_b4266deed6dabccd.var_12aadf5d8bbfdafd);
  }

  var_b4266deed6dabccd.var_a3d101d849023b5e = 1;
  level thread function_4b1c72faaf649ab1(var_b4266deed6dabccd, level.var_75e5276e4a1f8b11.var_ab6ea7048fa91057);
  var_b4266deed6dabccd thread animation::anim_loop_solo(var_b4266deed6dabccd, "idle_anim", "totem_end_looping_anim");
  wait level.var_75e5276e4a1f8b11.var_cdaa4ec20c2f50b9;
  level thread function_b3754c3e2aa8f7ff(var_b4266deed6dabccd);
}

function private function_b3754c3e2aa8f7ff(var_b4266deed6dabccd) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"hash_2ac776b6e383d923", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  var_b4266deed6dabccd.var_79827ec4f1b6d75b = 0;
  current_time = gettime();
  var_c41461b44d896a9 = current_time;

  while(true) {
    if(current_time >= var_c41461b44d896a9) {
      var_55f2f8f793daaa44 = var_b4266deed6dabccd function_ad41278692325e04();

      if(isDefined(var_55f2f8f793daaa44) && (var_55f2f8f793daaa44.var_a5c0e0d448eac5a3.size > 0 || var_55f2f8f793daaa44.var_91e30efadcb2814e.size > 0)) {
        var_b4266deed6dabccd.var_aa5f25a0d7e8777e = 0;
        var_b4266deed6dabccd notify(#"totem_end_looping_anim");
        var_b4266deed6dabccd thread animation::anim_loop_solo(var_b4266deed6dabccd, "attack_anim", "totem_end_looping_anim");
        var_b4266deed6dabccd setscriptablepartstate(#"body", #"attacking");
        function_c33af715ad711d93(var_b4266deed6dabccd, var_55f2f8f793daaa44);
        var_b4266deed6dabccd setscriptablepartstate(#"body", #"shielded");
        var_b4266deed6dabccd notify(#"totem_end_looping_anim");
        var_b4266deed6dabccd thread animation::anim_loop_solo(var_b4266deed6dabccd, "idle_anim", "totem_end_looping_anim");
        var_c41461b44d896a9 = gettime() + level.var_75e5276e4a1f8b11.var_4e3de08e6d773180 * 1000;
        level thread function_4b1c72faaf649ab1(var_b4266deed6dabccd, level.var_75e5276e4a1f8b11.var_ab6ea7048fa91057);
      }
    }

    waitframe();
    current_time = gettime();
  }
}

function private function_d87005c9dc77df4a(var_b4266deed6dabccd) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  var_b4266deed6dabccd.var_79827ec4f1b6d75b = 3;
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"damaged");
  var_b4266deed6dabccd setscriptablepartstate(#"mouth", #"damaged");
  var_b4266deed6dabccd.var_a3d101d849023b5e = 0;
  level thread namespace_dba99780c141b678::function_1cb2768d13bba36c(var_b4266deed6dabccd.var_6f190c31d961897e);
  level thread namespace_dba99780c141b678::function_83106865d7d82433(var_b4266deed6dabccd.var_6f190c31d961897e);

  if(!var_b4266deed6dabccd.var_12aadf5d8bbfdafd) {
    var_1ee22348ced85e75 = utility::drop_to_ground(var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8);
    var_8416c4f108867070 = getclosestpointonnavmesh(var_1ee22348ced85e75);

    if(isDefined(var_8416c4f108867070)) {
      var_b4266deed6dabccd.var_12aadf5d8bbfdafd = createnavobstaclebybounds(var_8416c4f108867070, (level.var_75e5276e4a1f8b11.var_61348c2179989c2b, level.var_75e5276e4a1f8b11.var_61348c2179989c2b, level.var_75e5276e4a1f8b11.var_61348c2179989c2b), (0, 0, 0));
    }
  }

  level thread function_4b1c72faaf649ab1(var_b4266deed6dabccd, level.var_75e5276e4a1f8b11.var_26c30ad8feba0f40);
  utility::delaythread(0.5, &function_e1959c10bff79472, var_b4266deed6dabccd);
  var_b4266deed6dabccd animation::anim_single_solo(var_b4266deed6dabccd, "death_anim");
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"falling");
  var_4ec03c59fe015016 = getplayersinradius(var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8, 125);

  foreach(player in var_4ec03c59fe015016) {
    var_f33f8b9259fbb7e9 = vectornormalize2(player.origin - var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8);
    player knockback(var_f33f8b9259fbb7e9, 300, 1);
  }

  var_b4266deed6dabccd.var_af412aa9eabc1d3a moveTo(var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8, level.var_75e5276e4a1f8b11.var_bd77f82a3b414985, level.var_75e5276e4a1f8b11.var_bd77f82a3b414985, 0);
  wait level.var_75e5276e4a1f8b11.var_bd77f82a3b414985;
  earthquakeadvanced(0.6, 0.4, 0.2, 1, var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8, 150, 250, 800);
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"vulnerable");
  var_b4266deed6dabccd setscriptablepartstate(#"mouth", #"inactive");
  var_b4266deed6dabccd thread animation::anim_loop_solo(var_b4266deed6dabccd, "vulnerable_anim", "totem_end_looping_anim");
  level thread function_5408c6348260a62c(var_b4266deed6dabccd);
}

function private function_5408c6348260a62c(var_b4266deed6dabccd) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  var_b4266deed6dabccd.var_79827ec4f1b6d75b = 2;
  end_time_ms = gettime() + level.var_75e5276e4a1f8b11.var_c0583c1dc7dafd4a * 1000;
  var_bf1316595b384341 = var_b4266deed6dabccd.var_cce7c67ea2da8902;
  var_ab8007f32d8a3abe = var_b4266deed6dabccd.var_cce7c67ea2da8902;
  max_health = var_b4266deed6dabccd.var_d165d33ad4f00e17;

  for(var_29981fa0df263ac7 = 0; gettime() < end_time_ms && var_29981fa0df263ac7 < 35; var_29981fa0df263ac7 = (var_bf1316595b384341 - var_ab8007f32d8a3abe) / max_health * 100) {
    waitframe();
    var_ab8007f32d8a3abe = var_b4266deed6dabccd.var_cce7c67ea2da8902;
  }

  earthquake(0.2, 5, var_b4266deed6dabccd.var_e3396bac71904702.origin, 1000);
  level thread namespace_dba99780c141b678::function_e4a55a8bbcdb46d2(var_b4266deed6dabccd.var_6f190c31d961897e);

  foreach(var_1ec2f33d88b5ac82 in var_b4266deed6dabccd.var_5c69e153a78b5603) {
    level namespace_dba99780c141b678::function_efe887b9ff2ba515(var_1ec2f33d88b5ac82, var_b4266deed6dabccd.var_e3396bac71904702.var_5bcb0dbf42a77a2f);
  }

  wait level.var_75e5276e4a1f8b11.var_6262c9cb60865814;
  var_b4266deed6dabccd notify(#"hash_8605d6042f978810");
  var_b4266deed6dabccd notify(#"totem_end_looping_anim");
  level thread function_999a1d585e26eb1a(var_b4266deed6dabccd);
}

function private function_c33af715ad711d93(var_b4266deed6dabccd, var_55f2f8f793daaa44) {
  var_b4266deed6dabccd endon(#"hash_6fc8a92bfa8c5162", #"hash_2ac776b6e383d923", #"death");
  level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b endon(#"death");
  var_b4266deed6dabccd.var_31854a9e29e8d2d = 1;

  if(var_55f2f8f793daaa44.var_a5c0e0d448eac5a3.size > 0 && var_b4266deed6dabccd.var_e3396bac71904702.var_2c0370cc2a017273) {
    forward = anglesToForward(var_b4266deed6dabccd.angles);
    var_82baa9f52fa5ace3 = undefined;
    var_12836d875b26b7d0 = undefined;

    foreach(var_1ec2f33d88b5ac82 in var_b4266deed6dabccd.var_5c69e153a78b5603) {
      dir = vectornormalize2(var_1ec2f33d88b5ac82.var_94a00c357c1e5bf6 - var_b4266deed6dabccd.origin);
      dot = vectordot(forward, dir);

      if(!isDefined(var_82baa9f52fa5ace3) || dot > var_82baa9f52fa5ace3) {
        var_82baa9f52fa5ace3 = dot;
        var_12836d875b26b7d0 = var_1ec2f33d88b5ac82;
      }
    }

    level namespace_dba99780c141b678::function_26253d69242f4e39(var_12836d875b26b7d0, var_b4266deed6dabccd.var_e3396bac71904702.var_223560e58b2f604b);
  } else {
    foreach(target in var_55f2f8f793daaa44.var_91e30efadcb2814e) {
      if(isalive(target)) {
        level thread namespace_dba99780c141b678::function_69abb74070b91d7d(var_b4266deed6dabccd.origin, target.origin, 180, undefined, var_b4266deed6dabccd.var_e3396bac71904702.var_bae00710b0d53b55, var_b4266deed6dabccd.var_e3396bac71904702.var_f70ad6bd851af416);
      }
    }
  }

  wait 1;
  var_b4266deed6dabccd.var_31854a9e29e8d2d = 0;
}

function private function_3f4621c62e11e4cf(projectile) {
  level endon(#"game_ended");
  wait 0.5;

  if(isDefined(projectile)) {
    projectile setmagicgrenadecollision(1);
  }
}

function private function_41cb91d7985511b2(damage_data) {}

function private function_f2d271c052291830(damage_data) {
  if(isDefined(function_f02c63b99c9614c9([%"sat_pi_alcor_mp", %"sat_sl_crossbow_mp"], damage_data.objweapon.basenamehash))) {
    return 0;
  }

  if(damage::isprojectiledamage(damage_data.meansofdeath) && damage_data.objweapon.basenamehash == % "sat_ww_locust_fireball") {
    return level.var_75e5276e4a1f8b11.var_9918d54d06ba0381;
  }

  if(damage_data.objweapon.basenamehash == % "sat_monkey_bomb_zm") {
    return level.var_75e5276e4a1f8b11.var_7f012f2bf3e0d457;
  }

  if(damage_data.objweapon.classname == "rocketlauncher") {
    return level.var_75e5276e4a1f8b11.var_7f012f2bf3e0d457;
  }

  if(damage_data.objweapon.basenamehash == % "sat_ks_warmachine") {
    return level.var_75e5276e4a1f8b11.var_7f012f2bf3e0d457;
  }

  if(damage_data.meansofdeath == "MOD_IMPACT" && (damage_data.objweapon.basenamehash == % "sat_molotov_zm" || damage_data.objweapon.basenamehash == % "sat_thermobaric_grenade_zm")) {
    return level.var_75e5276e4a1f8b11.var_9918d54d06ba0381;
  }

  if(damage_data.objweapon.classname == "grenade" && damage_data.objweapon.damagemodcategory == #"lethal") {
    return level.var_75e5276e4a1f8b11.var_9918d54d06ba0381;
  }

  if(damage_data.objweapon.classname == "grenade" && (damage_data.meansofdeath == "MOD_RIFLE_BULLET" || damage_data.meansofdeath == "MOD_GRENADE")) {
    return level.var_75e5276e4a1f8b11.var_9918d54d06ba0381;
  }

  return 0;
}

function private function_b5101da94ae4797e(damage_data) {
  var_f4552db20dab87d9 = function_f2d271c052291830(damage_data);
  var_b4266deed6dabccd = self getlinkedparent();

  if(var_f4552db20dab87d9 > 0) {
    if(isent(var_b4266deed6dabccd)) {
      if(var_b4266deed6dabccd.var_cefcbfb3f61790f2 && var_b4266deed6dabccd.var_a3d101d849023b5e) {
        level thread function_3e76c43fcaa708b5(var_b4266deed6dabccd);

        if(isPlayer(damage_data.attacker)) {
          level utility::delaythread(1.5, &zombie_boss_virgil::function_9c386609d0280bef, #"hash_86909eb757109d3b", damage_data.attacker);
        }

        if(isent(damage_data.inflictor) && damage_data.objweapon.classname == "grenade") {
          damage_data.inflictor delete();
        }

        damage = var_b4266deed6dabccd.var_d165d33ad4f00e17 * 0;
        var_b4266deed6dabccd dodamage(damage, damage_data.point, damage_data.attacker, self, "MOD_EXPLOSIVE", undefined, "torso_upper", undefined);
      }
    }
  }

  return false;
}

function private function_da61c39dbb372e36(damage_data) {
  level thread function_57226a48c21fffa4(self);
}

function private function_20cb798d997c185a(damage_data) {
  var_4346ca48d4b756d8 = damage_data.damage;
  var_d813b41229ff5a22 = !self.var_cefcbfb3f61790f2;

  if(self.var_cefcbfb3f61790f2 && damage_data.inflictor != self.var_b087cd196ed80b33) {
    var_4346ca48d4b756d8 = 0;
  } else {
    dmg_struct = zombie_damage::function_a587aa40426102e2(damage_data.inflictor, damage_data.attacker, var_4346ca48d4b756d8, damage_data.idflags, damage_data.meansofdeath, damage_data.objweapon, damage_data.point, damage_data.direction_vec, undefined, undefined, undefined, damage_data.partname, damage_data.objweapon);
    dmg_struct.biscritical = var_d813b41229ff5a22;
    dmg_struct.idamage = zombie_damage::function_cef159ba09a96f98(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_40c3998760e0b954(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_e01c2c6191f04821(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_5fc0f527cde63905(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_b9821f08dcbdc9d0(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_881dfa87252ee0ea(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_579261f41dfd0572(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_e20f670a9518dbc0(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_e06f2d26a28d8093(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_fe961b174c288da0(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_6da586fdebc81509(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_87aebf397086e82f(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_920710da910e04e8(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_eb7d5e5b35444c8b(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_a5d75273b1b77ffb(dmg_struct);
    dmg_struct.idamage = zombie_damage::function_23f0f83c55de1ad(dmg_struct);
    dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_d88a837a90276739;

    if(isPlayer(damage_data.attacker) && damage_data.attacker insta_kill::function_4973a0d86adad049()) {
      dmg_struct.idamage *= powerups::function_f8915bbacc690486("insta_kill").var_a32268be2724adb6;
    }

    if(weapon::iswonderweapon(damage_data.objweapon)) {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_85af1c5c08d7d77b;
    }

    if(damage_data.objweapon.basenamehash == % "dark_flare_zm") {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_b84f1583db1995b4;
    } else if(isDefined(function_f02c63b99c9614c9([%"sat_pi_timir_mp", %"sat_dm_kara_mp", %"sat_sl_crossbow_explosive_bolt_pap", %"sat_sh_shepherd_mp"], damage_data.objweapon.basenamehash))) {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_515df4984d8d2ea7;
    } else if(damage_data.objweapon.basenamehash == % "sat_ww_locust_fireball") {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_8d3fc913cc53a7ff;
    } else if(damage_data.objweapon.basenamehash == % "sat_ww_raygunmark2_mp") {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_4fc96a187500c041;
    } else if(damage_data.objweapon.basenamehash == % "sat_ar_heron_mp") {
      dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_39b7cffbe2c75833;
    }

    var_55410e3e708e7b86 = damage_data.objweapon function_c865f1d40dba73a3();
    weaponname = weapon::getweaponrootname(damage_data.objweapon);
    weapongroup = weapon::weapongroupmap(weaponname);

    switch (var_55410e3e708e7b86) {
      case 1:
        if(weapongroup == "weapon_shotgun") {
          dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_b90963cfc1fc678f;
        }

        break;
      case 5:
        dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_b90963cfc1fc678f;
        break;
    }

    if(utility::issharedfuncdefined(#"zombie", #"get_pap_level") && isDefined(dmg_struct.objweapon) && isPlayer(dmg_struct.eattacker)) {
      paplevel = dmg_struct.eattacker namespace_9d8e359c3b1041e5::function_1d4087075103b248(dmg_struct.objweapon);

      if(paplevel >= 4) {
        dmg_struct.idamage *= level.var_75e5276e4a1f8b11.var_fe03d68e7bc930b6;
      }
    }

    var_4346ca48d4b756d8 = dmg_struct.idamage;
  }

  var_e7332ab6624bf63 = function_f2d271c052291830(damage_data);

  if(self.var_cefcbfb3f61790f2 && var_e7332ab6624bf63 > 0) {
    var_75e4272f9fbf46c6 = 1;
  }

  if(!var_75e4272f9fbf46c6 && gettime() - self.var_4c43473c600fd24 > level.var_75e5276e4a1f8b11.var_2dd4de6be4389c86 * 1000 && damage_data.inflictor != self.var_b087cd196ed80b33) {
    mp_agent_damage::function_eb8ba16055d6da7c(damage_data.attacker, self, "none", damage_data.meansofdeath, damage_data.objweapon, var_4346ca48d4b756d8, damage_data.point, self.var_cefcbfb3f61790f2, undefined, var_d813b41229ff5a22, 0);
  }

  self.var_cce7c67ea2da8902 -= var_4346ca48d4b756d8;
  return var_4346ca48d4b756d8;
}

function private function_cad8d064fb3cc2ac(eattacker, smeansofdeath, shitloc) {
  return true;
}

function function_c95130b888701f01(params) {
  foreach(var_b4266deed6dabccd in level.var_75e5276e4a1f8b11.var_53d215ec8142a66b) {
    level thread function_57226a48c21fffa4(var_b4266deed6dabccd);
  }
}

function private function_57226a48c21fffa4(var_b4266deed6dabccd) {
  level endon(#"game_ended");
  var_b4266deed6dabccd endon(#"death");
  var_b4266deed6dabccd notify(#"hash_6fc8a92bfa8c5162");
  level.var_75e5276e4a1f8b11.var_4371ad3108375f65[level.var_75e5276e4a1f8b11.var_4371ad3108375f65.size] = var_b4266deed6dabccd.var_e3396bac71904702;
  level thread namespace_dba99780c141b678::function_1cb2768d13bba36c(var_b4266deed6dabccd.var_6f190c31d961897e);
  level thread namespace_dba99780c141b678::function_e4a55a8bbcdb46d2(var_b4266deed6dabccd.var_6f190c31d961897e);
  namespace_38dab43635f9f620::function_98e315ce70ff7faf(var_b4266deed6dabccd);

  if(var_b4266deed6dabccd.var_b087cd196ed80b33) {
    namespace_38dab43635f9f620::function_98e315ce70ff7faf(var_b4266deed6dabccd.var_b087cd196ed80b33);
    var_b4266deed6dabccd.var_b087cd196ed80b33 delete();
  }

  if(var_b4266deed6dabccd.var_12aadf5d8bbfdafd) {
    destroynavobstacle(var_b4266deed6dabccd.var_12aadf5d8bbfdafd);
  }

  if(true) {
    namespace_f2acdc78e71b81d5::function_4e46258837da5995(var_b4266deed6dabccd);
  }

  var_b4266deed6dabccd thread animation::anim_single_solo(var_b4266deed6dabccd, "death_anim");
  wait level.var_75e5276e4a1f8b11.var_7242ed3fe62a0bdf;
  var_b4266deed6dabccd setscriptablepartstate(#"body", #"death");
  var_a0b4ec45dcb2c280 = spawnscriptable(%"sat_zombie_virgil_totem_death", var_b4266deed6dabccd.origin);
  utility::delaythread(2, &function_8fe09b3b7376ad2f, var_a0b4ec45dcb2c280);
  player_count = level.players.size;
  var_578c44e2bcc038d5 = math::lerp_fraction(1, 4, player_count);
  var_15190186ad7ea77 = function_b25817cae82671d3(math::lerp(5, 9, var_578c44e2bcc038d5));

  if(level.var_75e5276e4a1f8b11.var_f86d826c2d71c567) {
    spawnoptions = common_item::function_65c7b093a7001815(var_b4266deed6dabccd.origin);
    spawnoptions.var_8d4f327170228364 = 0;
    spawnoptions.dropradiusscale = 1.15;
    level thread common_item::function_38cde6a6acb68ea6(level.var_75e5276e4a1f8b11.var_4f5ab93dc94c9b64, var_15190186ad7ea77, spawnoptions);
  }

  function_38f37d7bd00b3e41(var_b4266deed6dabccd);
}

function private function_8fe09b3b7376ad2f(var_a0b4ec45dcb2c280) {
  var_a0b4ec45dcb2c280 freescriptable();
}

function private function_38f37d7bd00b3e41(var_b4266deed6dabccd) {
  level thread callback::callback(#"hash_d734f5978951ec2a", {
    #var_674f6d2b24e78089: level.var_75e5276e4a1f8b11.var_53d215ec8142a66b.size - 1, #var_b4266deed6dabccd: var_b4266deed6dabccd
  });

  if(isDefined(var_b4266deed6dabccd)) {
    var_b4266deed6dabccd delete();
  }

  level.var_75e5276e4a1f8b11.var_53d215ec8142a66b = function_5713d46873b29625(level.var_75e5276e4a1f8b11.var_53d215ec8142a66b);

  if(level.var_75e5276e4a1f8b11.var_53d215ec8142a66b.size == 0 && level callback::exists("on_zombie_ai_killed", &function_2d7437304efd638)) {
    level callback::remove("on_zombie_ai_killed", &function_2d7437304efd638);
  }
}

function private function_dc420a02edf575a5(var_e3396bac71904702) {
  var_b4266deed6dabccd = spawn("script_model", var_e3396bac71904702.attack_origin);
  var_b4266deed6dabccd setModel("sat_zm_virgil_totem_head_01_anim");
  var_b4266deed6dabccd.var_e3396bac71904702 = var_e3396bac71904702;
  var_b4266deed6dabccd.angles = var_e3396bac71904702.angles;
  var_b4266deed6dabccd.id = var_e3396bac71904702.id;
  var_b4266deed6dabccd.var_3ee7b21562594553 = var_e3396bac71904702.var_3ee7b21562594553;
  var_b4266deed6dabccd.var_c218cae00ebbcbe2 = var_e3396bac71904702.var_c218cae00ebbcbe2;
  var_b4266deed6dabccd.var_5c69e153a78b5603 = var_e3396bac71904702.var_5c69e153a78b5603;
  var_b4266deed6dabccd.var_1fb389d79161bb42 = undefined;
  var_b4266deed6dabccd.var_4c43473c600fd24 = gettime();
  var_b4266deed6dabccd.var_aa5f25a0d7e8777e = 0;
  var_b4266deed6dabccd forcenetfieldhighlod(1);
  var_b4266deed6dabccd.var_79827ec4f1b6d75b = undefined;
  var_b4266deed6dabccd setCanDamage(0);
  var_b4266deed6dabccd solid();
  var_b4266deed6dabccd.var_31854a9e29e8d2d = 0;
  var_b4266deed6dabccd.aicategory = "hvt";
  var_b4266deed6dabccd.var_6f190c31d961897e = {
    #radius: level.var_75e5276e4a1f8b11.var_a8321ef5c8e9afbf, #origin: var_b4266deed6dabccd.var_e3396bac71904702.var_b8dd4a6b8e3704c8
  };
  var_b4266deed6dabccd.var_a3d101d849023b5e = 0;
  var_b4266deed6dabccd useanimtree(#animtree);
  var_b4266deed6dabccd.animname = "virgil_totem";
  var_b4266deed6dabccd.var_a3e72f2b6e328966 = 6;
  var_b4266deed6dabccd.var_be089c77e1eaac30 = &function_cad8d064fb3cc2ac;
  var_b4266deed6dabccd.var_e3396bac71904702.var_9a43692b92416fcc.var_b9473e43c05d2a07 = var_b4266deed6dabccd;
  var_b4266deed6dabccd.var_e3396bac71904702.var_5bcb0dbf42a77a2f.var_b9473e43c05d2a07 = var_b4266deed6dabccd;
  var_b4266deed6dabccd.var_e3396bac71904702.var_223560e58b2f604b.var_b9473e43c05d2a07 = var_b4266deed6dabccd;
  var_b4266deed6dabccd.var_e3396bac71904702.var_bae00710b0d53b55.var_b9473e43c05d2a07 = var_b4266deed6dabccd;
  var_cbba44f9f1298311 = var_b4266deed6dabccd gettagorigin("tag_mouth");
  var_b4266deed6dabccd.var_b087cd196ed80b33 = utility::spawn_model("tag_origin", var_cbba44f9f1298311, undefined, undefined, level.var_75e5276e4a1f8b11.var_3a0cfe60c8d9c936);
  var_b4266deed6dabccd.var_b087cd196ed80b33 setCanDamage(0);
  var_b4266deed6dabccd.var_b087cd196ed80b33 solid();
  var_b4266deed6dabccd.var_b087cd196ed80b33 setmoverantilagged(1);
  var_b4266deed6dabccd.var_b087cd196ed80b33 setModel("sat_zombie_virgil_totem_mouth");
  var_b4266deed6dabccd.var_b087cd196ed80b33 linkTo(var_b4266deed6dabccd, "tag_mouth");
  var_b4266deed6dabccd.var_b087cd196ed80b33 linkTo(var_b4266deed6dabccd, "tag_mouth", (0, -32, -15), (0, 0, 0));
  var_b4266deed6dabccd.var_b087cd196ed80b33.var_52ef8bffea74c6cb = 1;
  round_number = level.var_75e5276e4a1f8b11.var_e919bed0c1d0ed1b zombie_utils::function_4bf8f8029470b1a();
  var_b8a0a5878108a36f = namespace_9d8e359c3b1041e5::function_bb9b98eb7368a15a("health_zombie_boss_virgil_totem", round_number);
  var_b4266deed6dabccd.health = int(var_b8a0a5878108a36f);
  var_b4266deed6dabccd.maxhealth = var_b4266deed6dabccd.health;
  var_b4266deed6dabccd.var_cce7c67ea2da8902 = var_b4266deed6dabccd.health;
  var_b4266deed6dabccd.var_d165d33ad4f00e17 = var_b4266deed6dabccd.maxhealth;
  callback::callback(#"hash_293bd578dad314b7", {
    #var_b4266deed6dabccd: var_b4266deed6dabccd
  });
  return var_b4266deed6dabccd;
}

function private function_874e3394297dfec9(var_acbfdd783fdb6007 = 0) {
  if(level.var_75e5276e4a1f8b11.var_4371ad3108375f65.size > 0) {
    if(!var_acbfdd783fdb6007 && isDefined(level.var_75e5276e4a1f8b11.var_ff3d96238a23d82a) && isDefined(function_f02c63b99c9614c9(level.var_75e5276e4a1f8b11.var_4371ad3108375f65, level.var_75e5276e4a1f8b11.var_ff3d96238a23d82a))) {
      var_e3396bac71904702 = level.var_75e5276e4a1f8b11.var_ff3d96238a23d82a;
    } else {
      var_e3396bac71904702 = utility::array_random(level.var_75e5276e4a1f8b11.var_4371ad3108375f65);
    }

    level.var_75e5276e4a1f8b11.var_4371ad3108375f65 = arrayremove(level.var_75e5276e4a1f8b11.var_4371ad3108375f65, var_e3396bac71904702);
    return var_e3396bac71904702;
  }

  assertmsg("<dev string:x63>");
}

function private function_ad41278692325e04() {
  var_a5c0e0d448eac5a3 = [];
  var_91e30efadcb2814e = [];
  alive_players = utility::get_alive_players(0);

  if(alive_players.size > 0) {
    foreach(player in alive_players) {
      if(player bgb::is_enabled("idle_eyes")) {
        continue;
      }

      if(player zombie_boss_virgil::function_3ab1eacb268ed911()) {
        continue;
      }

      var_192f3db110841b25 = anglesToForward(self.angles);
      var_4210be4b325a03a9 = vectornormalize2(player.origin - self.origin);
      dot_product = vectordot(var_192f3db110841b25, var_4210be4b325a03a9);

      if(ispointinvolume(player.origin, self.var_3ee7b21562594553) && dot_product >= level.var_75e5276e4a1f8b11.var_19385bc8b7341373) {
        var_a5c0e0d448eac5a3[var_a5c0e0d448eac5a3.size] = player;
      }

      if(var_91e30efadcb2814e.size == 0 && ispointinvolume(player.origin, self.var_c218cae00ebbcbe2) && dot_product >= level.var_75e5276e4a1f8b11.var_19385bc8b7341373) {
        var_91e30efadcb2814e[var_91e30efadcb2814e.size] = player;
      }
    }
  }

  return {
    #var_91e30efadcb2814e: var_91e30efadcb2814e, #var_a5c0e0d448eac5a3: var_a5c0e0d448eac5a3
  };
}

function private function_34a79ffa4131c580(var_b4266deed6dabccd) {
  var_b4266deed6dabccd.var_cefcbfb3f61790f2 = 1;
  var_b4266deed6dabccd.var_b087cd196ed80b33 setCanDamage(1);
  var_b4266deed6dabccd.var_b087cd196ed80b33 solid();
}

function private function_e1959c10bff79472(var_b4266deed6dabccd) {
  var_b4266deed6dabccd.var_cefcbfb3f61790f2 = 0;
  var_b4266deed6dabccd.var_b087cd196ed80b33 setCanDamage(0);
  var_b4266deed6dabccd.var_b087cd196ed80b33 notsolid();
}

function private function_94c57584641d3b73(params) {
  if(isarray(level.var_75e5276e4a1f8b11.var_53d215ec8142a66b) && level.var_75e5276e4a1f8b11.var_53d215ec8142a66b.size > 0) {
    var_36e57bcc63359ea3 = [];

    foreach(var_1cd2789fa62fec17 in level.var_75e5276e4a1f8b11.var_53d215ec8142a66b) {
      var_36e57bcc63359ea3[var_36e57bcc63359ea3.size] = var_1cd2789fa62fec17;
    }

    if(var_36e57bcc63359ea3.size > 0) {
      return utility::function_54fdde0a73217354(var_36e57bcc63359ea3, 0, 1);
    }
  }
}

function private function_2d7437304efd638(params) {}

function private function_3e76c43fcaa708b5(var_b4266deed6dabccd) {
  var_b4266deed6dabccd notify(#"hash_2ac776b6e383d923");
  var_b4266deed6dabccd notify(#"totem_end_looping_anim");
  level thread function_d87005c9dc77df4a(var_b4266deed6dabccd);
}

function private function_c274b627f00bf402() {
  devgui::function_9082edeb5db93280("<dev string:x8b>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xc3>", "<dev string:xcf>", &function_8f03a8ff03d4f680);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xe5>", "<dev string:xfa>", &function_fc8e3b8b4f0324c9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x10f>", "<dev string:x11f>", &function_c95130b888701f01);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12f>", "<dev string:x142>", &function_166eeb4b4dc68345);
  devgui::function_77df7fe7dd273e10();
  level thread function_7767a28b34c55fd1();
}

function private function_c66b6438ef4c7426() {
  var_2cbbafcedbe952f2 = undefined;
  var_9e8400b810372b0e = undefined;

  foreach(var_1cd2789fa62fec17 in level.var_75e5276e4a1f8b11.var_53d215ec8142a66b) {
    current_distance = distance(var_1cd2789fa62fec17.origin, level.players[0].origin);

    if(!isDefined(var_9e8400b810372b0e) || var_9e8400b810372b0e > current_distance) {
      var_9e8400b810372b0e = current_distance;
      var_2cbbafcedbe952f2 = var_1cd2789fa62fec17;
    }
  }

  return var_2cbbafcedbe952f2;
}

function private function_fc8e3b8b4f0324c9() {
  var_2cbbafcedbe952f2 = function_c66b6438ef4c7426();
  level thread function_3e76c43fcaa708b5(var_2cbbafcedbe952f2);
}

function private function_166eeb4b4dc68345() {
  var_2cbbafcedbe952f2 = function_c66b6438ef4c7426();
  level thread function_57226a48c21fffa4(var_2cbbafcedbe952f2);
}

function private function_7767a28b34c55fd1() {
  self notify(#"hash_9f82d67ed20281f1");
  self endon(#"hash_9f82d67ed20281f1");
  level endon(#"game_ended");

  while(true) {
    level.var_75e5276e4a1f8b11.var_16aed486b51de962 = getdvarfloat(@ "hash_391ea7de00981303", 0.4);
    level.var_75e5276e4a1f8b11.var_6504ba95a766934e = getdvarfloat(@ "hash_6cc37cd6b349872f", -25);
    level.var_75e5276e4a1f8b11.var_1ef53774075c6625 = getdvarfloat(@ "hash_35ad3a40b1f347fe", 0.8);
    level.var_75e5276e4a1f8b11.var_bba1031fe757f20f = getdvarint(@ "hash_17b656ad7861265e", 3);
    level.var_75e5276e4a1f8b11.var_ab6ea7048fa91057 = getdvarint(@ "hash_d1fffb30e45ebf8a", 200);
    level.var_75e5276e4a1f8b11.var_26c30ad8feba0f40 = getdvarint(@ "hash_a8bd886f6417cab5", 0);
    level.var_75e5276e4a1f8b11.var_ef775f69d1802043 = getdvarint(@ "hash_e39d42c297e65cc6", 100);
    level.var_75e5276e4a1f8b11.var_9be65b5fa362b286 = getdvarfloat(@ "hash_5387e79c5be71d2b", 0);
    level.var_75e5276e4a1f8b11.var_61348c2179989c2b = getdvarint(@ "hash_f04523cc855b17fa", 50);
    level.var_75e5276e4a1f8b11.var_6babdcec0565b9a1 = getdvarint(@ "hash_bf938375ed184e2e", 20);
    level.var_75e5276e4a1f8b11.var_d3bb580e2a1cb8ee = getdvarint(@ "hash_940975a3b07e2afb", 600);
    level.var_75e5276e4a1f8b11.var_f9293ad7dc46d0d6 = getdvarfloat(@ "hash_7dc8ff150ca7725", 0.5);
    level.var_75e5276e4a1f8b11.var_53c3797ee4ee8a96 = getdvarfloat(@ "hash_b957a84710378761", 30);
    level.var_75e5276e4a1f8b11.var_834dea8c9b87bd5a = getdvarfloat(@ "hash_433af5c7520abc91", 5);
    level.var_75e5276e4a1f8b11.var_ec6788fe79287ded = getdvarfloat(@ "hash_183f187d01b72eda", 1);
    level.var_75e5276e4a1f8b11.var_cdaa4ec20c2f50b9 = getdvarfloat(@ "hash_c7a4473f2536045e", 2);
    level.var_75e5276e4a1f8b11.var_4510b2bdf4c27aeb = getdvarint(@ "hash_a39358cfccc28450", 3);
    level.var_75e5276e4a1f8b11.var_a8321ef5c8e9afbf = getdvarint(@ "hash_89505b93daf78708", 800);
    level.var_75e5276e4a1f8b11.var_bd77f82a3b414985 = getdvarfloat(@ "hash_e055ddd28df2cf48", 0.2);
    level.var_75e5276e4a1f8b11.var_c0583c1dc7dafd4a = getdvarfloat(@ "hash_e0cab20e9196a919", 8);
    level.var_75e5276e4a1f8b11.var_4e3de08e6d773180 = getdvarfloat(@ "hash_d7ae596041445629", 1);
    level.var_75e5276e4a1f8b11.var_1c763439b7d315c0 = getdvarint(@ "hash_853e74165ec0150b", 50);
    level.var_75e5276e4a1f8b11.var_d11e6920d8b4caf8 = getdvarint(@ "hash_3a59d6f185ca0599", 50);
    level.var_75e5276e4a1f8b11.var_5b0e847774790aca = getdvarfloat(@ "hash_fc5328f6a4161b2d", 0.2);
    level.var_75e5276e4a1f8b11.var_9097b1a7194c3fbc = getdvarint(@ "hash_bb9fb672c65263b7", 7);
    level.var_75e5276e4a1f8b11.var_6f18f3448e0dfc6a = getdvarfloat(@ "hash_35a6bd486273c8ef", 0.25);
    level.var_75e5276e4a1f8b11.var_e8459dba1502ee07 = getdvarint(@ "hash_747a4300152d4c5a", 25);
    level.var_75e5276e4a1f8b11.var_ce8ef4db4edfa997 = getdvarint(@ "hash_a9da3c4ea869a49a", 650);
    level.var_75e5276e4a1f8b11.var_9918d54d06ba0381 = getdvarint(@ "hash_299d840acfbf78e3", 10);
    level.var_75e5276e4a1f8b11.var_7f012f2bf3e0d457 = getdvarint(@ "hash_5c91fc6f626b549f", 20);
    level.var_75e5276e4a1f8b11.var_2dd4de6be4389c86 = getdvarfloat(@ "hash_67776556260f81e4", 1);
    level.var_75e5276e4a1f8b11.var_757cb3098b2a5df = getdvarfloat(@ "hash_c5b940b5660516da", 16);
    level.var_75e5276e4a1f8b11.var_16bd8fedc9b59f9d = getdvarfloat(@ "hash_111adc4cdfae63c6", 4);
    wait 0.5;
  }
}

# /