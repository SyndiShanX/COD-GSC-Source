/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_round_spawning.gsc
*******************************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\mp\overlord.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\systems\agent_manager.gsc;
#using scripts\mp\zm\spawners\zone_spawner.gsc;
#using script_353e34c229ca1589;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_4bf223434bdc0646;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\spawners\agent_spawner.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7ebf3468c1644f46;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\status_effects\status_effects;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\agents\agent_utility;

#namespace zm_round_spawning;

function function_faefd1f0f84ea4a5() {
  if(!isDefined(level.var_918358ca7e641ab2)) {
    level.var_918358ca7e641ab2 = &function_a7a5164e5196f1b7;
  }

  utility::flag_init("zm_round_spawning_init_data_done");
  var_5c736a1de5435dc2 = spawnStruct();
  var_5c736a1de5435dc2.var_f374ba2d1651228a = 1;
  var_5c736a1de5435dc2.var_35b424aba022d253 = 0;
  var_5c736a1de5435dc2.movespeedmultiplier = 4;
  var_5c736a1de5435dc2.movespeedoffset = 35;
  var_5c736a1de5435dc2.var_7df4ab89b6bd7bd6 = 0;
  var_5c736a1de5435dc2.var_3d4f61bfa1003fcd = 0;
  var_5c736a1de5435dc2.var_59c4f3931d764b9c = 0;
  var_5c736a1de5435dc2.var_3dc3592654238f63 = 0;
  var_5c736a1de5435dc2.var_a07b129aac45da61 = 0;
  var_5c736a1de5435dc2.var_939db9ccafac43a7 = [];
  var_5c736a1de5435dc2.var_324c4d9ffb7372af = [];
  var_5c736a1de5435dc2.var_b730d8849849a3b2 = [];
  var_5c736a1de5435dc2.var_5c8829ccd69f3862 = 0;
  var_5c736a1de5435dc2.var_bb3be8e0341ae1eb = [];
  var_5c736a1de5435dc2.specialroundspawns = [];
  var_5c736a1de5435dc2.var_6204b965e4b41b56 = [];
  var_5c736a1de5435dc2.var_ffd1e6c992abef73 = [];
  var_5c736a1de5435dc2.var_90e1d244c1410109 = [];
  var_5c736a1de5435dc2.var_883bfe37c0fd93a3 = [];
  var_5c736a1de5435dc2.state = 0;
  level.var_d24e66b3dd54be4a = [1: "zombie_methone", 0: "zombie_hellhound"];
  level.var_a009ab14ee0d3223 = var_5c736a1de5435dc2;
  level.var_7b337816c6b398df = &function_dea06a34aeea707d;
  level.var_d294be5cdc3a6077 = &function_dc38a7b6d572496f;
  level.var_768953ff5aba4257 = &function_350ae5b344b92adb;
  level.var_276a6abf9e419a7a = &function_eac31e771f56391a;
  level.var_c078bdf00f887d4b = &function_731e9691bd12b58f;
  utility::flag_wait_or_timeout("round_spawning_bundle_set", 0.1);
  var_8593f17418a81b6e = "zmroundspawning:zm_t10_base_round_spawning";

  if(isDefined(level.var_fc24bbdd34d2b120)) {
    var_8593f17418a81b6e = level.var_fc24bbdd34d2b120;
  }

  if(isDefined(level.var_edd2cdda7ab7ec0)) {
    var_8593f17418a81b6e = level.var_edd2cdda7ab7ec0;
  }

  thread function_8e3fb9cafdfec49c(var_8593f17418a81b6e);

  if(getdvarint(@ "hash_d2852a591ce94742", 1) > 0) {
    level thread function_102a55f4418637b1();

    if(!level callback::exists("on_zombie_ai_killed", &function_1451667b00ffb21d)) {
      level callback::add("on_zombie_ai_killed", &function_1451667b00ffb21d);
    }

    level callback::add("on_turned", &function_b2cd1d9c564cbf6e);
    level callback::add("cleaned_up_zombie_spawn_fail", &function_1451667b00ffb21d);
    level callback::add("round_spawning_completed", &function_1451667b00ffb21d);
    level callback::add("on_brainrot_end", &on_brainrot_end);
  }

  level.var_da3abdb2b339e057 = throttle::throttle_initialize("round_spawn_speed_up", 2, 1);
  level.var_148e14aa588539af = &function_dd4b8070d89e62c;
  level thread function_bf27d914a0d9ae6c();
  function_7896eef7122639ac();
  zm_quest::function_3c363613c60958f5("special_round_is_ongoing");
  level callback::add("on_round_end_immediate", &function_10c4a4c11287a05f);
  level callback::add("special_round_end", &function_6d2c9b588c36f472);
  level utility::thread_on_notify("game_ended", &function_e203a9f62c731ba4, level, undefined, undefined, 1, 1);
  utility::registersharedfunc(#"zombie", #"hash_7a31792e034a0033", &function_45bd2c072cb4631a);
  utility::registersharedfunc(#"zombie", #"hash_55b419086029b9a2", &function_4564514496724003);
  utility::registersharedfunc(#"zombie", #"hash_c9776044d2711c07", &function_17c7b9075fa1b886);
  level function_eeded9fbedf5c06();

  level thread function_cedaa81b5fa233c6();
}

function function_8e3fb9cafdfec49c(var_8593f17418a81b6e) {
  utility::flag_wait("build_ai_spawn_list_completed");
  var_fb5173a28bd7132d = getscriptbundle(var_8593f17418a81b6e);
  level.var_a009ab14ee0d3223.scriptbundle = var_fb5173a28bd7132d;
  level.var_a009ab14ee0d3223.var_63a0ca44b877a390 = var_fb5173a28bd7132d.var_c52a3963fd08b5d ?? 40;
  level.var_a009ab14ee0d3223.var_d685b0049c84326 = var_fb5173a28bd7132d.var_4ddf16922d664613 ?? 0;
  level.var_a009ab14ee0d3223.var_f374ba2d1651228a = var_fb5173a28bd7132d.var_f374ba2d1651228a ?? 1;
  level.var_a009ab14ee0d3223.var_35b424aba022d253 = var_fb5173a28bd7132d.var_35b424aba022d253 ?? 36;
  level.var_a009ab14ee0d3223.var_31ae08b3ccc1f184 = var_fb5173a28bd7132d.var_31ae08b3ccc1f184 ?? 750;
  level.var_a009ab14ee0d3223.movespeedmultiplier = var_fb5173a28bd7132d.movespeedmultiplier ?? 4;
  level.var_a009ab14ee0d3223.movespeedoffset = var_fb5173a28bd7132d.movespeedoffset ?? 35;
  level.var_a009ab14ee0d3223.supersprintinground = var_fb5173a28bd7132d.supersprintinground ?? 40;
  level.var_a009ab14ee0d3223.var_21c97e4bd76e8702 = var_fb5173a28bd7132d.var_21c97e4bd76e8702 ?? 5;
  level.var_a009ab14ee0d3223.var_3756709e67f5764a = var_fb5173a28bd7132d.var_3756709e67f5764a ?? 5;
  level.var_a009ab14ee0d3223.var_5f62e94a2cd0a294 = var_fb5173a28bd7132d.var_5f62e94a2cd0a294 ?? 95;
  level.var_a009ab14ee0d3223.var_7b8339d2f66a3028 = var_fb5173a28bd7132d.var_7b8339d2f66a3028 ?? 29;
  level.var_a009ab14ee0d3223.var_5c020d5f56ef385e = var_fb5173a28bd7132d.var_5c020d5f56ef385e ?? 20;
  level.var_a009ab14ee0d3223.linearscalarsolo = var_fb5173a28bd7132d.linearscalarsolo ?? 0.84;
  level.var_a009ab14ee0d3223.linearscalarcoop = var_fb5173a28bd7132d.linearscalarcoop ?? 0.6;
  level.var_a009ab14ee0d3223.exponentialscalar = var_fb5173a28bd7132d.exponentialscalar ?? 0.13;
  level.var_a009ab14ee0d3223.var_9c1c9413c30befe7 = var_fb5173a28bd7132d.var_9c1c9413c30befe7 ?? 0.5;
  level.var_a009ab14ee0d3223.var_6e44161797bcde4f = var_fb5173a28bd7132d.var_6e44161797bcde4f ?? 0.02;
  level.var_a009ab14ee0d3223.var_6e3f901797b7c1c6 = var_fb5173a28bd7132d.var_6e3f901797b7c1c6 ?? 0.03;
  level.var_a009ab14ee0d3223.var_56c41c4cbf72797a = var_fb5173a28bd7132d.var_56c41c4cbf72797a ?? 0.04;
  level.var_a009ab14ee0d3223.var_6b273737afad7ed8 = var_fb5173a28bd7132d.var_6b273737afad7ed8 ?? 0.02;
  level.var_a009ab14ee0d3223.var_6b2bbd37afb29b61 = var_fb5173a28bd7132d.var_6b2bbd37afb29b61 ?? 0.03;
  level.var_a009ab14ee0d3223.var_ce0744f85c599e51 = var_fb5173a28bd7132d.var_ce0744f85c599e51 ?? 0.04;
  level.var_a009ab14ee0d3223.var_c1b73934fd01a8bc = var_fb5173a28bd7132d.var_c1b73934fd01a8bc ?? 1;
  level.var_a009ab14ee0d3223.var_c1bbbf34fd06c545 = var_fb5173a28bd7132d.var_c1bbbf34fd06c545 ?? 2;
  level.var_a009ab14ee0d3223.var_dc585216a6550055 = var_fb5173a28bd7132d.var_dc585216a6550055 ?? 3;
  level.var_a009ab14ee0d3223.var_2338e137586872c8 = var_fb5173a28bd7132d.var_2338e137586872c8 ?? "random";
  level.var_a009ab14ee0d3223.var_da24f5c6bb59b76a = var_fb5173a28bd7132d.var_da24f5c6bb59b76a ?? 4;
  level.var_a009ab14ee0d3223.var_d41ffa914f85b3a9 = var_fb5173a28bd7132d.var_d41ffa914f85b3a9 ?? 3;
  level.var_a009ab14ee0d3223.var_b722e49071b9f6a5 = var_fb5173a28bd7132d.var_b722e49071b9f6a5 ?? [];
  level.var_a009ab14ee0d3223.var_75817f97ecc62f4 = [];
  level.var_a009ab14ee0d3223.var_7fc3ad8b9bf70745 = var_fb5173a28bd7132d.var_7fc3ad8b9bf70745 ?? 3;
  level.var_a009ab14ee0d3223.var_939663239fc36ad7 = var_fb5173a28bd7132d.var_939663239fc36ad7 ?? 2;
  level.var_a009ab14ee0d3223.var_1d3cc9f3d6d385f1 = var_fb5173a28bd7132d.var_1d3cc9f3d6d385f1 ?? 4;
  level.var_a009ab14ee0d3223.var_f0837b0d2f437d8c = var_fb5173a28bd7132d.var_f0837b0d2f437d8c ?? 1;
  level.var_a009ab14ee0d3223.var_52fa3e9e5452fa07 = var_fb5173a28bd7132d.var_52fa3e9e5452fa07 ?? 1;
  level.var_a009ab14ee0d3223.var_7d528d7f9174e9b9 = var_fb5173a28bd7132d.var_7d528d7f9174e9b9 ?? 2;
  level.var_a009ab14ee0d3223.var_8a52ae780775b8b6 = var_fb5173a28bd7132d.var_8a52ae780775b8b6 ?? 1;
  level.var_a009ab14ee0d3223.var_5b675df965b7d73c = var_fb5173a28bd7132d.var_5b675df965b7d73c ?? 2;
  level.var_a009ab14ee0d3223.var_c68b71210be2bac1 = var_fb5173a28bd7132d.var_c68b71210be2bac1 ?? 3;
  level.var_a009ab14ee0d3223.var_69a7030275dd9c9c = var_fb5173a28bd7132d.var_69a7030275dd9c9c ?? 1;
  level.var_a009ab14ee0d3223.var_bda668de764a73ed = var_fb5173a28bd7132d.var_bda668de764a73ed ?? 2;
  level.var_a009ab14ee0d3223.var_dd86aa356951f6bc = var_fb5173a28bd7132d.var_dd86aa356951f6bc ?? 3;
  level.var_a009ab14ee0d3223.var_f0fd654a9847809b = var_fb5173a28bd7132d.var_f0fd654a9847809b ?? 50;
  level.var_a009ab14ee0d3223.var_f82d7f279e97e0a9 = var_fb5173a28bd7132d.var_91ac59b5022eb039 ?? "vfx_t10_gameplay_zm_camera_special_round";
  level.var_a009ab14ee0d3223.var_3d268311dd73c56a = var_fb5173a28bd7132d.var_e91c8c1e62f24b02 ?? "vfx_t10_gameplay_zm_weapons_evil_special_round_vignette_cam";
  level.var_a009ab14ee0d3223.var_f29e38a084754468 = var_fb5173a28bd7132d.var_f29e38a084754468;
  level.var_a009ab14ee0d3223.var_114c9b76cfe55d9f = var_fb5173a28bd7132d.var_114c9b76cfe55d9f;
  level.var_a009ab14ee0d3223.var_9d824eca78ebddd3 = var_fb5173a28bd7132d.var_9d824eca78ebddd3;
  level.var_a009ab14ee0d3223.var_f7f2dbe985a94d6c = var_fb5173a28bd7132d.var_f7f2dbe985a94d6c;
  level.var_a009ab14ee0d3223.var_b8da3410be0d1a98 = var_fb5173a28bd7132d.var_b8da3410be0d1a98;
  level.var_a009ab14ee0d3223.var_619922d9754be68f = var_fb5173a28bd7132d.var_619922d9754be68f;
  level.var_a009ab14ee0d3223.var_78e3846a682aea5d = var_fb5173a28bd7132d.var_78e3846a682aea5d;
  level.var_a009ab14ee0d3223.var_cba01f8be7e5e23f = var_fb5173a28bd7132d.var_cba01f8be7e5e23f;
  level.var_a009ab14ee0d3223.var_1e7b50c32bd133a8 = var_fb5173a28bd7132d.var_1e7b50c32bd133a8;
  level.var_a009ab14ee0d3223.var_216f16495abb4f8c = var_fb5173a28bd7132d.var_216f16495abb4f8c;
  level.var_a009ab14ee0d3223.var_ca2d151211f80bb3 = var_fb5173a28bd7132d.var_ca2d151211f80bb3;
  level.var_a009ab14ee0d3223.var_430ba35a3bc0f32f = var_fb5173a28bd7132d.var_430ba35a3bc0f32f;
  level.var_a009ab14ee0d3223.var_8e2837ddb910d098 = var_fb5173a28bd7132d.var_8e2837ddb910d098;
  level.var_a009ab14ee0d3223.var_4ff30f95c0ba091a = var_fb5173a28bd7132d.var_4ff30f95c0ba091a;
  level.var_a009ab14ee0d3223.var_e5670225d7f8427e = var_fb5173a28bd7132d.var_e5670225d7f8427e;
  level.var_a009ab14ee0d3223.var_b1df0e3eb9f9195 = var_fb5173a28bd7132d.var_b1df0e3eb9f9195;
  level.var_a009ab14ee0d3223.var_a235cd2304d50585 = var_fb5173a28bd7132d.var_a235cd2304d50585;
  level.var_a009ab14ee0d3223.var_f59dfe5a495ba8ce = var_fb5173a28bd7132d.var_f59dfe5a495ba8ce;
  level.var_a009ab14ee0d3223.var_d4e8685c18b8d96e = var_fb5173a28bd7132d.var_d4e8685c18b8d96e;
  level.var_a009ab14ee0d3223.var_85f2b3d8972dde85 = var_fb5173a28bd7132d.var_85f2b3d8972dde85;
  level.var_a009ab14ee0d3223.var_7bc571f9a514040b = var_fb5173a28bd7132d.var_7bc571f9a514040b;
  level.var_a009ab14ee0d3223.var_57097f98d640b515 = var_fb5173a28bd7132d.var_57097f98d640b515;
  level.var_a009ab14ee0d3223.var_37cefcc28a37369e = var_fb5173a28bd7132d.var_37cefcc28a37369e;
  level.var_a009ab14ee0d3223.var_b34b2c4efbd534ee = var_fb5173a28bd7132d.var_b34b2c4efbd534ee;
  level.var_a009ab14ee0d3223.var_645577cb7a4a3a05 = var_fb5173a28bd7132d.var_645577cb7a4a3a05;
  level.var_a009ab14ee0d3223.var_c3d3093021b8aa05 = var_fb5173a28bd7132d.var_c3d3093021b8aa05;
  level.var_a009ab14ee0d3223.var_173b3a67663f4d4e = var_fb5173a28bd7132d.var_173b3a67663f4d4e;
  level.var_a009ab14ee0d3223.var_2d3c6157e712e2b0 = var_fb5173a28bd7132d.var_2d3c6157e712e2b0;
  level.var_a009ab14ee0d3223.var_a3329f530fbfad0b = [];

  if(isDefined(var_fb5173a28bd7132d.var_a67299e753bd43e6)) {
    foreach(i, v in var_fb5173a28bd7132d.var_a67299e753bd43e6) {
      var_5890629931d8a04b = spawnStruct();
      var_5890629931d8a04b.ailist = v.baselist;
      var_5890629931d8a04b.exclusionlist = v.exclusionlist;
      var_5890629931d8a04b.var_1d9f0e28b53d4873 = v.var_1d9f0e28b53d4873;
      var_5890629931d8a04b.roundcount = v.roundcount;
      var_5890629931d8a04b.var_a42625720c9305fb = v.var_a42625720c9305fb;
      var_5890629931d8a04b.var_a4221f720c8f02f2 = v.var_a4221f720c8f02f2;
      var_5890629931d8a04b.var_a42f31720c9d3f0d = v.var_a42f31720c9d3f0d;
      var_5890629931d8a04b.var_55164a596068e551 = v.var_fd610723c6c7e23c;
      var_5890629931d8a04b.normaldroplist = v.normaldroplist;
      var_5890629931d8a04b.specialdroplist = v.specialdroplist;
      var_5890629931d8a04b.elitedroplist = v.elitedroplist;
      var_5890629931d8a04b.var_173409ea30ca0648 = v.var_173409ea30ca0648;
      var_5890629931d8a04b.var_236f8dae1eb0411d = v.var_236f8dae1eb0411d;
      var_5890629931d8a04b.roundnumber = v.roundnumber;
      roundindex = v.roundnumber;
      level.var_a009ab14ee0d3223.var_bb3be8e0341ae1eb[roundindex] = var_5890629931d8a04b;
      spawnlist = level.var_a009ab14ee0d3223.var_bb3be8e0341ae1eb[roundindex].ailist;
      namespace_c7157c2cd884c5d5::function_8506004ffbf27011(spawnlist);

      foreach(aisubclass in namespace_c7157c2cd884c5d5::function_e0abfec4a095a04b(spawnlist)) {
        if(!isDefined(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass]) || level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] > roundindex) {
          level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] = roundindex;
        }
      }
    }
  } else {
    assertmsg("<dev string:x24>");
  }

  if(isDefined(var_fb5173a28bd7132d.var_f3d9d5522b89c6e2)) {
    level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9 = [];
    level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f = [];
    level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b = [];
    level.var_a009ab14ee0d3223.var_4fcb67d418d85735 = [];
    level.var_a009ab14ee0d3223.var_63798bb76ae9e64d = [];
    level.var_a009ab14ee0d3223.var_9d379c095fb6dce7 = [];
    level.var_a009ab14ee0d3223.var_d66e7149a8db73cb = [];
    level.var_a009ab14ee0d3223.var_9ae086885e903c0c = [];

    foreach(var_f62a73a0bb2ef6ab in var_fb5173a28bd7132d.var_f3d9d5522b89c6e2) {
      var_f62a73a0bb2ef6ab.var_528de2fdf1c1a9d9 = 0;
      var_f62a73a0bb2ef6ab.var_bed174c26f31d8c7 = 0;

      if(var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e != 0) {
        level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e] = var_f62a73a0bb2ef6ab;
      }

      if(var_f62a73a0bb2ef6ab.var_7817982d154020ab == "normal") {
        level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e].index = level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9.size;
        level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9[level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9.size] = var_f62a73a0bb2ef6ab;
      } else if(var_f62a73a0bb2ef6ab.var_7817982d154020ab == "special") {
        level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e].index = level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f.size;
        level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f[level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f.size] = var_f62a73a0bb2ef6ab;
      } else if(var_f62a73a0bb2ef6ab.var_7817982d154020ab == "elite") {
        level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e].index = level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b.size;
        level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b.size] = var_f62a73a0bb2ef6ab;
      }

      if(isDefined(var_f62a73a0bb2ef6ab.var_1024b930aa2cc8a2) && var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e != 0) {
        namespace_c7157c2cd884c5d5::function_8506004ffbf27011(var_f62a73a0bb2ef6ab.var_1024b930aa2cc8a2);

        foreach(aisubclass in namespace_c7157c2cd884c5d5::function_e0abfec4a095a04b(var_f62a73a0bb2ef6ab.var_1024b930aa2cc8a2)) {
          if(!isDefined(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass]) || level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] > var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e) {
            level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] = var_f62a73a0bb2ef6ab.var_aec029c0c07f2f6e;
          }
        }
      }
    }
  }

  if(isDefined(var_fb5173a28bd7132d.var_10a5acbc241abfd3)) {
    foreach(i, v in var_fb5173a28bd7132d.var_10a5acbc241abfd3) {
      var_3d627a128994605e = 0;

      foreach(aispawnstruct in v.var_d677f7ac0a3a10f8) {
        if(namespace_c7157c2cd884c5d5::function_f566149de5039773(aispawnstruct.var_bf4e4c0883bcecbf)) {
          var_3d627a128994605e = 1;
          break;
        }
      }

      if(!var_3d627a128994605e) {
        continue;
      }

      var_579fe1ee0a0fc127 = spawnStruct();
      setdvarifuninitialized(@ "hash_a3d8279ebfa85341", 1);

      if(getdvarint(@ "hash_a3d8279ebfa85341", 1) == 1) {
        var_64aa85763ee17d1 = v.var_56ce8489fb2cb6bb;
        var_53b9f2b28e0ba0e7 = v.var_2e583fefcad48069 + 1;
        var_579fe1ee0a0fc127.specialroundname = v.specialroundname;
        var_64e327f3f4149c6d = randomintrange(var_64aa85763ee17d1, var_53b9f2b28e0ba0e7);

        if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d])) {
          while(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d])) {
            var_64e327f3f4149c6d++;
          }
        }

        level.var_a009ab14ee0d3223.var_90e1d244c1410109[v.specialroundname] = 0;
        var_579fe1ee0a0fc127.ailist = v.var_d677f7ac0a3a10f8;
        var_579fe1ee0a0fc127.var_e28b1bf3be5e30f2 = v.var_e28b1bf3be5e30f2;
        var_579fe1ee0a0fc127.var_e26825f3be37ff38 = v.var_e26825f3be37ff38;
        var_579fe1ee0a0fc127.var_16f342b397743f5 = v.var_16f342b397743f5;
        var_579fe1ee0a0fc127.var_1921e2b399d5b4b = v.var_1921e2b399d5b4b;
        var_579fe1ee0a0fc127.specialroundtier = v.specialroundtier;
        var_579fe1ee0a0fc127.specialroundname = v.specialroundname;
        var_579fe1ee0a0fc127.var_562e39c780ef0fa4 = v.var_562e39c780ef0fa4;
        var_579fe1ee0a0fc127.var_21ac207e2908c5c8 = v.var_21ac207e2908c5c8;
        var_579fe1ee0a0fc127.var_4306ca79c64fad3b = v.var_4306ca79c64fad3b;
        var_579fe1ee0a0fc127.var_42f9b879c6417120 = v.var_42f9b879c6417120;
        var_579fe1ee0a0fc127.var_42fdbe79c6457429 = v.var_42fdbe79c6457429;
        var_579fe1ee0a0fc127.var_4313bc79c65da2f6 = v.var_4313bc79c65da2f6;
        var_579fe1ee0a0fc127.var_52bfbe9e13deb4c7 = v.var_52bfbe9e13deb4c7;
        var_579fe1ee0a0fc127.var_1fb01024d9a5c081 = v.var_1fb01024d9a5c081;
        var_579fe1ee0a0fc127.var_eec8f2844cac48b5 = v.var_eec8f2844cac48b5;
        var_579fe1ee0a0fc127.var_10d082d4638b156b = v.var_10d082d4638b156b;
        var_579fe1ee0a0fc127.var_9bb7dd09100f8ce2 = v.var_9bb7dd09100f8ce2;
        var_579fe1ee0a0fc127.roundendrewardlist = v.roundendrewardlist;
        var_579fe1ee0a0fc127.var_4d1f1b9df63feffd = v.var_4d1f1b9df63feffd;
        var_579fe1ee0a0fc127.var_ae9d8d6388f2543a = v.var_ae9d8d6388f2543a;
        var_579fe1ee0a0fc127.var_2c5d5fd47e6e5f28 = v.var_2c5d5fd47e6e5f28;
        var_579fe1ee0a0fc127.var_29c2ee2eb254f8d5 = v.var_29c2ee2eb254f8d5;
        var_579fe1ee0a0fc127.var_1ad671e17b49ed4f = v.var_1ad671e17b49ed4f;
        var_579fe1ee0a0fc127.var_1ad16be17b43b746 = v.var_1ad16be17b43b746;
        var_579fe1ee0a0fc127.var_1abb6de17b2b8879 = v.var_1abb6de17b2b8879;
        var_579fe1ee0a0fc127.var_c77a2bb3ee36c2c9 = v.var_c77a2bb3ee36c2c9;
        var_579fe1ee0a0fc127.var_47a8be5d3ffd24a = v.var_47a8be5d3ffd24a;
        level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d] = var_579fe1ee0a0fc127;

        if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d].ailist)) {
          foreach(aispawnstruct in level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d].ailist) {
            namespace_c7157c2cd884c5d5::function_8506004ffbf27011(aispawnstruct.var_bf4e4c0883bcecbf);

            foreach(aisubclass in namespace_c7157c2cd884c5d5::function_e0abfec4a095a04b(aispawnstruct.var_bf4e4c0883bcecbf)) {
              if(!isDefined(level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass]) || level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] > var_64e327f3f4149c6d) {
                level.var_a009ab14ee0d3223.var_75817f97ecc62f4[aisubclass] = var_64e327f3f4149c6d;
              }
            }
          }
        }

        if(isDefined(v.specialroundflag) && v.specialroundflag != "") {
          level thread function_13a446e22d50b1cb(var_64e327f3f4149c6d, v.specialroundflag, v.var_662409d4125fff1a);
        }
      }
    }
  }

  utility::flag_set("zm_round_spawning_init_data_done");
}

