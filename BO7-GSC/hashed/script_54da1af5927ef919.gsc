/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54da1af5927ef919.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_emergence_spawning.gsc;
#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_bite.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_liveragdoll.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_cannonball.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_ranged_attack.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\mp\utility;
#using scripts\asm\traverse;
#using scripts\common\ai;
#using scripts\common\ai\subclass_to_aitype_map;
#using scripts\common\ai_lookat;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\mp_agent;

#namespace namespace_f3ca0c3e29bc6891;

function function_c007cc2059c63bd4() {
  waitframe();
  utility::flag_wait("<dev string:x24>");
  devgui::function_9082edeb5db93280("<dev string:x47>");
  priority = 20;
  devgui::function_cd4e263c1f3018ae("<dev string:x58>", "<dev string:x7d>" + priority, &function_e570153583173c22);
  devgui::function_cd4e263c1f3018ae("<dev string:xa2>", "<dev string:xc5>" + priority, &function_e570153583173c22);
  devgui::function_cd4e263c1f3018ae("<dev string:xe8>", "<dev string:x10a>" + priority, &function_e570153583173c22);
  devgui::function_cd4e263c1f3018ae("<dev string:x12c>", "<dev string:x151>" + priority, &function_e570153583173c22);
  devgui::function_cd4e263c1f3018ae("<dev string:x176>", "<dev string:x1a1>" + priority, &function_e570153583173c22);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1cc>", "<dev string:x215>", &function_61f22ca2ea30fa1f);
  devgui::function_cd4e263c1f3018ae("<dev string:x234>", "<dev string:x263>", &function_61f22ca2ea30fa1f);
  devgui::function_cd4e263c1f3018ae("<dev string:x286>", "<dev string:x2b4>", &function_61f22ca2ea30fa1f);
  devgui::function_cd4e263c1f3018ae("<dev string:x2d8>", "<dev string:x306>", &function_61f22ca2ea30fa1f);
  devgui::function_cd4e263c1f3018ae("<dev string:x32b>", "<dev string:x35a>", &function_61f22ca2ea30fa1f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37e>", "<dev string:x3a6>", &function_e5e224c84d88e35c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3c2>", "<dev string:x3ea>", &function_c774b075109601b4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x401>", "<dev string:x421>", &function_728a1b495c14fd07);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x439>", "<dev string:x461>", &function_cbd74a8b46fef8d7);
  namespace_659599414270bd0a::function_ad6239ec867c5cce();
  level.var_172ac5dce9304093 = agent_utils::function_408073b88a61d6ff();
  var_4be6a6ccbaa773ef = function_eaa088dfc8663f3();
  devgui::function_502a7d5e4d9dfa5b("<dev string:x478>", "<dev string:x495>", &function_a9cb0c09a4cccf00);

  foreach(subclass, var_4e22b1711288aef5 in var_4be6a6ccbaa773ef) {
    var_53d1e26e735f3bc4 = subclass_to_aitype_map::function_7f9ebc41207674e9(subclass);

    if(!isDefined(var_53d1e26e735f3bc4)) {
      continue;
    }

    if(issubstr(subclass, "<dev string:x4b3>")) {
      devgui::function_cd4e263c1f3018ae("<dev string:x4ba>" + var_4e22b1711288aef5, "<dev string:x4c1>" + var_53d1e26e735f3bc4, &function_46aba79b63be5b0a);
      continue;
    }

    devgui::function_cd4e263c1f3018ae("<dev string:x4cb>" + var_4e22b1711288aef5, "<dev string:x4c1>" + var_53d1e26e735f3bc4, &function_46aba79b63be5b0a);
  }

  foreach(subclass, aitypes in level.var_172ac5dce9304093) {
    if(!var_4be6a6ccbaa773ef[subclass]) {
      var_4e22b1711288aef5 = subclass;
      var_53d1e26e735f3bc4 = subclass_to_aitype_map::function_7f9ebc41207674e9(subclass);

      if(!isDefined(var_53d1e26e735f3bc4)) {
        continue;
      }

      if(issubstr(subclass, "<dev string:x4b3>")) {
        devgui::function_cd4e263c1f3018ae("<dev string:x4ba>" + var_4e22b1711288aef5, "<dev string:x4c1>" + var_53d1e26e735f3bc4, &function_46aba79b63be5b0a);
        continue;
      }

      devgui::function_cd4e263c1f3018ae("<dev string:x4cb>" + var_4e22b1711288aef5, "<dev string:x4c1>" + var_53d1e26e735f3bc4, &function_46aba79b63be5b0a);
    }
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x4db>", "<dev string:x4f0>", &function_a115d4e7397dd8f1, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x505>", "<dev string:x51a>", &function_b9d2a48b6ad04f95);
  devgui::function_cd4e263c1f3018ae("<dev string:x524>", "<dev string:x53a>", &function_b9d2a48b6ad04f95);
  devgui::function_cd4e263c1f3018ae("<dev string:x544>", "<dev string:x55c>", &function_b9d2a48b6ad04f95);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x568>", "<dev string:x589>", &function_d2b38cbecd415709);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a7>", "<dev string:x5d9>", &function_5f587f197580065c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5fe>", "<dev string:x61a>", &function_4daecf26de303902);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x636>", "<dev string:x652>", &function_1ea1a6c88d0308c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x66e>", "<dev string:x685>", &function_49607063f0f2d55c);
  devgui::function_cd4e263c1f3018ae("<dev string:x699>", "<dev string:x6b4>", &function_f6c3b896640d04b6);
  devgui::function_cd4e263c1f3018ae("<dev string:x6ce>", "<dev string:x6ef>", &function_f6c3b896640d04b6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x709>", "<dev string:x726>", &function_4cacbd29967652f8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x73b>", "<dev string:x74f>", &function_96c02ab962f6fa35);
  devgui::function_cd4e263c1f3018ae("<dev string:x75b>", "<dev string:x777>", &function_571c0fc0dc0a3eec);
  devgui::function_cd4e263c1f3018ae("<dev string:x797>", "<dev string:x7b4>", &function_571c0fc0dc0a3eec);
  devgui::function_cd4e263c1f3018ae("<dev string:x7e1>", "<dev string:x7fc>", &function_571c0fc0dc0a3eec);
  devgui::function_cd4e263c1f3018ae("<dev string:x82b>", "<dev string:x846>", &function_571c0fc0dc0a3eec);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x874>", "<dev string:x896>", &function_748e7f1c3634a6a2);
  devgui::function_cd4e263c1f3018ae("<dev string:x8a9>", "<dev string:x8c5>", &function_4f6b6d829208e2e9);
  devgui::function_cd4e263c1f3018ae("<dev string:x8d4>", "<dev string:x8f0>", &function_4f6b6d829208e2e9);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x8ff>", "<dev string:x915>", &function_1f0eff5ff6884e41);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x932>", "<dev string:x946>", &function_3ac41c6545f151e8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x961>", "<dev string:x972>", &function_42d73b9e9783ddda);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x983>", "<dev string:x99a>", &function_34b8bc47d2ba6026);
  devgui::function_cd4e263c1f3018ae("<dev string:x9b1>", "<dev string:x9cd>", &function_4c3395d74104d69);
  devgui::function_cd4e263c1f3018ae("<dev string:x9de>", "<dev string:xa01>", &function_ecf30a962eecef8e);
  devgui::function_cd4e263c1f3018ae("<dev string:xa1a>", "<dev string:xa45>", &function_ca964db489dddadb);
  devgui::function_cd4e263c1f3018ae("<dev string:xa5c>", "<dev string:xa8f>", &function_703a503d9b0f99ef);
  devgui::function_cd4e263c1f3018ae("<dev string:xac0>", "<dev string:xaf1>", &function_703a503d9b0f99ef);
  devgui::function_cd4e263c1f3018ae("<dev string:xb20>", "<dev string:xb52>", &function_703a503d9b0f99ef);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb82>", "<dev string:xbb5>", &function_f68538e72b990566);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xbd0>", "<dev string:xc07>", &function_e2273ff5e9be4a2);
  devgui::function_77df7fe7dd273e10();
}

