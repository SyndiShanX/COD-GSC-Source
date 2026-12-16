/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\stationary_notes.gsc
*******************************************/

#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\flags;

#namespace stationary_notes;

function private autoexec __init__system__() {
  system::register(#"hash_6707069c88c25a2d", undefined, &function_6a5f48a7cfe84d93, undefined);
}

function private function_6a5f48a7cfe84d93() {
  level.snotes = {
    #var_53ab521783d370f8: [], #var_468519311ceab380: [], #var_f15f69becfd47dd: []
  };
}

function snote_init() {
  if(getdvarint(@ "hash_219e4eb52e9a22d8", 1) == 0) {
    return;
  }

  utility::flag_init("snote_init");

  if(utility::flag_exist("create_script_initialized")) {
    utility::flag_wait("create_script_initialized");
  }

  wait 1;
  scriptable::scriptable_addusedcallbackbypart("stationary_note", &snote_onuse);
  utility::registersharedfunc(#"stationary_note", #"hash_860b59eaf1145faf", &function_a00bdf6db2844306);
  utility::registersharedfunc(#"stationary_note", #"hash_e640049ec08a4763", &function_300cd20324af67f4);
  utility::registersharedfunc(#"stationary_note", #"hash_8ff3de17d5325e1a", &function_6635a3159203eb6b);
  utility::registersharedfunc(#"stationary_note", #"hash_b4b77c610a16479", &function_a4aafd00314826fc);
  function_ef53fa0bce20504e();
  var_91e169bae7448cc8 = utility::getStructArray("stationary_note", "script_noteworthy");
  flags::function_2f3408423ccc9b2e("prematch_done");
  waitframe();

  foreach(loc in var_91e169bae7448cc8) {
    if(!isDefined(loc.targetname)) {
      continue;
    }

    function_1678b39fffacc68e(loc);
    function_d7be0460e18916b7(loc);
  }

  utility::flag_set("snote_init");
}

function private function_ef53fa0bce20504e() {
  mapinfobundle = getactivemapinfobundle();

  if(!isDefined(mapinfobundle.stationarynotelist)) {
    return;
  }

  var_4339b18de9487d95 = getscriptbundlefieldvalue(mapinfobundle.stationarynotelist, #"stationarynotelist");

  if(!isDefined(var_4339b18de9487d95) || var_4339b18de9487d95.size == 0) {
    return;
  }

  if(!isDefined(level.snotes.bundledata)) {
    level.snotes.bundledata = [];
  }

  foreach(index, note in var_4339b18de9487d95) {
    if(isDefined(note.stationarynotetype)) {
      level.snotes.bundledata[note.stationarynotetype] = getscriptbundle(note.stationarynotetype);
      level.snotes.bundledata[note.stationarynotetype].index = index;
    }
  }
}

function function_1678b39fffacc68e(location) {
  noteid = function_a00bdf6db2844306(location.targetname);

  if(!isDefined(noteid) || getdvarint(hashcat(@ "hash_edfea81b4d377fe", noteid))) {
    function_a35cbe30981a01bb(location);
    return false;
  }

  return true;
}

function function_a35cbe30981a01bb(location) {
  location.nospawn = 1;
}

function function_89899e6d44ef9b0(loc) {
  if(level.snotes.var_468519311ceab380[loc.targetname]) {
    return level.snotes.var_468519311ceab380[loc.targetname];
  }

  scriptable = function_dbd0f7557e0808a8(loc.targetname);

  if(scriptable) {
    return scriptable;
  }

  if(isDefined(loc.script_label)) {
    switch (loc.script_label) {
      case #"hash_2733f40fe0971ec8":
      case #"hash_7e9f9bd1b795e50f":
      case #"hash_b5afd08c3473356c":
        return loc.script_label;
    }
  }

  switch (loc.targetname) {
    case #"hash_3eeac6c8aeddd4c9":
      return "stationary_note_computer";
  }

  if(!isDefined(loc.model)) {
    return "stationary_note_paper";
  }

  switch (loc.model) {
    case #"hash_5dcc1e3a006a7e07":
      return "stationary_note_paper";
    default:
      return "stationary_note_paper";
  }
}

function function_2862b36e46b40121(targetname, scriptableref) {
  level.snotes.var_468519311ceab380[targetname] = scriptableref;
}

function function_87d14bbfa2eabb88(key, noteref) {
  level.snotes.var_f15f69becfd47dd[key] = noteref;
}

function function_a00bdf6db2844306(noteref) {
  if(!isDefined(level.snotes.bundledata)) {
    return;
  }

  var_73ada3f7fdcbef2b = getxhash(noteref);

  foreach(note in level.snotes.bundledata) {
    if(note.ref == var_73ada3f7fdcbef2b) {
      return note.id;
    }
  }
}

function function_dbd0f7557e0808a8(noteref) {
  if(!isDefined(level.snotes.bundledata)) {
    return;
  }

  var_73ada3f7fdcbef2b = getxhash(noteref);

  foreach(note in level.snotes.bundledata) {
    if(note.ref == var_73ada3f7fdcbef2b) {
      return note.scriptable;
    }
  }
}

function function_d7be0460e18916b7(loc) {
  if(loc.nospawn) {
    return;
  }

  noteref = loc.targetname;

  if(isDefined(level.snotes.var_f15f69becfd47dd[noteref])) {
    noteref = level.snotes.var_f15f69becfd47dd[noteref];
  }

  scriptablename = function_89899e6d44ef9b0(loc);

  if(!isDefined(loc.angles)) {
    loc.angles = (0, 0, 0);
  }

  noteid = function_a00bdf6db2844306(noteref);

  if(isDefined(noteid)) {
    scriptable = spawnscriptable(scriptablename, loc.origin, loc.angles + (90, 0, 0));
    scriptable.noteid = noteid;

    if(isDefined(loc.challenge)) {
      scriptable.challenge = loc.challenge;
    }

    level.snotes.var_53ab521783d370f8[level.snotes.var_53ab521783d370f8.size] = scriptable;
  }
}

function snote_onuse(instance, part, state, player, bautouse, usestring) {
  thread function_f4973cf88e4e6a01(instance, part, state, player, bautouse, usestring);
}

function function_a4aafd00314826fc(origin) {
  note = function_47c86977a18df38b(level.snotes.var_53ab521783d370f8, origin);
  return note;
}

function private function_f4973cf88e4e6a01(instance, part, state, player, bautouse, usestring) {
  level endon(#"game_ended");
  instance endon(#"entitydeleted");
  player endon(#"disconnect");
  level callback::callback(#"hash_c2df46fb47225709", {
    #player: player, #instance: instance
  });
  level thread function_44d0cf0e7933a730(instance);

  if(instance.type == "stationary_note_computer") {
    challenges::function_37e945722d6497f3(player, "pmc_read_email", 1);
  }

  challenges::function_37e945722d6497f3(player, instance.challenge, 1, 1);
  function_6635a3159203eb6b(instance, player);
  waitframe();
  player setclientomnvar("ui_immovable_note", instance.noteid);
  instance thread function_d2ff91002c7769b2(player);
  instance thread function_316f23bb0b9c5a83(player);
  waitframe();
  player setclientomnvar("ui_immovable_note", 0);
}

function private function_d2ff91002c7769b2(player) {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  player endon(#"disconnect");
  player endon(#"note_closed");
  self disablescriptableplayeruse(player);

  for(;;) {
    player waittill(#"luinotifyserver", message, value);

    if(message == "exit_immovable_note") {
      level callback::callback(#"hash_a453549b6df822f9", {
        #player: player, #instance: self
      });
      self enablescriptableplayeruse(player);
      player notify(#"note_closed");
    }
  }
}

function private function_316f23bb0b9c5a83(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"note_closed");
  position = self.origin;

  for(;;) {
    if(!isDefined(self) || distance2dsquared(position, player.origin) >= 15625) {
      player setclientomnvar("ui_immovable_note", -1);
      return;
    }

    wait 0.1;
  }
}

function private function_44d0cf0e7933a730(instance) {
  position = (0, 0, 0);

  if(isDefined(instance) && isDefined(instance.origin)) {
    position = instance.origin;
  }

  eventparams = ["pos_x", position[0], "pos_y", position[1], "pos_z", position[2], "time_since_match_start_ms", game_utility::gettimepassed(), "id", instance.noteid];
  dlog_recordevent("dlog_event_br_snote_used", eventparams);
}

function private function_300cd20324af67f4(origin, var_c97844149dd4da34) {
  if(!(isDefined(origin) && isDefined(level.snotes.var_53ab521783d370f8))) {
    logprint("<dev string:x24>" + origin);

    return;
  }

  var_4ca84c4af87e0d37 = function_47c86977a18df38b(level.snotes.var_53ab521783d370f8, origin, 256);

  if(!isDefined(var_4ca84c4af87e0d37)) {
    return;
  }

  var_4ca84c4af87e0d37.var_c97844149dd4da34 = var_c97844149dd4da34;
}

function private function_6635a3159203eb6b(var_d497cdb3c911937e, player) {
  instance = var_d497cdb3c911937e;

  if(isvector(var_d497cdb3c911937e)) {
    instance = function_47c86977a18df38b(level.snotes.var_53ab521783d370f8, var_d497cdb3c911937e, 256);
  }

  if(isDefined(instance.var_c97844149dd4da34)) {
    if(player function_5c766d1d0140b86("ui_note_num_input")) {
      var_a2be06b666b1522e = 0;
      code = 0;
      var_882400b3c3db879b = 0;

      if(isarray(instance.var_c97844149dd4da34)) {
        var_a2be06b666b1522e = instance.var_c97844149dd4da34.size;
        code = "";

        for(i = 0; i < instance.var_c97844149dd4da34.size; i++) {
          code += instance.var_c97844149dd4da34[i];
        }

        code = int(code);
      } else if(isint(instance.var_c97844149dd4da34)) {
        tempstring = string(instance.var_c97844149dd4da34);
        var_a2be06b666b1522e = tempstring.size;
        code = instance.var_c97844149dd4da34;
      }

      player function_48827064235eb1cc(var_a2be06b666b1522e);
      player function_20f1805e9e28a79a(code);
    }

    return;
  }

  if(player function_5c766d1d0140b86("ui_note_num_input")) {
    player function_48827064235eb1cc(0);
    player function_20f1805e9e28a79a(0);
  }
}

function function_c45a81c206cafbee() {
  return playerunpackdatafromomnvar("ui_note_num_input", 0, 4);
}

function function_3456c512ef6d7ae4() {
  return playerunpackdatafromomnvar("ui_note_num_input", 4, 27);
}

function function_48827064235eb1cc(var_1e4b3b0b9b3611ae) {
  function_2790b22c4ec63081(0, var_1e4b3b0b9b3611ae);
}

function function_20f1805e9e28a79a(var_56356be880904e14) {
  function_2790b22c4ec63081(1, var_56356be880904e14);
}

function function_2790b22c4ec63081(dataref, value) {
  assert(isPlayer(self));
  [bitoffset, bitwidth, var_48646764f8a928fa, value] = function_f68229fcaae10ba8(dataref, value);

  if(var_48646764f8a928fa == "") {
    return;
  }

  playerpackdataintoomnvar(var_48646764f8a928fa, value, bitoffset, bitwidth);
}

function function_f68229fcaae10ba8(dataref, value) {
  bitoffset = 0;
  bitwidth = 0;
  var_48646764f8a928fa = "";

  switch (dataref) {
    case 0:
      [bitoffset, bitwidth] = [0, 4];
      var_48646764f8a928fa = "ui_note_num_input";
      break;
    case 1:
      [bitoffset, bitwidth] = [4, 27];
      var_48646764f8a928fa = "ui_note_num_input";
      break;
    default:
      assertmsg("<dev string:x64>" + dataref + "<dev string:x73>");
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
  repackedvalue = cleanedbase | var_4f8c437e3c881604;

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