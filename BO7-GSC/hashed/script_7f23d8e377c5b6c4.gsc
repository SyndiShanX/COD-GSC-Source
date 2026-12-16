/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f23d8e377c5b6c4.gsc
**********************************************/

#using script_409e412fa44b6c91;
#using script_4f9ce8d249a99f4a;
#using script_7a62a760eea61a84;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;

#namespace namespace_7bae35317183c034;

function function_696273ac9d3bea25(tutorial, new_state, player) {
  namespace_47bdc2ae1bd4d592::function_df581661be9ca5c5(player);

  if(namespace_47bdc2ae1bd4d592::function_1c1639bf73457e80(player)) {
    namespace_47bdc2ae1bd4d592::function_5e3e773127f754db(player);
  }

  if(namespace_47bdc2ae1bd4d592::function_33427acbfd53222(player)) {
    namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  }

  if(namespace_47bdc2ae1bd4d592::function_ce08700870078f55(player)) {
    namespace_47bdc2ae1bd4d592::function_c58312077098c9c8(player);
  }

  tutorial.state = new_state;
}

function function_d1d2cf69e63f6596(tutorial) {
  return tutorial.state == 0;
}

function function_cbcead310c3cf8bd(tutorial) {
  return tutorial.state == 1;
}

function function_7bc1290560032d39(tutorial) {
  return tutorial.state == 3;
}

function function_abaed5b5b01f5e28(tutorial) {
  if(!level.var_9b65db225ac25b95) {
    return false;
  }

  return istrue(tutorial.var_a5fd41050e0ceb34);
}

function function_3c77ed00cac74efe(tutorial) {
  return tutorial.is_locked;
}

function function_faefa119842f585b(tutorial) {
  return tutorial.is_completed;
}

function function_655349246b97b3a1(tutorial) {
  return tutorial.var_96e5beb113f41311;
}

function function_399e310dabe4c2cc(tutorial) {
  return tutorial.id_string;
}

function function_87ff4a0d38e17094(tutorial) {
  return tutorial.tutorial_type;
}

function function_8b878dec24bedc0e(tutorial) {
  return tutorial.var_81173965ad64569;
}

function function_f1ec08cd8f74da12(player, tutorial) {
  if(!function_d1d2cf69e63f6596(tutorial)) {
    namespace_47bdc2ae1bd4d592::function_5c1689103ca32d82(player, tutorial);
    thread starttutorial(player, tutorial, 1, tutorial.var_b8abd6e1783d0f45, 0, 0);
  }
}

