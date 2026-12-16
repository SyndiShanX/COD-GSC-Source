/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fd8b25d8184394a.gsc
**********************************************/

#using script_31ee2a173f3499b7;
#using scripts\common\utility;

#namespace namespace_ab0b58941ac159d4;

function main() {
  if(function_62a9ea5f72c0ade1()) {
    function_76549a58155a05("ftuetiplist:ftuetips_list_ztron");
    thread function_3d9cf9aacfd9cbd();
    return;
  }

  thread function_7f61aca43ae4ba3d();
}

function function_62a9ea5f72c0ade1() {
  return getdvarint(@ "hash_c0e1c1320b98600e", 1) != 0;
}

function function_76549a58155a05(var_3b581115eee4dfcc) {
  if(function_62a9ea5f72c0ade1()) {
    var_9ba9b49ab90e094e = getscriptbundle(var_3b581115eee4dfcc);

    if(isDefined(var_9ba9b49ab90e094e)) {
      level.ztron.ftuetips_table = [];
      index = 1;

      foreach(bundle in var_9ba9b49ab90e094e.ftuetips_list) {
        ftuetip_ref = bundle.ref;

        if(isDefined(ftuetip_ref)) {
          tip = spawnStruct();
          tip.id = index;
          tip.bundle = bundle.bundle;
          level.ztron.ftuetips_table[ftuetip_ref] = tip;
        }

        index++;
      }
    }
  }
}

function function_1df8dc2d38255079(tip_ref) {
  id = level.ztron.ftuetips_table[tip_ref].id;
  return id;
}

function function_3d9cf9aacfd9cbd() {
  level endon(#"ztron_game_is_over", #"hash_4fa5e390364ace2d");
  level waittill(#"round_about_to_start");
  namespace_a9612201fa22447e::function_4eb411ba146450();
  profilestart();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  profilestop();
  level waittill(#"hash_5849d7983ad90165");
  level utility::flag_set("ztron_round_paused");
  level thread function_90a4d78d220fb52e();
  level waittill(#"hash_adf86b4395737606");

  if(level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("blitz_mode");
  } else if(level.ztron.var_371903e5801e0e08) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("causal_mode");
  } else if(level.ztron.var_95d8c7a469393957) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("hardcore_mode");
  } else {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("standard_mode");
  }

  wait 4;
  level notify(#"hash_c1b1475af2f47aa3");

  if(!level utility::flag("ztron_advanced_start_process")) {
    level utility::flag_clear("ztron_round_paused");
  }

  namespace_a9612201fa22447e::function_559d7c88c3ffd811();

  if(level.ztron.var_c4ec2f93f5481420) {
    level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  }
}

function function_7f61aca43ae4ba3d() {
  level endon(#"ztron_game_is_over", #"hash_4fa5e390364ace2d");
  level waittill(#"round_about_to_start");
  namespace_a9612201fa22447e::function_4eb411ba146450();
  profilestart();
  level namespace_a9612201fa22447e::function_f5177e090dadd8f4(2);
  profilestop();
  level waittill(#"hash_5849d7983ad90165");
  level utility::flag_set("ztron_round_paused");

  if(level.ztron.var_821569a51a0437ae) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("blitz_mode");
  } else if(level.ztron.var_371903e5801e0e08) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("causal_mode");
  } else if(level.ztron.var_95d8c7a469393957) {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("hardcore_mode");
  } else {
    namespace_a9612201fa22447e::function_37aad40e39a9fdfe("standard_mode");
  }

  wait 4;
  level notify(#"hash_c1b1475af2f47aa3");

  if(!level utility::flag("ztron_advanced_start_process")) {
    level utility::flag_clear("ztron_round_paused");
  }

  namespace_a9612201fa22447e::function_559d7c88c3ffd811();

  if(level.ztron.var_c4ec2f93f5481420) {
    level namespace_a9612201fa22447e::function_f5177e090dadd8f4(0);
  }
}

function function_65529fd9eeb003aa(Tips) {
  level endon(#"hash_adf86b4395737606");
  self endon(#"disconnect");
  function_8f935160f3920faf(#"hash_d12af44056656ca0");
  wait 8;
  function_73a1264662a66fe4();
}

function function_8f935160f3920faf(Tips) {
  var_859be58e4d410d87 = function_1df8dc2d38255079(Tips);
  self setclientomnvar("ui_ztron_ftue_widget_index", var_859be58e4d410d87);
}

function function_73a1264662a66fe4() {
  self setclientomnvar("ui_ztron_ftue_widget_index", 0);
}

function function_90a4d78d220fb52e() {
  level endon(#"ztron_game_is_over");

  if(!isDefined(level.ztron.var_2a5be2400018b522)) {
    level.ztron.var_2a5be2400018b522 = 0;
  }

  if(level.ztron.roundnumber == 1) {
    foreach(player in level.players) {
      player thread function_f93fbe96547045f4();
    }
  }

  var_32fb27edfbafa57f = gettime();

  while(true) {
    if(level.ztron.var_2a5be2400018b522 >= level.players.size) {
      break;
    }

    currenttime = gettime();

    if(currenttime - var_32fb27edfbafa57f >= 10000) {
      break;
    }

    waitframe();
  }

  foreach(player in level.players) {
    player function_73a1264662a66fe4();
  }

  level notify(#"hash_adf86b4395737606");
}

function function_f93fbe96547045f4() {
  level endon(#"hash_adf86b4395737606");
  self endon(#"disconnect");
  thread function_65529fd9eeb003aa();

  while(true) {
    self waittill(#"luinotifyserver", message);

    if(!isDefined(message)) {
      continue;
    }

    if(message == "ztron_ftue_disabled") {
      level.ztron.var_2a5be2400018b522++;
      break;
    }
  }
}