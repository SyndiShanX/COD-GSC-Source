/***************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\dev_menu.gsc
***************************************/

#using scripts\common\math;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace dev_menu;

function init_menus(x_override, y_override, scaleoverride, var_61f14ca047824354, var_caf4f2edfb47ef2, var_77382f50d0ac454b) {
  utility::flag_init("debug_menu_ready");
  level.dev_menu = spawnStruct();
  level.dev_menu.menus = [];
  level.dev_menu.menus["current_menu"] = spawnStruct();
  init_buttons();
  level thread menu_input();
  level thread aspectratio_thread();
  level.dev_menu.var_bd83bcc58e93351b = 8;
  level.dev_menu.var_a87febf4503894f5 = var_77382f50d0ac454b ?? 1;
  level.dev_menu.var_a3b99826641f43ee = scaleoverride ?? 1.25;
  level.dev_menu.var_a5b4eb05baa5b467 = x_override ?? 20;
  level.dev_menu.var_a5b4ea05baa5b234 = y_override ?? 300;
  level.dev_menu.var_ab26acca3fe2e7a5 = var_61f14ca047824354 ?? 20;
  level.dev_menu.var_543da8a721e9d4f6 = level.dev_menu.var_a5b4eb05baa5b467 + (var_caf4f2edfb47ef2 ?? 200) * level.dev_menu.var_a3b99826641f43ee;
  level.dev_menu.var_679388e6324878fb = 20 * level.dev_menu.var_a3b99826641f43ee;
  utility::flag_set("debug_menu_ready");
}

function add_menu(menu_name, title, can_exit) {
  if(menu_exists(menu_name)) {
    println("<dev string:x24>" + menu_name + "<dev string:x3d>");
    return;
  }

  menu = spawnStruct();
  menu.title = title;
  menu.page = 0;
  menu.can_exit = istrue(can_exit);
  level.dev_menu.menus[menu_name] = menu;
}

function menu_exists(menu_name) {
  return isDefined(level.dev_menu.menus[menu_name]);
}

function add_menuoptions(menu_name, option_text, func, back_func, var_412f942a7b18f80c) {
  menu = level.dev_menu.menus[menu_name];

  if(!isDefined(menu.options)) {
    menu.options = [];
    menu.optionsvalue = [];
  }

  num = level.dev_menu.menus[menu_name].options.size;
  menu.options[num] = option_text;
  menu.function[num] = func;
  menu.backfunction[num] = back_func;

  if(isDefined(var_412f942a7b18f80c)) {
    menu.optionsvalue[num] = var_412f942a7b18f80c;
  }
}

function function_33f22470ada60858(menu_name, option_text, func, var_412f942a7b18f80c) {
  menu = level.dev_menu.menus[menu_name];

  if(!isDefined(menu.options)) {
    menu.options = [];
    menu.optionsvalue = [];
  }

  num = level.dev_menu.menus[menu_name].options.size;
  menu.options[num] = option_text;
  menu.function[num] = func;
  menu.var_1b04d7c217e91564[num] = 1;

  if(isDefined(var_412f942a7b18f80c)) {
    menu.optionsvalue[num] = var_412f942a7b18f80c;
  }
}

function function_ce4aa2d447ea0a9(menu_name, option_text, amount, value) {
  menu = level.dev_menu.menus[menu_name];

  if(!isDefined(menu.options)) {
    menu.options = [];
    menu.optionsvalue = [];
  }

  num = menu.options.size;
  menu.options[num] = option_text;
  menu.var_921329ca21dea790[num] = amount;

  if(isDefined(value)) {
    menu.optionsvalue[num] = value;
  }
}

function add_menuent(menu_name, ent) {
  level.dev_menu.menus[menu_name].ent = ent;
}

function add_menu_child(parent_menu, child_menu, child_title, var_2584ab775f862661, func) {
  if(!isDefined(level.dev_menu.menus[child_menu])) {
    add_menu(child_menu, child_title);
  }

  level.dev_menu.menus[child_menu].parent_menu = parent_menu;

  if(!isDefined(level.dev_menu.menus[parent_menu].children_menu)) {
    level.dev_menu.menus[parent_menu].children_menu = [];
  }

  if(!isDefined(var_2584ab775f862661)) {
    size = level.dev_menu.menus[parent_menu].children_menu.size;
  } else {
    size = var_2584ab775f862661;
  }

  level.dev_menu.menus[parent_menu].children_menu[size] = child_menu;

  if(isDefined(func)) {
    if(!isDefined(level.dev_menu.menus[parent_menu].children_func)) {
      level.dev_menu.menus[parent_menu].children_func = [];
    }

    level.dev_menu.menus[parent_menu].children_func[size] = func;
  }
}

function enable_menu(menu_name) {
  disable_menu("current_menu");

  if(isDefined(level.dev_menu.menu_cursor)) {
    level.dev_menu.menu_cursor.current_pos = 0;
    menu_cursor_resetpos();
  }

  level.dev_menu.menus["current_menu"].title = set_menu_hudelem(level.dev_menu.menus[menu_name].title, "title");
  level.dev_menu.menus["current_menu"].menu_name = menu_name;

  if(isDefined(level.dev_menu.menus[menu_name].options)) {
    draw_menu_options(menu_name);
  }

  if(isDefined(level.dev_menu.menus[menu_name].ent)) {
    level.dev_menu.menus["current_menu"].ent = level.dev_menu.menus[menu_name].ent;
  }

  menu_cursor();
  menu_highlight("current_menu", level.dev_menu.menu_cursor.current_pos);
}

