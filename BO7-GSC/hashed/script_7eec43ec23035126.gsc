/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7eec43ec23035126.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using scripts\common\trace;
#using scripts\common\utility;

#namespace namespace_bbbb94f0356653a2;

function function_3a6b015435485777(var_60a878ab40d6d697) {
  return {
    #current_index: 0, #var_60a878ab40d6d697: var_60a878ab40d6d697
  };
}

function function_b3c7509b373055bc(vo_struct, players, delay) {
  var_d6c0d89384504798 = vo_struct.var_60a878ab40d6d697[vo_struct.current_index];
  vo_struct.current_index++;

  if(vo_struct.current_index == vo_struct.var_60a878ab40d6d697.size) {
    vo_struct.var_60a878ab40d6d697 = arrayrandomize(vo_struct.var_60a878ab40d6d697);
    vo_struct.current_index = 0;
  }

  overlord::playevent(var_d6c0d89384504798, players, delay, 0, 1);
}

function function_f19b17747f2036c4(var_f846f108eb9c140d, var_cc7299d39e8dc2d6, max_wait_time, var_209222b66b4cc262, var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 endon(var_209222b66b4cc262);
  var_ddf5fe087d7efea6 = function_3a6b015435485777(var_f846f108eb9c140d);

  while(true) {
    wait randomfloatrange(var_cc7299d39e8dc2d6, max_wait_time);
    function_b3c7509b373055bc(var_ddf5fe087d7efea6, var_64bb57aa2d6e8b35.players);
  }
}

