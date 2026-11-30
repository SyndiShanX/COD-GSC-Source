/***********************************************
 * Decompiled by Ate47 and Edited by SyndiShanX
 * Script: hashed\script_7d712f77ab8d0c16.gsc
***********************************************/

#using scripts\core_common\array_shared;
#using scripts\core_common\callbacks_shared;
#using scripts\core_common\flag_shared;
#using scripts\core_common\gameobjects_shared;
#using scripts\core_common\influencers_shared;
#using scripts\core_common\math_shared;
#using scripts\core_common\struct;
#using scripts\core_common\system_shared;
#using scripts\core_common\util_shared;

#namespace spawning;

function function_a860c440(var_ef54e156) {
  level.var_c99a6ece = var_ef54e156;
}

function spawnpoint_debug() {
  a_spawnlists = getspawnlists();
  index = 0;

  foreach(s_list in a_spawnlists) {
    adddebugcommand("<dev string:x38>" + s_list + "<dev string:x66>" + index + "<dev string:x88>");
    index++;
  }

  adddebugcommand("<dev string:x38>" + "<dev string:x8d>" + "<dev string:x94>");
  adddebugcommand("<dev string:xba>");
  adddebugcommand("<dev string:x11c>");

  while(true) {
    spawnsystem_debug_command = getdvarstring(#"spawnsystem_debug_command");

    switch (spawnsystem_debug_command) {
      case #"next_best":
        selectedplayerindex = getdvarint(#"spawnsystem_debug_current_player", 0);

        foreach(player in level.players) {
          if(player getentitynumber() == selectedplayerindex) {
            selectedplayer = player;
            break;
          }
        }

        if(!isDefined(selectedplayer)) {
          continue;
        }

        point_team = selectedplayer.pers[#"team"];
        influencer_team = selectedplayer.pers[#"team"];
        vis_team_mask = util::getotherteamsmask(selectedplayer.pers[#"team"]);
        nextbestspawnpoint = getbestspawnpoint(point_team, influencer_team, vis_team_mask, selectedplayer, 0);
        selectedplayer setOrigin(nextbestspawnpoint[#"origin"]);
        selectedplayer setplayerangles(nextbestspawnpoint[#"angles"]);
        break;
      case #"refresh":
        level flag::set(#"spawnpoints_dirty");
        break;
    }

    setDvar(#"spawnsystem_debug_command", "<dev string:x175>");
    wait 0.5;
  }
}

function function_df47057f(team, label, var_2f64048d, spawnpoints) {
  if(!spawnpoints.size) {
    return;
  }

  var_2e980658 = spawnStruct();
  var_2e980658.name = label + var_2f64048d;
  var_2e980658.spawns = spawnpoints;

  if(!isDefined(level.spawninspection.dataset)) {
    level.spawninspection.dataset = [];
  } else if(!isarray(level.spawninspection.dataset)) {
    level.spawninspection.dataset = array(level.spawninspection.dataset);
  }

  level.spawninspection.dataset[level.spawninspection.dataset.size] = var_2e980658;
}

function function_25e7711a(list_type, team, label, var_2f64048d) {
  spawnpoints = getspawnpoints(list_type, team);
  function_df47057f(team, label, var_2f64048d, spawnpoints);
}

function function_48a6b85() {
  level endon(#"hash_47f3d9a9e91670d1");
  self endon(#"disconnect");
  dpad_left = 0;
  dpad_right = 0;
  dpad_up = 0;
  dpad_down = 0;

  if(!isDefined(level.spawninspection)) {
    level.spawninspection = spawnStruct();
    level.spawninspection.dataset = [];
    var_975467b9 = "<dev string:x179>";
    function_25e7711a("<dev string:x18d>", #"none", var_975467b9, "<dev string:x19c>");

    foreach(team, team_name in level.teams) {
      function_25e7711a("<dev string:x18d>", team, var_975467b9, team_name);
    }

    var_96a18257 = "<dev string:x1a4>";

    foreach(team, team_name in level.teams) {
      function_25e7711a("<dev string:x1b7>", team, var_96a18257, team_name);
    }

    if(isDefined(level.var_c99a6ece)) {
      [[level.var_c99a6ece]]();
    }
  }

  level.spawninspection.teamfilter = "<dev string:x1c6>";
  level.spawninspection.currentsetindex = 0;
  level.spawninspection.currentspawnindex = 0;
  updateplayerposition = 0;

  while(true) {
    self setactionslot(3, "<dev string:x175>");
    self setactionslot(4, "<dev string:x175>");

    if(!dpad_up && (self buttonPressed("<dev string:x1ce>") || self buttonPressed("<dev string:x1d9>"))) {
      level.spawninspection.currentsetindex++;

      if(level.spawninspection.currentsetindex >= level.spawninspection.dataset.size) {
        level.spawninspection.currentsetindex = 0;
      }

      level.spawninspection.currentspawnindex = 0;
      dpad_up = 1;
      updateplayerposition = 1;
    } else if(!self buttonPressed("<dev string:x1ce>") || self buttonPressed("<dev string:x1d9>")) {
      dpad_up = 0;
    }

    if(!dpad_down && (self buttonPressed("<dev string:x1e4>") || self buttonPressed("<dev string:x1f1>"))) {
      level.spawninspection.currentsetindex--;

      if(level.spawninspection.currentsetindex < 0) {
        level.spawninspection.currentsetindex = level.spawninspection.dataset.size - 1;
      }

      level.spawninspection.currentspawnindex = 0;
      updateplayerposition = 1;
      dpad_down = 1;
    } else if(!self buttonPressed("<dev string:x1e4>") || self buttonPressed("<dev string:x1f1>")) {
      dpad_down = 0;
    }

    if(!dpad_left && (self buttonPressed("<dev string:x1fe>") || self buttonPressed("<dev string:x20b>"))) {
      while(true) {
        level.spawninspection.currentspawnindex--;

        if(level.spawninspection.currentspawnindex < 0) {
          level.spawninspection.currentspawnindex = level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns.size - 1;
        }

        if(!is_true(level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns[level.spawninspection.currentspawnindex].ct)) {
          break;
        }
      }

      updateplayerposition = 1;
      dpad_left = 1;
    } else if(!self buttonPressed("<dev string:x1fe>") || self buttonPressed("<dev string:x20b>")) {
      dpad_left = 0;
    }

    if(!dpad_right && (self buttonPressed("<dev string:x218>") || self buttonPressed("<dev string:x226>"))) {
      while(true) {
        level.spawninspection.currentspawnindex++;

        if(level.spawninspection.currentspawnindex >= level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns.size) {
          level.spawninspection.currentspawnindex = 0;
        }

        if(!is_true(level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns[level.spawninspection.currentspawnindex].ct)) {
          break;
        }
      }

      updateplayerposition = 1;
      dpad_right = 1;
    } else if(!self buttonPressed("<dev string:x218>") || self buttonPressed("<dev string:x226>")) {
      dpad_right = 0;
    }

    if(updateplayerposition && level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns.size > 0) {
      origin = level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns[level.spawninspection.currentspawnindex].origin;
      angles = level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns[level.spawninspection.currentspawnindex].angles;
      println("<dev string:x234>" + level.spawninspection.dataset[level.spawninspection.currentsetindex].name);
      self setOrigin(origin);
      self setplayerangles(angles);
      updateplayerposition = 0;
    }

    debug2dtext((100, 750, 0), "<dev string:x257>" + level.spawninspection.dataset[level.spawninspection.currentsetindex].name, (1, 0, 0));
    debug2dtext((100, 800, 0), "<dev string:x264>" + string(level.spawninspection.currentspawnindex) + "<dev string:x26f>" + string(level.spawninspection.dataset[level.spawninspection.currentsetindex].spawns.size), (1, 0, 0));
    waitframe(1);
  }
}

function devgui_spawn_think() {
  self notify(#"devgui_spawn_think");
  self endon(#"devgui_spawn_think");
  self endon(#"disconnect");
  dpad_left = 0;
  dpad_right = 0;
  dpad_up = 0;
  dpad_down = 0;

  for(;;) {
    self setactionslot(3, "<dev string:x175>");
    self setactionslot(4, "<dev string:x175>");

    if(!dpad_left && (self buttonPressed("<dev string:x1fe>") || self buttonPressed("<dev string:x20b>"))) {
      setDvar(#"scr_playerwarp", "<dev string:x27b>");
      dpad_left = 1;
    } else if(!self buttonPressed("<dev string:x1fe>") || self buttonPressed("<dev string:x20b>")) {
      dpad_left = 0;
    }

    if(!dpad_right && (self buttonPressed("<dev string:x218>") || self buttonPressed("<dev string:x226>"))) {
      setDvar(#"scr_playerwarp", "<dev string:x289>");
      dpad_right = 1;
    } else if(!self buttonPressed("<dev string:x218>") || self buttonPressed("<dev string:x226>")) {
      dpad_right = 0;
    }

    if(!dpad_up && (self buttonPressed("<dev string:x1ce>") || self buttonPressed("<dev string:x1d9>"))) {
      setDvar(#"scr_playerwarp", "<dev string:x297>");
      dpad_up = 1;
    } else if(!self buttonPressed("<dev string:x1ce>") || self buttonPressed("<dev string:x1d9>")) {
      dpad_up = 0;
    }

    if(!dpad_down && (self buttonPressed("<dev string:x1e4>") || self buttonPressed("<dev string:x1f1>"))) {
      setDvar(#"scr_playerwarp", "<dev string:x2ab>");
      dpad_down = 1;
    } else if(!self buttonPressed("<dev string:x1e4>") || self buttonPressed("<dev string:x1f1>")) {
      dpad_down = 0;
    }

    waitframe(1);
  }
}