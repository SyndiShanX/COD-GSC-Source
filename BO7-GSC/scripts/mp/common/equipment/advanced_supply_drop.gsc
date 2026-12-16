/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\advanced_supply_drop.gsc
****************************************************************/

#using scripts\mp\airdrop_loadout_crate.gsc;
#using scripts\mp\br\gametypes\br_gametype_truckwar.gsc;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\outofbounds;
#using scripts\mp\supers;
#using scripts\mp\weapons;

#namespace advanced_supply_drop;

function private autoexec __init__system__() {
  system::register(#"advanced_supply_drop", undefined, undefined, &post_main);
}

function post_main() {
  weapons::registerusedcallback(#"advanced_supply_drop_marker", &advanced_supply_drop_marker_used);
}

function private advanced_supply_drop_marker_used(grenade) {
  player = self;
  player endon(#"disconnect");
  grenade endon(#"explode_end");
  var_b2f744d16e34e9f0 = player supers_mp::getcurrentsuperref();
  player supers_mp::superusefinished(undefined, undefined, undefined, 1);
  grenade thread script::notifyafterframeend("death", "explode_end");
  player thread advanced_supply_drop_refund_on_death(grenade);
  grenade waittill(#"explode", position);
  player notify(#"advanced_supply_drop_finished");
  thread advanced_supply_drop_marker_sfx(position);

  if(outofbounds::ispointinoutofbounds(position)) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    if(isDefined(player.super) && player supers_mp::getcurrentsuperref() == var_b2f744d16e34e9f0) {
      player supers_mp::setsuperexpended(0);
      player supers_mp::refundsuper();
      player supers_mp::givesuper(var_b2f744d16e34e9f0, 1, 1);
    }

    return;
  }

  thread airdrop_loadout_crate::spawnLoadoutCrate(player, position, 1);
}

function function_59bfaa376651f224(grenade) {
  player = self;
  player endon(#"disconnect");
  grenade endon(#"explode_end");
  grenade thread script::notifyafterframeend("death", "explode_end");
  player thread advanced_supply_drop_refund_on_death(grenade);

  if(isDefined(level.var_8828b182d5497d81)) {
    level thread function_c414630139a61b21(player, grenade);
  }

  grenade waittill(#"explode", position);
  player notify(#"advanced_supply_drop_finished");
  thread advanced_supply_drop_marker_sfx(position);

  if(outofbounds::ispointinoutofbounds(position)) {
    if(isDefined(grenade)) {
      grenade delete();
    }

    if(isDefined(player.super)) {
      player supers_mp::superusefinished(1);
    }

    return;
  }

  tracecontents = trace::create_default_contents(1);
  groundorigin = utility::drop_to_ground(position, 10000, -20000, undefined, tracecontents);
  vehicle = undefined;

  if(isDefined(vehicle)) {
    br_gametype_truckwar::function_172dbee6aed28df8(vehicle, player.team, 1);
    level thread br_gametype_truckwar::truck_airdrop(vehicle, groundorigin, vehicle.angles, 1);
  }

  if(isDefined(player.super)) {
    player supers_mp::superusefinished(undefined, undefined, undefined, 1);
  }
}

function function_c414630139a61b21(player, grenade) {
  player_team = player.team;
  level.var_8828b182d5497d81[player_team] = 1;
  utility::waittill_any_ents(player, "disconnect", grenade, "explode_end", grenade, "explode", grenade, "death");
  level.var_8828b182d5497d81[player_team] = undefined;
}

function advanced_supply_drop_refund_on_death(grenade) {
  player = self;
  player endon(#"disconnect");
  player endon(#"advanced_supply_drop_finished");
  grenade waittill(#"death");
  waitframe();

  if(isDefined(player.super)) {
    player supers_mp::superusefinished(1);
  }
}

function advanced_supply_drop_marker_sfx(position) {
  smoke_sfx = spawn("script_origin", position);
  smoke_sfx.targetname = "advanced_supply_drop_marker_sfx";
  smoke_sfx playLoopSound("smoke_carepackage_smoke_lp");
  wait 21;
  smoke_sfx playSound("smoke_canister_tail_dissipate");
  smoke_sfx stoploopsound("smoke_carepackage_smoke_lp");
  wait 5;
  smoke_sfx delete();
}