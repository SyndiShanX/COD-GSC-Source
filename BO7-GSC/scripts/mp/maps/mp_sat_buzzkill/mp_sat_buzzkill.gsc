/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_buzzkill\mp_sat_buzzkill.gsc
***************************************************************/

#using script_1592976110071c28;
#using script_16ea1b94f0f381b3;
#using script_1f0925d68f1e342a;
#using script_208a12cbcccbfa63;
#using script_353e34c229ca1589;
#using script_49ad4836e54c2e6b;
#using script_49e4a4c208f44b76;
#using script_734dce84c468439b;
#using scripts\common\active_env\utility;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\compass;
#using scripts\mp\flags;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_buzzkill\gen\mp_sat_buzzkill_art;
#using scripts\mp\maps\mp_sat_buzzkill\mp_sat_buzzkill_fx;
#using scripts\mp\maps\mp_sat_buzzkill\mp_sat_buzzkill_lighting;

#namespace mp_sat_buzzkill;

function main() {
  mp_sat_buzzkill_art::main();
  namespace_2f485fb62333f5d3::main();
  namespace_995de1ea47707c89::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_buzzkill");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_bcfa839657b31dfe = [];
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
  level thread function_9fdc8d8f8a95d570();
  function_7924b68dde9343f9();
  function_5d8adbf183f32be4();
  function_23b127c0d41439f8();
  weaponfilter = [#"remote_robot": 1, #"sniper_drone": 1];
  utility::function_4e5ab2f37bcfee0f(weaponfilter);
  dialog::function_192bd33a73576aca(#"mission_success", #"dx_mp_buzz_msnscs_bkgh");
  dialog::function_192bd33a73576aca(#"gamestate_win_comeback", #"dx_mp_buzz_msnscs_bkgh");
  dialog::function_192bd33a73576aca(#"mission_failure", #"dx_mp_buzz_msnfl_bkgh");

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_5c1c3fd740573d17", &function_2aa95ee41a186e29);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_30b740cb2fb3cfc", &function_6cb1c476d89323e5);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_649f282bc3b3bfde", &function_8dab0ac38d3b2522);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"test_vo", &function_943ef516bbc99370);

  level thread function_558ff4ed6f68befe();
}

function function_558ff4ed6f68befe() {
  level endon(#"game_ended");

  if(getxhash(game_utility::getgametype()) != #"dom") {
    return;
  }

  var_5af9cf2500e53654 = getEntArray("flag_primary", #targetname);
  var_1474267b64df75c6 = (-1637.63, -1002.28, 198.55);
  var_dd7ff644151a17d9 = 311.8;
  var_2525e2fb298f098b = 347.198;
  var_645cd619c67c6da6 = 155;
  var_b0f181cbadabd999 = (var_2525e2fb298f098b, var_dd7ff644151a17d9, var_645cd619c67c6da6);
  var_441802bf3d3b941c = (1624.82, -1003.79, 171.996);
  var_c87e0f21a0794d4f = 312;
  var_2ebb4e58147c0511 = 341.6;
  var_76ea3ac5124c8f60 = 98.9;
  var_34ab91ec4a23684f = (var_2ebb4e58147c0511, var_c87e0f21a0794d4f, var_76ea3ac5124c8f60);

  for(i = 0; i < var_5af9cf2500e53654.size; i++) {
    if(var_5af9cf2500e53654[i].target == "b") {
      continue;
    }

    var_fe99b9cbb54963c6 = var_5af9cf2500e53654[i];

    if(var_fe99b9cbb54963c6.target == "a") {
      position = var_1474267b64df75c6;
      var_8bf0152bf7e68bc4 = var_b0f181cbadabd999;
    } else if(var_fe99b9cbb54963c6.target == "c") {
      position = var_441802bf3d3b941c;
      var_8bf0152bf7e68bc4 = var_34ab91ec4a23684f;
    }

    var_2b66e2af4732f793 = spawn("trigger_box", position, 0, var_8bf0152bf7e68bc4 / 2, var_8bf0152bf7e68bc4 / 2);
    var_2b66e2af4732f793.target = var_fe99b9cbb54963c6.target;
    var_2b66e2af4732f793.script_label = var_fe99b9cbb54963c6.script_label;
    var_2b66e2af4732f793.script_noteworthy = var_fe99b9cbb54963c6.script_noteworthy;
    var_2b66e2af4732f793.targetname = var_fe99b9cbb54963c6.targetname;
    var_2b66e2af4732f793.script_gameobjectname = var_fe99b9cbb54963c6.script_gameobjectname;
    var_5af9cf2500e53654[i] = var_2b66e2af4732f793;
    var_fe99b9cbb54963c6 delete();
  }

  if(getdvarint(@ "hash_78c682fe0f4ae1c", 0)) {
    while(true) {
      foreach(flag in var_5af9cf2500e53654) {
        drawtrigger(flag, (1, 1, 1), 0, 1);
      }

      waitframe();
    }
  }

}

function function_59fcb0f4e9db35ec() {
  if(level.var_a5a819518c3899a2["_blue"] > level.var_a5a819518c3899a2["_yellow"]) {
    return "blue";
  }

  if(level.var_a5a819518c3899a2["_blue"] < level.var_a5a819518c3899a2["_yellow"]) {
    return "yellow";
  }

  if(level.var_a5a819518c3899a2["_blue"] === level.var_a5a819518c3899a2["_yellow"]) {
    return "draw";
  }
}

function private function_943ef516bbc99370(params) {
  function_8f3585bebcda99df(0);
}

function private function_8f3585bebcda99df(var_6a6bed667cdea567 = 1) {
  level endon(#"hash_ee6c6cbce51ca4db");
  level.var_697ba496dd069d1b = 1;
  var_6b28baebe1ea964c = "dx_mp_buzz_msnscs_bkgh";
  var_c5f0c2976912867d = "dx_mp_buzz_msnfl_bkgh";

  if(var_6a6bed667cdea567) {
    level flags::function_2f3408423ccc9b2e("potg_finalized");
  }

  var_e5a8fad7b24e2a5e = "allies";
  var_922f43094785f7ee = int(game["teamScores"]["allies"]);
  var_eff219a3adcb267d = int(game["teamScores"]["axis"]);

  if(var_922f43094785f7ee < var_eff219a3adcb267d) {
    var_e5a8fad7b24e2a5e = "axis";
  }

  if(var_922f43094785f7ee === var_eff219a3adcb267d) {
    var_e5a8fad7b24e2a5e = "";
  }

  foreach(player in level.players) {
    if(player.team === var_e5a8fad7b24e2a5e) {
      player playsoundtoplayer(var_6b28baebe1ea964c, player);
      continue;
    }

    player playsoundtoplayer(var_c5f0c2976912867d, player);
  }
}

function private function_9fdc8d8f8a95d570() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  utility::flag_wait("moving_platforms_initialized");
  var_76bd499cd531c9c4 = [getEnt("sushi_cannon_yellow", #targetname), getEnt("sushi_cannon_blue", #targetname)];

  foreach(var_e262ed0da36ddba7 in var_76bd499cd531c9c4) {
    var_e262ed0da36ddba7.angles += (0, 90, 0);
  }

  level.var_a5a819518c3899a2["_blue"] = 0;
  level.var_a5a819518c3899a2["_yellow"] = 0;

  if(level.prematchperiodend > 0 && game_utility_mp::isfirstround()) {
    level waittill(#"match_start_real_countdown");
  }

  activateworldevent("we_vfx_yellow_cannon_start_confetti");
  activateworldevent("we_vfx_blue_cannon_start_confetti");

  foreach(var_e262ed0da36ddba7 in var_76bd499cd531c9c4) {
    namespace_7f4016b1e5df5533::function_5dc510628c277e22(var_e262ed0da36ddba7);
  }

  scriptable::scriptable_addusedcallbackbypart("arcwire_transmitter", &function_8bc84d5751ab9a72);
  scriptable::scriptable_addnotifycallback("transmitter_damaged", &function_8bc84d5751ab9a72);
  var_c4c19cd0e72fe598 = getentitylessscriptablearray("button_cannon", #script_noteworthy);

  foreach(scr_button in var_c4c19cd0e72fe598) {
    scr_button.var_25c93cd85acadaae = utility::getStruct(scr_button.target, "targetname");
    scr_button.var_25c93cd85acadaae.var_a9755989a52f335d = [makeweapon("sat_buzzkill_sushi_cannon_proj_mp"), makeweapon("sat_buzzkill_sushi_cannon_proj_mp_alt")];
    scr_button.var_25c93cd85acadaae.var_eb22876971b935c1 = vectorNormalize(anglesToForward(scr_button.var_25c93cd85acadaae.angles));
    scr_button.var_25c93cd85acadaae.var_bea6eca350241084 = 1128;
    scr_button.var_25c93cd85acadaae.str_color = scr_button.var_25c93cd85acadaae.script_label;
    scr_button.var_5f1a7db1802e6e1d = getEnt("sushi_cannon" + scr_button.var_25c93cd85acadaae.str_color, #targetname);
    scr_button.var_b1f3506b9f64ff02 = getscriptablearray(scr_button.var_5f1a7db1802e6e1d.targetname, #script_noteworthy)[0];
    scr_button.var_28158c33a4cefa8c = getentitylessscriptablearray("control_panel_indicator" + scr_button.var_25c93cd85acadaae.str_color, #targetname)[0];

    if(isDefined(scr_button.var_28158c33a4cefa8c)) {
      scr_button.var_28158c33a4cefa8c setscriptablepartstate("light_part", "on");
    }

    scr_button.var_f1a67d10b13ee9c4 = getEnt("control_panel_indicator" + scr_button.var_25c93cd85acadaae.str_color + "_light", #targetname);

    if(isDefined(scr_button.var_f1a67d10b13ee9c4)) {
      scr_button.var_f1a67d10b13ee9c4 setlightcolor((0, 1, 0));
    }

    scr_button thread function_ed05d1240b41ea0b();
  }

  level.var_2841da555ff965e = getEntArray("hit_success", #script_noteworthy);

  foreach(var_e49e01b230f55732 in level.var_2841da555ff965e) {
    var_e49e01b230f55732.var_31194a5bb8f4f4b0 = getentitylessscriptablearray(var_e49e01b230f55732.target, #targetname);
    var_e49e01b230f55732.var_29ebcbb64912d85b = getEntArray(var_e49e01b230f55732.target, #script_noteworthy);
    var_e49e01b230f55732.var_d0760f1fb3ab2a78 = 0;
    var_e49e01b230f55732.str_color = var_e49e01b230f55732.script_label;
    function_977111ebbf220cc8(var_e49e01b230f55732.var_29ebcbb64912d85b, var_e49e01b230f55732.var_d0760f1fb3ab2a78);
  }
}

function private function_ed05d1240b41ea0b() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_8b5baf20b0dcfa0b", e_user);
    self setscriptablepartstate("arcwire_transmitter", "activate");
    self.var_28158c33a4cefa8c setscriptablepartstate("light_part", "off");
    self.var_f1a67d10b13ee9c4 setlightcolor((1, 0, 0));
    function_37b5cb9183e9202e(e_user);
    wait 4.5;
    self setscriptablepartstate("arcwire_transmitter", "standby");
    self.var_28158c33a4cefa8c setscriptablepartstate("light_part", "on");
    self.var_f1a67d10b13ee9c4 setlightcolor((0, 1, 0));
  }
}

function private function_37b5cb9183e9202e(e_user) {
  var_80e3be05f03b15fa = self.var_25c93cd85acadaae.var_a9755989a52f335d[randomint(self.var_25c93cd85acadaae.var_a9755989a52f335d.size)];
  var_be6b871b90e06e77 = self.var_25c93cd85acadaae.var_bea6eca350241084 + randomfloatrange(-5, 5);
  var_bde0d8d1b1b3aa61 = self.var_25c93cd85acadaae.var_eb22876971b935c1 * var_be6b871b90e06e77;
  var_ce4c6073960103d3 = var_bde0d8d1b1b3aa61 + (randomfloatrange((1, 55, 5)[0] * -1, (1, 55, 5)[0]), randomfloatrange((1, 55, 5)[1] * -1, (1, 55, 5)[1]), randomfloatrange((1, 55, 5)[2] * -1, (1, 55, 5)[2]));
  var_81b7fe228d26667b = e_user weapon::_launchgrenade(var_80e3be05f03b15fa, self.var_25c93cd85acadaae.origin, var_ce4c6073960103d3);
  var_81b7fe228d26667b.str_color = self.var_25c93cd85acadaae.str_color;
  var_81b7fe228d26667b.var_cdcc399e777de17 = e_user;
  var_81b7fe228d26667b.var_be6e8f5c5d18acc = 1;
  self.var_b1f3506b9f64ff02 setscriptablepartstate("cannon_fire", "fire");
  level thread function_605b4035a990a58e("we_vfx_cannon_fire" + self.var_25c93cd85acadaae.str_color, 1);
  var_81b7fe228d26667b thread function_d667e7acc04a5669();
  var_81b7fe228d26667b thread function_197a38ae388a47ee();
}

function private function_8bc84d5751ab9a72(e_instance, str_part, str_state, e_player, var_a0da730933ebe81a, var_6b931c745ae749b7) {
  if(e_instance.script_noteworthy == "button_cannon") {
    e_instance notify(#"hash_8b5baf20b0dcfa0b", e_player);
  }
}

function private function_d667e7acc04a5669() {
  level endon(#"game_ended");
  self endon(#"death");

  while(true) {
    foreach(var_e49e01b230f55732 in level.var_2841da555ff965e) {
      if(self istouching(var_e49e01b230f55732)) {
        self.var_23242f6e780019c2 = 1;

        foreach(var_35d81bdf3ea4c7b in var_e49e01b230f55732.var_31194a5bb8f4f4b0) {
          var_35d81bdf3ea4c7b setscriptablepartstate("feedback", "hit_success" + var_e49e01b230f55732.str_color);
        }

        var_e49e01b230f55732.var_d0760f1fb3ab2a78++;
        level.var_a5a819518c3899a2[var_e49e01b230f55732.str_color] = var_e49e01b230f55732.var_d0760f1fb3ab2a78;
        function_977111ebbf220cc8(var_e49e01b230f55732.var_29ebcbb64912d85b, var_e49e01b230f55732.var_d0760f1fb3ab2a78);

        if(isPlayer(self.var_cdcc399e777de17)) {
          challenges::function_bfa252952e732c7d(self.var_cdcc399e777de17);
        }

        return;
      }
    }

    waitframe();
  }
}

function private function_197a38ae388a47ee() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"death");

    if(!self.var_23242f6e780019c2) {
      var_85bf5e0e80c6c0ec = getentitylessscriptablearray("fail" + self.str_color, #targetname)[0];
      var_85bf5e0e80c6c0ec setscriptablepartstate("feedback", "hit_fail" + self.str_color);
    }

    return;
  }
}

function private function_8dab0ac38d3b2522(params) {
  var_85bf5e0e80c6c0ec = getentitylessscriptablearray("fail_" + params[0], #targetname)[0];
  var_85bf5e0e80c6c0ec setscriptablepartstate("feedback", "hit_fail" + "_" + params[0]);
}

function private function_977111ebbf220cc8(var_756bad376e1a1f9f, var_13499fc5a3a2f18c) {
  tens = var_13499fc5a3a2f18c >= 10 ? getxhash(string(int(var_13499fc5a3a2f18c / 10) % 10)) : #"off";
  ones = getxhash(string(var_13499fc5a3a2f18c % 10));

  foreach(var_f08c5a878703f4ce in var_756bad376e1a1f9f) {
    var_f08c5a878703f4ce setscriptablepartstate(#"tens", tens);
    var_f08c5a878703f4ce setscriptablepartstate(#"ones", ones);
  }
}

function private function_2aa95ee41a186e29(params) {
  level endon(#"game_ended");

  if(!isDefined(params[1])) {
    var_c4c19cd0e72fe598 = getentitylessscriptablearray("button_cannon", #script_noteworthy);
    var_c4c19cd0e72fe598[int(params[0])] function_37b5cb9183e9202e(level.players[0]);
    return;
  }

  var_9684a7a4b41045d3 = int(params[1]);

  for(i = 0; i < var_9684a7a4b41045d3; i++) {
    var_c4c19cd0e72fe598 = getentitylessscriptablearray("button_cannon", #script_noteworthy);
    var_c4c19cd0e72fe598[int(params[0])] function_37b5cb9183e9202e(level.players[0]);
    wait 0.5;
  }
}

function private function_6cb1c476d89323e5(params) {
  foreach(var_e49e01b230f55732 in level.var_2841da555ff965e) {
    if(var_e49e01b230f55732.str_color == params[0]) {
      foreach(var_35d81bdf3ea4c7b in var_e49e01b230f55732.var_31194a5bb8f4f4b0) {
        var_35d81bdf3ea4c7b setscriptablepartstate("feedback", "hit_success" + var_e49e01b230f55732.str_color);
      }

      var_e49e01b230f55732.var_d0760f1fb3ab2a78++;
      level.var_a5a819518c3899a2[var_e49e01b230f55732.str_color] = var_e49e01b230f55732.var_d0760f1fb3ab2a78;
      function_977111ebbf220cc8(var_e49e01b230f55732.var_29ebcbb64912d85b, var_e49e01b230f55732.var_d0760f1fb3ab2a78);
    }
  }
}

function private function_7924b68dde9343f9() {
  var_4fea9954e6091f7b = getnoentvolumearray("launcher_success_trigger", #targetname);

  foreach(var_ed588ce7d4da2f07 in var_4fea9954e6091f7b) {
    trigger::makeenterexittrigger(var_ed588ce7d4da2f07, &function_ea62457158ec529f);
  }
}

function private function_23b127c0d41439f8() {
  if(getxhash(game_utility::getgametype()) != #"prop") {
    return;
  }

  var_7f3f219e521422aa = getEntArray("no_equipment_zone", #script_noteworthy);

  foreach(var_a1813a7738d0f19 in var_7f3f219e521422aa) {
    trigger::makeenterexittrigger(var_a1813a7738d0f19, &function_cb6ff504fa144b47, &function_886b4b59b89c5023);
  }
}

function private function_cb6ff504fa144b47(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2) && isalive(var_fd3a9f9e9a2a06c2)) {
    var_fd3a9f9e9a2a06c2 namespace_404586677d964be2::function_22dfdf977055d577(0);
  }
}

function private function_886b4b59b89c5023(var_cfc19047cc2d028c, trigger) {
  if(isPlayer(var_cfc19047cc2d028c)) {
    var_cfc19047cc2d028c namespace_404586677d964be2::function_22dfdf977055d577(1);
  }
}

function private function_ea62457158ec529f(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2) && isalive(var_fd3a9f9e9a2a06c2)) {
    if(var_fd3a9f9e9a2a06c2.var_b2b4a5303ac9f384) {
      level thread function_605b4035a990a58e(trigger.script_noteworthy, 1);
    }
  }
}

function private function_5d8adbf183f32be4() {
  var_80e3c4092a01cd4a = getEntArray("high_jump_hit_success", #targetname);

  foreach(var_d19d9aed0f85ae6 in var_80e3c4092a01cd4a) {
    var_d19d9aed0f85ae6 thread function_5aa0047bf0ca372e();
  }
}

function private function_5aa0047bf0ca372e() {
  level endon(#"game_ended");

  while(true) {
    self waittill(#"trigger");
    self playSound("dx_mp_buzz_msnscs_bkgh");
    level thread function_605b4035a990a58e(self.script_noteworthy, 3);
  }
}

function private function_605b4035a990a58e(var_1dfee344824b8350, delay) {
  level endon(#"game_ended");
  activateworldevent(var_1dfee344824b8350);
  wait delay;
  deactivateworldevent(var_1dfee344824b8350);
}