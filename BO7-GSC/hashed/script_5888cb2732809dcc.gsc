/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5888cb2732809dcc.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_5b21ba28a2525703;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\mp\outofbounds;

#namespace gameobjects_carryobject;

function function_db5c2dd66c8671a9(game_object, player) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  return game_object.carrier == player;
}

function function_ba66ea0c1bd813c2(player) {
  return isDefined(player.carry_object);
}

function function_c4ee22bf08509215(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  return game_object.carrier;
}

function function_7154cc4d85d2918c(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  return game_object.last_carrier;
}

function function_fc80520ce4d5b41(game_object, position) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!istrue(isvector(position))) {
    assertmsg("<dev string:x24>" + "<dev string:x6b>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects argument 'position' to be a vector" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object.var_961627722e8d1b56.origin = position;
}

function function_2a4d34b89b1b6ead(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  return game_object.var_961627722e8d1b56.origin;
}

function function_4a42da94b62fe72f(game_object, time_seconds) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!istrue(isnumber(time_seconds) && time_seconds > 0)) {
    assertmsg("<dev string:x24>" + "<dev string:x96>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects argument 'time_seconds' to be a positive number");
  }

  game_object.var_961627722e8d1b56.var_da3a1cbbe694b617 = time_seconds;

  if(!isDefined(game_object.carrier) && game_object.var_961627722e8d1b56.var_4fe222b1a010f5fa) {
    if(isDefined(game_object.var_2f493ae404dc878b)) {
      var_2be4c770ad86392 = (gettime() - game_object.var_2f493ae404dc878b) * 0.001;

      if(var_2be4c770ad86392 >= time_seconds) {
        function_21b2db3f1d9aa29a(game_object);
      } else {
        game_object.var_961627722e8d1b56.var_e2208455af4477d = time_seconds - var_2be4c770ad86392;
      }
    }

    game_object thread function_5bdb6c755ae1d5fe(game_object);
  }
}

function function_ccfcf26cb7a6aaa4(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object.var_961627722e8d1b56.var_da3a1cbbe694b617 = undefined;
  game_object notify(#"hash_a77ea896e6aa3c6f");
  game_object.var_961627722e8d1b56.var_2f493ae404dc878b = undefined;
}

function function_ba23d3c009f4867e(game_object, player) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!istrue(isDefined(game_object.carrier))) {
    assertmsg("<dev string:x24>" + "<dev string:xce>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "No players are carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!istrue(game_object.carrier != player)) {
    assertmsg("<dev string:x24>" + "<dev string:xf7>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Unable to transition carriers to the player already carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object notify(#"hash_b9f8f5a9a410bc16");
  profilestart();
  function_f787c47f64ec2ca8(game_object);
  function_f7bd246fadeae97e(game_object, game_object.last_carrier);
  function_d74c6a694dcbfc59(game_object, player);
  profilestop();
}

function function_5944a1baea0c4a66(game_object, player) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(!(isDefined(game_object.carrier) && isDefined(player.carry_object))) {
    function_d74c6a694dcbfc59(game_object, player, 1);
  }
}

function function_b13de5e9932320b7(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(isDefined(game_object.carrier)) {
    game_object.var_66646fcceb16b26f = 1;
  }
}

function function_f20efc740638f6f1(game_object, position) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(isDefined(game_object.carrier)) {
    game_object.var_ec26012d33a8786b = position;
    function_b13de5e9932320b7(game_object);
  }
}

