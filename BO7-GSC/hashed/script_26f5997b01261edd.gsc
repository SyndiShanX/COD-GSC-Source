/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26f5997b01261edd.gsc
**********************************************/

#using script_49e4a4c208f44b76;

#namespace dvars;

function function_b73670613c3c0546() {
  if(!isDefined(level.var_c29605e227613218)) {
    level.var_c29605e227613218 = game_utility::getgametype();

    if(isbrgamemode()) {
      level.var_c29605e227613218 = "br";
    } else {
      level.var_c29605e227613218 = game_utility::getgametype();
    }
  }

  return level.var_c29605e227613218;
}

function dvarintvalue(dvar, defval, minval, maxval) {
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", dvar);

  if(!isdvardefined(dvar)) {
    setDvar(dvar, defval);
    return defval;
  }

  value = getdvarint(dvar);

  if(value > maxval) {
    value = maxval;
  } else if(value < minval) {
    value = minval;
  } else {
    return value;
  }

  setDvar(dvar, value);
  return value;
}

function dvarfloatvalue(dvar, defval, minval, maxval) {
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", dvar);

  if(!isdvardefined(dvar)) {
    setDvar(dvar, defval);
    return defval;
  }

  value = getdvarfloat(dvar);

  if(value > maxval) {
    value = maxval;
  } else if(value < minval) {
    value = minval;
  } else {
    return value;
  }

  setDvar(dvar, value);
  return value;
}

function registerwatchdvarint(namestring, defaultvalue) {
  dvarstring = hashcat(@ "scr_", function_b73670613c3c0546(), "_", namestring);

  if(getdvarint(dvarstring, -1) == -1) {
    setDvar(dvarstring, defaultvalue);
  }

  level.watchdvars[dvarstring] = spawnStruct();
  level.watchdvars[dvarstring].value = getdvarint(dvarstring, defaultvalue);
  level.watchdvars[dvarstring].type = "int";
  level.watchdvars[dvarstring].notifystring = "update_" + namestring;
}

function registerwatchdvarfloat(namestring, defaultvalue) {
  dvarstring = hashcat(@ "scr_", function_b73670613c3c0546(), "_", namestring);

  if(getdvarfloat(dvarstring, -1) == -1) {
    setDvar(dvarstring, defaultvalue);
  }

  level.watchdvars[dvarstring] = spawnStruct();
  level.watchdvars[dvarstring].value = getdvarfloat(dvarstring, defaultvalue);
  level.watchdvars[dvarstring].type = "float";
  level.watchdvars[dvarstring].notifystring = "update_" + namestring;
}

function registerwatchdvar(namestring, defaultvalue) {
  dvarstring = hashcat(@ "scr_", function_b73670613c3c0546(), "_", namestring);

  if(getDvar(dvarstring, "") == "") {
    setDvar(dvarstring, defaultvalue);
  }

  level.watchdvars[dvarstring] = spawnStruct();
  level.watchdvars[dvarstring].value = getDvar(dvarstring, defaultvalue);
  level.watchdvars[dvarstring].type = "string";
  level.watchdvars[dvarstring].notifystring = "update_" + namestring;
}

function setoverridewatchdvar(dvarstring, value) {
  dvarhash = hashcat(@ "scr_", function_b73670613c3c0546(), "_", dvarstring);
  level.overridewatchdvars[dvarhash] = value;
}

function getwatcheddvar(dvarstring) {
  dvarhash = function_1165fde71640a2d1(dvarstring);

  if(isDefined(level.overridewatchdvars[dvarhash])) {
    return level.overridewatchdvars[dvarhash];
  }

  if(isDefined(level.watchdvars[dvarhash]) && isDefined(level.watchdvars[dvarhash].value)) {
    return level.watchdvars[dvarhash].value;
  }

  return;
}

function function_1165fde71640a2d1(dvarstring) {
  return hashcat(@ "scr_", function_b73670613c3c0546(), "_", dvarstring);
}