function function_eaa088dfc8663f3() {
  arr = [];
  arr["<dev string:xc30>"] = "<dev string:xc38>";
  arr["<dev string:xc40>"] = "<dev string:xc49>";
  arr["<dev string:xc52>"] = "<dev string:xc5e>";
  arr["<dev string:xc65>"] = "<dev string:xc7f>";
  arr["<dev string:xc92>"] = "<dev string:xcac>";
  arr["<dev string:xcbf>"] = "<dev string:xcd1>";
  arr["<dev string:xcde>"] = "<dev string:xcef>";
  arr["<dev string:xcfc>"] = "<dev string:xd0d>";
  arr["<dev string:xd17>"] = "<dev string:xd26>";
  arr["<dev string:xd2f>"] = "<dev string:xd3b>";
  arr["<dev string:xd47>"] = "<dev string:xd56>";
  arr["<dev string:xd5e>"] = "<dev string:xd6b>";
  arr["<dev string:xd71>"] = "<dev string:xd82>";
  arr["<dev string:xd8c>"] = "<dev string:xd9c>";
  arr["<dev string:xda5>"] = "<dev string:xdbb>";
  arr["<dev string:xdca>"] = "<dev string:xdd8>";
  arr["<dev string:xddf>"] = "<dev string:xdef>";
  arr["<dev string:xdf8>"] = "<dev string:xe05>";
  arr["<dev string:xe11>"] = "<dev string:xe22>";
  arr["<dev string:xe2d>"] = "<dev string:xe3c>";
  arr["<dev string:xe44>"] = "<dev string:xe54>";
  arr["<dev string:xe5a>"] = "<dev string:xe67>";
  arr["<dev string:xe72>"] = "<dev string:xe84>";
  arr["<dev string:xe8f>"] = "<dev string:xe9c>";
  arr["<dev string:xea4>"] = "<dev string:xeb1>";
  arr["<dev string:xeb5>"] = "<dev string:xec1>";
  arr["<dev string:xec9>"] = "<dev string:xed9>";
  return arr;
}

