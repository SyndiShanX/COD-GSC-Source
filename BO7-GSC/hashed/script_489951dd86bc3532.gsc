/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_489951dd86bc3532.gsc
**********************************************/

#using script_1a7a046d8c150ec;
#using script_25b108053631cfea;
#using script_3047310ffabb66fc;
#using script_35a342a0af11a9c1;
#using script_380ce71bf263d28b;
#using script_3f1481aeb31c4b53;
#using script_4bf17c7c52d3ed18;
#using script_5151aa1c43d055dc;
#using script_5155c7ada2c7988a;
#using script_549039d84ee7a683;
#using script_5c83e389220d3e8d;
#using script_6386400ab764805e;
#using script_7089e90608d33a92;
#using script_73cee2c0b86c6204;
#using script_7574fdd29cd7dec6;
#using script_764cab28b23ab290;
#using script_765e03d786b4ec4;
#using script_78eb0f055d8c6ae;
#using script_79d6ac13cb9dfe42;
#using script_9d7b1b99a878301;
#using script_cc7edad3d14d7bf;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\weapons;

#namespace namespace_8fc6e0acc4895634;

function private autoexec __init__system__() {
  system::register(#"hash_4599115b7d4d2ff0", undefined, undefined, &init);
}

function init() {
  level.var_626cd6778f06ecd8 = spawnStruct();
  level.var_626cd6778f06ecd8.typecallbacks = [];
}

function function_6f661fac5fd31f1(type, funcname, func) {
  assert(isDefined(level.var_626cd6778f06ecd8.typecallbacks));
  assert(!isDefined(level.var_626cd6778f06ecd8.typecallbacks[type][funcname]));
  typecallbacks = level.var_626cd6778f06ecd8.typecallbacks[type] ?? [];
  typecallbacks[funcname] = func;
  level.var_626cd6778f06ecd8.typecallbacks[type] = typecallbacks;
}

function function_ed33fea23f0d8109(type, funcname, ...) {
  if(isDefined(level.var_626cd6778f06ecd8.typecallbacks[type][funcname])) {
    return [[level.var_626cd6778f06ecd8.typecallbacks[type][funcname]]](flat_args(vararg, varargcount));
  }

  assertmsg("<dev string:x24>" + getxhashsourcename(type) + "<dev string:x32>" + getxhashsourcename(funcname) + "<dev string:x4f>");
}

function function_ff91beb643f81d0b(traps, page) {
  throttle = 5;

  foreach(trap in traps) {
    type = getxhash(trap.script_noteworthy);
    function_ed33fea23f0d8109(type, #"create", trap, page);
    throttle--;

    if(throttle <= 0) {
      throttle = 5;
      waitframe();
    }
  }
}

function function_4512b7715789e4cf(strid, value, forcereset = 0) {
  weapons::function_4512b7715789e4cf(strid, value);

  if(value < 1) {
    self notify(#"hash_1480b82b4e3a5c4c");
  }

  if(forcereset) {
    self.ztron.speedoverride = undefined;
    self notify(#"hash_edf554a970150274");
  }

  namespace_5dacfe5e65973b06::function_2ba72a066a86b89d();
}

function function_986fc44dada307f4(strid, forceupdate = 0) {
  weapons::function_986fc44dada307f4(strid);
  namespace_5dacfe5e65973b06::function_2ba72a066a86b89d();

  if(forceupdate) {
    weapons::updatemovespeedscale();
  }
}

function function_8131aea7eb196354(strid) {
  return weapons::function_8131aea7eb196354(strid);
}

function function_4d643b159a80c647(var_42213eb19f0d39e7 = 0) {
  self notify(#"hash_e12ad1c619ed8c9c");
  self endon(#"hash_e12ad1c619ed8c9c");
  self endon(#"death", #"destroy_hazard");

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    if(var_42213eb19f0d39e7) {
      level utility::waittill_any("game_reset", "arena_deactivated", "arena_round_leaving");
    } else {
      level utility::waittill_any("game_reset", "arena_deactivated");
    }
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3) {
    level utility::waittill_any("game_reset", "deactivate_bonus_room");
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5) {
    level utility::waittill_any("game_reset", "slayer_round_finished");
  }

  self notify(#"destroy_hazard");
}

function function_a4b506ada2fe0fa(params) {
  origin = level.players[0].origin + (100, 100, 0);
  namespace_7c9376fb917a244d::function_e0487994b82811eb("<dev string:x5c>", undefined, origin);
}

function function_fc41e0ebb3d095e0(params) {
  trap = spawnStruct();
  trap.origin = level.players[0].origin + (100, 100, 0);
  trap.angles = (0, 0, 0);
  namespace_350e41717c58f4d1::function_5af93e037365b05e(trap);
}

function function_675c8a21648c7594(params) {
  origin = level.players[0].origin + (200, 200, 0);
  trap = spawnStruct();
  trap.model = "<dev string:x83>";
  trap.script_parameters = "<dev string:xa6>";
  trap.origin = origin;
  trap.angles = (0, 0, 180);
  namespace_47c07e1713f6efbc::function_efa2782f3fc50aa(trap, undefined);
}

function function_c720c9435a214f37(params) {
  trap = spawnStruct();
  trap.origin = level.players[0].origin + (100, 100, 0);
  namespace_b707a42eddfb6cf4::function_f8b3e1f72186d094(trap);
}

function function_980d15ef3eef7806(params) {
  trap = spawnStruct();
  trap.origin = level.players[0].origin + (100, 100, 0);
  trap.script_parameters = "<dev string:xb8>";
  namespace_b707a42eddfb6cf4::function_f8b3e1f72186d094(trap);
}

function function_220aca08eca88b73(params) {
  origin = level.players[0].origin + (100, 100, 0);
  trap = spawnStruct();
  trap.model = "<dev string:x83>";
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  namespace_1b24e33cf7e1bb64::function_8f80fc5b1a48cb85(trap);
}

function function_29ebea46756ec75d(params) {
  origin = level.players[0].origin + (100, 100, 0);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  namespace_a9ec2b8dd2cfd1e0::function_80b1e0915bf7e6c3(trap);
}

function function_a3e3088937e15e65(params) {
  origin = level.players[0].origin + (200, 200, 0);
  trap = spawnStruct();
  trap.script_parameters = "<dev string:xc0>";
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  trap.origin = origin;
  trap.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.origin = origin + (300, 0, 0);
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac.origin = origin + (0, 300, 0);
  namespace_294e47607279758a::function_eacf7bb0b7dce520(trap);
  var_3bb6c11a7045d92d = spawnStruct();
  origin = level.players[0].origin + (-200, -200, 0);
  var_3bb6c11a7045d92d.script_parameters = "<dev string:xf3>";
  var_3bb6c11a7045d92d.origin = origin;
  var_3bb6c11a7045d92d.angles = (0, 0, 0);
  var_3bb6c11a7045d92d.origin = origin;
  var_3bb6c11a7045d92d.var_88163dd40ed18fac = spawnStruct();
  var_3bb6c11a7045d92d.var_88163dd40ed18fac.origin = origin + (300, 0, 0);
  namespace_294e47607279758a::function_eacf7bb0b7dce520(var_3bb6c11a7045d92d);
}

function function_f12c8c67ef2d8498(params) {
  origin = level.players[0].origin + (100, 100, 100);
  namespace_e7a4e93bdfe04b45::function_f91630ded89ad41a({
    #angles: level.players[0].angles, #origin: origin
  });
}

function function_71e123b58aaef93(params) {
  origin1 = level.players[0].origin + (100, 100, 0);
  var_3bb6be1a7045d294 = spawnStruct();
  var_3bb6be1a7045d294.origin = origin1;
  var_3bb6be1a7045d294.angles = (0, 0, 0);
  var_3bb6be1a7045d294.script_parameters = "<dev string:xf7>";
  namespace_8849960825a32a32::function_c7756360860ab12d(var_3bb6be1a7045d294);
  origin2 = level.players[0].origin + (-100, 100, 0);
  var_3bb6c11a7045d92d = spawnStruct();
  var_3bb6c11a7045d92d.origin = origin2;
  var_3bb6c11a7045d92d.angles = (0, 0, 0);
  var_3bb6c11a7045d92d.script_parameters = "<dev string:x10f>";
  namespace_8849960825a32a32::function_c7756360860ab12d(var_3bb6c11a7045d92d);
}

function function_c3784b90b971a290(params) {
  origin = level.players[0].origin + (0, 100, 0);
  trap = spawnStruct();
  trap.script_parameters = "<dev string:xf3>";
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  trap.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.origin = origin + (300, 0, 0);
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac.origin = origin + (0, 300, 0);
  namespace_8a70479202b32de5::function_1c556a55f19e0393(trap);
}

function function_aec715fe33ce0ab5(params) {
  origin = level.players[0].origin + (100, 100, -50);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  namespace_356f861e48353864::function_89f0d9a5a07b89db(trap);
}

function function_573fd08655d82a6f(params) {
  origin = level.players[0].origin + (100, 100, 50);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  namespace_301c1c47ac7cc7e6::function_ce8c749c8a5098a(trap);
}

function function_bae82969d2609056(params) {
  level notify(#"hash_feb89c7737565543");
}

function function_4db8a748fec7621(params) {
  origin = level.players[0].origin + (100, 100, 0);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  trap.script_parameters = "<dev string:x129>";
  namespace_bd93c3eb70e92e54::function_1191e667b4cfc026(trap);
}

function function_988823c8d38b4092(params) {
  origin = level.players[0].origin + (100, 100, 20);
  trap = spawnStruct();
  trap.model = "<dev string:x5c>";
  trap.origin = origin;
  trap.angles = (0, 0, 180);
  trap.var_c6db5c05a5f1e16e = 5;
  trap.var_9b703e3ad83159ff = 10;
  trap.var_6ca9922b7bb47752 = 0;
  new_target = spawnStruct();
  new_target.origin = origin + (300, 0, 0);
  new_target.var_c6db5c05a5f1e16e = 5;
  new_target.var_9b703e3ad83159ff = 10;
  trap.next_node = new_target;
  new_target.var_2f239d4b89d29994 = trap;
  namespace_7164796b1424405f::function_5aff0f6748b42c3f(trap);
}

function function_f6829485a195d047(params) {
  origin = level.players[0].origin + (0, 100, 0);
  trap = spawnStruct();
  trap.script_parameters = "<dev string:xf3>";
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  trap.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.origin = origin + (300, 0, 0);
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac = spawnStruct();
  trap.var_88163dd40ed18fac.var_88163dd40ed18fac.origin = origin + (0, 300, 0);
  function_ed33fea23f0d8109(#"rats_horde", #"create", trap, 0);
}

function function_1ddcbe07906a45e9(params) {
  origin = level.players[0].origin + (100, 100, 0);
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(origin);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  function_ed33fea23f0d8109(#"crate", #"create", trap, 0);
}

function function_ed976f621141163b(params) {
  player = level.players[0];
  angles = player getplayerangles();
  forward = anglesToForward(angles);
  origin = player.origin + forward * 100;
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(origin);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  function_ed33fea23f0d8109(#"hash_ab3fc7de6867148e", #"create", trap, 0);
}

function function_80346e4f17c8e2d9(params) {
  origin = level.players[0].origin + (100, 100, 0);
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(origin) + (0, 0, 50);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (1, 0, 0);
  trap.target_point = origin + (800, 0, 0);
  trap.var_e713c83a557be5e0 = 100;
  namespace_73bee75e23f6ad38::function_a514f11da84ae618(trap, 0);
}

function function_abee33e58dda2fae(params) {
  origin = level.players[0].origin + (100, 100, 20);
  trap = spawnStruct();
  trap.model = "<dev string:x13a>";
  trap.origin = origin;
  trap.angles = (0, 180, 0);
  trap.var_c6db5c05a5f1e16e = 2;
  trap.var_9b703e3ad83159ff = 3;
  trap.var_6ca9922b7bb47752 = 1;
  trap.var_b800e9c5b65d8cd9 = 1;
  new_target = spawnStruct();
  new_target.origin = origin + (0, 400, 0);
  new_target.var_c6db5c05a5f1e16e = 2;
  new_target.var_9b703e3ad83159ff = 3;
  trap.next_node = new_target;
  new_target.var_2f239d4b89d29994 = trap;
  trap.var_4dad26fd4d8d5082 = &namespace_9d1d9c0604f4d067::function_afd2d792191eff6e;
  namespace_9d1d9c0604f4d067::function_4deda08a92c5d1c7(trap);
}

function function_8f98d51dd657bd1d(params) {
  trap = spawnStruct();
  trap.origin = level.players[0].origin + (50, 50, 0);
  trap.angles = (0, 0, 0);
  namespace_7429794be8c9527e::function_78680fa5375dd7c0(trap);
}

function function_a9327eb83e0ed759(params) {
  origin = level.players[0].origin + (100, 100, 0);
  origin = namespace_52aba2f352ef9408::function_3fe38741460a4a49(origin);
  trap = spawnStruct();
  trap.origin = origin;
  trap.angles = (0, 0, 0);
  function_ed33fea23f0d8109(#"hash_6c640318aa935e80", #"create", trap, 0);
}

function function_3105731cf6762f5b(params) {
  points = [];

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1) {
    spots = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09;

    foreach(spot in spots) {
      points[points.size] = spot.origin;
    }
  }

  namespace_7d5ca6a8d30282e6::function_9509010ecd2ce68(level.players[0].origin, points);
}

function function_305869585821ae17(params) {
  player = level.players[0];
  forward = anglesToForward(player.angles);
  trap = spawnStruct();
  trap.origin = player.origin + forward * 100;
  trap.angles = player.angles;
  function_ed33fea23f0d8109(#"snowman", #"create", trap, 0);
}

# /