function function_69bfa840c2e7f264(var_469a4c6b75d9c6cd, var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_469a4c6b75d9c6cd endon(#"death");
  var_469a4c6b75d9c6cd waittill(#"hash_1466dc16c6fac9d9");
  childthread function_28f3a5a2bb4d77b4(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35);
  overlord::playconversation("wheres_the_sniper", var_64bb57aa2d6e8b35.players);
  overlord::playevent("were_targets_out_here", var_64bb57aa2d6e8b35.players, undefined, 0, 0);
  var_cd7e11dc688992d4 utility::ent_flag_wait("hologram_scanned");
  overlord::playevent("priya_first_trace", var_64bb57aa2d6e8b35.players, undefined, 0, 0);
  thread function_c20f0de530b322a7(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread overlord::playconversation("im_the_one_youre_looking_for", var_64bb57aa2d6e8b35.players, 8);
  childthread function_faf1c93b82438d5(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35);
  childthread function_de201adab67e8a8e(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35);
  childthread function_c4207508491de5cf(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);
  childthread function_d938710d55524d6e(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd);
  childthread function_39a0e215431e2484(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35);
  childthread function_1d0fcc54090fae6c(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35);
  childthread function_b79d01dfa450e80f(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd);
}

function private function_c20f0de530b322a7(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 utility::ent_flag_clear("hologram_scanned");
  var_cd7e11dc688992d4 utility::ent_flag_wait("hologram_scanned");
  overlord::playevent("priya_located_1", var_64bb57aa2d6e8b35.players, undefined, 0, 0);
  thread overlord::playconversation("priya_kagan_calls", var_64bb57aa2d6e8b35.players, 7, 0);
}

function private function_b79d01dfa450e80f(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd) {
  while(true) {
    childthread function_568401631cc288ca(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd);
    var_cd7e11dc688992d4 waittill(#"hash_125fb82cce5e15d8");
  }
}

function private function_568401631cc288ca(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd) {
  var_cd7e11dc688992d4 endon(#"hash_125fb82cce5e15d8");
  var_cd7e11dc688992d4 waittill(#"hash_5242863dc17b5295");
  childthread function_6e9b40557361d197(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35);

  foreach(player in var_64bb57aa2d6e8b35.players) {
    childthread function_3e60d6567204b21a(player, var_469a4c6b75d9c6cd);
  }
}

function private function_39a0e215431e2484(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35) {
  while(true) {
    var_469a4c6b75d9c6cd waittill(#"damage", amount);

    if(var_469a4c6b75d9c6cd.health / var_469a4c6b75d9c6cd.maxhealth < 0.35) {
      thread overlord::playconversation("priya_to_the_death", var_64bb57aa2d6e8b35.players, undefined, 0);
      break;
    }
  }
}

function private function_1d0fcc54090fae6c(var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35) {
  var_42068a47f4790e66 = function_3a6b015435485777(["priya_wounded_1", "priya_wounded_2", "priya_wounded_3"]);

  while(true) {
    var_469a4c6b75d9c6cd waittill(#"damage", amount);
    var_4a00dd351cecf34 = randomfloatrange(0, 1);

    if(var_4a00dd351cecf34 <= 0.15) {
      function_b3c7509b373055bc(var_42068a47f4790e66, var_64bb57aa2d6e8b35.players);
    }

    wait 10;
  }
}

function private function_3e60d6567204b21a(player, var_469a4c6b75d9c6cd) {
  player endon(#"death_or_disconnect");
  player endon(#"hash_15c5862c51fba0f9");
  vo_struct = function_3a6b015435485777(["priya_signal_1", "priya_signal_2"]);
  var_9c09504ed9f4e71c = 25000000;

  while(true) {
    if(distancesquared(player.origin, var_469a4c6b75d9c6cd.origin) >= var_9c09504ed9f4e71c) {
      function_b3c7509b373055bc(vo_struct, [player]);
      wait randomfloatrange(12, 20);
    }

    waitframe();
  }
}

function private function_6e9b40557361d197(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_f5a7fd95c45ad88f = function_3a6b015435485777(["priya_taunt_1", "priya_taunt_2", "priya_taunt_3", "priya_taunt_4", "priya_taunt_5", "priya_taunt_6", "priya_taunt_7"]);

  while(true) {
    wait randomfloatrange(20, 25);
    function_b3c7509b373055bc(var_f5a7fd95c45ad88f, var_64bb57aa2d6e8b35.players);
  }
}

function private function_c4207508491de5cf(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35) {
  var_ff46429bd00d2a08 = function_3a6b015435485777(["priya_cloaked_2", "priya_cloaked_3", "priya_cloaked_4", "priya_cloaked_5", "priya_cloaked_6", "priya_cloaked_7", "priya_cloaked_8"]);

  while(true) {
    var_cd7e11dc688992d4 waittill(#"hash_c6d72151e1bb9ed0");
    function_b3c7509b373055bc(var_ff46429bd00d2a08, var_64bb57aa2d6e8b35.players);
  }
}

function private function_d938710d55524d6e(var_cd7e11dc688992d4, var_64bb57aa2d6e8b35, var_469a4c6b75d9c6cd) {
  var_bf98c77e35953869 = function_3a6b015435485777(["priya_uncloak_1", "priya_uncloak_2", "priya_uncloak_3"]);
  var_c2ced779fb92ed37 = function_3a6b015435485777(["priya_spotted_1", "priya_spotted_3", "priya_spotted_4", "priya_spotted_5", "priya_spotted_6", "priya_spotted_7", "priya_spotted_8"]);

  while(true) {
    var_cd7e11dc688992d4 waittill(#"hash_5bc666f4704dcb89");
    function_b3c7509b373055bc(var_bf98c77e35953869, var_64bb57aa2d6e8b35.players);
    childthread function_cd4ad9dcf8607a1a(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, var_c2ced779fb92ed37);
  }
}

function private function_cd4ad9dcf8607a1a(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35, vo_struct) {
  var_cd7e11dc688992d4 endon(#"hash_c6d72151e1bb9ed0");
  var_cd7e11dc688992d4 endon(#"hash_5bc666f4704dcb89");
  fov = cos(35);
  var_4297a96308301442 = 0;

  while(true) {
    var_2eb93ebbe0ce22b3 = 0;

    foreach(player in var_64bb57aa2d6e8b35.players) {
      if(withinfov2d(player.origin, player getplayerangles(), var_469a4c6b75d9c6cd.origin, fov) && sighttracepassed(player getEye(), var_469a4c6b75d9c6cd getEye(), 1, var_469a4c6b75d9c6cd, player)) {
        function_b3c7509b373055bc(vo_struct, [player], var_4297a96308301442);
        var_2eb93ebbe0ce22b3 = 1;
        break;
      }
    }

    if(var_2eb93ebbe0ce22b3) {
      break;
    }

    waitframe();
  }
}

function private function_28f3a5a2bb4d77b4(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35) {
  var_9c09504ed9f4e71c = 2250000;
  priya_first_echo_unit = 0;

  while(!isDefined(var_cd7e11dc688992d4.decoy)) {
    waitframe();
  }

  while(true) {
    foreach(player in var_64bb57aa2d6e8b35.players) {
      distancemin = distancesquared(player.origin, var_cd7e11dc688992d4.decoy.origin) <= var_9c09504ed9f4e71c;

      if(isDefined(var_cd7e11dc688992d4.decoy)) {
        ignoreents = arraycombine(var_64bb57aa2d6e8b35.players, [var_cd7e11dc688992d4.decoy]);
      }

      canseetarget = trace::ray_trace_passed(var_cd7e11dc688992d4.decoy.origin + (0, 0, 60), player getEye(), ignoreents);

      if(distancemin && canseetarget) {
        thread overlord::playconversation("priya_first_echo_unit", var_64bb57aa2d6e8b35.players);
        priya_first_echo_unit = 1;
        var_cd7e11dc688992d4 notify(#"hash_50261f923e46d3ed");
        wait 3;
        var_cd7e11dc688992d4 utility::ent_flag_set("echo_unit_spotted");
        break;
      }
    }

    if(priya_first_echo_unit) {
      break;
    }

    wait 1;
  }

  var_cd7e11dc688992d4 waittill(#"hash_43d681b55f223ff7", var_94c2d3876b0126c);
  overlord::playconversation("priya_echo_unit_2", var_64bb57aa2d6e8b35.players, 2);
}

function private function_de201adab67e8a8e(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35) {
  var_cd7e11dc688992d4 waittill(#"hash_d4fba3b9f235547a");
  wait 2;
  overlord::playconversation("more_friggin_monsters", var_64bb57aa2d6e8b35.players);
}

function private function_faf1c93b82438d5(var_cd7e11dc688992d4, var_469a4c6b75d9c6cd, var_64bb57aa2d6e8b35) {
  var_469a4c6b75d9c6cd waittill(#"hash_9d0a676ebdfd58b4");
  wait 1;
  overlord::playevent("priya_that_rifle", var_64bb57aa2d6e8b35.players, undefined, 0, 0);
}

function function_860e2822ee021a99(var_bf75ec0e958132f4, bossposition, players) {
  if(!(isDefined(var_bf75ec0e958132f4) && isDefined(bossposition))) {
    return;
  }

  directionvector = bossposition - var_bf75ec0e958132f4;
  directionvector = vectorNormalize(directionvector);
  var_a87bcffe07d85e7e = undefined;

  if(abs(directionvector[0]) > abs(directionvector[1])) {
    var_a87bcffe07d85e7e = directionvector[0] > 0 ? "priya_move_west" : "priya_move_east";
  } else {
    var_a87bcffe07d85e7e = directionvector[1] > 0 ? "priya_move_north" : "priya_move_south";
  }

  overlord::playevent(var_a87bcffe07d85e7e, players, 0.5, 0);
}