function function_4c3395d74104d69(params) {
  if(!isDefined(params[0])) {
    iprintlnbold("<dev string:xee5>");
    return;
  }

  var_85d429305cc9613f = params[0];
  value = params[1] ?? 1;
  value_type = params[2] ?? "<dev string:xf07>";

  switch (value_type) {
    case #"hash_4730906c2f53f03e":
      value = int(value);
      break;
    case #"hash_3e4a6f464c850b65":
      value = float(value);
      break;
    case #"hash_2ac140ce3b5ea398":
      value = string(value);
      break;
  }

  closest_ai = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin);

  if(!isDefined(closest_ai)) {
    return;
  }

  closest_ai function_786bb6aa1b76c7ee(var_85d429305cc9613f, value);
}

function private function_ecf30a962eecef8e(params) {
  closest_ai = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin);

  if(!isDefined(closest_ai)) {
    return;
  }

  closest_ai.var_ef53ce9913fe1a35 = "<dev string:xf18>";
  closest_ai.var_fa685a7668b11923 = closest_ai.origin;
  closest_ai.var_d87cab901a66356c = closest_ai.origin + anglesToForward(closest_ai.angles) * 200;
  closest_ai asm::asm_setstate("<dev string:xf1f>");
}

function private function_ca964db489dddadb(params) {
  origin = devgui::function_97024c0a6d1256a6();

  if(!isDefined(level.var_1064921681ec9df7)) {
    level.var_1064921681ec9df7 = origin;
    iprintlnbold("<dev string:xf31>");
  } else {
    createnavlink("<dev string:xf54>", level.var_1064921681ec9df7, origin);
    level.var_1064921681ec9df7 = undefined;
    iprintlnbold("<dev string:xf65>");
  }

  sphere(origin, 20, (1, 0, 0), 1, 10);
}

function private function_703a503d9b0f99ef(params) {
  if(isDefined(params[0])) {
    origin = level.players[0].origin;
    setDvar(hashcat(@ "ai_", params[0]), origin);
    iprintlnbold("<dev string:xf81>" + params[0] + "<dev string:xf8f>");
  }
}

