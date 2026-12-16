/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b56c93663a131b8.gsc
**********************************************/

#using script_40e20f7a89e97828;
#using scripts\common\utility;

#namespace snd;

function function_8a6eecc99726b22b(x, y) {
  return x % y;
}

function getplayervieworigin() {
  player = self;
  assert(isplayersafe(self));
  vieworigin = undefined;

  if(isfunction(level.snd.callbacks["player_view"])) {
    vieworigin = player[[level.snd.callbacks["player_view"]]]();
  } else {
    vieworigin = player getEye();
  }

  assert(isvector(vieworigin));
  return vieworigin;
}

function getplayerviewangles() {
  player = self;
  assert(isplayersafe(self));
  viewangles = undefined;

  if(isfunction(level.snd.callbacks["player_angles"])) {
    viewangles = player[[level.snd.callbacks["player_angles"]]]();
  } else {
    viewangles = player getplayerangles();
  }

  assert(isvector(viewangles));
  return viewangles;
}

function getplayerfov() {
  player = self;
  assert(isplayersafe(self));
  fov = undefined;

  if(isfunction(level.snd.callbacks["player_fov"])) {
    fov = player[[level.snd.callbacks["player_fov"]]]();
  } else {
    fov = getdvarfloat(@ "cg_fov", 65);
  }

  assert(isfloat(fov));
  assert(fov <= 180);
  return fov;
}

function vectoraverage(v) {
  if(isvector(v)) {
    avg = 0;
    avg += v[0];
    avg += v[1];
    avg += v[2];
    avg /= 3;
    return avg;
  }

  assert(isarray(v), "<dev string:x24>");
  avg = (0, 0, 0);

  if(v.size == 0) {
    return avg;
  } else if(v.size == 1) {
    return v[0];
  }

  foreach(vec in v) {
    avg += vec;
  }

  avg /= v.size;
  return avg;
}

function private function_d5bffa458d645c71(hud, duration) {
  waitframe();
  hud destroy();
}

function function_5a2bde9239ec6207(posx, posy, text, color, alpha, scale, duration) {
  origin = (posx, posy, 0);
  printtoscreen2d(posx, posy, text, color, scale);
}

function function_28e502d3c60c20e3(func) {
  return isbuiltinfunction(func) || isbuiltinmethod(func);
}

function isscriptfunction(func) {
  return isfunction(func);
}

function function_91beeef81da2dd73(func) {
  return isbuiltinfunction(func) || isfunction(func);
}

function function_675f36fbb6a0a5d0(soundalias, column) {}

function function_446279deaf2f09f6(soundalias, column) {
  return function_675f36fbb6a0a5d0(soundalias, column);
}

function function_bfe0872937d87e72(angles) {
  assert(isvector(angles), "<dev string:x5b>");
  wrapped = (angleclamp180(angles[0]), angleclamp180(angles[1]), angleclamp180(angles[2]));
  return wrapped;
}

function randomhelper(value) {
  if(isarray(value)) {
    if(value.size >= 2) {
      min = value[0];
      max = value[1];

      if(min > max) {
        temp = max;
        max = min;
        min = temp;
      }

      assert(max >= min);
      randomrange = randomfloatrange(min, max);
      return randomrange;
    } else if(value.size == 1) {
      value = value[0];
    }
  }

  return float(value);
}

function randomrangehelper(value_min, value_max, value_default) {
  if(isDefined(value_min) && isDefined(value_max)) {
    if(value_min == value_max) {
      return value_min;
    } else {
      value = randomfloatrange(value_min, value_max);
      return value;
    }

    return;
  }

  if((isDefined(value_min) && isDefined(value_max)) == 0) {
    return value_min;
  }

  if(isDefined(value_default)) {
    return value_default;
  }
}

function rangehelper(range, defaultminvalue) {
  randomrange = undefined;

  if(isarray(range)) {
    if(range.size == 0) {
      return;
    } else if(range.size == 1) {
      return float(range[0]);
    } else {
      rangemin = range[0];
      rangemax = range[1];
      randomrange = randomrangehelper(rangemin, rangemax);
      return float(randomrange);
    }
  } else if(isarray(range) == 0 && isDefined(defaultminvalue)) {
    randomrange = randomrangehelper(defaultminvalue, range);
  } else {
    randomrange = range;
  }

  assert(isDefined(randomrange), "<dev string:x82>");
  return float(randomrange);
}

function function_96110023c8018546(arr) {
  if(arr.size == 0) {
    return;
  } else if(arr.size == 1) {
    return arr[0];
  }

  return arr;
}

function makearray(v) {
  if(!isDefined(v)) {
    return [];
  } else if(function_d71b7c5893f24ba0(v) == 0 && isarray(v)) {} else {
    return [v];
  }

  assert(isarray(v));
  return v;
}

function function_2cd84c46a7fc2468(var_ba8727372b299018, v) {
  isarr = isarray(var_ba8727372b299018);
  isdef = isDefined(v);

  if(condition_alert(!isdef, "snd VarrayAdd undefined entity")) {
    return var_ba8727372b299018;
  }

  if(!isarr) {
    if(isDefined(var_ba8727372b299018)) {
      var_ba8727372b299018 = [var_ba8727372b299018, v];
    } else {
      var_ba8727372b299018 = [v];
    }
  } else if(isarr) {
    isinarr = arraycontains(var_ba8727372b299018, v);

    if(!isinarr) {
      var_ba8727372b299018[var_ba8727372b299018.size] = v;
    }
  }

  return var_ba8727372b299018;
}