function private function_13a446e22d50b1cb(var_8fe0489a2c1edb76, specialroundflag, var_662409d4125fff1a) {
  level endon(#"special_round_start");
  level utility::flag_wait(specialroundflag);
  var_7b2f043d0c4d749 = zm_utility::get_round_number() + var_662409d4125fff1a;
  level.var_a009ab14ee0d3223.specialroundspawns[var_7b2f043d0c4d749] = level.var_a009ab14ee0d3223.specialroundspawns[var_8fe0489a2c1edb76];
  level.var_a009ab14ee0d3223.specialroundspawns[var_8fe0489a2c1edb76] = undefined;
  level callback::callback("special_round_scheduled", {
    #roundnumber: var_7b2f043d0c4d749
  });
}

function function_9fd9e12523021d1d(var_6fb65a4512a6179e, var_c5a0186cddb4d4ad) {
  assert(isint(var_6fb65a4512a6179e) && isint(var_c5a0186cddb4d4ad), "<dev string:x3b>");

  if(var_6fb65a4512a6179e != var_c5a0186cddb4d4ad) {
    level.var_a009ab14ee0d3223.specialroundspawns[var_c5a0186cddb4d4ad] = level.var_a009ab14ee0d3223.specialroundspawns[var_6fb65a4512a6179e];
    level.var_a009ab14ee0d3223.specialroundspawns[var_6fb65a4512a6179e] = undefined;
    level callback::callback("special_round_scheduled", {
      #roundnumber: var_c5a0186cddb4d4ad
    });
  }
}

function function_8ef68e03bec37f85(var_55164a596068e551, var_a94c34f0be1497c6) {
  assert(isDefined(level.var_a009ab14ee0d3223), "<dev string:x8b>");
  level.var_a009ab14ee0d3223.var_883bfe37c0fd93a3[var_55164a596068e551] = var_a94c34f0be1497c6;
}

function function_102a55f4418637b1() {
  level endon(#"game_ended");
  level callback::callback("round_spawning_setup");
  waitframe();
  utility::flag_wait("subclass_to_aitype_map_initialized");
  level thread[[level.var_918358ca7e641ab2]]();

  while(true) {
    switch (level.var_a009ab14ee0d3223.state) {
      case 0:
        level.var_a009ab14ee0d3223 waittill(#"spawn");
        roundnumber = zm_round_logic::function_c00961f92fc28240();
        var_e9299b1c9798e152 = function_ad358cbb8158789e(roundnumber);
        level.var_a009ab14ee0d3223.var_8037eb378dce03e4 = randomintrange(level.var_a009ab14ee0d3223.var_52fa3e9e5452fa07, level.var_a009ab14ee0d3223.var_7d528d7f9174e9b9 + 1);
        level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 = var_e9299b1c9798e152;
        level.var_a009ab14ee0d3223.var_a07b129aac45da61 = 0;
        level zm_cleanup_manager::function_227af94975b8071f();
        params = spawnStruct();
        params.roundnumber = roundnumber;
        function_58c1db68b1b5a98a();
        function_4e7bfd2c87a20b72();

        if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
          level.var_a009ab14ee0d3223.var_3dc3592654238f63 = 1;
          specialroundname = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].specialroundname ?? "special_round";
          params.specialroundname = specialroundname;
          params.var_3dc3592654238f63 = 1;

          if(isDefined(level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber])) {
            var_8c9f25be7256357d = roundnumber + 1;

            if(!isDefined(level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_8c9f25be7256357d])) {
              level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_8c9f25be7256357d] = level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber];
              level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber] = undefined;
            } else {
              while(isDefined(level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_8c9f25be7256357d])) {
                var_8c9f25be7256357d++;
              }

              level.var_a009ab14ee0d3223.var_9ae086885e903c0c[var_8c9f25be7256357d] = level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber];
              level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber] = undefined;
            }
          }

          var_60d2bd93b08d602e = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];
          params.roundendrewardlist = var_60d2bd93b08d602e.roundendrewardlist;
          callback::callback("special_round_start", params);
          level notify(#"special_round_start");
          level zm_cleanup_manager::function_e675dc1c82f6b58e();
          wait 7;
        } else {
          level.var_a009ab14ee0d3223.var_3dc3592654238f63 = 0;
          params.var_3dc3592654238f63 = 0;
        }

        function_7c08fdc922a2cf9(1);
        level.var_a009ab14ee0d3223.state = 1;
        level.var_a009ab14ee0d3223.var_59c4f3931d764b9c = 0;
        callback::callback("on_round_ai_spawn_started", params);
        break;
      case 1:

        if(getdvarint(@ "hash_4bf45b795d180509", 0)) {
          level.var_a009ab14ee0d3223.var_3d4f61bfa1003fcd = 1;
        }

        if(!level.var_a009ab14ee0d3223.var_3d4f61bfa1003fcd) {
          function_9464570ccdf080fd();

          if(level.var_a009ab14ee0d3223.var_a07b129aac45da61) {
            zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

            foreach(zombie in zombies) {
              zombie namespace_659599414270bd0a::function_80623a2279a4d888();
            }

            level.var_a009ab14ee0d3223.var_a07b129aac45da61 = 0;
          }

          if(level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size >= level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 && !level.var_a009ab14ee0d3223.var_59c4f3931d764b9c) {
            level.var_a009ab14ee0d3223.var_59c4f3931d764b9c = 1;
            callback::callback("round_spawning_completed");
          }

          if(zm_cleanup_manager::function_cf46007d9d461bd9() > 0) {
            wait 0.1;
          } else if(!function_a3eb5c41f1b21931()) {
            roundnumber = zm_round_logic::function_c00961f92fc28240();
            var_d1955bb71a7d15a = undefined;

            if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
              var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];
            }

            spawndelay = undefined;

            if(isDefined(level.var_7f3b57eeced54ded)) {
              spawndelay = [[level.var_7f3b57eeced54ded]](roundnumber, var_d1955bb71a7d15a);
            }

            if(!isDefined(spawndelay)) {
              spawndelay = function_5f35aa2e209190da(roundnumber, var_d1955bb71a7d15a);
            }

            if(spawndelay > 0) {
              wait spawndelay;
            } else {
              waitframe();
            }
          }
        }

        break;
      case 2:
        roundnumber = zm_round_logic::function_c00961f92fc28240();

        if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
          var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];

          if(isDefined(var_d1955bb71a7d15a.ailist)) {
            foreach(index, var_181e7f68891eaadf in var_d1955bb71a7d15a.ailist) {
              level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist[index].var_103d8d326c218a0e = 0;
            }
          }

          numplayers = level.players.size;

          if(isDefined(var_d1955bb71a7d15a.specialroundname)) {
            specialroundname = var_d1955bb71a7d15a.specialroundname;
            var_3c533231c61b6e85 = spawnStruct();
            level.var_a009ab14ee0d3223.var_90e1d244c1410109[specialroundname]++;

            if(var_d1955bb71a7d15a.var_e28b1bf3be5e30f2 != 0 && var_d1955bb71a7d15a.var_e26825f3be37ff38 != 0) {
              var_8c9f25be7256357d = 0;

              if(numplayers > 1) {
                var_8c9f25be7256357d = randomintrange(var_d1955bb71a7d15a.var_16f342b397743f5, var_d1955bb71a7d15a.var_1921e2b399d5b4b + 1);
                var_8c9f25be7256357d = roundnumber + var_8c9f25be7256357d;
              } else {
                var_8c9f25be7256357d = randomintrange(var_d1955bb71a7d15a.var_e28b1bf3be5e30f2, var_d1955bb71a7d15a.var_e26825f3be37ff38 + 1);
                var_8c9f25be7256357d = roundnumber + var_8c9f25be7256357d;
              }

              var_3c533231c61b6e85 = var_d1955bb71a7d15a;
              function_9ed45d9ed2f7c248(var_8c9f25be7256357d, var_3c533231c61b6e85);
            }

            params = spawnStruct();
            params.specialroundname = specialroundname;
            callback::callback("special_round_end", params);
            level notify(#"special_round_end");
          }

          level.var_a009ab14ee0d3223.specialroundspawns[roundnumber] = undefined;
        }

        function_4d3da95ccef4d3b4();
        level.var_a009ab14ee0d3223.var_4fcb67d418d85735 = [];
        level.var_a009ab14ee0d3223.var_63798bb76ae9e64d = [];
        level.var_a009ab14ee0d3223.var_9d379c095fb6dce7 = [];
        level.var_a009ab14ee0d3223.var_d66e7149a8db73cb = [];

        if(isDefined(level.var_dc917abcf5b8f749)) {
          function_72b3db5fc2b7d929(level.var_dc917abcf5b8f749);
        }

        level.var_a009ab14ee0d3223.var_939db9ccafac43a7 = [];
        level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = [];
        level.var_a009ab14ee0d3223.var_324c4d9ffb7372af = [];
        level.var_6781718da4f78d1c notify(#"hash_ebf555762278f138");
        level.var_a009ab14ee0d3223 waittill(#"reset");
        level.var_a009ab14ee0d3223.state = 0;
        break;
    }

    waitframe();
  }
}

function function_4cb707ebe1a3ff9(roundnumber, var_cfdb3bfeadf85018) {
  var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];
  var_f533b0f2f2cfcec9 = 1;
  var_62e02beede8dde07 = 0;

  if(isDefined(level.var_a009ab14ee0d3223.var_90e1d244c1410109[var_d1955bb71a7d15a.specialroundname])) {
    var_62e02beede8dde07 = level.var_a009ab14ee0d3223.var_90e1d244c1410109[var_d1955bb71a7d15a.specialroundname];
  }

  multiplier = 8;

  if(var_62e02beede8dde07 <= 1) {
    multiplier = var_d1955bb71a7d15a.var_562e39c780ef0fa4;
  } else {
    multiplier = var_d1955bb71a7d15a.var_21ac207e2908c5c8;
  }

  numplayers = level.players.size;

  switch (numplayers) {
    case 1:
      var_9e6ee0d93740815b = var_d1955bb71a7d15a.var_4306ca79c64fad3b;
      break;
    case 2:
      var_9e6ee0d93740815b = var_d1955bb71a7d15a.var_42f9b879c6417120;
      break;
    case 3:
      var_9e6ee0d93740815b = var_d1955bb71a7d15a.var_42fdbe79c6457429;
      break;
    default:
      var_9e6ee0d93740815b = var_d1955bb71a7d15a.var_4313bc79c65da2f6;
      break;
  }

  var_48969e76fa20588 = var_62e02beede8dde07 * var_9e6ee0d93740815b;
  var_f533b0f2f2cfcec9 = numplayers * multiplier + var_48969e76fa20588;

  if(var_f533b0f2f2cfcec9 < 1) {
    var_f533b0f2f2cfcec9 = 1;
  }

  return var_f533b0f2f2cfcec9;
}

