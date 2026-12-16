/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ae2fb1f3c78cf8c.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_359c9cda9983c8fc;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_fe98a5a19c5711db;

function private autoexec __init__system__() {
  system::register(#"prototype", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_ddd5a5669abed3a6::function_2295e22fea1bdcc3("prototype", &function_46e5a9d348366267, &function_70987a9d2a06156f);
  namespace_c6844df2197438db::function_4ac735395b173fe("lava_pool_ready_to_explode", "exp_ai_triton_fireball_main");
}

function function_46e5a9d348366267(arena) {
  arena.var_d310bfcdfbc3407d = utility::getStructArray("ztron_slayer_arena_struct_" + arena.name, "targetname");

  foreach(struct in arena.var_d310bfcdfbc3407d) {
    switch (struct.script_noteworthy) {
      case #"hash_e1a0560e0454f732":
        level thread function_875f164d627212cf(struct, arena);
        break;
      case #"hash_a274579b42bb942b":
        level thread function_815b9ac5cbe4cb24(struct, arena);
        break;
    }
  }
}

function function_70987a9d2a06156f(arena) {
  level notify(#"prototype_slayer_deactivate");
}

function function_875f164d627212cf(struct, arena) {
  level endon(#"prototype_slayer_deactivate", #"ztron_game_is_over");
}

function function_815b9ac5cbe4cb24(struct, arena) {
  level endon(#"prototype_slayer_deactivate", #"ztron_game_is_over", #"hash_f2619979ad27faf3");
  var_f05752c6a92e4f93 = -65;
  var_99c9051094a95088 = 65;
  rangemin = 128;
  rangemax = 512;
  var_6abe9d57fb052329 = 16;
  var_e5833edd8a5b29e7 = 700;
  var_e5a62cdd8a814a09 = 1700;
  var_23d28086ebad5b8f = 3;
  var_abb880bf1a045a7c = 3;
  level thread namespace_9b1aa3bb57fcf203::drawsphere(struct.origin, 8, 999, (0, 0, 1));
  var_f5390e78d0c2ecbc = utility::spawn_model("tag_origin", struct.origin, (0, 0, 0));
  var_f5390e78d0c2ecbc thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "prototype_slayer_deactivate");

  while(true) {
    var_26263fb051155dc7 = var_23d28086ebad5b8f;
    var_75627db500968b21 = [];

    while(var_26263fb051155dc7) {
      fire = utility::spawn_model("tag_origin", struct.origin, (0, 0, 0));
      fire thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "prototype_slayer_deactivate");
      var_75627db500968b21[var_75627db500968b21.size] = fire;
      fire thread function_d0b5ea184e81eb3();
      var_26263fb051155dc7--;
    }

    wait randomintrange(15, 25);

    foreach(fire in var_75627db500968b21) {
      fire.submerge = 1;
    }

    do {
      var_621e3c23c92372c6 = 0;

      foreach(fire in var_75627db500968b21) {
        if(!fire.Submerged) {
          var_621e3c23c92372c6 = 1;
        }
      }

      wait 0.25;
    }
    while(var_621e3c23c92372c6);

    namespace_c6844df2197438db::function_877f67a87f79e14d("lava_pool_ready_to_explode", struct.origin);
    var_f5390e78d0c2ecbc thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(struct.origin + (-24, 0, -64), struct.angles, 64, 5, 8);
    wait 1.5;

    foreach(fire in var_75627db500968b21) {
      var_dcd7d0b52191ba5e = var_abb880bf1a045a7c;

      foreach(point in fire.var_2c669430d2ad3092) {
        launchvector = struct.angles;
        randomyaw = (0, randomfloatrange(launchvector[1] + var_f05752c6a92e4f93, launchvector[1] + var_99c9051094a95088), 0);
        launchvector = rotatevector((1, 0, 0), randomyaw);
        launchvector = launchvector * randomintrange(rangemin, rangemax) + (0, 0, randomintrange(var_e5833edd8a5b29e7, var_e5a62cdd8a814a09));
        startpoint = point + (0, 0, var_6abe9d57fb052329);

        grenade = fire launchgrenade("sat_ztron_lava_grenade", startpoint, launchvector);

        if(isDefined(grenade)) {
          grenade thread function_223f2797910bb198();
        }

        var_dcd7d0b52191ba5e--;

        if(var_dcd7d0b52191ba5e <= 0) {
          wait 0.1;
          var_dcd7d0b52191ba5e = var_abb880bf1a045a7c;
        }
      }

      fire delete();
    }

    wait randomintrange(15, 25);
  }
}

function function_223f2797910bb198() {
  playFXOnTag(utility::getfx("ztron_lava_ball"), self, "tag_origin");
  self waittill(#"explode", origin, var_4cd1a139c1b0c2b7);
  thread namespace_e6756f0c82737c63::function_3c5b1cf6c682e83d(origin, self.angles, 128, 5, 8, "scriptable_zombie_triton_lava_bomb_aoe_ztron_slayer_prototype");
}

function function_d0b5ea184e81eb3() {
  level endon(#"prototype_slayer_deactivate", #"ztron_game_is_over", #"hash_f2619979ad27faf3");
  self endon(#"death");
  center = self.origin;
  self.origin += (0, 0, -128);
  self.var_2c669430d2ad3092 = [];
  playFXOnTag(utility::getfx("ztron_fire_ethereal_purple"), self, "tag_origin");
  self moveTo(center, 2);
  self waittill(#"movedone");
  var_83adb16574bbc88e = vectorNormalize((1, 1, 0));

  while(!self.submerge) {
    randomyaw = (0, randomint(360), 0);
    var_e5f4de36cc8494e5 = rotatevector(var_83adb16574bbc88e, randomyaw);
    desiredpoint = center + var_e5f4de36cc8494e5 * randomintrange(20, 50);
    self moveTo(desiredpoint, 3);
    self waittill(#"movedone");
    self.var_2c669430d2ad3092[self.var_2c669430d2ad3092.size] = self.origin;
    wait randomintrange(2, 5);
  }

  self moveTo(center, 2);
  self waittill(#"movedone");
  self moveTo(center + (0, 0, -128), 1);
  self waittill(#"movedone");
  self.Submerged = 1;
}