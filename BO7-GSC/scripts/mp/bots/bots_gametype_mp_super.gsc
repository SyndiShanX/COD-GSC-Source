/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\bots\bots_gametype_mp_super.gsc
******************************************************/

#using script_d74ae0b4aa21186;
#using scripts\common\values;
#using scripts\mp\bots\bots_gametype_super_shared;
#using scripts\mp\bots\bots_util;
#using scripts\mp\utility\game;
#using scripts\mp\utility\game_utility;

#namespace bots_gametype_mp_super;

function initialize(var_5b7eea6e9ab39773) {
  mind::globalinitialize(var_5b7eea6e9ab39773);
  level.bot_funcs["player_spawned_gamemode"] = &onbotspawned;
  level.bot_funcs["gametype_think"] = &function_6187b9cda8691942;
}

function onbotspawned() {
  bots_gametype_super_shared::onbotspawnedcommon();
  function_a295937ebcbe5020();
}

function function_a295937ebcbe5020() {
  if(!game_utility::function_2b25e61779ab1ebf() && !isDefined(self.var_c0c13d6f9807a602)) {
    difficulty = bots_gametype_super_shared::function_b32072b9681ff553();
    bots_util::bot_set_difficulty(difficulty);
    self.var_c0c13d6f9807a602 = difficulty;
  }
}

function private function_6187b9cda8691942() {
  self notify("6f3ca05f9b025d78");
  self endon("6f3ca05f9b025d78");
  self endon(#"exit_autopilot");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(!isnavmeshloaded()) {
    wait 0.05;
  }

  val::set(game_utility::getgametype(), "vehicle_use", 0);
  bots_gametype_super_shared::function_4c57819a44d79e03("Mind");
  mind::start();

  while(true) {
    if(self function_bece775663e54d92() || self.sessionstate == "spectator") {
      wait 1;
      continue;
    }

    if(bots_util::bot_is_remote_or_linked()) {
      wait 0.05;
      continue;
    }

    mind::update();
  }
}

function function_91ad800039e8b01d(var_fc18e0da616294f4) {
  level waittill(#"player_spawned", player);

  if(!game_utility_mp::matchmakinggame()) {
    botcount = getdvarint(@ "hash_409bdb274de67d6e", 0);

    if(var_fc18e0da616294f4) {
      level thread function_e4c2402be634598b(botcount, player.team);
    } else {
      if(botcount > 0) {
        alliescount = int(botcount / 2);
        axiscount = botcount - alliescount;
      } else {
        alliescount = 0;
        axiscount = 0;
      }

      level thread function_e4c2402be634598b(alliescount, "allies");
      level thread function_e4c2402be634598b(axiscount, "axis");
    }
  }

  bots_gametype_super_shared::setupdevgui();
}

function function_e4c2402be634598b(count, team) {
  botinfoarray = [];

  for(i = 1; i <= count; i++) {
    botinfo = spawnStruct();
    botinfo.name = "";
    botinfoarray[botinfoarray.size] = botinfo;
  }

  level bots_gametype_super_shared::spawnbots(botinfoarray, team, undefined, undefined, "spawned_bots");
}