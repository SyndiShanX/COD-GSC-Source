/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_keypad_util.gsc
******************************************************/

#namespace br_keypad_util;

function getkeypadstatefromomnvar() {
  return playerunpackdatafromomnvar("ui_keypad_data", 0, 2);
}

function getkeypadcodelengthfromomnvar() {
  return playerunpackdatafromomnvar("ui_keypad_data", 2, 4);
}

function playersetkeypadstateindex(stateindex) {
  playersetomnvarkeypad(0, stateindex);
}

function playersetkeypadcodelengthindex(codelengthindex) {
  playersetomnvarkeypad(1, codelengthindex);
}

function function_1797b505e547da15(var_2bbe690744ba4ce6) {
  playersetomnvarkeypad(2, var_2bbe690744ba4ce6);
}

function function_81e90d6b02c1f881(objid) {
  if(!isDefined(objid)) {
    objid = 15;
  } else if(objid > 14) {
    assertmsg("<dev string:x24>" + objid + "<dev string:x59>");
    return;
  }

  playersetomnvarkeypad(3, objid);
}

function function_be07302388f0b8ad(attemptsremaining) {
  if(!isDefined(attemptsremaining)) {
    attemptsremaining = 3;
  } else if(attemptsremaining > 14) {
    assertmsg("<dev string:x8b>" + attemptsremaining + "<dev string:xd2>");
    return;
  }

  playersetomnvarkeypad(4, attemptsremaining);
}

function function_c687623ea57f1aea(var_b5f8506548207a1e, var_f7d2fe7c55c17076, objid) {
  var_f063abde4346430c = 0;

  if(!isDefined(objid)) {
    objid = 15;
  } else if(objid >= 15) {
    assertmsg("<dev string:x110>" + objid + "<dev string:x145>" + 15 + "<dev string:x176>");
    return;
  }

  shift = 0;
  var_f063abde4346430c |= objid << shift;
  i = 0;

  foreach(digit in var_b5f8506548207a1e) {
    shift = i * 4 + 4;

    if(i < var_f7d2fe7c55c17076) {
      var_f063abde4346430c |= digit << shift;
    } else {
      var_f063abde4346430c |= 10 << shift;
    }

    i++;
  }

  while(i < 4) {
    shift = i * 4 + 4;
    var_f063abde4346430c |= 15 << shift;
    i++;
  }

  self setclientomnvar("ui_vault_code_known_digits", int(var_f063abde4346430c));
}

function playersetomnvarkeypad(dataref, value) {
  assert(isPlayer(self));
  [bitoffset, bitwidth, var_48646764f8a928fa, value] = getkeypadomnvarbitpackinginfo(dataref, value);

  if(var_48646764f8a928fa == "") {
    return;
  }

  playerpackdataintoomnvar(var_48646764f8a928fa, value, bitoffset, bitwidth);
}

function getkeypadomnvarbitpackinginfo(dataref, value) {
  bitoffset = 0;
  bitwidth = 0;
  var_48646764f8a928fa = "";

  switch (dataref) {
    case 0:
      [bitoffset, bitwidth] = [0, 2];
      var_48646764f8a928fa = "ui_keypad_data";
      break;
    case 1:
      [bitoffset, bitwidth] = [2, 4];
      var_48646764f8a928fa = "ui_keypad_data";
      break;
    case 2:
      [bitoffset, bitwidth] = [6, 4];
      var_48646764f8a928fa = "ui_keypad_data";
      break;
    case 3:
      [bitoffset, bitwidth] = [10, 8];
      var_48646764f8a928fa = "ui_keypad_data";
      break;
    case 4:
      [bitoffset, bitwidth] = [18, 4];
      var_48646764f8a928fa = "ui_keypad_data";
      break;
    default:
      assertmsg("<dev string:x178>" + dataref + "<dev string:x18e>");
      break;
  }

  return [bitoffset, bitwidth, var_48646764f8a928fa, value];
}

function playerpackdataintoomnvar(var_48646764f8a928fa, value, bitoffset, bitwidth) {
  mask = (1 << bitwidth) - 1;
  var_4f8c437e3c881604 = (value &mask) << bitoffset;
  invertedmask = ~(mask << bitoffset);
  prevvalue = self getclientomnvar(var_48646764f8a928fa);
  cleanedbase = prevvalue &invertedmask;
  repackedvalue = cleanedbase + var_4f8c437e3c881604;

  if(repackedvalue != prevvalue) {
    self setclientomnvar(var_48646764f8a928fa, repackedvalue);
  }
}

function playerunpackdatafromomnvar(var_48646764f8a928fa, var_8e0a517bef5fb5a9, var_53c51112e5802e4) {
  prevvalue = self getclientomnvar(var_48646764f8a928fa);
  var_cea83b4cc1899b3b = (1 << var_53c51112e5802e4) - 1;
  bitarray = prevvalue >> var_8e0a517bef5fb5a9;
  var_bac42972dbfdc667 = var_cea83b4cc1899b3b &bitarray;
  return var_bac42972dbfdc667;
}