function updatewatcheddvarsexecute() {
  if(!isDefined(level.watchdvars)) {
    return;
  }

  watchdvars = getarraykeys(level.watchdvars);

  foreach(dvarstring in watchdvars) {
    if(level.watchdvars[dvarstring].type == "string") {
      dvarvalue = getproperty(dvarstring, level.watchdvars[dvarstring].value);
    } else if(level.watchdvars[dvarstring].type == "float") {
      dvarvalue = getfloatproperty(dvarstring, level.watchdvars[dvarstring].value);
    } else {
      dvarvalue = getintproperty(dvarstring, level.watchdvars[dvarstring].value);
    }

    if(dvarvalue != level.watchdvars[dvarstring].value) {
      level.watchdvars[dvarstring].value = dvarvalue;
      level notify(level.watchdvars[dvarstring].notifystring, dvarvalue);
    }
  }
}

function updatewatcheddvars() {
  while(game["state"] == "playing") {
    updatewatcheddvarsexecute();
    wait 1;
  }
}

function getproperty(dvar, defvalue) {
  value = defvalue;

  setdevdvarifuninitialized(dvar, defvalue);

  value = getDvar(dvar, defvalue);
  return value;
}

function getintproperty(dvar, defvalue) {
  value = defvalue;

  setdevdvarifuninitialized(dvar, defvalue);

  value = getdvarint(dvar, defvalue);
  return value;
}

function getfloatproperty(dvar, defvalue) {
  value = defvalue;

  setdevdvarifuninitialized(dvar, defvalue);

  value = getdvarfloat(dvar, defvalue);
  return value;
}

function getoverridedvarintexceptmatchrulesvalues(override, fallback) {
  return getdvarint(override, getdvarint(fallback));
}

function getoverridedvarfloatexceptmatchrulesvalues(override, fallback) {
  return getdvarfloat(override, getdvarfloat(fallback));
}

function getoverridedvarexceptmatchrulesvalues(override, fallback) {
  return getDvar(override, getDvar(fallback));
}

function function_60bcfae5d310eb1f(class, member) {
  assert(isusingmatchrulesdata());
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", member);
  data = getmatchrulesdata(class, member);

  if(getbuildversion() == "SHIP" || getDvar(dvar, "") == "") {
    setdynamicdvar(dvar, data);
  }
}

function function_99012ab10f8154de(class, member) {
  rulevalue = getmatchrulesdata(class, member);
  setdynamicdvar(function_1165fde71640a2d1(member), rulevalue);
  return rulevalue;
}

function function_13909a5327c395b9(member, defvalue = 0) {
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", member);
  return getdvarint(dvar, defvalue);
}

function function_80a5871795f1cd82(member, defvalue = 0) {
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", member);
  return getdvarfloat(dvar, defvalue);
}

function function_a0cb357a2cd424f8(member, defvalue = "") {
  dvar = hashcat(@ "scr_", function_b73670613c3c0546(), "_", member);
  return getDvar(dvar, defvalue);
}

function function_f0fc15052d9d9921() {
  level notify(#"hash_9c6f3299b011d718");
  level endon(#"hash_9c6f3299b011d718");

  while(true) {
    level waittill(#"host_migration_begin");
    setdevdvarifuninitialized(@ "hash_7ae9abc841dc9c4b", 15);
    setdevdvarifuninitialized(@ "hash_fe0a46289ab091e1", level.radarviewtime);
    setdevdvarifuninitialized(@ "hash_5bded6d7c75e5248", "<dev string:x24>");
    setdevdvarifuninitialized(@ "scr_devchangetimelimit", -1);
    setdevdvarifuninitialized(@ "hash_681596f27a5e0f7a", 30);
    setdevdvarifuninitialized(@ "hash_9d27a693c0c7d81b", 60);
  }
}

# /