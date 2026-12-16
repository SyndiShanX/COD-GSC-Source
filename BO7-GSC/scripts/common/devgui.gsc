/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\devgui.gsc
**************************************/

#using scripts\common\trace;
#using scripts\common\utility;

#namespace devgui;

function init_devgui() {
  if(getdvarint(@ "hash_e72a3c27068d3dcb", 1) != 1) {
    level.devguidisabled = 1;
    return;
  }

  if(!isDefined(level.devgui_cmd_funcs)) {
    level.devgui_cmd_funcs = [];
  }

  if(!isDefined(level.var_279e8c0ef2494a66)) {
    level.var_279e8c0ef2494a66 = [];
  }

  if(!isDefined(level.devgui_threads)) {
    level.devgui_threads = [];
  }

  level notify(#"monitor_devgui_start");
  level thread monitor_devgui();
  setdevdvarifuninitialized(@ "hash_81d89e4abec64203", 0);
}

function is_enabled() {
  return !level.devguidisabled;
}

function add_debug_command_process() {
  if(!is_enabled()) {
    return;
  }

  if(level.var_3faf24edbc51cefd) {
    return;
  }

  if(level.add_debug_command_process.size == 0) {
    return;
  }

  level.var_3faf24edbc51cefd = 1;

  if(!utility::issp() && !level.var_83627dbb3a5731b5) {
    level utility::flag_wait("onStartGameTypeFinished");
  }

  if(getdvarint(@ "hash_a16da1867b1c0848", 0) == 1) {
    while(!isDefined(level.players.size) || level.players.size < getdvarint(@ "hash_6ad5a8e0d95c5aa4", 1)) {
      waitframe();
    }
  } else {
    while(!isDefined(level.player)) {
      waitframe();
    }
  }

  for(i = 0; i < level.add_debug_command_process.size; i++) {
    cmd = level.add_debug_command_process[i];
    cmd += "\n";

    while(!adddebugcommand(cmd)) {
      waitframe();
    }

    if(getdvarint(@ "hash_a16da1867b1c0848", 0) == 1 && utility::issharedfuncdefined(#"devgui", #"hash_4977958f159a16fc", 0) && utility::callsharedfunc(#"game", #"isdedicatedserver")) {
      foreach(player in level.players) {
        if(isDefined(player)) {
          while(!utility::callsharedfunc(#"devgui", #"hash_4977958f159a16fc", player, cmd)) {
            wait 1;

            if(!isDefined(player)) {
              break;
            }
          }
        }
      }

      if(i % 10 == 0) {
        waitframe();
      }
    }
  }

  level.var_3faf24edbc51cefd = undefined;
  level.add_debug_command_process = undefined;
}

function add_debug_command(cmd) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(level.add_debug_command_process)) {
    level.add_debug_command_process = [];
  }

  level.add_debug_command_process[level.add_debug_command_process.size] = cmd;
  thread add_debug_command_process();
}

function add_devgui_command(path, cmd, index) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(index)) {
    assert(isDefined(level.var_900614a0226892b7));
    index = level.var_900614a0226892b7.index;
    level.var_900614a0226892b7.index++;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  thread add_debug_command("devgui_cmd \"" + path + ":" + index + "\" \"" + cmd + "\" all\n");
}

function function_502a7d5e4d9dfa5b(path, name, func, toggle, index) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(index)) {
    assert(isDefined(level.var_900614a0226892b7));
    index = level.var_900614a0226892b7.index;
    level.var_900614a0226892b7.index++;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  name = utility::string_replace(name, "<dev string:x24>", "<dev string:x26>", 100);
  thread add_debug_command("<dev string:x28>" + path + "<dev string:x35>" + index + "<dev string:x37>" + "<dev string:x41>" + "<dev string:x24>" + name + "<dev string:x50>");
  level.devgui_cmd_funcs[name] = create_cmd(func, toggle);
}

function function_581b7f2e243b8ae4(path, dvar, index) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(index)) {
    assert(isDefined(level.var_900614a0226892b7));
    index = level.var_900614a0226892b7.index;
    level.var_900614a0226892b7.index++;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  if(isxhashdvar(dvar)) {
    dvar = getxhashsourcename(dvar);
  }

  thread add_debug_command("<dev string:x53>" + path + "<dev string:x35>" + index + "<dev string:x61>" + dvar + "<dev string:x64>");
}

function function_eaac4ba4b3caf621(path, dvar_xhash, index) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(index)) {
    assert(isDefined(level.var_900614a0226892b7));
    index = level.var_900614a0226892b7.index;
    level.var_900614a0226892b7.index++;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  setdevdvarifuninitialized(dvar_xhash, 0);
  thread add_debug_command("<dev string:x28>" + path + "<dev string:x35>" + index + "<dev string:x66>" + getxhashsourcename(dvar_xhash) + "<dev string:x72>");
}

