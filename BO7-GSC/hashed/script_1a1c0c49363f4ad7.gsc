/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1a1c0c49363f4ad7.gsc
**********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_f3b4fe10122d0a0b;

function private autoexec __init__system__() {
  system::register(#"hash_4dd9600b2b948e5c", undefined, undefined, &post_main);
}

function private post_main() {
  if(!level.var_c339a4b8c7451a75) {
    return;
  }

  level.dev_activities = [];
  level.dev_buttons = [];
  function_ca19f4586d15946c(&sortbuttons);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24>" + "<dev string:x34>", "<dev string:x42>", &teleporthome, 0, 0);
  level thread function_69512290c8cdc1fb();
  level thread function_6de670d056af422b();
}

function private function_6de670d056af422b() {
  wait 1;
  var_1bd8b956bef44a34 = [];
  var_1bb6605d35670fbd = [];
  var_379ce6899ccef40a = utility::getStructArray("<dev string:x4f>", "<dev string:x66>");

  foreach(activitystruct in var_379ce6899ccef40a) {
    var_1bd8b956bef44a34[activitystruct.script_noteworthy] = 1;
  }

  foreach(activitystruct in level.dev_activities) {
    var_1bb6605d35670fbd[activitystruct.prefabstruct.script_noteworthy] = 1;
  }

  foreach(noteworthy, struct in var_1bd8b956bef44a34) {
    if(!isDefined(var_1bb6605d35670fbd[noteworthy])) {
      script::demoforcesre("<dev string:x71>" + noteworthy + "<dev string:x7b>");
    }
  }

  foreach(noteworthy, struct in var_1bb6605d35670fbd) {
    if(!isDefined(var_1bd8b956bef44a34[noteworthy])) {
      script::demoforcesre("<dev string:x71>" + noteworthy + "<dev string:x9d>");
    }
  }
}

function private function_69512290c8cdc1fb() {
  level waittill(#"prematch_started");

  foreach(activity in level.dev_activities) {
    if(activity.isactive && isDefined(activity.deactivatefunc)) {
      deactivateactivity(activity.name);
    }
  }
}

function private function_ca19f4586d15946c(sortfunc) {
  buttons = utility::getStructArray("<dev string:xc2>", "<dev string:x66>");

  if(buttons.size == 0) {
    return;
  }

  foreach(button in buttons) {
    button.script_model = getEnt(button.target, #targetname);
    button.hint_print = utility::getStruct(button.script_model.target, "<dev string:x66>");
    button.enabled = 0;
    button.script_model hide();
  }

  if(isDefined(sortfunc)) {
    level.dev_buttons = arraysort(buttons, undefined, sortfunc);
  } else {
    level.dev_buttons = buttons;
  }

  level thread function_759888fb4864dd53();
}

function private sortbuttons(button1, button2) {
  if(button1.origin[1] == button2.origin[1]) {
    return (button1.origin[0] > button2.origin[0]);
  }

  return button1.origin[1] > button2.origin[1];
}

function addactivity(activityname, prefabstruct, activatefunc, deactivatefunc) {
  assert(isDefined(activityname));
  assert(isDefined(prefabstruct));
  activity = spawnStruct();
  activity.name = activityname;
  activity.prefabstruct = prefabstruct;
  activity.activatefunc = activatefunc;
  activity.deactivatefunc = deactivatefunc;
  activity.isactive = 0;
  level.dev_activities[activity.name] = activity;
  activity setupdevgui();

  if(isDefined(activatefunc)) {
    togglebutton = activity function_470f3ff4c95494ea(&function_e2357b6f84fbe122, "<dev string:xc9>" + activityname);

    if(isDefined(togglebutton)) {
      activity.togglebutton = togglebutton;
    }
  }

  activity function_470f3ff4c95494ea(&function_dcf9a8096dd8e7b8, "<dev string:xd3>" + activityname);
}

function private setupdevgui() {
  activity = self;
  devgui::function_cd4e263c1f3018ae("<dev string:x24>" + activity.name + "<dev string:xe0>", "<dev string:xea>" + activity.name, &function_b64a34621af566c1, 0, level.dev_activities.size);

  if(isDefined(activity.activatefunc)) {
    devgui::function_cd4e263c1f3018ae("<dev string:x24>" + activity.name + "<dev string:x103>", "<dev string:x10d>" + activity.name, &function_b65fdd6876c32b01, 0, level.dev_activities.size);
  } else {
    activity.isactive = 1;
  }

  if(isDefined(activity.deactivatefunc)) {
    devgui::function_cd4e263c1f3018ae("<dev string:x24>" + activity.name + "<dev string:x126>", "<dev string:x132>" + activity.name, &function_eeaaf9f65dbeeae4, 0, level.dev_activities.size);
  }
}

function private teleporthome() {
  player = level.players[0];
  tplocation = getgroundposition((0, 0, 0), 10) + (0, 0, 10);
  player setOrigin(tplocation);
}

function private function_b64a34621af566c1(args) {
  function_f2739edfc21e6202(args[0]);
}

function private function_f2739edfc21e6202(activityname) {
  player = level.players[0];
  activity = level.dev_activities[activityname];
  tplocation = getgroundposition(activity.prefabstruct.origin, 10) + (0, 0, 10);
  player setOrigin(tplocation);
}

function private function_b65fdd6876c32b01(args) {
  activateactivity(args[0]);
}

function private activateactivity(activityname) {
  activity = level.dev_activities[activityname];

  if(activity.isactive) {
    iprintlnbold("<dev string:x14d>");
    return;
  }

  activity.isactive = 1;

  if(isDefined(activity.activatefunc)) {
    activity thread[[activity.activatefunc]]();
  }

  if(isDefined(activity.togglebutton)) {
    if(isDefined(activity.deactivatefunc)) {
      activity.togglebutton.hint_string = "<dev string:x168>" + activityname;
      return;
    }

    activity.togglebutton.hint_string = "<dev string:x174>";
  }
}

function private function_eeaaf9f65dbeeae4(args) {
  deactivateactivity(args[0]);
}

function private deactivateactivity(activityname) {
  activity = level.dev_activities[activityname];

  if(!activity.isactive) {
    iprintlnbold("<dev string:x175>");
    return;
  }

  activity.isactive = 0;

  if(isDefined(activity.deactivatefunc)) {
    activity thread[[activity.deactivatefunc]]();
  }

  if(isDefined(activity.togglebutton)) {
    activity.togglebutton.hint_string = "<dev string:xc9>" + activityname;
  }
}

function private function_470f3ff4c95494ea(callbackfunc, hintstring) {
  activity = self;

  if(!isDefined(level.dev_buttons)) {
    script::demoforcesre("<dev string:x192>");
    return;
  }

  for(index = 0; index < level.dev_buttons.size; index++) {
    button = level.dev_buttons[index];

    if(button.enabled) {
      continue;
    }

    button.enabled = 1;
    button.script_model show();
    button.hint_string = hintstring;
    button.script_model.activity_name = activity.name;
    interaction::register_interact(button.script_model, 64, callbackfunc);
    return button;
  }

  script::demoforcesre("<dev string:x1b0>");
}

function private function_e2357b6f84fbe122(player) {
  activityname = self.activity_name;
  activity = level.dev_activities[activityname];

  if(activity.isactive && isDefined(activity.deactivatefunc)) {
    deactivateactivity(activityname);
    return;
  }

  if(!activity.isactive) {
    activateactivity(activityname);
  }
}

function private function_dcf9a8096dd8e7b8(player) {
  activityname = self.activity_name;
  activity = level.dev_activities[activityname];

  if(activity.isactive) {
    function_f2739edfc21e6202(activityname);
  }
}

function private function_759888fb4864dd53() {
  if(!isDefined(level.dev_buttons)) {
    script::demoforcesre("<dev string:x192>");
    return;
  }

  level endon(#"game_ended");

  while(true) {
    waitframe();

    if(!isDefined(level.players[0])) {
      continue;
    }

    foreach(button in level.dev_buttons) {
      if(!button.enabled) {
        continue;
      }

      dist = distancesquared(level.players[0].origin, button.hint_print.origin);

      if(dist > 1440000) {
        continue;
      }

      alpha = 1 - math::normalize_value(720000, 1440000, dist);
      print3d(button.hint_print.origin, button.hint_string, (1, 1, 1), alpha, 0.4);
    }
  }
}

# /