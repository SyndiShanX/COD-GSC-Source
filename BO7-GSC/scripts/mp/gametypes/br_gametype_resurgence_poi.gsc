/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_gametype_resurgence_poi.gsc
***************************************************************/

#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gametypes\br;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_gametype_resurgence;
#using scripts\mp\utility\connect_event_aggregator;

#namespace br_gametype_resurgence_poi;

function main() {
  level.var_dd10333ade220938 = &init;
  connect_event_aggregator::registeronconnectcallback(&onplayerconnect);
  br::main();
}

function init() {
  br_gametype_resurgence::init();
  utility::registersharedfunc(#"gametype", #"getplacementxpsharevalues", &function_bb36ba5f55e6f938);
  utility::registersharedfunc(#"gametype", #"getbrbonusxppermillisecond", &function_de1474a6bf16b49b);
  level thread function_82c22ddd2ffcaee3();
}

function onplayerconnect() {
  if(flags::gameflag("prematch_done")) {
    function_eb3dffbc3c41dee8();
  }
}

function function_82c22ddd2ffcaee3() {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("prematch_done");
  flags::function_2f3408423ccc9b2e("prematch_fade_done");

  foreach(player in level.players) {
    if(isDefined(player)) {
      player thread function_72d74f80513e8f72();
    }
  }
}

function function_72d74f80513e8f72() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(isbot(self)) {
    return;
  }

  br::function_db10c8f42ea08ad5(-1, -1, -1);

  if(!self istacmapactive()) {
    self notifyonplayercommand("tac_map_toggle", "togglemap");
    self waittill(#"tac_map_toggle");
  }

  while(isDefined(self) && !self istacmapactive()) {
    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  function_eb3dffbc3c41dee8();
}

function function_eb3dffbc3c41dee8() {
  endpos = br_circle::getfinalcirclecenter();
  var_a32f875c4c92124f = level.br_level.br_circleradii[0] ?? 0;

  if(var_a32f875c4c92124f > 0) {
    var_a32f875c4c92124f += getdvarint(@ "hash_d495131bff7bb215", 3000);
  }

  br::function_db10c8f42ea08ad5(endpos[0], endpos[1], var_a32f875c4c92124f);
}

function function_bb36ba5f55e6f938() {
  var_e27fb554125cbd0d = 50000;
  var_8a56d104e1212bd9 = 80;
  var_ddc311b5bcc23177 = 15;
  return [var_e27fb554125cbd0d, var_8a56d104e1212bd9, var_ddc311b5bcc23177];
}

function function_de1474a6bf16b49b() {
  return 0.001;
}