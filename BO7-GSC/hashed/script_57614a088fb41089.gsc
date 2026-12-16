/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_57614a088fb41089.gsc
**********************************************/

#using scripts\common\scripted_widgets;
#using scripts\mp\flags;

#namespace namespace_4c5fce57fb970de0;

function player_init(player, widget_ref, widget_type, pos_x, pos_y) {
  assert(isDefined(player));

  if(!player scripted_widgets::is_active(widget_ref)) {
    player.objective_tracker = spawnStruct();
    player.objective_tracker.objectives = [];
    player.objective_tracker.widget_ref = widget_ref;
    player.objective_tracker.init_complete = 0;
    player scripted_widgets::create(widget_ref, widget_type);
  }

  player thread function_dac2da8ad8068bb2(widget_ref);
  player thread function_8c29da935b11608f(widget_ref, pos_x, pos_y);
  player thread function_cbf9b03ec62801d6();
}

function function_dac2da8ad8068bb2(widget_ref) {
  self endon(#"disconnect");
  player = self;

  if(!flags::gameflag("prematch_done")) {
    flags::gameflagwait("prematch_done");
  }

  player scripted_widgets::function_93b2788e05115648(widget_ref, "INIT");
  wait 1;

  if(isDefined(player) && isDefined(player.objective_tracker)) {
    player.objective_tracker.init_complete = 1;
  }
}

function function_8c29da935b11608f(widget_ref, pos_x, pos_y) {
  self endon(#"disconnect");

  if(!flags::gameflag("prematch_done")) {
    flags::gameflagwait("prematch_done");
  }

  wait 1;
  scripted_widgets::set_position(widget_ref, pos_x, pos_y, 0, 0);
}

function add_objective(uid, owner, owner_type, ui_key, is_completed, var_aea700887251125d) {
  assert(isDefined(self));
  assert(isDefined(ui_key));
  assert(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives));

  if(isDefined(self.objective_tracker.objectives[uid])) {
    println("<dev string:x24>" + uid + "<dev string:x54>");
    return;
  }

  objective = spawnStruct();
  objective.uid = uid;
  objective.owner = owner;
  objective.owner_type = owner_type;
  objective.ui_key = ui_key;
  objective.is_completed = is_completed;
  objective.var_d8701f2127d3c21e = 0;
  objective.var_aea700887251125d = var_aea700887251125d;
  self.objective_tracker.objectives[uid] = objective;
  queue_objective(uid);
}

function remove_objective(uid) {
  assert(isDefined(self));
  assert(isDefined(uid));

  if(!(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives))) {
    return;
  }

  var_b2282bce3c5831d8 = self.objective_tracker.objectives[uid];

  if(!isDefined(var_b2282bce3c5831d8)) {
    return;
  }

  self.objective_tracker.objectives[uid] = undefined;
}

function on_objective_complete(uid, is_successful) {
  assert(isDefined(self));
  assert(isDefined(uid));

  if(!(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives))) {
    return;
  }

  var_6348e34a2b7afee7 = self.objective_tracker.objectives[uid];

  if(!isDefined(var_6348e34a2b7afee7)) {
    return;
  }

  self.objective_tracker.objectives[uid].is_completed = 1;
  self.objective_tracker.objectives[uid].is_successful = is_successful;
}

function generate_uid(prefix) {
  if(!isDefined(level.objective_tracker)) {
    level.objective_tracker = spawnStruct();
    level.objective_tracker.next_uid_gen = 0;
  }

  uid = prefix + level.objective_tracker.next_uid_gen;
  level.objective_tracker.next_uid_gen++;
  return uid;
}

function function_5ed9e57658a48212() {
  assert(isDefined(self));

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.widget_ref)) {
    scripted_widgets::set_state(self.objective_tracker.widget_ref, "FADE_OUT");
    self.objective_tracker.active_uid = undefined;
    self.objective_tracker.active_completed = undefined;
    self.objective_tracker.var_6d4c835bb3019325 = 0.5;
  }
}

function function_cfd35a1d757761ed(uid, ui_key, is_completed, is_successful) {
  assert(isDefined(self));
  assert(isDefined(ui_key));
  assert(isDefined(is_completed));

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.widget_ref)) {
    function_21174b24aefef4ec(self);
    scripted_widgets::function_93b2788e05115648(self.objective_tracker.widget_ref, ui_key);
    new_state = "FADE_IN_INCOMPLETE";

    if(is_completed && isDefined(is_successful)) {
      new_state = is_successful ? "FADE_IN_SUCCESSFUL" : "FADE_IN_FAILURE";
    }

    scripted_widgets::set_state(self.objective_tracker.widget_ref, new_state);
    function_a3a1fa16a97eb576(self, uid);
    self.objective_tracker.active_uid = uid;
    self.objective_tracker.active_completed = is_completed;
    self.objective_tracker.var_6d4c835bb3019325 = 0.5;
  }
}

