/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\altimeter_display.gsc
************************************************/

#using scripts\common\callbacks;
#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\utility;

#namespace altimeter_display;

function private autoexec __init__system__() {
  system::register(#"altimeter_display", undefined, undefined, &post_main);
}

function private post_main() {
  level.var_fcad5e0ef71703df = spawnStruct();
  level.var_fcad5e0ef71703df.widget = "scripted_widget_altimeter_display";
  level.var_fcad5e0ef71703df.max_altitude = getdvarint(@ "hash_fe20258d02514d15", 24000);
  level.var_fcad5e0ef71703df.var_acd6678d79f63b7c = getdvarint(@ "hash_d85cc4333a3f09a6", 650);
  level.var_fcad5e0ef71703df.behavior = getDvar(@ "hash_3b82645eb9b54d11", "default");
  callback::add(#"player_spawned", &onplayerspawned);

  if(isDefined(level.players)) {
    foreach(player in level.players) {
      player thread function_692ad3a7a1d089da();
    }
  }
}

function function_6904759fef4a96fb(widget) {
  level.var_fcad5e0ef71703df.widget = widget;
}

function function_77020c73a5a70a0a(var_dc3be236543f1358) {
  level.var_fcad5e0ef71703df.max_altitude = var_dc3be236543f1358;
}

function function_894503ac1667338e(var_dc3be236543f1358) {
  level.var_fcad5e0ef71703df.var_acd6678d79f63b7c = var_dc3be236543f1358;
}

function private function_692ad3a7a1d089da() {
  self notify(#"hash_a6f48bc925d84021");
  self endon(#"hash_a6f48bc925d84021");

  switch (level.var_fcad5e0ef71703df.behavior) {
    case #"hash_7038dec66d8275be":
      function_32e2d6ba0a26e128();
      break;
    case #"hash_3f250fdff8bc69ff":
      function_c2d6840a0116e87d();
      break;
  }
}

function private function_32e2d6ba0a26e128() {
  self endon(#"death_or_disconnect");

  if(self.var_482fb8532e651312) {
    return;
  }

  self.var_482fb8532e651312 = 1;

  while(true) {
    self waittill(#"skydive_beginfreefall");
    scripted_widgets::create("altimeter", level.var_fcad5e0ef71703df.widget);
    fields = [];
    fields["sea_height"] = level.var_fcad5e0ef71703df.var_acd6678d79f63b7c;
    fields["max_altitude"] = level.var_fcad5e0ef71703df.max_altitude;
    scripted_widgets::function_dd7a63eea5bde0dc("altimeter", fields, 1);
    utility::waittill_any("skydive_end", "last_stand_enter");
    scripted_widgets::destroy("altimeter");
    waitframe();
  }
}

function private function_c2d6840a0116e87d() {
  self endon(#"disconnect");

  while(true) {
    self waittill(#"skydive_beginfreefall");
    scripted_widgets::create("altimeter", level.var_fcad5e0ef71703df.widget);
    fields = [];
    fields["sea_height"] = level.var_fcad5e0ef71703df.var_acd6678d79f63b7c;
    fields["max_altitude"] = level.var_fcad5e0ef71703df.max_altitude;
    scripted_widgets::function_dd7a63eea5bde0dc("altimeter", fields, 1);

    while(true) {
      result = utility::waittill_any_return("skydive_end", "last_stand_enter", "death", "skydive_interrupt");

      if(result == "skydive_end" || result == "skydive_interrupt") {
        waitframe();

        if(self isinfreefall()) {
          continue;
        }
      }

      break;
    }

    scripted_widgets::destroy("altimeter");
  }
}

function private onplayerspawned(params) {
  thread function_692ad3a7a1d089da();
}