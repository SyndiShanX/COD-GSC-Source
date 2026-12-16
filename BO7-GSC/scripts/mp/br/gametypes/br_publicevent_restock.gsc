/**************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_restock.gsc
**************************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\loot\common_cache.gsc;

#namespace br_publicevent_restock;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"restock", &init);
}

function private function_2e58d647501129a5() {
  return getdvarint(@ "hash_ff52cdafc5178625", 20);
}

function init(eventinfo) {
  eventinfo.waitfunc = &waitfunc;
  eventinfo.activatefunc = &activatefunc;
  eventinfo.deactivatefunc = &deactivatefunc;
  eventinfo.postinitfunc = &postinitfunc;
}

function postinitfunc() {
  game["dialog"]["power_up_field_resupply"] = "pblc_wzan_rsnd";

  if(!isDefined(level.var_2005ea41919076c3)) {
    level.var_2005ea41919076c3 = [];
  }
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
}

function activatefunc() {
  level endon(#"game_ended");
  br_publicevents::showsplashtoall("br_pe_restock_active");
  br_public::brleaderdialog("power_up_field_resupply", 1, undefined, undefined, 1);

  if(isDefined(level.var_a2d3f4cb7c0e8b18)) {
    [[level.var_a2d3f4cb7c0e8b18]](function_2e58d647501129a5());
  }

  thread common_cache::function_af1d06247f50862e(1);
}

function deactivatefunc() {}