function function_21b2db3f1d9aa29a(game_object) {
  if(!istrue(game_object.type_hash == #"hash_2095ec3bdbd63649")) {
    assertmsg("<dev string:x24>" + "<dev string:x33>" + #"hash_2095ec3bdbd63649" + "<dev string:x57>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "Expects game object to by of type '" + #"hash_2095ec3bdbd63649" + "'" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object notify(#"hash_a77ea896e6aa3c6f");
  game_object.var_961627722e8d1b56.var_2f493ae404dc878b = undefined;
  function_262face1068c6e5a(game_object);
}

function private autoexec function_7ccdb82a7dde8fc() {
  if(isDefined(level.gametypebundle.var_ae100eea97c7fcc7[#"hash_14bb716c4b77c45a"])) {
    system::register(#"hash_a25cff949c8efc32", #"gameobjects_common", &function_a53b566f98941da2, undefined);
  }
}

function private function_a53b566f98941da2() {
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_2095ec3bdbd63649", #"hash_aa89afe9cb4cc4a2", &function_a4eb4175aefac177);
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_2095ec3bdbd63649", #"hash_b9c66d4b9cc93bfb", &function_ba29802e138b29fc);
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_2095ec3bdbd63649", #"hash_3f6e412bf6d9eee0", &function_6bfea8a5a1055c3f);
  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_2095ec3bdbd63649", #"hash_27094dd06893389b", &function_91415420e8b1b2b0);

  [[level.var_93538358e814c907.var_cce4fabe8192a953]](#"hash_2095ec3bdbd63649", #"hash_8fb85d546a6d8844", &function_93a99be6fc27258b);
}

function private function_a4eb4175aefac177(game_object, var_24290c36e2cab388) {
  game_object.manual_drop = var_24290c36e2cab388.var_5b0840c67bd03e9e.manualdrop;
  game_object.var_98165c6cf625ec4d = var_24290c36e2cab388.var_5b0840c67bd03e9e.var_b025f1dc031c7f78;
  game_object.var_961627722e8d1b56 = {
    #angles: var_24290c36e2cab388.angles, #origin: var_24290c36e2cab388.origin
  };

  if(var_24290c36e2cab388.var_5b0840c67bd03e9e.usableproperties.enable) {
    game_object.var_a4866baf1da45542 = var_24290c36e2cab388.var_5b0840c67bd03e9e.usableproperties;
  }
}

function private function_ba29802e138b29fc(game_object, player) {
  if(game_object.var_66646fcceb16b26f) {
    return false;
  }

  if(isDefined(player.carry_object) && player.carry_object != game_object) {
    return false;
  }

  if(isDefined(game_object.carrier)) {
    if(game_object.carrier != player) {
      return false;
    }
  } else if(!isDefined(game_object.var_daaa29ac3e7ee276)) {
    if(!gameobjects_common::function_8a27a916a385b65c(game_object, player)) {
      return false;
    }
  }

  var_d0f995bbe1c0c967 = player getentitynumber();

  if(isDefined(game_object.var_d5bb0aa29b226daf[var_d0f995bbe1c0c967])) {
    return false;
  }

  return true;
}

function private function_6bfea8a5a1055c3f(game_object, var_a06b7c8aebbbff2d) {
  var_a06b7c8aebbbff2d.var_536395db3d80fedb = #"hash_bb332da19f9944df";

  foreach(var_700470cda22fe04b in level.teamnamelist) {
    var_c68e9f43ed9cc918 = var_700470cda22fe04b == "all" || var_700470cda22fe04b == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(var_700470cda22fe04b) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(var_700470cda22fe04b) ? #"hash_ce911e3bbe99421f" : var_700470cda22fe04b == "none" || var_700470cda22fe04b == "neutral" ? #"hash_bb332da19f9944df" : undefined;

    if(gameobjects_common::function_de2f4638a165d21c(game_object, var_c68e9f43ed9cc918).size > 0) {
      var_a06b7c8aebbbff2d.var_536395db3d80fedb = var_c68e9f43ed9cc918;
      break;
    }
  }

  if(var_a06b7c8aebbbff2d.var_536395db3d80fedb == #"hash_bb332da19f9944df") {
    var_a06b7c8aebbbff2d.status = #"hash_64b95fcceb630072";
    return;
  }

  if(!isDefined(game_object.carrier)) {
    if(var_a06b7c8aebbbff2d.var_58a6ef5e4c282ca4 == 1) {
      var_a06b7c8aebbbff2d.status = #"hash_6b016a28066286ff";
    } else {
      var_a06b7c8aebbbff2d.progress += level.framedurationseconds * var_a06b7c8aebbbff2d.var_58a6ef5e4c282ca4;

      if(var_a06b7c8aebbbff2d.progress >= 1) {
        var_a06b7c8aebbbff2d.progress = 0;
        var_a06b7c8aebbbff2d.status = #"hash_6b016a28066286ff";
      }
    }

    if(var_a06b7c8aebbbff2d.status == #"hash_6b016a28066286ff") {
      carrier = game_object.var_5e1116b38518519b[var_a06b7c8aebbbff2d.var_536395db3d80fedb][0];
      function_d74c6a694dcbfc59(game_object, carrier, 0);
    }

    return;
  }

  var_a06b7c8aebbbff2d.status = #"hash_6b016a28066286ff";
}

function private function_2d39e24890da29b4(game_object, player, var_5944a1baea0c4a66) {
  if(!istrue(isDefined(game_object.carrier))) {
    assertmsg("<dev string:x24>" + "<dev string:xce>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "No players are carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  if(isDefined(game_object.var_daaa29ac3e7ee276)) {
    game_object.var_daaa29ac3e7ee276 disableplayeruse(player);
  }

  var_c68e9f43ed9cc918 = player.team == "all" || player.team == "tie" ? #"hash_a1360b18943e920" : game_utility_mp::function_32934fa4d14cb6bc(player.team) ? #"hash_7118f9343873352b" : game_utility_mp::function_a872fb59987d1e0(player.team) ? #"hash_ce911e3bbe99421f" : player.team == "none" || player.team == "neutral" ? #"hash_bb332da19f9944df" : undefined;
  var_f29494fb5f48a0b3 = !isDefined(game_object.var_f7100a108cd234d7[var_c68e9f43ed9cc918]);

  if(var_f29494fb5f48a0b3) {
    if(!isDefined(game_object.var_f7100a108cd234d7)) {
      game_object.var_f7100a108cd234d7 = [];
    }

    game_object.var_f7100a108cd234d7[var_c68e9f43ed9cc918] = 1;
  }

  gameobjects_common::deactivate(game_object);
  var_b19ce51dfc12b7f8 = {
    #var_5944a1baea0c4a66: var_5944a1baea0c4a66, #var_f29494fb5f48a0b3: var_f29494fb5f48a0b3, #player: player
  };
  gameobjects_common::function_a8aa190f6ace3789(game_object, #"hash_249e26f937238db4", var_b19ce51dfc12b7f8, 0);
  game_object notify(#"hash_a77ea896e6aa3c6f");
  game_object.var_961627722e8d1b56.var_2f493ae404dc878b = undefined;

  gameobjects_common::function_579ac2f7e66ed64f(game_object, 1);
}

function private function_f7bd246fadeae97e(game_object, player) {
  if(!istrue(!isDefined(game_object.carrier))) {
    assertmsg("<dev string:x24>" + "<dev string:x145>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "A player is still carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object.var_66646fcceb16b26f = undefined;
  game_object.var_4fe222b1a010f5fa = 1;
  gameobjects_common::function_4c118923f00e41e6(game_object, game_object.var_5d911459431eafb7);
  gameobjects_common::function_37f390027536269c(game_object, game_object.var_40bba9cb229b04e4);
  gameobjects_common::activate(game_object);
  function_affabe070f4c15e6(player, 0);
  game_object thread function_8fff6dd4d18d3790(game_object, player);
  game_object thread function_5bdb6c755ae1d5fe(game_object);
  var_b19ce51dfc12b7f8 = {
    #player: player
  };
  gameobjects_common::function_a8aa190f6ace3789(game_object, #"hash_a21546ba725310a2", var_b19ce51dfc12b7f8, 1);
  level notify(#"hash_76554efebcbd888b", game_object);
  player notify(#"hash_76554efebcbd888b");
  game_object notify(#"hash_76554efebcbd888b");

  gameobjects_common::function_579ac2f7e66ed64f(game_object, level.bombplanted);
}

function private function_2c7f840579a25202(game_object) {
  if(!istrue(isDefined(game_object.carrier))) {
    assertmsg("<dev string:x24>" + "<dev string:xce>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "No players are carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  player_angles = game_object.carrier getplayerangles(1);
  player_forward = vectorNormalize(anglesToForward(player_angles));
  var_59ccade27a975a03 = game_object.carrier getEye()[2] - game_object.carrier.origin[2];
  var_cbca9e83f6313d34 = var_59ccade27a975a03 * 0.5 - 1;

  if(var_cbca9e83f6313d34 <= 0) {
    return;
  }

  drop_point = game_object.carrier.origin + 36 * player_forward;
  var_3dc3558f80de3181 = game_object.carrier.origin + (0, 0, var_59ccade27a975a03 * 0.5);
  var_6d2ea377c6a7c124 = drop_point + (0, 0, var_59ccade27a975a03 * 0.5);

  if(!isDefined(ignore_list)) {
    ignore_list = [];
  }

  ignore_list[ignore_list.size] = game_object.carrier;
  content_override = trace::create_solid_ai_contents(1);
  sphere_trace = trace::sphere_trace(var_3dc3558f80de3181, var_6d2ea377c6a7c124, var_cbca9e83f6313d34, ignore_list, content_override);

  game_object.var_79297145632d962d.var_58eb1e6be0e7906e = sphere_trace;

  if(sphere_trace["fraction"] == 1) {
    var_3dc3558f80de3181 = var_6d2ea377c6a7c124;
    var_6d2ea377c6a7c124 = var_3dc3558f80de3181 - (0, 0, var_59ccade27a975a03);
    ray_trace = trace::ray_trace(var_3dc3558f80de3181, var_6d2ea377c6a7c124, ignore_list, content_override);

    game_object.var_79297145632d962d.var_4dd79aa8e8255289 = ray_trace;

    if(ray_trace["fraction"] < 1 && !outofbounds::ispointinoutofbounds(ray_trace["position"])) {
      return {
        #normal: ray_trace["normal"], #position: ray_trace["position"]
      };
    }
  }
}

function private function_affabe070f4c15e6(player, enable) {
  if(isbot(player)) {
    return;
  }

  command = player usinggamepad() ? "+actionslot 2" : "+armor";

  if(enable) {
    player notifyonplayercommand("manual_drop", command);
    player setclientomnvar("ui_carry_object_can_drop", 1);
    return;
  }

  player notifyonplayercommandremove("manual_drop", command);
  player setclientomnvar("ui_carry_object_can_drop", 0);
}

function private function_e15900970b84dcdb(game_object, player) {
  self notify(#"hash_80e0c8d5f66827c6");
  self endon(#"hash_80e0c8d5f66827c6");
  level endon(#"game_ended");
  game_object endon(#"hash_76554efebcbd888b");
  waittillframeend();
  player waittill(#"manual_drop");
  game_object.var_66646fcceb16b26f = 1;
}

function private function_a1a6e0870971c622(game_object, player, var_5944a1baea0c4a66) {
  self notify(#"hash_97f251bde894652");
  self endon(#"hash_97f251bde894652");
  level endon(#"game_ended");
  player endon(#"disconnect");
  game_object endon(#"hash_b9f8f5a9a410bc16");
  waittillframeend();
  game_object.var_5d911459431eafb7 = player.origin;
  game_object.var_40bba9cb229b04e4 = player.angles;
  var_d9a880ea05acd93e = 0;
  function_2d39e24890da29b4(game_object, player, var_5944a1baea0c4a66);

  if(game_object.manual_drop) {
    game_object thread function_e15900970b84dcdb(game_object, player);
  }

  while(gameobjects_common::function_5e4346091ac030c0(game_object, player)) {
    var_c620d7130d574875 = function_2c7f840579a25202(game_object);
    var_a285fe60d121fd5c = var_d9a880ea05acd93e;
    var_d9a880ea05acd93e = game_object.manual_drop && isDefined(var_c620d7130d574875);

    if(isDefined(var_c620d7130d574875)) {
      game_object.var_5d911459431eafb7 = var_c620d7130d574875.position;
      game_object.var_40bba9cb229b04e4 = generateaxisanglesfromupvector(var_c620d7130d574875.normal, player.angles);
    }

    if(var_d9a880ea05acd93e != var_a285fe60d121fd5c) {
      function_affabe070f4c15e6(player, var_d9a880ea05acd93e);
    }

    waitframe();
  }

  if(isDefined(game_object.var_ec26012d33a8786b)) {
    game_object.var_5d911459431eafb7 = game_object.var_ec26012d33a8786b;
    game_object.var_ec26012d33a8786b = undefined;
  }

  function_f787c47f64ec2ca8(game_object);
  function_f7bd246fadeae97e(game_object, player);
}

function private function_d74c6a694dcbfc59(game_object, player, var_5944a1baea0c4a66) {
  if(!istrue(!isDefined(game_object.carrier))) {
    assertmsg("<dev string:x24>" + "<dev string:x171>" + "<dev string:x59>" + game_object.name_hash + "<dev string:x68>");
    logstring("[GAME OBJECT] " + "ASSERT: " + "A player is already carrying this game object" + " { name_hash: " + game_object.name_hash + " }");
  }

  game_object thread function_a1a6e0870971c622(game_object, player, var_5944a1baea0c4a66);
  game_object.carrier = player;
  game_object.carrier.carry_object = game_object;
}

function private function_f787c47f64ec2ca8(game_object) {
  if(!isDefined(game_object.carrier)) {
    return;
  }

  game_object.last_carrier = game_object.carrier;
  game_object.carrier.carry_object = undefined;
  game_object.carrier = undefined;
}

function private function_262face1068c6e5a(game_object) {
  var_961627722e8d1b56 = game_object.var_961627722e8d1b56;
  var_961627722e8d1b56.var_2f493ae404dc878b = undefined;
  var_961627722e8d1b56.var_4fe222b1a010f5fa = undefined;
  gameobjects_common::function_4c118923f00e41e6(game_object, var_961627722e8d1b56.origin);
  gameobjects_common::function_37f390027536269c(game_object, var_961627722e8d1b56.angles);
  gameobjects_common::function_a8aa190f6ace3789(game_object, #"hash_754b791c5072837b", undefined, 0);
}

function private function_5bdb6c755ae1d5fe(game_object) {
  self notify(#"hash_6b53007a4db893c4");
  self endon(#"hash_6b53007a4db893c4");
  level endon(#"game_ended");
  game_object endon(#"hash_a77ea896e6aa3c6f");

  if(!isDefined(game_object.var_961627722e8d1b56.var_da3a1cbbe694b617)) {
    return;
  }

  game_object.var_961627722e8d1b56.var_2f493ae404dc878b = gettime();

  if(isDefined(game_object.var_961627722e8d1b56.var_e2208455af4477d)) {
    var_b3c66b3e0bfb666b = game_object.var_961627722e8d1b56.var_e2208455af4477d;
    game_object.var_961627722e8d1b56.var_e2208455af4477d = undefined;
    wait var_b3c66b3e0bfb666b;
  } else {
    wait game_object.var_961627722e8d1b56.var_da3a1cbbe694b617;
  }

  function_262face1068c6e5a(game_object);
}

function private function_8fff6dd4d18d3790(game_object, player) {
  level endon(#"game_ended");
  var_d0f995bbe1c0c967 = player getentitynumber();
  waittillframeend();

  if(!isDefined(game_object.var_d5bb0aa29b226daf)) {
    game_object.var_d5bb0aa29b226daf = [];
  }

  game_object.var_d5bb0aa29b226daf[var_d0f995bbe1c0c967] = player;
  wait game_object.var_98165c6cf625ec4d;
  game_object.var_d5bb0aa29b226daf[var_d0f995bbe1c0c967] = undefined;

  if(game_object.var_d5bb0aa29b226daf.size == 0) {
    game_object.var_d5bb0aa29b226daf = undefined;
  }
}

function private function_91415420e8b1b2b0(game_object, player) {
  if(function_db5c2dd66c8671a9(game_object, player)) {
    function_f787c47f64ec2ca8(game_object);
    function_f7bd246fadeae97e(game_object, player);
  }
}

function private function_93a99be6fc27258b(game_object, var_a06b7c8aebbbff2d) {
  if(isDefined(var_a06b7c8aebbbff2d.var_58eb1e6be0e7906e)) {
    var_1d1cdc486f89ee58 = var_a06b7c8aebbbff2d.var_58eb1e6be0e7906e["<dev string:x19f>"] < 1 ? (1, 0.4, 0.4) : (0.4, 0.4, 1);
    trace::draw_trace(var_a06b7c8aebbbff2d.var_58eb1e6be0e7906e, var_1d1cdc486f89ee58, undefined, 1);
    var_a06b7c8aebbbff2d.var_58eb1e6be0e7906e = undefined;
  }

  if(isDefined(var_a06b7c8aebbbff2d.var_4dd79aa8e8255289)) {
    var_1d1cdc486f89ee58 = var_a06b7c8aebbbff2d.var_4dd79aa8e8255289["<dev string:x19f>"] < 1 ? (0.4, 1, 0.4) : (1, 0.4, 0.4);
    trace::draw_trace(var_a06b7c8aebbbff2d.var_4dd79aa8e8255289, var_1d1cdc486f89ee58, undefined, 1);
    var_a06b7c8aebbbff2d.var_4dd79aa8e8255289 = undefined;
  }

  if(!isDefined(game_object.var_79297145632d962d)) {
    game_object.var_79297145632d962d = {};
  }

  if(!isDefined(game_object.var_79297145632d962d.strings)) {
    game_object.var_79297145632d962d.strings = [];
  }

  game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x1a8>") + "<dev string:x1ad>" + "<dev string:x1b0>";

  if(isDefined(game_object.var_961627722e8d1b56.time_seconds)) {
    if(!isDefined(game_object.var_79297145632d962d)) {
      game_object.var_79297145632d962d = {};
    }

    if(!isDefined(game_object.var_79297145632d962d.strings)) {
      game_object.var_79297145632d962d.strings = [];
    }

    game_object.var_79297145632d962d.strings[game_object.var_79297145632d962d.strings.size] = toupper("<dev string:x1bd>") + "<dev string:x1ad>" + game_object.var_961627722e8d1b56.var_da3a1cbbe694b617;
  }
}

# /