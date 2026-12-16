/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\hints.gsc
**************************************/

#using script_24f7ed44210ca8cc;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace hints;

function private autoexec __init__system__() {
  system::register(#"hints", undefined, undefined, &post_main);
}

function private post_main() {
  thread function_41eb373df87d8740();
}

function private function_86101f3788ceeafc(hint_widget) {
  level.hint_widget = hint_widget;
  data = getscriptbundle(hint_widget);
  assert(isDefined(data), "<dev string:x24>");
  data.hints = [];

  foreach(param in data.parameters) {
    foreach(property in param.properties) {
      if(property.variant_object.property == "object_data") {
        data.hints[param.name] = getscriptbundle(property.variant_object.value);
        break;
      }
    }
  }

  level.var_39a77d876305c3fd = data;
}

function private function_41eb373df87d8740() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515", 0) != 0) {
    return;
  }

  level utility::flag_wait("scripted_widgets_initialized");
  utility::registersharedfunc(#"hint", #"add", &hint_add);
  utility::registersharedfunc(#"hint", #"add_action", &function_bf21c68949c57fc2);
  utility::registersharedfunc(#"hint", #"add_simple", &function_877f39954b831832);
  utility::registersharedfunc(#"hint", #"add_wait", &function_4ae9e6dd3ec8f429);
  utility::registersharedfunc(#"hint", #"hash_2b2f91f1c8e68e05", &function_61801f33a20df1e);
  utility::registersharedfunc(#"hint", #"hash_cd4214fe09883c15", &function_16f7a983ce97090e);
  utility::registersharedfunc(#"hint", #"close", &hint_close);
  utility::registersharedfunc(#"hint", #"exists", &function_533aee2a5b9d381c);
  utility::registersharedfunc(#"hint", #"hash_699371aca60fb099", &function_65fbb185a26a030a);
  ui::lui_registercallback("hint_interact", &hint_interact);
  level utility::flag_set("hints_initialized");
}

function private hint_interact(val) {
  if(isDefined(self.hints.interacts[val - 1]) && isDefined(self.hints.interacts[val - 1].script_notify)) {
    self notify(self.hints.interacts[val - 1].script_notify);
  }
}

function private function_ca00e47a0e5ea19a() {
  assert(isPlayer(self), "<dev string:xbc>");

  if(!isDefined(self.hints)) {
    self.hints = {};
    self.hints.hint_queue = [];
    self.hints.hint_ref = undefined;
    self.hints.hint_paused = 0;
    self.hints.var_29d124a5685cb31a = 0;
  }
}

function private function_945609119c130b08(hint_ref, var_d7141974df312f3f) {
  hint_widget = undefined;

  if(isstring(var_d7141974df312f3f)) {
    hint_widget = hashcat(%"scriptedwidget:", var_d7141974df312f3f);
  } else {
    hint_widget = scripted_widgets::function_652736891a41e948("scripted_widget_hints");
  }

  if(isDefined(hint_widget)) {
    data = getscriptbundle(hint_widget);

    if(isDefined(data.parameters)) {
      foreach(param in data.parameters) {
        if(param.name == hint_ref) {
          foreach(property in param.properties) {
            if(property.variant_object.property == "object_data") {
              return getscriptbundle(property.variant_object.value);
            }
          }
        }
      }
    }
  }
}

function private function_65fbb185a26a030a() {
  return self.hints.hint_ref;
}

function private skip_tutorial(hint_ref, var_d7141974df312f3f) {
  object_data = function_945609119c130b08(hint_ref, var_d7141974df312f3f);

  if(isDefined(object_data.interactions)) {
    foreach(interaction in object_data.interactions) {
      if(isDefined(interaction.script_notify)) {
        self notify(interaction.script_notify);
      }
    }
  }

  self notify(hint_ref + "_closed");

  if(!isDefined(self.hints.hint_ref) || self.hints.hint_ref == hint_ref) {
    self notify(#"hint_close");
  }
}

function is_tutorial(hint_ref, var_d7141974df312f3f) {
  object_data = function_945609119c130b08(hint_ref, var_d7141974df312f3f);
  return isDefined(object_data) && object_data.istutorial;
}

function function_ccd82ecebe5d387e(anchor_ent, widget_ref, hint_widget = "scripted_widget_in_world_marker_tutorial", var_456ea898b596081 = "scripted_widget_anchor_overhead_clamped_ingame_tutorial", var_f46cf98aad6ca911, show_distance = 1, var_b121a4e17461c746 = "Default", var_b13fe88850c3f2fc, var_e71dfd313bcd065b) {
  assert(isent(anchor_ent), "<dev string:xf1>");
  assert(isstring(widget_ref), "<dev string:x129>");
  self endon(#"death_or_disconnect");
  self endon("scripted_widget_destroyed_" + widget_ref);
  level utility::flag_wait("hints_initialized");
  widget_struct = {
    #param: var_b121a4e17461c746
  };

  if(isDefined(var_b13fe88850c3f2fc)) {
    assert(isstring(var_b13fe88850c3f2fc), "<dev string:x165>");
    widget_struct.state = var_b13fe88850c3f2fc;
  }

  scripted_widgets::anchored_add(anchor_ent, widget_ref, hint_widget, var_456ea898b596081, widget_struct);
  fields = [];
  fields["show_distance"] = show_distance;

  if(isDefined(var_f46cf98aad6ca911)) {
    fields["locstring_index"] = getlocstringindex(var_f46cf98aad6ca911);
  }

  scripted_widgets::function_f67a7797f3301a25(anchor_ent, widget_ref, fields);

  if(isDefined(var_e71dfd313bcd065b)) {
    self endon("scripted_widget_destroyed_" + widget_ref);
    utility::waittill_string(var_e71dfd313bcd065b, anchor_ent);
    thread function_ed0d5d94e69d96f9(anchor_ent, widget_ref);
  }
}

function function_ed0d5d94e69d96f9(anchor_ent, widget_ref) {
  assert(isent(anchor_ent), "<dev string:xf1>");
  assert(isstring(widget_ref), "<dev string:x129>");

  if(scripted_widgets::function_8e4f996b7b8fdf86(anchor_ent, widget_ref)) {
    scripted_widgets::anchored_remove(anchor_ent, widget_ref);
  }
}

function hint_add(hint_ref, timeout, breakfunc, var_8415fdcba87f23bf, var_3610044c43c692e8 = 1, var_d7141974df312f3f, var_56862b32cbaa568f = 1, var_32b66f982832950e, var_75cd5d826f93b64c) {
  self endon(#"death_or_disconnect");

  if(!isPlayer(self)) {
    return;
  }

  level utility::flag_wait("hints_initialized");
  is_tutorial = is_tutorial(hint_ref, var_d7141974df312f3f);

  if(is_tutorial && utility::callsharedfunc(#"game", #"getplayerprofiledata", "tutorialsEnabled") != 1) {
    utility::delaythread(level.framedurationseconds, &skip_tutorial, hint_ref, var_d7141974df312f3f);
    return;
  }

  if(!var_56862b32cbaa568f && utility::callsharedfunc(#"save", #"hash_2a5f8046c389a769", hint_ref)) {
    utility::delaythread(level.framedurationseconds, &skip_tutorial, hint_ref, var_d7141974df312f3f);
    return;
  }

  function_ca00e47a0e5ea19a();

  if(!function_7d3145f64c6bcd53(hint_ref)) {
    return;
  }

  self notify(#"hint_add");

  if(isDefined(self.hints.hint_ref) || self.hints.hint_paused || scripted_widgets::is_active("hint_display")) {
    next_hint = spawnStruct();
    next_hint.hint_ref = hint_ref;
    next_hint.timeout = timeout;
    next_hint.breakfunc = breakfunc;
    next_hint.var_8415fdcba87f23bf = var_8415fdcba87f23bf;
    next_hint.var_3610044c43c692e8 = var_3610044c43c692e8;
    next_hint.var_3bbac79e46a5f9c7 = var_32b66f982832950e;
    next_hint.var_75cd5d826f93b64c = var_75cd5d826f93b64c;

    if(is_tutorial && !is_tutorial(self.hints.hint_ref)) {
      self.hints.hint_queue = arraycombine([next_hint], self.hints.hint_queue);
      hint_close(undefined, 1);
    } else {
      self.hints.hint_queue[self.hints.hint_queue.size] = next_hint;
    }

    return;
  }

  hint_open(hint_ref, timeout, breakfunc, var_8415fdcba87f23bf, var_3610044c43c692e8, var_d7141974df312f3f, var_32b66f982832950e, var_75cd5d826f93b64c);
}

function private function_7d3145f64c6bcd53(hint_ref) {
  if(self.hints.hint_ref == hint_ref || self.hints.hiding_hint == hint_ref) {
    return false;
  }

  foreach(hint_data in self.hints.hint_queue) {
    if(hint_data.hint_ref == hint_ref) {
      return false;
    }
  }

  return true;
}

function function_4ae9e6dd3ec8f429(hint_ref, timeout, breakfunc, var_8415fdcba87f23bf, var_3610044c43c692e8, var_d7141974df312f3f, var_56862b32cbaa568f, var_32b66f982832950e, var_75cd5d826f93b64c) {
  thread hint_add(hint_ref, timeout, breakfunc, var_8415fdcba87f23bf, var_3610044c43c692e8, var_d7141974df312f3f, var_56862b32cbaa568f, var_32b66f982832950e, var_75cd5d826f93b64c);
  self waittill(hint_ref + "_closed");
}

function private function_d792d6ae3ac16678(hint_ref, var_f8b58c3acd8b5fe1, timeout = 0, breakfunc, var_8415fdcba87f23bf, delay = 0, var_3610044c43c692e8 = 1, var_8af000a92aab4e85 = 0, var_56862b32cbaa568f = 1, var_75cd5d826f93b64c) {
  assert(isDefined(hint_ref));
  self endon(#"death_or_disconnect");

  if(!isPlayer(self)) {
    return;
  }

  level utility::flag_wait("hints_initialized");

  if(!var_56862b32cbaa568f && utility::callsharedfunc(#"save", #"hash_2a5f8046c389a769", hint_ref)) {
    return;
  }

  function_ca00e47a0e5ea19a();

  if(!function_7d3145f64c6bcd53(hint_ref)) {
    return;
  }

  self notify(#"hint_add");

  if(!var_8af000a92aab4e85 && (isDefined(self.hints.hint_ref) || self.hints.hint_paused || scripted_widgets::is_active("hint_display"))) {
    next_hint = spawnStruct();
    next_hint.hint_ref = hint_ref;
    next_hint.var_f8b58c3acd8b5fe1 = var_f8b58c3acd8b5fe1;
    next_hint.timeout = timeout;
    next_hint.breakfunc = breakfunc;
    next_hint.var_8415fdcba87f23bf = var_8415fdcba87f23bf;
    next_hint.delay = delay;
    next_hint.var_8af000a92aab4e85 = var_8af000a92aab4e85;
    next_hint.var_3610044c43c692e8 = var_3610044c43c692e8;
    next_hint.var_75cd5d826f93b64c = var_75cd5d826f93b64c;

    if(is_tutorial(hint_ref) && !is_tutorial(self.hints.hint_ref)) {
      self.hints.hint_queue = arraycombine([next_hint], self.hints.hint_queue);
      hint_close(undefined, 1);
    } else {
      self.hints.hint_queue[self.hints.hint_queue.size] = next_hint;
    }

    return;
  }

  function_710bc0365e6dfe7b(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_8af000a92aab4e85, var_75cd5d826f93b64c);
}

function function_bf21c68949c57fc2(hint_ref, var_f8b58c3acd8b5fe1, timeout = 0, breakfunc, var_8415fdcba87f23bf, delay = 0, var_3610044c43c692e8 = 1, var_56862b32cbaa568f = 1, var_75cd5d826f93b64c) {
  if(is_tutorial(hint_ref) && utility::callsharedfunc(#"game", #"getplayerprofiledata", "tutorialsEnabled") != 1) {
    utility::delaythread(level.framedurationseconds, &skip_tutorial, hint_ref);
    return;
  }

  if(!var_56862b32cbaa568f && utility::callsharedfunc(#"save", #"hash_2a5f8046c389a769", hint_ref)) {
    utility::delaythread(level.framedurationseconds, &skip_tutorial, hint_ref);
    return;
  }

  function_d792d6ae3ac16678(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, 1, var_56862b32cbaa568f, var_75cd5d826f93b64c);
}

function function_61801f33a20df1e(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_56862b32cbaa568f, var_75cd5d826f93b64c) {
  self endon(#"death_or_disconnect");
  thread function_bf21c68949c57fc2(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_56862b32cbaa568f, var_75cd5d826f93b64c);
  self waittill(hint_ref + "_closed");
}

function function_877f39954b831832(hint_ref, var_f8b58c3acd8b5fe1, timeout = 0, breakfunc, var_8415fdcba87f23bf, delay = 0, var_3610044c43c692e8 = 1, var_56862b32cbaa568f = 1, var_75cd5d826f93b64c) {
  function_d792d6ae3ac16678(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, 0, var_56862b32cbaa568f, var_75cd5d826f93b64c);
}

function function_16f7a983ce97090e(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_56862b32cbaa568f, var_8af000a92aab4e85, var_75cd5d826f93b64c) {
  self endon(#"death_or_disconnect");
  thread function_d792d6ae3ac16678(hint_ref, var_f8b58c3acd8b5fe1, timeout, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_8af000a92aab4e85, var_56862b32cbaa568f, var_75cd5d826f93b64c);
  self waittill(hint_ref + "_closed");
}

function function_533aee2a5b9d381c(hint_ref, var_d7141974df312f3f) {
  hint_widget = var_d7141974df312f3f ?? scripted_widgets::function_652736891a41e948("scripted_widget_hints");

  if(!isDefined(hint_widget) || !scripted_widgets::function_6e3fc5b0297a7c73(hint_widget)) {
    return false;
  }

  return isDefined(scripted_widgets::function_ddfaaede7a78e56f(hint_widget, hint_ref));
}

function private function_710bc0365e6dfe7b(hint_ref, var_f8b58c3acd8b5fe1, timeout = 0, breakfunc, var_8415fdcba87f23bf, delay, var_3610044c43c692e8, var_8af000a92aab4e85, var_75cd5d826f93b64c) {
  self endon(#"death_or_disconnect");

  if(!isPlayer(self)) {
    return;
  }

  if(scripted_widgets::is_active("hint_display")) {
    scripted_widgets::destroy("hint_display");
  }

  var_2f6b643608a5943e = scripted_widgets::function_652736891a41e948("scripted_widget_hint_toasts");
  assert(isDefined(var_2f6b643608a5943e));
  level.hint_widget = var_2f6b643608a5943e;
  scripted_widgets::create("hint_display", level.hint_widget, {
    #var_75cd5d826f93b64c: var_75cd5d826f93b64c
  });
  scripted_widgets::set_position("hint_display", 0, 0, 3, 3, 0);
  scripted_widgets::set_priority("hint_display", 6);
  scripted_widgets::function_dd7a63eea5bde0dc("hint_display", function_6c37d920a4852e01(var_f8b58c3acd8b5fe1), 1);

  if(var_8af000a92aab4e85) {
    scripted_widgets::set_state("hint_display", "Center");
    waitframe();
  }

  if(delay > 0) {
    wait delay;
  }

  thread function_b4903116e38229a9();
  hint_show();
  function_ca00e47a0e5ea19a();
  self.hints.hint_ref = hint_ref;
  self notify(self.hints.hint_ref + "_shown");

  if(isDefined(var_8415fdcba87f23bf)) {
    thread function_b59c40b5f8e749f3(var_8415fdcba87f23bf, var_3610044c43c692e8);
  }

  if(isDefined(breakfunc)) {
    thread function_4b1b294d8ae2254f(breakfunc, var_3610044c43c692e8);
  }

  if(timeout > 0) {
    thread function_925823e98eeebda0(timeout, var_3610044c43c692e8);
  }

  thread remove_on_death();
}

function private function_b59c40b5f8e749f3(notify_str, var_3610044c43c692e8 = 1) {
  self endon(#"death_or_disconnect");
  self endon(#"hint_close");
  self waittill(notify_str);
  thread hint_close(undefined, !var_3610044c43c692e8);
}

function private function_b4903116e38229a9() {
  self notify(#"hash_b93774729f0428cc");
  self endon(#"hash_b93774729f0428cc");
  self endon(#"death_or_disconnect");
  self endon(#"hint_close");

  while(true) {
    ret = utility::waittill_any_return("hint_close_anim_complete", "hint_close_request");

    if(ret == "hint_close_anim_complete") {
      if(self.hints.hiding_hint == self.hints.hint_ref) {
        thread hint_close(undefined, 1);
      }

      continue;
    }

    thread hint_close(self.hints.hint_ref, 0);
  }
}

function private hint_open(hint_ref, timeout, breakfunc, var_8415fdcba87f23bf, var_3610044c43c692e8, var_d7141974df312f3f, var_32b66f982832950e, var_75cd5d826f93b64c) {
  if(isstring(var_d7141974df312f3f)) {
    function_86101f3788ceeafc(hashcat(%"scriptedwidget:", var_d7141974df312f3f));
  } else {
    hint_widget = scripted_widgets::function_652736891a41e948("scripted_widget_hints");
    assert(isDefined(hint_widget));
    function_86101f3788ceeafc(hint_widget);
  }

  widgetstruct = spawnStruct();
  widgetstruct.param = hint_ref;
  widgetstruct.var_75cd5d826f93b64c = var_75cd5d826f93b64c;
  assert(isDefined(hint_ref));

  foreach(param in level.var_39a77d876305c3fd.parameters) {
    if(param.name == hint_ref) {
      foreach(property in param.properties) {
        if(property.variant_object.property == "object_data") {
          object_data = getscriptbundle(property.variant_object.value);
          widgetstruct.object_data = object_data;
          break;
        }
      }

      break;
    }
  }

  if(isDefined(var_32b66f982832950e)) {
    namespace_2e2cfc2d2aa907c8::hide("hint_display", var_32b66f982832950e);
  }

  if(scripted_widgets::is_active("hint_display")) {
    scripted_widgets::destroy("hint_display");
  }

  scripted_widgets::create("hint_display", level.hint_widget, widgetstruct);
  scripted_widgets::set_position("hint_display", 0, 0, 3, 3, 0);

  if(widgetstruct.object_data.hideshud) {
    val::set("hint_display", "cg_drawcrosshair", 0);
    val::set("hint_display", "show_hud", 0);
  }

  scripted_widgets::set_priority("hint_display", 6);

  if(isDefined(timeout)) {
    assert(isnumber(timeout), "<dev string:x1a7>");
    var_60efc17b5ee22a19 = [];
    var_60efc17b5ee22a19["timer"] = timeout;
    scripted_widgets::function_dd7a63eea5bde0dc("hint_display", var_60efc17b5ee22a19, 1);
  }

  thread function_b4903116e38229a9();
  hint_show();
  self.hints.hint_ref = hint_ref;

  if(isDefined(self.hints.hint_ref)) {
    self notify(self.hints.hint_ref + "_shown");
  }

  if(isDefined(widgetstruct.object_data)) {
    if(widgetstruct.object_data.timescale < 0) {
      self.hints.var_29d124a5685cb31a = 1;
      utility::script_func("slowmo_managed_start", "campaign_hints", widgetstruct.object_data.timescale, 0);
    }

    if(isDefined(widgetstruct.object_data.var_bc665452d45e800)) {
      val::set("hint_display", "allow_movement", 0);
      val::set("hint_display", "freezecontrols_allowlook", 1);
    }

    self.hints.interacts = widgetstruct.object_data.interactions;
  }

  if(isDefined(var_8415fdcba87f23bf)) {
    thread function_b59c40b5f8e749f3(var_8415fdcba87f23bf, var_3610044c43c692e8);
  }

  if(isDefined(breakfunc)) {
    thread function_4b1b294d8ae2254f(breakfunc, var_3610044c43c692e8);
  }

  if(isDefined(timeout)) {
    thread function_925823e98eeebda0(timeout, var_3610044c43c692e8);
  }

  thread remove_on_death();
}

function hint_show() {
  if(scripted_widgets::is_active("hint_display")) {
    scripted_widgets::set_state("hint_display", "show");
  }
}

function hint_hide() {
  if(scripted_widgets::is_active("hint_display")) {
    self.hints.hiding_hint = self.hints.hint_ref;
    scripted_widgets::set_state("hint_display", "hide");
  }
}

function hint_close(hint_ref = undefined, immediate = 0) {
  self endon(#"death_or_disconnect");
  var_baa8539be035760e = !isDefined(hint_ref) || hint_ref == self.hints.hint_ref;

  if(!immediate && var_baa8539be035760e) {
    hint_hide();
    return;
  }

  if(var_baa8539be035760e) {
    self.hints.hiding_hint = undefined;

    if(self.hints.var_29d124a5685cb31a) {
      utility::script_func("slowmo_managed_end", "campaign_hints", 0);
      self.hints.var_29d124a5685cb31a = 0;
    }

    val::reset_all("hint_display");
    namespace_2e2cfc2d2aa907c8::reset("hint_display");
    self notify(#"hint_close");

    while(self.hints.hint_paused) {
      waitframe();
    }

    if(isDefined(self.hints)) {
      if(isDefined(self.hints.hint_ref)) {
        thread utility::callsharedfunc(#"save", #"hash_5cd3f51ee0e4154d", self.hints.hint_ref, 1);
        self notify(self.hints.hint_ref + "_closed");
        self.hints.hint_ref = undefined;
      }

      while(self.hints.hint_queue.size > 0) {
        next_hint = self.hints.hint_queue[0];
        self.hints.hint_queue[0] = undefined;
        function_cdc669dbc8ea2101(self.hints.hint_queue);

        if(isDefined(next_hint.var_f8b58c3acd8b5fe1)) {
          if(!isDefined(next_hint.breakfunc) || !self[[next_hint.breakfunc]]()) {
            thread function_710bc0365e6dfe7b(next_hint.hint_ref, next_hint.var_f8b58c3acd8b5fe1, next_hint.timeout, next_hint.breakfunc, next_hint.var_8415fdcba87f23bf, next_hint.delay, next_hint.var_3610044c43c692e8, next_hint.var_8af000a92aab4e85, next_hint.var_75cd5d826f93b64c);
            return;
          }

          continue;
        }

        if(!isDefined(next_hint.breakfunc) || !self[[next_hint.breakfunc]]()) {
          thread hint_open(next_hint.hint_ref, next_hint.timeout, next_hint.breakfunc, next_hint.var_8415fdcba87f23bf, next_hint.var_3610044c43c692e8, next_hint.var_3bbac79e46a5f9c7, next_hint.var_75cd5d826f93b64c);
          return;
        }
      }
    }

    hint_remove();
    return;
  }

  if(isDefined(self.hints) && isDefined(self.hints.hint_queue)) {
    foreach(index, hint_data in self.hints.hint_queue) {
      if(hint_data.hint_ref == hint_ref) {
        self.hints.hint_queue[index] = undefined;

        if(isint(index)) {
          function_cdc669dbc8ea2101(self.hints.hint_queue);
        }
      }
    }
  }
}

function function_4b1b294d8ae2254f(breakfunc, var_37de315baedf1d52 = 1) {
  self endon(#"hint_close");

  while(!self[[breakfunc]]() || self.hints.hint_paused) {
    waitframe();
  }

  thread hint_close(undefined, !var_37de315baedf1d52);
}

function function_925823e98eeebda0(timeout, var_8320670775ba614f = 1) {
  self endon(#"death");
  self endon(#"disconnect");
  self endon(#"hint_close");
  start_time = gettime();
  wait timeout;

  while(self.hints.hint_paused) {
    waitframe();
  }

  if(self.hints.var_a73ab3000e70a2d3 >= start_time) {
    thread function_925823e98eeebda0(timeout - (self.hints.var_a73ab3000e70a2d3 - start_time) / 1000);
    return;
  }

  thread hint_close(undefined, !var_8320670775ba614f);
}

function function_540b8ac4f8df4381() {
  self.hints.hint_paused = 1;
  self.hints.var_a73ab3000e70a2d3 = gettime();
  thread hint_hide();
}

function function_b6967c830f20e097() {
  self.hints.hint_paused = 0;

  if(scripted_widgets::is_active("hint_display")) {
    thread hint_show();
    return;
  }

  if(level.hint_queue.size > 0) {
    next_hint = self.hints.hint_queue[0];
    thread hint_open(next_hint.hint_ref, next_hint.timeout, next_hint.breakfunc);
    self.hints.hint_queue[0] = undefined;
    function_cdc669dbc8ea2101(self.hints.hint_queue);
  }
}

function private hint_remove() {
  if(scripted_widgets::is_active("hint_display")) {
    self.hints = undefined;
    scripted_widgets::destroy("hint_display");
  }
}

function private function_6c37d920a4852e01(var_b7239d5c34ce200c) {
  fields = [];
  fields["title_locstring_index"] = getlocstringindex(var_b7239d5c34ce200c);
  return fields;
}

function private remove_on_death() {
  self endon(#"disconnect");
  self endon(#"hint_close");
  self waittill(#"death");
  thread hint_remove();
}