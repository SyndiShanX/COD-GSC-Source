/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f21bc282f58aa7b.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\deathicons;
#using scripts\mp\utility\player_utility;

#namespace specialty_kill_report;

function autoexec preinit() {
  if(isbrgamemode()) {
    return;
  }

  level callback::add(#"register_perk", &registerspecialty);
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_kill_report", &function_76da050f33e50020, &function_f21481fb7a618579, [], &function_fb4aa7063946685a);
  }
}

function function_fb4aa7063946685a() {
  callback::add(#"player_death", &function_8e5dd528de869030);
}

function private function_8e5dd528de869030(deathdata) {
  if(!isDefined(deathdata.attacker)) {
    return;
  }

  var_5b56edff76c94cf6 = [];

  if(isDefined(deathdata.victim)) {
    foreach(player in level.players) {
      if(isDefined(player.perks["specialty_kill_report"]) && player_utility::playersareenemies(player, deathdata.victim)) {
        var_5b56edff76c94cf6[var_5b56edff76c94cf6.size] = player;
      }
    }
  }

  if(var_5b56edff76c94cf6.size > 0) {
    thread deathicons::addenemydeathicon(deathdata.victim.body, deathdata.victim, var_5b56edff76c94cf6, [], getdvarfloat(@ "perk_kill_report_icon_time"), 1);
  }
}

function function_76da050f33e50020() {}

function function_f21481fb7a618579() {}