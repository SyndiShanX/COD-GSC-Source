/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\puzzles\signal_detected.gsc
******************************************************/

#using scripts\common\scripted_widgets;
#using scripts\common\system;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;

#namespace signal_detected;

function private autoexec __init__system__() {
  system::register(#"signal_detected", undefined, undefined, &post_main);
}

function private post_main() {
  thread function_45bb5c583d42309e();
}

function private function_45bb5c583d42309e() {
  level utility::flag_wait("scripted_widgets_initialized");
  ui::lui_registercallback("radio_signal_shutdown", &function_3e1bbc677e7c0c3d);
  utility::registersharedfunc(#"signal_detected", #"hash_1ae6fdae3354a581", &function_28583b66db6888fa);
}

function function_231a968cab7a192(volume, signal_entity, param_name, close_callback) {
  level utility::flag_wait("scripted_widgets_initialized");

  if(!(isDefined(volume) && isDefined(signal_entity))) {
    return;
  }

  dataobj = spawnStruct();
  dataobj.volume = volume;
  dataobj.entity = signal_entity;
  dataobj.entitynum = signal_entity getentitynumber();
  dataobj.paramname = param_name ?? "default";
  dataobj.closecallback = close_callback;
  thread process_radio_signal_volume(dataobj);
}

function private process_radio_signal_volume(dataobj) {
  dataobj.volume notify(#"hash_da9086ca45cf190a");
  dataobj.volume endon(#"hash_da9086ca45cf190a");
  dataobj.volume endon(#"death");
  dataobj.volume endon(#"hash_5439439816cac36b");

  while(true) {
    dataobj.volume waittill(#"trigger");
    function_d4dbb5e5d8c11346(dataobj.entity, dataobj.entitynum, dataobj.closecallback, dataobj.paramname);
    self.radio_signal.volume = dataobj.volume;

    while(self istouching(dataobj.volume)) {
      waitframe();
    }

    function_2e256c6096415eee(dataobj);
  }
}

function private function_2e256c6096415eee(dataobj) {
  if(!scripted_widgets::is_active("signal_detector")) {
    return;
  }

  if(self.radio_signal.active_entity == dataobj.entitynum) {
    function_6e7cf6b0c0eed20b();
  }
}

function function_d4dbb5e5d8c11346(entity, entitynum, close_callback, paramname = "default", x_pos = 0, y_pos = 220, var_ad70c81d92acf52a = 0, var_836592ea605f628 = undefined, totaldistance = 0) {
  assert(isDefined(entitynum));

  if(scripted_widgets::is_active("signal_detector")) {
    self.radio_signal.close_callback = close_callback;
    function_984ac9cd66664c5d(entity, entitynum, var_ad70c81d92acf52a, totaldistance);
    return;
  }

  self.radio_signal = spawnStruct();
  self.radio_signal.close_callback = close_callback;
  self.radio_signal.entity = entity;
  self.radio_signal.entitynum = entitynum;
  self.radio_signal.var_836592ea605f628 = var_836592ea605f628;
  scripted_widgets::create("signal_detector", "scripted_widget_signal_detected");
  scripted_widgets::function_93b2788e05115648("signal_detector", paramname);
  function_984ac9cd66664c5d(entity, entitynum, var_ad70c81d92acf52a, totaldistance);
  scripted_widgets::set_position("signal_detector", x_pos, y_pos, 1, 0);

  if(entity && var_836592ea605f628 && soundexists(var_836592ea605f628)) {
    entity playLoopSound(var_836592ea605f628);
  }
}

function function_984ac9cd66664c5d(entity, entitynum, var_ad70c81d92acf52a = 0, totaldistance = 0) {
  assert(scripted_widgets::is_active("<dev string:x24>"));
  self.radio_signal.var_2c7a98fc728c2d18 = entity;
  self.radio_signal.active_entity = entitynum;
  scripted_widgets::function_f15c5dfb6c0f57c7("signal_detector", "signal_source_entity", entitynum);
  scripted_widgets::function_f15c5dfb6c0f57c7("signal_detector", "pause_intro", var_ad70c81d92acf52a);
  scripted_widgets::function_f15c5dfb6c0f57c7("signal_detector", "total_distance", totaldistance);
  scripted_widgets::function_f8f9d6824872c8e9("signal_detector", gettime());
}

function function_6e7cf6b0c0eed20b() {
  assert(scripted_widgets::is_active("<dev string:x24>"));
  scripted_widgets::function_f15c5dfb6c0f57c7("signal_detector", "begin_shutdown", 1);
  scripted_widgets::function_f8f9d6824872c8e9("signal_detector", gettime());
}

function function_48415cae811f7edb() {
  assert(scripted_widgets::is_active("<dev string:x24>"));
  scripted_widgets::function_f15c5dfb6c0f57c7("signal_detector", "pause_intro", 0);
  scripted_widgets::function_f8f9d6824872c8e9("signal_detector", gettime());
}

function function_28583b66db6888fa() {
  if(isDefined(self.radio_signal)) {
    if(isDefined(self.radio_signal.volume)) {
      self.radio_signal.volume delete();
    }

    function_3e1bbc677e7c0c3d();
  }
}

function function_3e1bbc677e7c0c3d(value) {
  if(isDefined(self.radio_signal) && isDefined(self.radio_signal.close_callback)) {
    self thread[[self.radio_signal.close_callback]]();
  }

  if(self.radio_signal.volume) {
    self.radio_signal.volume notify(#"hash_5439439816cac36b");
  }

  if(self.radio_signal.var_2c7a98fc728c2d18 && self.radio_signal.var_836592ea605f628) {
    self.radio_signal.var_2c7a98fc728c2d18 stoploopsound();
  }

  scripted_widgets::destroy("signal_detector");
  self.radio_signal = undefined;
}

function function_8a1ab9c1bb59bbd3() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"exit");
  radio_data = self.radio_data;

  while(true) {
    self waittill(#"trigger", ent);
    ent_id = ent getentitynumber();

    if(isDefined(radio_data.registered_players[ent_id])) {
      continue;
    }

    if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
      continue;
    }

    if(ent vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant) && !radio_data.var_286e7d6a5be684cd || arraycontains(radio_data.var_286e7d6a5be684cd, occupant)) {
          occupant_id = occupant getentitynumber();

          if(isDefined(radio_data.registered_players[occupant_id])) {
            continue;
          }

          radio_data.registered_players[occupant_id] = occupant;
          occupant function_d4dbb5e5d8c11346(radio_data.entity, radio_data.entitynum, radio_data.closecallback, radio_data.paramname, radio_data.x_pos, radio_data.y_pos, radio_data.var_ad70c81d92acf52a, radio_data.var_836592ea605f628, radio_data.totaldistance);
          occupant.radio_signal.volume = radio_data.volume;
          occupant thread function_a8ec49fcca492f96(radio_data);
        }
      }

      continue;
    }

    if(!radio_data.var_286e7d6a5be684cd || arraycontains(radio_data.var_286e7d6a5be684cd, ent)) {
      radio_data.registered_players[ent_id] = ent;
      ent function_d4dbb5e5d8c11346(radio_data.entity, radio_data.entitynum, radio_data.closecallback, radio_data.paramname, radio_data.x_pos, radio_data.y_pos, radio_data.var_ad70c81d92acf52a, radio_data.var_836592ea605f628, radio_data.totaldistance);
      ent.radio_signal.volume = radio_data.volume;
      ent thread function_a8ec49fcca492f96(radio_data);
    }
  }
}

function private function_a8ec49fcca492f96(radio_data) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  radio_data.volume endon(#"death");
  radio_data.volume endon(#"exit");

  while(isalive(self)) {
    if(!self istouching(radio_data.volume)) {
      break;
    }

    waitframe();
  }

  function_7f6a5401c8944cbb(radio_data);
}

function private function_7f6a5401c8944cbb(radio_data) {
  if(self) {
    radio_data.registered_players[self getentitynumber()] = undefined;
    function_2e256c6096415eee(radio_data);
  }
}

function function_2a42495ec4a0ee34() {
  radio_data = self.radio_data;
  radio_data.var_ad70c81d92acf52a = 0;

  foreach(player in radio_data.registered_players) {
    player function_48415cae811f7edb();
  }
}