function function_29b375d839468101(uid, ui_key) {
  assert(isDefined(uid));
  assert(isDefined(ui_key));

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.widget_ref)) {
    function_21174b24aefef4ec(self);
    scripted_widgets::function_93b2788e05115648(self.objective_tracker.widget_ref, ui_key);
    scripted_widgets::set_state(self.objective_tracker.widget_ref, "SUB_OBJECTIVE_UPDATE");
    function_a3a1fa16a97eb576(self, uid);
    self.objective_tracker.active_uid = uid;
    self.objective_tracker.active_completed = 0;
    self.objective_tracker.var_6d4c835bb3019325 = level.framedurationseconds;
  }
}

function function_a119c385540b5a9b(is_successful) {
  assert(isDefined(self));

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.widget_ref)) {
    new_state = is_successful ? "INCOMPLETE_TO_SUCCESSFUL" : "INCOMPLETE_TO_FAILURE";
    scripted_widgets::set_state(self.objective_tracker.widget_ref, new_state);
  }

  if(isDefined(self.objective_tracker.active_uid)) {
    uid = self.objective_tracker.active_uid;
    thread function_401b96984a852635(uid, 2);
  }
}

function function_401b96984a852635(uid, var_ae86bda13a6d0c46) {
  transition_length = 0.5 * var_ae86bda13a6d0c46;
  wait transition_length;

  if(isDefined(self.objective_tracker) && isDefined(self.objective_tracker.objectives)) {
    obj = self.objective_tracker.objectives[uid];

    if(isDefined(obj)) {
      obj.var_d8701f2127d3c21e = 1;
    }
  }
}

function function_d729f2eef2556a1e(player, uid, totalcount) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      function_2ae383c790b33575(player, totalcount);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.counter_total = totalcount;
    objective.var_2ae383c790b33575 = 1;
  }
}

function private function_2ae383c790b33575(player, totalcount) {
  player setclientomnvar("obj_tracker_counter_set", totalcount);
}

function function_f4bb156700c51027(player, uid, progresscount) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    objective = player.objective_tracker.objectives[uid];
    objective.counter_progress = progresscount;

    if(player.objective_tracker.active_uid == uid) {
      function_d70b30513f6a5ffe(player, progresscount);
      return;
    }

    objective.var_d70b30513f6a5ffe = 1;
  }
}

function private function_d70b30513f6a5ffe(player, progresscount) {
  player setclientomnvar("obj_tracker_counter_update", progresscount);
}

function function_461cbbc7cf88bc2(player) {
  player setclientomnvar("obj_tracker_counter_set", -1);
  player setclientomnvar("obj_tracker_counter_update", -1);
}

function function_d320235367453cbc(player, uid, progress) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      function_5eaa01655a3db73d(player, progress);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.progress_bar = progress;
    objective.var_5eaa01655a3db73d = 1;
  }
}

function private function_5eaa01655a3db73d(player, progress) {
  player setclientomnvar("obj_tracker_progress_bar_update", progress);
}

function function_942b7b9f28e3acfa(player, uid, state) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      function_8ae0de56eee3e7b(player, state);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.progress_bar_state = state;
    objective.var_8ae0de56eee3e7b = 1;
  }
}

function private function_8ae0de56eee3e7b(player, state) {
  player setclientomnvar("obj_tracker_progress_bar_state", state);
}

function function_d6a164b1dad285cf(player, uid, show_bar) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      function_56582006c7836845(player, show_bar);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.progress_bar_show = show_bar;
    objective.var_7cf1115439777e78 = 1;
  }
}

function private function_56582006c7836845(player, show_bar) {
  player setclientomnvar("obj_tracker_progress_bar_show", show_bar);
}

function function_6e6adde71620d63f(player) {
  player setclientomnvar("obj_tracker_progress_bar_update", 0);
  player setclientomnvar("obj_tracker_progress_bar_show", 0);
  player setclientomnvar("obj_tracker_progress_bar_state", 0);
}

function function_95b90bc0cba3581a(player, uid, endtime) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      function_ba4add02a3d603a1(player, endtime);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.timer_end_time = endtime;
    objective.update_timer = 1;
  }
}

function function_ba4add02a3d603a1(player, endtime) {
  player setclientomnvar("obj_tracker_timer_end_time", endtime);
}

function function_24c9c13e9b7c5243(player) {
  player setclientomnvar("obj_tracker_timer_end_time", 0);
}

function function_28e98b5417e27068(player, uid, icon) {
  if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.objectives)) {
    if(player.objective_tracker.active_uid == uid) {
      update_icon(player, icon);
      return;
    }

    objective = player.objective_tracker.objectives[uid];
    objective.new_icon = icon;
    objective.update_icon = 1;
  }
}

function private update_icon(player, icon) {
  player setclientomnvar("obj_tracker_icon_update", icon);
}

function reset_icon(player) {
  player setclientomnvar("obj_tracker_icon_update", -1);
}