function varrayremove(var_ba8727372b299018, v) {
  isarr = isarray(var_ba8727372b299018);

  if(condition_alert(!isDefined(v), "snd VarrayRemove undefined entity")) {
    return var_ba8727372b299018;
  }

  if(!isarr) {
    var_ba8727372b299018 = undefined;
  } else if(isarr) {
    isinarr = arraycontains(var_ba8727372b299018, v);

    if(isinarr) {
      var_ba8727372b299018 = arrayremove(var_ba8727372b299018, v);
    }
  }

  return var_ba8727372b299018;
}

function function_bb82f32186a9b8a(inputstring, var_88c3ae1a48b01083) {
  prefix = "<dev string:xa2>";
  outputstring = "<dev string:xa2>";

  if(isstring(inputstring) && inputstring.size > 0 && inputstring.size < var_88c3ae1a48b01083) {
    var_88c3ae1a48b01083 -= inputstring.size;

    while(var_88c3ae1a48b01083 >= 0) {
      prefix += "<dev string:xa3>";
      var_88c3ae1a48b01083--;
    }
  }

  outputstring = prefix + inputstring;
  return outputstring;
}

function hasnumber(s) {
  if(isnumber(s)) {
    return true;
  } else if(isstring(s) && s[0] == "0" || s[0] == "1" || s[0] == "2" || s[0] == "3" || s[0] == "4" || s[0] == "5" || s[0] == "6" || s[0] == "7" || s[0] == "8" || s[0] == "9" || s[0] == ".") {
    return true;
  }

  return false;
}

function printdecimalcount(inputvalue, decimalcount) {
  if(isstring(inputvalue)) {
    return inputvalue;
  }

  if(!isnumber(inputvalue)) {
    assertmsg("<dev string:xa5>");
    return;
  }

  if(!isDefined(decimalcount)) {
    decimalcount = 0;
  }

  decimalcount = int(min(decimalcount, 6));
  intvalue = int(inputvalue + 0.0001);
  fractional = round(inputvalue - intvalue, 0.0001);

  switch (decimalcount) {
    case 0:
      return string(intvalue);
    case 1:
      fractional = int(fractional * 10);
      break;
    case 2:
      fractional = int(fractional * 100);
      break;
    case 3:
      fractional = int(fractional * 1000);
      break;
    case 4:
      fractional = int(fractional * 10000);
      break;
    case 5:
      fractional = int(fractional * 10000);
      break;
    case 6:
    default:
      fractional = int(fractional * 100000);
      break;
  }

  fractional_text = fractional + "";
  var_ea49d7a5478e8e5b = decimalcount - fractional_text.size;

  if(var_ea49d7a5478e8e5b >= 1) {
    for(i = var_ea49d7a5478e8e5b; i > 0; i--) {
      fractional_text += "0";
    }
  }

  outputvalue = intvalue + "." + fractional_text;
  return outputvalue;
}

function function_f9bad4d38a7b5d86(arr) {
  foreach(i, item in arr) {
    if(isstring(item) && isnumber(item)) {
      arr[i] = int(item);
    }
  }

  return arr;
}

function function_b74aafb27c48050d(arr) {
  foreach(i, item in arr) {
    if(isstring(item) && isnumber(item)) {
      arr[i] = float(item);
    }
  }

  return arr;
}

function positionhelper(thing) {
  position = undefined;

  if(isent(thing)) {
    position = thing.origin;
  } else if(isstruct(thing)) {
    position = thing.origin;
  } else if(isvector(thing)) {
    position = thing;
  } else {
    assert(0);
  }

  assert(isvector(position), "<dev string:xd0>");
  return position;
}

function function_7343e2107064fa8(thing) {
  origins = [];

  if(isvector(thing)) {
    origins[origins.size] = thing;
  } else if(isarray(thing)) {
    foreach(obj in thing) {
      if(isvector(obj)) {
        origins[origins.size] = obj;
        continue;
      }

      if((isent(obj) || isstruct(obj)) && isvector(obj.origin)) {
        origins[origins.size] = obj.origin;
      }
    }
  }

  return origins;
}

function isstringinteger(str) {
  intvalue = int(str);

  if(intvalue) {
    return true;
  } else if(intvalue == 0 && str == "0") {
    return true;
  }

  return false;
}

function function_d71b7c5893f24ba0(obj) {
  isa = isarray(obj);
  isd = isDefined(obj);
  ise = isent(obj);
  iss = isstruct(obj);

  if(isa == 0 && iss == 0 && ise == 0 && isd == 0) {
    return true;
  }

  return false;
}

