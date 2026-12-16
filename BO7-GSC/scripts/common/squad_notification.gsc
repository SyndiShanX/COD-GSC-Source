/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\squad_notification.gsc
*************************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\utility;

#namespace squad_notification;

function create(widget_ref, widget_asset = undefined, var_9a9b67dc9cb62ec1 = 0, var_3bf9c78e48b6679b = undefined, default_str = undefined, param_str, use_game_clock = 1, auto_expire = 1, var_7ab87fa8949e1ddc = 1) {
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
    widget_asset = scripted_widgets::function_652736891a41e948("scripted_widget_squad_notification");
  }

  var_3bf9c78e48b6679b.fields = fields;
  scripted_widgets::create(widget_ref, widget_asset, var_3bf9c78e48b6679b, var_7ab87fa8949e1ddc);
  scripted_widgets::function_dd7a63eea5bde0dc(widget_ref, fields);

  if(var_9a9b67dc9cb62ec1 != 0) {
    utility::delaythread(var_9a9b67dc9cb62ec1, &close, widget_ref);
  }

  thread utility::thread_on_notify("NotificationAnimFinished", &close, undefined, undefined, "scripted_widget_destroyed_" + widget_ref, widget_ref);
}

function update_message(widget_ref, message_str) {
  assert(isDefined(widget_ref), "<dev string:x60>");
  assert(scripted_widgets::is_active(widget_ref), "<dev string:x85>");
  assert(isDefined(message_str), "<dev string:xc1>");
  thread scripted_widgets::function_f15c5dfb6c0f57c7(widget_ref, "message_locstring_index", getlocstringindex(message_str));
}

function close(widget_ref) {
  assert(isDefined(widget_ref), "<dev string:x60>");

  if(scripted_widgets::is_active(widget_ref)) {
    thread scripted_widgets::destroy(widget_ref);
    self notify("scripted_widget_destroyed_" + widget_ref, widget_ref);
  }
}