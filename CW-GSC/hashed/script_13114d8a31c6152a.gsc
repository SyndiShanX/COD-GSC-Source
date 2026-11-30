/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_13114d8a31c6152a.gsc
***********************************************/

#using script_35ae72be7b4fec10;
#using scripts\core_common\math_shared;

#namespace promptlist;

function addprompt(var_e11b5b56) {
  if(!isDefined(level.var_f9c1d7d5)) {
    level.var_f9c1d7d5 = [];
  }

  level.var_f9c1d7d5[level.var_f9c1d7d5.size] = var_e11b5b56;

  if(!scripted_widgets::exists(#"promptlist")) {
    scripted_widgets::create(#"promptlist", #"hash_33da613c2715b7bb");
    scripted_widgets::set_priority(#"promptlist", 999);
    scripted_widgets::function_d3c3e5c3(#"promptlist", [#"interactive_map", #"dialog_tree", #"computer"]);
  }

  scripted_widgets::function_9ade1d9b(#"promptlist", #"ishorizontal", 1, 1);
  scripted_widgets::function_f2a9266(#"promptlist", level.var_f9c1d7d5.size, "ContentLine", var_e11b5b56, undefined, 1);
}

function function_abdf062(var_5a95d718, var_144abf82) {
  if(isDefined(level.var_f9c1d7d5)) {
    var_5a95d718 = math::clamp(var_5a95d718, 0, level.var_f9c1d7d5.size - 1);
    arrayinsert(level.var_f9c1d7d5, var_144abf82, var_5a95d718);

    for(i = var_5a95d718; i < level.var_f9c1d7d5.size; i++) {
      scripted_widgets::function_f2a9266(#"promptlist", i + 1, "ContentLine", level.var_f9c1d7d5[i], undefined, 1);
    }

    return;
  }

  addprompt(var_144abf82);
}

function clearprompt(var_88e62a80, var_6262df45) {
  if(isDefined(var_6262df45)) {
    scripted_widgets::function_f2a9266(#"promptlist", var_88e62a80 + 1, "ContentLine", var_6262df45);
    return;
  }

  scripted_widgets::function_7239e030(#"promptlist", var_88e62a80 + 1);
  arrayremoveindex(level.var_f9c1d7d5, var_88e62a80);
}

function function_295a2a9e(var_e11b5b56) {
  if(!isDefined(level.var_f9c1d7d5)) {
    return 0;
  }

  return isinarray(level.var_f9c1d7d5, var_e11b5b56);
}

function function_f7362969(var_a5a2c782, do_hide = 1) {
  if(do_hide) {
    scripted_widgets::hide_widgets(var_a5a2c782, #"promptlist");
    return;
  }

  scripted_widgets::function_f96376c5(var_a5a2c782);
}

function clearlist() {
  if(scripted_widgets::exists(#"promptlist")) {
    if(level.var_f9c1d7d5.size > 0) {
      for(i = 1; i < level.var_f9c1d7d5.size + 1; i++) {
        scripted_widgets::function_f2a9266(#"promptlist", i, "ContentLine", #"");
      }
    }
  }
}

function removelist() {
  clearlist();

  if(scripted_widgets::exists(#"promptlist")) {
    level.var_f9c1d7d5 = undefined;
    scripted_widgets::remove(#"promptlist");
  }
}