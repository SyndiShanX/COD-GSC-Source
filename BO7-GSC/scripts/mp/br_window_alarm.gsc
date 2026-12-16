/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br_window_alarm.gsc
******************************************/

#using script_614a6922f8440723;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace br_window_alarm;

function init() {
  if(!getdvarint(@ "hash_7a7e37d9ccf3bff4", 1)) {
    return;
  }

  thread function_c8311d7edf14de1e();
}

function function_c8311d7edf14de1e() {
  level endon(#"game_ended");
  level.alarmwindows = utility::getStructArray("alarmmanager", "script_noteworthy");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  wait 1;

  foreach(alarm in level.alarmwindows) {
    alarm.active = 0;
    alarm.glass = getglass(alarm.target);
    stickers = getentitylessscriptablearray(alarm.target, #targetname);

    if(stickers.size > 0) {
      assert(stickers.size == 1, "<dev string:x24>" + alarm.origin + "<dev string:x37>");
      alarm.sticker = stickers[0];

      if(isDefined(alarm.sticker)) {
        alarm.sticker setscriptablepartstate("base", "visible");
      }
    }
  }

  thread windowwatcher();
}

function windowwatcher() {
  level endon(#"game_ended");

  if(!isDefined(level.var_1b7719e8fe46996d)) {
    level.var_1b7719e8fe46996d = spawn("script_origin", (0, 0, 0));
  }

  while(true) {
    level waittill(#"glass_destroyed", glassid);

    foreach(alarm in level.alarmwindows) {
      if(alarm.glass == glassid) {
        if(isDefined(alarm.sticker)) {
          alarm.sticker setscriptablepartstate("base", "destroyed");
          level.var_1b7719e8fe46996d.orgin = alarm.sticker.origin;
          event::event_broadcast_generic("cover_blown", alarm.sticker.origin, 2500, level.var_1b7719e8fe46996d);
          level.var_1b7719e8fe46996d.orgin = (0, 0, 0);
        }

        if(!alarm.active) {
          dlog_recordevent("dlog_event_br_window_alarm", ["window_x", alarm.origin[0], "window_y", alarm.origin[1], "window_z", alarm.origin[2]]);
        }
      }
    }
  }
}