function gettargetnames(target) {
  ents = getEntArray(target, #targetname);
  structs = utility::getStructArray(target, "targetname");
  nodes = [];
  vehiclenodes = getvehiclenodearray(target, #targetname);

  if(utility::issp()) {
    nodes = builtin[[level.getnodearrayfunction]](target, #targetname);
  }

  targets = arraycombine(ents, structs, nodes, vehiclenodes);
  return targets;
}

function smoothvalue(currentvalue, var_1a62ba5ce44095b6, smoothalpha) {
  if(smoothalpha == 0) {
    return currentvalue;
  } else if(smoothalpha == 1) {
    text = "<dev string:xf2>";
    println(text);
    iprintlnbold(text);

    return var_1a62ba5ce44095b6;
  }

  smoothalpha = clamp(smoothalpha, 0, 1);
  inversealpha = 1 - smoothalpha;
  var_1a62ba5ce44095b6 = currentvalue * inversealpha + var_1a62ba5ce44095b6 * smoothalpha;
  return var_1a62ba5ce44095b6;
}

function function_226e5a7f7170c409(value, minvalue, maxvalue) {
  if(value >= minvalue && value <= maxvalue) {
    return true;
  }

  return false;
}

function function_ee983dd7f1138431(value, midvalue, var_bdf6d25234fb8465) {
  isinrange = function_226e5a7f7170c409(value, midvalue - var_bdf6d25234fb8465, midvalue + var_bdf6d25234fb8465);
  return isinrange;
}

function waittilldeleted() {
  assert(isDefined(self));

  while(function_d71b7c5893f24ba0(self) == 0) {
    self waittill(#"death_or_disconnect");
  }
}

function waittilldistance(target, range) {
  self endon(#"death");
  src = self;
  rmin = undefined;
  rmax = undefined;

  if(isarray(range)) {
    assert(range.size == 2);
    rmin = float(range[0]);
    rmax = float(range[1]);
    assert(rmax >= rmin);
  } else if(isnumber(range)) {
    rmin = float(range);
  }

  assert(isfloat(rmin));
  armin = abs(rmin);
  armin_sq = squared(armin);
  rmin_sq = squared(rmin);
  rmax_sq = undefined;

  if(isfloat(rmax)) {
    rmax_sq = squared(rmax);

    if(rmax < 0) {
      rmax_sq *= -1;
    }
  }

  if(rmin < 0) {
    rmin_sq *= -1;
  }

  while(isDefined(src) && isDefined(target)) {
    spt = positionhelper(src);
    tpt = positionhelper(target);
    var_877f8bdc56fb017c = distancesquared(spt, tpt);

    if(isfloat(rmax_sq)) {
      if(var_877f8bdc56fb017c <= rmax_sq && var_877f8bdc56fb017c >= rmin_sq) {
        return;
      }
    } else {
      if(rmin_sq > 0 && var_877f8bdc56fb017c >= rmin_sq) {
        return;
      }

      if(rmin_sq <= 0 && var_877f8bdc56fb017c <= armin_sq) {
        return;
      }
    }

    if(function_542b9fda0c23d8f4() > 0) {
      randred = randomfloatrange(0.72974, 1);
      randgreen = randomfloatrange(0.5, 1);
      randblue = randomfloatrange(0.5, 1);
      randomcolor = (randred, randgreen, randblue);
      randomcolor = vectorNormalize(randomcolor);
      scale = -0.75;
      current_distance = sqrt(var_877f8bdc56fb017c);
      disttext = printdecimalcount(current_distance, 0) + "<dev string:x12c>" + armin;

      if(isfloat(rmax)) {
        disttext += "<dev string:x12c>" + rmax;

        if(rmax > 0) {
          linesphere(tpt, rmax, randomcolor, 1, 1);
        }
      }

      if(armin > 0) {
        linesphere(tpt, armin, randomcolor, 1, 1);
      }

      print3dplus(disttext, tpt + (0, 0, 4), scale, "<dev string:x130>", randomcolor, 1, (0, 0, 0), 0.72974, (1, 1, 1), 0.72974);
    }

    waitframe();
  }
}

function function_1afa02451ef82a52() {
  self endon(#"hash_67e6fc7b9e2a4533");

  while(true) {
    if(function_542b9fda0c23d8f4() > 0) {
      randred = randomfloatrange(0.72974, 1);
      randgreen = randomfloatrange(0.5, 1);
      randblue = randomfloatrange(0.5, 1);
      randomcolor = (randred, randgreen, randblue);
      randomcolor = vectorNormalize(randomcolor);
      drawtrigger(self, randomcolor, 0);
    }

    waitframe();
  }
}

function function_6586ce2a43bdd77e(squad) {
  if(condition_alert(!isent(self), "snd::waittill_squad_trigger" + ": self is not an entity")) {
    return;
  }

  if(condition_alert(!issquad(squad), "snd::waittill_squad_trigger" + ": invalid squad argument")) {
    return;
  }

  thread function_1afa02451ef82a52();

  while(true) {
    self waittill(#"trigger", who);

    if(isPlayer(who) && arraycontains(squad.players, who)) {
      self notify(#"hash_67e6fc7b9e2a4533");
      return who;
    }

    if(who && who.classname == "script_vehicle" && isarray(who.occupants) && who.occupants.size > 0) {
      var_4c3fcfd5a35949f5 = arrayintersection(who.occupants, squad.players);

      if(var_4c3fcfd5a35949f5.size > 0) {
        self notify(#"hash_67e6fc7b9e2a4533");

        if(var_4c3fcfd5a35949f5.size == 1) {
          return var_4c3fcfd5a35949f5[0];
        }

        return var_4c3fcfd5a35949f5;
      }
    }
  }
}

function function_2b5337e83120e1e9(holdduration) {
  if(isnumber(holdduration)) {
    return holdduration;
  }

  switch (holdduration) {
    case #"hash_d41336d028b3b99c":
      return 0;
    case #"hash_245ddd42796f500":
    default:
      return 250;
    case #"hash_f920647079c5619d":
      return 1000;
    case #"hash_d3eb18db47fa3d20":
      return 5000;
  }

  return 0;
}

function function_542d72477c81b195(player, holdduration) {
  var_20f968af2671c2df = 250;

  if(isstring(holdduration)) {
    var_20f968af2671c2df = function_2b5337e83120e1e9(holdduration);
  } else if(isnumber(holdduration)) {
    var_20f968af2671c2df = holdduration;
  }

  button_time = 0;

  while(button_time < var_20f968af2671c2df) {
    button_time += 50;
    waitframe();
    waittillframeend();

    if(!player useButtonPressed()) {
      break;
    }
  }

  return button_time;
}

function function_e644f84c31f6f24a(var_46b05c1ceda2c5d4, holdduration, usemilliseconds) {
  if(!isDefined(var_46b05c1ceda2c5d4)) {
    return;
  }

  if(!isDefined(usemilliseconds)) {
    usemilliseconds = 0;
  }

  if(!var_46b05c1ceda2c5d4.var_efb152093af3b346) {
    var_46b05c1ceda2c5d4 waittill(#"trigger_progress", player);
    var_46b05c1ceda2c5d4.var_efb152093af3b346 = 1;
    var_46b05c1ceda2c5d4.var_62846ab81c68a440 = player;
    return [player, 0];
  }

  player = var_46b05c1ceda2c5d4.var_62846ab81c68a440;
  var_46b05c1ceda2c5d4.var_efb152093af3b346 = undefined;
  var_46b05c1ceda2c5d4.var_62846ab81c68a440 = undefined;
  total_time = function_2b5337e83120e1e9(holdduration);
  button_time = function_542d72477c81b195(player, holdduration);
  progress = undefined;

  if(usemilliseconds) {
    progress = [player, button_time];
  } else {
    scale = button_time / total_time;
    progress = [player, scale];
  }

  return progress;
}

function isplayersafe(player) {
  if(isent(player) && isPlayer(player)) {
    return true;
  }

  return false;
}

function _getPlayers(team) {
  return level.players;
}

function getplayerssafe(team) {
  if(isDefined(level.snd) && level.snd.var_5af369048a1fa36e) {
    players = _getPlayers(team);

    foreach(player in players) {
      if(!isplayersafe(player)) {
        players = arrayremove(players, player);
      }
    }

    return players;
  }

  if(isDefined(level.snd) && level.snd.var_e6a3f14db3fb6752) {
    players = _getPlayers(team);
    return players;
  }

  return [];
}

function function_83946fefe6b3475e(localclientnum) {
  players = getplayerssafe();

  foreach(player in players) {
    if(player.localclientnum == localclientnum) {
      return player;
    }
  }
}

function waitforplayers() {
  while(true) {
    players = getplayerssafe();

    if(isarray(players) && players.size > 0) {
      break;
    }

    waitframe();
  }
}

function function_8988c7b20cb7a452(team) {
  waitforplayers();
  players = getplayerssafe(team);
  return players;
}

function function_cdcb369d4e1d1e9f(activity) {
  if(isstruct(activity) && isarray(activity.playerparticipants)) {
    return activity.playerparticipants;
  }

  return [];
}

function function_7a86238ee2359651(activity) {
  while(true) {
    players = function_cdcb369d4e1d1e9f(activity);

    if(isarray(players) && players.size > 0) {
      return players;
    }

    activity waittill(#"hash_64eb7b95591ebbd8", player);
  }

  return [];
}

function issquad(squad) {
  if(isstruct(squad) && isarray(squad.players)) {
    return true;
  }

  return false;
}

function function_c0c0d18177bbad02(player) {
  if(isarray(level.squaddata) && isPlayer(player)) {
    return level.squaddata[player.team][player.sessionsquadid];
  }
}

function function_5a6197a8525d2d60() {
  if(level.snd.var_5af369048a1fa36e) {
    return int(60);
  }

  if(level.snd.var_e6a3f14db3fb6752) {
    return int(20);
  }

  return float(20);
}

function function_76f9a4325afecc73() {
  if(level.snd.var_5af369048a1fa36e) {
    return float(0.0166667);
  }

  if(level.snd.var_e6a3f14db3fb6752) {
    return float(0.05);
  }

  return float(0.05);
}

function function_7fde87582259c071() {
  if(isstruct(level.snd) && isstring(level.snd.start_point)) {
    return level.snd.start_point;
  } else if(isstring(level.start_point)) {
    return level.start_point;
  }

  return "";
}

function function_1dbeeb436fcf81c0(framecount, var_670e49543574803d) {
  frametime = 0.0333333 * framecount;

  if(isDefined(var_670e49543574803d) == 0) {
    var_670e49543574803d = 0;
  }

  waittime = frametime + var_670e49543574803d;

  if(waittime <= 0) {
    println("<dev string:x132>" + waittime + "<dev string:x149>");
    return;
  }

  wait waittime;
}

function scalerp(in_value, in_min, in_max, out_min, out_max) {
  if(in_min == in_max) {
    in_max += 0.001;
  }

  if(out_min == out_max) {
    out_max += 0.001;
  }

  out_lerp = mapfloat(in_min, in_max, out_min, out_max, in_value);
  return out_lerp;
}

function vectorscale(vector, scale) {
  assert(isvector(vector));
  assert(isnumber(scale));
  scaledvector = vector * (scale, scale, scale);
  return scaledvector;
}

function vectorclamp(v, min, max) {
  if(isnumber(min)) {
    min = (min, min, min);
  }

  if(isnumber(max)) {
    max = (max, max, max);
  }

  clampedvector = v;
  clampedvector = (clamp(clampedvector[0], min[0], max[0]), clamp(clampedvector[1], min[1], max[1]), clamp(clampedvector[2], min[2], max[2]));
  return clampedvector;
}

function vectorscalenormalize(vector, scale) {
  scaledvector = vectorscale(vector, scale);
  normalizedvector = vectorNormalize(scaledvector);
  return normalizedvector;
}

function function_69dc1ffd54edd65c(vector, scale) {
  scaledvector = vectorscale(vector, scale);
  saturatedvector = vectorclamp(scaledvector, (0, 0, 0), (1, 1, 1));
  return saturatedvector;
}

function utofeet(inches) {
  assert(isnumber(inches), "<dev string:x150>");
  return float(inches) * 0.0833333;
}

function utometers(inches) {
  assert(isnumber(inches), "<dev string:x16d>");
  return float(inches) * 0.0254;
}

function function_7d9695b207284985(meters) {
  assert(isnumber(meters), "<dev string:x18c>");
  return float(meters) * 39.3701;
}

function function_90dc96a7a36f6a19(meters) {
  assert(isnumber(meters), "<dev string:x1b0>");
  return float(meters) * 3.28084;
}

function function_d689fb81d42852b9(miles) {
  assert(isnumber(miles), "<dev string:x1d2>");
  return float(miles) * 63360;
}

function function_ae9898408a0c789a(point, sphere_origin, radius) {
  radius_sq = squared(radius);
  dist_sq = distancesquared(point, sphere_origin);

  if(dist_sq <= radius_sq) {
    return true;
  }

  return false;
}

function orbitalposition(centerorigin, dist, var_4d9b73147ea83832, elevation) {
  if(isDefined(dist) == 0 || dist <= 0) {
    return centerorigin;
  }

  if(!isDefined(var_4d9b73147ea83832)) {
    var_4d9b73147ea83832 = 0;
  }

  if(!isDefined(elevation)) {
    elevation = 0;
  }

  var_4d9b73147ea83832 += 180;
  elevation += 270;
  posx = centerorigin[0];
  posy = centerorigin[1];
  posz = centerorigin[2];
  posx += dist * sin(elevation) * cos(var_4d9b73147ea83832);
  posy += dist * sin(elevation) * sin(var_4d9b73147ea83832);
  posz += dist * cos(elevation);
  position = (posx, posy, posz);
  return position;
}

function gettagsafe(tagstr) {
  ent = self;
  tagname = "";
  tagorigin = undefined;

  if(isDefined(tagstr)) {
    tagname = tagstr;
    tagorigin = ent gettagorigin(tagname, 1);
  }

  if(isDefined(tagorigin)) {
    tagname = tolower(tagname);
  }

  assert(isDefined(tagname), "<dev string:x1f5>");
  return tagname;
}

function function_d4d71c181de2e0(origin, angles, extents) {
  mins = origin - extents;
  maxs = origin + extents;
  delta = maxs - mins;
  randomdelta = (randomfloat(delta[0]), randomfloat(delta[1]), randomfloat(delta[2]));

  if(angles != (0, 0, 0)) {
    mins = origin - rotatevector(origin - mins, angles);
    randomdelta = rotatevector(randomdelta, angles);
  }

  randompoint = mins + randomdelta;
  return randompoint;
}

function function_5e5cdedbd432d043() {
  vidwidth = getdvarint(@ "vid_width", 1920);
  vidheight = getdvarint(@ "vid_height", 1080);
  return [vidwidth, vidheight];
}

function function_542b9fda0c23d8f4() {
  if(isDefined(level.snd.debug.debuglevel)) {
    return level.snd.debug.debuglevel;
  }

  return 0;
}

function function_5584988e43b61242() {
  if(function_542b9fda0c23d8f4() > 0) {
    return true;
  }

  return false;
}

function function_97c5f949bfb92869() {
  if(function_542b9fda0c23d8f4() > 2) {
    return true;
  }

  return false;
}

function condition_alert(condition, alerttext) {
  if(condition) {
    if(function_5584988e43b61242()) {
      function_7a77574e2157fbce(alerttext);
    }
  }

  return condition;
}

function function_195a8d89f5d5c362(volume) {
  volume = float(volume);

  if(volume <= 0) {
    return -120;
  }

  var_769399a4b31695af = log(volume) / log(10);
  var_e582090582357d3d = 20 * var_769399a4b31695af;
  return var_e582090582357d3d;
}

function function_4aa8d29567677b4e(var_e582090582357d3d) {
  volume = pow(10, float(var_e582090582357d3d) / 20);
  return volume;
}

function function_89f0c5e1028788d6(semitone) {
  pitchscale = pow(2, float(semitone) / 12);
  return pitchscale;
}

function function_4c6e201b08bb9ae4(pitch) {
  pitchlog2 = log(pitch) / log(2);
  semitone = 12 * pitchlog2;
  return semitone;
}

function rvplayanimation(animname, animtree, notifyname, rate) {
  if(isDefined(level.var_da882a5fead94f84) == 0) {
    condition_alert(isDefined(level.var_da882a5fead94f84) == 0, "rvPlayAnimation was not initialized!");
    return;
  }

  if(isDefined(notifyname) == 0) {
    notifyname = "animnotetrack";
  }

  if(isDefined(rate) == 0) {
    rate = 1;
  }

  self thread[[level.var_da882a5fead94f84]](animname, animtree, notifyname, rate);
}

function did_once(name, will_set) {
  assert(isstruct(level.snd), "<dev string:x211>");
  assert(isstring(name), "<dev string:x22a>");

  if(!isDefined(will_set)) {
    will_set = 1;
  }

  if(!isarray(level.snd.onesies)) {
    assert(!isarray(level.snd.onesies), "<dev string:x253>");
    level.snd.onesies = [];
  }

  if(isarray(level.snd.onesies) && level.snd.onesies[name]) {
    return true;
  }

  if(will_set) {
    level.snd.onesies[name] = 1;
  }

  return false;
}

function dvar_shutdown() {
  level notify(#"snd_dvar_stop");
}

function private function_d4e7d37b46a36762() {
  level notify(#"snd_dvar_stop");
  level endon(#"snd_dvar_stop");
  level endon(#"game_ended");
  assert(isstruct(level.snd), "<dev string:x211>");
  assert(isDefined(level.snd.dvars));

  while(true) {
    foreach(dvar in level.snd.dvars) {
      callback = dvar.callback;
      key = dvar.key;
      value = string(dvar.value);
      curvalue = string(getDvar(key));

      if(isDefined(callback) && isDefined(key) && isDefined(curvalue) && value != curvalue) {
        returnvalue = [[callback]](key, curvalue);

        if(isDefined(returnvalue)) {
          setDvar(key, returnvalue);
          dvar.value = returnvalue;
          continue;
        }

        dvar.value = curvalue;
      }
    }

    waitframe();

    if(isDefined(level.hostmigrationtimer)) {
      level waittill(#"host_migration_end");

      foreach(dvar in level.snd.dvars) {
        function_200bc09dacdeca37(dvar.key, dvar.value);
      }
    }
  }
}

function private function_de090226813794d() {
  assert(isstruct(level.snd), "<dev string:x211>");

  if(isarray(level.snd.dvars) == 0) {
    level.snd.dvars = [];
    level thread function_d4e7d37b46a36762();
  }
}

function private function_b1c10d34a0d7d8b8(dvar, value, callback_func) {
  dvar_free(dvar);
  level.snd.dvars[dvar] = spawnStruct();
  level.snd.dvars[dvar].callback = callback_func;
  level.snd.dvars[dvar].key = dvar;
  level.snd.dvars[dvar].value = value;
  function_200bc09dacdeca37(dvar, value);
}

function private function_200bc09dacdeca37(dvar, value) {
  if(!isdvardefined(dvar)) {
    setdvarifuninitialized(dvar, value);
  }
}

function dvar_free(dvar) {
  if(isDefined(level.snd.dvars[dvar])) {
    level.snd.dvars[dvar] = undefined;
  }
}

function dvar(dvar, value, callback_func) {
  var_b3ced44a8c67e77f = isxhashdvar(dvar);
  var_a1a2d83b43cbb999 = "snd::dvar: dvar parameter must be XHashDvar (#d)";

  if(condition_alert(!var_b3ced44a8c67e77f, var_a1a2d83b43cbb999)) {
    if(function_97c5f949bfb92869()) {
      InvalidOpCode(0x2);
    }

    assert(var_b3ced44a8c67e77f, var_a1a2d83b43cbb999 + "<dev string:x299>" + dvar);
    return;
  }

  function_de090226813794d();
  function_b1c10d34a0d7d8b8(dvar, value, callback_func);
}

function private function_31ed3f4800afd37b(callbackfunc, ...) {
  assert(isDefined(self));
  assert(isDefined(callbackfunc));
  assert(isfunction(callbackfunc));
  self[[callbackfunc]](flat_args(vararg, varargcount));
}

function private function_b6c5f4a7d423892b(callbackfunc, ...) {
  assert(isDefined(self));
  assert(isDefined(callbackfunc));
  assert(isbuiltinmethod(callbackfunc));
  self builtin[[callbackfunc]](flat_args(vararg, varargcount));
}

function callbackfunconentity(callbackfunc, ...) {
  assert(isDefined(self));
  assert(isDefined(callbackfunc));

  if(isfunction(callbackfunc)) {
    function_31ed3f4800afd37b(callbackfunc, flat_args(vararg, varargcount));
    return;
  }

  if(isbuiltinmethod(callbackfunc)) {
    function_b6c5f4a7d423892b(callbackfunc, flat_args(vararg, varargcount));
  }
}

function function_88469cc1709ab6f1(callbackfunc, ...) {
  thread callbackfunconentity(callbackfunc, flat_args(vararg, varargcount));
}

function private function_a141c12a252f1ceb(soundalias, column, var_4a93a7a98a371be9) {
  if(soundexists(soundalias) == 0) {
    return;
  }

  aliasvalue = function_446279deaf2f09f6(soundalias, column);

  if(isDefined(aliasvalue) == 0 || string(aliasvalue) == "") {
    return;
  }

  minormaxvalue = float(aliasvalue);

  for(secondaryalias = function_446279deaf2f09f6(soundalias, "secondaryaliasname"); secondaryalias; secondaryalias = function_446279deaf2f09f6(secondaryalias, "secondaryaliasname")) {
    aliasvalue = function_446279deaf2f09f6(soundalias, column);
    aliasvalue = float(aliasvalue);

    if(var_4a93a7a98a371be9 == "min") {
      minormaxvalue = min(minormaxvalue, aliasvalue);
      continue;
    }

    if(var_4a93a7a98a371be9 == "max") {
      minormaxvalue = max(minormaxvalue, aliasvalue);
    }
  }

  return minormaxvalue;
}

function function_4f80a4872306be7c(soundalias, column) {
  minvalue = function_a141c12a252f1ceb(soundalias, column, "min");
  return minvalue;
}

function function_4f5d928722e04f2e(soundalias, column) {
  maxvalue = function_a141c12a252f1ceb(soundalias, column, "max");
  return maxvalue;
}

function function_cdef4e5c55324316(name) {
  assert(isstring(name), "<dev string:x29c>");
  var_93ef073c71897c2 = ["intro", "loop", "main", "exit"];
  musicsndaliases = [];

  foreach(sndaliaspostfix in var_93ef073c71897c2) {
    sndalias = "mus_" + name + "_" + sndaliaspostfix;
    didexist = soundexists(sndalias);

    if(didexist) {
      musicsndaliases[musicsndaliases.size] = sndalias;
      continue;
    }

    statenum = 0;

    while(true) {
      sndaliasnum = sndalias + "_" + statenum;
      didexist = soundexists(sndaliasnum);

      if(didexist) {
        musicsndaliases[musicsndaliases.size] = sndaliasnum;
        statenum += 1;
        continue;
      }

      break;
    }
  }

  return musicsndaliases;
}

function musicexists(name) {
  musicsndaliases = function_cdef4e5c55324316(name);

  if(musicsndaliases.size > 0) {
    return true;
  }

  return false;
}

function musicislooping(name) {
  islooping = undefined;
  musicsndaliases = function_cdef4e5c55324316(name);

  foreach(sndalias in musicsndaliases) {
    islooping = soundislooping(sndalias);

    if(islooping) {
      return 1;
    }
  }

  return islooping;
}

function musiclength(name) {
  maxsndaliaslength = 0;
  musicnames = makearray(name);

  foreach(musicname in musicnames) {
    musicsndaliases = function_cdef4e5c55324316(musicname);

    foreach(sndalias in musicsndaliases) {
      islooping = soundislooping(sndalias);

      if(islooping) {
        return -1;
      }

      sndaliaslength = lookupsoundlength(sndalias, 1);

      if(sndaliaslength > maxsndaliaslength) {
        maxsndaliaslength = sndaliaslength;
      }
    }
  }

  return maxsndaliaslength;
}

function function_a39e88ad6fe60d5e(decimal) {
  hexarray = "0123456789ABCDEF";
  quotient = int(decimal);
  hexadecimal = "";

  while(quotient != 0) {
    remainder = quotient % 16;
    hexadecimal = hexarray[remainder] + hexadecimal;
    quotient >>= 4;
  }

  return hexadecimal;
}

function function_d82f268d740c23cc(hex) {
  hex = string(hex);
  intvalue = int(0);

  for(i = 0; i < hex.size; i++) {
    nib = hex[i];
    nibvalue = 0;

    switch (nib) {
      case #"hash_31100bbc01bd3230":
      case #"hash_31100cbc01bd33c3":
      case #"hash_31100dbc01bd3556":
      case #"hash_31100ebc01bd36e9":
      case #"hash_31100fbc01bd387c":
      case #"hash_311010bc01bd3a0f":
      case #"hash_311011bc01bd3ba2":
      case #"hash_311012bc01bd3d35":
      case #"hash_311017bc01bd4514":
      case #"hash_311018bc01bd46a7":
        nibvalue = int(nib);
        break;
      case #"hash_31103fbc01bd840c":
      case #"hash_31105fbc01bdb66c":
        nibvalue = 10;
        break;
      case #"hash_311042bc01bd88c5":
      case #"hash_311062bc01bdbb25":
        nibvalue = 11;
        break;
      case #"hash_311041bc01bd8732":
      case #"hash_311061bc01bdb992":
        nibvalue = 12;
        break;
      case #"hash_31103cbc01bd7f53":
      case #"hash_31105cbc01bdb1b3":
        nibvalue = 13;
        break;
      case #"hash_31103bbc01bd7dc0":
      case #"hash_31105bbc01bdb020":
        nibvalue = 14;
        break;
      case #"hash_31103ebc01bd8279":
      case #"hash_31105ebc01bdb4d9":
        nibvalue = 15;
        break;
    }

    intvalue = int(intvalue << 4 | int(nibvalue));
  }

  return intvalue;
}

function function_5f0de9c0bf294a7f(scenedef, willexcludeplayers = 1) {
  instances = [];
  var_849e5d9b8eb64c0c = utility::getStructArray(scenedef, "scriptbundlename");
  instances = arraycombine(var_849e5d9b8eb64c0c, instances);
  instances_active = [];
  instances = arraycombine(instances_active, instances);
  instances_inactive = [];
  instances = arraycombine(instances_inactive, instances);
  scenedef_ents = [];

  if(isarray(instances) && instances.size > 0) {
    foreach(i in instances) {
      if(isarray(i.scene_ents)) {
        scenedef_ents = arraycombine(i.scene_ents, scenedef_ents);
        scenedef_ents = function_5713d46873b29625(scenedef_ents);

        if(willexcludeplayers) {
          foreach(e in scenedef_ents) {
            if(isplayersafe(e)) {
              scenedef_ents = arrayremove(scenedef_ents, e);
            }
          }
        }
      }
    }
  }

  return scenedef_ents;
}

function scr_getentitiesinradius(org, radius, _ignored) {
  ents = getentarrayinradius(undefined, undefined, org, radius);
  return ents;
}

function function_51d82def583d96a(arr, origin, forward, fov = 65, maxdistance) {
  cosfov = cos(fov);

  if(!isDefined(maxdistance)) {
    maxdistance = 262144;
  }

  maxdistance_sq = squared(maxdistance);
  visible = [];

  foreach(v in arr) {
    dist_sq = distancesquared(v.origin, origin);

    if(dist_sq <= maxdistance_sq) {
      delta = v.origin - origin;
      normalized = vectorNormalize(delta);
      dot = vectordot(forward, normalized);

      if(dot >= cosfov) {
        visible[visible.size] = v;
      }
    }
  }

  return visible;
}

function function_f1c888429fdb949f(origin, forward, arr, maxdistance = 262144) {
  maxdistance_sq = squared(maxdistance);
  closest = undefined;
  closestdot = 0;

  foreach(v in arr) {
    dist_sq = distancesquared(v.origin, origin);

    if(dist_sq <= maxdistance_sq) {
      delta = v.origin - origin;
      normalized = vectorNormalize(delta);
      dot = vectordot(forward, normalized);

      if(dot > closestdot) {
        closest = v;
        closestdot = dot;
      }
    }
  }

  return closest;
}

function function_6d90d69a99a38950(alertlevel, origin, radius, team) {
  var_36aa0a42bdf110df = isvector(origin) && isnumber(radius);
  hasteam = isstring(team);
  ents = undefined;

  if(hasteam && var_36aa0a42bdf110df) {
    ents = getaiarrayinradius(origin, radius, team);
  } else if(hasteam && !var_36aa0a42bdf110df) {
    ents = getaiarray(team);
  } else if(!hasteam && var_36aa0a42bdf110df) {
    ents = getaiarrayinradius(origin, radius);
  } else {
    ents = getaiarray();
  }

  assert(isarray(ents), "<dev string:x2bf>");

  if(ents.size > 0 && isstring(alertlevel) && alertlevel != "") {
    ai_array = [];

    foreach(ent in ents) {
      if(isstring(ent.alertlevel) && ent.alertlevel == alertlevel) {
        ai_array[ai_array.size] = ent;
      }
    }

    return ai_array;
  }

  return ents;
}

function function_2466c32d49675ad1(alertlevel, team) {
  ents = function_6d90d69a99a38950(alertlevel, undefined, undefined, team);
  return ents;
}

function function_fb3aa5e5cfafdf81(alertlevel, targets, team) {
  if(!isarray(targets)) {
    targets = [targets];
  }

  ents = function_2466c32d49675ad1(alertlevel, team);

  if(ents.size > 0) {
    ai_array = [];

    foreach(ent in ents) {
      if(isent(ent.enemy) && arraycontains(targets, ent.enemy)) {
        ai_array[ai_array.size] = ent;
      }
    }

    return ai_array;
  }

  return ents;
}

function function_b61550454862daa8(targets = [level.player], team = "bad_guys") {
  if(team == "bad_guys") {
    team = "axis";
  }

  vehicles = vehicle_getarray();

  if(isarray(vehicles) && vehicles.size > 0) {
    vehs = [];

    foreach(veh in vehicles) {
      if(isstring(veh.team) && veh.team == team || isstring(veh.script_team) && veh.script_team == team) {
        if(isent(veh.enemy) && arraycontains(targets, veh.enemy)) {
          vehs[vehs.size] = veh;
          continue;
        }

        turret_target = veh getturrettargetEnt();

        if(isent(turret_target) && arraycontains(targets, turret_target)) {
          vehs[vehs.size] = veh;
        }
      }
    }

    return vehs;
  }

  return vehicles;
}

function function_8e33f9165866a9d2(players) {
  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && player.sentientattackercount > 0) {
        return true;
      }
    }
  }

  return false;
}

function function_426f0eac71ed60a2(squad) {
  if(issquad(squad)) {
    return function_8e33f9165866a9d2(squad.players);
  }

  return false;
}

function function_be8701d28e71efbd(players) {
  var_d473ed7cfbe897d1 = 0;

  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && player.sentientattackercount > 0) {
        var_d473ed7cfbe897d1 += player.sentientattackercount;
      }
    }
  }

  return var_d473ed7cfbe897d1;
}

function function_8e80e4fd00155a1d(squad) {
  if(issquad(squad)) {
    return function_be8701d28e71efbd(squad.players);
  }

  return 0;
}

function function_c401f0837df862eb(squad) {
  while(issquad(squad) && !function_426f0eac71ed60a2(squad)) {
    waitframe();
  }
}

function function_befbf25eb5dd5667(squad) {
  while(function_426f0eac71ed60a2(squad)) {
    waitframe();
  }
}

function function_25592a59fb9de67c(value) {
  color = (0.309804, 0.152941, 0.623529);

  if(value < 0.32) {
    frac = scalerp(value, 0, 0.32, 0, 1);
    color = vectorlerp((0.309804, 0.152941, 0.623529), (0.937255, 0.309804, 0.309804), frac);
  } else if(value < 0.64) {
    frac = scalerp(value, 0.32, 0.64, 0, 1);
    color = vectorlerp((0.937255, 0.309804, 0.309804), (0.937255, 0.623529, 0.309804), frac);
  } else if(value < 0.96) {
    frac = scalerp(value, 0.64, 0.96, 0, 1);
    color = vectorlerp((0.937255, 0.623529, 0.309804), (0.937255, 0.937255, 0.309804), frac);
  } else {
    frac = scalerp(value, 0.96, 1, 0, 1);
    color = vectorlerp((0.937255, 0.937255, 0.309804), (0.937255, 0.937255, 0.937255), frac);
  }

  return color;
}

function function_38325378bdc09e81(state) {
  switch (state) {
    default:
      break;
    case #"hash_1c39674e5b0de0f3":
      return (0.937255, 0.937255, 0.937255);
    case #"hash_186d745a92c317d9":
      return (0.937255, 0.937255, 0.309804);
    case #"hash_3015d6b4c9f55525":
      return (0.937255, 0.623529, 0.309804);
    case #"hash_9e02cd4a0f3ca981":
      return (0.937255, 0.309804, 0.309804);
    case #"hash_7b6614415d1b2e48":
      return (0.309804, 0.623529, 0.937255);
  }

  return (1, 1, 1);
}

function function_c90113f46cd1abe8(ai) {
  if(issentient(ai)) {
    if(ai.stealth_enabled && isnumber(ai.stealth_bsmstate)) {
      switch (ai.stealth_bsmstate) {
        case 0:
          return "idle";
        case 1:
          return "investigate";
        case 2:
          return "hunt";
        case 3:
          return "combat";
        case 4:
        default:
          return "???";
      }
    } else {
      return (ai.alertlevel == "noncombat" ? "idle" : ai.alertlevel);
    }
  }

  return "???";
}

function function_c8c5f9c0ee8f80c0(state = "") {
  color = undefined;
  assert(isstring(state), "<dev string:x2f6>");

  switch (state) {
    case #"hash_d2a4c56b6b9ff274":
    default:
      color = (randomfloatrange(0.5, 1), randomfloatrange(0.5, 1), randomfloatrange(0.5, 1));
      break;
    case #"hash_1c39674e5b0de0f3":
    case #"hash_4d6a329017fe1bd0":
    case #"hash_9128327eb51e0b7b":
    case #"hash_c6076a90d1a76064":
      color = (0.72974, 0.72974, 0.72974);
      break;
    case #"hash_186d745a92c317d9":
    case #"hash_21c69ec47c409a66":
    case #"hash_37bb23543c319104":
    case #"hash_e21b072df2b47f94":
      color = (0.937255, 0.937255, 0.309804);
      break;
    case #"hash_2d1406e602f0875d":
    case #"hash_9e02cd4a0f3ca981":
      color = (0.937255, 0.309804, 0.309804);
      break;
  }

  return color;
}