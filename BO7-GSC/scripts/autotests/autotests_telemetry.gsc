/*****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\autotests_telemetry.gsc
*****************************************************/

#using scripts\autotests\autotests;

#namespace autotests_telemetry;

function function_e25d84dbf53bd8ee(var_ed633b4bfcf684bf, var_1b86d9566adae98d, event_type, var_93acf8a861981036, result, var_60a6e19b3a02486a) {
  if(!function_30e400fd65a943b6(var_ed633b4bfcf684bf, var_1b86d9566adae98d, event_type, var_93acf8a861981036, result, var_60a6e19b3a02486a)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: Missing required argument(s) for spatial_event_create.");
    return;
  }

  s = spawnStruct();
  s.var_ed633b4bfcf684bf = var_ed633b4bfcf684bf;
  s.var_1b86d9566adae98d = var_1b86d9566adae98d;
  s.time = gettime();
  s.event_type = event_type;
  s.var_93acf8a861981036 = var_93acf8a861981036;
  s.result = result;
  s.var_60a6e19b3a02486a = var_60a6e19b3a02486a;
  s.var_71d6af3a24a06f98 = function_44b9b8577806a394();
  return s;
}

function function_44b9b8577806a394() {
  if(!(isDefined(level) && isDefined(level.mapname) && isDefined(level.mapcorners[0]) && isDefined(level.mapcorners[1]) && isDefined(level.mapcorners[0].origin[0]) && isDefined(level.mapcorners[0].origin[1]) && isDefined(level.mapcorners[1].origin[0]) && isDefined(level.mapcorners[1].origin[1]))) {
    return "{}";
  }

  var_c6395c7929a922fb = level.script_parameters ?? "";
  var_a6ec2feb7175ae09 = level.script_noteworthy ?? "";
  var_99413499cb23d928 = level.mapcorners[0].origin[0];
  var_99413599cb23db5b = level.mapcorners[0].origin[1];
  var_8087e35e512a15ff = level.mapcorners[1].origin[0];
  var_8087e25e512a13cc = level.mapcorners[1].origin[1];
  var_78dc550f9b2790ea = "{\"map_name\": \"" + level.mapname + "\", " + "\"map_component\": \"" + var_c6395c7929a922fb + "\", " + "\"submap_name\": \"" + var_a6ec2feb7175ae09 + "\", " + "\"top_left_x\": " + var_99413499cb23d928 + ", " + "\"top_left_y\": " + var_99413599cb23db5b + ", " + "\"bottom_right_x\": " + var_8087e35e512a15ff + ", " + "\"bottom_right_y\": " + var_8087e25e512a13cc + " }";
  return var_78dc550f9b2790ea;
}

function function_464ddcba1fc9adbb(positions) {
  var_ffbaaf519054403c = "MULTIPOINT Z (";

  for(i = 0; i < positions.size; i++) {
    pos = positions[i];
    var_ffbaaf519054403c += pos[0] + " " + pos[1] + " " + pos[2];

    if(i < positions.size - 1) {
      var_ffbaaf519054403c += ", ";
    }
  }

  var_ffbaaf519054403c += ")";
  return var_ffbaaf519054403c;
}

function function_f6a7c392efedf019(positions) {
  var_ffbaaf519054403c = "LINESTRING Z (";

  for(i = 0; i < positions.size; i++) {
    pos = positions[i];
    var_ffbaaf519054403c += pos[0] + " " + pos[1] + " " + pos[2];

    if(i < positions.size - 1) {
      var_ffbaaf519054403c += ", ";
    }
  }

  var_ffbaaf519054403c += ")";
  return var_ffbaaf519054403c;
}

function function_c0320c6882c654f4(event) {
  return isDefined(event) && isDefined(event.var_ed633b4bfcf684bf) && isDefined(event.var_1b86d9566adae98d) && isDefined(event.time) && isDefined(event.event_type) && isDefined(event.var_93acf8a861981036) && isDefined(event.result) && isDefined(event.var_60a6e19b3a02486a);
}