function function_4e7bfd2c87a20b72() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_e9299b1c9798e152 = function_ad358cbb8158789e(roundnumber);
  var_f533b0f2f2cfcec9 = 9999;

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    var_f533b0f2f2cfcec9 = function_4cb707ebe1a3ff9(roundnumber);
    var_e9299b1c9798e152 = function_4cb707ebe1a3ff9(roundnumber);
  } else {
    var_f533b0f2f2cfcec9 = function_678c569a34fbb6b9();
  }

  var_e025ab2951c2cfe0 = 0;
  var_e91d07db7205d1eb = int(var_e9299b1c9798e152 * 0.06);
  var_22c4078c1c2f4edc = int(var_e9299b1c9798e152 * 0.1);
  var_3a00d85efe17851 = var_e9299b1c9798e152 - var_e91d07db7205d1eb + var_22c4078c1c2f4edc;

  if(var_3a00d85efe17851 < 0) {
    var_3a00d85efe17851 = 0;
  }

  var_4db5bb9c61bf4186 = int(var_3a00d85efe17851 * 0.21);
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] = -1;
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] = -1;
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] = -1;
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] = -1;
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4] = -1;
  level.var_a009ab14ee0d3223.var_6204b965e4b41b56[5] = -1;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[0] = 0;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[1] = 0;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[2] = 0;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[3] = 0;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[4] = 0;
  level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[5] = 0;

  while(var_e025ab2951c2cfe0 < var_e9299b1c9798e152) {
    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] == -1 && var_e025ab2951c2cfe0 >= int(var_e9299b1c9798e152 * 0.06)) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] = var_e025ab2951c2cfe0;
    }

    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] == -1 && level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] >= 0 && var_e025ab2951c2cfe0 >= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] + var_4db5bb9c61bf4186) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] = var_e025ab2951c2cfe0;
    }

    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] == -1 && level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] >= 0 && var_e025ab2951c2cfe0 >= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] + var_4db5bb9c61bf4186) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] = var_e025ab2951c2cfe0;
    }

    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] == -1 && level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] >= 0 && var_e025ab2951c2cfe0 >= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] + var_4db5bb9c61bf4186) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] = var_e025ab2951c2cfe0;
    }

    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4] == -1 && level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] >= 0 && var_e025ab2951c2cfe0 >= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] + var_4db5bb9c61bf4186) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4] = var_e025ab2951c2cfe0;
    }

    if(level.var_a009ab14ee0d3223.var_6204b965e4b41b56[5] == -1 && level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4] >= 0 && var_e025ab2951c2cfe0 >= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4] + var_4db5bb9c61bf4186) {
      level.var_a009ab14ee0d3223.var_6204b965e4b41b56[5] = var_e025ab2951c2cfe0;
    }

    var_e025ab2951c2cfe0++;
  }

  var_e1594581b6d512d2 = level.var_a009ab14ee0d3223.var_2338e137586872c8;

  if(var_e1594581b6d512d2 == "random") {
    var_e1594581b6d512d2 = function_dfb7e940a514a581();
  }

  level.var_a009ab14ee0d3223.var_49980107000a7ce4 = var_f533b0f2f2cfcec9;

  switch (var_e1594581b6d512d2) {
    case #"hash_c195d40415e89d91":
      function_c93cfc141ecce204(var_f533b0f2f2cfcec9, [0, 0.25, 0.25, 0.25, 0.25, 0]);
      break;
    case #"hash_8a3db0d873451574":
      function_c93cfc141ecce204(var_f533b0f2f2cfcec9, [0, 0.7, 0.1, 0.1, 0.1, 0]);
      break;
    case #"hash_81ed0cf4153bfd02":
      function_c93cfc141ecce204(var_f533b0f2f2cfcec9, [0, 0.1, 0.1, 0.1, 0.7, 0]);
      break;
    case #"hash_edf0fffe18cc8c34":
      function_c93cfc141ecce204(var_f533b0f2f2cfcec9, [0, 0.15, 0.35, 0.35, 0.15, 0]);
      break;
    case #"hash_5ee4a87134af6b56":
    default:
      function_c93cfc141ecce204(var_f533b0f2f2cfcec9, [0, 0.35, 0.15, 0.15, 0.35, 0]);
      break;
  }
}

function function_dfb7e940a514a581() {
  var_3b08518b927b78ef = randomint(5);
  choice = "even";

  switch (var_3b08518b927b78ef) {
    case 0:
      choice = "even";
      break;
    case 1:
      choice = "frontload";
      break;
    case 2:
      choice = "endload";
      break;
    case 3:
      choice = "middleload";
      break;
    case 4:
      choice = "frontandend";
      break;
  }

  return choice;
}

function function_c93cfc141ecce204(var_f2fa8559414915d8, var_e2f9b4df77765048) {
  var_acbc646e96d1b14d = 0;

  foreach(percentage in var_e2f9b4df77765048) {
    var_acbc646e96d1b14d += percentage;
  }

  assert(abs(var_acbc646e96d1b14d - 1) < 0.01, "<dev string:xce>");
  assert(var_e2f9b4df77765048.size == 6);

  var_f0687880297f7d61 = 0;

  for(var_ae1d43f5850ae6b2 = 0; var_ae1d43f5850ae6b2 < var_e2f9b4df77765048.size; var_ae1d43f5850ae6b2++) {
    percentage = var_e2f9b4df77765048[var_ae1d43f5850ae6b2];
    count = int(var_f2fa8559414915d8 * percentage);

    if(count != var_f2fa8559414915d8 * percentage) {
      var_f0687880297f7d61 += 1;
      var_f2fa8559414915d8 -= 1;
    }

    level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_ae1d43f5850ae6b2] = count;
  }

  while(var_f0687880297f7d61 > 0) {
    for(var_ae1d43f5850ae6b2 = 1; var_ae1d43f5850ae6b2 <= 4 && var_f0687880297f7d61 > 0; var_ae1d43f5850ae6b2++) {
      level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_ae1d43f5850ae6b2] += 1;
      var_f0687880297f7d61 -= 1;
    }
  }
}

function function_d2c908e7f62ac5dc() {
  var_f032ae6bea6d620a = function_72d799cfe7912405();
  var_569d2f0cb88832fd = var_f032ae6bea6d620a - 1;

  if(var_569d2f0cb88832fd > 0 && var_f032ae6bea6d620a < 5) {
    if(level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_569d2f0cb88832fd] > 0) {
      level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_f032ae6bea6d620a] += level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_569d2f0cb88832fd];
      level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_569d2f0cb88832fd] = 0;
    }
  }
}

function function_72d799cfe7912405() {
  var_c36ad45e737d0eb0 = level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size;

  if(var_c36ad45e737d0eb0 <= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0]) {
    return 0;
  }

  if(var_c36ad45e737d0eb0 > level.var_a009ab14ee0d3223.var_6204b965e4b41b56[0] && var_c36ad45e737d0eb0 <= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1]) {
    return 1;
  }

  if(var_c36ad45e737d0eb0 > level.var_a009ab14ee0d3223.var_6204b965e4b41b56[1] && var_c36ad45e737d0eb0 <= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2]) {
    return 2;
  }

  if(var_c36ad45e737d0eb0 > level.var_a009ab14ee0d3223.var_6204b965e4b41b56[2] && var_c36ad45e737d0eb0 <= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3]) {
    return 3;
  }

  if(var_c36ad45e737d0eb0 > level.var_a009ab14ee0d3223.var_6204b965e4b41b56[3] && var_c36ad45e737d0eb0 <= level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4]) {
    return 4;
  }

  if(var_c36ad45e737d0eb0 > level.var_a009ab14ee0d3223.var_6204b965e4b41b56[4]) {
    return 5;
  }
}

function function_34fc35b31cc5777a(movespeed) {
  self endon(#"death");
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(roundnumber > level.var_a009ab14ee0d3223.var_da24f5c6bb59b76a) {
    return;
  }

  if(!function_ef4f01ab7c2806e0(self)) {
    return;
  }

  var_86c541b1b5758e05 = 1;

  if(isDefined(level.var_a009ab14ee0d3223.var_b722e49071b9f6a5)) {
    foreach(var_eb7dab7f687c82ed in level.var_a009ab14ee0d3223.var_b722e49071b9f6a5) {
      var_1e294a2fc94b78ed = 0;

      foreach(var_d242237d938acceb in var_eb7dab7f687c82ed.doorflags) {
        if(isDefined(var_d242237d938acceb.doorflagname)) {
          if(level utility::flag(var_d242237d938acceb.doorflagname)) {
            var_1e294a2fc94b78ed = 1;
          }
        }
      }

      if(!var_1e294a2fc94b78ed) {
        var_86c541b1b5758e05 = 0;
      }
    }

    if(!var_86c541b1b5758e05) {
      return;
    }
  }

  while(isalive(self)) {
    var_acd1e2d96c16a444 = 1;

    foreach(player in level.players) {
      var_92068fefcb32dde = distance2dsquared(player.origin, self.origin);

      if(var_92068fefcb32dde <= level.var_a009ab14ee0d3223.var_31ae08b3ccc1f184 * level.var_a009ab14ee0d3223.var_31ae08b3ccc1f184) {
        var_acd1e2d96c16a444 = 0;
        break;
      }
    }

    if(var_acd1e2d96c16a444) {
      if(isstring(movespeed)) {
        movespeed = zm_utility::function_1588b24fa1d03f3b(movespeed);
      }

      if(movespeed < level.var_a009ab14ee0d3223.var_35b424aba022d253) {
        movespeed = level.var_a009ab14ee0d3223.var_35b424aba022d253;
        movespeed = zm_utility::function_3aa660fdfe227adb(movespeed);
        zombie_utils::function_a8ce00e0448cb6f0(movespeed, "speedup", 4);
        return;
      }
    }

    throttle::throttle_wait_in_queue(level.var_da3abdb2b339e057, self);
  }
}

function function_665d12eb3011ba8d(zombie, priority) {
  if(!function_ef4f01ab7c2806e0(zombie)) {
    return;
  }

  movespeed = function_6211dbc10409aa10();

  if(movespeed == "super_sprint" && (zombie.subclass == "zombie_base_armored_light" || zombie.subclass == "zombie_base_armored_heavy" || zombie.subclass == "zombie_base_armored_agni")) {
    movespeed = "sprint";
  }

  zombie.var_410b07cf6df95bc2 = movespeed;
  zombie zombie_utils::function_a8ce00e0448cb6f0(movespeed, "zm_round_spawning", priority);
  zombie thread function_34fc35b31cc5777a(movespeed);
}

function function_6d2ff2952b39d0d7(var_2055bc20610ce256, var_2891211ba4ab3bab) {
  if(!isDefined(level.var_a009ab14ee0d3223.var_5972f94205c7fe96)) {
    level.var_a009ab14ee0d3223.var_5972f94205c7fe96 = [];
  }

  if(!isDefined(level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256])) {
    level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256] = [];
  }

  level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256][level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256].size] = var_2891211ba4ab3bab;
}

function function_5dbb675c70d96223(var_2055bc20610ce256) {
  if(level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256]) {
    level.var_a009ab14ee0d3223.var_5972f94205c7fe96[var_2055bc20610ce256] = undefined;
  }
}

function private function_ef4f01ab7c2806e0(zombie) {
  if(isDefined(zombie) && (zombie.aicategory == "special" || zombie.aicategory == "elite" || zombie.aicategory == "hvt")) {
    return false;
  }

  if(zombie.var_de67cb8723283501) {
    return false;
  }

  if(zombie.subclass == "zombie_base_luna") {
    return false;
  }

  if(zombie.subclass == "zombie_hellhound" || zombie.subclass == "zombie_methone") {
    return false;
  }

  return true;
}

function private function_e38caef3d0d7618a(aitype) {
  subclass = level.var_a706785ff83cb223[aitype];

  if(isDefined(level.var_d85265655f6db38a[aitype])) {
    return level.var_d85265655f6db38a[aitype];
  }

  if(isDefined(subclass) && isDefined(level.var_d85265655f6db38a[subclass])) {
    return level.var_d85265655f6db38a[subclass];
  }
}

function function_9464570ccdf080fd() {
  var_c8706d5f80eaaf74 = getfreeagentcount();

  if(var_c8706d5f80eaaf74 == 0) {
    iprintln("<dev string:x117>" + function_45bd2c072cb4631a().size + "<dev string:x14e>" + level.var_a009ab14ee0d3223.var_63a0ca44b877a390);

    return;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_64a6b24ca8582470 = 0;
  zombies = function_45bd2c072cb4631a();

  if(zombies.size >= level.var_a009ab14ee0d3223.var_63a0ca44b877a390) {
    return;
  }

  if(zombies.size >= level.var_d61fcb760217368) {
    return;
  }

  zombie = zm_cleanup_manager::function_d1dc6feeb14c0420();

  if(isDefined(zombie)) {
    if(isDefined(level.var_3c6a4eee7184de4e)) {
      zombie thread[[level.var_3c6a4eee7184de4e]]();
    } else {
      function_665d12eb3011ba8d(zombie, 2);
    }

    zombie thread function_3ac3ea659894a1a7(roundnumber);
    return;
  }

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    var_64a6b24ca8582470 = 1;
    function_afbd7bd60c9f8ea5(var_64a6b24ca8582470);
  } else {
    zombie = function_afbd7bd60c9f8ea5(var_64a6b24ca8582470);

    if(isDefined(zombie) && level.var_26b0e4fd32e52842) {
      var_64a6b24ca8582470 = 1;
    }
  }

  if(!var_64a6b24ca8582470) {
    if(level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size < level.var_a009ab14ee0d3223.var_5c8829ccd69f3862) {
      var_b8419a4ddf0383ef = function_4ed4fdc352e66c9(roundnumber);
      aitype = function_89b373d5f044b7c5();

      if(!isDefined(aitype)) {
        return;
      }

      var_462f6aba113cd52c = 0;

      if(isDefined(var_b8419a4ddf0383ef.exclusionlist)) {
        foreach(exclude in var_b8419a4ddf0383ef.exclusionlist) {
          if(aitype == exclude.aitype) {
            var_462f6aba113cd52c = 1;
          }
        }
      }

      if(function_e38caef3d0d7618a(aitype) == "special") {
        var_41ad1fe468915a91 = function_8ec904484436a94b();
        var_fcc0d26bbf31bbc0 = 0;

        foreach(zombie in level.var_a009ab14ee0d3223.var_b730d8849849a3b2) {
          if(isalive(zombie) && zombie.aicategory == "special") {
            var_fcc0d26bbf31bbc0++;
          }
        }

        if(var_fcc0d26bbf31bbc0 >= var_41ad1fe468915a91) {
          aitype = "zombie_base";
        }
      }

      if(!var_462f6aba113cd52c) {
        zombie = function_de48159d01090b97(aitype);

        if(zombie.aicategory == "special") {
          level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = arraycombineunique(level.var_a009ab14ee0d3223.var_b730d8849849a3b2, [zombie]);
          var_268e59c3544dca21 = spawnStruct();
          var_268e59c3544dca21.subclass = zombie.subclass;
          level.var_a009ab14ee0d3223.var_9d379c095fb6dce7 = arraycombineunique(level.var_a009ab14ee0d3223.var_9d379c095fb6dce7, [var_268e59c3544dca21]);
        } else if(zombie.aicategory == "elite") {
          level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = arraycombineunique(level.var_a009ab14ee0d3223.var_b730d8849849a3b2, [zombie]);
          var_268e59c3544dca21 = spawnStruct();
          var_268e59c3544dca21.subclass = zombie.subclass;
          level.var_a009ab14ee0d3223.var_d66e7149a8db73cb = arraycombineunique(level.var_a009ab14ee0d3223.var_d66e7149a8db73cb, [var_268e59c3544dca21]);
        }

        if(isDefined(zombie)) {
          if(isDefined(level.var_3c6a4eee7184de4e)) {
            zombie thread[[level.var_3c6a4eee7184de4e]]();
          } else {
            function_665d12eb3011ba8d(zombie, 1);
          }

          zombie thread function_3ac3ea659894a1a7(roundnumber);
          function_c7ecd6c49b518032(zombie);
          zombie.var_104b92bfbd83cbbb = "zm_round_spawning";
        }
      }
    }
  }
}

function function_70d1a99dd6bc4905() {
  foreach(special in level.var_a009ab14ee0d3223.var_b730d8849849a3b2) {
    if(!isalive(special)) {
      level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = arrayremove(level.var_a009ab14ee0d3223.var_b730d8849849a3b2, special);
    }
  }

  return level.var_a009ab14ee0d3223.var_b730d8849849a3b2.size;
}

function private function_8c69d9f0f6d77a68(entry) {
  if(!isDefined(entry.var_77bdde44b63bf08a)) {
    return true;
  }

  if(entry.var_77bdde44b63bf08a > gettime()) {
    return false;
  }

  return true;
}

function private function_29ebf04c404a5dd6(entry) {
  assert(function_8c69d9f0f6d77a68(entry), "<dev string:x156>");

  if(isDefined(entry.var_99a9647da52d4989)) {
    entry.var_77bdde44b63bf08a = gettime() + utility::function_4b74c15943231980(entry.var_99a9647da52d4989);
  }
}

function private function_486c40aa4be63f2f(index) {
  if(!isDefined(index)) {
    return 0;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_c9115f9792d366d7 = level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index];
  var_aec029c0c07f2f6e = var_c9115f9792d366d7.var_aec029c0c07f2f6e;

  if(roundnumber < var_aec029c0c07f2f6e) {
    return 0;
  }

  if(var_c9115f9792d366d7.var_bed174c26f31d8c7 != 0 && roundnumber < var_c9115f9792d366d7.var_bed174c26f31d8c7) {
    return 0;
  }

  numplayers = level.players.size;
  var_99820c5cb4e96aec = 1;

  if(numplayers > 1) {
    if(var_c9115f9792d366d7.var_528de2fdf1c1a9d9 <= level.var_a009ab14ee0d3223.var_939663239fc36ad7) {
      var_99820c5cb4e96aec = level.var_a009ab14ee0d3223.var_8a52ae780775b8b6;
    } else if(var_c9115f9792d366d7.var_528de2fdf1c1a9d9 <= level.var_a009ab14ee0d3223.var_1d3cc9f3d6d385f1 && var_c9115f9792d366d7.var_528de2fdf1c1a9d9 > level.var_a009ab14ee0d3223.var_939663239fc36ad7) {
      var_99820c5cb4e96aec = level.var_a009ab14ee0d3223.var_5b675df965b7d73c;
    } else {
      var_99820c5cb4e96aec = level.var_a009ab14ee0d3223.var_c68b71210be2bac1;
    }
  } else if(var_c9115f9792d366d7.var_528de2fdf1c1a9d9 < level.var_a009ab14ee0d3223.var_7fc3ad8b9bf70745) {
    var_99820c5cb4e96aec = level.var_a009ab14ee0d3223.var_f0837b0d2f437d8c;
  } else {
    var_99820c5cb4e96aec = level.var_a009ab14ee0d3223.var_8037eb378dce03e4;
  }

  return var_99820c5cb4e96aec;
}

