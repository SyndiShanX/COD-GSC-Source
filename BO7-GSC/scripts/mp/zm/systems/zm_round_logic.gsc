/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_round_logic.gsc
****************************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using script_353e34c229ca1589;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using script_7381472113d2aa0b;
#using script_7ebf3468c1644f46;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\laststand;

#namespace zm_round_logic;

function function_e6ec2200fb8a6c42() {
  utility::flag_init("begin_round_logic");
  level.var_3e1f2c9181cb3691 = &function_c00961f92fc28240;

  if(!isDefined(level.var_ec48a8802bc5bec1)) {
    level.var_ec48a8802bc5bec1 = &function_ec48a8802bc5bec1;
  }

  var_2306d17f04f88d53 = spawnStruct();
  var_2306d17f04f88d53.state = 0;
  var_2306d17f04f88d53.roundnumber = 1;
  var_2306d17f04f88d53.var_ca9b24b349cca50b = 999;
  var_2306d17f04f88d53.startdelay = 6;
  var_2306d17f04f88d53.spawndelay = 1;
  var_2306d17f04f88d53.var_7ccf298a00a225de = &function_c54a68952db23483;
  var_2306d17f04f88d53.var_ec3ff7ca64e3c5a9 = 0;
  var_2306d17f04f88d53.var_38b7e69b7a098746 = 0;
  var_2306d17f04f88d53.var_cb3cdea36c801422 = 0;
  var_2306d17f04f88d53.var_5b96cad4afd0a955 = 0;
  level.var_6781718da4f78d1c = var_2306d17f04f88d53;
  level.round_number = level.var_6781718da4f78d1c.roundnumber;
  level callback::add(#"player_connect", &function_fd00aa51428c3f44);
  level thread function_c5b551aeb9a8932b();
  function_da5281a6666c821a();

  level thread function_b3e8d3a13ddc0db0();
}

function function_c5b551aeb9a8932b() {
  waitframe();
  level notify(#"hash_23487b0e9151ffea");
  level thread zm_round_spawning::function_faefd1f0f84ea4a5();
  level thread function_7ed7de17f9cdcc19();
}

function function_c54a68952db23483() {
  return 15;
}

function function_7ed7de17f9cdcc19() {
  level endon(#"game_ended");
  level waittill(#"begin_round_logic");
  level.var_6781718da4f78d1c.var_5b96cad4afd0a955 = 1;
  wait level.var_6781718da4f78d1c.startdelay;
  zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);
  level thread function_de37fc1194c29b53();
}

function function_f27f1398e9342f2c() {
  level endon(#"game_ended");

  if(level.var_322288976df3a25f) {
    return;
  }

  foreach(player in level.players) {
    if(player.inlaststand) {
      player laststand::exit("last_stand_round_turn", player);
    }
  }
}

function function_667d6a87ca0f3bd5(round_number) {
  var_d4e350e9ea80b76a = level.var_13f7808e79c01d7a["damagescaling_zombie_base_zombie"];
  var_3e63619e0a687f94 = 1;

  foreach(var_688b0e34e6b9b071 in var_d4e350e9ea80b76a.meleedamagescaling) {
    if(round_number == var_688b0e34e6b9b071.startround) {
      var_3e63619e0a687f94 = var_688b0e34e6b9b071.damagemultiplier;
      break;
    }
  }

  if(var_3e63619e0a687f94 > 1) {
    foreach(player in level.players) {
      player playlocalsound("evt_zm_round_difficulty_increase");
    }
  }
}

function private function_de37fc1194c29b53() {
  level endon(#"game_ended");
  level endon(#"hash_c3feb4193eacaf44");

  while(true) {
    switch (level.var_6781718da4f78d1c.state) {
      case 0:
        params = spawnStruct();
        params.roundnumber = self.var_6781718da4f78d1c.roundnumber;
        level callback::callback("on_round_start", params);
        params.event = #"hash_21ab6a527074440";
        level callback::callback(#"hash_6c71d319dc089c27", params);
        level notify(#"on_round_start");
        function_667d6a87ca0f3bd5(self.var_6781718da4f78d1c.roundnumber);
        wait level.var_6781718da4f78d1c.spawndelay;
        level.var_1edbf9ca98fdee9e = gettime();

        if(!level.var_6781718da4f78d1c.var_ec3ff7ca64e3c5a9) {
          level thread function_23ebe61b9bec923e();
        }

        level.var_6781718da4f78d1c.state = 1;
        break;
      case 1:
        if(!zm_round_spawning::function_2dfe1b653adf9c0d()) {
          if(level.var_a009ab14ee0d3223.state == 2) {
            level.var_a009ab14ee0d3223 notify(#"reset");
          }

          level.var_a009ab14ee0d3223 notify(#"spawn");
        } else {
          level.var_6781718da4f78d1c waittill(#"hash_ebf555762278f138");

          if(!isDefined(level.var_83fdd8a41f82d910) || [[level.var_83fdd8a41f82d910]](self.var_6781718da4f78d1c.roundnumber)) {
            level.var_6781718da4f78d1c.state = 2;
          } else {
            zm_round_spawning::function_7c08fdc922a2cf9(0);
          }
        }

        break;
      case 2:
        var_e7c2c09903c13bf7 = level.var_6781718da4f78d1c.roundnumber < 999 && level.var_6781718da4f78d1c.roundnumber < level.var_6781718da4f78d1c.var_ca9b24b349cca50b && !istrue(level.var_dc81f03d76612023);
        params = {
          #var_e7c2c09903c13bf7: var_e7c2c09903c13bf7, #roundnumber: self.var_6781718da4f78d1c.roundnumber
        };
        level callback::callback("on_round_end_immediate", params);

        if(isDefined(level.var_ec48a8802bc5bec1)) {
          [[level.var_ec48a8802bc5bec1]](params);
        }

        level callback::callback("on_round_end", params);
        level notify(#"on_round_end");
        zm_round_spawning::function_7c08fdc922a2cf9(0);
        level thread function_f27f1398e9342f2c();

        if(var_e7c2c09903c13bf7) {
          level.var_6781718da4f78d1c.roundnumber++;
          logstring("Zombie Round Logic: Round " + level.var_6781718da4f78d1c.roundnumber + " beginning...");
          analytics::addevent("round_begin", undefined, level.var_6781718da4f78d1c.roundnumber, "Round " + level.var_6781718da4f78d1c.roundnumber + " beginning");
          function_e767fdf4ccf1e581();
          zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);

          if(level.onlinegame && !game_utility_mp::privatematch() && !level.nojip) {
            function_1b6eaf7a65cc5971(self.var_6781718da4f78d1c.roundnumber);
          }
        }

        var_228c4d3bb2283393 = 6;

        if(isDefined(level.var_6781718da4f78d1c.var_7ccf298a00a225de)) {
          var_228c4d3bb2283393 = [[level.var_6781718da4f78d1c.var_7ccf298a00a225de]]();
        }

        if(isDefined(level.var_545d992d40a9d7de)) {
          var_228c4d3bb2283393 = [[level.var_545d992d40a9d7de]]();
        }

        if(isDefined(level.var_cb99f5c0e1347966)) {
          n_delay = [[level.var_cb99f5c0e1347966]]();

          if(isDefined(n_delay)) {
            var_228c4d3bb2283393 = n_delay;
          }
        }

        wait var_228c4d3bb2283393;
        level notify(#"between_round_over");
        level.var_a009ab14ee0d3223 notify(#"reset");

        var_d7951a16cbb69386 = function_e767fdf4ccf1e581();

        if(var_d7951a16cbb69386) {
          zm_utility::function_1bd2eda42461fad1(level.var_6781718da4f78d1c.roundnumber);
        }

        if(isDefined(level.var_a16b5dd6fd77ddf3)) {
          foreach(spawn_loc in level.var_a16b5dd6fd77ddf3) {
            spawn_loc.var_2306e1230e900f37 = 0;
          }
        }

        level.round_number = level.var_6781718da4f78d1c.roundnumber;
        level.var_6781718da4f78d1c.state = 0;
        break;
    }

    waitframe();
  }
}

function function_ec48a8802bc5bec1(params) {
  level endon(#"game_ended");
  wait 3;
}

function function_c00961f92fc28240() {
  return level.var_6781718da4f78d1c.roundnumber;
}

function function_11b4805f5856c794(round_number) {
  assert(!level.var_6781718da4f78d1c.var_5b96cad4afd0a955, "<dev string:x24>");
  assert(round_number >= 1);

  if(round_number <= 0) {
    round_number = 1;
  }

  level.var_6781718da4f78d1c.roundnumber = round_number;
  level.round_number = round_number;
}

function function_67630f81d99519bb() {
  return level.var_6781718da4f78d1c.var_ca9b24b349cca50b;
}

function function_6fb49b416d0067a7(var_7bd0a6c3e507e340) {
  assert(var_7bd0a6c3e507e340 >= 1);
  level.var_6781718da4f78d1c.var_ca9b24b349cca50b = var_7bd0a6c3e507e340;
}

function function_fd00aa51428c3f44(sparams) {
  thread function_13988c21d0e91d36();
}

function function_d74240093bb820e3(startorigin) {
  self endon(#"disconnect");

  while(isalive(self)) {
    if(distance2d(startorigin, self.origin) > 16) {
      break;
    }

    wait 1;
  }

  self notify(#"player_moved_after_hot_join");
}

function function_13988c21d0e91d36() {
  if(!level.var_6781718da4f78d1c.var_5b96cad4afd0a955 && !level.var_40ae21600d471de7) {
    level.var_40ae21600d471de7 = 1;
    self waittill(#"spawned_player");
    val::set("round_logic", "freezecontrols", 1);
    level utility::flag_wait_or_timeout("loading_screen_over", 60);

    if(isDefined(self)) {
      val::reset("round_logic", "freezecontrols");
    }

    if(isDefined(self) && self issplitscreenplayer()) {
      var_1f0d6d55fe7c62ec = self getothersplitscreenplayer();

      if(isDefined(var_1f0d6d55fe7c62ec)) {
        var_1f0d6d55fe7c62ec val::reset("round_logic", "ignoreme");
      }
    }

    level zm_save::function_1f44a48caae2acbf();
    utility::flag_waitopen("delay_begin_round_logic");
    utility::flag_set("begin_round_logic");
    return;
  }

  self waittill(#"spawned_player");
  thread function_d74240093bb820e3(self.origin);
  val::set("round_logic", "ignoreme", 1);
  var_5d68017a61bd7d32 = 180;

  if(utility::issharedfuncdefined(#"hash_e6631a637c421a0", #"hash_e7d385b05ef40638")) {
    var_5d68017a61bd7d32 = utility::callsharedfunc(#"hash_e6631a637c421a0", #"hash_e7d385b05ef40638");
  }

  var_7f3375288c5c43c8 = ["melee_swipe_start", "weapon_fired", "offhand_fired", "special_weapon_fired", "jump", "player_moved_after_hot_join"];
  utility::waittill_any_in_array_or_timeout(var_7f3375288c5c43c8, var_5d68017a61bd7d32);

  if(isDefined(self)) {
    val::reset("round_logic", "ignoreme");
  }
}

function function_895fdc21ab019efe() {
  if(getdvarint(@ "hash_d2852a591ce94742", 1) < 1) {
    level.var_6781718da4f78d1c.state = 2;
    return;
  }

  switch (level.var_6781718da4f78d1c.state) {
    case 0:
      level.var_a009ab14ee0d3223 waittill(#"spawn");
      level.var_a009ab14ee0d3223.state = 2;
      break;
    case 1:
      level.var_a009ab14ee0d3223.state = 2;
      break;
    case 2:
      break;
  }
}

function function_23ebe61b9bec923e() {
  level endon(#"game_ended");
  level.var_6781718da4f78d1c endon(#"hash_ebf555762278f138");

  if(level.var_6781718da4f78d1c.roundnumber < 6) {
    level utility::flag_wait_any("power_on", "enable_round_timeout");
  }

  while(!zm_round_spawning::function_2dfe1b653adf9c0d() || !zm_round_spawning::function_a3eb5c41f1b21931()) {
    wait 1;
  }

  var_1bb0e4eda57c7382 = level.var_5f263e668f5fd35c ?? 600;
  var_1e98fa879b8b019e = level.var_75637eaddfabfdc1 ?? 20;
  var_d24bcc2b61888436 = undefined;

  while(var_1bb0e4eda57c7382 > 0 && var_1e98fa879b8b019e > 0) {
    var_f0246bce5bdea692 = zm_round_spawning::function_45bd2c072cb4631a();
    var_40f445270de943b2 = var_d24bcc2b61888436;
    var_d24bcc2b61888436 = var_f0246bce5bdea692.size;

    if(!level utility::flag("pause_round_timeout")) {
      var_1bb0e4eda57c7382 -= 1;

      if(level.var_6781718da4f78d1c.var_38b7e69b7a098746) {
        if(var_d24bcc2b61888436 == var_40f445270de943b2) {
          var_1e98fa879b8b019e--;
        } else {
          var_1e98fa879b8b019e = level.var_75637eaddfabfdc1 ?? 20;
        }
      }
    }

    wait 1;
  }

  level utility::flag_waitopen("pause_round_timeout");

  if(level.var_6781718da4f78d1c.var_cb3cdea36c801422) {
    function_895fdc21ab019efe();
  } else {
    level zm_cleanup_manager::function_ff2f735d3abb2ce0(1);
  }

  level.var_6781718da4f78d1c notify(#"hash_a8065a8bae236900");
}

function private function_da5281a6666c821a() {
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"set_round_number", &function_e8221de6f1c3164d);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"next_round", &function_8f4ab19f60860e85);
}

function function_e8221de6f1c3164d(params) {
  if(isDefined(params)) {
    round_number = int(params[0]);
    function_68bdb49c82c0f892(round_number);
  }
}

function function_8f4ab19f60860e85(params) {
  round_number = function_c00961f92fc28240() + 1;
  function_68bdb49c82c0f892(round_number);
}

function function_68bdb49c82c0f892(round_number) {
  level.var_dc917abcf5b8f749 = round_number;
  var_25976424b55493b8 = function_c00961f92fc28240();
  zm_utility::function_d65026d5f7ec85db();
  iprintln("Round " + round_number + " is loading...");
  zm_round_spawning::function_8c0a8afe0779b82a(var_25976424b55493b8, round_number);
  function_895fdc21ab019efe();
}

function function_e767fdf4ccf1e581() {
  if(isDefined(level.var_dc917abcf5b8f749)) {
    if(level.var_dc917abcf5b8f749 <= 0) {
      level.var_dc917abcf5b8f749 = 1;
    }

    level.var_6781718da4f78d1c.roundnumber = level.var_dc917abcf5b8f749;
    level.var_dc917abcf5b8f749 = undefined;
    iprintln("Go To Round: " + level.var_6781718da4f78d1c.roundnumber);
    return true;
  }

  return false;
}

function function_6dbdaa9e3d5a9c9a() {
  level notify(#"hash_18d9d130b40bdb0a");
  iprintlnbold("<dev string:x71>");
  level thread function_774408f5fa28658();
  level thread function_ae4a9892f698b975();
  level thread function_cbd42d82a41ed8e();
}

function private function_8b641c4cf091397f() {
  iprintlnbold("<dev string:x99>");
  zm_round_spawning::function_e203a9f62c731ba4(1, 1);
}

function function_ae4a9892f698b975() {
  self notify(#"hash_256ada28a54d24dc");
  self endon(#"hash_256ada28a54d24dc");
  level endon(#"game_ended");
  level endon(#"hash_18d9d130b40bdb0a");
  player = level.players[0];

  while(true) {
    wait 30;

    if(level.var_a009ab14ee0d3223.state == 1) {
      enemies = getaiarrayinradius(player.origin, 512);

      foreach(enemy in enemies) {
        enemy kill(player.origin, player);
      }
    }
  }
}

function function_774408f5fa28658() {
  self notify(#"hash_d951921c1b9ccdce");
  self endon(#"hash_d951921c1b9ccdce");
  level endon(#"game_ended");
  roundnumber = function_c00961f92fc28240();
  player = level.players[0];
  maxround = getdvarint(@ "hash_c2247f2dd0a9b9ee", 71);
  setDvar(@ "hash_62a47106347dc9c3", 1);

  while(roundnumber < maxround) {
    if(level.var_a009ab14ee0d3223.state == 1) {
      roundnumber = function_c00961f92fc28240();

      if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
        function_8f4ab19f60860e85();
      } else {
        var_80ce17227af64d08 = level.var_a009ab14ee0d3223.var_939db9ccafac43a7.size;
        var_e1753390a8d4c24e = zm_round_spawning::function_ad358cbb8158789e(roundnumber);

        if(var_80ce17227af64d08 >= var_e1753390a8d4c24e) {
          wait 1;
          function_8f4ab19f60860e85();
        }
      }
    }

    wait 1;
  }

  level notify(#"hash_18d9d130b40bdb0a");
  zm_round_spawning::function_e203a9f62c731ba4(1, 1);
}

function private function_cbd42d82a41ed8e() {
  level waittill(#"hash_18d9d130b40bdb0a");
  zm_round_spawning::function_e203a9f62c731ba4(1, 1);
  iprintlnbold("<dev string:xd7>");
}

function function_4d16891b99caf058() {
  function_895fdc21ab019efe();
  zm_utility::function_d65026d5f7ec85db();
}

function function_62fa604975999150() {
  roundnumber = function_c00961f92fc28240() - 1;

  if(roundnumber < 1) {
    return;
  }

  function_68bdb49c82c0f892(roundnumber);
}

function function_574a87ff7c9b12e8() {
  roundnumber = function_c00961f92fc28240() + 1;
  function_68bdb49c82c0f892(roundnumber);
}

function function_b4091ae201e21ff7(params) {
  level notify(#"restart_round");

  if(isDefined(params)) {
    roundnumber = int(params[0]);
  } else {
    roundnumber = 1;
  }

  function_68bdb49c82c0f892(roundnumber);
}

function function_820f8399c570d991() {
  roundnumber = getdvarint(@ "hash_8fe0b79aa00c82f1", 1);
  var_30ce3485e635edfc = level.var_dc917abcf5b8f749 != roundnumber;

  if(roundnumber > 0 && roundnumber != level.var_6781718da4f78d1c.roundnumber && var_30ce3485e635edfc) {
    iprintln("<dev string:xfc>" + roundnumber + "<dev string:x110>");
    function_68bdb49c82c0f892(roundnumber);
  }
}

function function_fab26a96c1e8691f() {
  if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns)) {
    function_84e70eedb4a257d0();

    if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[zm_utility::get_round_number()])) {
      function_4d16891b99caf058();
      wait 5;
    }

    foreach(index, var_96e0e70be4cf684e in level.var_a009ab14ee0d3223.specialroundspawns) {
      function_68bdb49c82c0f892(index);
    }
  }
}

function function_84e70eedb4a257d0() {
  if(getdvarint(@ "hash_a3d8279ebfa85341", 0) == 0) {
    setDvar(@ "hash_a3d8279ebfa85341", 1);
    var_2f8c1431f421f90a = level.var_a009ab14ee0d3223.scriptbundle.var_10a5acbc241abfd3;

    if(isDefined(var_2f8c1431f421f90a)) {
      foreach(v in var_2f8c1431f421f90a) {
        var_579fe1ee0a0fc127 = spawnStruct();
        var_64aa85763ee17d1 = v.var_56ce8489fb2cb6bb;
        var_53b9f2b28e0ba0e7 = v.var_2e583fefcad48069 + 1;
        var_579fe1ee0a0fc127.specialroundname = v.specialroundname;
        var_64e327f3f4149c6d = randomintrange(var_64aa85763ee17d1, var_53b9f2b28e0ba0e7);

        if(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d])) {
          while(isDefined(level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d])) {
            var_64e327f3f4149c6d++;
          }
        }

        level.var_a009ab14ee0d3223.var_90e1d244c1410109[v.specialroundname] = 0;
        var_579fe1ee0a0fc127.ailist = v.speciallist;
        var_579fe1ee0a0fc127.var_e28b1bf3be5e30f2 = v.var_e28b1bf3be5e30f2;
        var_579fe1ee0a0fc127.var_e26825f3be37ff38 = v.var_e26825f3be37ff38;
        var_579fe1ee0a0fc127.var_16f342b397743f5 = v.var_16f342b397743f5;
        var_579fe1ee0a0fc127.var_1921e2b399d5b4b = v.var_1921e2b399d5b4b;
        var_579fe1ee0a0fc127.specialroundname = v.specialroundname;
        var_579fe1ee0a0fc127.var_562e39c780ef0fa4 = v.var_562e39c780ef0fa4;
        var_579fe1ee0a0fc127.var_21ac207e2908c5c8 = v.var_21ac207e2908c5c8;
        var_579fe1ee0a0fc127.var_52bfbe9e13deb4c7 = v.var_52bfbe9e13deb4c7;
        var_579fe1ee0a0fc127.var_1fb01024d9a5c081 = v.var_1fb01024d9a5c081;
        var_579fe1ee0a0fc127.var_eec8f2844cac48b5 = v.var_eec8f2844cac48b5;
        var_579fe1ee0a0fc127.roundendrewardlist = v.roundendrewardlist;
        var_579fe1ee0a0fc127.var_29c2ee2eb254f8d5 = v.var_29c2ee2eb254f8d5;
        var_579fe1ee0a0fc127.var_c77a2bb3ee36c2c9 = v.var_c77a2bb3ee36c2c9;

        if(!var_579fe1ee0a0fc127.var_c77a2bb3ee36c2c9) {
          var_579fe1ee0a0fc127.var_c830f5a7892c96de = v.var_c830f5a7892c96de;
        }

        level.var_a009ab14ee0d3223.specialroundspawns[var_64e327f3f4149c6d] = var_579fe1ee0a0fc127;
      }

      zm_round_spawning::function_72b3db5fc2b7d929(function_c00961f92fc28240());
    }
  }

  if(getdvarint(@ "hash_cfc3eea82ec8401", 0) == 0) {
    setDvar(@ "hash_cfc3eea82ec8401", 1);
    zm_round_spawning::function_bf27d914a0d9ae6c();
  }
}

function function_b3e8d3a13ddc0db0() {
  level thread function_707d2a785251e948();
  devgui::function_9082edeb5db93280("<dev string:x11c>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x127>", "<dev string:x131>", &function_4d16891b99caf058, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x13b>", "<dev string:x14a>", &function_62fa604975999150, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x159>", "<dev string:x164>", &function_574a87ff7c9b12e8, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16f>", "<dev string:x185>", &function_8524df5beedc231f, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19b>", "<dev string:x1b2>", &function_84e70eedb4a257d0, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c9>", "<dev string:x1e2>", &function_fab26a96c1e8691f, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1fb>", "<dev string:x222>", &function_6dbdaa9e3d5a9c9a, 0, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x237>", "<dev string:x25e>", &function_8b641c4cf091397f, 0);
  devgui::function_581b7f2e243b8ae4("<dev string:x284>", "<dev string:x2a5>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2c3>", "<dev string:x2e8>", &function_820f8399c570d991, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x300>", "<dev string:x30e>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x31c>", "<dev string:x32b>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x33a>", "<dev string:x349>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x358>", "<dev string:x367>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x376>", "<dev string:x385>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x394>", "<dev string:x3a3>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3b2>", "<dev string:x3c1>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3d0>", "<dev string:x3df>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x3ee>", "<dev string:x3fd>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x40c>", "<dev string:x41b>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x42a>", "<dev string:x439>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x448>", "<dev string:x457>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x466>", "<dev string:x475>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x484>", "<dev string:x493>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4a2>", "<dev string:x4b1>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4c0>", "<dev string:x4cf>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4de>", "<dev string:x4ed>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x4fc>", "<dev string:x50b>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x51a>", "<dev string:x529>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x538>", "<dev string:x548>", &function_b4091ae201e21ff7, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x558>", "<dev string:x568>", &function_b4091ae201e21ff7, 0);
  devgui::function_77df7fe7dd273e10();
}

function function_707d2a785251e948() {
  level endon(#"game_ended");
  var_73f9184814a0b788 = getdvarint(@ "hash_e28b57e419b9ec53", 0);

  while(true) {
    var_f4799cb33f36a3ac = getdvarint(@ "hash_e28b57e419b9ec53", 0);

    if(var_73f9184814a0b788 != var_f4799cb33f36a3ac) {
      function_68bdb49c82c0f892(var_f4799cb33f36a3ac);
    }

    var_73f9184814a0b788 = var_f4799cb33f36a3ac;
    wait 0.1;
  }
}

function private function_8524df5beedc231f() {
  zm_round_spawning::function_b1aacaee86092345(!level.var_a009ab14ee0d3223.var_3d4f61bfa1003fcd, "<dev string:x578>");
  iprintlnbold("<dev string:x58b>" + (level.var_a009ab14ee0d3223.var_3d4f61bfa1003fcd ? "<dev string:x59c>" : "<dev string:x5a3>"));
}

# /