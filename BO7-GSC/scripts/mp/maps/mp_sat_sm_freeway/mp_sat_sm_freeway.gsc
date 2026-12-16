/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_sm_freeway\mp_sat_sm_freeway.gsc
*******************************************************************/

#using script_33e3590e7eb028f3;
#using script_49e4a4c208f44b76;
#using scripts\common\callbacks;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_sm_freeway\gen\mp_sat_sm_freeway_art;
#using scripts\mp\maps\mp_sat_sm_freeway\mp_sat_sm_freeway_fx;
#using scripts\mp\maps\mp_sat_sm_freeway\mp_sat_sm_freeway_lighting;
#using scripts\mp\spawnlogic;

#namespace mp_sat_sm_freeway;

function main() {
  mp_sat_sm_freeway_art::main();
  namespace_fac75a750719e546::main();
  namespace_1c42ef6e1298aa2c::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_sm_freeway");
  level.var_86587f097a6ea895 = 1;
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  callback::add(#"hash_cd794c5c744a7eeb", &function_ee0eaad0b0dee014);
  level thread function_77406dc263facd66();
}

function private function_ee0eaad0b0dee014(params) {
  function_c99b6984f2a38660();
}

function private function_c99b6984f2a38660() {
  spawnlogic::function_e9b594d3d6d08748((-549.987, -2192.43, -96));
}

function private function_77406dc263facd66() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  wait 3;

  if(getxhash(game_utility::getgametype()) != #"dd") {
    return;
  }

  var_150b55829ac1dee6 = level.objectives["_a"];

  if(!isDefined(var_150b55829ac1dee6)) {
    return;
  }

  var_150b55829ac1dee6 thread function_a042b5914c4f8ab1();

  if(getdvarint(@ "hash_23b66b7b08f643eb", 0)) {
    level thread function_42f67c10a8ad7edf(var_150b55829ac1dee6.trigger, (1, 0, 0));
  }
}

function private function_a042b5914c4f8ab1() {
  level endon(#"game_ended");

  while(true) {
    foreach(e_player in level.players) {
      if(!level.aplanted && e_player.team != game["attackers"] || level.aplanted && e_player.team != game["defenders"]) {
        continue;
      }

      var_a232a4fcba91b3d0 = e_player istouching(self.trigger);

      if(!var_a232a4fcba91b3d0) {
        continue;
      }

      var_e97587974da3c75b = self.trigger.origin - e_player.origin;
      var_667af1b98225ac63 = vectorNormalize(var_e97587974da3c75b);
      var_d56440b3de40d025 = (vectordot(var_667af1b98225ac63, anglestoright(self.trigger.angles)), vectordot(var_667af1b98225ac63, anglestoup(self.trigger.angles)), vectordot(var_667af1b98225ac63, anglesToForward(self.trigger.angles)));
      var_318709386e937855 = var_d56440b3de40d025[0] > 0.5 || var_d56440b3de40d025[2] < -0.6;

      if(var_318709386e937855) {
        self.trigger disableplayeruse(e_player);

        var_c9e35826ee79c05c = (1, 0, 0);
      } else {
        self.trigger enableplayeruse(e_player);

        var_c9e35826ee79c05c = (0, 1, 0);
      }

      if(getdvarint(@ "hash_23b66b7b08f643eb", 0)) {
        debug_utility::drawline(self.trigger.origin, e_player.origin, getframeduration() / 1000, var_c9e35826ee79c05c);
      }
    }

    waitframe();
  }
}

function private function_42f67c10a8ad7edf(trigger, var_c9e35826ee79c05c) {
  if(!isDefined(var_c9e35826ee79c05c)) {
    var_c9e35826ee79c05c = undefined;
  }

  level endon(#"game_ended");

  while(true) {
    drawtrigger(trigger, var_c9e35826ee79c05c);
    waitframe();
  }
}

# /