function function_5103e4508a4b84c0(index, entry) {
  max_count = function_486c40aa4be63f2f(index);
  var_38474b517bee22d9 = level.var_a009ab14ee0d3223.var_d66e7149a8db73cb.size;

  foreach(var_d0c6b7fe2f128d03 in level.var_f4f8c9a351eaab32.var_e722b24f3444e929) {
    if(function_e38caef3d0d7618a(var_d0c6b7fe2f128d03.aitype) == "elite") {
      var_38474b517bee22d9++;
    }
  }

  if(var_38474b517bee22d9 >= max_count) {
    return 0;
  }

  if(!isDefined(entry)) {
    entry = level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index];
  }

  if(!function_8c69d9f0f6d77a68(entry)) {
    return 0;
  }

  if(level.var_609a4c84665ec35) {
    var_a8009fd4d58a1dd5 = [[level.var_609a4c84665ec35]]();
    return var_a8009fd4d58a1dd5;
  }

  return 1;
}

function private function_1c5e342854430bc3(index) {
  if(!isDefined(index)) {
    return 0;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_7c144cfe78ba9b0b = level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f[index];
  var_aec029c0c07f2f6e = var_7c144cfe78ba9b0b.var_aec029c0c07f2f6e;

  if(roundnumber < var_aec029c0c07f2f6e) {
    return 0;
  }

  var_c33f5796cdfd387 = 0;
  var_e9299b1c9798e152 = function_ad358cbb8158789e(roundnumber);
  percentage = 0;

  if(roundnumber < 20) {
    percentage = level.var_a009ab14ee0d3223.var_6b273737afad7ed8;
  } else if(roundnumber >= 20 && roundnumber < 30) {
    percentage = level.var_a009ab14ee0d3223.var_6b2bbd37afb29b61;
  } else if(roundnumber >= 30) {
    percentage = level.var_a009ab14ee0d3223.var_ce0744f85c599e51;
  }

  var_c33f5796cdfd387 = int(var_e9299b1c9798e152 * percentage);
  var_c33f5796cdfd387 = max(var_c33f5796cdfd387, 1);
  return var_c33f5796cdfd387;
}

function function_8ec904484436a94b() {
  if(getdvarint(@ "hash_3c05d1d16d772c9e", -1) >= 0) {
    return getdvarint(@ "hash_3c05d1d16d772c9e", -1);
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();
  numplayers = level.players.size;

  if(numplayers == 1) {
    if(roundnumber < level.var_a009ab14ee0d3223.var_f29e38a084754468) {
      return (level.var_a009ab14ee0d3223.var_114c9b76cfe55d9f ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_f29e38a084754468 && roundnumber < level.var_a009ab14ee0d3223.var_9d824eca78ebddd3) {
      return (level.var_a009ab14ee0d3223.var_114c9b76cfe55d9f ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_9d824eca78ebddd3 && roundnumber < level.var_a009ab14ee0d3223.var_b8da3410be0d1a98) {
      return (level.var_a009ab14ee0d3223.var_f7f2dbe985a94d6c ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_b8da3410be0d1a98 && roundnumber < level.var_a009ab14ee0d3223.var_78e3846a682aea5d) {
      return (level.var_a009ab14ee0d3223.var_619922d9754be68f ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_78e3846a682aea5d) {
      return 9999;
    }
  } else if(numplayers == 2) {
    if(roundnumber < level.var_a009ab14ee0d3223.var_cba01f8be7e5e23f) {
      return (level.var_a009ab14ee0d3223.var_1e7b50c32bd133a8 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_cba01f8be7e5e23f && roundnumber < level.var_a009ab14ee0d3223.var_216f16495abb4f8c) {
      return (level.var_a009ab14ee0d3223.var_1e7b50c32bd133a8 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_216f16495abb4f8c && roundnumber < level.var_a009ab14ee0d3223.var_430ba35a3bc0f32f) {
      return (level.var_a009ab14ee0d3223.var_ca2d151211f80bb3 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_430ba35a3bc0f32f && roundnumber < level.var_a009ab14ee0d3223.var_4ff30f95c0ba091a) {
      return (level.var_a009ab14ee0d3223.var_8e2837ddb910d098 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_4ff30f95c0ba091a) {
      return 9999;
    }
  } else if(numplayers == 3) {
    if(roundnumber < level.var_a009ab14ee0d3223.var_e5670225d7f8427e) {
      return (level.var_a009ab14ee0d3223.var_b1df0e3eb9f9195 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_e5670225d7f8427e && roundnumber < level.var_a009ab14ee0d3223.var_a235cd2304d50585) {
      return (level.var_a009ab14ee0d3223.var_b1df0e3eb9f9195 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_849a85995cefa0a9 && roundnumber < level.var_a009ab14ee0d3223.var_d4e8685c18b8d96e) {
      return (level.var_a009ab14ee0d3223.var_f59dfe5a495ba8ce ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_d4e8685c18b8d96e && roundnumber < level.var_a009ab14ee0d3223.var_7bc571f9a514040b) {
      return (level.var_a009ab14ee0d3223.var_85f2b3d8972dde85 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_7bc571f9a514040b) {
      return 9999;
    }
  } else if(numplayers >= 4) {
    if(roundnumber < level.var_a009ab14ee0d3223.var_57097f98d640b515) {
      return (level.var_a009ab14ee0d3223.var_37cefcc28a37369e ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_57097f98d640b515 && roundnumber < level.var_a009ab14ee0d3223.var_b34b2c4efbd534ee) {
      return (level.var_a009ab14ee0d3223.var_37cefcc28a37369e ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_849a85995cefa0a9 && roundnumber < level.var_a009ab14ee0d3223.var_c3d3093021b8aa05) {
      return (level.var_a009ab14ee0d3223.var_645577cb7a4a3a05 ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_c3d3093021b8aa05 && roundnumber < level.var_a009ab14ee0d3223.var_2d3c6157e712e2b0) {
      return (level.var_a009ab14ee0d3223.var_173b3a67663f4d4e ?? 1);
    } else if(roundnumber >= level.var_a009ab14ee0d3223.var_2d3c6157e712e2b0) {
      return 9999;
    }
  }

  return 1;
}

function function_22a217027ac6615c(index) {
  var_41ad1fe468915a91 = function_8ec904484436a94b();
  var_fcc0d26bbf31bbc0 = 0;

  foreach(zombie in level.var_a009ab14ee0d3223.var_b730d8849849a3b2) {
    if(isalive(zombie) && zombie.aicategory == "special") {
      var_fcc0d26bbf31bbc0++;
    }
  }

  if(var_fcc0d26bbf31bbc0 >= var_41ad1fe468915a91) {
    return false;
  }

  max_count = function_1c5e342854430bc3(index);

  if(level.var_a009ab14ee0d3223.var_9d379c095fb6dce7.size >= max_count) {
    return false;
  }

  entry = level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f[index];

  if(!function_8c69d9f0f6d77a68(entry)) {
    return false;
  }

  return true;
}

function private function_25f56352e22abcb1(index) {
  if(!isDefined(index)) {
    return 0;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_7c144cfe78ba9b0b = level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9[index];
  var_aec029c0c07f2f6e = var_7c144cfe78ba9b0b.var_aec029c0c07f2f6e;

  if(roundnumber < var_aec029c0c07f2f6e) {
    return 0;
  }

  var_c33f5796cdfd387 = 0;
  var_e9299b1c9798e152 = function_ad358cbb8158789e(roundnumber);
  percentage = 0;

  if(roundnumber < 20) {
    percentage = level.var_a009ab14ee0d3223.var_6e44161797bcde4f;
  } else if(roundnumber >= 20 && roundnumber < 30) {
    percentage = level.var_a009ab14ee0d3223.var_6e3f901797b7c1c6;
  } else if(roundnumber >= 30) {
    percentage = level.var_a009ab14ee0d3223.var_56c41c4cbf72797a;
  }

  var_c33f5796cdfd387 = int(var_e9299b1c9798e152 * percentage);
  var_c33f5796cdfd387 = max(var_c33f5796cdfd387, 1);
  return var_c33f5796cdfd387;
}

function function_3a0ab1f6903b730a(index) {
  max_count = function_25f56352e22abcb1(index);

  if(level.var_a009ab14ee0d3223.var_63798bb76ae9e64d.size >= max_count) {
    return false;
  }

  entry = level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9[index];

  if(!function_8c69d9f0f6d77a68(entry)) {
    return false;
  }

  return true;
}

function private function_678c569a34fbb6b9() {
  var_ea04b86c356927e = 0;
  var_19c74d0a9442d6ed = 0;

  foreach(index, entry in level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9) {
    var_1ccefe81a23f7ccb = function_25f56352e22abcb1(index);
    var_19c74d0a9442d6ed = max(var_19c74d0a9442d6ed, var_1ccefe81a23f7ccb);
  }

  var_ea04b86c356927e += int(var_19c74d0a9442d6ed);
  var_19c74d0a9442d6ed = 0;

  foreach(index, entry in level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f) {
    var_1ccefe81a23f7ccb = function_1c5e342854430bc3(index);
    var_19c74d0a9442d6ed = max(var_19c74d0a9442d6ed, var_1ccefe81a23f7ccb);
  }

  var_ea04b86c356927e += int(var_19c74d0a9442d6ed);
  var_19c74d0a9442d6ed = 0;

  foreach(index, entry in level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b) {
    var_1ccefe81a23f7ccb = function_486c40aa4be63f2f(index);
    var_19c74d0a9442d6ed = max(var_19c74d0a9442d6ed, var_1ccefe81a23f7ccb);
  }

  var_ea04b86c356927e += int(var_19c74d0a9442d6ed);
  return var_ea04b86c356927e;
}

function function_b585cd5bced9aea4() {}

function function_b1395b00814bd299(var_62e02beede8dde07, var_d1955bb71a7d15a, numplayers) {
  if(var_62e02beede8dde07 >= 1) {
    var_aad97459ddb147b7 = clamp(var_d1955bb71a7d15a.var_29c2ee2eb254f8d5 + var_d1955bb71a7d15a.var_4d1f1b9df63feffd * var_62e02beede8dde07, var_d1955bb71a7d15a.var_29c2ee2eb254f8d5, var_d1955bb71a7d15a.var_ae9d8d6388f2543a) ?? 0;

    if(numplayers == 2) {
      var_aad97459ddb147b7 = clamp(var_d1955bb71a7d15a.var_1ad671e17b49ed4f + var_d1955bb71a7d15a.var_4d1f1b9df63feffd * var_62e02beede8dde07, var_d1955bb71a7d15a.var_1ad671e17b49ed4f, var_d1955bb71a7d15a.var_2c5d5fd47e6e5f28) ?? 0;
    } else if(numplayers == 3) {
      var_aad97459ddb147b7 = clamp(var_d1955bb71a7d15a.var_1ad16be17b43b746 + var_d1955bb71a7d15a.var_4d1f1b9df63feffd * var_62e02beede8dde07, var_d1955bb71a7d15a.var_1ad16be17b43b746, var_d1955bb71a7d15a.var_2c5d5fd47e6e5f28) ?? 0;
    } else if(numplayers >= 4) {
      var_aad97459ddb147b7 = clamp(var_d1955bb71a7d15a.var_1abb6de17b2b8879 + var_d1955bb71a7d15a.var_4d1f1b9df63feffd * var_62e02beede8dde07, var_d1955bb71a7d15a.var_1abb6de17b2b8879, var_d1955bb71a7d15a.var_2c5d5fd47e6e5f28) ?? 0;
    }
  } else {
    var_aad97459ddb147b7 = var_d1955bb71a7d15a.var_29c2ee2eb254f8d5 ?? 0;

    if(numplayers == 2) {
      var_aad97459ddb147b7 = var_d1955bb71a7d15a.var_1ad671e17b49ed4f ?? 0;
    } else if(numplayers == 3) {
      var_aad97459ddb147b7 = var_d1955bb71a7d15a.var_1ad16be17b43b746 ?? 0;
    } else if(numplayers >= 4) {
      var_aad97459ddb147b7 = var_d1955bb71a7d15a.var_1abb6de17b2b8879 ?? 0;
    }
  }

  return var_aad97459ddb147b7;
}

function function_afbd7bd60c9f8ea5(var_64a6b24ca8582470) {
  function_d2c908e7f62ac5dc();
  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_e9299b1c9798e152 = function_ad358cbb8158789e(roundnumber);
  var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];
  numplayers = level.players.size;

  if(var_64a6b24ca8582470) {
    if(level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size < level.var_a009ab14ee0d3223.var_5c8829ccd69f3862) {
      var_62e02beede8dde07 = 0;

      if(isDefined(level.var_a009ab14ee0d3223.var_90e1d244c1410109[var_d1955bb71a7d15a.specialroundname])) {
        var_62e02beede8dde07 = level.var_a009ab14ee0d3223.var_90e1d244c1410109[var_d1955bb71a7d15a.specialroundname];
      }

      var_aad97459ddb147b7 = function_b1395b00814bd299(var_62e02beede8dde07, var_d1955bb71a7d15a, numplayers);

      if(var_aad97459ddb147b7 > 0) {
        var_1dd17952f61c8b4 = function_70d1a99dd6bc4905();

        if(var_1dd17952f61c8b4 >= var_aad97459ddb147b7) {
          return;
        }
      }

      aitype = function_89b373d5f044b7c5();

      if(!isDefined(aitype)) {
        return;
      }

      zombie = function_de48159d01090b97(aitype);

      if(isDefined(zombie)) {
        function_665d12eb3011ba8d(zombie, 1);
        function_c7ecd6c49b518032(zombie);
        zombie.var_104b92bfbd83cbbb = "special_zombie_spawn";
        level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = arraycombineunique(level.var_a009ab14ee0d3223.var_b730d8849849a3b2, [zombie]);
      }
    }

    return;
  }

  if(isDefined(level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber])) {
    var_4bf5ff777a463ed8 = level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber];
    level.var_a009ab14ee0d3223.var_9ae086885e903c0c[roundnumber].var_122d0041d67b9666 = 1;

    if(var_4bf5ff777a463ed8.var_7817982d154020ab == "elite" && function_5103e4508a4b84c0(var_4bf5ff777a463ed8.index)) {
      zombie = function_be0204e01b80d37f(roundnumber, var_4bf5ff777a463ed8.var_1024b930aa2cc8a2);

      if(zombie.aicategory == "elite") {
        level thread function_30faa377c3363900(var_4bf5ff777a463ed8.index, roundnumber, numplayers, var_4bf5ff777a463ed8);
      }

      if(function_80434b8ade390787(zombie)) {
        zombie.var_825b17c932865df = 1;
      }
    } else if(var_4bf5ff777a463ed8.var_7817982d154020ab == "special" && function_22a217027ac6615c(var_4bf5ff777a463ed8.index)) {
      zombie = function_be0204e01b80d37f(roundnumber, var_4bf5ff777a463ed8.var_1024b930aa2cc8a2);
    } else if(var_4bf5ff777a463ed8.var_7817982d154020ab == "normal" && function_3a0ab1f6903b730a(var_4bf5ff777a463ed8.index)) {
      zombie = function_be0204e01b80d37f(roundnumber, var_4bf5ff777a463ed8.var_1024b930aa2cc8a2);
    }

    return zombie;
  }

  level.var_a009ab14ee0d3223.var_4fcb67d418d85735 = arrayrandomize(level.var_a009ab14ee0d3223.var_4fcb67d418d85735);

  for(entry_i = 0; entry_i < level.var_a009ab14ee0d3223.var_4fcb67d418d85735.size; entry_i++) {
    entry = level.var_a009ab14ee0d3223.var_4fcb67d418d85735[entry_i];
    var_9434b90ea25429f6 = 0;

    if(entry.var_7817982d154020ab == "elite") {
      index = function_f02c63b99c9614c9(level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b, entry);

      if(function_5103e4508a4b84c0(index)) {
        var_9434b90ea25429f6 = 1;
      }
    } else if(entry.var_7817982d154020ab == "special") {
      index = function_f02c63b99c9614c9(level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f, entry);

      if(function_22a217027ac6615c(index)) {
        var_9434b90ea25429f6 = 1;
      }
    } else if(entry.var_7817982d154020ab == "normal") {
      index = function_f02c63b99c9614c9(level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9, entry);

      if(function_3a0ab1f6903b730a(index)) {
        var_9434b90ea25429f6 = 1;
      }
    }

    if(var_9434b90ea25429f6) {
      zombie = function_be0204e01b80d37f(roundnumber, entry.var_1024b930aa2cc8a2);

      if(isDefined(zombie)) {
        function_29ebf04c404a5dd6(entry);

        if(zombie.aicategory == "elite") {
          level thread function_30faa377c3363900(index, roundnumber, numplayers, entry);
        }

        if(function_80434b8ade390787(zombie)) {
          zombie.var_825b17c932865df = 1;
        }
      }

      return zombie;
    }
  }
}

function private function_58c1db68b1b5a98a() {
  level.var_a009ab14ee0d3223.var_4fcb67d418d85735 = [];
  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_728edbf82f7a6dd = 1;

  if(roundnumber < 20) {
    var_728edbf82f7a6dd = level.var_a009ab14ee0d3223.var_69a7030275dd9c9c;
  } else if(roundnumber >= 20 && roundnumber < 30) {
    var_728edbf82f7a6dd = level.var_a009ab14ee0d3223.var_bda668de764a73ed;
  } else if(roundnumber >= 30 && roundnumber <= level.var_a009ab14ee0d3223.var_f0fd654a9847809b) {
    var_728edbf82f7a6dd = level.var_a009ab14ee0d3223.var_dd86aa356951f6bc;
  } else if(roundnumber > level.var_a009ab14ee0d3223.var_f0fd654a9847809b) {
    var_728edbf82f7a6dd = 999;
  }

  if(var_728edbf82f7a6dd <= 0) {
    return;
  }

  var_838854059ba807b2 = [];

  foreach(index, var_c9115f9792d366d7 in level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b) {
    if(function_5103e4508a4b84c0(index, var_c9115f9792d366d7)) {
      var_838854059ba807b2[var_838854059ba807b2.size] = "elite";
      var_728edbf82f7a6dd -= 1;
      break;
    }
  }

  for(types = ["normal", "special"]; types.size > 0 && var_728edbf82f7a6dd > 0; types = arrayremove(types, type)) {
    type = utility::array_random(types);
    var_728edbf82f7a6dd -= 1;

    if(type == "special") {
      foreach(index, var_7c144cfe78ba9b0b in level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f) {
        if(function_22a217027ac6615c(index)) {
          var_838854059ba807b2[var_838854059ba807b2.size] = "special";
          break;
        }
      }

      continue;
    }

    if(type == "normal") {
      foreach(index, var_1edb114b9f67ce5f in level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9) {
        if(function_3a0ab1f6903b730a(index)) {
          var_838854059ba807b2[var_838854059ba807b2.size] = "normal";
          break;
        }
      }
    }
  }

  foreach(type in var_838854059ba807b2) {
    if(type == "elite") {
      foreach(index, entry in level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b) {
        if(function_5103e4508a4b84c0(index)) {
          level.var_a009ab14ee0d3223.var_4fcb67d418d85735[level.var_a009ab14ee0d3223.var_4fcb67d418d85735.size] = entry;
        }
      }

      continue;
    }

    if(type == "special") {
      foreach(index, entry in level.var_a009ab14ee0d3223.var_8eb34c1c71c1333f) {
        if(function_22a217027ac6615c(index)) {
          level.var_a009ab14ee0d3223.var_4fcb67d418d85735[level.var_a009ab14ee0d3223.var_4fcb67d418d85735.size] = entry;
        }
      }

      continue;
    }

    if(type == "normal") {
      foreach(index, entry in level.var_a009ab14ee0d3223.var_48700cdf9eaa7f9) {
        if(function_3a0ab1f6903b730a(index)) {
          level.var_a009ab14ee0d3223.var_4fcb67d418d85735[level.var_a009ab14ee0d3223.var_4fcb67d418d85735.size] = entry;
        }
      }
    }
  }
}

function function_30faa377c3363900(index, roundnumber, numplayers, var_c9115f9792d366d7) {
  level endon(#"game_ended");

  if(roundnumber >= var_c9115f9792d366d7.var_dcf519ba5ddfcb9e) {
    if(numplayers > 1) {
      var_bed174c26f31d8c7 = roundnumber + randomintrange(var_c9115f9792d366d7.var_3708b6dda0c9ac40, var_c9115f9792d366d7.var_36e5ccdda0a394ea + 1);
    } else {
      var_bed174c26f31d8c7 = roundnumber + randomintrange(var_c9115f9792d366d7.var_a30fe78ee3022427, var_c9115f9792d366d7.var_a332d58ee3284449 + 1);
    }
  } else if(numplayers > 1) {
    var_bed174c26f31d8c7 = roundnumber + randomintrange(var_c9115f9792d366d7.var_c3a7b23c3e2683a6, var_c9115f9792d366d7.var_c3cac43c3e4cf2f4 + 1);
  } else {
    var_bed174c26f31d8c7 = roundnumber + randomintrange(var_c9115f9792d366d7.var_5aa2b29a430b14d9, var_c9115f9792d366d7.var_5a7fc49a42e4f4b7 + 1);
  }

  level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_cea9d3c969c0d633 = var_bed174c26f31d8c7;
  level.var_6781718da4f78d1c waittill(#"hash_ebf555762278f138");
  level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_528de2fdf1c1a9d9++;
  level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_bed174c26f31d8c7 = var_bed174c26f31d8c7;
  level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_cea9d3c969c0d633 = undefined;
}

function function_be0204e01b80d37f(roundnumber, var_d1cedc5980ddf715) {
  if(!isDefined(var_d1cedc5980ddf715)) {
    return;
  }

  aitype = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(var_d1cedc5980ddf715);

  if(!isDefined(aitype)) {
    return;
  }

  var_f032ae6bea6d620a = function_72d799cfe7912405();

  if(isDefined(level.var_a009ab14ee0d3223.var_ffd1e6c992abef73) && level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_f032ae6bea6d620a] <= 0) {
    return;
  }

  if(level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype]) {
    count = level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype].size;
    aitype = level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype][randomint(count)];
  }

  zombie = function_de48159d01090b97(aitype);

  if(isDefined(zombie)) {
    level.var_a009ab14ee0d3223.var_ffd1e6c992abef73[var_f032ae6bea6d620a]--;
    function_665d12eb3011ba8d(zombie, 1);
    function_c7ecd6c49b518032(zombie);
    zombie.var_104b92bfbd83cbbb = "mixed_zombie_spawn";
    zombie thread function_3ac3ea659894a1a7(roundnumber);
    level.var_a009ab14ee0d3223.var_b730d8849849a3b2 = arraycombineunique(level.var_a009ab14ee0d3223.var_b730d8849849a3b2, [zombie]);
    var_268e59c3544dca21 = spawnStruct();
    var_268e59c3544dca21.subclass = zombie.subclass;

    if(zombie.aicategory == "elite") {
      level.var_a009ab14ee0d3223.var_d66e7149a8db73cb[level.var_a009ab14ee0d3223.var_d66e7149a8db73cb.size] = var_268e59c3544dca21;
    } else if(zombie.aicategory == "special") {
      level.var_a009ab14ee0d3223.var_9d379c095fb6dce7[level.var_a009ab14ee0d3223.var_9d379c095fb6dce7.size] = var_268e59c3544dca21;
    } else if(zombie.aicategory == "normal") {
      level.var_a009ab14ee0d3223.var_63798bb76ae9e64d[level.var_a009ab14ee0d3223.var_63798bb76ae9e64d.size] = var_268e59c3544dca21;
    }
  }

  return zombie;
}

function function_45bd2c072cb4631a() {
  var_a65748ac22444a01 = [];
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.ignore_enemy_count) {
      continue;
    }

    if(zombie.aicategory == "elite") {
      continue;
    }

    if(zombie status_effects::function_98e705c3c729bbbc("charm")) {
      continue;
    }

    var_a65748ac22444a01[var_a65748ac22444a01.size] = zombie;
  }

  return var_a65748ac22444a01;
}

function function_1451667b00ffb21d(params) {
  if(level.var_a009ab14ee0d3223.state == 1) {
    if(function_a3eb5c41f1b21931() && zm_cleanup_manager::function_cf46007d9d461bd9() == 0) {
      var_f0246bce5bdea692 = function_45bd2c072cb4631a();

      if(!level.var_a009ab14ee0d3223.var_a07b129aac45da61 && var_f0246bce5bdea692.size <= 8) {
        if(var_f0246bce5bdea692.size == 1 && level.var_a009ab14ee0d3223.var_e128d3d80a5672c4.size > 0) {
          var_3be17285fbc518f7 = level.var_a009ab14ee0d3223.var_e128d3d80a5672c4[level.var_a009ab14ee0d3223.var_e128d3d80a5672c4.size - 1];
          function_17c7b9075fa1b886(var_3be17285fbc518f7);
        }

        foreach(zombie in var_f0246bce5bdea692) {
          zombie namespace_659599414270bd0a::function_80623a2279a4d888();
        }

        level.var_a009ab14ee0d3223.var_a07b129aac45da61 = 1;
      }

      if(var_f0246bce5bdea692.size <= level.var_a009ab14ee0d3223.var_d685b0049c84326) {
        if(isai(self)) {
          thread on_round_last_ai_killed(params.eattacker);
        }

        level.var_a009ab14ee0d3223.state = 2;
      }
    }
  }
}

function function_b2cd1d9c564cbf6e(params) {
  if(!isDefined(level.var_a009ab14ee0d3223.var_e128d3d80a5672c4)) {
    level.var_a009ab14ee0d3223.var_e128d3d80a5672c4 = [];
  }

  level.var_a009ab14ee0d3223.var_e128d3d80a5672c4[level.var_a009ab14ee0d3223.var_e128d3d80a5672c4.size] = self;

  if(function_17c7b9075fa1b886(self)) {
    return;
  }

  if(level.var_a009ab14ee0d3223.state == 1) {
    function_1451667b00ffb21d(params);
  }
}

function function_17c7b9075fa1b886(var_3be17285fbc518f7) {
  if(!function_a3eb5c41f1b21931() || zm_cleanup_manager::function_cf46007d9d461bd9() != 0) {
    return false;
  }

  var_f0246bce5bdea692 = function_45bd2c072cb4631a();

  if(var_f0246bce5bdea692.size != 1 || var_f0246bce5bdea692[0] == var_3be17285fbc518f7 || !isalive(var_f0246bce5bdea692[0])) {
    return false;
  }

  if(var_f0246bce5bdea692[0] val::get("qol_turned_second_to_last_zombie")) {
    return true;
  }

  var_f0246bce5bdea692[0] val::set("qol_turned_second_to_last_zombie", "ignoreme", 1);
  var_f0246bce5bdea692[0] thread function_62c40a2813627612(var_3be17285fbc518f7);
  return true;
}

function on_brainrot_end(sparams) {
  level.var_a009ab14ee0d3223.var_e128d3d80a5672c4 = utility::array_removedead_or_dying(level.var_a009ab14ee0d3223.var_e128d3d80a5672c4);
  newarray = [];

  foreach(zombie in level.var_a009ab14ee0d3223.var_e128d3d80a5672c4) {
    if(!zombie zombie_utils::function_bf1464d09f4e4b40()) {
      continue;
    }

    newarray[newarray.size] = zombie;
  }

  level.var_a009ab14ee0d3223.var_e128d3d80a5672c4 = newarray;
}

function function_62c40a2813627612(var_965cfd62c65068da) {
  self endon(#"death");
  var_965cfd62c65068da waittill(#"death");

  if(level.var_a009ab14ee0d3223.var_e128d3d80a5672c4 && level.var_a009ab14ee0d3223.var_e128d3d80a5672c4.size > 0) {
    var_caf4d46a329c3fb = 1;

    while(var_caf4d46a329c3fb) {
      var_caf4d46a329c3fb = 0;

      foreach(var_5dcac18125c69774 in level.var_a009ab14ee0d3223.var_e128d3d80a5672c4) {
        if(isalive(var_5dcac18125c69774)) {
          var_caf4d46a329c3fb = 1;
        }
      }

      waitframe();
    }
  }

  val::reset("qol_turned_second_to_last_zombie", "ignoreme");
}

function function_a3eb5c41f1b21931() {
  return istrue(level.var_a009ab14ee0d3223.var_59c4f3931d764b9c);
}

function function_7c08fdc922a2cf9(var_ff14560f18df2181) {
  level.var_a009ab14ee0d3223.var_7df4ab89b6bd7bd6 = var_ff14560f18df2181;
}

function function_2dfe1b653adf9c0d() {
  return istrue(level.var_a009ab14ee0d3223.var_7df4ab89b6bd7bd6);
}

function function_5f35aa2e209190da(var_41b74f6a56a15c14, var_266344cf3c813ffe) {
  if(level.var_7f29a2c7fe5ec0ef) {
    return [[level.var_7f29a2c7fe5ec0ef]]();
  }

  var_ac07512145efb190 = level.players.size;
  var_f0246bce5bdea692 = function_45bd2c072cb4631a();
  var_bdc9e352a85d81c1 = var_ac07512145efb190 + 4 + int(var_41b74f6a56a15c14 % 2);

  if(var_f0246bce5bdea692.size < var_bdc9e352a85d81c1) {
    return 0.1;
  }

  if(isDefined(var_266344cf3c813ffe)) {
    if(var_266344cf3c813ffe.var_c77a2bb3ee36c2c9) {
      var_f8de000b57a99714 = level.var_a009ab14ee0d3223.var_883bfe37c0fd93a3[var_266344cf3c813ffe.specialroundname];
      assert(isDefined(var_f8de000b57a99714), "<dev string:x1a5>" + var_266344cf3c813ffe.specialroundname);
      n_delay = [[var_f8de000b57a99714]](var_41b74f6a56a15c14, var_266344cf3c813ffe);
      return n_delay;
    }
  }

  switch (var_ac07512145efb190) {
    case 1:
      n_delay = 1.5;
      break;
    case 2:
      n_delay = 1.125;
      break;
    case 3:
      n_delay = 0.6675;
      break;
    case 4:
      n_delay = 0.5025;
      break;
    default:
      n_delay = 0.4125;
      break;
  }

  var_41b74f6a56a15c14 = min(var_41b74f6a56a15c14, 60);

  for(i = 1; i < var_41b74f6a56a15c14; i++) {
    n_delay *= 0.95;

    if(n_delay <= 0.1) {
      n_delay = 0.1;
      break;
    }
  }

  return n_delay;
}

function function_6211dbc10409aa10(var_449ba344aff6c119) {
  if(isDefined(var_449ba344aff6c119)) {
    roundnumber = var_449ba344aff6c119;
  } else {
    roundnumber = zm_round_logic::function_c00961f92fc28240();
  }

  if(roundnumber == 1 && level.var_a009ab14ee0d3223.var_f374ba2d1651228a == 1) {
    movespeed = 1;
  } else {
    movespeed = roundnumber * level.var_a009ab14ee0d3223.movespeedmultiplier;
    movespeed = int(clamp(movespeed, 1, 237));
  }

  if(roundnumber >= level.var_a009ab14ee0d3223.supersprintinground) {
    if(roundnumber != level.var_a009ab14ee0d3223.supersprintinground) {
      var_ed2f54280944eb53 = level.var_a009ab14ee0d3223.var_21c97e4bd76e8702 + (roundnumber - level.var_a009ab14ee0d3223.supersprintinground) * level.var_a009ab14ee0d3223.var_3756709e67f5764a;
    } else {
      var_ed2f54280944eb53 = level.var_a009ab14ee0d3223.var_21c97e4bd76e8702;
    }

    var_e49e8bc18def774e = clamp(var_ed2f54280944eb53, level.var_a009ab14ee0d3223.var_21c97e4bd76e8702, level.var_a009ab14ee0d3223.var_5f62e94a2cd0a294);

    if(utility::percent_chance(var_e49e8bc18def774e)) {
      return (level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("super_sprint" == "super_sprint" || "super_sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "super_sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "super_sprint" == "sprint" ? "run" : "super_sprint");
    } else {
      movespeed = level.var_a009ab14ee0d3223.supersprintinground * level.var_a009ab14ee0d3223.movespeedmultiplier;
    }
  }

  if(function_2aca523b730669ad(roundnumber)) {
    movespeed = int(max(movespeed, 36));
  }

  movespeed = randomintrange(movespeed, movespeed + level.var_a009ab14ee0d3223.movespeedoffset);
  movespeed = zm_utility::function_3aa660fdfe227adb(movespeed);
  return level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && (movespeed == "super_sprint" || movespeed == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && movespeed == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && movespeed == "sprint" ? "run" : movespeed;
}

function private function_dd4b8070d89e62c(zombie, round_number) {
  if(!level.var_9209eecc9aff21ad) {
    zombie namespace_9d8e359c3b1041e5::function_b2ccfa9f49ce6938(round_number);
  }

  if(isDefined(level.var_3c6a4eee7184de4e)) {
    zombie thread[[level.var_3c6a4eee7184de4e]]();
    return;
  }

  function_665d12eb3011ba8d(zombie, 3);
}

function function_ad358cbb8158789e(var_41b74f6a56a15c14) {
  var_ac07512145efb190 = level.players.size;
  max_count = 24;
  var_92715e480a73e6b1 = 6;
  var_acecb1df010e120f = 1;

  if(isfunction(level.var_4be693528db27813)) {
    max_count = [[level.var_4be693528db27813]](var_41b74f6a56a15c14, var_ac07512145efb190);
    return max_count;
  }

  var_de517f97a9d8d594 = function_4ed4fdc352e66c9(var_41b74f6a56a15c14);

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_41b74f6a56a15c14])) {
    max_count = function_4cb707ebe1a3ff9(var_41b74f6a56a15c14);
  } else if(var_de517f97a9d8d594.roundnumber == var_41b74f6a56a15c14) {
    switch (var_ac07512145efb190) {
      case 1:
        max_count = var_de517f97a9d8d594.roundcount;
        break;
      case 2:
        max_count = var_de517f97a9d8d594.var_a42625720c9305fb;
        break;
      case 3:
        max_count = var_de517f97a9d8d594.var_a4221f720c8f02f2;
        break;
      default:
        max_count = var_de517f97a9d8d594.var_a42f31720c9d3f0d;
        break;
    }
  } else {
    if(var_ac07512145efb190 == 1) {
      var_14ff58d0d4520cc4 = level.var_a009ab14ee0d3223.var_7b8339d2f66a3028;
      var_43e8a3181b2fbda5 = level.var_a009ab14ee0d3223.linearscalarsolo;
      var_cc5b9dd7d354cecb = level.var_a009ab14ee0d3223.var_9c1c9413c30befe7;
    } else {
      var_14ff58d0d4520cc4 = level.var_a009ab14ee0d3223.var_5c020d5f56ef385e;
      var_43e8a3181b2fbda5 = level.var_a009ab14ee0d3223.linearscalarcoop;
      var_cc5b9dd7d354cecb = 0.5 + var_ac07512145efb190 / 2;
    }

    if(var_41b74f6a56a15c14 < var_14ff58d0d4520cc4) {
      var_43e8a3181b2fbda5 = level.var_a009ab14ee0d3223.exponentialscalar;
      multiplier = var_41b74f6a56a15c14 / 5;

      if(multiplier < 1) {
        multiplier = 1;
      }

      multiplier *= var_41b74f6a56a15c14 * var_43e8a3181b2fbda5;
    } else {
      multiplier = var_41b74f6a56a15c14 * var_43e8a3181b2fbda5;
    }

    max_count += int(var_cc5b9dd7d354cecb * var_92715e480a73e6b1 * multiplier);
    max_count = clamp(max_count, 24, 2147483647);
  }

  return max_count;
}

function function_7bc6c60ab4c5c903() {
  var_d7353168acb32c7e = level.var_a009ab14ee0d3223.var_5c8829ccd69f3862;
  var_6ecc4faadeb66114 = 0;
  zombies = getaispeciesarray("all", "zombie");

  foreach(zombie in zombies) {
    if(isalive(zombie) && zombie.team != level.player.team && !zombie.ignore_enemy_count) {
      var_6ecc4faadeb66114++;
    }
  }

  var_6283e357a4e52a5 = 0;
  var_6283e357a4e52a5 = level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 - level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size;
  var_6283e357a4e52a5 += zm_cleanup_manager::function_cf46007d9d461bd9();
  progresspercentage = 100;

  if(var_d7353168acb32c7e > 0) {
    var_9292a405c36592f = 1 - (var_6283e357a4e52a5 + var_6ecc4faadeb66114) / var_d7353168acb32c7e;
    progresspercentage = var_9292a405c36592f * 100;
  }

  return progresspercentage;
}

function function_d6eb585544b35e3() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist)) {
    randomindex = 0;

    if(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist.size > 0) {
      randomindex = randomintrange(0, level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist.size);
    }

    return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist[randomindex].var_bf4e4c0883bcecbf;
  }
}

function function_89b373d5f044b7c5() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    var_d1cedc5980ddf715 = function_d6eb585544b35e3();
    aitype = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(var_d1cedc5980ddf715);
    return aitype;
  }

  var_de517f97a9d8d594 = function_4ed4fdc352e66c9(roundnumber);

  if(isDefined(var_de517f97a9d8d594.ailist)) {
    aitype = namespace_c7157c2cd884c5d5::function_d34f63bc9c24e432(var_de517f97a9d8d594.ailist);

    if(level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype]) {
      count = level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype].size;
      return level.var_a009ab14ee0d3223.var_5972f94205c7fe96[aitype][randomint(count)];
    }

    return aitype;
  } else {
    assertmsg("<dev string:x1db>");
  }

  return "t10_spawner_zm_zombie";
}

function function_4ed4fdc352e66c9(roundnumber) {
  for(roundindex = roundnumber; roundindex >= 1; roundindex--) {
    if(isDefined(level.var_a009ab14ee0d3223.var_bb3be8e0341ae1eb[roundindex])) {
      var_de517f97a9d8d594 = level.var_a009ab14ee0d3223.var_bb3be8e0341ae1eb[roundindex];
      return var_de517f97a9d8d594;
    }
  }
}

function function_e4e8cfdae03715ea() {
  return level.var_a009ab14ee0d3223 val::get("pause_zombie_spawning");
}

function function_b1aacaee86092345(var_7d3fd4280bf351ea, var_416a12f01f34bb88) {
  if(var_7d3fd4280bf351ea) {
    function_3ae65c0ee8e9c32b(0);
    level.var_a009ab14ee0d3223 val::set(var_416a12f01f34bb88, "pause_zombie_spawning", 1);
    level utility::flag_set("pause_round_timeout");
  } else {
    function_3ae65c0ee8e9c32b(1);
    level.var_a009ab14ee0d3223 val::reset_all(var_416a12f01f34bb88);
    level utility::flag_clear("pause_round_timeout");
  }

  level.var_a009ab14ee0d3223.var_3d4f61bfa1003fcd = istrue(level.var_a009ab14ee0d3223.b_value_pause_zombie_spawning);
}

function private function_aca6dc1b9ce0745(round_number, var_80582680fb6150ec, var_3c533231c61b6e85) {
  if(level.var_a009ab14ee0d3223.var_90e1d244c1410109[var_80582680fb6150ec] == 0) {
    return false;
  } else if(level.var_a009ab14ee0d3223.specialroundspawns[round_number].specialroundtier <= var_3c533231c61b6e85.specialroundtier) {
    return false;
  }

  return true;
}

function function_9ed45d9ed2f7c248(roundnumber, var_3c533231c61b6e85) {
  self notify(#"hash_87075a0ab1236d94");
  self endon(#"hash_87075a0ab1236d94");

  if(isDefined(var_3c533231c61b6e85.var_47a8be5d3ffd24a) && var_3c533231c61b6e85.var_47a8be5d3ffd24a != 0 && var_3c533231c61b6e85.var_47a8be5d3ffd24a < roundnumber) {
    return;
  }

  while(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(var_3c533231c61b6e85.var_47a8be5d3ffd24a) && var_3c533231c61b6e85.var_47a8be5d3ffd24a != 0 && var_3c533231c61b6e85.var_47a8be5d3ffd24a < roundnumber) {
      return;
    }

    if(function_aca6dc1b9ce0745(roundnumber, level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].specialroundname, var_3c533231c61b6e85)) {
      var_610a1ae8b7800cec = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];
      level.var_a009ab14ee0d3223.specialroundspawns[roundnumber] = var_3c533231c61b6e85;
      roundnumber++;
      function_9ed45d9ed2f7c248(roundnumber, var_610a1ae8b7800cec);
      return;
    }

    roundnumber++;
  }

  waitframe();

  if(!isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    var_579fe1ee0a0fc127 = spawnStruct();
    var_579fe1ee0a0fc127.roundnumber = roundnumber;
    var_579fe1ee0a0fc127.ailist = var_3c533231c61b6e85.ailist;
    var_579fe1ee0a0fc127.var_e28b1bf3be5e30f2 = var_3c533231c61b6e85.var_e28b1bf3be5e30f2;
    var_579fe1ee0a0fc127.var_e26825f3be37ff38 = var_3c533231c61b6e85.var_e26825f3be37ff38;
    var_579fe1ee0a0fc127.var_16f342b397743f5 = var_3c533231c61b6e85.var_16f342b397743f5;
    var_579fe1ee0a0fc127.var_1921e2b399d5b4b = var_3c533231c61b6e85.var_1921e2b399d5b4b;
    var_579fe1ee0a0fc127.specialroundtier = var_3c533231c61b6e85.specialroundtier;
    var_579fe1ee0a0fc127.specialroundname = var_3c533231c61b6e85.specialroundname;
    var_579fe1ee0a0fc127.var_562e39c780ef0fa4 = var_3c533231c61b6e85.var_562e39c780ef0fa4;
    var_579fe1ee0a0fc127.var_21ac207e2908c5c8 = var_3c533231c61b6e85.var_21ac207e2908c5c8;
    var_579fe1ee0a0fc127.var_4306ca79c64fad3b = var_3c533231c61b6e85.var_4306ca79c64fad3b;
    var_579fe1ee0a0fc127.var_42f9b879c6417120 = var_3c533231c61b6e85.var_42f9b879c6417120;
    var_579fe1ee0a0fc127.var_42fdbe79c6457429 = var_3c533231c61b6e85.var_42fdbe79c6457429;
    var_579fe1ee0a0fc127.var_4313bc79c65da2f6 = var_3c533231c61b6e85.var_4313bc79c65da2f6;
    var_579fe1ee0a0fc127.var_52bfbe9e13deb4c7 = var_3c533231c61b6e85.var_52bfbe9e13deb4c7;
    var_579fe1ee0a0fc127.var_1fb01024d9a5c081 = var_3c533231c61b6e85.var_1fb01024d9a5c081;
    var_579fe1ee0a0fc127.var_eec8f2844cac48b5 = var_3c533231c61b6e85.var_eec8f2844cac48b5;
    var_579fe1ee0a0fc127.var_10d082d4638b156b = var_3c533231c61b6e85.var_10d082d4638b156b;
    var_579fe1ee0a0fc127.var_9bb7dd09100f8ce2 = var_3c533231c61b6e85.var_9bb7dd09100f8ce2;
    var_579fe1ee0a0fc127.roundendrewardlist = var_3c533231c61b6e85.roundendrewardlist;
    var_579fe1ee0a0fc127.var_4d1f1b9df63feffd = var_3c533231c61b6e85.var_4d1f1b9df63feffd;
    var_579fe1ee0a0fc127.var_ae9d8d6388f2543a = var_3c533231c61b6e85.var_ae9d8d6388f2543a;
    var_579fe1ee0a0fc127.var_2c5d5fd47e6e5f28 = var_3c533231c61b6e85.var_2c5d5fd47e6e5f28;
    var_579fe1ee0a0fc127.var_29c2ee2eb254f8d5 = var_3c533231c61b6e85.var_29c2ee2eb254f8d5;
    var_579fe1ee0a0fc127.var_1ad671e17b49ed4f = var_3c533231c61b6e85.var_1ad671e17b49ed4f;
    var_579fe1ee0a0fc127.var_1ad16be17b43b746 = var_3c533231c61b6e85.var_1ad16be17b43b746;
    var_579fe1ee0a0fc127.var_1abb6de17b2b8879 = var_3c533231c61b6e85.var_1abb6de17b2b8879;
    var_579fe1ee0a0fc127.var_c77a2bb3ee36c2c9 = var_3c533231c61b6e85.var_c77a2bb3ee36c2c9;
    var_579fe1ee0a0fc127.var_47a8be5d3ffd24a = var_3c533231c61b6e85.var_47a8be5d3ffd24a;

    foreach(aispawnlist in var_579fe1ee0a0fc127.ailist) {
      if(isDefined(aispawnlist.spawncount) && aispawnlist.spawncount != 0) {
        aispawnlist.spawncount = 0;
      }
    }

    level.var_a009ab14ee0d3223.specialroundspawns[roundnumber] = var_579fe1ee0a0fc127;
  }

  level callback::callback("special_round_scheduled", {
    #roundnumber: roundnumber
  });
}

function function_eac31e771f56391a() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_10d082d4638b156b)) {
      return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_10d082d4638b156b;
    } else {
      var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
      return var_fc55918397ad472f.var_173409ea30ca0648;
    }

    return;
  }

  var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
  return var_fc55918397ad472f.var_173409ea30ca0648;
}

