/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\interactive_notes.gsc
************************************************/

#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_69f464ded04255f4;

function private autoexec __init__system__() {
  system::register(#"interactive_note", undefined, &init, undefined);
}

function private init() {
  if(!getDvar(@ "hash_47192afdab9964dd", 1)) {
    return;
  }

  scriptable::scriptable_addusedcallbackbypart("note_interaction", &function_4e290d29dbffab1b);
  level.var_69f464ded04255f4 = {
    #cooldowns: []
  };
}

function function_161a77b257f274c8(ref, scriptable, variant, fields) {
  return {
    #fields: fields, #variant: variant, #scriptable: scriptable, #ref: ref
  };
}

function function_79180503ed9990c3(note_data, var_b0fc73f446201e4d) {
  if(function_cf59dd75c3cf9638()) {
    return;
  }

  level.var_69f464ded04255f4.cooldown[self getentitynumber()] = gettime() + 1000;
  thread function_261d6427468274fd(note_data, var_b0fc73f446201e4d);
}

function private function_261d6427468274fd(note_data, var_b0fc73f446201e4d) {
  self endon(#"disconnect");

  if(scripted_widgets::is_active("interactive_note")) {
    function_212ff2f2d8ff59ef();
  }

  widget = scripted_widgets::function_8871b3ec93b79cd0("scripted_widget_interactive_note", note_data.ref);

  if(!widget) {
    assertmsg("<dev string:x24>" + "<dev string:x4a>" + "<dev string:x7c>" + "<dev string:x9d>" + note_data.ref);
    return;
  }

  position = note_data.position ?? {
    #vertical_anchor: 1, #horizontal_anchor: 1, #top: 0, #left: 0
  };
  widget_struct = {
    #position: position, #param: note_data.variant
  };
  scripted_widgets::create("interactive_note", widget, widget_struct, 1);

  if(!scripted_widgets::is_active("interactive_note")) {
    return;
  }

  if(note_data.fields) {
    scripted_widgets::function_dd7a63eea5bde0dc("interactive_note", note_data.fields, 1);
  }

  if(var_b0fc73f446201e4d) {
    thread function_3975a25a5a990478(var_b0fc73f446201e4d);
  }

  utility::waittill_any_ents(self, "close_interactive_note", self, "death", self, "last_stand_enter", level, "game_ended");
  params = {
    #player: self, #note_data: note_data
  };
  level callback::callback(#"hash_192d68b28556705b", params);
  scripted_widgets::destroy("interactive_note");
}

function function_212ff2f2d8ff59ef() {
  scripted_widgets::destroy("interactive_note");
}

function function_304f3f70fc5fed72(data, origin, angles) {
  assert(data, "<dev string:x9f>" + "<dev string:xbd>");
  assert(data.ref, "<dev string:x9f>" + "<dev string:xf1>");

  if(!isDefined(data.scriptable)) {
    data.scriptable = "interactive_note_default";
  }

  note = spawnscriptable(data.scriptable, origin, angles);
  note.note_data = data;
  note.note_data.var_c5f9b0d439edc84c = note;
  return note;
}

function function_b7cdebfdcdda364d(struct) {
  note_data = {
    #variant: struct.variant ?? struct.script_string, #scriptable: struct.scriptable ?? struct.script_label, #ref: struct.ref ?? struct.script_noteworthy
  };
  return function_304f3f70fc5fed72(note_data, struct.origin, struct.angles);
}

function function_9f7caaa88c34fab2(struct_array) {
  var_de6b3c6973be9bae = [];

  foreach(struct in struct_array) {
    var_de6b3c6973be9bae[var_de6b3c6973be9bae.size] = function_b7cdebfdcdda364d(struct);
  }

  return var_de6b3c6973be9bae;
}

function private function_4e290d29dbffab1b(instance, part, state, player, bautouse, usestring) {
  assert(instance.note_data, "<dev string:x124>" + "<dev string:x148>" + instance getscriptableindex() + "<dev string:x170>");

  if(player function_cf59dd75c3cf9638()) {
    return;
  }

  level.var_69f464ded04255f4.cooldown[player getentitynumber()] = gettime() + 1000;
  player thread function_eb6cebe3853dec50(instance);
}

function private function_eb6cebe3853dec50(instance) {
  level endon(#"game_ended");
  instance endon(#"death");
  self endon(#"disconnect");
  instance callback::callback(#"hash_bb5e3173acd63b2", {
    #player: self, #instance: instance
  });
  instance disablescriptableplayeruse(self);
  function_261d6427468274fd(instance.note_data, instance.origin);
  instance enablescriptableplayeruse(self);
}

function private function_3975a25a5a990478(var_b0fc73f446201e4d) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"close_interactive_note");
  var_a185081f0f647800 = 40000;

  do {
    wait 0.5;

    if(distance2dsquared(var_b0fc73f446201e4d, self.origin) > var_a185081f0f647800) {
      self notify(#"close_interactive_note");
      wait 1;
    }
  }
  while(scripted_widgets::is_active("interactive_note"));
}

function private function_cf59dd75c3cf9638() {
  var_dc63e8ad4522b6f7 = level.var_69f464ded04255f4.cooldown[self getentitynumber()] ?? -1;
  return gettime() < var_dc63e8ad4522b6f7;
}