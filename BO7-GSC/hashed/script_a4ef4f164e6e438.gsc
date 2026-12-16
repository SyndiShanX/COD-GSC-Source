/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a4ef4f164e6e438.gsc
*********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_cb12d15f9f96efd3;

function private autoexec __init__system__() {
  system::register(#"dry_garden", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("dry_garden", &function_8de3f94d20b4cb00, &function_54abf3bf5f2bd36c);
  namespace_e1711960173e16b5::registerchallenge("dry_garden", "dry_garden", &function_449b6327862a682b, &function_b58c236299dbaa2d, 1, &function_8a9cbbfd2edf89d0);
}

function function_bf881e6585efedf6() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("side_scroller1");
    }
  }
}

function private function_bea5626e1e4009ae() {
  self notify(#"hash_b5b5024668581c28");
  self endon(#"hash_b5b5024668581c28");
  level endon(#"ztron_game_is_over", #"arena_deactivated");

  while(true) {
    level waittill(#"round_about_to_start");
    level.var_8972cc8b6869f399 = 1;
  }
}

function function_8de3f94d20b4cb00() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("dry_garden", "Snow", 3, "round_about_to_start", 12);
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("dry_garden", "Wetness", 5, "round_about_to_start", 12);

  if(!isDefined(level.ztron.var_5534e9d8f8a1c97b)) {
    level.ztron.var_5534e9d8f8a1c97b = namespace_652a29c8f9370278::function_96eea0d09d5640d1("heavy_armored_zombie");
  }

  level.ztron.var_eb927027004f4817 = [];
  level.ztron.var_eb927027004f4817[level.ztron.var_eb927027004f4817.size] = level.ztron.var_5534e9d8f8a1c97b;
  level.ztron.var_cbfc78346d18c0a0 = &function_34f8424731ceb1a4;
  self.var_74dcc18e9abdfa37 = 7;
  thread function_bea5626e1e4009ae();
  level thread function_bf881e6585efedf6();

  if(level.ztron.var_371903e5801e0e08) {
    level thread function_d534c675a9cb5db7();
  }
}

function function_54abf3bf5f2bd36c() {
  level.var_8972cc8b6869f399 = 0;
  level.ztron.var_cbfc78346d18c0a0 = undefined;
  level.ztron.var_eb927027004f4817 = undefined;
}

function function_449b6327862a682b() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("ghoul");
}

function function_b58c236299dbaa2d() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_8a9cbbfd2edf89d0() {
  chance = 8;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 5;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_60fefb6b39425fc() {
  level endon(#"ztron_game_is_over");
  level utility::flag_set("arena_hold_teleporter");
  level waittill(#"hash_824e1ffce3b44832");
  level notify(#"hash_de7231834b51fa26");
  level utility::flag_clear("arena_hold_teleporter");
}

function function_d534c675a9cb5db7() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  note = level utility::waittill_any_return("teleporter_being_opened");
  level.ztron.var_3678ff7453f3c5cf = "slayer_arena_activated";
  level thread function_60fefb6b39425fc();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("beta", "dry_garden");
  level waittill(#"hash_28620f26f5b39c43");
}

function function_34f8424731ceb1a4() {
  if(!level.ztron.var_9b6f9b0f3846ad94.var_220593ca19df8dd6.size) {
    return;
  }

  var_47d4e4a0ac15a445 = (23896, -42088, 160);
  var_48dc892be99604b7 = 65536;
  closestplayer = namespace_5dacfe5e65973b06::function_55e798aacb02a82f(self.origin);

  if(!isDefined(closestplayer)) {
    return;
  }

  if(distance2dsquared(closestplayer.origin, var_47d4e4a0ac15a445) > var_48dc892be99604b7) {
    return;
  }

  spawnloc = spawnStruct();
  spawnloc.origin = self.origin;
  spawnloc.angles = self.angles;
  return spawnloc;
}