function function_731e9691bd12b58f() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_9bb7dd09100f8ce2)) {
      return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_9bb7dd09100f8ce2;
    } else {
      var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
      return var_fc55918397ad472f.var_236f8dae1eb0411d;
    }

    return;
  }

  var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
  return var_fc55918397ad472f.var_236f8dae1eb0411d;
}

function function_dea06a34aeea707d() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_52bfbe9e13deb4c7)) {
      return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_52bfbe9e13deb4c7;
    } else {
      var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
      return var_fc55918397ad472f.normaldroplist;
    }

    return;
  }

  var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
  return var_fc55918397ad472f.normaldroplist;
}

function function_dc38a7b6d572496f() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_1fb01024d9a5c081)) {
      return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_1fb01024d9a5c081;
    } else {
      var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
      return var_fc55918397ad472f.specialdroplist;
    }

    return;
  }

  var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
  return var_fc55918397ad472f.specialdroplist;
}

function function_350ae5b344b92adb() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber])) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_eec8f2844cac48b5)) {
      return level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].var_eec8f2844cac48b5;
    } else {
      var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
      return var_fc55918397ad472f.elitedroplist;
    }

    return;
  }

  var_fc55918397ad472f = function_4ed4fdc352e66c9(roundnumber);
  return var_fc55918397ad472f.elitedroplist;
}