function function_a3a1fa16a97eb576(player, uid) {
  if(!isDefined(player.objective_tracker.objectives)) {
    return;
  }

  objective = player.objective_tracker.objectives[uid];

  if(isDefined(objective)) {
    if(objective.update_icon) {
      update_icon(player, objective.new_icon);
      objective.update_icon = 0;
    }

    if(objective.var_2ae383c790b33575 && isDefined(objective.counter_total)) {
      function_2ae383c790b33575(player, objective.counter_total);
      objective.var_2ae383c790b33575 = 0;
    }

    if(objective.var_d70b30513f6a5ffe && isDefined(objective.counter_progress)) {
      function_d70b30513f6a5ffe(player, objective.counter_progress);
      objective.var_d70b30513f6a5ffe = 0;
    }

    if(objective.var_5eaa01655a3db73d && isDefined(objective.progress_bar)) {
      function_5eaa01655a3db73d(player, objective.progress_bar);
      objective.var_5eaa01655a3db73d = 0;
    }

    if(objective.var_8ae0de56eee3e7b && isDefined(objective.progress_bar_state)) {
      function_8ae0de56eee3e7b(player, objective.progress_bar_state);
      objective.var_8ae0de56eee3e7b = 0;
    }

    if(objective.var_7cf1115439777e78) {
      function_56582006c7836845(player, objective.progress_bar_show);
      objective.var_7cf1115439777e78 = 0;
    }

    if(objective.update_timer && isDefined(objective.timer_end_time)) {
      function_ba4add02a3d603a1(player, objective.timer_end_time);
    }
  }
}

function function_21174b24aefef4ec(player) {
  reset_icon(player);
  function_6e6adde71620d63f(player);
}

function queue_objective(uid) {
  if(!isDefined(self.objective_tracker)) {
    return;
  }

  new_obj = spawnStruct();
  new_obj.uid = uid;

  if(!isDefined(self.objective_tracker.var_d221557854e18376)) {
    self.objective_tracker.var_d221557854e18376 = new_obj;
    self.objective_tracker.var_7d4ed9db62d50056 = new_obj;
    thread function_6136f3545f3db588();
    return;
  }

  old_tail = self.objective_tracker.var_7d4ed9db62d50056;
  old_tail.next_obj = new_obj;
  self.objective_tracker.var_7d4ed9db62d50056 = new_obj;
}

function function_6136f3545f3db588() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_e05e8c8a94789284");
  var_db3f15cc82d6d807 = level.framedurationseconds;

  while(isDefined(self.objective_tracker.var_d221557854e18376)) {
    if(self.objective_tracker.init_complete) {
      if(isDefined(self.objective_tracker.active_uid)) {
        active_uid = self.objective_tracker.active_uid;
        active_obj = self.objective_tracker.objectives[active_uid];

        if(active_obj.is_completed && active_obj.var_d8701f2127d3c21e) {
          wait 3;
          function_ab1f497286ea9cd5();
        }
      } else {
        function_ab1f497286ea9cd5();
      }
    }

    wait var_db3f15cc82d6d807;
  }

  self.objective_tracker.var_7d4ed9db62d50056 = undefined;
}

function function_ab1f497286ea9cd5() {
  obj = self.objective_tracker.var_d221557854e18376;
  self.objective_tracker.next_uid = obj.uid;
  self.objective_tracker.var_d221557854e18376 = obj.next_obj;
}

function clear_obj_queue() {
  self notify(#"hash_e05e8c8a94789284");
  next_obj = self.objective_tracker.var_d221557854e18376;

  while(isDefined(next_obj)) {
    current_obj = next_obj;
    next_obj = current_obj.next_obj;
    current_obj.next_obj = undefined;
  }

  self.objective_tracker.var_d221557854e18376 = undefined;
  self.objective_tracker.var_7d4ed9db62d50056 = undefined;
}

function private function_cbf9b03ec62801d6() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  player = self;

  while(true) {
    if(!isDefined(player)) {
      break;
    }

    if(isDefined(level.var_3e02e08d03cf84c6)) {
      player[[level.var_3e02e08d03cf84c6]]();
    }

    var_db3f15cc82d6d807 = level.framedurationseconds;

    if(isDefined(player.objective_tracker) && isDefined(player.objective_tracker.var_6d4c835bb3019325)) {
      var_db3f15cc82d6d807 = player.objective_tracker.var_6d4c835bb3019325;
    }

    wait var_db3f15cc82d6d807;
  }

  function_58f3f8f7651deb2a(player);
}

function function_58f3f8f7651deb2a(player) {
  if(isDefined(player) && isDefined(player.objective_tracker) && isDefined(player.objective_tracker.widget_ref)) {
    if(player scripted_widgets::is_active(player.objective_tracker.widget_ref)) {
      player scripted_widgets::destroy(player.objective_tracker.widget_ref);
    }

    player clear_obj_queue();
    player.objective_tracker = undefined;
  }
}