/****************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\telemetry.gsc
****************************************/

#namespace telemetry;

function init() {
  if(isDefined(game)) {
    if(!isDefined(game["telemetry"])) {
      game["telemetry"] = spawnStruct();
    }

    if(!isDefined(game["telemetry"].total_player_connections)) {
      game["telemetry"].total_player_connections = 0;
    }

    if(!isDefined(game["telemetry"].life_count)) {
      game["telemetry"].life_count = 0;
    }

    if(!isDefined(game["telemetry"].game_event_count)) {
      game["telemetry"].game_event_count = 0;
    }

    if(!isDefined(game["telemetry"].var_59158d4503180dea)) {
      game["telemetry"].var_59158d4503180dea = 0;
    }

    if(!isDefined(game["telemetry"].var_dc7626f2d8e50082)) {
      game["telemetry"].var_dc7626f2d8e50082 = [];
    }

    return;
  }

  println("<dev string:x24>");
}

function function_6367d060fde50007(telemetry_data, name, value) {
  if(!isDefined(telemetry_data.var_9a1c789422e802e2)) {
    telemetry_data.var_9a1c789422e802e2 = [];
  }

  telemetry_data.var_9a1c789422e802e2[telemetry_data.var_9a1c789422e802e2.size] = {
    #value: value, #name: name
  };
}

function function_25f6c2a46443f597(var_849ec34ccb1a0e78, var_a82cecb4f86a7d08) {
  foreach(var_be0054118abf63e5 in var_849ec34ccb1a0e78.var_9a1c789422e802e2) {
    if(!isDefined(var_a82cecb4f86a7d08.stats[var_be0054118abf63e5.name])) {
      var_a82cecb4f86a7d08.stats[var_be0054118abf63e5.name] = 0;
    }

    var_a82cecb4f86a7d08.stats[var_be0054118abf63e5.name] += var_be0054118abf63e5.value;
  }
}