function exit_menu() {
  level notify(#"exit_menu");
  level.dev_menu.exit_requested = 1;
}

function exit_requested() {
  if(level.dev_menu.exit_requested) {
    level.dev_menu.exit_requested = undefined;
    return true;
  }

  return false;
}

function draw_menu_options(menu_name) {
  options = level.dev_menu.menus[menu_name].options;
  page = level.dev_menu.menus[menu_name].page;

  for(i = 0; i < level.dev_menu.var_ab26acca3fe2e7a5 && i + page * level.dev_menu.var_ab26acca3fe2e7a5 < options.size; i++) {
    actual_index = i + page * level.dev_menu.var_ab26acca3fe2e7a5;
    text = actual_index + 1 + ". " + options[actual_index];
    level.dev_menu.menus["current_menu"].options[i] = set_menu_hudelem(text, "options", int(level.dev_menu.var_679388e6324878fb) * i);

    if(isDefined(level.dev_menu.menus[menu_name].optionsvalue[actual_index])) {
      val = level.dev_menu.menus[menu_name].optionsvalue[actual_index];

      if(level.dev_menu.var_a87febf4503894f5) {
        hud = set_menu_hudelem(val, "value", int(level.dev_menu.var_679388e6324878fb) * i);
        hud.x += int(level.dev_menu.var_543da8a721e9d4f6);
        level.dev_menu.menus["current_menu"].optionsvalue[i] = hud;
        continue;
      }

      stringlength = text.size;
      var_75c4af92c3c70ae0 = stringlength * level.dev_menu.var_bd83bcc58e93351b;
      hud = set_menu_hudelem(val, "value", int(level.dev_menu.var_679388e6324878fb) * i);
      hud.x += int(level.dev_menu.var_543da8a721e9d4f6 + var_75c4af92c3c70ae0);
      level.dev_menu.menus["current_menu"].optionsvalue[i] = hud;
    }
  }

  if(options.size > level.dev_menu.var_ab26acca3fe2e7a5) {
    text = "";

    if(page > 0) {
      text += "<-- Prev ";
    }

    if(page < floor(options.size / level.dev_menu.var_ab26acca3fe2e7a5)) {
      text += "Next -->";
    }

    if(text != "") {
      level.dev_menu.menus["current_menu"].options[i] = set_menu_hudelem(text, "options", int(level.dev_menu.var_679388e6324878fb) * i);
      i++;
    }
  }

  if(level.dev_menu.menus[menu_name].can_exit) {
    level.dev_menu.menus["current_menu"].options[i] = set_menu_hudelem("Exit", "options", int(level.dev_menu.var_679388e6324878fb) * i);
  }
}

function disable_menu(menu_name) {
  level notify(#"hash_aa0745ff470cf59e");

  if(menu_name != "current_menu" && isDefined(level.dev_menu.menus["current_menu"].menu_name) && level.dev_menu.menus["current_menu"].menu_name != menu_name) {
    println("<dev string:x65>" + menu_name + "<dev string:x85>");
    return;
  }

  if(isDefined(level.dev_menu.menus["current_menu"])) {
    if(isDefined(level.dev_menu.menus["current_menu"].title)) {
      level.dev_menu.menus["current_menu"].title scripthud_destroy();
    }

    if(isDefined(level.dev_menu.menus["current_menu"].options)) {
      clear_menu_options("current_menu");
    }
  }

  level.dev_menu.menus["current_menu"].title = undefined;
  level.dev_menu.menus["current_menu"].menu_name = undefined;
  level.dev_menu.menus["current_menu"].ent = undefined;

  if(isDefined(level.dev_menu.menu_cursor)) {
    level.dev_menu.menu_cursor scripthud_destroy();
    level.dev_menu.menu_cursor = undefined;
  }
}

function clear_menu_options(menu_name) {
  options = level.dev_menu.menus[menu_name].options;

  for(i = 0; i < options.size; i++) {
    if(isDefined(options[i].extrahuds)) {
      foreach(extrahud in options[i].extrahuds) {
        if(isDefined(extrahud)) {
          extrahud scripthud_destroy();
        }
      }
    }

    options[i] scripthud_destroy();

    if(!isDefined(level.dev_menu.menus[menu_name].optionsvalue)) {
      continue;
    }

    if(isDefined(level.dev_menu.menus[menu_name].optionsvalue[i])) {
      level.dev_menu.menus[menu_name].optionsvalue[i] scripthud_destroy();
    }
  }

  level.dev_menu.menus[menu_name].options = [];

  if(isDefined(level.dev_menu.menus[menu_name].optionsvalue)) {
    level.dev_menu.menus[menu_name].optionsvalue = [];
  }
}

function destroy_menu(menu_name) {
  level.dev_menu.menus[menu_name] = undefined;
}

function set_menu_hudelem(text, type, y_offset) {
  x = level.dev_menu.var_a5b4eb05baa5b467;
  y = level.dev_menu.var_a5b4ea05baa5b234;

  if(type == "title") {
    scale = 1.375;
  } else {
    scale = 1.25;
    y += int(level.dev_menu.var_679388e6324878fb);
  }

  if(!isDefined(y_offset)) {
    y_offset = 0;
  }

  y += y_offset;
  return set_scripthud(text, x, y, scale);
}

function set_hudelem(text, x, y, scale = 1, alpha = 1, sort = 20) {
  hud = newhudelem();
  hud.location = 0;
  hud.alignx = "left";
  hud.aligny = "bottom";
  hud.vertalign = "fullscreen";
  hud.horzalign = "fullscreen";
  hud.foreground = 1;
  hud.fontscale = scale;
  hud.sort = sort;
  hud.alpha = alpha;
  hud.x = x;
  hud.y = y;
  hud.og_scale = scale;
  hud.archived = 0;

  if(isDefined(text)) {
    hud.text = text;

    if(isnumber(text)) {
      hud setvalue(text);
    } else {
      hud setdevtext(text);

      hud clearalltextafterhudelem();
    }
  }

  return hud;
}

function set_scripthud(text, x, y, scale = 2, alpha) {
  hud = new_scripthud();
  hud.x = x;
  hud.y = y;
  hud.scale = scale;

  if(isDefined(text)) {
    hud.text = text;
  }

  if(isDefined(alpha)) {
    r = math::lerp(hud.color[0] * 0.6, hud.color[0], alpha);
    g = math::lerp(hud.color[1] * 0.6, hud.color[1], alpha);
    b = math::lerp(hud.color[2] * 0.6, hud.color[2], alpha);
    hud.color = (r, g, b);
  }

  return hud;
}

function new_scripthud() {
  struct = spawnStruct();
  struct.x = 0;
  struct.y = 0;
  struct.text = "";
  struct.color = (1, 1, 1);
  struct.scale = 2;
  struct.isscripted = 1;
  struct.alive = 1;
  struct thread scripthud_thread();
  return struct;
}

function aspectratio_thread() {
  level.dev_menu.var_11a74ac418c65cc1 = 1;
  level.dev_menu.var_7c3bc8780023a4a4 = 1;
  level.dev_menu.var_d363f7acff6b01e8 = "-1";
  setdvarifuninitialized(@ "hash_df14eb026d7e01c0", -1);

  while(true) {
    if(function_938420f8d5761de() || getdvarint(@ "hash_8488fe3c45241d55")) {
      [width, height] = function_f0d6c10956ebedf6();

      if(isDefined(width)) {
        if(!function_938420f8d5761de()) {
          window_width = int(max(width, 1920));
          window_height = int(max(height, 1080));
        } else {
          window_width = width;
          window_height = height;
        }
      }
    } else {
      window_width = getdvarint(@ "vid_width");
      window_height = getdvarint(@ "vid_height");
    }

    vid_width = window_width;
    vid_height = window_height;
    aspectratio = round(getdvarfloat(@ "cg_aspectratio"), 3);
    windowratio = round(window_width / window_height, 3);

    if(windowratio != aspectratio) {
      if(windowratio < aspectratio) {
        vid_height = int(window_width / aspectratio);
        vid_width = int(vid_height * aspectratio);
      } else {
        vid_width = int(window_height * aspectratio);
        vid_height = int(vid_width / aspectratio);
      }
    }

    scalar = getdvarfloat(@ "hash_df14eb026d7e01c0", -1) != -1 ? getdvarfloat(@ "hash_df14eb026d7e01c0") : 1;
    level.dev_menu.var_11a74ac418c65cc1 = vid_width / 1920 * scalar;
    level.dev_menu.var_7c3bc8780023a4a4 = vid_height / 1080 * scalar;
    wait 0.1;
  }
}

function function_938420f8d5761de() {
  return utility::issp() && isplatformconsole() || utility::ismp() && isDefined(level.player) && level.player isconsoleplayer();
}

function function_f0d6c10956ebedf6() {
  res = getDvar(@ "r_mode");
  window_width = undefined;
  window_height = undefined;

  if(level.dev_menu.var_d363f7acff6b01e8 != res) {
    level.dev_menu.var_d363f7acff6b01e8 = res;
    toks = strtok(res, "x");

    if(toks.size < 2) {
      return [1920, 1080];
    }

    window_width = int(toks[0]);
    window_height = int(toks[1]);
  }

  return [window_width, window_height];
}

function scripthud_thread() {
  while(self.alive) {
    if(isDefined(self.text)) {
      x = level.dev_menu.var_11a74ac418c65cc1 * self.x;
      y = level.dev_menu.var_7c3bc8780023a4a4 * self.y;
      printtoscreen2d(x, y, self.text, self.color, self.scale * level.dev_menu.var_7c3bc8780023a4a4);
    }

    waitframe();
  }
}

function scripthud_destroy() {
  if(!self.isscripted) {
    self destroy();
    return;
  }

  self.alive = 0;
}

function newscriptcursor(x, y) {
  struct = spawnStruct();
  struct.x = x;
  struct.y = y;
  struct.text = ">";
  struct.color = (1, 0, 0);
  struct.scale = 2;
  struct.isscripted = 1;
  struct.alive = 1;
  struct thread scripthud_thread();
  return struct;
}

function menu_input() {
  self notify(#"hash_a5adc7661ba7555d");
  self endon(#"hash_a5adc7661ba7555d");

  while(true) {
    level waittill(#"hash_c35d970b26e4b326", keystring);

    if(level.var_b8188f3696b454d7 || !isDefined(level.dev_menu.menu_cursor) || isDefined(level.debug.debug_start) && level.debug.debug_start) {
      wait 0.1;
      continue;
    }

    menu_name = level.dev_menu.menus["current_menu"].menu_name;

    if(!(isDefined(menu_name) && isDefined(level.dev_menu.menus[menu_name]) && isDefined(level.dev_menu.menus[menu_name].title))) {
      continue;
    }

    modifiers["shift"] = 0;
    modifiers["ctrl"] = 0;
    modifiers["alt"] = 0;

    if(keystring == "dpad_up" || keystring == "uparrow") {
      if(level.dev_menu.menu_cursor.current_pos > 0) {
        level.dev_menu.menu_cursor.y -= int(level.dev_menu.var_679388e6324878fb);
        level.dev_menu.menu_cursor.current_pos--;
      } else if(level.dev_menu.menu_cursor.current_pos == 0) {
        level.dev_menu.menu_cursor.y += (level.dev_menu.menus["current_menu"].options.size - 1) * int(level.dev_menu.var_679388e6324878fb);
        level.dev_menu.menu_cursor.current_pos = level.dev_menu.menus["current_menu"].options.size - 1;
      }

      menu_highlight("current_menu", level.dev_menu.menu_cursor.current_pos);
      wait 0.1;
      continue;
    } else if(keystring == "dpad_down" || keystring == "downarrow") {
      if(level.dev_menu.menu_cursor.current_pos < level.dev_menu.menus["current_menu"].options.size - 1) {
        level.dev_menu.menu_cursor.y += int(level.dev_menu.var_679388e6324878fb);
        level.dev_menu.menu_cursor.current_pos++;
      } else if(level.dev_menu.menu_cursor.current_pos == level.dev_menu.menus["current_menu"].options.size - 1) {
        level.dev_menu.menu_cursor.y += level.dev_menu.menu_cursor.current_pos * int(level.dev_menu.var_679388e6324878fb) * -1;
        level.dev_menu.menu_cursor.current_pos = 0;
      }

      menu_highlight("current_menu", level.dev_menu.menu_cursor.current_pos);
      wait 0.1;
      continue;
    } else if(keystring == "button_a" || keystring == "dpad_right" || keystring == "dpad_left" || keystring == "rightarrow" || keystring == "leftarrow") {
      if(keystring == "dpad_left" || keystring == "leftarrow") {
        modifiers["shift"] = 1;
      }

      key = level.dev_menu.menu_cursor.current_pos;
    } else if(keystring == "button_b") {
      exit_menu();
      continue;
    } else {
      key = int(keystring) - 1;
    }

    if(level.player buttonPressed("lshift") || level.player buttonPressed("rshift")) {
      modifiers["shift"] = 1;
    }

    if(level.dev_menu.menus[menu_name].can_exit) {
      page_offset = 2;
    } else {
      page_offset = 1;
    }

    if(key >= level.dev_menu.menus["current_menu"].options.size) {
      continue;
    } else if(level.dev_menu.menus[menu_name].can_exit && key == level.dev_menu.menus["current_menu"].options.size - 1) {
      exit_menu();
      continue;
    } else if(level.dev_menu.menus[menu_name].options.size > level.dev_menu.var_ab26acca3fe2e7a5 && key == level.dev_menu.menus["current_menu"].options.size - page_offset) {
      newpage = 0;

      if(modifiers["shift"] && level.dev_menu.menus[menu_name].page > 0) {
        level.dev_menu.menus[menu_name].page--;
        newpage = 1;
      } else if(!modifiers["shift"] && level.dev_menu.menus[menu_name].page < floor(level.dev_menu.menus[menu_name].options.size / level.dev_menu.var_ab26acca3fe2e7a5)) {
        level.dev_menu.menus[menu_name].page++;
        newpage = 1;
      }

      if(newpage) {
        old_size = level.dev_menu.menus["current_menu"].options.size;
        clear_menu_options("current_menu");
        draw_menu_options(menu_name);

        if(level.dev_menu.menus["current_menu"].options.size != old_size) {
          level.dev_menu.menu_cursor.y = level.dev_menu.var_a5b4ea05baa5b234 + (level.dev_menu.menus["current_menu"].options.size - page_offset + 1) * int(level.dev_menu.var_679388e6324878fb);
          level.dev_menu.menu_cursor.current_pos = level.dev_menu.menus["current_menu"].options.size - page_offset;
        }
      }

      continue;
    } else {
      menu_key = key;
      key += level.dev_menu.menus[menu_name].page * level.dev_menu.var_ab26acca3fe2e7a5;
    }

    if(isDefined(level.dev_menu.menus[menu_name].parent_menu) && key == level.dev_menu.menus[menu_name].options.size) {
      level notify("disable " + menu_name);
      level enable_menu(level.dev_menu.menus[menu_name].parent_menu);
    } else if(isDefined(level.dev_menu.menus[menu_name].function[key])) {
      func = undefined;
      var_5a319a40eb0d1dc8 = undefined;

      if(!modifiers["shift"]) {
        func = level.dev_menu.menus[menu_name].function[key];

        if(level.dev_menu.menus[menu_name].var_1b04d7c217e91564[key]) {
          var_5a319a40eb0d1dc8 = 1;
        }
      } else if(isDefined(level.dev_menu.menus[menu_name].backfunction[key])) {
        func = level.dev_menu.menus[menu_name].backfunction[key];
      } else if(level.dev_menu.menus[menu_name].var_1b04d7c217e91564[key]) {
        func = level.dev_menu.menus[menu_name].function[key];
        var_5a319a40eb0d1dc8 = 0;
      }

      if(isDefined(func)) {
        ent = level;

        if(isDefined(level.dev_menu.menus["current_menu"].ent)) {
          ent = level.dev_menu.menus["current_menu"].ent;
        }

        if(isDefined(var_5a319a40eb0d1dc8)) {
          msg = ent[[func]](var_5a319a40eb0d1dc8);
        } else {
          msg = ent[[func]]();
        }

        if(isDefined(msg)) {
          function_7261637f18c9f874(menu_key, msg);
        }
      }
    } else if(isDefined(level.dev_menu.menus[menu_name].var_921329ca21dea790[key])) {
      if(!modifiers["shift"]) {
        value = level.dev_menu.menus[menu_name].optionsvalue[key] + level.dev_menu.menus[menu_name].var_921329ca21dea790[key];
      } else {
        value = level.dev_menu.menus[menu_name].optionsvalue[key] - level.dev_menu.menus[menu_name].var_921329ca21dea790[key];
      }

      function_7261637f18c9f874(menu_key, value);
    }

    if(!isDefined(level.dev_menu.menus[menu_name].children_menu)) {
      continue;
    } else if(!isDefined(level.dev_menu.menus[menu_name].children_menu[key])) {
      println("<dev string:x96>" + menu_name + "<dev string:x9a>" + key + "<dev string:xb8>");
      continue;
    } else if(!isDefined(level.dev_menu.menus[level.dev_menu.menus[menu_name].children_menu[key]])) {
      println("<dev string:x96>" + level.dev_menu.menus[menu_name].options[key] + "<dev string:xc9>");
      continue;
    }

    if(isDefined(level.dev_menu.menus[menu_name].children_func[key])) {
      func = level.dev_menu.menus[menu_name].children_func[key];
      error_msg = [[func]]();

      if(isDefined(error_msg)) {
        level thread selection_error(error_msg, level.dev_menu.menus["current_menu"].options[menu_key].x, level.dev_menu.menus["current_menu"].options[menu_key].y);
        continue;
      }
    }

    level enable_menu(level.dev_menu.menus[menu_name].children_menu[key]);
    wait 0.1;
  }
}

function menu_highlight(menu_name, index) {
  foreach(hud in level.dev_menu.menus[menu_name].options) {
    hud.color = (1, 1, 1);
  }

  if(isDefined(level.dev_menu.menus[menu_name].optionsvalue)) {
    foreach(hud in level.dev_menu.menus[menu_name].optionsvalue) {
      hud.color = (1, 1, 1);
    }
  }

  if(isDefined(level.dev_menu.menus[menu_name].optionsvalue[index])) {
    level.dev_menu.menus[menu_name].optionsvalue[index].color = (1, 1, 0);
  }

  level.dev_menu.menus[menu_name].options[index].color = (1, 1, 0);
}

function hud_selector(x, y) {}

function hud_selector_fade_out(time) {}

function menu_get_selected_optionsvalue(val = level.dev_menu.menu_cursor.current_pos) {
  return level.dev_menu.menus["current_menu"].optionsvalue[val];
}

function function_7261637f18c9f874(optionskey, newvalue) {
  if(!isDefined(level.dev_menu.menus["current_menu"].optionsvalue[optionskey])) {
    return;
  }

  menu = level.dev_menu.menus["current_menu"];
  menu.optionsvalue[optionskey].text = newvalue;

  if(isDefined(menu.optionsvalue[optionskey].isscripted)) {
    menu.optionsvalue[optionskey].text = newvalue;
    return;
  }

  if(isnumber(newvalue)) {
    menu.optionsvalue[optionskey] setvalue(newvalue);
    return;
  }

  menu.optionsvalue[optionskey] setdevtext(newvalue);

  menu.optionsvalue[optionskey] clearalltextafterhudelem();
}

function get_current_menu_name() {
  return level.dev_menu.menus["current_menu"].menu_name;
}

function menu_get_selected(val = level.dev_menu.menu_cursor.current_pos) {
  return level.dev_menu.menus["current_menu"].options[val];
}

function menu_get_selected_text() {
  val = level.dev_menu.menu_cursor.current_pos;
  return level.dev_menu.menus["current_menu"].options[val].text;
}

function function_1faa75088a4ad89() {
  return level.dev_menu.menu_cursor.current_pos;
}

function selection_error(msg, x, y) {
  hud = set_hudelem(undefined, x - 10, y, 1);
  hud setshader("white", int(level.dev_menu.var_543da8a721e9d4f6), 20);
  hud.color = (0.5, 0, 0);
  hud.alpha = 0.7;
  error_hud = set_hudelem(msg, x + int(level.dev_menu.var_543da8a721e9d4f6), y, 1);
  error_hud.color = (1, 0, 0);

  if(!isDefined(hud.debug_hudelem)) {
    hud fadeovertime(3);
  }

  hud.alpha = 0;

  if(!isDefined(error_hud.debug_hudelem)) {
    error_hud fadeovertime(3);
  }

  error_hud.alpha = 0;
  wait 3.1;
  hud destroy();
  error_hud destroy();
}

function menu_cursor() {
  level.dev_menu.menu_cursor = newscriptcursor(0, level.dev_menu.var_a5b4ea05baa5b234 + int(level.dev_menu.var_679388e6324878fb));
  level.dev_menu.menu_cursor.current_pos = 0;
  menu_cursor_resetpos();
}

function menu_cursor_resetpos() {
  level.dev_menu.menu_cursor.x = 0;
  level.dev_menu.menu_cursor.y = level.dev_menu.var_a5b4ea05baa5b234 + int(level.dev_menu.var_679388e6324878fb) + 6;
}

function add_extrahuds(hud) {
  if(!isDefined(self.extrahuds)) {
    self.extrahuds = [];
  }

  self.extrahuds[self.extrahuds.size] = hud;
}

function list_menu(list, x, y, func, sort, start_num, var_51c775eea331b1ad = 30) {
  level endon(#"hash_aa0745ff470cf59e");
  menu = menu_get_selected();
  var_a8953039a87a9cd1 = menu_get_selected_optionsvalue();

  if(!isDefined(list) || list.size == 0) {
    return -1;
  }

  if(!isDefined(x) && isDefined(var_a8953039a87a9cd1.x) && isDefined(var_a8953039a87a9cd1.text)) {
    if(isDefined(var_a8953039a87a9cd1.text.size)) {
      size = var_a8953039a87a9cd1.text.size;
    } else {
      size = string(var_a8953039a87a9cd1.text).size;
    }

    x = var_a8953039a87a9cd1.x + level.dev_menu.var_bd83bcc58e93351b * size + var_51c775eea331b1ad;
  }

  if(!isDefined(y) && isDefined(var_a8953039a87a9cd1.y)) {
    y = var_a8953039a87a9cd1.y;
  }

  hud_array = [];
  space_apart = level.dev_menu.var_679388e6324878fb;
  arrow = set_scripthud("->", x - 20, y, 1.25, 1);
  arrow.color = (1, 0, 0);
  menu add_extrahuds(arrow);

  if(utility::issp()) {
    max_items = 5;
    y_offset = 2;
  } else {
    max_items = 3;
    y_offset = 1;
  }

  if(list.size < max_items) {
    max_items = list.size;
    y_offset = int(max_items * 0.5);
  }

  for(i = 0; i < max_items; i++) {
    if(i == 0) {
      alpha = 0.3;
    } else if(i == 1) {
      alpha = 0.6;
    } else if(i == 2) {
      alpha = 1;
    } else if(i == 3) {
      alpha = 0.6;
    } else {
      alpha = 0.3;
    }

    hud = set_scripthud(list[i], x, y + (i - y_offset) * space_apart, 1.25, alpha);

    if(!isDefined(level.tempstruct)) {
      level.tempstruct = [];
    }

    level.tempstruct[level.tempstruct.size] = hud;
    menu add_extrahuds(hud);
    hud_array[hud_array.size] = hud;
  }

  current_num = 0;
  old_num = 0;
  selected = 0;
  level.menu_list_selected = 0;

  if(isDefined(start_num)) {
    move_list_menu(hud_array, list, start_num, y_offset);
    current_num = start_num;
    old_num = start_num;
  } else {
    move_list_menu(hud_array, list, 0, y_offset);
  }

  if(isDefined(func)) {
    [[func]](list[current_num]);
  }

  while(true) {
    level waittill(#"hash_c35d970b26e4b326", key);

    if(!isDefined(level.dev_menu.menu_cursor)) {
      selected = 0;
      break;
    }

    level.menu_list_selected = 1;

    if(any_button_hit(key, "numbers")) {
      break;
    } else if(key == "downarrow" || key == "dpad_down") {
      if(current_num >= list.size - 1) {
        current_num = 0;
        move_list_menu(hud_array, list, current_num, y_offset);
        continue;
      }

      current_num++;
      move_list_menu(hud_array, list, current_num, y_offset);
    } else if(key == "uparrow" || key == "dpad_up") {
      if(current_num <= 0) {
        current_num = list.size - 1;
        move_list_menu(hud_array, list, current_num, y_offset);
        continue;
      }

      current_num--;
      move_list_menu(hud_array, list, current_num, y_offset);
    } else if(key == "pgup") {
      if(current_num <= 0) {
        current_num = list.size - 1;
        move_list_menu(hud_array, list, current_num, y_offset);
        continue;
      }

      current_num -= 5;
      current_num = clamp(current_num, 0, list.size - 1);
      current_num = int(current_num);
      move_list_menu(hud_array, list, current_num, y_offset);
    } else if(key == "pgdn") {
      if(current_num >= list.size - 1) {
        current_num = 0;
        move_list_menu(hud_array, list, current_num, y_offset);
        continue;
      }

      current_num += 5;
      current_num = clamp(current_num, 0, list.size - 1);
      current_num = int(current_num);
      move_list_menu(hud_array, list, current_num, y_offset);
    } else if(key == "enter" || key == "button_a" || key == "dpad_right" || key == "rightarrow") {
      selected = 1;
      break;
    } else if(key == "end" || key == "button_b" || key == "dpad_left" || key == "leftarrow") {
      selected = 0;
      break;
    }

    level notify(#"hash_e9e72ac8526ad635");

    if(current_num != old_num) {
      old_num = current_num;

      if(isDefined(func)) {
        [[func]](list[current_num]);
      }
    }

    wait 0.1;
  }

  if(arrow.isscripted) {
    arrow scripthud_destroy();
  } else {
    arrow destroy();
  }

  for(i = 0; i < hud_array.size; i++) {
    if(hud_array[i].isscripted) {
      hud_array[i] scripthud_destroy();
      continue;
    }

    hud_array[i] destroy();
  }

  if(selected) {
    return current_num;
  }
}

function move_list_menu(hud_array, list, num, y_offset) {
  for(i = 0; i < hud_array.size; i++) {
    index = i + num - y_offset;

    if(isDefined(list[index])) {
      text = list[index];
    } else if(index < 0) {
      text = list[list.size + index];
    } else {
      text = list[index % list.size];
    }

    hud_array[i].archived = 0;

    if(isDefined(hud_array[i].isscripted)) {
      hud_array[i].text = text;
      continue;
    }

    hud_array[i] setdevtext(string(text));

    hud_array[i] clearalltextafterhudelem();
  }
}

function add_universal_button(button_group, name) {
  if(!isDefined(level.u_buttons[button_group])) {
    level.u_buttons[button_group] = [];
  }

  if(array_check_for_dupes(level.u_buttons[button_group], name)) {
    level.u_buttons[button_group][level.u_buttons[button_group].size] = name;
  }
}

function array_check_for_dupes(array, single) {
  for(i = 0; i < array.size; i++) {
    if(array[i] == single) {
      return false;
    }
  }

  return true;
}

function clear_universal_buttons(button_group) {
  level.u_buttons[button_group] = [];
}

function universal_input_loop(button_group, end_on, use_attackbutton, mod_button, var_2fb0219f1020240b) {
  while(!isDefined(level.player)) {
    waitframe();
  }

  level endon(end_on);

  if(!isDefined(use_attackbutton)) {
    use_attackbutton = 0;
  }

  notify_name = button_group + "_button_pressed";
  buttons = level.u_buttons[button_group];
  level.u_buttons_disable[button_group] = 0;

  while(true) {
    if(level.u_buttons_disable[button_group]) {
      waitframe();
      continue;
    }

    if(isDefined(mod_button) && !level.player buttonPressed(mod_button)) {
      waitframe();
      continue;
    } else if(isDefined(var_2fb0219f1020240b) && level.player buttonPressed(var_2fb0219f1020240b)) {
      waitframe();
      continue;
    }

    if(use_attackbutton && level.player attackButtonPressed()) {
      level notify(notify_name, "fire");
      wait 0.1;
      continue;
    }

    for(i = 0; i < buttons.size; i++) {
      if(level.player buttonPressed(buttons[i])) {
        level notify(notify_name, buttons[i]);
        wait 0.1;
        break;
      }
    }

    waitframe();
  }
}

function any_button_hit(button_hit, type) {
  buttons = [];

  if(type == "numbers") {
    buttons[0] = "0";
    buttons[1] = "1";
    buttons[2] = "2";
    buttons[3] = "3";
    buttons[4] = "4";
    buttons[5] = "5";
    buttons[6] = "6";
    buttons[7] = "7";
    buttons[8] = "8";
    buttons[9] = "9";
  } else {
    buttons = level.buttons;
  }

  for(i = 0; i < buttons.size; i++) {
    if(button_hit == buttons[i]) {
      return true;
    }
  }

  return false;
}

function init_buttons() {
  clear_universal_buttons("menu");
  add_universal_button("menu", "dpad_up");
  add_universal_button("menu", "dpad_down");
  add_universal_button("menu", "dpad_left");
  add_universal_button("menu", "dpad_right");
  add_universal_button("menu", "button_b");
  add_universal_button("menu", "downarrow");
  add_universal_button("menu", "uparrow");
  add_universal_button("menu", "leftarrow");
  add_universal_button("menu", "rightarrow");
  add_universal_button("menu", "enter");
  level thread universal_input_loop("menu", "never", undefined, undefined, "button_ltrig");
}

function can_exit() {
  if(isDefined(level.dev_menu.exit_requested)) {
    level.dev_menu.exit_requested = undefined;
    return true;
  }

  if(isai(self) && !isalive(self)) {
    return true;
  }

  return false;
}

function init_selection_and_cursor() {
  thread input_loop();
  thread cursor();
}

function input_loop() {
  var_41e7ee7ed49c8dfb = 0;

  if(!isDefined(level.g_nextusepress)) {
    level.g_nextusepress = 0;
  }

  while(true) {
    if(gettime() > level.g_nextusepress && level.player useButtonPressed() || isDefined(level.force_select_ent)) {
      if(isDefined(level.force_select_ent)) {
        level.highlighted_ent = level.force_select_ent;
      }

      level.g_nextusepress = gettime() + 400;

      if(isDefined(level.highlighted_ent)) {
        if(isDefined(level.highlighted_ent.usefunc)) {
          level.highlighted_ent thread[[level.highlighted_ent.usefunc]]();
        }

        if(isDefined(level.highlighted_ent.onselect)) {
          level.highlighted_ent[[level.highlighted_ent.onselect]]();
        } else if(isDefined(level.highlighted_ent.select_func)) {
          level.highlighted_ent[[level.highlighted_ent.select_func]]();
        }
      }

      if(isDefined(level.force_select_ent)) {
        level.force_select_ent = undefined;
      }

      wait 0.2;
    }

    waitframe();
  }
}

function deselect() {
  if(!isDefined(level.selected)) {
    return;
  }

  if(isDefined(level.selectedhint)) {
    level.selectedhint destroy();
  }

  level notify(#"deselect");
  level.selected.selected = 0;
  level.selected notify(#"deselect");

  if(!isnode(level.selected)) {
    level.selected hudoutlinedisable();
  }

  level.selected = undefined;
  setsaveddvar(@ "r_hudoutlinewidth", 2);

  if(isDefined(level.followcam_enabled) && isDefined(level.func["followcam"])) {
    [[level.func["followcam"]]](0);
  }
}

function force_select(ent) {
  assert(!isDefined(level.force_select_ent), "<dev string:xe3>");
  level.force_select_ent = ent;
}

function select(ent) {
  deselect();
  ent endon(#"death");

  if(isnode(ent)) {
    ent notify(#"hash_8a45ee00329d42b2");
    ent thread draw_box_forever(ent.origin + (0, 0, 16), 32, (0.2, 1, 0.2), ent.angles, 32, "deselect");
  } else {
    ent hudoutlineenable("outline_nodepth_cyan");
    setsaveddvar(@ "r_hudoutlinewidth", 2);
  }

  ent.selected = 1;
  level.selected = ent;
  wait 1;

  if(isnode(ent)) {
    return;
  }

  ent hudoutlinedisable();
}

function add_selectable(ent) {
  if(!arraycontains(level.selectable_ents, ent)) {
    level.selectable_ents[level.selectable_ents.size] = ent;
  }
}

function function_c239f9c6dabdbebb(node) {
  node thread function_4c36c43280ee762e();

  if(!isDefined(level.var_6d0c1a7d5973ce04)) {
    level.var_6d0c1a7d5973ce04 = [];
  }

  level.var_6d0c1a7d5973ce04[level.var_6d0c1a7d5973ce04.size] = node;
}

function function_e33f18530f4a91d8(nodes) {
  foreach(node in nodes) {
    function_c239f9c6dabdbebb(node);
  }
}

function function_4c36c43280ee762e() {
  lines = function_9fd8410929d174c4();

  while(true) {
    wait 0.05;
    print3d(self.origin, self.type, (1, 1, 1), 0.8, 0.5);

    foreach(i, l in lines) {
      print3d(self.origin + (0, 0, (i + 1) * -4), l, (1, 1, 1), 0.6, 0.25);
    }
  }

}

function function_9fd8410929d174c4() {
  lines = [];

  if(self.spawnflags & 1) {
    lines[lines.size] = "DONT_LINK";
  }

  if(self.spawnflags & 2) {
    lines[lines.size] = "IN_OUT_TRANSITION";
  }

  if(self.spawnflags & 4) {
    lines[lines.size] = "DONT_STAND";
  }

  if(self.spawnflags & 8) {
    lines[lines.size] = "DONT_CROUCH";
  }

  if(self.spawnflags & 16) {
    lines[lines.size] = "DONT_PRONE";
  }

  if(self.spawnflags & 32) {
    lines[lines.size] = "CHOKE_POINT";
  }

  if(self.spawnflags & 64) {
    lines[lines.size] = "PRIORITY";
  }

  if(self.spawnflags & 128) {
    lines[lines.size] = "IDLE";
  }

  return lines;
}

function function_f35e4b830e4c8e0c(node) {
  level.var_6d0c1a7d5973ce04 = arrayremove(level.var_6d0c1a7d5973ce04, node);
}

function remove_selectable(ent) {
  level.selectable_ents = arrayremove(level.selectable_ents, ent);
}

function cleanup_selectable() {
  level.selectable_ents = function_5713d46873b29625(level.selectable_ents);
}

function cursor() {
  level.selectable_ents = [];
  level.cursor_pos = (0, 0, 0);
  init_crosshair();
  level notify(#"hash_3c8c55a32555b64c");
  level endon(#"hash_3c8c55a32555b64c");

  while(true) {
    cursor_highlight();
    waitframe();
  }
}

function cursor_highlight() {
  start = level.player getEye();
  forward = anglesToForward(level.player getplayerangles());
  start += forward * 30;
  end = start + forward * 10000;
  trace = trace::ray_trace_detail(start, end);
  phys_trace = trace["position"];
  highlighted_ent = undefined;
  highlighted_node = undefined;
  highlighted_path = undefined;
  var_70e14f5863b1b87a = undefined;

  if(level.var_370a945b9d228278) {
    if(isDefined(level.var_b41b85dbc901e660)) {
      function_1bddba4ab22071f(level.var_b41b85dbc901e660);
    }
  }

  if(level.var_912d475630eda396) {
    highlighted_node = function_a6ed913ea5dec118(start, end, 40);

    if(!isDefined(highlighted_node)) {
      highlighted_ent = get_selectable_ent(start, end, 40);
    }
  } else {
    highlighted_ent = get_selectable_ent(start, end, 40);

    if(!isDefined(highlighted_ent)) {
      highlighted_node = function_a6ed913ea5dec118(start, end, 40);
    }
  }

  level.highlighted_node = highlighted_node;

  if(isDefined(highlighted_ent)) {
    draw_highlight(highlighted_ent);
    level.highlighted_ent = highlighted_ent;
    return;
  }

  if(isDefined(highlighted_node)) {
    stop_previous_highlight();
    level.highlighted_ent = undefined;
    function_5d38cb02af151274(highlighted_node);
    level.highlighted_node = highlighted_node;
    return;
  }

  if(distance(trace["position"], phys_trace) < 0.1) {
    if(is_place_clear(phys_trace)) {
      level.cursor_pos = phys_trace;
    }
  }

  draw_axis();
  stop_previous_highlight();
  level.highlighted_ent = undefined;
}

function get_selectable_ent(start, end, max_dist) {
  cleanup_selectable();
  return get_selectable_from_array(level.selectable_ents, level.selected_node, start, end, max_dist);
}

function function_a6ed913ea5dec118(start, end, max_dist) {
  return get_selectable_from_array(level.var_6d0c1a7d5973ce04, level.selected_node, start, end, max_dist);
}

function get_selectable_from_array(array, currselected, start, end, max_dist) {
  max_dist = squared(max_dist);
  dist = max_dist;
  selected = undefined;

  foreach(ent in array) {
    origin = ent.origin;

    if(isent(ent) && isai(ent)) {
      origin += (0, 0, 40);
    }

    if(currselected == ent) {
      continue;
    }

    point = pointonsegmentnearesttopoint(start, end, origin);
    d = distancesquared(point, origin);

    if(d < dist) {
      dist = d;
      selected = ent;
    }
  }

  return selected;
}

function draw_highlight(ent) {
  range = 4;
  color = (1, 1, 0.5);
  depth = 1;
  duration = 1;

  if(isDefined(ent.is_spawner)) {
    stop_previous_highlight();
    draw_spawner(ent.origin, ent.angles, color);
    return;
  }

  if(!isDefined(level.selected) && level.highlighted_ent != ent) {
    stop_previous_highlight();

    if(isDefined(ent.onhighlight)) {
      ent thread[[ent.onhighlight]]();
    }

    if(isnode(ent)) {
      ent thread draw_box_forever(ent.origin + (0, 0, 16), 32, (1, 1, 0), ent.angles, 32);
      return;
    }

    ent hudoutlineenable("outline_nodepth_orange");
  }
}

function function_5d38cb02af151274(node) {
  stop_previous_highlight();

  if(isDefined(node.color_override)) {
    color = node.color_override;
  } else {
    color = (1, 1, 0.5);
  }

  draw_node(node.origin, node.angles, color);
}

function function_1bddba4ab22071f(var_8569f07b3c72cd06) {
  path = function_9a6ce6983cb7d485(var_8569f07b3c72cd06);

  for(i = 0; i < path.points.size; i++) {
    point = path.points[i];
    function_c9843380b2e4fdf3(point.origin, point.angles);

    if(i == path.points.size - 2) {
      continue;
    }

    line(point.origin, path.points[i + 1].origin, (1, 1, 1));
  }
}

function function_9a6ce6983cb7d485(str) {
  return level.var_ab3456225b3561df[str];
}

function stop_previous_highlight() {
  if(!isDefined(level.highlighted_ent)) {
    return;
  }

  level.highlighted_ent notify(#"hash_8a45ee00329d42b2");

  if(isnode(level.highlighted_ent)) {
    return;
  }

  if(level.selected == level.highlighted_ent) {
    return;
  }

  level.highlighted_ent hudoutlinedisable();
}

function draw_spawner(pos, angles, color) {
  end = pos + anglesToForward(angles) * 20;
  _draw_arrow(pos + (0, 0, 36), end + (0, 0, 36), color);
  draw_box(pos, undefined, color, angles, 72);
}

function draw_node(pos, angles, color) {
  end = pos + anglesToForward(angles) * 20;
  _draw_arrow(pos + (0, 0, 16), end + (0, 0, 16), color);
  draw_box(pos + (0, 0, 16), undefined, color, angles);
}

function function_c9843380b2e4fdf3(pos, angles) {
  end = pos + anglesToForward(angles) * 8;
  _draw_arrow(pos + (0, 0, 5), end + (0, 0, 5), (0.2, 0.2, 0.9));
  draw_box(pos, undefined, (0.9, 0.1, 0.1), angles);
}

function function_98bb613f3ebdd0e9(delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  self.color_override = undefined;
}

function _draw_arrow(start, end, color) {
  angle = vectortoangles(end - start);
  dist = length(end - start);
  forward = anglesToForward(angle);
  forwardfar = forward * dist;
  arrow_size = 5;
  forwardclose = forward * (dist - arrow_size);
  right = anglestoright(angle);
  leftdraw = right * arrow_size * -1;
  rightdraw = right * arrow_size;
  line(start, end, color, 1, 0, 1);
  line(start, start + forwardfar, color, 1, 0, 1);
  line(start + forwardfar, start + forwardclose + rightdraw, color, 1, 0, 1);
  line(start + forwardfar, start + forwardclose + leftdraw, color, 1, 0, 1);
}

function draw_box_forever(pos, width, color, angles, height, end_on) {
  if(isDefined(end_on)) {
    self endon(end_on);
  } else {
    self endon(#"hash_8a45ee00329d42b2");
  }

  while(true) {
    draw_box(pos, width, color, angles, height);
    waitframe();
  }
}

function draw_box(pos, width, color, angles, height) {
  if(!isDefined(angles)) {
    angles = (0, 0, 0);
  }

  if(!isDefined(width)) {
    width = 32;
  }

  if(!isDefined(height)) {
    height = 32;
  }

  forward = anglesToForward(angles);
  line(pos, pos + forward * 24, color);
  orientedbox(pos, (width, width, height), angles, color);
}

function draw_axis() {
  size = 5;
  pos = level.cursor_pos;
  color = 1;
  depth = 1;
  debugaxis(pos, (0, 0, 0), size, color, depth);
}

function init_crosshair() {
  if(!utility::issp()) {
    return;
  }

  crosshair = newhudelem();
  crosshair.location = 0;
  crosshair.alignx = "center";
  crosshair.aligny = "middle";
  crosshair.foreground = 1;
  crosshair.fontscale = 1;
  crosshair.sort = 20;
  crosshair.alpha = 1;
  crosshair.x = 320;
  crosshair.y = 237;
  crosshair.archived = 0;

  crosshair setdevtext("<dev string:x12e>");
}

function is_place_clear(org) {
  debug_lines = getdvarint(@ "ai_place");
  steps = 6;
  chunks = 360 / steps;
  dist_check = squared(0.1);

  for(i = 0; i < steps; i++) {
    angles = (-30, i * chunks, 0);
    forward = anglesToForward(angles);
    endpos = org + forward * 30;
    trace = trace::ray_trace(org, endpos, undefined, trace::create_solid_ai_contents(1));
    pos = trace["position"];
    dist = distancesquared(pos, endpos);

    if(dist > dist_check) {
      if(debug_lines) {
        line(org, endpos, (1, 0, 0));
      }

      return false;
    }

    if(debug_lines) {
      line(org, endpos, (0, 1, 0));
    }

    trace = trace::ray_trace(endpos + (0, 0, 42), endpos, undefined, trace::create_solid_ai_contents(1));
    pos = trace["position"];

    if(dist > dist_check) {
      if(debug_lines) {
        line(pos, endpos, (1, 0, 0));
      }

      return false;
    }

    if(debug_lines) {
      line(endpos + (0, 0, 42), endpos, (0, 1, 0));
    }
  }

  return true;
}