function private function_f68538e72b990566() {
  setDvar(@ "hash_8e505258c06684b4", (0, 0, 0));
  setDvar(@ "hash_799306d5bf63dc60", (0, 0, 0));
  setDvar(@ "hash_964b0f7ebffe811", (0, 0, 0));
  setDvar(@ "hash_1939a82ea21070d9", "<dev string:xfa3>");
}

function private function_e2273ff5e9be4a2(params) {
  begin_pos = getdvarvector(@ "hash_8e505258c06684b4");
  end_pos = getdvarvector(@ "hash_799306d5bf63dc60");
  apex_pos = getdvarvector(@ "hash_964b0f7ebffe811");
  var_4a4bb453a6edaa91 = getDvar(@ "hash_1939a82ea21070d9");
  subclass = getDvar(@ "hash_d20e6d1cea73cddf");

  if(begin_pos === end_pos) {
    iprintlnbold("<dev string:xfa4>");
    return;
  }

  createnavlink("<dev string:xf54>", begin_pos, end_pos);
  aitype = function_b3988325430ce242(subclass);

  if(isDefined(aitype)) {
    zombie = namespace_9d8e359c3b1041e5::spawnnewaitype_sharedfunc(aitype, begin_pos, utility::flatten_vector(vectortoangles(end_pos - begin_pos)));

    if(isDefined(zombie)) {
      zombie val::set("<dev string:xfe5>", "<dev string:xff5>", 1);
      zombie val::set("<dev string:xfe5>", "<dev string:xfff>", 1);
      zombie thread function_2a69f866d455a44(begin_pos, end_pos, apex_pos, var_4a4bb453a6edaa91);
    }
  }
}

function private function_2a69f866d455a44(begin_pos, end_pos, apex_pos, var_4a4bb453a6edaa91) {
  self endon(#"death");

  if(apex_pos != (0, 0, 0)) {
    self.apex_pos = apex_pos;
  }

  if(var_4a4bb453a6edaa91 != "<dev string:xfa3>") {
    self.var_4a4bb453a6edaa91 = var_4a4bb453a6edaa91;
  }

  self.var_e682032a5bdb2813 = &function_d22edba30174260c;
  var_cc699dbb802cd8e9 = {
    #origin: end_pos
  };
  zombie_attractor_manager::function_7eb1aaa8bc7cc15(var_cc699dbb802cd8e9);

  while(true) {
    utility::waittill_any_timeout(6, "<dev string:x1008>");

    while(ai::function_4dfef669cb588e3f(self)) {
      waitframe();
    }

    self forceteleport(begin_pos, self.angles);
  }
}

function private function_d22edba30174260c() {
  data = traverse::function_b4671daaf4716143();

  if(isDefined(self.apex_pos)) {
    data.var_213a703686d12d7a = 1;
    data.traverse_height = self.apex_pos[2];
    data.traverse_height_delta = self.apex_pos[2] - data.origin[2];
    data.traverse_drop_height_delta = self.apex_pos[2] - data.endpos[2];
    data.apex_delta = self.apex_pos - data.origin;
  }

  if(isDefined(self.var_4a4bb453a6edaa91)) {
    data.traversetype = self.var_4a4bb453a6edaa91;
  } else {
    data.traversetype = traverse::function_47b418a27ea582b4(undefined, data);
  }

  return data;
}

function private function_e570153583173c22(params) {
  new_speed = params[0];
  var_120c637c3a41f82b = params[1];
  priority = int(params[2]);
  zombies = getaispeciesarray("<dev string:x1010>", "<dev string:x1015>");

  foreach(zombie in zombies) {
    zombie zombie_utils::function_a8ce00e0448cb6f0(new_speed, var_120c637c3a41f82b, priority);
  }
}

function private function_c774b075109601b4() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1010>", "<dev string:x1015>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_851c3edfdb9765c3 = var_88f817d755d2b49c getclosestreachablepointonnavmesh(player.origin);
  var_88f817d755d2b49c setbtgoalpos(0, var_851c3edfdb9765c3);
}

function private function_728a1b495c14fd07(params) {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1010>", "<dev string:x1015>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];

  if(var_88f817d755d2b49c.var_83af5d957815f4eb) {
    var_88f817d755d2b49c namespace_cde225e945a8509f::function_8381b313b5dc8112(player);
    return;
  }

  if(var_88f817d755d2b49c.enablemelee) {
    var_88f817d755d2b49c zombie_melee::function_cede8b4d4a5ae444(player);
  }
}