function function_e05503da4def3d78(event, table, callback, var_b42904982caf12bd = 1) {
  if(!function_c0320c6882c654f4(event)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] Spatial event invalid, not sending." + event);
    return;
  }

  if(!isDefined(table)) {
    table = "spatial_event_default_table";
  }

  var_1bc3f12607be2ac6 = [];
  var_1bc3f12607be2ac6[0] = function_e655872d8bd4dc90(event);
  arr = function_3f1cbe3376c3976b(table, var_1bc3f12607be2ac6);
  data = spawnStruct();
  data.var_23f1a2ce4e2d8381 = arr;

  if(!isDefined(callback)) {
    callback = &function_6b32ec20b1548ad3;
    var_d8614ec4b2b2e751 = 0;
  }

  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 0;
  autotests::function_de1badd2671d993d(function_335b65ad4ff72231(var_b42904982caf12bd), data, callback);

  if(!var_d8614ec4b2b2e751) {
    starttime = gettime();

    while(!level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d) {
      waitframe();

      if(gettime() - starttime > 15000) {
        autotests::function_d84657f448aaeef6("HTTP response did not come back in 15 sec!", 0, "scripts/autotests/autotests_telemetry.gsc", 240);
        return;
      }
    }
  }
}

function function_5530fe2e62fb63db(events, table, callback, var_b42904982caf12bd) {
  if(!isDefined(events) || events.size == 0) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] No events to send." + events);
    return;
  }

  if(!isDefined(var_b42904982caf12bd)) {
    var_b42904982caf12bd = 1;
  }

  if(!isDefined(table)) {
    table = "spatial_event_default_table";
  }

  var_1bc3f12607be2ac6 = [];
  var_5ac3f6ff1ff4f71f = 0;

  for(i = 0; i < events.size; i++) {
    if(!function_c0320c6882c654f4(events[i])) {
      autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] Event " + i + " invalid, skipping.");
      var_5ac3f6ff1ff4f71f++;
      continue;
    }

    var_1bc3f12607be2ac6[i] = function_e655872d8bd4dc90(events[i]);
  }

  if(var_5ac3f6ff1ff4f71f == events.size) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] All events invalid, not sending.");
    return;
  }

  arr = function_3f1cbe3376c3976b(table, var_1bc3f12607be2ac6);
  data = spawnStruct();
  data.var_23f1a2ce4e2d8381 = arr;

  if(!isDefined(callback)) {
    callback = &function_6b32ec20b1548ad3;
    var_d8614ec4b2b2e751 = 0;
  }

  autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] Attempting to send batch of spatial events.");
  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 0;
  autotests::function_de1badd2671d993d(function_335b65ad4ff72231(var_b42904982caf12bd), data, callback);

  if(!var_d8614ec4b2b2e751) {
    starttime = gettime();

    while(!level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d) {
      waitframe();

      if(gettime() - starttime > 15000) {
        autotests::function_d84657f448aaeef6("HTTP response did not come back in 15 sec!", 0, "scripts/autotests/autotests_telemetry.gsc", 307);
        return;
      }
    }
  }
}

function function_6b32ec20b1548ad3(response) {
  if(!isDefined(response) || !isDefined(response.var_5b4e3e857d9c5345)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] WARNING: no response received.");
    return;
  }

  println("<dev string:x24>" + response);
  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 1;

  if(response.var_5b4e3e857d9c5345 != 200) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] WARNING: unexpected status code: " + response.var_5b4e3e857d9c5345);
    return 1;
  }

  autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] OK: event sent successfully (" + response.var_5b4e3e857d9c5345 + ").");
  return 0;
}

function function_57554acfd0bf8490(event) {
  autotests::function_503a7ffab62dbe89(function_b06f509649277c92(event));
}

function function_141347df00c01588(entries) {
  var_994304e061f95754 = "[";

  for(i = 0; i < entries.size; i++) {
    entry = entries[i];
    var_994304e061f95754 += "{\"type\":\"" + entry.type + "\",\"description\":\"" + entry.description + "\"}";

    if(i < entries.size - 1) {
      var_994304e061f95754 += ",";
    }
  }

  var_994304e061f95754 += "]";
  return var_994304e061f95754;
}

