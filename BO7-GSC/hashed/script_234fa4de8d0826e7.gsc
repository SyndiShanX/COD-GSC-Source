/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_234fa4de8d0826e7.gsc
**********************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\utility;

#namespace progress_bar;

function create(widget_ref, var_3bf9c78e48b6679b = undefined, widget_asset = undefined, var_18c71bfbeb515737 = 0, default_str = undefined, param_str = "Default", var_7ab87fa8949e1ddc = 1) {
  assert(!scripted_widgets::is_active(widget_ref), "<dev string:x24>");
  fields = [];
  fields["progress_pct"] = var_18c71bfbeb515737;
  fields["locstring_index"] = getlocstringindex(default_str);

  if(!isDefined(var_3bf9c78e48b6679b)) {
    var_3bf9c78e48b6679b = {};
  }

  var_3bf9c78e48b6679b.ref = widget_ref;
  var_3bf9c78e48b6679b.param = param_str;

  if(!isDefined(widget_asset)) {
    widget_asset = scripted_widgets::function_652736891a41e948("scripted_widget_progressbar");
  }

  var_3bf9c78e48b6679b.fields = fields;
  scripted_widgets::create(widget_ref, widget_asset, var_3bf9c78e48b6679b, var_7ab87fa8949e1ddc);
  scripted_widgets::function_dd7a63eea5bde0dc(widget_ref, fields);

  if(var_3bf9c78e48b6679b.state) {
    waitframe();
  }

  function_ebce4cf44a0d0d0(widget_ref);
  thread utility::thread_on_notify("ProgressBarAnimFinished", &close, undefined, undefined, "scripted_widget_destroyed_" + widget_ref, widget_ref);
}

function function_cba379f6af7ebedc(widget_ref, var_3bf9c78e48b6679b, widget_asset = undefined, var_18c71bfbeb515737 = 0, default_str = undefined, param_str = "Default", var_7ab87fa8949e1ddc = 1) {
  assert(!scripted_widgets::is_active(widget_ref), "<dev string:x24>");
  assert(isstruct(var_3bf9c78e48b6679b));
  var_2f85a89b6879958d = var_3bf9c78e48b6679b.var_2f85a89b6879958d;
  assert(isstruct(var_2f85a89b6879958d));
  var_3bf9c78e48b6679b.ent = var_2f85a89b6879958d.ent;
  var_3bf9c78e48b6679b.anchor_type = var_2f85a89b6879958d.anchor_type;
  var_3bf9c78e48b6679b.remove_on_death = var_2f85a89b6879958d.remove_on_death;
  create(widget_ref, var_3bf9c78e48b6679b, widget_asset, var_18c71bfbeb515737, default_str, param_str, var_7ab87fa8949e1ddc);
}

function function_ebce4cf44a0d0d0(widget_ref) {
  assert(isDefined(widget_ref) && scripted_widgets::is_active(widget_ref), "<dev string:x5a>");
  function_b9a596735224ae42(widget_ref, "show");
}

function function_1283ea5d3ee10299(widget_ref, var_e2b3c2c64a7daca = 0) {
  assert(isDefined(widget_ref), "<dev string:x84>");

  if(scripted_widgets::is_active(widget_ref)) {
    scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "destroy_on_hide", var_e2b3c2c64a7daca);
    function_b9a596735224ae42(widget_ref, "hide");
  }
}

function function_b9a596735224ae42(widget_ref, var_f4a06fd1a045de35) {
  assert(isDefined(widget_ref) && scripted_widgets::is_active(widget_ref) && isstring(var_f4a06fd1a045de35), "<dev string:xa9>");
  scripted_widgets::set_state(widget_ref, var_f4a06fd1a045de35);
}

function function_c2b337c258c8a34(widget_ref, var_8c459ff43ea51888) {
  assert(isDefined(widget_ref), "<dev string:xe4>");

  if(scripted_widgets::is_active(widget_ref)) {
    scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "progress_pct", var_8c459ff43ea51888);
  }
}

function close(widget_ref) {
  assert(isDefined(widget_ref), "<dev string:x84>");

  if(scripted_widgets::is_active(widget_ref)) {
    thread scripted_widgets::destroy(widget_ref);
    self notify("scripted_widget_destroyed_" + widget_ref, widget_ref);
  }
}