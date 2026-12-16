/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_758eb3e6844a19b3.gsc
**********************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;

#namespace namespace_e123480e7e5f8c26;

function private autoexec __init__system__() {
  system::register(#"input_prompts", undefined, undefined, &post_main);
}

function private post_main() {
  if(!isDefined(level.var_e123480e7e5f8c26)) {
    level.var_e123480e7e5f8c26 = spawnStruct();
  }

  level.var_e123480e7e5f8c26.groups = [];
  level.var_e123480e7e5f8c26.var_f42cc39dd523b479 = [];
  ui::lui_registercallback("input_prompt_success", &success);
  groups = getscriptbundlenames("inputpromptgroup");

  foreach(group in groups) {
    function_c160b02563a8d9bb(group);
  }
}

function function_c160b02563a8d9bb(var_ce68b1137c30acf2) {
  if(!isxhashasset(var_ce68b1137c30acf2)) {
    var_ce68b1137c30acf2 = hashcat(%"hash_2e2c28b413c2b7e7", var_ce68b1137c30acf2);
  }

  data = getscriptbundle(var_ce68b1137c30acf2);

  if(isstring(data.var_eb7e38a39768db91)) {
    switch (data.var_eb7e38a39768db91) {
      case #"hash_fcca13ff94fb6ab0":
        data.var_eb7e38a39768db91 = 0;
        break;
      case #"hash_a653d8ebf51ebac4":
        data.var_eb7e38a39768db91 = 1;
        break;
      case #"hash_5b6fb3c943bab625":
        data.var_eb7e38a39768db91 = 2;
        break;
      case #"hash_175a301ae8d1236a":
        data.var_eb7e38a39768db91 = 3;
        break;
      default:
        data.var_eb7e38a39768db91 = undefined;
        break;
    }
  }

  if(isstring(data.var_ca61c727deca1f5f)) {
    switch (data.var_ca61c727deca1f5f) {
      case #"hash_58baad6cbe764d7c":
        data.var_ca61c727deca1f5f = 0;
        break;
      case #"hash_4fdc8686e8ea358":
        data.var_ca61c727deca1f5f = 1;
        break;
      case #"hash_62df33229372c36a":
        data.var_ca61c727deca1f5f = 2;
        break;
      case #"hash_175a301ae8d1236a":
        data.var_ca61c727deca1f5f = 3;
        break;
      default:
        data.var_ca61c727deca1f5f = undefined;
        break;
    }
  }

  if(isstring(data.var_c7641e5e0586c7d)) {
    switch (data.var_c7641e5e0586c7d) {
      case #"hash_fcca13ff94fb6ab0":
        data.var_c7641e5e0586c7d = 0;
        break;
      case #"hash_a653d8ebf51ebac4":
        data.var_c7641e5e0586c7d = 1;
        break;
      case #"hash_5b6fb3c943bab625":
        data.var_c7641e5e0586c7d = 2;
        break;
      case #"hash_175a301ae8d1236a":
        data.var_c7641e5e0586c7d = 3;
        break;
      default:
        data.var_c7641e5e0586c7d = undefined;
        break;
    }
  }

  if(isstring(data.var_65fff9104f3f519b)) {
    switch (data.var_65fff9104f3f519b) {
      case #"hash_58baad6cbe764d7c":
        data.var_65fff9104f3f519b = 0;
        break;
      case #"hash_4fdc8686e8ea358":
        data.var_65fff9104f3f519b = 1;
        break;
      case #"hash_62df33229372c36a":
        data.var_65fff9104f3f519b = 2;
        break;
      case #"hash_175a301ae8d1236a":
        data.var_65fff9104f3f519b = 3;
        break;
      default:
        data.var_65fff9104f3f519b = undefined;
        break;
    }
  }

  function_2b1f046bca570b07(data.name, data.var_812fe6d66e59e627, data.var_5c80e4062754f359, data.x_pos, data.y_pos, data.var_eb7e38a39768db91, data.var_ca61c727deca1f5f, data.var_c7641e5e0586c7d, data.var_65fff9104f3f519b);
}

function function_2b1f046bca570b07(group_name, var_812fe6d66e59e627 = "scripted_widget_generic_list", var_5c80e4062754f359 = "scripted_widget_input_prompt", pos_x, pos_y, var_eb7e38a39768db91, var_ca61c727deca1f5f, var_c7641e5e0586c7d, var_65fff9104f3f519b) {
  group_name = tolower(group_name);
  level.var_e123480e7e5f8c26.groups[group_name] = spawnStruct();
  level.var_e123480e7e5f8c26.groups[group_name].pos_x = pos_x ?? 0;
  level.var_e123480e7e5f8c26.groups[group_name].pos_y = pos_y ?? 0;
  level.var_e123480e7e5f8c26.groups[group_name].var_812fe6d66e59e627 = var_812fe6d66e59e627;
  level.var_e123480e7e5f8c26.groups[group_name].var_5c80e4062754f359 = var_5c80e4062754f359;
  level.var_e123480e7e5f8c26.groups[group_name].var_eb7e38a39768db91 = var_eb7e38a39768db91 ?? 1;
  level.var_e123480e7e5f8c26.groups[group_name].var_ca61c727deca1f5f = var_ca61c727deca1f5f ?? 1;
  level.var_e123480e7e5f8c26.groups[group_name].var_c7641e5e0586c7d = var_c7641e5e0586c7d ?? 1;
  level.var_e123480e7e5f8c26.groups[group_name].var_65fff9104f3f519b = var_65fff9104f3f519b ?? 1;
  level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85 = [];
}

function function_d36f98198e651223(group_name, var_2eb1c14eba0e87d6, var_81916649a7b1af22, hold_time, clientside_input, consume_input, var_5b3686cd77f24654, var_2417ec53195d7cf5, var_f86f7c975d39ed0a) {
  group_name = tolower(group_name);
  var_2eb1c14eba0e87d6 = tolower(var_2eb1c14eba0e87d6);
  assert(isDefined(level.var_e123480e7e5f8c26) && isDefined(level.var_e123480e7e5f8c26.groups[group_name]), "<dev string:x24>" + group_name + "<dev string:x83>");

  if(!scripted_widgets::is_active(group_name)) {
    scripted_widgets::function_57fea0bc7b3d53f7(group_name, level.var_e123480e7e5f8c26.groups[group_name].var_812fe6d66e59e627);
    scripted_widgets::set_position(group_name, level.var_e123480e7e5f8c26.groups[group_name].pos_x, level.var_e123480e7e5f8c26.groups[group_name].pos_y, level.var_e123480e7e5f8c26.groups[group_name].var_eb7e38a39768db91, level.var_e123480e7e5f8c26.groups[group_name].var_ca61c727deca1f5f);
    scripted_widgets::function_428b263004632f8(group_name, level.var_e123480e7e5f8c26.groups[group_name].var_c7641e5e0586c7d, level.var_e123480e7e5f8c26.groups[group_name].var_65fff9104f3f519b);
  }

  if(!isDefined(var_f86f7c975d39ed0a)) {
    var_f86f7c975d39ed0a = level.var_e123480e7e5f8c26.groups[group_name].var_5c80e4062754f359;
  }

  if(!scripted_widgets::function_be2e1c2559f8f915(group_name, var_2eb1c14eba0e87d6)) {
    scripted_widgets::function_2ac0ab23c4b54848(group_name, var_2eb1c14eba0e87d6, var_f86f7c975d39ed0a);
  }

  var_4739cab0f24a9960 = spawnStruct();
  var_4739cab0f24a9960.group = group_name;
  var_4739cab0f24a9960.prompt = var_2eb1c14eba0e87d6;
  item_index = scripted_widgets::function_186afd5afa926606(group_name, var_2eb1c14eba0e87d6);
  level.var_e123480e7e5f8c26.var_f42cc39dd523b479[item_index] = var_4739cab0f24a9960;
  fields = [];
  fields["locstring_index"] = getlocstringindex(var_81916649a7b1af22);
  fields["time"] = hold_time ?? 0;
  fields["clientside_input"] = istrue(clientside_input);
  fields["consume_input"] = istrue(consume_input);
  fields["keep_filled_when_full"] = istrue(var_5b3686cd77f24654);
  level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85[var_2eb1c14eba0e87d6] = spawnStruct();
  level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85[var_2eb1c14eba0e87d6].var_2417ec53195d7cf5 = var_2417ec53195d7cf5;
  scripted_widgets::function_7d1f65dbcfbe74ef(group_name, var_2eb1c14eba0e87d6, fields);
}

function function_fa225d23c28e88ef(group_name, var_2eb1c14eba0e87d6, text, hold_time, clientside_input, consume_input, var_5b3686cd77f24654) {
  if(isDefined(text)) {
    function_5c5ad6a09f7b291c(group_name, var_2eb1c14eba0e87d6, text);
  }

  if(isDefined(hold_time)) {
    function_5f47256bcc8c7afe(group_name, var_2eb1c14eba0e87d6, hold_time);
  }

  if(isDefined(clientside_input)) {
    function_6e113db1c0d0865c(group_name, var_2eb1c14eba0e87d6, clientside_input);
  }

  if(isDefined(consume_input)) {
    function_7d5e58df9b279a0(group_name, var_2eb1c14eba0e87d6, consume_input);
  }

  if(isDefined(var_5b3686cd77f24654)) {
    function_7d691b5b76589524(group_name, var_2eb1c14eba0e87d6, var_5b3686cd77f24654);
  }
}

function function_5c5ad6a09f7b291c(group_name, var_2eb1c14eba0e87d6, text) {
  scripted_widgets::function_97f1566c9c555e26(group_name, var_2eb1c14eba0e87d6, "locstring_index", getlocstringindex(text));
}

function function_5f47256bcc8c7afe(group_name, var_2eb1c14eba0e87d6, hold_time) {
  scripted_widgets::function_97f1566c9c555e26(group_name, var_2eb1c14eba0e87d6, "time", hold_time);
  scripted_widgets::function_dca70380626a41a4(group_name, var_2eb1c14eba0e87d6, gettime());
}

function function_6e113db1c0d0865c(group_name, var_2eb1c14eba0e87d6, clientside_input) {
  scripted_widgets::function_97f1566c9c555e26(group_name, var_2eb1c14eba0e87d6, "clientside_input", clientside_input);
}

function function_7d5e58df9b279a0(group_name, var_2eb1c14eba0e87d6, consume_input) {
  scripted_widgets::function_97f1566c9c555e26(group_name, var_2eb1c14eba0e87d6, "consume_input", consume_input);
}

function function_7d691b5b76589524(group_name, var_2eb1c14eba0e87d6, var_5b3686cd77f24654) {
  scripted_widgets::function_97f1566c9c555e26(group_name, var_2eb1c14eba0e87d6, "keep_filled_when_full", var_5b3686cd77f24654);
}

function function_36b405d8fbcb42f3(group_name, var_2eb1c14eba0e87d6, param_ref) {
  scripted_widgets::function_ca1923c3c73e56c5(group_name, var_2eb1c14eba0e87d6, param_ref);
}

function function_c0e385ffdc9787a7(group_name, var_2eb1c14eba0e87d6, var_29dbf8ef6ddbf4b9) {
  scripted_widgets::function_12e7d25479e189f9(group_name, var_2eb1c14eba0e87d6, var_29dbf8ef6ddbf4b9);
}

function function_a38bedc6160c624f(group_name, var_2eb1c14eba0e87d6) {
  scripted_widgets::function_dca70380626a41a4(group_name, var_2eb1c14eba0e87d6, gettime());
}

function function_994403d43e370193(group_name, var_2eb1c14eba0e87d6, var_c0748f9bb9134010 = 1) {
  group_name = tolower(group_name);
  var_2eb1c14eba0e87d6 = tolower(var_2eb1c14eba0e87d6);
  assert(isDefined(level.var_e123480e7e5f8c26) && isDefined(level.var_e123480e7e5f8c26.groups[group_name]), "<dev string:xbb>" + group_name + "<dev string:x83>");
  item_index = scripted_widgets::function_186afd5afa926606(group_name, var_2eb1c14eba0e87d6);

  if(isDefined(item_index)) {
    level.var_e123480e7e5f8c26.var_f42cc39dd523b479[item_index] = undefined;
    level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85[var_2eb1c14eba0e87d6] = undefined;
    scripted_widgets::function_4b04be614dc575bb(group_name, var_2eb1c14eba0e87d6, 1);

    if(var_c0748f9bb9134010) {
      if(level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85.size == 0) {
        scripted_widgets::function_66e5dda546037c3f(group_name);
      }
    }
  }
}

function function_b617ff476fdced43(group_name) {
  group_name = tolower(group_name);

  if(scripted_widgets::is_active(group_name)) {
    foreach(var_2eb1c14eba0e87d6, prompt in level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85) {
      function_994403d43e370193(group_name, var_2eb1c14eba0e87d6, 0);
    }
  }
}

function function_bd2f69e305737d06(group_name) {
  group_name = tolower(group_name);

  if(scripted_widgets::is_active(group_name)) {
    indices = [];

    foreach(index, data in level.var_e123480e7e5f8c26.var_f42cc39dd523b479) {
      if(data.group == group_name) {
        indices[indices.size] = index;
      }
    }

    foreach(index in indices) {
      level.var_e123480e7e5f8c26.var_f42cc39dd523b479[index] = undefined;
    }

    level.var_e123480e7e5f8c26.groups[group_name].var_57cd56f8f0227c85 = [];
    scripted_widgets::function_66e5dda546037c3f(group_name);
  }
}

function function_22d936c53dfaaffc(group_name, var_2eb1c14eba0e87d6) {
  return isDefined(scripted_widgets::function_186afd5afa926606(group_name, var_2eb1c14eba0e87d6));
}

function private success(var_238f1ab4b19a6eb) {
  var_4739cab0f24a9960 = level.var_e123480e7e5f8c26.var_f42cc39dd523b479[var_238f1ab4b19a6eb];
  assert(isDefined(var_238f1ab4b19a6eb));
  var_2417ec53195d7cf5 = level.var_e123480e7e5f8c26.groups[var_4739cab0f24a9960.group].var_57cd56f8f0227c85[var_4739cab0f24a9960.prompt].var_2417ec53195d7cf5;

  if(isDefined(var_2417ec53195d7cf5)) {
    self[[var_2417ec53195d7cf5]](var_4739cab0f24a9960.group, var_4739cab0f24a9960.prompt);
  }
}