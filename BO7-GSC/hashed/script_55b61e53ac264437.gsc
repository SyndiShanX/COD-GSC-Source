/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55b61e53ac264437.gsc
**********************************************/

#using script_124c3dc959a2430c;
#using script_1459628e92c0f05a;
#using script_18d7039086efdb01;
#using script_1f0925d68f1e342a;
#using script_35543b8dc89223a6;
#using script_49e4a4c208f44b76;
#using scripts\common\utility;
#using scripts\mp\animation_suite;
#using scripts\mp\compass;
#using scripts\mp\flags;
#using scripts\mp\load;

#namespace mp_sat_the_forge_traincourse;

function main() {
  namespace_f254d36f3163399e::main();
  namespace_da3902b02b690c7f::main();
  namespace_ea322b52c92d7525::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_the_forge_traincourse");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level.var_409cf34875e21eb5 = 0.5;
  level.var_75d8bf80bd40a615 = 175;
  level.var_6dd339a918cc7198 = 64;
  level.var_5ac924e35a6a476 = 0.3;

  if(game_utility::getgametype() == "training_course") {
    thread namespace_87424c153f91443f::trainingcourse_init();
  }

  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread animation_suite::animationsuite();
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
}

function function_840b5b7ede889671() {
  level endon(#"game_ended");
  utility::flag_wait("scriptables_ready");
  var_d837ba3329221216 = getscriptablearray("forge_turret", #script_noteworthy);
  var_9cdd550610bb80d9 = getscriptablearray("turret_pigeon", #script_noteworthy);

  if(var_d837ba3329221216.size == 0 || var_9cdd550610bb80d9.size == 0) {
    return;
  }

  if(level.prematchperiod > 0) {
    flags::gameflagwait("prematch_done");
  }

  for(i = 0; i < var_d837ba3329221216.size; i++) {
    var_d837ba3329221216[i] setscriptablepartstate("base", "idle");
    var_9cdd550610bb80d9[i] setscriptablepartstate("base", "fly_in");
    childthread function_e64afe1da9c9e504(var_d837ba3329221216[i], var_9cdd550610bb80d9[i]);
  }
}

function function_e64afe1da9c9e504(var_cf93f54b66b12eb5, var_e84a891c8565b66c) {
  var_19369eb17170a50 = 0;
  var_d0e6552c7b13f061 = getdvarint(@ "hash_aa28e36e07da4c54", 4);
  var_99f989d038e733ce = getdvarint(@ "hash_6aa38eb6bd5e7ab8", 1);
  var_d0e6552c7b13f061 = max(1, var_d0e6552c7b13f061);
  var_99f989d038e733ce = max(1, var_99f989d038e733ce);
  var_52d6df8a75442078 = 1;

  while(true) {
    var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", #"idle_anim_done");
    var_19369eb17170a50++;
    var_f3191c2eaf0284c8 = var_52d6df8a75442078 ? var_99f989d038e733ce : var_d0e6552c7b13f061;

    if(var_19369eb17170a50 < var_f3191c2eaf0284c8) {
      continue;
    }

    var_cf93f54b66b12eb5 setscriptablepartstate("base", "test_sequence");
    var_e84a891c8565b66c setscriptablepartstate("base", "turret_sequence");
    var_52d6df8a75442078 = 0;
    var_cf93f54b66b12eb5 waittillmatch(#"hash_ee2a9b703f64faa5", #"hash_b5c5532047d9d030");
    var_cf93f54b66b12eb5 setscriptablepartstate("base", "idle");
    var_e84a891c8565b66c setscriptablepartstate("base", "fly_in");
    var_19369eb17170a50 = 0;
  }
}