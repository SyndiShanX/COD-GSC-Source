/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_65303c30fbbbbe3.gsc
*********************************************/

#using script_353e34c229ca1589;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_2d1cc7bb07f965f9;

function private autoexec __init__system__() {
  system::register(#"hash_dc75e7b2299ad6b4", undefined, &_init, undefined);
}

function private _init() {
  if(!getdvarint(@ "hash_4e58de65e7b3a4ec")) {
    logstring("[Streamer Mode] Disable to send streamer mode dlog, as dvar online_enable_streamer_mode_dlog is off.");
    return;
  }

  var_95a20418fc8010d9 = getDvar(@ "hash_ad7966fcf5edf249", "25+12014+12015");
  flags = [];

  if(isDefined(var_95a20418fc8010d9) && var_95a20418fc8010d9.size) {
    logstring("[Streamer Mode] Parsing streamer mode flags: " + var_95a20418fc8010d9);
    flags = strtok(var_95a20418fc8010d9, "+");
  }

  level.flags = flags;
  level callback::add(#"player_connect", &function_1054800901d3536b);
  level callback::add(#"player_disconnect", &function_20c61b6ccbdadf4d);
  level thread function_89ffc478cc162c75();
}

function private function_1054800901d3536b(sparams) {
  foreach(f in level.flags) {
    if(self function_c61e257d2f3c6251(int(f))) {
      logstring("[Streamer Mode] Seeing a streamer, uno id: " + self getplayerunoid());
      function_62aded1cf7945a3();
      return;
    }
  }
}

function private function_20c61b6ccbdadf4d(sparams) {
  function_396ee648c3497110();
}

function private function_89ffc478cc162c75() {
  level waittill(#"game_ended");

  if(game_utility_mp::waslastround()) {
    foreach(player in level.players) {
      player function_396ee648c3497110();
    }
  }
}

function private function_396ee648c3497110() {
  if(function_d61f3e0a13ae2096()) {
    function_8ff7c24cb5b3dd41();
  }
}

function private function_8ff7c24cb5b3dd41() {
  if(self.var_370def36ffbff11e) {
    return;
  }

  var_afd67fbc3c8c6e70 = self getplayerunoid();
  var_13ecdf45e7da76b5 = self function_26bd4e370f05f4a4();
  var_fa3a779f2c94348 = isbot(self);
  var_f60e0357d6c4a260 = istrue(self.is_streamer);
  dlog_recordevent("dlog_event_streamer_mode_anonymous_tracking", ["anonymous_uno_id", var_afd67fbc3c8c6e70, "anonymous_name", var_13ecdf45e7da76b5, "is_streamer", var_f60e0357d6c4a260, "is_bot", var_fa3a779f2c94348]);
  self.var_370def36ffbff11e = 1;
}

function private function_62aded1cf7945a3() {
  self.is_streamer = 1;
  level.var_1b8e5057ebff9ea9 = 1;
}

function private function_d61f3e0a13ae2096() {
  return istrue(level.var_1b8e5057ebff9ea9);
}