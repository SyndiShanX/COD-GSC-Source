/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_keypad.gsc
***********************************************/

#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2b226a8794930a38;

function function_c4ebca8f7435b099(targetname, code, var_526dd43ba7802c1a, var_bf8f0b27690d6415, exitcallback) {
  level endon(#"game_ended");

  while(!isDefined(level.struct_class_names)) {
    waitframe();
  }

  scriptable::function_369a834929711390("maphint_keypad_bunker_interior", &keypadscriptableused);
  scriptable::scriptable_addusedcallbackbypart("maphint_keypad_bunker_interior", &keypadscriptableused);
  assert(isDefined(targetname), "<dev string:x24>");
  keypadloc = utility::getStruct(targetname, "targetname");
  keypadloc.keypad = spawnscriptable("maphint_keypad_bunker_interior_zm", keypadloc.origin);
  keypadloc.keypad interaction::function_316e9b54139e4683(&function_bf179109aace733c);
  level thread function_f3db94c7cb6b6461(keypadloc.keypad);

  if(!isDefined(code)) {
    code = function_36d93f79a0a3cb14(3);
  }

  logstring("PASSWORD OF THIS ROUND IS " + code[0] + ", " + code[1] + ", " + code[2]);
  keypadloc.keypad function_8c6104cb9451ce92(code, var_526dd43ba7802c1a, var_bf8f0b27690d6415, exitcallback);
}

function function_bf179109aace733c(interact, player) {
  if(level.mapname == "zm_sat_ruby" && zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #var_26bbd300351fde34: 0, #string: &"zm_sat_ruby/enter_code", #type: "HINT_BUTTON"};
  }

  if(!zm_quest::function_b0a5181ebe7bb905()) {
    return {
      #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #icon: "ui_icon_zm_ping_keypad", #buttoncallout: &"shared_hintstrings/keypad_button", #description: &"shared_hintstrings/keypad_des", #title: &"shared_hintstrings/keypad_title", #string: &"mp_br_ingame/map_hint_keypad", #type: "HINT_BUTTON"};
}

function function_bebaa5a1934240f9(var_cc0fe43527e896fa) {
  level.var_aaa5630f3fbe7f91 = ["sign_numbers_zero_01", "sign_numbers_one_01", "sign_numbers_two_01", "sign_numbers_three_01", "sign_numbers_four_01", "sign_numbers_five_01", "sign_numbers_six_01", "sign_numbers_seven_01", "sign_numbers_eight_01", "sign_numbers_nine_01"];
  var_4cf6cd7aeab13aec = utility::getStructArray("keypad_password_hint", "targetname");

  if(isDefined(var_cc0fe43527e896fa)) {
    code = var_cc0fe43527e896fa;
  } else {
    assertmsg("<dev string:x4f>");
  }

  foreach(index, pos in var_4cf6cd7aeab13aec) {
    if(isDefined(pos.script_noteworthy)) {
      var_9da686f6cadf3540 = int(pos.script_noteworthy);
      pos.mdl = utility::spawn_model(level.var_aaa5630f3fbe7f91[code[var_9da686f6cadf3540]], pos.origin, pos.angles);
      continue;
    }

    pos.mdl = utility::spawn_model(level.var_aaa5630f3fbe7f91[code[index]], pos.origin, pos.angles);
  }
}

function function_21da8f66c16f3fbb(targetname) {
  level notify(#"hash_4c8f0fee920e335e");
  keypadloc = utility::getStruct(targetname, "targetname");

  if(isDefined(keypadloc.keypad)) {
    keypadloc.keypad notify(#"death");
    keypadloc.keypad freescriptable();
  }
}

function function_8c6104cb9451ce92(code, var_526dd43ba7802c1a, var_bf8f0b27690d6415, exitcallback) {
  self.codelength = code.size;
  self.code = [];
  self.code["string"] = "";
  self.successfunction = var_526dd43ba7802c1a ?? &function_ab9223c2b70da78;
  self.failfunction = var_bf8f0b27690d6415 ?? &function_7e7f3fc428f0a7c3;
  self.exitfunction = exitcallback ?? &function_84e15d4a2a7d401f;

  for(i = 0; i < code.size; i++) {
    self.code["string"] = self.code["string"] + code[i];
  }
}

function function_ab9223c2b70da78(keypad) {
  iprintlnbold("<dev string:x6f>");
}

function function_7e7f3fc428f0a7c3(player) {}

function function_84e15d4a2a7d401f(player) {
  function_8d3952c66b701e0(player);
}

function function_8d3952c66b701e0(player) {
  if(!isDefined(self.var_9ab0302b0dbd7ba7)) {
    self.var_9ab0302b0dbd7ba7 = 3;
  }

  self.var_9ab0302b0dbd7ba7--;

  if(self.var_9ab0302b0dbd7ba7 == 0) {
    self.var_94d1ab5da995e573 = 1;
    thread function_3c8cedd7b52a876c();
  }
}

function function_3c8cedd7b52a876c() {
  level endon(#"game_ended");
  level waittill(#"on_round_end");
  self.var_94d1ab5da995e573 = undefined;
  self.var_9ab0302b0dbd7ba7 = 3;
  self setscriptablepartstate(self function_84ad2f70189ee7c3(), "on");
}

function function_5bcf2d564827e74a(loc, hint) {
  var_1d6268b38dc5548c = utility::getStructArray(loc.target, "targetname");

  for(i = 0; i < hint.size; i++) {
    model = spawn("script_model", var_1d6268b38dc5548c[i].origin);
    model setModel(level.var_aaa5630f3fbe7f91[hint[i]]);
    model.angles = var_1d6268b38dc5548c[i].angles;
  }
}

function function_36d93f79a0a3cb14(codelength) {
  numbers = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
  numbers = arrayrandomize(numbers);
  code = [];

  for(i = 0; i < codelength; i++) {
    code[i] = numbers[i];
  }

  return code;
}

function keypadscriptableused(instance, part, state, player, bautouse, usestring) {
  level thread _keypadscriptableused(instance, part, state, player, bautouse);
}

function _keypadscriptableused(instance, part, state, player, bautouse) {
  level endon(#"game_ended");
  assert(part == "<dev string:x85>" || part == "<dev string:xa4>");
  instance setscriptablepartstate(part, "off");

  if(soundexists("evt_mq_keypad_button_press")) {
    playsoundatpos(instance.origin, "evt_mq_keypad_button_press");
  }

  player keypad_playerinteractwithkeypadloop(instance);

  if(isDefined(player)) {
    player playersetkeypadstateindex(0);
  }

  if(!isDefined(instance)) {
    if(isDefined(player)) {
      player val::reset_all("keypad_used");
      player notify(#"hash_106f948c86580e1a");
    }

    return;
  }

  wait 0.5;

  if(isDefined(instance) && instance.var_94d1ab5da995e573) {
    return;
  }

  if(!isDefined(instance) || instance.var_5ac3c9eabd97954d) {
    level notify(#"hash_4c8f0fee920e335e");
    waitframe();

    if(isDefined(instance)) {
      instance freescriptable();
    }

    return;
  }

  instance setscriptablepartstate(part, "on");
}

function keypad_playerinteractwithkeypadloop(instance) {
  level endon(#"game_ended");
  instance endon(#"death");
  self endon(#"hash_106f948c86580e1a");
  params = spawnStruct();
  params.player = self;
  level callback::callback("player_enter_keypad_code", params);
  thread keypad_playeridlewatch();
  thread keypad_damagedeathdisconnectwatch();
  thread function_6a6dbaffde604974();
  playersetkeypadstateindex(1);
  codelength = 8;

  if(isDefined(instance.codelength)) {
    codelength = instance.codelength;
  }

  playersetkeypadcodelengthindex(codelength);

  while(isDefined(self) && getkeypadstatefromomnvar() != 0) {
    self waittill(#"luinotifyserver", message, value);

    if(isDefined(message)) {
      if(message == "submit_br_keypad") {
        if(getdvarint(@ "scr_br_bunker_keypad_refresh_idle_timer_on_try", 0)) {
          thread keypad_playeridlewatch();
        }

        if(isDefined(instance.code) && iscodecorrect(instance, value)) {
          playersetkeypadstateindex(2);

          if(soundexists("evt_mq_keypad_code_correct")) {
            playsoundatpos(self.origin, "evt_mq_keypad_code_correct");
          }

          level notify(#"hash_83d4e3888cbc69b8", 1);
          instance.codestatus = 2;

          if(isDefined(instance.successfunction)) {
            [[instance.successfunction]](instance);
          }

          instance.var_5ac3c9eabd97954d = 1;
          break;
        } else {
          if(soundexists("evt_mq_keypad_code_incorrect")) {
            playsoundatpos(self.origin, "evt_mq_keypad_code_incorrect");
          }

          level notify(#"hash_83d4e3888cbc69b8", 0);
          instance.codestatus = 3;

          if(isDefined(instance.failfunction)) {
            instance[[instance.failfunction]](self);
          }

          playersetkeypadstateindex(3);
          waitframe();

          if(isDefined(self)) {
            playersetkeypadstateindex(1);
          }

          if(instance.var_94d1ab5da995e573) {
            break;
          }
        }

        continue;
      }

      if(message == "exit_br_keypad") {
        instance.codestatus = 3;

        if(isDefined(instance.exitfunction)) {
          instance[[instance.exitfunction]](self);
        }

        break;
      }
    }
  }

  val::reset_all("keypad_used");
  self notify(#"hash_f9f3bfb2358365f1");
}

function keypad_damagedeathdisconnectwatch() {
  self endon(#"hash_106f948c86580e1a");
  level endon(#"game_ended");
  utility::waittill_any("death", "disconnect", "damage");

  if(zm_utility::function_de1e44f3eebff7d(self)) {
    val::reset_all("keypad_used");
  }

  self notify(#"hash_106f948c86580e1a");
}

function function_6a6dbaffde604974() {
  self endon(#"hash_106f948c86580e1a");
  level endon(#"game_ended");
  self waittill(#"last_stand_enter");
  val::reset_all("keypad_used");
  self notify(#"hash_106f948c86580e1a");
}

function keypad_playeridlewatch() {
  self endon(#"hash_106f948c86580e1a");
  self notify(#"keypad_playeridlewatch");
  self endon(#"keypad_playeridlewatch");
  val::set("keypad_used", "ignoreme", 1);
  wait getdvarint(@ "hash_778fef1bd71d5583", 30);
  val::reset_all("keypad_used");
  self notify(#"hash_106f948c86580e1a");
}

function iscodecorrect(instance, value) {
  if(!isDefined(instance.code["string"])) {
    return;
  }

  var_ee6cc3252920926f = int(instance.code["string"]);

  if(value == var_ee6cc3252920926f) {
    return 1;
  }

  return 0;
}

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
    default:
      assertmsg("<dev string:xbb>" + dataref + "<dev string:xd1>");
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

function function_f3db94c7cb6b6461(keypad) {
  level endon(#"game_ended");
  level endon(#"hash_4c8f0fee920e335e");

  while(isDefined(keypad)) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.interactions_disabled) {
        keypad disablescriptableplayeruse(player);
        continue;
      }

      keypad enablescriptableplayeruse(player);
    }

    waitframe();
  }
}