function function_f65481dc1156878e(var_9fb8a2f8fcc2893b) {
  var_994304e061f95754 = "{";

  for(i = 0; i < var_9fb8a2f8fcc2893b.size; i++) {
    if(isstring(var_9fb8a2f8fcc2893b[i].value)) {
      var_994304e061f95754 += "\"" + var_9fb8a2f8fcc2893b[i].key + "\":\"" + var_9fb8a2f8fcc2893b[i].value + "\"";
    } else {
      var_994304e061f95754 += "\"" + var_9fb8a2f8fcc2893b[i].key + "\":" + var_9fb8a2f8fcc2893b[i].value;
    }

    if(i < var_9fb8a2f8fcc2893b.size - 1) {
      var_994304e061f95754 += ",";
    }
  }

  var_994304e061f95754 += "}";
  return var_994304e061f95754;
}

function function_90fb06735d383d9a(table, session_id, var_3c731abdae2aa051) {
  return "{" + "\"" + table + "\":[{" + "\"apollo_test_session_id\":\"" + session_id + "\"," + var_3c731abdae2aa051 + "}]" + "}";
}

function function_3f1cbe3376c3976b(table, var_1bc3f12607be2ac6) {
  arr = [];
  session_id = autotests::function_e04d63554f76916();

  for(i = 0; i < var_1bc3f12607be2ac6.size; i++) {
    arr[i] = function_90fb06735d383d9a(table, session_id, var_1bc3f12607be2ac6[i]);
  }

  return arr;
}

function function_b06f509649277c92(event) {
  return "{" + "\"geometry_wkt\":\"" + event.var_ed633b4bfcf684bf + "\"," + "\"geometry_metadata_json\":" + event.var_1b86d9566adae98d + "," + "\"time\":" + event.time + "," + "\"event_type\":\"" + event.event_type + "\"," + "\"event_source\":\"" + event.var_93acf8a861981036 + "\"," + "\"result\":" + event.result + "," + "\"metadata_json\":" + event.var_60a6e19b3a02486a + "," + "\"mapextents_json\":" + event.var_71d6af3a24a06f98 + "}";
}

function function_e655872d8bd4dc90(event) {
  return "\"geometry_wkt\":\"" + event.var_ed633b4bfcf684bf + "\"," + "\"geometry_metadata_json\":" + event.var_1b86d9566adae98d + "," + "\"time\":" + event.time + "," + "\"event_type\":\"" + event.event_type + "\"," + "\"event_source\":\"" + event.var_93acf8a861981036 + "\"," + "\"result\":" + event.result + "," + "\"metadata_json\":" + event.var_60a6e19b3a02486a + "," + "\"mapextents_json\":" + event.var_71d6af3a24a06f98;
}

function function_335b65ad4ff72231(var_b42904982caf12bd) {
  var_1e63d4f838b9fb17 = "http:
  var_c44583e90f8e4731 = "http:

  if(var_b42904982caf12bd == 1) {
    return var_1e63d4f838b9fb17;
  }

  return var_c44583e90f8e4731;
}

function function_30e400fd65a943b6(var_ed633b4bfcf684bf, var_1b86d9566adae98d, event_type, var_93acf8a861981036, result, var_60a6e19b3a02486a) {
  if(!isDefined(var_ed633b4bfcf684bf)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: geometry_wkt is not defined.");
    return false;
  }

  if(!isDefined(var_1b86d9566adae98d)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: geometry_metadata_json is not defined.");
    return false;
  }

  if(!isDefined(event_type)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: event_type is not defined.");
    return false;
  }

  if(!isDefined(var_93acf8a861981036)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: event_source is not defined.");
    return false;
  }

  if(!isDefined(result)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: result is not defined.");
    return false;
  }

  if(!isDefined(var_60a6e19b3a02486a)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: metadata_json is not defined.");
    return false;
  }

  if(!isDefined(var_93acf8a861981036)) {
    autotests::function_503a7ffab62dbe89("[SPATIAL_EVENT] ERROR: event_source is not defined.");
    return false;
  }

  return true;
}