/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_onsen\mp_sat_sm_onsen.gsc
***************************************************************/

#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_onsen\gen\mp_sat_sm_onsen_art;
#using scripts\mp\maps\mp_sat_sm_onsen\mp_sat_sm_onsen_fx;
#using scripts\mp\maps\mp_sat_sm_onsen\mp_sat_sm_onsen_lighting;

#namespace mp_sat_sm_onsen;

function main() {
  mp_sat_sm_onsen_art::main();
  namespace_c689c2c275bb6562::main();
  namespace_844dd71292d97208::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_onsen");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_caa27c0a57e26d5c = 30;
  thread function_9a3036487aeb602d();
}

function function_9a3036487aeb602d() {
  level endon(#"game_ended");
  level waittill(#"scriptables_ready");
  level.var_98ad5eb754d1a8b5 = getEntArray("smoke_trigger", "targetname");
  level.var_2d73d660c386a36a = getEnt("blocksight", "targetname");

  if(isDefined(level.var_2d73d660c386a36a)) {
    level.var_2d73d660c386a36a.var_aa82c7f64e626133 = 1;
  }

  level.var_a29554b52d89491e = getEnt("outer_blocksight", "targetname");

  if(isDefined(level.var_a29554b52d89491e)) {
    level.var_a29554b52d89491e.var_aa82c7f64e626133 = 1;
  }

  foreach(smoke_trigger in level.var_98ad5eb754d1a8b5) {
    smoke_trigger thread function_1346a2db00e12bc5();
    smoke_trigger thread function_48e766055a63fe7d();
  }
}

function function_1346a2db00e12bc5() {
  self endon(#"death");

  while(true) {
    self waittill(#"trigger", player);

    if(isPlayer(player)) {
      self.playersintrigger[player getentitynumber()] = player;
      player.var_87181884c4526682 = 1;

      if(!isDefined(player.var_bfbc6d09146f72a)) {
        if(isDefined(level.var_2d73d660c386a36a)) {
          player.var_bfbc6d09146f72a = spawn("script_model", player.origin);
          player.var_bfbc6d09146f72a clonebrushmodeltoscriptmodel(level.var_2d73d660c386a36a);
          player.var_bfbc6d09146f72a linkTo(player);
          player.var_bfbc6d09146f72a.var_aa82c7f64e626133 = 1;
          player.var_bfbc6d09146f72a.var_639a06f1517179e2 = 1;
        }
      }
    }
  }
}

function function_48e766055a63fe7d() {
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

      if(player istouching(self)) {
        continue;
      }

      if(isDefined(player.var_bfbc6d09146f72a)) {
        player.var_bfbc6d09146f72a delete();
        player.var_bfbc6d09146f72a = undefined;
      }

      self.playersintrigger[id] = undefined;
      self.playersintrigger[player getentitynumber()] = undefined;
      player.var_87181884c4526682 = undefined;
    }

    waitframe();
  }
}