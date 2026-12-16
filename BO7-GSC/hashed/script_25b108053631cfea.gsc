/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25b108053631cfea.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_7429794be8c9527e;

function private autoexec __init__system__() {
  system::register(#"hash_84be4d94125e16fb", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"aether_slate", #"create", &function_78680fa5375dd7c0);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"aether_slate", #"hash_8cebbcca8d2f6a77", &function_23e1e9ee882b41b3);
  utility::add_fx("ztron_aether_slate", "vfx_sat_zm_occlusion_trap_cam");
  utility::add_fx("ztron_aether_slate_explo", "vfx_t10_levels_zm_topaz_wwq_husk_explo_1");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_aether_slate_explode", "exp_opal_fungus_lrg");
}

function function_23e1e9ee882b41b3() {
  var_20eee2a5921c6537 = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("aether_slate");

  foreach(var_4d080f710fb8349e in var_20eee2a5921c6537) {
    function_78680fa5375dd7c0(var_4d080f710fb8349e);
  }
}

function function_78680fa5375dd7c0(trap, var_d8cb42de70d3ce43) {
  thread function_6d31c386abccf39(trap);
}

function function_6d31c386abccf39(trap) {
  level endon(#"ztron_game_is_over");
  trap endon(#"destroy_hazard");
  model = utility::spawn_model("sat_zm_ztron_props_dark_aether_mushroom_02", trap.origin, trap.angles ?? (0, 0, 0));
  trap.model = model;
  trigger = spawn("trigger_rotatable_radius", trap.origin, 0, 40, 20);
  trigger.angles = trap.angles ?? (0, 0, 0);
  trap.trigger = trigger;
  trigger.owner = trap;
  trigger thread function_f9df234ccf456b26(trap, model);
  trap thread function_3f55cd43aaaf9bc8();

  if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
    trigger thread namespace_9b1aa3bb57fcf203::drawtrigger();
  }
}

function function_f9df234ccf456b26(trap, model) {
  self endon(#"death");
  trap endon(#"destroy_hazard");
  model endon(#"death");

  while(isDefined(self)) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent.owner) && isDefined(ent.owner.ztron.vehicle)) {
      if(!isDefined(ent.owner.var_230330ff59d3d901)) {
        ent.owner.var_230330ff59d3d901 = utility::spawn_tag_origin(ent.origin, ent.angles);
        ent.owner.var_230330ff59d3d901 showtoplayer(ent.owner);
      }

      if(!isDefined(ent.owner.var_6bcccdeed67ed43d) || ent.owner.var_6bcccdeed67ed43d <= gettime()) {
        playFXOnTag(utility::getfx("ztron_aether_slate"), ent.owner.var_230330ff59d3d901, "tag_origin");
        ent.owner.var_6bcccdeed67ed43d = gettime() + 5000;
      }

      namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_aether_slate_explode", model.origin);
      playFX(utility::getfx("ztron_aether_slate_explo"), trap.origin);
      model hide();
      wait 10;
      model show();
    }
  }
}

function function_3f55cd43aaaf9bc8() {
  self notify(#"hash_67f9b54af59ea542");
  self endon(#"hash_67f9b54af59ea542");
  level endon(#"ztron_game_is_over");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647(1);
  self waittill(#"destroy_hazard");

  if(isDefined(self.model)) {
    self.model delete();
    self.model = undefined;
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  foreach(player in level.players) {
    if(isDefined(player.var_230330ff59d3d901)) {
      player.var_230330ff59d3d901 delete();
      player.var_230330ff59d3d901 = undefined;
      player.var_6bcccdeed67ed43d = undefined;
    }
  }
}