function function_a7a5164e5196f1b7() {
  level endon(#"game_ended");
  var_2ee3cc99fe1b3b40 = level.var_a009ab14ee0d3223.var_da24f5c6bb59b76a;
  var_ff7b056ff8b6a6f5 = level.var_a009ab14ee0d3223.var_d41ffa914f85b3a9;

  while(true) {
    roundnumber = zm_round_logic::function_c00961f92fc28240();
    var_ea66d4e0c6f1ff00 = level.var_a009ab14ee0d3223.state;

    if(roundnumber < var_2ee3cc99fe1b3b40) {
      wait 3;
      continue;
    }

    if(var_ea66d4e0c6f1ff00 != 1) {
      wait 3;
      continue;
    }

    var_f0246bce5bdea692 = function_45bd2c072cb4631a();

    if(var_f0246bce5bdea692.size <= var_ff7b056ff8b6a6f5 && var_f0246bce5bdea692.size > 0) {
      zombies = var_f0246bce5bdea692;

      foreach(zombie in zombies) {
        if(isalive(zombie)) {
          zombie thread function_ae2bf091ba63078f();
        }
      }
    }

    wait 3;
  }
}

function private function_ae2bf091ba63078f() {
  if(self.var_14934b39c3a69040) {
    return;
  }

  if(isalive(self)) {
    if(!function_ef4f01ab7c2806e0(self)) {
      return;
    }

    self.var_14934b39c3a69040 = 1;
    zombie_utils::function_a8ce00e0448cb6f0("sprint", "speedup", 4);
  }
}

function private on_round_last_ai_killed(attacker) {
  params = spawnStruct();
  params.ai = self;
  params.attacker = attacker;
  params.var_3dc3592654238f63 = level.var_a009ab14ee0d3223.var_3dc3592654238f63;

  if(params.var_3dc3592654238f63) {
    var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[zm_round_logic::function_c00961f92fc28240()];
    params.roundendrewardlist = var_d1955bb71a7d15a.roundendrewardlist;
  }

  if(isDefined(self.var_664fc2b93d674b62)) {
    params.var_664fc2b93d674b62 = self.var_664fc2b93d674b62;
  }

  level callback::callback("on_round_last_ai_killed", params);
}

function private function_80434b8ade390787(zombie) {
  if(isDefined(zombie) && zombie.aicategory == "elite") {
    return true;
  }

  return false;
}

function function_bf27d914a0d9ae6c() {
  utility::flag_wait("zm_round_spawning_init_data_done");
  setdvarifuninitialized(@ "hash_cfc3eea82ec8401", 1);

  if(getdvarint(@ "hash_cfc3eea82ec8401") == 1) {
    level._effect["scrnfx_special_round"] = loadfxasset(level.var_a009ab14ee0d3223.var_f82d7f279e97e0a9);
    level._effect["special_round_cam_vfx"] = loadfxasset(level.var_a009ab14ee0d3223.var_3d268311dd73c56a);
    level callback::add("special_round_start", &function_6a557739a5670f03);
    level callback::add("special_round_end", &function_67676c5dcf086796);
    level callback::add("on_exfil_start", &on_exfil_start);
  }
}

function function_7896eef7122639ac() {
  var_e45007a327fa8d83 = getentitylessscriptablearray("scriptable_zm_t10_spawn_closet_sound", #classname);

  if(isDefined(var_e45007a327fa8d83)) {
    foreach(var_31627cc4fbae8347 in var_e45007a327fa8d83) {
      var_31627cc4fbae8347.var_15a8cc88f3c8dce8 = 0;
    }
  }
}

function function_3ae65c0ee8e9c32b(var_ae740a76f0c8ef99) {
  var_e45007a327fa8d83 = getentitylessscriptablearray("scriptable_zm_t10_spawn_closet_sound", #classname);

  if(isDefined(var_e45007a327fa8d83)) {
    foreach(var_31627cc4fbae8347 in var_e45007a327fa8d83) {
      if(var_ae740a76f0c8ef99 && !var_31627cc4fbae8347.var_15a8cc88f3c8dce8) {
        var_31627cc4fbae8347 setscriptablepartstate("base", "on");
        var_31627cc4fbae8347.var_15a8cc88f3c8dce8 = 1;
        continue;
      }

      if(!var_ae740a76f0c8ef99 && var_31627cc4fbae8347.var_15a8cc88f3c8dce8) {
        var_31627cc4fbae8347 setscriptablepartstate("base", "off");
        var_31627cc4fbae8347.var_15a8cc88f3c8dce8 = 0;
      }
    }
  }
}

function private function_6a557739a5670f03(params) {
  if(utility::flag("exfil_start")) {
    return;
  }

  if(!level callback::exists(#"player_spawned", &function_338677c1925b2ed0)) {
    level callback::add(#"player_spawned", &function_338677c1925b2ed0);
  }

  function_ad03c7718ee3842(1);
  function_b1aacaee86092345(1, "special_round_start_delay");

  if(level.var_f7b4ed545fb97f9b.var_e06b5c72f9591a0f) {
    wait 0.5;
  } else {
    wait 4.5;
  }

  level thread function_69ed75d8d89573c1();
  wait 2;
  function_b1aacaee86092345(0, "special_round_start_delay");
}

function private function_69ed75d8d89573c1() {
  level endon(#"game_ended");

  if(!isDefined(level.var_e05a82d77bd87fe0)) {
    level.var_e05a82d77bd87fe0 = 0;
  }

  zm_quest::function_8934bb2a9028bdc5();
  waitframe();

  if(level.var_445da93d1acc5bca) {
    return;
  }

  level utility::flag_set("special_round_vo_active");

  if(level.var_453e7b180cb422e0) {
    overlord::playevent(#"hash_2178169451fb3a2a", level.players, undefined, 1, 1);
  } else if(utility::percent_chance(level.var_6d48ad2969d1b8b1.var_a082742f518d9ed1 ?? 75) && level.var_e05a82d77bd87fe0 < (level.var_6d48ad2969d1b8b1.var_e05a82d77bd87fe0 ?? 6) && !level.var_7315ae0dd159a3d6) {
    overlord::playevent("zm_special_round_start_vo_warden", level.players, undefined, 1, 1);
    level.var_e05a82d77bd87fe0++;
  } else {
    overlord::playevent("zm_special_round_start_vo", level.players, undefined, 1, 1);
  }

  level utility::flag_clear("special_round_vo_active");
}

function private function_67676c5dcf086796(params) {
  level callback::remove(#"player_spawned", &function_338677c1925b2ed0);
  function_ad03c7718ee3842(0);
}

function private on_exfil_start(params) {
  if(function_2aca523b730669ad(zm_utility::get_round_number())) {
    level callback::remove(#"player_spawned", &function_338677c1925b2ed0);
    function_ad03c7718ee3842(0);
  }
}

function function_ad03c7718ee3842(var_e12f26713e8411c0) {
  var_e12f26713e8411c0 = var_e12f26713e8411c0 ?? 1;

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      if(isalive(player)) {
        player thread function_4ac257955c0b5c16(var_e12f26713e8411c0);
      }
    }
  }
}

function function_4ac257955c0b5c16(var_e12f26713e8411c0) {
  var_e12f26713e8411c0 = var_e12f26713e8411c0 ?? 1;
  player = self;
  player endon(#"death_or_disconnect");

  if(isalive(player)) {
    if(var_e12f26713e8411c0) {
      playfxontagforclients(level._effect["scrnfx_special_round"], player, "j_head", player);
      waitframe();

      if(isPlayer(player) && isalive(player)) {
        playfxontagforclients(level._effect["special_round_cam_vfx"], player, "j_head", player);

        if(level callback::exists_any("custom_special_round_audio_start")) {
          level callback::callback("custom_special_round_audio_start", {
            #player: player
          });
        } else if(player getscriptablehaspart("rbz_specialround_audio")) {
          player setscriptablepartstate("rbz_specialround_audio", "activate");
        }
      }

      return;
    }

    stopfxontagforclients(level._effect["scrnfx_special_round"], player, "j_head", player);

    if(level callback::exists_any("custom_special_round_audio_stop")) {
      level callback::callback("custom_special_round_audio_stop", {
        #player: player
      });
      return;
    }

    if(player getscriptablehaspart("rbz_specialround_audio")) {
      player setscriptablepartstate("rbz_specialround_audio", "deactivate");
    }
  }
}

function private function_338677c1925b2ed0(params) {
  playfxontagforclients(level._effect["scrnfx_special_round"], self, "j_head", self);
}

function private function_10c4a4c11287a05f(params) {
  var_98943df5ed141f9a = params.roundnumber;

  if(params.var_e7c2c09903c13bf7) {
    var_98943df5ed141f9a++;
  }

  if(function_2aca523b730669ad(var_98943df5ed141f9a)) {
    level utility::flag_set("special_round_is_ongoing");
  }
}

function private function_6d2c9b588c36f472(params) {
  level utility::flag_clear("special_round_is_ongoing");
}

function function_2aca523b730669ad(n_round) {
  if(!isDefined(n_round)) {
    return false;
  }

  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns)) {
    return isDefined(level.var_a009ab14ee0d3223.specialroundspawns[n_round]);
  }

  return false;
}

function private function_eeded9fbedf5c06() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_2c1e769702f67f2a", &function_3c5dcafdfa69f66d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_8182439e61f712d1", &function_3bd7f10826bbbf82);
}

function private function_3c5dcafdfa69f66d(params) {
  enabled = !isDefined(params) || int(params[0]) > 0;
  function_b1aacaee86092345(enabled, "cheat_pause");
  iprintlnbold("Round Spawning Pause: " + enabled);
}

function private function_3bd7f10826bbbf82(params) {
  var_38de587df58f7a33 = [];
  var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Debuging why round spawning is not progressing:";
  var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Round Logic state is " + level.var_6781718da4f78d1c.state;

  if(level.var_a009ab14ee0d3223 val::get("pause_zombie_spawning")) {
    valuestates = level.var_a009ab14ee0d3223.values["pause_zombie_spawning"];
    reason = getlastarraykey(valuestates) ?? "unknown";

    if(!isstring(reason)) {
      reason = "unknown";
    }

    iprintlnbold("Round spawning is paused due to: " + reason);
    wait 1;
  }

  if(getdvarint(@ "hash_4bf45b795d180509", 0) > 0) {
    var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Paused due to zm_round_spawning_pause";
    iprintlnbold("Round spawning is paused due to dvar: zm_round_spawning_pause");
    wait 1;
  }

  if(getdvarint(@ "hash_d2852a591ce94742", 1) < 1) {
    var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Paused due to zm_round_spawning_enabled";
    iprintlnbold("Round spawning is paused due to dvar: zm_round_spawning_enabled");
    wait 1;
  }

  if(!utility::flag("begin_round_logic")) {
    var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] begin_round_logic is false";
    iprintlnbold("Round spawning has not started yet from flag 'begin_round_logic'");
    wait 1;
  }

  var_b8d6b9aad9ebba51 = 0;

  foreach(player in level.players) {
    if(!zm_utility::function_de1e44f3eebff7d(player)) {
      continue;
    }

    if(player val::get("round_spawning_ignore_player")) {
      continue;
    }

    var_b8d6b9aad9ebba51 = 1;
    break;
  }

  if(!var_b8d6b9aad9ebba51) {
    iprintlnbold("Round spawning is paused due to no valid player");

    foreach(player in level.players) {
      if(!zm_utility::function_de1e44f3eebff7d(player)) {
        var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Player (" + (player.name ?? "unknown") + ") is not a valid target to spawn on";
        continue;
      }

      if(player val::get("round_spawning_ignore_player")) {
        valuestates = player.values["round_spawning_ignore_player"];
        reason = getlastarraykey(valuestates) ?? "unknown";

        if(!isstring(reason)) {
          reason = "unknown";
        }

        var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Player (" + (player.name ?? "unknown") + ") is set to be ignored by round spawning due to: " + reason;
      }
    }
  }

  var_a65748ac22444a01 = function_45bd2c072cb4631a();

  if(var_a65748ac22444a01.size > 0) {
    if(getdvarint(@ "hash_423301eb18a0e02e", 1) < 1) {
      var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Paused due to cleanup disabled via dvar 'zm_cleanup_enabled' and zombies alive";
      iprintlnbold("Round spawning is aused due to cleanup disabled 'zm_cleanup_enabled'");
      wait 1;
    }
  }

  foreach(player in level.players) {
    if(zm_utility::function_de1e44f3eebff7d(player) && !player val::get("round_spawning_ignore_player")) {
      var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Player " + player getentitynumber() + ": origin: " + player.origin + (isDefined(player.last_valid_position) ? ", last valid: " + player.last_valid_position : "") + (isDefined(player.var_e596d52df0e4ad4.zone_struct.zone_name) ? ", zone: " + player.var_e596d52df0e4ad4.zone_struct.zone_name : " no zone set");
    }
  }

  var_4424c5e452da125d = [];
  var_28a98ffe2d64aeee = 1;

  foreach(enemy in var_a65748ac22444a01) {
    var_c24f1d62bfe61299 = enemy zone_manager::get_current_zone();
    zone_name = var_c24f1d62bfe61299.zone_name ?? "undefined zone";
    var_b9cb425b2c502227 = enemy.spawn_loc.origin ?? "unknown spawn loc";
    var_3bc0ac2e21be5af8 = "";

    if(enemy val::get("ignore_cleanup")) {
      valuestates = enemy.values["ignore_cleanup"];
      reason = getlastarraykey(valuestates) ?? "";

      if(isstring(reason)) {
        var_3bc0ac2e21be5af8 = "Cleanup disabled because of: " + reason;
      }
    } else if(enemy.b_ignore_cleanup) {
      var_3bc0ac2e21be5af8 = "Cleanup disabled but reason is unknown due to not using values system. ";
    }

    closest_player = enemy utility::get_closest_player();
    var_d3784e0e016b111c = "Closest player invalid.";

    if(isDefined(closest_player)) {
      var_d3784e0e016b111c = "Closest player origin (" + closest_player.origin + ") and distance is: " + distance(closest_player.origin, enemy.origin) + ". ";
    }

    var_449fbce3a1386b34 = "Team: " + (enemy.team ?? "") + ". ";
    var_d42e5c55fcbce9e7 = "";

    if(enemy.var_72bb49b0e6cde955) {
      var_d42e5c55fcbce9e7 = "Cannot cleanup due to in cleanup. ";
    }

    var_38de587df58f7a33[var_38de587df58f7a33.size] = "[ROUND_SPAWNING] Round enemy(" + enemy.subclass + ") w/ entnum(" + enemy getentitynumber() + ") found in " + zone_name + " " + enemy.origin + ". Spawn location: " + var_b9cb425b2c502227 + ". " + var_3bc0ac2e21be5af8 + var_d3784e0e016b111c + var_449fbce3a1386b34 + var_d42e5c55fcbce9e7;
    var_4424c5e452da125d[var_4424c5e452da125d.size] = "Round spawning maybe paused due to alive enemy #" + var_28a98ffe2d64aeee + " in " + zone_name + " (" + enemy.origin + " )" + ". " + var_3bc0ac2e21be5af8;
    var_28a98ffe2d64aeee += 1;
  }

  level.var_a009ab14ee0d3223 val::log_value("pause_zombie_spawning");

  if(isDefined(level.var_52cc30b67469d423)) {
    logstring("Cleanup Distance Override is active: " + sqrt(level.var_52cc30b67469d423));
  }

  foreach(var_21e50ca4b8c4d6b7 in var_38de587df58f7a33) {
    logstring(var_21e50ca4b8c4d6b7);
  }

  var_a65748ac22444a01 = function_45bd2c072cb4631a();
  var_28a98ffe2d64aeee = 1;

  foreach(enemy in var_a65748ac22444a01) {
    enemy val::log_value();
  }

  foreach(zone_name, zone in level.zone_manager.inited_defs) {
    logstring("Zone (" + zone_name + ") is " + (zone.is_active ? "" : "not ") + "active. " + (zone.occupants.size > 0 ? "Occupants: " + zone.occupants.size : "") + (zone.var_25e3af9cc8ce28c7.size > 0 ? "Occupied Adjacencies: " + zone.var_25e3af9cc8ce28c7.size : "") + ". Is " + (zone.is_enabled ? "" : "not ") + "enabled");
  }

  var_d680a31029367088 = zombie_attractor_manager::function_c9d17cad763ffcf1();
  var_5b35637680a32388 = 0;

  while(var_5b35637680a32388 < var_d680a31029367088.size) {
    logstring(var_d680a31029367088[var_5b35637680a32388]);
    var_5b35637680a32388 += 1;
  }

  foreach(enemy in var_a65748ac22444a01) {
    function_4c30c7c64f204f0f(enemy);
  }

  foreach(var_21e50ca4b8c4d6b7 in var_4424c5e452da125d) {
    iprintlnbold(var_21e50ca4b8c4d6b7);
    wait 1;
  }
}

function private function_3ac3ea659894a1a7(roundnumber) {
  level endon(#"game_ended");
  self endon(#"death");
  utility::ent_flag_wait_or_timeout("zombie_asm_init_finished", 3);

  if(namespace_659599414270bd0a::function_5b6b730e9f21cb98(roundnumber) && !function_2aca523b730669ad(roundnumber)) {
    callback::add("in_playable_space", &function_5455231d3a8aceba);
  }
}

function private function_5455231d3a8aceba(params) {
  namespace_659599414270bd0a::function_341313cbbc642e59();
  callback::remove("in_playable_space", &function_5455231d3a8aceba);
}

function private function_c7ecd6c49b518032(zombie) {
  assert(isalive(zombie));
  level.var_a009ab14ee0d3223.var_939db9ccafac43a7[level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size] = zombie;
  var_f032ae6bea6d620a = function_72d799cfe7912405();
  var_5d22771d0507d04d = level.var_a009ab14ee0d3223.var_324c4d9ffb7372af.size;
  var_d972a9638d02b2b2 = var_5d22771d0507d04d > 0 ? level.var_a009ab14ee0d3223.var_324c4d9ffb7372af[var_5d22771d0507d04d - 1] : undefined;

  if(!isDefined(var_d972a9638d02b2b2) || var_d972a9638d02b2b2.subclass != zombie.subclass || var_d972a9638d02b2b2.var_f032ae6bea6d620a != var_f032ae6bea6d620a) {
    var_643a400bf96456dd = {
      #var_f032ae6bea6d620a: var_f032ae6bea6d620a, #count: 1, #subclass: zombie.subclass
    };
    level.var_a009ab14ee0d3223.var_324c4d9ffb7372af[level.var_a009ab14ee0d3223.var_324c4d9ffb7372af.size] = var_643a400bf96456dd;
    return;
  }

  var_d972a9638d02b2b2.count += 1;
}

function private function_32251af20b0b90d7(var_ab4a36126fc27ac3) {
  var_d5c7122c62933e = "";
  var_873d32dc4bd01a98 = undefined;
  var_b07c4857b6f98458 = 2000;

  for(var_7daabd10f9d26836 = 0; var_7daabd10f9d26836 < var_ab4a36126fc27ac3.size; var_7daabd10f9d26836++) {
    var_f6331acff700bea2 = "";
    var_afd3b412acfcb542 = var_ab4a36126fc27ac3[var_7daabd10f9d26836];

    if(var_afd3b412acfcb542.var_f032ae6bea6d620a != var_873d32dc4bd01a98) {
      var_f6331acff700bea2 += " \tQ" + var_afd3b412acfcb542.var_f032ae6bea6d620a;
      var_873d32dc4bd01a98 = var_afd3b412acfcb542.var_f032ae6bea6d620a;
    }

    subclass = utility::string_replace(var_afd3b412acfcb542.subclass, "zombie_", "");
    var_f6331acff700bea2 += " " + subclass + "*" + var_afd3b412acfcb542.count;

    if(var_d5c7122c62933e.size + var_f6331acff700bea2.size > var_b07c4857b6f98458) {
      var_d5c7122c62933e += "[STRING CAPPED]";
      break;
    }

    var_d5c7122c62933e += var_f6331acff700bea2;
  }

  return var_d5c7122c62933e;
}

function private function_4d3da95ccef4d3b4() {
  assert(isDefined(level.var_a009ab14ee0d3223.var_a3329f530fbfad0b));

  if(level.var_a009ab14ee0d3223.var_a3329f530fbfad0b.size > 500) {
    return;
  }

  round_number = zm_round_logic::function_c00961f92fc28240();
  level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number] = [];

  if(!isDefined(level.var_a009ab14ee0d3223.var_a3329f530fbfad0b["total"])) {
    level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number]["total"] = level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size;
  }

  if(!isDefined(level.var_a009ab14ee0d3223.var_a3329f530fbfad0b["order"])) {
    level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number]["order"] = function_32251af20b0b90d7(level.var_a009ab14ee0d3223.var_324c4d9ffb7372af);
  }

  for(var_7daabd10f9d26836 = 0; var_7daabd10f9d26836 < level.var_a009ab14ee0d3223.var_324c4d9ffb7372af.size; var_7daabd10f9d26836++) {
    var_f6331acff700bea2 = "";
    var_afd3b412acfcb542 = level.var_a009ab14ee0d3223.var_324c4d9ffb7372af[var_7daabd10f9d26836];

    if(!isDefined(level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number][var_afd3b412acfcb542.subclass])) {
      level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number][var_afd3b412acfcb542.subclass] = 0;
    }

    level.var_a009ab14ee0d3223.var_a3329f530fbfad0b[round_number][var_afd3b412acfcb542.subclass] += var_afd3b412acfcb542.count;
  }
}