function function_cd4e263c1f3018ae(path, var_e11b81b22afc5869, func, toggle, index) {
  if(!is_enabled()) {
    return;
  }

  var_e11b81b22afc5869 = utility::string_replace(var_e11b81b22afc5869, "<dev string:x24>", "<dev string:x26>", 100);
  params = strtok(var_e11b81b22afc5869, "<dev string:x79>");
  name = params[0];
  params[0] = undefined;

  if(isint(0)) {
    function_cdc669dbc8ea2101(params);
  }

  if(!isDefined(index)) {
    assert(isDefined(level.var_900614a0226892b7));
    index = level.var_900614a0226892b7.index;
    level.var_900614a0226892b7.index++;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  thread add_debug_command("<dev string:x28>" + path + "<dev string:x35>" + index + "<dev string:x37>" + "<dev string:x41>" + "<dev string:x24>" + var_e11b81b22afc5869 + "<dev string:x50>");
  level.var_279e8c0ef2494a66[name] = create_cmd(func, toggle);
}

function function_9082edeb5db93280(base_path) {
  if(!is_enabled()) {
    return;
  }

  assert(!isDefined(level.var_900614a0226892b7), "<dev string:x7b>");

  if(isDefined(level.var_900614a0226892b7)) {
    assertmsg("<dev string:xb2>" + level.var_900614a0226892b7.base_path);
  }

  level.var_900614a0226892b7 = spawnStruct();
  level.var_900614a0226892b7.index = 0;
  level.var_900614a0226892b7.base_path = base_path;
}

function function_77df7fe7dd273e10() {
  if(!is_enabled()) {
    return;
  }

  assert(isDefined(level.var_900614a0226892b7));
  level.var_900614a0226892b7 = undefined;
}

function function_97024c0a6d1256a6() {
  if(!is_enabled()) {
    return;
  }

  player = level.players[0];
  player_forward = anglesToForward(player getplayerangles());
  result = trace::ray_trace(player getEye(), player getEye() + player_forward * 10000);

  if(isDefined(result["<dev string:xd8>"]) && result["<dev string:xe1>"] < 1) {
    new_pos = utility::drop_to_ground(result["<dev string:xd8>"] + -1 * player_forward * 32, 24, -300) + (0, 0, 16);
    return new_pos;
  }

  return;
}

function function_847216deb449a506(params) {
  if(!is_enabled()) {
    return;
  }

  model = params[0];
  spawn_location = function_97024c0a6d1256a6();
  spawn_z_offset = getdvarfloat(@ "hash_2ae4e76b04454913", 0);
  spawned_object = spawn("<dev string:xea>", spawn_location + (0, 0, spawn_z_offset));
  spawned_object setModel(model);
}

function function_3f8a26ec96988e80(dvar, dvar_hash) {
  if(!is_enabled()) {
    return;
  }

  iprintlnbold("<dev string:xf7>" + dvar + "<dev string:xff>" + !getdvarint(dvar_hash, 0));
  setDvar(dvar_hash, !getdvarint(dvar_hash, 0));
}

function function_d6e3d253db54504f(name) {
  if(!is_enabled()) {
    return;
  }

  return isDefined(self) && isDefined(self.devgui_threads) && isDefined(self.devgui_threads[name]);
}

function toggle_thread(name, func, params) {
  if(!is_enabled()) {
    return;
  }

  if(!isDefined(self.devgui_threads)) {
    self.devgui_threads = [];
  }

  if(function_d6e3d253db54504f(name)) {
    self.devgui_threads[name] notify(#"hash_62084ea0f9f3850e");
    self.devgui_threads[name] = undefined;
    return;
  }

  self.devgui_threads[name] = spawnStruct();
  self.devgui_threads[name] endon(#"hash_62084ea0f9f3850e");
  self.devgui_threads[name] endon(#"death");

  if(isDefined(params)) {
    [[func]](params);
  } else {
    [[func]]();
  }

  self.devgui_threads[name] = undefined;
}

function function_d8125b61a464a741(path) {
  if(!is_enabled()) {
    return;
  }

  if(isDefined(level.var_900614a0226892b7) && isDefined(level.var_900614a0226892b7.base_path)) {
    path = level.var_900614a0226892b7.base_path + path;
  }

  thread add_debug_command("<dev string:x102>" + path + "<dev string:x64>");
}

function function_de24f006fe93754b(path, dvar) {
  if(!is_enabled()) {
    return;
  }

  assert(isxhashdvar(dvar), "<dev string:x112>");
  deregisterdvar(dvar);
  dvar = getxhashsourcename(dvar);
  thread function_d8125b61a464a741(path);
}

function private monitor_devgui() {
  level endon(#"game_ended");
  level endon(#"monitor_devgui_start");

  while(true) {
    waitframe();
    name = getDvar(@ "scr_devgui_cmd");

    if(name == "<dev string:x178>") {
      continue;
    }

    setDvar(@ "scr_devgui_cmd", "<dev string:x178>");

    if(isDefined(level.devgui_cmd_funcs[name])) {
      if(level.devgui_cmd_funcs[name].toggle) {
        level thread toggle_thread(name, level.devgui_cmd_funcs[name].func);
      } else {
        thread[[level.devgui_cmd_funcs[name].func]]();
      }

      continue;
    }

    tokens = strtok(name, "<dev string:x79>");
    name = tokens[0];
    params = arraycopy(tokens);
    params[0] = undefined;

    if(isint(0)) {
      function_cdc669dbc8ea2101(params);
    }

    if(isDefined(level.var_279e8c0ef2494a66[name])) {
      if(level.var_279e8c0ef2494a66[name].toggle) {
        level thread toggle_thread(name, level.var_279e8c0ef2494a66[name].func, params);
        continue;
      }

      thread[[level.var_279e8c0ef2494a66[name].func]](params);
    }
  }
}

function private create_cmd(func, toggle) {
  cmd = spawnStruct();
  cmd.func = func;
  cmd.toggle = istrue(toggle);
  return cmd;
}

# /