function function_78ed747911e430e7(interactable, tutorial) {
  level endon(#"game_ended");
  interactable endon(#"delete");
  interactable endon(#"hash_23f15c705d374165");

  while(true) {
    interactable waittill(#"trigger", player);
    interactable sethintinoperable(1);
    function_f1ec08cd8f74da12(player, tutorial);
    break;
  }
}

function function_bfd317f43b3fe8e3(interactable) {
  interactable notify(#"hash_23f15c705d374165");
}

function private function_f5f4ddfbfd8dee71(player) {
  if(level.var_5c715da980592563 && !isDefined(player.var_fc917fdf6c1ee07)) {
    var_fc917fdf6c1ee07 = spawn("script_model", namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43((-30411, -57290, 272), player.var_349ee6f8c30659f1));
    var_fc917fdf6c1ee07 makeusable();
    var_fc917fdf6c1ee07 setuserange(100);
    var_fc917fdf6c1ee07 setHintString(&"t10_training_course/leave_training_course");
    var_fc917fdf6c1ee07 setCursorHint("HINT_NOICON");
    player.var_fc917fdf6c1ee07 = var_fc917fdf6c1ee07;
    thread function_312ad34cc38979e4(var_fc917fdf6c1ee07, player);
  }
}

function function_312ad34cc38979e4(interactable, player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  interactable endon(#"delete");

  while(true) {
    interactable waittill(#"trigger", player);

    if(namespace_47bdc2ae1bd4d592::function_d39dfc7ac04716ef(player)) {
      namespace_47bdc2ae1bd4d592::function_816ecee4d7db0c68(player, namespace_47bdc2ae1bd4d592::function_d18dd74017e9db87(player.var_349ee6f8c30659f1), 1);
    }
  }
}

function private createboxtrigger(var_85df16c4c56e2ee9, origin, size, angles, var_cad029c2ab7a4f73 = undefined, var_42322f2afdbd8587 = undefined) {
  trigger = spawn("trigger_box", origin, 0, size * 0.5, size * 0.5);
  trigger.trigger_size = size;
  trigger.angles = angles;
  function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_cad029c2ab7a4f73, var_42322f2afdbd8587);
  return trigger;
}

function function_4c7f1d74ec378cc9(var_85df16c4c56e2ee9, origin, radius, var_cad029c2ab7a4f73 = undefined, var_42322f2afdbd8587 = undefined) {
  trigger = spawn("trigger_radius", origin, 0, radius, radius);
  trigger.radius = radius;
  function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_cad029c2ab7a4f73, var_42322f2afdbd8587);
  return trigger;
}

function private function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_79d0387098c2d96a, var_42322f2afdbd8587) {
  trigger.var_cad029c2ab7a4f73 = var_79d0387098c2d96a;
  trigger.var_42322f2afdbd8587 = var_42322f2afdbd8587;
  trigger.var_85df16c4c56e2ee9 = var_85df16c4c56e2ee9;
  trigger.debug_draw = 1;
  trigger.var_9fddedc4642cd31e = 0;
}

function function_a49fc858e731dcdb(tutorial, value) {
  trigger = tutorial.init_trigger;
  function_44278d13f2543f10(trigger, value);

  if(isDefined(trigger.chevrons)) {
    function_1ba47b7678db87c3(trigger.chevrons, value ? "contested" : "off");
  }

  if(isDefined(trigger.flag)) {
    if(value) {
      trigger.flag show();
      trigger.flag sethintinoperable(0);
      thread function_78ed747911e430e7(trigger.flag, tutorial);
      return;
    }

    function_bfd317f43b3fe8e3(trigger.flag);
    trigger.flag sethintinoperable(1);
    trigger.flag hide();
  }
}

function function_8becb86703380fc7(player, tutorial, var_bc057f2eb5601c58, var_3d8b9a40a0d8353b) {
  trigger = tutorial.init_trigger;

  if(isDefined(trigger.objective_marker)) {
    if(var_bc057f2eb5601c58) {
      objidpoolmanager::objective_playermask_addshowplayer(trigger.objective_marker.objidnum, player);
      objective_state(trigger.objective_marker.objidnum, var_3d8b9a40a0d8353b ? "current" : "invisible");
      return;
    }

    if(!var_3d8b9a40a0d8353b) {
      objidpoolmanager::function_47538e88c008b84b(trigger.objective_marker.objidnum);
      return;
    }

    objidpoolmanager::objective_playermask_addshowplayer(trigger.objective_marker.objidnum, player);
    objective_state(trigger.objective_marker.objidnum, "active");
  }
}

function private function_44278d13f2543f10(trigger, value) {
  if(!isDefined(trigger)) {
    return;
  }

  trigger.debug_draw = value;

  if(value) {
    trigger utility::trigger_on_proc();
    return;
  }

  trigger utility::trigger_off_proc();
}

function registertrigger(player, trigger) {
  if(!isDefined(player.registered_triggers)) {
    player.registered_triggers = [];
  }

  player.registered_triggers[player.registered_triggers.size] = trigger;
}

function deregistertrigger(player, var_b38cf8c992558287) {
  foreach(index, trigger in player.registered_triggers) {
    if(trigger == var_b38cf8c992558287) {
      trigger delete();
      trigger = undefined;
      player.registered_triggers[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(player.registered_triggers);
      }

      break;
    }
  }
}

function private function_cc9a85feed9c8e34(player, tutorial) {
  foreach(other_tutorial in player.tutorial_dictionary) {
    if(!function_3c77ed00cac74efe(other_tutorial)) {
      function_a49fc858e731dcdb(other_tutorial, 0);
      function_8becb86703380fc7(player, other_tutorial, 0, 0);
    }
  }
}

function function_89df6b3aced6d8cd(player) {
  var_826a597648a0c05a = undefined;

  if(player.var_bb4f4ac000751f63 != -1) {
    var_826a597648a0c05a = player.var_80e907d847fdb68c[player.var_bb4f4ac000751f63];
  }

  foreach(other_tutorial in player.tutorial_dictionary) {
    if(!function_3c77ed00cac74efe(other_tutorial)) {
      function_a49fc858e731dcdb(other_tutorial, 1);
      function_8becb86703380fc7(player, other_tutorial, var_826a597648a0c05a === other_tutorial, 1);
    }
  }
}

function function_5bda2610dad9e6e9(tutorial_name, var_349ee6f8c30659f1, origin, angles, size_min, size_max) {
  [origin, angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234(origin, angles, var_349ee6f8c30659f1);
  var_4ecf01568e38e4b2 = spawnStruct();
  var_4ecf01568e38e4b2.angles = angles;
  var_4ecf01568e38e4b2.origin = origin;
  var_4ecf01568e38e4b2.var_352f4000a0470b29 = size_min;
  var_4ecf01568e38e4b2.var_350c3200a020a4a7 = size_max;

  if(!isDefined(level.var_c03063b5f4fc2dde[var_349ee6f8c30659f1][tutorial_name])) {
    level.var_c03063b5f4fc2dde[var_349ee6f8c30659f1][tutorial_name] = [];
  }

  var_2bcce8e2d46a51f0 = level.var_c03063b5f4fc2dde[var_349ee6f8c30659f1][tutorial_name].size;
  level.var_c03063b5f4fc2dde[var_349ee6f8c30659f1][tutorial_name][var_2bcce8e2d46a51f0] = var_4ecf01568e38e4b2;
}

function function_bb59f9b0bdf2d248(player, tutorial, value) {
  tutorial_name = function_399e310dabe4c2cc(tutorial);

  if(!isDefined(level.var_c03063b5f4fc2dde[player.var_349ee6f8c30659f1][tutorial_name])) {
    return;
  }

  foreach(var_4ecf01568e38e4b2 in level.var_c03063b5f4fc2dde[player.var_349ee6f8c30659f1][tutorial_name]) {
    if(value) {
      if(!isDefined(var_4ecf01568e38e4b2.trigger)) {
        trigger = spawn("trigger_box", var_4ecf01568e38e4b2.origin, 0, var_4ecf01568e38e4b2.var_352f4000a0470b29, var_4ecf01568e38e4b2.var_350c3200a020a4a7);
        trigger.angles = var_4ecf01568e38e4b2.angles;
        trigger.disabled = 0;
        var_4ecf01568e38e4b2.trigger = trigger;
        outofbounds::function_ea64b5c2bd16e0f5(trigger);
      }

      continue;
    }

    if(isDefined(var_4ecf01568e38e4b2.trigger)) {
      outofbounds::function_73faa310ef29036a(var_4ecf01568e38e4b2.trigger);
      var_4ecf01568e38e4b2.trigger delete();
      var_4ecf01568e38e4b2.trigger = undefined;
    }
  }

  if(isDefined(tutorial.oob_chevrons) && tutorial.oob_chevrons.size > 0) {
    function_1ba47b7678db87c3(tutorial.oob_chevrons, value ? function_74fb2b19273b495a(player.team) : "off");
  }
}

function function_fb78e7c7ad8e2157(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_64685795ee0a632b");

  if(isbot(player)) {
    player endon(#"hash_27620d5c2e30b764");
  }

  while(true) {
    waitframe();

    if(!isDefined(player.registered_triggers)) {
      continue;
    }

    foreach(trigger in player.registered_triggers) {
      if(!isDefined(trigger) || trigger.trigger_off) {
        continue;
      }

      tutorial = trigger.var_85df16c4c56e2ee9;

      if(player istouching(trigger)) {
        if(!trigger.player_in_trigger) {
          if(isDefined(trigger.var_cad029c2ab7a4f73)) {
            if(trigger.var_9fddedc4642cd31e || function_d1d2cf69e63f6596(tutorial)) {
              player thread[[trigger.var_cad029c2ab7a4f73]](player, tutorial);
            }
          }
        }

        trigger.player_in_trigger = 1;
        continue;
      }

      if(trigger.player_in_trigger) {
        trigger.player_in_trigger = 0;

        if(isDefined(trigger.var_42322f2afdbd8587)) {
          if(trigger.var_9fddedc4642cd31e || function_d1d2cf69e63f6596(tutorial)) {
            player thread[[trigger.var_42322f2afdbd8587]](player, tutorial);
          }
        }
      }
    }
  }
}

function function_833acbbe64353915() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.players[0].registered_triggers)) {
      foreach(trigger in level.players[0].registered_triggers) {
        if(trigger.debug_draw) {
          if(getdvarint(@ "hash_c01ca8e4931f5a75", 0) == 1) {
            drawtrigger(trigger, (1, 0, 0), 0, 1, 0);
          }
        }
      }
    }

    waitframe();
  }
}

function function_893ed490f765fc47() {
  level endon(#"game_ended");

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_f9119320cacb3f8c", 0) == 0) {
      continue;
    }

    if(!isDefined(level.var_c03063b5f4fc2dde)) {
      continue;
    }

    foreach(var_2147e11a2bc2fc64 in level.var_c03063b5f4fc2dde) {
      foreach(trigger_array in var_2147e11a2bc2fc64) {
        foreach(triggerdata in trigger_array) {
          if(triggerdata.trigger) {
            drawtrigger(triggerdata.trigger, (1, 0, 0), 0, 1, 0);
          }
        }
      }
    }
  }
}

function private function_c2bdaa68bf39d803(chevron_type, var_fb035a7b0ad53750, var_20f63b64776fe00d, var_7e40d40f67122c1b = 1, var_73d12631951e4c7b = 0) {
  if(var_20f63b64776fe00d.size < 3) {
    assertmsg("<dev string:x24>");
    return [];
  }

  var_4e9a83426abf49ec = function_bfd4538e73b78d19(var_20f63b64776fe00d, 1);
  chevrons = [];

  for(i = 0; i < var_20f63b64776fe00d.size; i++) {
    if(!var_7e40d40f67122c1b && i == var_20f63b64776fe00d.size - 1) {
      break;
    }

    middle_vector = (var_4e9a83426abf49ec[i] + var_4e9a83426abf49ec[(i + 1) % var_4e9a83426abf49ec.size]) * 0.5;
    var_200af70048253636 = (0, vectortoangles(middle_vector)[1], 0);
    var_9dfd5783fe0e619b = !var_7e40d40f67122c1b && i == 0 ? 0 : 1;
    chevron_line = function_81f25287b76e02b2(chevron_type, var_fb035a7b0ad53750, var_20f63b64776fe00d[i], var_20f63b64776fe00d[(i + 1) % var_20f63b64776fe00d.size], vectortoangles(var_4e9a83426abf49ec[i]), var_200af70048253636, var_73d12631951e4c7b, var_9dfd5783fe0e619b);
    chevrons = arraycombine(chevrons, chevron_line);
  }

  if(getdvarint(@ "hash_116be81c99e1c527", 0) == 1) {
    thread function_5510c4ea1694380d(var_20f63b64776fe00d, var_4e9a83426abf49ec);
  }

  return chevrons;
}

function private function_a017d1ec37595fa(chevron_type, circle_origin, radius, step_size, var_ef43d1064d479fdd = 0) {
  var_d8eed65f30793a64 = plotcircle(circle_origin, radius, step_size);
  chevrons = [];

  for(i = 0; i < var_d8eed65f30793a64.size; i++) {
    direction = undefined;

    if(var_ef43d1064d479fdd) {
      direction = circle_origin - var_d8eed65f30793a64[i];
    } else {
      direction = var_d8eed65f30793a64[i] - circle_origin;
    }

    angles = vectortoangles(direction);
    chevron = spawnscriptable(chevron_type, var_d8eed65f30793a64[i], angles);
    chevron setscriptablepartstate("chevron_0", "contested");
    chevrons[chevrons.size] = chevron;
  }

  return chevrons;
}

function function_81f25287b76e02b2(chevron_type, var_fb035a7b0ad53750, start_origin, end_origin, angles, var_9d537a9ea9d659bf = undefined, var_d6477706cd8ee495 = 0, var_9dfd5783fe0e619b = 0) {
  if(!isDefined(var_9d537a9ea9d659bf)) {
    var_9d537a9ea9d659bf = angles;
  }

  if(var_fb035a7b0ad53750 <= 0) {
    return [];
  }

  direction = vectorNormalize(end_origin - start_origin);
  point_distance = distance(end_origin, start_origin);

  if(point_distance <= 0) {
    return [];
  }

  var_599cbf71370a2947 = int(ceil(point_distance / var_fb035a7b0ad53750));
  var_c413de20b2897373 = point_distance / var_599cbf71370a2947;
  chevrons = [];

  for(i = var_9dfd5783fe0e619b ? 1 : 0; i < var_599cbf71370a2947 + 1; i++) {
    x = start_origin[0] + var_c413de20b2897373 * i * direction[0];
    y = start_origin[1] + var_c413de20b2897373 * i * direction[1];
    z = start_origin[2];
    origin = getgroundposition((x, y, z), 5);
    origin = (origin[0], origin[1], origin[2] + var_d6477706cd8ee495);
    chevron = spawnscriptable(chevron_type, origin, i == var_599cbf71370a2947 ? var_9d537a9ea9d659bf : angles);
    chevron setscriptablepartstate("chevron_0", "idle");
    chevrons[chevrons.size] = chevron;
  }

  return chevrons;
}

function private function_871cc06a4aaadaf5(tutorial, var_fb035a7b0ad53750, var_d6eb117130db9dd4, angles = (0, 0, 0), var_7e40d40f67122c1b = 0) {
  if(var_d6eb117130db9dd4.size < 2) {
    assertmsg("<dev string:x5e>");
    return;
  }

  chevrons = undefined;

  if(var_d6eb117130db9dd4.size == 2) {
    chevrons = function_81f25287b76e02b2("cer_gamemode_chevron", var_fb035a7b0ad53750, var_d6eb117130db9dd4[0], var_d6eb117130db9dd4[1], angles);
  } else {
    chevrons = function_c2bdaa68bf39d803("cer_gamemode_chevron", var_fb035a7b0ad53750, var_d6eb117130db9dd4, var_7e40d40f67122c1b);
  }

  function_1ba47b7678db87c3(chevrons, "off");

  if(!isDefined(tutorial.oob_chevrons)) {
    tutorial.oob_chevrons = [];
  }

  tutorial.oob_chevrons = arraycombine(tutorial.oob_chevrons, chevrons);
}

function function_5c032763e371ab3d(chevron_array) {
  foreach(chevron in chevron_array) {
    chevron freescriptable();
  }

  chevron_array = [];
  return chevron_array;
}

function function_1ba47b7678db87c3(chevron_array, state) {
  if(!isDefined(chevron_array)) {
    return;
  }

  if(chevron_array.size > 0 && chevron_array[0] getscriptablepartstate("chevron_0") == state) {
    return;
  }

  foreach(chevron in chevron_array) {
    chevron setscriptablepartstate("chevron_0", state);
  }
}

function function_d7e4d4b8d06945ac(player_team) {
  return player_team == "axis" ? "axis" : "contested";
}

function function_74fb2b19273b495a(player_team) {
  return player_team == "axis" ? "allies" : "axis";
}

function function_bfd4538e73b78d19(vertices, var_5dbb6ff207c17611) {
  normals = [];
  centroid = (0, 0, 0);

  foreach(vertex in vertices) {
    centroid += vertex;
  }

  centroid /= vertices.size;

  for(i = 0; i < vertices.size; i++) {
    edgevector = vertices[(i + 1) % vertices.size] - vertices[i];
    normal = (edgevector[1] * -1, edgevector[0], 0);
    toedge = vertices[i] - centroid;

    if(var_5dbb6ff207c17611 && vectordot(toedge, normal) > 0) {
      normal *= -1;
    }

    normal = vectornormalize2(normal);
    normals[normals.size] = normal;
  }

  return normals;
}

function private plotcircle(center_origin, radius, step_size) {
  pi = 3.14159;
  centerx = center_origin[0];
  centery = center_origin[1];
  var_d8eed65f30793a64 = [];
  theta = 0;

  while(theta <= 2 * pi) {
    radians = theta * 180 / pi;
    x = round(centerx + radius * cos(radians));
    y = round(centery + radius * sin(radians));
    z = center_origin[2];
    origin = getgroundposition((x, y, z), 5);
    var_d8eed65f30793a64[var_d8eed65f30793a64.size] = origin;
    theta += step_size;
  }

  return var_d8eed65f30793a64;
}

function private function_5510c4ea1694380d(var_20f63b64776fe00d, normals) {
  while(true) {
    for(i = 0; i < var_20f63b64776fe00d.size; i++) {
      sphere(var_20f63b64776fe00d[i], 5, (0, 1, 0), 0, 1);
      print3d(var_20f63b64776fe00d[i], string(i), (1, 0, 0), 1, 1, 1, 1);

      if(i < var_20f63b64776fe00d.size - 1) {
        line(var_20f63b64776fe00d[i], var_20f63b64776fe00d[i + 1], (1, 0, 0), 1, 0, 1);
      }
    }

    if(var_20f63b64776fe00d.size > 1) {
      line(var_20f63b64776fe00d[var_20f63b64776fe00d.size - 1], var_20f63b64776fe00d[0], (1, 0, 0), 1, 0, 1);
    }

    for(i = 0; i < normals.size; i++) {
      normal = normals[i];
      utility::draw_arrow(var_20f63b64776fe00d[i], var_20f63b64776fe00d[i] + normal * 50, (0, 1, 0));
    }

    waitframe();
  }
}

function private waitforplayerspawned(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");

  do {
    level waittill(#"player_spawned", spawned_player);
  }
  while(player != spawned_player);
}

function private function_b26daaaa9debed6e(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  player notifyonplayercommand("exit_tutorial_preview", "+gostand");
  player waittill(#"exit_tutorial_preview");
  thread restarttutorial(player, tutorial, 0, 0, 0, undefined);
}

function private function_275e97f81427089d(tutorial, player) {
  return function_abaed5b5b01f5e28(tutorial) ? player.spectating_player : player;
}

function createtutorial(player, id_string, var_81173965ad64569, tutorial_type, var_96e5beb113f41311, onsetup, oncleanup, onfail, onexit, startlogic, var_3dcac807aca26fce, var_fe1e173811f47789, var_47f8fc3de4a91658, respawn_position, respawn_angles, var_b8abd6e1783d0f45, var_daae47f54aee1cc3, respawn_delay, init_trigger_position, var_fab1026204a06d1a, var_ea16235d963e5ec9, var_11b386f1f1fd262a, var_c7da30c496405c56 = 1, var_5953c9ce8530c19a = 110, start_trigger_radius = 100, var_d67fbb77e4f2e2b5 = 1.2, var_1c65c452d58ccf18 = undefined, var_6d772cdfad7bf8d5 = undefined) {
  [respawn_position, respawn_angles] = namespace_47bdc2ae1bd4d592::function_52ff81cfdbb3f234(respawn_position, respawn_angles, player.var_349ee6f8c30659f1);
  tutorial_struct = {
    #fail_state: -1, #is_completed: 0, #is_locked: 0, #var_11b386f1f1fd262a: var_11b386f1f1fd262a, #var_ea16235d963e5ec9: var_ea16235d963e5ec9, #var_fab1026204a06d1a: var_fab1026204a06d1a, #respawn_delay: respawn_delay, #respawn_angles: respawn_angles, #respawn_position: respawn_position, #var_daae47f54aee1cc3: var_daae47f54aee1cc3, #var_b8abd6e1783d0f45: var_b8abd6e1783d0f45, #startlogic: startlogic, #var_47f8fc3de4a91658: var_47f8fc3de4a91658, #var_fe1e173811f47789: var_fe1e173811f47789, #var_3dcac807aca26fce: var_3dcac807aca26fce, #onexit: onexit, #onfail: onfail, #oncleanup: oncleanup, #onsetup: onsetup, #oob_chevrons: [], #var_a5fd41050e0ceb34: 0, #var_98cec33d0b4e8c5: 0, #var_5a63045faffa8fee: 0, #state: 3, #var_96e5beb113f41311: var_96e5beb113f41311, #tutorial_type: tutorial_type, #var_81173965ad64569: var_81173965ad64569, #id_string: id_string
  };
  var_b3e7a6423912e4b7 = level.var_b3e7a6423912e4b7;
  tutorial_struct.order_number = -1;

  for(i = 0; i < var_b3e7a6423912e4b7.size; i++) {
    if(var_b3e7a6423912e4b7[i] == var_81173965ad64569) {
      tutorial_struct.order_number = i;
      break;
    }
  }

  assert(tutorial_struct.order_number != -1, id_string + "<dev string:x9e>");
  init_trigger_position = namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(init_trigger_position, player.var_349ee6f8c30659f1);
  init_trigger = function_4c7f1d74ec378cc9(tutorial_struct, init_trigger_position, start_trigger_radius, &namespace_47bdc2ae1bd4d592::function_3a0aec7f1e9988a3, &namespace_47bdc2ae1bd4d592::function_5c1689103ca32d82);
  init_trigger.var_9fddedc4642cd31e = 1;
  tutorial_struct.init_trigger = init_trigger;
  registertrigger(player, init_trigger);
  flag = spawn("script_model", init_trigger_position);

  if(var_c7da30c496405c56) {
    flag setModel(level.var_f958662d5ff599ae);
  }

  tutorial_struct.init_trigger.flag = flag;
  flag makeusable();
  flag setuserange(start_trigger_radius * var_d67fbb77e4f2e2b5);
  flag setHintString(&"t10_training_course/enter_station_hint");
  flag setCursorHint("HINT_NOICON");
  thread function_78ed747911e430e7(flag, tutorial_struct);
  marker = gameobjects::createobjidobject(init_trigger_position, "neutral", (0, 0, var_5953c9ce8530c19a), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(marker.objidnum, var_1c65c452d58ccf18 ?? function_de3c47a67959c59e(tutorial_struct.order_number));
  objidpoolmanager::update_objective_setbackground(marker.objidnum, namespace_47bdc2ae1bd4d592::function_fb000aeabac687eb());
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::function_586b631e7bbb592a(marker.objidnum, 1);
  objective_setlabel(marker.objidnum, var_6d772cdfad7bf8d5 ?? namespace_47bdc2ae1bd4d592::function_e2157f3642beec77(tutorial_struct.order_number));
  objidpoolmanager::function_47538e88c008b84b(marker.objidnum);
  tutorial_struct.init_trigger.objective_marker = marker;
  player.tutorial_dictionary[id_string] = tutorial_struct;
  function_bb59f9b0bdf2d248(player, tutorial_struct, 0);
  return tutorial_struct;
}

function deletetutorial(player, tutorial, var_2b29f25367725267) {
  if(!function_7bc1290560032d39(tutorial)) {
    exittutorial(player, tutorial, 0, undefined, 0, var_2b29f25367725267);
  }

  objidpoolmanager::returnobjectiveid(tutorial.init_trigger.objective_marker.objidnum);
  tutorial.init_trigger.objective_marker = undefined;
  function_bfd317f43b3fe8e3(tutorial.init_trigger.flag);
  tutorial.init_trigger.flag delete();
  tutorial.init_trigger delete();

  if(isDefined(tutorial.oob_chevrons)) {
    function_5c032763e371ab3d(tutorial.oob_chevrons);
  }

  tutorial = {};
}

function private function_de3c47a67959c59e(var_689f2422a0e3a729) {
  icon_name = "sat_ui_icon_waypoint_training_station_";

  if(var_689f2422a0e3a729 < 0 || var_689f2422a0e3a729 > 7) {
    iprintlnbold("Icon { " + icon_name + var_689f2422a0e3a729 + 1 + " } does not exist. We would need to create one.");
    return (icon_name + "1");
  }

  return icon_name + var_689f2422a0e3a729 + 1;
}

function starttutorial(player, var_ffcd3e04c8dd5add, var_67d56ce428f7a6f9, var_21904a198ae4f24e = 0, var_2b4b07109454f1e4 = 0, was_failed = 0, var_1511c5590534bc27 = undefined) {
  assert(isDefined(var_ffcd3e04c8dd5add), "<dev string:xc8>");
  player endon(#"disconnect");
  player notify(#"hash_ab82ae52a4052a44");
  player endon(#"hash_ab82ae52a4052a44");

  if(function_abaed5b5b01f5e28(player.current_tutorial)) {
    namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) notify(#"hash_ab82ae52a4052a44");
  }

  thread function_ee1d3936eb6e1e03(player, var_ffcd3e04c8dd5add);

  if(var_21904a198ae4f24e) {
    player allowmovement(0);
    namespace_47bdc2ae1bd4d592::function_3f46a4fd28a17454(player, var_ffcd3e04c8dd5add);
    namespace_47bdc2ae1bd4d592::function_48b7033aa12c2f72(function_abaed5b5b01f5e28(player.current_tutorial) ? namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) : player, var_ffcd3e04c8dd5add.var_fab1026204a06d1a);
    wait var_ffcd3e04c8dd5add.var_fab1026204a06d1a;
    player setvelocity((0, 0, 0));
  }

  var_73d6e8949482c08c = function_abaed5b5b01f5e28(var_ffcd3e04c8dd5add);

  if(isDefined(player.current_tutorial)) {
    profilestart();
    function_bb59f9b0bdf2d248(player, player.current_tutorial, 0);
    [[player.current_tutorial.oncleanup]](function_abaed5b5b01f5e28(player.current_tutorial) ? namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) : player, player.current_tutorial);
    profilestop();

    if(level.var_9b65db225ac25b95 && function_abaed5b5b01f5e28(player.current_tutorial)) {
      var_afa8c753a75cb3c3 = !var_2b4b07109454f1e4;
      function_1df2d986a2f9e167(namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player), player.current_tutorial, var_afa8c753a75cb3c3, 0, player);

      if(var_afa8c753a75cb3c3) {
        waitforplayerspawned(player);
      }
    }

    iprintln("<dev string:xf0>" + function_399e310dabe4c2cc(var_ffcd3e04c8dd5add));
  }

  iprintln("<dev string:xfa>" + function_399e310dabe4c2cc(var_ffcd3e04c8dd5add));

  namespace_512cbd6ffc19387::function_c06c98d7da9ead59(player);
  player setclientomnvar("training_course_current_station_unique_id", function_8b878dec24bedc0e(var_ffcd3e04c8dd5add));
  player setclientomnvar("training_course_current_station_type", function_87ff4a0d38e17094(var_ffcd3e04c8dd5add));
  player setclientomnvar("is_in_training_course_tutorial_station", 1);
  player setclientomnvar("current_tutorial_has_preview", level.var_9b65db225ac25b95 && isDefined(var_ffcd3e04c8dd5add.var_fe1e173811f47789));
  player setclientomnvar("training_course_station_supports_instructions", function_655349246b97b3a1(var_ffcd3e04c8dd5add));
  function_cc9a85feed9c8e34(player, var_ffcd3e04c8dd5add);
  player hud_message::function_c7ef9b0007b5092d();
  player hud_message::clearsplashqueue();

  if(namespace_47bdc2ae1bd4d592::function_33427acbfd53222(player)) {
    namespace_47bdc2ae1bd4d592::function_55099ffa73b4eff1(player);
  }

  if(isDefined(player.var_fc917fdf6c1ee07)) {
    player.var_fc917fdf6c1ee07 hide();
  }

  if(level.var_9b65db225ac25b95 && var_2b4b07109454f1e4) {
    preview_bot = namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player);
    function_d7da7bef32a55e59(player, preview_bot, var_ffcd3e04c8dd5add);
    player = preview_bot;
  }

  weapons = player getweaponslistprimaries();

  foreach(weapon in weapons) {
    if(weapon.basename != "none") {
      player setweaponammoclip(weapon, weaponclipsize(weapon));
    }
  }

  player.health = player.maxhealth;
  player freezecontrols(1);

  if(isDefined(var_1511c5590534bc27)) {
    [[var_1511c5590534bc27]](player, var_ffcd3e04c8dd5add);
  }

  if(isDefined(var_ffcd3e04c8dd5add.var_e7e7977f1d016e4c)) {
    wait var_ffcd3e04c8dd5add.var_e7e7977f1d016e4c;
  }

  [[var_ffcd3e04c8dd5add.onsetup]](player, var_ffcd3e04c8dd5add);

  if(var_21904a198ae4f24e) {
    wait var_ffcd3e04c8dd5add.var_11b386f1f1fd262a;
    player setOrigin(var_ffcd3e04c8dd5add.respawn_position);
    player setplayerangles(var_ffcd3e04c8dd5add.respawn_angles);
    outofbounds::enableoobimmunity(player);

    if(!var_ffcd3e04c8dd5add.var_98cec33d0b4e8c5) {
      player setstance("stand", 1, 1);
    }
  }

  function_bb59f9b0bdf2d248(player, var_ffcd3e04c8dd5add, 1);

  if(level.var_9b65db225ac25b95 && var_2b4b07109454f1e4) {
    function_275e97f81427089d(var_ffcd3e04c8dd5add, player) player::updatesessionstate("spectator");
  }

  if(var_21904a198ae4f24e) {
    namespace_47bdc2ae1bd4d592::function_471eaf1a49ed9cc9(player, var_ffcd3e04c8dd5add.var_ea16235d963e5ec9);
    wait var_ffcd3e04c8dd5add.var_ea16235d963e5ec9;
  }

  outofbounds::function_9aa3ce7806e04201(player);
  player.current_tutorial = var_ffcd3e04c8dd5add;
  var_773e146ef834850 = !function_faefa119842f585b(var_ffcd3e04c8dd5add) && isDefined(var_ffcd3e04c8dd5add.var_47eb83743fd1597) && !was_failed && !var_2b4b07109454f1e4 && !var_73d6e8949482c08c;

  if(var_773e146ef834850) {
    thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, var_ffcd3e04c8dd5add.var_47eb83743fd1597, 1);
  }

  if(var_67d56ce428f7a6f9 && function_655349246b97b3a1(var_ffcd3e04c8dd5add)) {
    var_c387f9f8e6ada71d = function_275e97f81427089d(var_ffcd3e04c8dd5add, player);
    namespace_47bdc2ae1bd4d592::function_dfb331efe033ac6c(var_c387f9f8e6ada71d, var_ffcd3e04c8dd5add, 1, !var_773e146ef834850);
    var_ffcd3e04c8dd5add waittill(#"triptychs_training_course_station_start");
    namespace_47bdc2ae1bd4d592::function_dfb331efe033ac6c(var_c387f9f8e6ada71d, var_ffcd3e04c8dd5add, 0, 0);
  }

  namespace_47bdc2ae1bd4d592::function_649644d8af5d56f(player, var_ffcd3e04c8dd5add);
  player freezecontrols(0);

  if(!var_ffcd3e04c8dd5add.var_5a63045faffa8fee) {
    player allowmovement(1);
  }

  function_696273ac9d3bea25(var_ffcd3e04c8dd5add, 0, player);

  if(isDefined(var_ffcd3e04c8dd5add.startlogic)) {
    thread[[var_ffcd3e04c8dd5add.startlogic]](player, var_ffcd3e04c8dd5add);
  }

  if(!var_ffcd3e04c8dd5add.var_a5fd41050e0ceb34 && !was_failed) {
    player namespace_47bdc2ae1bd4d592::function_ae1b81443a485a25();
    player namespace_47bdc2ae1bd4d592::function_21095a8908de4687();
  }

  if(level.var_9b65db225ac25b95 && var_2b4b07109454f1e4) {
    function_a2935575b5b51ed6(player, var_ffcd3e04c8dd5add);

    if(level.var_37f10e1572a7803b) {
      thread function_b26daaaa9debed6e(player.spectating_player, var_ffcd3e04c8dd5add);
    }
  }

  if(was_failed && !isbot(player) && namespace_47bdc2ae1bd4d592::function_32d334aad6bf0ad3(var_ffcd3e04c8dd5add)) {
    thread namespace_47bdc2ae1bd4d592::function_aca5b13d0a9a8b5e(player, var_ffcd3e04c8dd5add);
  }

  if(isbot(player)) {
    thread function_fb78e7c7ad8e2157(player);
  }

  var_ffcd3e04c8dd5add notify(#"tutorial_started");
  player playlocalsound("uin_t10_training_course_tutorial_start");
}

function private function_ee1d3936eb6e1e03(player, tutorial) {
  player endon(#"hash_ab82ae52a4052a44");
  tutorial endon(#"tutorial_started");
  player endon(#"disconnect");

  if(player::isreallyalive(player)) {
    player waittill(#"death");
  }

  while(!function_d1d2cf69e63f6596(tutorial)) {
    if(namespace_47bdc2ae1bd4d592::function_faa438d8de9a4dc9(player)) {
      break;
    }

    waitframe();
  }

  thread exittutorial(player, tutorial, 1);
}

function restarttutorial(player, tutorial, var_2b4b07109454f1e4, var_67d56ce428f7a6f9, was_failed, var_1511c5590534bc27 = undefined) {
  iprintln("<dev string:x104>" + function_399e310dabe4c2cc(tutorial));

  player notify(#"restart_tutorial");
  player endon(#"restart_tutorial");
  player endon(#"disconnect");

  if(outofbounds::isoob(player)) {
    outofbounds::clearoob(player);
    outofbounds::enableoobimmunity(player);
  }

  function_696273ac9d3bea25(tutorial, 4, player);
  thread starttutorial(player, tutorial, var_67d56ce428f7a6f9, tutorial.var_daae47f54aee1cc3, var_2b4b07109454f1e4, was_failed, var_1511c5590534bc27);
}

function failtutorial(player, tutorial, var_e1f0ee5f702d4e4f, var_b0168b4849ac579b) {
  player notify(#"hash_c8dfea4f60158470");
  player endon(#"hash_c8dfea4f60158470");
  player endon(#"disconnect");

  iprintln("<dev string:x110>" + function_399e310dabe4c2cc(tutorial));

  tutorial notify(#"hash_58ea76570d312445");
  function_696273ac9d3bea25(tutorial, 1, player);

  if(true) {
    namespace_47bdc2ae1bd4d592::function_3f46a4fd28a17454(player, tutorial);
  }

  if(isDefined(tutorial.onfail)) {
    thread[[tutorial.onfail]](player, tutorial);
  }

  player.failed_attempts++;

  if(isDefined(tutorial.var_8c2623b27b71c6bd)) {
    thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, tutorial.var_8c2623b27b71c6bd, 1, 1);
  }

  if(var_e1f0ee5f702d4e4f && !namespace_47bdc2ae1bd4d592::function_32d334aad6bf0ad3(tutorial)) {
    namespace_47bdc2ae1bd4d592::function_6c0ff087784b7b0(tutorial, var_b0168b4849ac579b ? &"t10_training_course/failhint_elimination_multiple_enemies" : &"t10_training_course/failhint_elimination_single_enemy");
  }

  player playlocalsound("uin_t10_training_course_tutorial_fail");
}

function exittutorial(player, tutorial, var_f25dbfde3734d7e6, var_1511c5590534bc27 = undefined, was_completed = 0, var_2b29f25367725267 = 0) {
  player endon(#"disconnect");
  player notify(#"hash_ab82ae52a4052a44");
  player endon(#"hash_ab82ae52a4052a44");

  if(function_abaed5b5b01f5e28(tutorial)) {
    namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) notify(#"hash_ab82ae52a4052a44");
  }

  player setclientomnvar("is_in_training_course_tutorial_station", 0);
  player setclientomnvar("training_course_is_in_preview", 0);
  player setclientomnvar("current_tutorial_has_preview", 0);
  player setclientomnvar("training_course_station_supports_instructions", 0);
  function_696273ac9d3bea25(tutorial, 3, player);

  if(var_f25dbfde3734d7e6) {
    namespace_47bdc2ae1bd4d592::function_3f46a4fd28a17454(player);
    player freezecontrols(1);
    namespace_47bdc2ae1bd4d592::function_48b7033aa12c2f72(function_abaed5b5b01f5e28(tutorial) ? namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) : player, tutorial.var_fab1026204a06d1a);
    wait tutorial.var_fab1026204a06d1a;
  }

  if(namespace_47bdc2ae1bd4d592::function_faa438d8de9a4dc9(player)) {
    namespace_47bdc2ae1bd4d592::function_dfb331efe033ac6c(player, tutorial, 0, 0);
  }

  iprintln("<dev string:x119>" + function_399e310dabe4c2cc(tutorial));

  profilestart();
  [[tutorial.oncleanup]](function_abaed5b5b01f5e28(tutorial) ? namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) : player, tutorial);
  profilestop();

  if(level.var_9b65db225ac25b95 && function_abaed5b5b01f5e28(tutorial)) {
    function_1df2d986a2f9e167(namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player), tutorial, !var_2b29f25367725267, var_2b29f25367725267, player);

    if(!var_2b29f25367725267) {
      waitforplayerspawned(player);
    }
  }

  if(isDefined(tutorial.onexit)) {
    [[tutorial.onexit]](function_abaed5b5b01f5e28(tutorial) ? namespace_47bdc2ae1bd4d592::function_729244fb63340d85(player) : player, tutorial);
  }

  if(isDefined(var_1511c5590534bc27)) {
    [[var_1511c5590534bc27]](player, tutorial);
  }

  function_89df6b3aced6d8cd(player);
  function_bb59f9b0bdf2d248(player, tutorial, 0);
  namespace_512cbd6ffc19387::function_a028ec2a35d56827(player.var_349ee6f8c30659f1);
  namespace_47bdc2ae1bd4d592::function_6c0ff087784b7b0(tutorial, undefined);

  if(isDefined(player.var_fc917fdf6c1ee07)) {
    player.var_fc917fdf6c1ee07 show();
  }

  if(var_f25dbfde3734d7e6) {
    namespace_512cbd6ffc19387::function_c06c98d7da9ead59(player);
  } else if(!var_2b29f25367725267) {
    var_f9c5d2ee69430bbb = 202500;
    thread namespace_512cbd6ffc19387::function_627eacd3e7dbf412(player, var_f9c5d2ee69430bbb);
  }

  if(var_f25dbfde3734d7e6) {
    player setOrigin(tutorial.respawn_position);
    player setplayerangles(tutorial.respawn_angles);
    player setstance("stand", 1, 1);
    namespace_47bdc2ae1bd4d592::function_471eaf1a49ed9cc9(player, tutorial.var_ea16235d963e5ec9);
    wait tutorial.var_ea16235d963e5ec9;
  }

  namespace_47bdc2ae1bd4d592::function_649644d8af5d56f(player);
  player freezecontrols(0);
  player allowmovement(1);
  outofbounds::function_9aa3ce7806e04201(player);
  player namespace_47bdc2ae1bd4d592::function_ae1b81443a485a25(was_completed, 0);

  if(player.current_tutorial === tutorial) {
    player.current_tutorial = undefined;
  }

  if(player.training_course_completed) {
    namespace_47bdc2ae1bd4d592::function_ac53a17fd5b74658(player, &"sat_training_course/leave_training_course_hint");
  }
}

function completetutorial(player, tutorial, var_cb54f480ed623755 = 1) {
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  player notify(#"hash_d3f1b41675e0b611");
  player endon(#"hash_d3f1b41675e0b611");

  iprintln("<dev string:x122>" + function_399e310dabe4c2cc(tutorial));

  tutorial notify(#"tutorial_completed");
  function_696273ac9d3bea25(tutorial, 2, player);

  if(function_abaed5b5b01f5e28(tutorial)) {
    wait 1;
    thread restarttutorial(function_275e97f81427089d(tutorial, player), tutorial, 0, 1, 0, undefined);
    return;
  }

  if(!function_faefa119842f585b(tutorial) && isDefined(tutorial.var_366e9014d86d580a)) {
    thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, tutorial.var_366e9014d86d580a, 1, 1.5);
  } else if(isDefined(tutorial.var_6caae9f87149260b)) {
    thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, tutorial.var_6caae9f87149260b, 1, 1.5);
  }

  tutorial.is_completed = 1;
  player setclientomnvar("training_course_tutorial_completed", function_8b878dec24bedc0e(tutorial));

  if(var_cb54f480ed623755) {
    player hud_message::function_ccbbac80e736b9f9("training_tutorial_completed", undefined, undefined, undefined, undefined, level.gametypebundle.var_e662dd7f27d462eb);
  }

  var_3ef8077d0bfd5d0f = 0;
  var_d4ac22c68ea6d8c9 = 0;

  foreach(other_tutorial in player.tutorial_dictionary) {
    if(function_faefa119842f585b(other_tutorial)) {
      var_3ef8077d0bfd5d0f++;
    }
  }

  if(var_3ef8077d0bfd5d0f == player.tutorial_dictionary.size) {
    level callback::callback(#"hash_6c71d319dc089c27", {
      #player: player, #event: #"hash_338b25337d7e0281"});
    var_d4ac22c68ea6d8c9 = 1;
  }

  player.training_course_completed = var_d4ac22c68ea6d8c9;

  if(level.var_37f10e1572a7803b) {
    emote_tutorial = player.tutorial_dictionary["emote"];

    if(function_3c77ed00cac74efe(emote_tutorial) && !function_faefa119842f585b(emote_tutorial)) {
      if(var_3ef8077d0bfd5d0f == player.tutorial_dictionary.size - 1) {
        function_bfa865dfd7b9bfd6(player, emote_tutorial, 0);
        var_ffaef07594f78793["emote"] = emote_tutorial;
        thread namespace_47bdc2ae1bd4d592::function_dc85cd6a6bf80d4b(player, "bonus_tutorial_unlocked", 2);
        thread namespace_47bdc2ae1bd4d592::function_e6c0ed093a236b20(player, 0, var_ffaef07594f78793);
        thread namespace_47bdc2ae1bd4d592::function_e6c0ed093a236b20(player, 0, var_ffaef07594f78793);
      }
    }
  }

  if(player.var_bb4f4ac000751f63 == tutorial.order_number && !var_d4ac22c68ea6d8c9) {
    for(i = player.var_bb4f4ac000751f63 + 1; i < player.var_80e907d847fdb68c.size; i++) {
      if(!function_faefa119842f585b(player.var_80e907d847fdb68c[i])) {
        player.var_bb4f4ac000751f63 = player.var_80e907d847fdb68c[i].order_number;
        break;
      }
    }
  } else if(var_d4ac22c68ea6d8c9) {
    player.var_bb4f4ac000751f63 = -1;
  }

  if(var_d4ac22c68ea6d8c9 && !player.var_a4cdfc8e7d3898f2) {
    var_d2eca20e13d16605 = 2;
    var_4d33106f86ce53c1 = ["dx_mp_mptc_mptcallstationcmpln1_smta", "dx_mp_mptc_mptcallstationcmpln2_smta"];
    thread namespace_47bdc2ae1bd4d592::function_e79357e1bec9adad(player.npc_agent, var_4d33106f86ce53c1, 1, var_d2eca20e13d16605, 0.4);
    thread namespace_47bdc2ae1bd4d592::function_dc85cd6a6bf80d4b(player, "training_course_completed", var_d2eca20e13d16605);
    player.var_a4cdfc8e7d3898f2 = 1;
  }

  if(level.var_5c715da980592563 && !isDefined(player.var_fc917fdf6c1ee07) && var_d4ac22c68ea6d8c9) {
    thread namespace_47bdc2ae1bd4d592::function_5b3639edf841fc69(player, player.npc_agent, namespace_47bdc2ae1bd4d592::function_acd7b230b1df93c1(player.var_349ee6f8c30659f1));
    function_f5f4ddfbfd8dee71(player);
  }

  thread exittutorial(player, tutorial, 0, undefined, 1);
}

function private function_d7da7bef32a55e59(player, bot, tutorial) {
  tutorial.var_a5fd41050e0ceb34 = 1;
  bot playershow();

  if(getdvarint(@ "hash_27519d16bffbc440", 0) == 1) {
    player freezecontrols(0);
    player allowmovement(1);
    player setclientomnvar("ui_hide_hud", 1);

    if(!player isnoclip()) {
      player noclip();
    }

    player notify(#"hash_64685795ee0a632b");
  } else {
    spectatetargetentnum = bot getentitynumber();
    player.forcespectatorclient = spectatetargetentnum;
    player notify(#"hash_64685795ee0a632b");
  }

  bot.spectating_player = player;
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("disable_movement", 1);
  bot botsetflag("dont_path_to_enemy", 1);
  bot botsetflag("disable_random_goal", 1);
  bot botsetflag("no_enemy_search", 1);
  bot botsetflag("disable_automatic_sprint", 1);
  player setclientomnvar("training_course_is_in_preview", 1);

  if(isDefined(tutorial.var_3dcac807aca26fce)) {
    profilestart();
    [[tutorial.var_3dcac807aca26fce]](bot, tutorial);
    profilestop();
  }

  player thread function_193ffe26151ddf4c(tutorial);
}

function private function_1df2d986a2f9e167(bot, tutorial, var_afa8c753a75cb3c3, var_2b29f25367725267 = 0, player) {
  bot notify(#"hash_27620d5c2e30b764");
  tutorial.var_a5fd41050e0ceb34 = 0;

  if(isDefined(tutorial.var_47f8fc3de4a91658)) {
    profilestart();
    [[tutorial.var_47f8fc3de4a91658]](bot, tutorial);
    profilestop();
  }

  spectating_player = bot.spectating_player;

  if(!var_2b29f25367725267) {
    bot botsetstance("stand");

    while((namespace_47bdc2ae1bd4d592::function_ea0c6158d187ce84(bot) || bot getstance() != "stand") && isalive(bot)) {
      waitframe();
    }

    namespace_47bdc2ae1bd4d592::function_f84dc38c3e66bb65(bot);
    bot setOrigin(namespace_47bdc2ae1bd4d592::function_d58310d0f1d16d43(level.var_f04c44c2cc365ae6, bot.var_349ee6f8c30659f1));
    bot.spectating_player = undefined;
    bot playerhide();
  }

  if(var_afa8c753a75cb3c3 && isDefined(spectating_player)) {
    spectating_player playerlogic::removefromalivecount(0);
    thread namespace_47bdc2ae1bd4d592::function_9222038b45795d0b(spectating_player);
    thread[[level.var_bf9f86692b45ce4]](spectating_player, tutorial);
    thread function_fb78e7c7ad8e2157(spectating_player);
  }
}

function private function_a2935575b5b51ed6(bot, tutorial) {
  if(isDefined(tutorial.var_fe1e173811f47789)) {
    thread[[tutorial.var_fe1e173811f47789]](bot, tutorial);
  }
}

function private function_193ffe26151ddf4c(tutorial) {
  self notify(#"hash_d0b339289f8eb85");
  self endon(#"hash_d0b339289f8eb85");
  player = self;
  player endon(#"hash_ab82ae52a4052a44");
  player endon(#"disconnect");
  wait 75;
  thread restarttutorial(player, tutorial, 0, 1, 0, undefined);
}

function function_bfa865dfd7b9bfd6(player, tutorial, value) {
  tutorial.is_locked = value;
  function_a49fc858e731dcdb(tutorial, !value);
  function_8becb86703380fc7(player, tutorial, !value, !value);
}