function function_e203a9f62c731ba4(var_3050cf7bebc83d0d, var_8e32fd7b7404774b) {
  var_d62428024efd59c2 = [];
  var_d62428024efd59c2["total"] = 0;
  var_76c864a501f29b58 = 1;
  var_afec73b6a54579e8 = "";
  var_3489c5b7073b0352 = "";
  var_664dda53b3e8f906 = [];
  var_ae67b853e899c2bc = [];

  foreach(round_number, var_749612b930527b45 in level.var_a009ab14ee0d3223.var_a3329f530fbfad0b) {
    foreach(subclass, count in var_749612b930527b45) {
      if(!isDefined(var_d62428024efd59c2[subclass]) && subclass != "order") {
        var_d62428024efd59c2[subclass] = var_76c864a501f29b58;
        var_76c864a501f29b58++;
      }
    }
  }

  var_d62428024efd59c2["order"] = var_76c864a501f29b58;
  var_76c864a501f29b58++;

  foreach(round_number, var_749612b930527b45 in level.var_a009ab14ee0d3223.var_a3329f530fbfad0b) {
    var_f0ceac5d0486d9f2 = [];

    for(var_4d7b00d2d136fbb8 = 0; var_4d7b00d2d136fbb8 < var_76c864a501f29b58; var_4d7b00d2d136fbb8++) {
      var_f0ceac5d0486d9f2[var_4d7b00d2d136fbb8] = 0;
    }

    foreach(subclass, count in var_749612b930527b45) {
      var_f0ceac5d0486d9f2[var_d62428024efd59c2[subclass]] = count;
    }

    var_afec73b6a54579e8 = string(round_number) + ",";
    var_3489c5b7073b0352 = string(round_number) + ":\t\t\t";

    foreach(count in var_f0ceac5d0486d9f2) {
      var_afec73b6a54579e8 += string(count) + ",";
      var_3489c5b7073b0352 += string(count) + "\t\t";
    }

    var_664dda53b3e8f906[var_664dda53b3e8f906.size] = var_afec73b6a54579e8;
    var_ae67b853e899c2bc[var_ae67b853e899c2bc.size] = var_3489c5b7073b0352;
  }

  var_234761f7f3a3cf59 = "Round Number,";
  var_9f36dff792492e3f = "Round Number|\t\t";

  for(var_f02def2b081f7a38 = 0; var_f02def2b081f7a38 < var_d62428024efd59c2.size; var_f02def2b081f7a38++) {
    subclass = function_f02c63b99c9614c9(var_d62428024efd59c2, var_f02def2b081f7a38);
    var_234761f7f3a3cf59 += subclass + ",";
    var_9f36dff792492e3f += subclass + "\t";
  }

  if(var_8e32fd7b7404774b) {
    filenum = openfile("<dev string:x21a>", "<dev string:x23a>");
    fprintln(filenum, var_234761f7f3a3cf59);

    foreach(var_74a8225e476cf38f in var_664dda53b3e8f906) {
      fprintln(filenum, var_74a8225e476cf38f);
    }

    closefile(filenum);
  }

  if(var_3050cf7bebc83d0d) {
    logstring("Printing Zombie Spawned History! A history of how many of each subclass were spawned in each round.");
    logstring(var_9f36dff792492e3f);

    foreach(var_74a8225e476cf38f in var_ae67b853e899c2bc) {
      logstring(var_74a8225e476cf38f);
    }

    logstring("-----------------------------------------------------");
  }
}

function function_8c0a8afe0779b82a(var_7e63715f16cd9f90, var_2adb7ed2ac62897d, var_5296b19f903cd478 = 0) {
  var_58765e42f7c54251 = var_2adb7ed2ac62897d - var_7e63715f16cd9f90;

  if((var_58765e42f7c54251 > 1 || var_58765e42f7c54251 < 0) && isDefined(level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b)) {
    foreach(index, var_c9115f9792d366d7 in level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b) {
      if(var_2adb7ed2ac62897d > var_c9115f9792d366d7.var_aec029c0c07f2f6e) {
        numplayers = level.players.size;

        if(var_2adb7ed2ac62897d >= var_c9115f9792d366d7.var_dcf519ba5ddfcb9e) {
          cooldownmin = var_c9115f9792d366d7.var_a30fe78ee3022427;
          cooldownmax = var_c9115f9792d366d7.var_a332d58ee3284449;

          if(numplayers > 1) {
            cooldownmin = var_c9115f9792d366d7.var_3708b6dda0c9ac40;
            cooldownmax = var_c9115f9792d366d7.var_36e5ccdda0a394ea;
          }
        } else {
          cooldownmin = var_c9115f9792d366d7.var_5aa2b29a430b14d9;
          cooldownmax = var_c9115f9792d366d7.var_5a7fc49a42e4f4b7;

          if(numplayers > 1) {
            cooldownmin = var_c9115f9792d366d7.var_c3a7b23c3e2683a6;
            cooldownmax = var_c9115f9792d366d7.var_c3cac43c3e4cf2f4;
          }
        }

        var_bed174c26f31d8c7 = int(ceil((var_2adb7ed2ac62897d - var_c9115f9792d366d7.var_aec029c0c07f2f6e) / cooldownmax * cooldownmax + var_c9115f9792d366d7.var_aec029c0c07f2f6e));
        level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_bed174c26f31d8c7 = maxint(var_5296b19f903cd478, var_bed174c26f31d8c7);
        var_f0d5313e587c32e5 = 1;

        if(cooldownmax > 0) {
          var_f0d5313e587c32e5 += int(floor((var_2adb7ed2ac62897d - var_c9115f9792d366d7.var_aec029c0c07f2f6e - 1) / cooldownmax));
        }

        level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_528de2fdf1c1a9d9 = maxint(level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_528de2fdf1c1a9d9, var_f0d5313e587c32e5);
        continue;
      }

      if(var_2adb7ed2ac62897d <= var_c9115f9792d366d7.var_aec029c0c07f2f6e) {
        level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_bed174c26f31d8c7 = 0;
        level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_528de2fdf1c1a9d9 = 0;
      }
    }
  }
}

function function_30c3e881d71480cb() {
  var_205e996bb3dd6f70 = 0;

  foreach(index, var_c9115f9792d366d7 in level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b) {
    var_87d13485f16258ff = level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_bed174c26f31d8c7;

    if(level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_cea9d3c969c0d633 > var_87d13485f16258ff) {
      var_87d13485f16258ff = level.var_a009ab14ee0d3223.var_589c7ca7401c3f6b[index].var_cea9d3c969c0d633;
    }

    if(var_87d13485f16258ff > 0 && (var_205e996bb3dd6f70 == 0 || var_87d13485f16258ff < var_205e996bb3dd6f70)) {
      var_205e996bb3dd6f70 = var_87d13485f16258ff;
    }
  }

  return var_205e996bb3dd6f70;
}