function private function_cbd74a8b46fef8d7(params) {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_88f817d755d2b49c ai_lookat::enablelookatentity(player);
}

function private function_46aba79b63be5b0a(params) {
  aitype = params[0];
  subclass = params[0];
  team = params[1];

  if(isDefined(level.var_172ac5dce9304093[subclass])) {
    aitype = subclass_to_aitype_map::function_7f9ebc41207674e9(subclass);
  }

  if(!isaitypenamevalid(aitype)) {
    println("<dev string:x1019>" + aitype + "<dev string:x1030>");
    return;
  }

  origin = devgui::function_97024c0a6d1256a6();

  if(isDefined(origin)) {
    player = level.players[0];

    if(!isDefined(team)) {
      team = "<dev string:x1061>";
    }

    var_c51215b779b5fe59 = player.origin - origin;
    var_c51215b779b5fe59 = (var_c51215b779b5fe59[0], var_c51215b779b5fe59[1], 0);
    ai = mp_agent::spawnnewagentaitype(aitype, origin, vectortoangles(var_c51215b779b5fe59), team);

    if(ai) {
      ai.var_104b92bfbd83cbbb = "<dev string:x1072>";

      if(getdvarint(@ "hash_6c38ce1320bfb98f", 0)) {
        ai.var_104b92bfbd83cbbb = "<dev string:x107e>";
        spawn_anim_alias = getDvar(@ "hash_ad84b507251e9ec8", "<dev string:x1085>");

        if(ai utility::function_4c656524ecb504d6(spawn_anim_alias)) {
          origin = getgroundposition(origin, 32, 720, 100);
          ai thread utility::animscriptedagent(spawn_anim_alias, "<dev string:x108b>", origin, (0, 0, 0), "<dev string:x1095>");
        }
      }
    }
  }
}

function private function_a9cb0c09a4cccf00() {
  iprintln("<dev string:x10a5>");
  devgui::function_3f8a26ec96988e80("<dev string:x10e3>", @ "hash_6c38ce1320bfb98f");
}

function private function_b9d2a48b6ad04f95(params) {
  duration = float(params[0]);
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");

  foreach(zombie in zombies) {
    zombie zombie_stun::stun_ai(duration);
  }
}

function private function_d2b38cbecd415709() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_88f817d755d2b49c zombie_knockdown::function_6fc167d4a3590991(player.origin);
}

function private function_5f587f197580065c() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_88f817d755d2b49c zombie_knockdown::function_6fc167d4a3590991(player.origin, 500, 30);
}

function private function_4daecf26de303902() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_88f817d755d2b49c namespace_5ab1d264026f6371::function_24f16fda82b04529(var_88f817d755d2b49c.origin - player.origin, 600, namespace_5ab1d264026f6371::function_7675d8c512712a21(1, 40, 1));
}

function private function_1ea1a6c88d0308c() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_88f817d755d2b49c = utility::get_array_of_closest(player.origin, zombies)[0];
  var_88f817d755d2b49c forceteleport(var_88f817d755d2b49c.origin + (0, 0, 600), var_88f817d755d2b49c.angles);
  waitframe();
  var_88f817d755d2b49c namespace_5ab1d264026f6371::function_24f16fda82b04529((1, 0, -4), 600, namespace_5ab1d264026f6371::function_7675d8c512712a21(1, 0, 0), "<dev string:x1101>");
}

function private function_49607063f0f2d55c() {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_13558672f02377bb = utility::get_array_of_closest(player.origin, zombies);

  foreach(zombie in var_13558672f02377bb) {
    if(!zombie zombie_utils::function_dd3887f0e9e7ff79()) {
      zombie zombie_utils::function_c2cee1190760989c(player);
      return;
    }
  }
}

function private function_f6c3b896640d04b6(params) {
  player = level.players[0];
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");
  var_13558672f02377bb = utility::get_array_of_closest(player.origin, zombies);
  force = params[0] ? int(params[0]) : undefined;

  foreach(zombie in var_13558672f02377bb) {
    if(!zombie zombie_utils::function_33a24849a0dfd13b()) {
      zombie zombie_utils::function_f2e381737e46096(player, undefined, undefined, force);
      return;
    }
  }
}

