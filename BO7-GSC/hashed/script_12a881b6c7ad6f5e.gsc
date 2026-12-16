/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_12a881b6c7ad6f5e.gsc
**********************************************/

#using scripts\common\utility;

#namespace mp_sat_rm_nt2025;

function function_431ffae9d97d6e98() {
  level thread function_530aeb697fdd512b();
  function_50d61136a4abb139();
  var_94807f9a507b74eb = getEntArray("easter_egg_prop", #script_noteworthy);
  function_331d6a2528cb944a(var_94807f9a507b74eb);

  if(level.var_4f616ab1921ac8df) {
    level.var_94807f9a507b74eb = var_94807f9a507b74eb;
  }

  level thread function_32109607524cbf12();
  level thread function_f6f64f643b05d435();
}

function private function_50d61136a4abb139() {
  var_7fb912ac660a330f = getEntArray("spawning_cover", #script_noteworthy);
  var_b26a94206b5ec8dd = arraycontains(["dom", "sd", "control", "landgrab", "hc_dom", "hc_sd"], level.gametype);

  if(!var_b26a94206b5ec8dd) {
    foreach(var_8a43e169c2148a37 in var_7fb912ac660a330f) {
      var_8a43e169c2148a37 disconnectPaths();
      var_8a43e169c2148a37 delete();
    }
  }
}

function private function_331d6a2528cb944a(var_94807f9a507b74eb) {
  foreach(e_prop in var_94807f9a507b74eb) {
    e_prop connectpaths();
    e_prop hide();
  }
}

function private function_32109607524cbf12() {
  utility::flag_wait("scriptables_ready");
  var_dc54880b147638d5 = getentitylessscriptablearray("mannequin_head", #script_noteworthy);
  var_dc54880b147638d5 = arrayrandomize(var_dc54880b147638d5);
  var_fc3be38749c43a7a = [];
  var_5bda60efce8b1fde = var_dc54880b147638d5.size;
  var_24b02a6b79a691a3 = utility::array_slice(var_dc54880b147638d5, 0, 28);
  var_fc3be38749c43a7a = utility::array_slice(var_dc54880b147638d5, 28, var_5bda60efce8b1fde);

  foreach(var_97d4865c3b188e31 in var_fc3be38749c43a7a) {
    var_c8622885e0be6beb = var_97d4865c3b188e31 utility::get_linked_ents();
    var_789e22608dc194a8 = var_97d4865c3b188e31 utility::function_e1bb0bf82dab729e();
    var_c8622885e0be6beb = arraycombine(var_c8622885e0be6beb, var_789e22608dc194a8);

    foreach(var_16c705b9493ecc82 in var_c8622885e0be6beb) {
      if(var_16c705b9493ecc82.classname == "script_brushmodel") {
        var_16c705b9493ecc82 connectpaths();
        var_16c705b9493ecc82 delete();
        continue;
      }

      if(var_16c705b9493ecc82.classname == "script_model") {
        var_16c705b9493ecc82 delete();
        continue;
      }

      var_16c705b9493ecc82 setscriptablepartstate(#"base", #"hide");
    }

    var_97d4865c3b188e31 setscriptablepartstate(#"base", #"hide");
  }

  level notify(#"hash_f2ff4030c52067cd");

  if(getdvarint(@ "hash_6afc53200b4ed0b5", 0)) {
    level thread function_7a0df7e064dc36fc(var_24b02a6b79a691a3, var_fc3be38749c43a7a);
  }
}

function private function_f6f64f643b05d435() {
  level endon(#"start_game_ended");
  level waittill(#"prematch_done");
  var_c0c54922278fa9b3 = "mp_t10_nuketown_tv_archie_atom";
  setDvar(@ "bg_cinematicfullscreen", "0");
  playcinematicforalllooping(var_c0c54922278fa9b3);
  level thread function_2d4e70e784a7e09();

  if(level.var_4f616ab1921ac8df) {
    level waittill(#"hash_183fc0706792f99e");
    wait 1;
    setDvar(@ "bg_cinematicfullscreen", "0");
    playcinematicforalllooping(var_c0c54922278fa9b3);
  }
}

function private function_2d4e70e784a7e09() {
  level endon(#"game_ended");
  level waittill(#"start_game_ended");
  stopcinematicforall();
}

function private function_530aeb697fdd512b() {
  level endon(#"game_ended");
  var_362d15e9e208b8e5 = -36;
  var_76131a22bef69ee3 = getEntArray("pop_counter", #script_noteworthy);

  if(var_76131a22bef69ee3.size == 0) {
    return;
  }

  if(var_76131a22bef69ee3[1].script_parameters == "up_to_increase") {
    var_362d15e9e208b8e5 *= -1;
  }

  level.population_counter = spawnStruct();

  foreach(var_6eacf1bb03a7e16a in var_76131a22bef69ee3) {
    switch (var_6eacf1bb03a7e16a.targetname) {
      case #"hash_33a18a6e261f6ac5":
        level.population_counter.tens = var_6eacf1bb03a7e16a;
        level.population_counter.tens.var_ce5490e98b3a4207 = var_6eacf1bb03a7e16a.angles[0];
        break;
      case #"hash_e55cc73ff8e616f4":
        level.population_counter.ones = var_6eacf1bb03a7e16a;
        level.population_counter.ones.var_ce5490e98b3a4207 = var_6eacf1bb03a7e16a.angles[0];
        break;
      default:
        break;
    }
  }

  while(true) {
    wait 1;
    n_population = level.players.size + (level.var_788c87a882e129c2.size ?? 0);
    var_edec43038dc9e404 = level.population_counter.ones.angles[1];
    var_edec46038dc9ea9d = level.population_counter.ones.angles[2];
    var_e1038b904674e39 = level.population_counter.tens.angles[1];
    var_e1035b9046747a0 = level.population_counter.tens.angles[2];
    n_ones = n_population % 10;
    n_tens = int(n_population / 10);
    var_edec44038dc9e637 = level.population_counter.ones.var_ce5490e98b3a4207 + n_ones * var_362d15e9e208b8e5;
    var_e1037b904674c06 = level.population_counter.tens.var_ce5490e98b3a4207 + n_tens * var_362d15e9e208b8e5;
    level.population_counter.ones rotateTo((var_edec44038dc9e637, var_edec43038dc9e404, var_edec46038dc9ea9d), 1, 0.5, 0.5);
    level.population_counter.tens rotateTo((var_e1037b904674c06, var_e1038b904674e39, var_e1035b9046747a0), 1, 0.5, 0.5);
  }
}

function private function_7a0df7e064dc36fc(var_24b02a6b79a691a3, var_fc3be38749c43a7a) {
  level endon(#"game_ended");
  var_20aa65edb5258c1c = (0, 1, 0);
  var_98c2040458faa2c9 = (1, 0, 0);

  while(true) {
    function_372c3d15228552d5(var_24b02a6b79a691a3, var_20aa65edb5258c1c);
    waitframe();
  }
}

function private function_372c3d15228552d5(var_dc54880b147638d5, var_c9e35826ee79c05c) {
  foreach(var_b8c5949d51b55b18 in var_dc54880b147638d5) {
    debugaxis(var_b8c5949d51b55b18.origin, var_b8c5949d51b55b18.angles, 16, var_c9e35826ee79c05c[0] == 0 ? 1 : 0);
    var_c8622885e0be6beb = var_b8c5949d51b55b18 utility::get_linked_ents();

    foreach(var_16c705b9493ecc82 in var_c8622885e0be6beb) {
      drawentitybounds(var_16c705b9493ecc82, var_c9e35826ee79c05c);
    }
  }
}

# /