/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\maps\mp_sat_rm_raid\mp_sat_rm_raid.gsc
*************************************************************/

#using script_33e3590e7eb028f3;
#using script_49e4a4c208f44b76;
#using script_6454dce02f69d251;
#using script_7787612c171213e1;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;
#using scripts\mp\maps\mp_sat_rm_raid\gen\mp_sat_rm_raid_art;
#using scripts\mp\maps\mp_sat_rm_raid\mp_sat_rm_raid_fx;
#using scripts\mp\maps\mp_sat_rm_raid\mp_sat_rm_raid_lighting;

#namespace mp_sat_rm_raid;

function main() {
  mp_sat_rm_raid_art::main();
  namespace_4426f9d1f254fdb0::main();
  namespace_25b81cad1e243bfe::main();
  load::main();
  level.kill_border_triggers = getEntArray("kill_border_trigger", #targetname);
  level.outofboundstriggers = getEntArray("OutOfBounds", #targetname);
  level.var_750dbf45607817fd = getEntArray("Drone_OutOfBounds", #targetname);
  level.var_f11fa8013d4e241c = getEntArray("VTOL_OutOfBounds", #targetname);
  compass::setupminimap("compass_map_mp_sat_rm_raid");
  setDvar(@ "mount_enable", 1);
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  setDvar(@ "hash_fbb8d521a6914269", 25);
  setDvar(@ "hash_592417bef799b135", 25);
  setDvar(@ "hash_3bdc2896f05e40ac", 0.5);
  setDvar(@ "hash_37f05b20e6e2b254", 100);
  setDvar(@ "hash_44a9f0f91a98f576", 100);
  callback::add(#"hash_cd794c5c744a7eeb", &function_a4695d1ba575480a);
  level thread namespace_bbf0135aef4021a8::function_3f3001908e3e7585("sprint");
  level thread function_eaaf42e6a165cbf0();
  level thread function_d35aa3c8dee3d271();

  if(game_utility::getgametype() == "benchmark") {
    namespace_5e1a0b922665681b::start();
  }
}

function function_a4695d1ba575480a(params) {}

function function_eaaf42e6a165cbf0() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_3ec3bb552a1449d0 = getxhash(game_utility::getgametype());
  var_7ee167132265229f = arraycontains([#"dom", #"sd", #"dd"], var_3ec3bb552a1449d0);

  if(!var_7ee167132265229f) {
    return;
  }

  var_2e4a9fbba89295cf = getscriptablearray("spawning_cover", #script_noteworthy);
  var_b05211bb3dba5edc = getEntArray("spawning_cover", #script_noteworthy);

  foreach(var_d67897e4d42cfc02 in var_2e4a9fbba89295cf) {
    var_d67897e4d42cfc02 setscriptablepartstate("visibility", "hide", 1);
    var_d67897e4d42cfc02 setscriptablepartstate("rootModelManager", "removed", 1);
    var_d67897e4d42cfc02 setCanDamage(0);
    var_d67897e4d42cfc02 setscriptablepartstate("body", "inert", 1);
  }

  foreach(var_a88ad3c12cebd49f in var_b05211bb3dba5edc) {
    if(var_a88ad3c12cebd49f isscriptable()) {
      continue;
    }

    var_a88ad3c12cebd49f connectpaths();
    var_a88ad3c12cebd49f delete();
  }
}

function private function_d35aa3c8dee3d271() {
  level endon(#"game_over");
  utility::flag_wait("scriptables_ready");
  var_f33d5783ec686d46 = getEntArray("basketball", #script_noteworthy);
  var_3be0615e19f003f3 = getEnt("basketball_hoop", #script_noteworthy);
  var_3be0615e19f003f3 thread function_2755c9bb83ebc3dd(var_f33d5783ec686d46);

  if(getDvar(@ "hash_f45012d93444feff", 0)) {
    var_3be0615e19f003f3 thread function_f8a405d0978b21ac();
  }

  foreach(var_b31b6bccc8cf00e9 in var_f33d5783ec686d46) {
    var_b31b6bccc8cf00e9 setCanDamage(1);
    var_b31b6bccc8cf00e9 thread function_53b01da71a301bd7();
  }
}

function private function_53b01da71a301bd7() {
  level endon(#"game_over");

  for(var_75dead72d84e5a9a = 0; true; var_75dead72d84e5a9a = 1) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath);

    if(smeansofdeath == "MOD_RIFLE_BULLET" || smeansofdeath == "MOD_PISTOL_BULLET") {
      if(!var_75dead72d84e5a9a) {
        if(self.targetname == "on_table") {
          var_961a8c1447355ef4 = (direction_vec[0], direction_vec[1], 0);
          var_bb3125b842d828d7 = 47.5;
          var_5f704de2f802c8b4 = (0, 0, 1);
          var_945c9ced43698297 = 40;
          var_810a26b62cd2e102 = var_961a8c1447355ef4 * var_bb3125b842d828d7 + var_5f704de2f802c8b4 * var_945c9ced43698297;
          self physicslaunchserver(point, var_810a26b62cd2e102);
        } else {
          self physicslaunchserver(point, direction_vec * 100);
        }
      } else {
        level thread debug_utility::drawline(point, point + direction_vec, 5, (0, 1, 0));
        self physicslaunchserver(point, direction_vec * 100);
      }

      continue;
    }

    self physicslaunchserver(point, direction_vec);
  }
}

function private function_2755c9bb83ebc3dd(var_f33d5783ec686d46) {
  level endon(#"game_over");

  while(true) {
    for(i = 0; i < var_f33d5783ec686d46.size; i++) {
      if(distancesquared(self.origin, var_f33d5783ec686d46[i].origin) < 100) {
        if(self istouching(var_f33d5783ec686d46[i])) {
          iprintlnbold("<dev string:x24>");

          self playSound("evt_bball_cheer");
        }
      }
    }

    waitframe();
  }
}

function private function_f8a405d0978b21ac() {
  level endon(#"game_over");

  while(true) {
    drawtrigger(self, undefined, undefined, 1);
    waitframe();
  }
}

# /