function private function_4cacbd29967652f8() {
  player = level.players[0];
  all_ai = getaiarray();
  var_843124d51c0e1a48 = utility::get_array_of_closest(player.origin, all_ai);

  foreach(ai in var_843124d51c0e1a48) {
    if(isDefined(ai)) {
      var_df51ebd1af4e96af = "<dev string:x1112>";

      if(ai asmhasstate(ai.asmname, var_df51ebd1af4e96af)) {
        if(ai namespace_2b061fdb82f4aba::function_6273f9e3a020d096(player.origin, getdvarfloat(@ "liveragdoll_intensity", 30000))) {
          return;
        }

        return;
      }

      var_df51ebd1af4e96af = "<dev string:x1125>";

      if(ai asmhasstate(ai.asmname, var_df51ebd1af4e96af)) {
        ai startliveragdoll();
        ai asm::function_7256f5ba459c840b(var_df51ebd1af4e96af);
        return;
      }
    }
  }
}

function private function_96c02ab962f6fa35(params) {
  player = level.players[0];
  all_ai = getaiarray();
  var_843124d51c0e1a48 = utility::get_array_of_closest(player.origin, all_ai);

  foreach(ai in var_843124d51c0e1a48) {
    if(isDefined(ai)) {
      ai kill();
      corpse = ai getcorpseentity();
      corpse startragdollfromimpact("<dev string:x1137>", (0, 0, 100));
    }
  }
}

function private function_571c0fc0dc0a3eec(params) {
  player = level.players[0];
  all_ai = getaiarray();
  var_843124d51c0e1a48 = utility::get_array_of_closest(player.origin, all_ai);
  hitloc = params[0];
  bone = params[1];

  if(!(isDefined(hitloc) && isDefined(bone))) {
    return;
  }

  foreach(ai in var_843124d51c0e1a48) {
    if(isalive(ai)) {
      ai kill();
      body = ai getcorpseentity();

      if(isDefined(body)) {
        body thread function_f1963e8b8820c99f(hitloc, bone);
        return;
      }
    }
  }
}

function private function_f1963e8b8820c99f(hitloc, bone) {
  self endon(#"death");
  self startragdoll();
  waitframe();

  if(!isDefined(level.var_4474c9dbf6430ac2)) {
    level.var_4474c9dbf6430ac2 = [];
  }

  if(!isDefined(level.var_7c7ae7b4233cf708)) {
    level.var_7c7ae7b4233cf708 = [];
  }

  mover = utility::spawn_tag_origin(self.origin + (0, 0, 64), self.angles);
  constraint = spawnragdollconstraint(self, hitloc, bone, (0, 0, 0), 0);
  constraint.origin = mover.origin;
  constraint.angles = mover.angles;
  constraint linkTo(mover);
  level.var_4474c9dbf6430ac2[level.var_4474c9dbf6430ac2.size] = constraint;
  level.var_7c7ae7b4233cf708[level.var_7c7ae7b4233cf708.size] = mover;
  mover moveTo(mover.origin + (0, 0, 16), 3);
}

function private function_748e7f1c3634a6a2() {
  if(isDefined(level.var_7c7ae7b4233cf708)) {
    foreach(mover in level.var_7c7ae7b4233cf708) {
      if(isDefined(mover)) {
        mover delete();
      }
    }
  }

  if(isDefined(level.var_4474c9dbf6430ac2)) {
    foreach(constraint in level.var_4474c9dbf6430ac2) {
      if(isDefined(constraint)) {
        constraint delete();
      }
    }
  }
}

function private function_4f6b6d829208e2e9(params) {
  var_6787895101874fb4 = int(params[0]);
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x1015>");

  foreach(zombie in zombies) {
    zombie zombie_utils::function_943c4490a2b966c8(level.players[var_6787895101874fb4], "<dev string:x1143>", 1);
  }
}

function private function_42d73b9e9783ddda() {
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");

  foreach(zombie in zombies) {
    if(!isalive(zombie) || zombie.magic_bullet_shield) {
      continue;
    }

    zombie kill();
  }
}

function private function_34b8bc47d2ba6026() {
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.magic_bullet_shield) {
      zombie ai::stop_magic_bullet_shield();
    }

    zombie val::nuke("<dev string:x114f>");
    zombie val::nuke("<dev string:x115c>");
    zombie kill();
  }
}

