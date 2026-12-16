/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_zero\mp_sat_sm_zero.gsc
*************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_zero\gen\mp_sat_sm_zero_art;
#using scripts\mp\maps\mp_sat_sm_zero\mp_sat_sm_zero_fx;
#using scripts\mp\maps\mp_sat_sm_zero\mp_sat_sm_zero_lighting;

#namespace mp_sat_sm_zero;

function main() {
  mp_sat_sm_zero_art::main();
  namespace_6bcaaa815bd03afb::main();
  namespace_38ff0c77232efcb1::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_zero");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread low_gravity_trigger();
}

function low_gravity_trigger() {
  level endon(#"game_ended");
  level waittill(#"scriptables_ready");
  level.low_gravity_trigger = getEnt("low_gravity_trigger", "targetname");

  if(!isDefined(level.low_gravity_trigger)) {
    return;
  }

  level.low_gravity_trigger thread function_fc6f78a1349c39a6();
  level.low_gravity_trigger thread function_df5309d766a62e10();
}

function function_fc6f78a1349c39a6() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(isPlayer(player)) {
      self.playersintrigger[player getentitynumber()] = player;
      player.var_f38d118f2e488e27 = 1;
      player setjumpheightscale(4);
      player setgravityscale(0.5);
    }
  }
}

function function_df5309d766a62e10() {
  self endon(#"death");

  while(true) {
    foreach(id, player in self.playersintrigger) {
      if(!isDefined(player)) {
        self.playersintrigger[id] = undefined;
        continue;
      }

      if(!isalive(player)) {
        continue;
      }

      if(player istouching(self) && level.low_gravity) {
        continue;
      }

      player setjumpheightscale(1);
      player setgravityscale(1);
      self.playersintrigger[id] = undefined;
      self.playersintrigger[player getentitynumber()] = undefined;
      player.var_f38d118f2e488e27 = undefined;
    }

    waitframe();
  }
}