function function_72b3db5fc2b7d929(roundnumber) {
  for(roundcount = 1; roundcount < roundnumber; roundcount++) {
    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[roundcount])) {
      var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundcount];
      numplayers = level.players.size;

      if(isDefined(var_d1955bb71a7d15a.specialroundname)) {
        specialroundname = var_d1955bb71a7d15a.specialroundname;
        var_3c533231c61b6e85 = spawnStruct();
        level.var_a009ab14ee0d3223.var_90e1d244c1410109[specialroundname]++;

        if(var_d1955bb71a7d15a.var_e28b1bf3be5e30f2 != 0 && var_d1955bb71a7d15a.var_e26825f3be37ff38 != 0) {
          var_8c9f25be7256357d = 0;

          if(numplayers > 1) {
            var_8c9f25be7256357d = randomintrange(var_d1955bb71a7d15a.var_16f342b397743f5, var_d1955bb71a7d15a.var_1921e2b399d5b4b + 1);
            var_8c9f25be7256357d = roundcount + var_8c9f25be7256357d;
          } else {
            var_8c9f25be7256357d = randomintrange(var_d1955bb71a7d15a.var_e28b1bf3be5e30f2, var_d1955bb71a7d15a.var_e26825f3be37ff38 + 1);
            var_8c9f25be7256357d = roundcount + var_8c9f25be7256357d;
          }

          var_3c533231c61b6e85 = var_d1955bb71a7d15a;
          function_9ed45d9ed2f7c248(var_8c9f25be7256357d, var_3c533231c61b6e85);
        }
      }

      level.var_a009ab14ee0d3223.specialroundspawns[roundcount] = undefined;
    }
  }
}

function private function_384d04463eac8d96() {
  var_5a431fd452cc34dd = 0;

  if(level.var_a009ab14ee0d3223.state == 1) {
    var_5a431fd452cc34dd = level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 - level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size;
    var_5a431fd452cc34dd += zm_cleanup_manager::function_cf46007d9d461bd9();
  }

  return var_5a431fd452cc34dd;
}

function private function_df5a9a882835ec94() {
  var_6b557a17695edb55 = 0;
  ai_array = getaiarray();

  foreach(ai in ai_array) {
    if(ai utility::ent_flag("scene_active") && isalive(ai)) {
      var_6b557a17695edb55++;
    }
  }

  return var_6b557a17695edb55;
}

function function_7dc7e5157b1cdad1(var_4ddf16922d664613) {
  level.var_d61fcb760217368 = var_4ddf16922d664613;
}

function function_2f0d03da6725e4b9() {
  level.var_d61fcb760217368 = undefined;
}

function function_47a0f02e6a5d5987(var_4ddf16922d664613) {
  level thread function_ea9c46c2fb0106ae(var_4ddf16922d664613);
}

function private function_ea9c46c2fb0106ae(var_4ddf16922d664613) {
  var_6c5c84b1440d1698 = 10;
  utility::flag_wait_or_timeout("zm_round_spawning_init_data_done", var_6c5c84b1440d1698);
  assert(utility::flag("<dev string:x240>"), "<dev string:x261>");
  level.var_a009ab14ee0d3223.var_d685b0049c84326 = var_4ddf16922d664613;
}

function function_c134fd55f45903e6(var_f9f62834138dc0b4, var_4f62464f67ccc67a = 0) {
  level endon(#"game_ended");

  if(!isDefined(var_f9f62834138dc0b4)) {
    assertmsg("<dev string:x2cb>");
    var_f9f62834138dc0b4 = % "zmroundspawning:zm_t10_base_round_spawning";
  }

  utility::flag_wait("init_global_scriptbundles");

  if(var_4f62464f67ccc67a) {
    level.var_fc24bbdd34d2b120 = var_f9f62834138dc0b4;
    return;
  }

  var_cd16a2e74383ea61 = getactivemapinfobundle();
  var_a3ea965b0c4c3ceb = var_cd16a2e74383ea61.var_75f8c609c8020440;
  var_ac39d3fb55154ca5 = game_utility_mp::function_4b7180ed8c2e9742("gametypebundle_zm_mode");

  if(isDefined(var_ac39d3fb55154ca5) && isDefined(var_ac39d3fb55154ca5.var_472fd4068b8056da)) {
    foreach(var_94d95820bd24ff04 in var_ac39d3fb55154ca5.var_472fd4068b8056da) {
      if(var_94d95820bd24ff04.mapname == level.mapname) {
        var_a3ea965b0c4c3ceb = var_94d95820bd24ff04.var_79915cd9ee0ba5d7;
        break;
      }
    }
  }

  if(isDefined(var_a3ea965b0c4c3ceb)) {
    level.var_fc24bbdd34d2b120 = var_a3ea965b0c4c3ceb;
    return;
  }

  level.var_fc24bbdd34d2b120 = var_f9f62834138dc0b4;
}

function function_4564514496724003(zombie, var_f441dd81a23ee0ce = 1) {
  if(!isDefined(zombie)) {
    return false;
  }

  var_b59eb37aae4d0c35 = function_a3eb5c41f1b21931();
  var_8ed8cb5b7d4dda66 = zm_cleanup_manager::function_cf46007d9d461bd9() == 0;

  if(var_b59eb37aae4d0c35 && var_8ed8cb5b7d4dda66) {
    var_f0246bce5bdea692 = function_45bd2c072cb4631a();

    if(var_f0246bce5bdea692.size <= var_f441dd81a23ee0ce && arraycontains(var_f0246bce5bdea692, zombie)) {
      return true;
    }
  }

  return false;
}

function function_f8f9048f8658271c() {
  if(!function_a3eb5c41f1b21931()) {
    return (level.var_a009ab14ee0d3223.var_5c8829ccd69f3862 - level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size);
  }

  var_82cadc6297506f64 = zm_cleanup_manager::function_cf46007d9d461bd9();
  var_f0246bce5bdea692 = function_45bd2c072cb4631a();
  return var_82cadc6297506f64 + var_f0246bce5bdea692.size;
}

function private function_de48159d01090b97(aitype) {
  if(isfunction(level.var_824b6ad533e38010)) {
    zombie = [[level.var_824b6ad533e38010]](aitype);
  } else if(level.mapinfobundle.var_b7bdaf6a2a733aaa && arraycontains(level.var_d24e66b3dd54be4a, aitype)) {
    zombie = zone_spawner::function_9fee1d04be2978b(aitype);
  } else {
    zombie = agent_spawner::spawn_agent(aitype, 1);
  }

  return zombie;
}

function function_cedaa81b5fa233c6() {
  waitframe();
  devgui::function_9082edeb5db93280("<dev string:x300>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x30f>", "<dev string:x31f>", &function_d3fc05682260b23d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x32f>", "<dev string:x345>", &function_9f5011347fc77821);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x35b>", "<dev string:x36e>", &function_d96f5a7fa514e38b);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x381>", "<dev string:x3a4>", &function_a9cfd92c53820c2c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3ca>", "<dev string:x3fe>", &function_6a275bad9ae21aca);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x43d>", "<dev string:x45c>", &function_823fb6c9844ab576);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x48f>", "<dev string:x4a5>", &function_af9f9d0eabacaa64);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c0>", "<dev string:x4d7>", &function_1b8e661925d8edd8);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x4f3>");
  devgui::function_cd4e263c1f3018ae("<dev string:x4fa>", "<dev string:x513>", &function_87e50579575db5bf);
  devgui::function_cd4e263c1f3018ae("<dev string:x54d>", "<dev string:x565>", &function_87e50579575db5bf);
  devgui::function_77df7fe7dd273e10();
}

function function_87e50579575db5bf(params) {
  var_40fbc79658a286a8 = params[0];
  level thread overlord::playevent(var_40fbc79658a286a8, level.players);
}

function private function_d3fc05682260b23d() {
  devgui::function_3f8a26ec96988e80("<dev string:x5a6>", @ "hash_3a3fc6ca48dc23f5");
  end_notify = "<dev string:x5be>";

  if(getdvarint(@ "hash_3a3fc6ca48dc23f5")) {
    level thread function_c5c33cfdd143567f(end_notify);
    return;
  }

  level notify(end_notify);
}

function private function_c5c33cfdd143567f(end_notify) {
  level endon(#"game_ended");

  if(isDefined(end_notify)) {
    level endon(end_notify);
  }

  if(!isDefined(level.player)) {
    return;
  }

  player_team = level.player.team;

  while(true) {
    var_bdae620cc1b9c4e = function_45bd2c072cb4631a().size;
    var_e6865d8e9d5eaeb6 = function_384d04463eac8d96();
    var_c6644d95c058c82 = agent_utility::getnumactiveagents();
    var_6b557a17695edb55 = function_df5a9a882835ec94();
    var_1e193eb0ea750f13 = zm_utility::function_cf67225ad7a03071();
    x = 600;
    y = 250;
    font_scale = 1.5;
    info = "<dev string:x5d2>" + var_c6644d95c058c82;
    printtoscreen2d(x, y, info, (1, 1, 1), font_scale);
    y += 50;
    info = "<dev string:x5eb>" + var_bdae620cc1b9c4e;
    printtoscreen2d(x, y, info, (1, 0, 0), font_scale);
    y += 30;
    info = "<dev string:x5fc>" + var_e6865d8e9d5eaeb6;
    printtoscreen2d(x, y, info, (1, 0, 0), font_scale);
    y += 50;
    info = "<dev string:x615>" + var_6b557a17695edb55;
    printtoscreen2d(x, y, info, (0.5, 0.5, 1), font_scale);
    y += 30;
    info = "<dev string:x635>" + var_1e193eb0ea750f13;
    printtoscreen2d(x, y, info, (0.5, 0.5, 1), font_scale);
    waitframe();
  }
}

function private function_9f5011347fc77821() {
  devgui::function_3f8a26ec96988e80("<dev string:x65c>", @ "hash_b600b21cb8ad12ed");
  end_notify = "<dev string:x67a>";

  if(getdvarint(@ "hash_b600b21cb8ad12ed")) {
    level thread function_65612cb7e85955f8(end_notify);
    return;
  }

  level notify(end_notify);
}

function private function_65612cb7e85955f8(end_notify) {
  level endon(#"game_ended");
  level endon(end_notify);
  var_e094f09fccb94072 = 10;

  while(true) {
    all = getaispeciesarray("<dev string:x694>", "<dev string:x698>");

    foreach(ai in all) {
      if(isalive(ai)) {
        text_pos = ai.origin;
        var_2d65e651ba358b63 = ai function_77c767a697575ded();
        print3d(text_pos, var_2d65e651ba358b63 + "<dev string:x69f>" + ai.health, (0.2, 1, 0.2), 1, 0.5, var_e094f09fccb94072);
      }
    }

    for(i = 0; i < var_e094f09fccb94072; i++) {
      waitframe();
    }
  }
}

function private function_d96f5a7fa514e38b() {
  devgui::function_3f8a26ec96988e80("<dev string:x6a1>", @ "hash_18105cf216b07e87");
  end_notify = "<dev string:x6bc>";

  if(getdvarint(@ "hash_18105cf216b07e87")) {
    level thread function_393fa0295de402cc(end_notify);
    return;
  }

  level notify(end_notify);
}

function private function_393fa0295de402cc(end_notify) {
  level endon(#"game_ended");
  level endon(end_notify);
  var_e094f09fccb94072 = 10;

  while(true) {
    var_5b35637680a32388 = 0;

    if(isDefined(level.var_7f0299429f474a98)) {
      foreach(var_12688b133dcd9924 in level.var_7f0299429f474a98) {
        if(isalive(var_12688b133dcd9924.player)) {
          printtoscreen2d(30, 30 + var_5b35637680a32388 * 10, "<dev string:x6d3>" + var_12688b133dcd9924.player.name + "<dev string:x6dc>" + var_12688b133dcd9924.var_d3b270f7f077bed2, (1, 0, 0), undefined, var_e094f09fccb94072);
        }

        var_5b35637680a32388 += 1;
      }
    }

    for(i = 0; i < var_e094f09fccb94072; i++) {
      waitframe();
    }
  }
}

function private function_77c767a697575ded() {
  SPD = self aigettargetspeed();

  if(SPD < 36) {
    return "<dev string:x6eb>";
  }

  if(SPD < 71) {
    return "<dev string:x6f0>";
  }

  if(SPD < 237) {
    return "<dev string:x6f4>";
  }

  return "<dev string:x6fb>";
}

function private function_a9cfd92c53820c2c() {
  contents = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0);
  var_7245077394330f91 = physics_raycast(level.players[0] getEye(), devgui::function_97024c0a6d1256a6(), contents, [level.players[0]], 0, "<dev string:x704>");

  if(var_7245077394330f91.size > 0) {
    var_7605618651488710 = utility::get_array_of_closest(var_7245077394330f91[0]["<dev string:x719>"], level.var_a16b5dd6fd77ddf3)[0];
  } else {
    var_7605618651488710 = utility::get_array_of_closest(level.players[0].origin, level.var_a16b5dd6fd77ddf3)[0];
  }

  foreach(ai_subclass in var_7605618651488710.var_d4e786d76c6edbd7) {
    zombie = function_38f67e1c0c5260d7(ai_subclass, var_7605618651488710);

    if(isDefined(zombie)) {
      if(isDefined(level.var_3c6a4eee7184de4e)) {
        zombie[[level.var_3c6a4eee7184de4e]]();
      } else {
        function_665d12eb3011ba8d(zombie, 1);
      }

      zombie.var_825b17c932865df = 1;
      zombie.ignore_enemy_count = 1;
    }

    wait 4;
  }
}

function private function_6a275bad9ae21aca() {
  roundnumber = zm_round_logic::function_c00961f92fc28240();
  var_64a6b24ca8582470 = 0;
  contents = trace::create_contents(0, 1, 1, 0, 0, 1, 0, 0, 0, 0, 0);
  var_7245077394330f91 = physics_raycast(level.players[0] getEye(), devgui::function_97024c0a6d1256a6(), contents, [level.players[0]], 0, "<dev string:x704>");

  if(var_7245077394330f91.size > 0) {
    var_7605618651488710 = utility::get_array_of_closest(var_7245077394330f91[0]["<dev string:x719>"], level.var_a16b5dd6fd77ddf3)[0];
  } else {
    var_7605618651488710 = utility::get_array_of_closest(level.players[0].origin, level.var_a16b5dd6fd77ddf3)[0];
  }

  var_64a6b24ca8582470 = istrue(level.var_a009ab14ee0d3223.var_3dc3592654238f63);

  foreach(ai_subclass in var_7605618651488710.var_d4e786d76c6edbd7) {
    ai_type = function_b3988325430ce242(ai_subclass);

    if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
      if(var_64a6b24ca8582470) {
        if(namespace_c7157c2cd884c5d5::function_cfe336af64fbc449(level.var_a009ab14ee0d3223.specialroundspawns[roundnumber].ailist, ai_type)) {
          zombie = function_38f67e1c0c5260d7(ai_subclass, var_7605618651488710);

          if(isDefined(zombie)) {
            function_665d12eb3011ba8d(zombie, 1);
            zombie.var_825b17c932865df = 1;
            zombie.ignore_enemy_count = 1;
          }
        }
      }
    }

    if(!var_64a6b24ca8582470) {
      var_b8419a4ddf0383ef = function_4ed4fdc352e66c9(roundnumber);
      var_462f6aba113cd52c = 0;

      if(isDefined(var_b8419a4ddf0383ef.exclusionlist)) {
        foreach(exclude in var_b8419a4ddf0383ef.exclusionlist) {
          if(ai_type == exclude.aitype) {
            var_462f6aba113cd52c = 1;
          }
        }
      }

      if(!var_462f6aba113cd52c) {
        if(namespace_c7157c2cd884c5d5::function_cfe336af64fbc449(var_b8419a4ddf0383ef.ailist, ai_type)) {
          zombie = function_38f67e1c0c5260d7(ai_subclass, var_7605618651488710);

          if(isDefined(zombie)) {
            if(isDefined(level.var_3c6a4eee7184de4e)) {
              zombie thread[[level.var_3c6a4eee7184de4e]]();
            } else {
              function_665d12eb3011ba8d(zombie, 1);
            }

            zombie.var_825b17c932865df = 1;
            zombie.ignore_enemy_count = 1;
          }
        }
      }
    }

    wait 4;
  }
}

function private function_38f67e1c0c5260d7(ai_type, spawn_loc) {
  spawn_pos = spawn_loc.origin;
  spawn_angles = spawn_loc.angles ?? (0, 0, 0);

  if(!isDefined(spawn_loc.script_animation)) {
    spawn_pos = getgroundposition(spawn_loc.origin, 32);
  }

  agent = agent_manager::spawn_agent(ai_type, spawn_pos, spawn_angles);

  if(isDefined(agent)) {
    agent thread zone_spawner::function_ce10e453e7f7bb8e(spawn_loc, spawn_pos);
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(isDefined(agent)) {
    agent thread function_3ac3ea659894a1a7(roundnumber);
  }

  return agent;
}

function private function_823fb6c9844ab576() {
  function_b1aacaee86092345(1, "<dev string:x722>");
  zm_utility::function_d65026d5f7ec85db();
  logstring("<dev string:x735>");
  var_b9f035ad9375c3b4 = gettime();
  var_5e26dde235a67843 = getmaxagents();
  var_2a8d37927d45bcc4 = 0;
  var_42a015cd88bcf7c9 = 0;
  agents = [];
  adddebugcommand("<dev string:x773>");

  while(var_42a015cd88bcf7c9 < level.var_a16b5dd6fd77ddf3.size) {
    spawn_point = level.var_a16b5dd6fd77ddf3[var_42a015cd88bcf7c9];

    if(agents.size + spawn_point.var_d4e786d76c6edbd7.size <= var_5e26dde235a67843) {
      foreach(ai_subclass in spawn_point.var_d4e786d76c6edbd7) {
        zombie = function_38f67e1c0c5260d7(ai_subclass, spawn_point);

        if(isDefined(zombie)) {
          if(isDefined(level.var_3c6a4eee7184de4e)) {
            zombie[[level.var_3c6a4eee7184de4e]]();
          } else {
            function_665d12eb3011ba8d(zombie, 1);
          }

          zombie.var_825b17c932865df = 1;
          zombie val::set("<dev string:x783>", "<dev string:x793>", 1);
          zombie.ignore_enemy_count = 1;
          zombie.spawn_point = spawn_point;
          agents[agents.size] = zombie;
        }

        waitframe();
      }

      var_42a015cd88bcf7c9++;
      continue;
    }

    wait 60;

    foreach(zombie in agents) {
      closest_point = getclosestpointonnavmesh(zombie.origin);
      var_e74491998fec1a5 = distancesquared(zombie.origin, closest_point);

      if(var_e74491998fec1a5 > 65536) {
        assert(isDefined(zombie.subclass), "<dev string:x7a2>");
        assert(isDefined(zombie.spawn_point.origin), "<dev string:x7e8>");
        logstring("<dev string:x831>" + zombie.subclass + "<dev string:x84a>" + zombie.spawn_point.origin + "<dev string:x857>");
      }

      zombie kill();
      waitframe();
    }

    agents = [];
  }

  adddebugcommand("<dev string:x8a9>");
  zm_utility::function_d65026d5f7ec85db();
  time_elapsed = (gettime() - var_b9f035ad9375c3b4) / 1000;
  function_b1aacaee86092345(0, "<dev string:x722>");
  logstring("<dev string:x8b9>" + time_elapsed + "<dev string:x90a>");
}

function function_af9f9d0eabacaa64() {
  function_3ae65c0ee8e9c32b(1);
}

function function_1b8e661925d8edd8() {
  function_3ae65c0ee8e9c32b(0);
}

# /