function private function_1f0eff5ff6884e41() {
  devgui::function_3f8a26ec96988e80("<dev string:x116a>", @ "zombie_wander_enabled");
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");

  foreach(zombie in zombies) {
    if(isalive(zombie) && getdvarint(@ "zombie_wander_enabled", 0) <= 0) {
      zombie._blackboard.var_8d34ab856208146f = 0;
      zombie._blackboard.var_dd1cb4e12c4c12d2 = -1;
      zombie setbtgoalpos(0, zombie.origin);
      continue;
    }

    if(isalive(zombie) && getdvarint(@ "zombie_wander_enabled", 0) <= 1) {
      zombie._blackboard.var_8d34ab856208146f = zombie.var_d6894f01a36b4ff3.maxwanderradius;
      zombie._blackboard.var_dd1cb4e12c4c12d2 = level.gamemodebundle.var_dd1cb4e12c4c12d2;
    }
  }
}

function private function_3ac41c6545f151e8() {
  devgui::function_3f8a26ec96988e80("<dev string:x1180>", @ "zombie_pain_enabled");
  zombies = getaispeciesarray("<dev string:x1015>", "<dev string:x4b3>");

  foreach(zombie in zombies) {
    if(isalive(zombie) && getdvarint(@ "zombie_pain_enabled", 0) <= 0) {
      zombie val::set("<dev string:x1194>", "<dev string:x11a6>", 0);
      continue;
    }

    zombie val::reset("<dev string:x1194>", "<dev string:x11a6>");
  }
}

function private function_61f22ca2ea30fa1f(params) {
  var_63a646164cf27614 = getdvarfloat(@ "hash_6e935f28285219c9", 1);
  var_70edf429f5fffd4d = undefined;

  if(isDefined(params[0])) {
    var_70edf429f5fffd4d = script::stringtofloat(params[0]);
    var_63a646164cf27614 += var_70edf429f5fffd4d;
    setDvar(@ "hash_6e935f28285219c9", var_63a646164cf27614);
  }

  iprintlnbold("<dev string:x11ab>" + var_63a646164cf27614);
  all_ai = getaispeciesarray("<dev string:x1015>", "<dev string:x1015>");

  foreach(ai in all_ai) {
    if(isDefined(ai) && var_63a646164cf27614 != ai.animplaybackratedefault) {
      if(!isDefined(ai.animplaybackrateoriginal)) {
        ai.animplaybackrateoriginal = ai.animplaybackratedefault;
      }

      ai.animplaybackratedefault = var_63a646164cf27614;
      ai restartanim(ai getnormalizedanimtime());
    }
  }
}

function private function_e5e224c84d88e35c() {
  all_ai = getaispeciesarray("<dev string:x1015>", "<dev string:x1015>");
  iprintlnbold("<dev string:x11c4>");
  setDvar(@ "hash_6e935f28285219c9", 1);

  foreach(ai in all_ai) {
    if(isDefined(ai) && isDefined(ai.animplaybackrateoriginal)) {
      ai.animplaybackratedefault = ai.animplaybackrateoriginal;
      ai.animplaybackrateoriginal = undefined;
      ai restartanim(ai getnormalizedanimtime());
    }
  }
}

function private function_a115d4e7397dd8f1() {
  zombies = getaispeciesarray("<dev string:x1010>", "<dev string:x1015>");
  var_88f817d755d2b49c = utility::get_array_of_closest(level.players[0].origin, zombies)[0];

  while(true) {
    if(!isalive(var_88f817d755d2b49c)) {
      return;
    }

    if(!var_88f817d755d2b49c namespace_96f746e657c877bf::function_47b45e3466edfdf7()) {
      var_88f817d755d2b49c namespace_96f746e657c877bf::function_682e338a9aead066();
    }

    waitframe();
  }
}

# /