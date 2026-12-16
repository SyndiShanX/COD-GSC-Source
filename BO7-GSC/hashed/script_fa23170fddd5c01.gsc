/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fa23170fddd5c01.gsc
*********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_36f4df0af71365fa;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a4d2d30e9591ee0a;

function private autoexec __init__system__() {
  system::register(#"lava_cave", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("lava_cave", &function_6eb2a8da0a5e8143, &function_b3244dc14a4f229b);
  namespace_e1711960173e16b5::registerchallenge("lava_cave", "lava_cave", &function_cdcd16f1378b548e, &function_1498af2bc083a34e, 1, &function_54a00ac27f6415f7);
  arena = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("lava_cave");
  arena.var_bbb74b6dde0dc6bd = 1;
  arena.var_d7ef1cfe4c011dca = "ztron_lava_cave_exit";
}

function function_6eb2a8da0a5e8143() {
  namespace_652a29c8f9370278::function_c432c192a10985ad("mannequin");
  namespace_652a29c8f9370278::function_c432c192a10985ad("barreler_zombie");
  var_3933c97045c92f4 = utility::getStructArray("lava_cave_event_elemental_terrain", "targetname");
  var_3933c97045c92f4 = arrayrandomize(var_3933c97045c92f4);
  self.var_14624c950f648777 = var_3933c97045c92f4;
  level thread function_8448a561329cf3f7();
  level thread function_3d9eb9812ee1daa7();
}

function function_3d9eb9812ee1daa7() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
    }
  }
}

function function_8448a561329cf3f7() {
  level endon(#"arena_completed", #"ztron_game_is_over");
  var_8efd1f919ce3e0d4 = level.ztron.var_9b6f9b0f3846ad94.var_14624c950f648777;
  i = 0;

  while(i < var_8efd1f919ce3e0d4.size) {
    level waittill(#"round_begin");

    if(level.ztron.var_655747f80ba601d9 == 4) {
      continue;
    }

    while(i < 4 - level.ztron.var_655747f80ba601d9) {
      level childthread function_b4f877d442038284(var_8efd1f919ce3e0d4[i]);
      i++;
    }
  }
}

function function_b3244dc14a4f229b() {
  function_b908fd78f7df3f78();
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mannequin");
  namespace_652a29c8f9370278::function_103f4348c83c32ce("barreler_zombie");
}

function function_1498af2bc083a34e() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_54a00ac27f6415f7() {
  chance = 10;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 5;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_cdcd16f1378b548e() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("hellhound");
}

function function_b4f877d442038284(var_3c2ed83f785cc12e) {
  targets = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_3c2ed83f785cc12e.target, "targetname");
  targets = arraycombine(targets, utility::getStructArray(var_3c2ed83f785cc12e.target, "targetname"));
  var_3c2ed83f785cc12e.var_58db86a141acef46 = [];
  var_ef88dfe3d7a9e8fb = [];

  foreach(target in targets) {
    if(isstruct(target) && target.script_noteworthy == "lava_model" && isDefined(target.script_parameters)) {
      var_f87120e371a2593c = utility::spawn_model(target.script_parameters, target.origin + (0, 0, -64), target.angles ?? (0, 0, 0));
      var_f87120e371a2593c movez(64, 1.5);
      var_3c2ed83f785cc12e.var_f87120e371a2593c = var_f87120e371a2593c;
      var_3c2ed83f785cc12e.var_b7158c1f5f531a77 = 1;
    } else if(isstruct(target) && target.script_noteworthy == "lava_vfx") {
      var_c795db181976af48 = spawnscriptable("scriptable_zombie_triton_lava_bomb_aoe_ztron_lava_cave", target.origin);
      var_c795db181976af48 setscriptablepartstate("impact", "impact");
      var_ef88dfe3d7a9e8fb[var_ef88dfe3d7a9e8fb.size] = var_c795db181976af48;
    }

    if(issubstr(target.code_classname, "trigger_box")) {
      var_438d37e15dc949d1 = createnavbadplacebyent(target, 14.9);
      var_3c2ed83f785cc12e.var_58db86a141acef46[var_3c2ed83f785cc12e.var_58db86a141acef46.size] = var_438d37e15dc949d1;
    }
  }

  wait 1.5;

  if(var_ef88dfe3d7a9e8fb.size > 0) {
    foreach(var_c795db181976af48 in var_ef88dfe3d7a9e8fb) {
      var_c795db181976af48 setscriptablepartstate("impact", "off");
      var_c795db181976af48 freescriptable();
    }
  }

  var_3c2ed83f785cc12e.var_427cf7fb16283179 = 1;
  namespace_8b88d3ab6f21188c::function_e77e60658a87d640(var_3c2ed83f785cc12e);
}

function function_6683cc6fe5e286df(var_3c2ed83f785cc12e) {
  if(var_3c2ed83f785cc12e.var_b7158c1f5f531a77) {
    targets = namespace_52aba2f352ef9408::function_2d9de5c7b97db39(var_3c2ed83f785cc12e.target, "targetname");

    if(isDefined(var_3c2ed83f785cc12e.var_f87120e371a2593c)) {
      var_3c2ed83f785cc12e.var_f87120e371a2593c.origin += (0, 0, -64);
      var_3c2ed83f785cc12e.var_f87120e371a2593c delete();
      var_3c2ed83f785cc12e.var_f87120e371a2593c = undefined;
    }

    foreach(var_438d37e15dc949d1 in var_3c2ed83f785cc12e.var_58db86a141acef46) {
      if(isDefined(var_438d37e15dc949d1)) {
        destroynavobstacle(var_438d37e15dc949d1);
      }
    }

    var_3c2ed83f785cc12e.var_b7158c1f5f531a77 = 0;
  }

  var_3c2ed83f785cc12e notify(#"destroy_hazard");
}

function function_b908fd78f7df3f78() {
  foreach(var_b107b25d793b0faf in self.var_14624c950f648777) {
    function_6683cc6fe5e286df(var_b107b25d793b0faf);
  }
}