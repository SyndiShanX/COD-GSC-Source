/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2970fb89f0b66550.gsc
**********************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\utility;

#namespace countdown_timer;

function create(widget_ref, widget_asset = undefined, var_9a9b67dc9cb62ec1 = 0, var_3bf9c78e48b6679b = undefined, default_str = undefined, param_str, use_game_clock = 1, auto_expire = 1, var_7ab87fa8949e1ddc = 0) {
  assert(isthreaded() || !var_7ab87fa8949e1ddc);
  assert(!scripted_widgets::is_active(widget_ref), "<dev string:x24>");
  fields = [];
  fields["message_locstring_index"] = getlocstringindex(default_str);
  fields["countdown"] = var_9a9b67dc9cb62ec1;
  fields["use_game_clock"] = use_game_clock;
  fields["auto_expire"] = auto_expire;

  if(!isDefined(var_3bf9c78e48b6679b)) {
    var_3bf9c78e48b6679b = {};
  }

  var_3bf9c78e48b6679b.ref = widget_ref;

  if(!isDefined(widget_asset)) {
    widget_asset = scripted_widgets::function_652736891a41e948("scripted_widget_countdown_timer");
  }

  var_3bf9c78e48b6679b.fields = fields;
  var_3bf9c78e48b6679b.position = {
    #vertical_anchor: 0, #horizontal_anchor: 1, #top: 120, #left: 0
  };
  scripted_widgets::create(widget_ref, widget_asset, var_3bf9c78e48b6679b, var_7ab87fa8949e1ddc);
  scripted_widgets::function_dd7a63eea5bde0dc(widget_ref, fields);

  if(var_9a9b67dc9cb62ec1 != 0) {
    utility::delaythread(var_9a9b67dc9cb62ec1, &close, widget_ref);
  }

  thread utility::thread_on_notify("NotificationAnimFinished", &close, undefined, undefined, "scripted_widget_destroyed_" + widget_ref, widget_ref);
}

function update_message(widget_ref, message_str) {
  assert(isDefined(widget_ref), "<dev string:x5d>");
  assert(scripted_widgets::is_active(widget_ref), "<dev string:x82>");
  assert(isDefined(message_str), "<dev string:xbb>");
  thread scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "message_locstring_index", getlocstringindex(message_str));
}

function update_countdown(widget_ref, countdown) {
  assert(isDefined(widget_ref), "<dev string:xe6>");
  assert(scripted_widgets::is_active(widget_ref), "<dev string:x82>");
  assert(isDefined(countdown), "<dev string:xe6>");
  thread scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "countdown", countdown);
}

function close(widget_ref) {
  assert(isDefined(widget_ref), "<dev string:x5d>");

  if(scripted_widgets::is_active(widget_ref)) {
    thread scripted_widgets::destroy(widget_ref);
    self notify("scripted_widget_destroyed_" + widget_ref, widget_ref);
  }
}