/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c83e389220d3e8d.gsc
**********************************************/

#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using script_9d7b1b99a878301;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace ztron_hazard_saw_blade;

function private autoexec __init__system__() {
  system::register(#"ztron_hazard_saw_blade", #"hash_4599115b7d4d2ff0", undefined, &init);
}

function init() {
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"saw_blade", #"create", &function_efa81853f0c10804);
  namespace_8fc6e0acc4895634::function_6f661fac5fd31f1(#"saw_blade", #"hash_8cebbcca8d2f6a77", &function_5e9f2b7ad4f05242);
  utility::add_fx("ztron_hazard_saw_blade", "vfx_sat_zm_saw_spark_ztron");
  utility::add_fx("ztron_hazard_saw_blade_idle", "vfx_sat_zm_saw_idle_spark_ztron");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_hazard_saw_blade_lp", "evt_ztron_hazard_sawblade_lp", 1);
}

function function_5e9f2b7ad4f05242() {
  level.ztron.var_4ed35ea665804a84 = [];
  traps = level.ztron.var_9b6f9b0f3846ad94 namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("saw_blade");

  foreach(trap in traps) {
    function_efa81853f0c10804(trap);
  }
}

function function_efa81853f0c10804(trap, page = 0) {
  if(page) {
    level.ztron.var_4ed35ea665804a84[level.ztron.var_4ed35ea665804a84.size] = trap;
    return;
  }

  trap.var_b800e9c5b65d8cd9 = 0;

  if(trap.target) {
    trap.var_b800e9c5b65d8cd9 = 1;
    trap.var_4dad26fd4d8d5082 = &function_afd2d792191eff6e;
    namespace_7164796b1424405f::function_1e2210d0aea2cda9(trap);
  }

  function_4deda08a92c5d1c7(trap, page);
}

function function_afd2d792191eff6e() {
  self.script_model.angles += (0, 180, 0);
}

function function_4deda08a92c5d1c7(trap, page) {
  if(trap.var_b800e9c5b65d8cd9) {
    namespace_7164796b1424405f::function_5aff0f6748b42c3f(trap);
    trap.script_model.var_2195964c8e7ab55e = "saw_blade";
    playFXOnTag(utility::getfx("ztron_hazard_saw_blade"), trap.script_model, "tag_origin");
  } else {
    trap.script_model = utility::spawn_model(%"sat_zm_ztron_props_buzzsaw_blade_rotation", trap.origin, trap.angles);
    trap.script_model thread function_c93fb1e58e55875a();
    playFXOnTag(utility::getfx("ztron_hazard_saw_blade_idle"), trap.script_model, "tag_origin");
  }

  trap.var_96db94bf32f0c68e = spawn("trigger_rotatable_radius", trap.origin, 0, 36, 5);
  trap.var_96db94bf32f0c68e.angles = trap.angles + (90, 0, 0);
  trap.var_96db94bf32f0c68e.owner = trap;
  trap.var_96db94bf32f0c68e enablelinkTo();
  trap.var_96db94bf32f0c68e linkTo(trap.script_model, "tag_origin");
  namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_hazard_saw_blade_lp", undefined, trap.var_96db94bf32f0c68e);
  trap thread function_d64ae932a3e3f17a(trap.var_96db94bf32f0c68e);
}

function function_d64ae932a3e3f17a(trigger) {
  self notify(#"hash_af0bba7635c13461");
  self endon(#"hash_af0bba7635c13461");
  trigger endon(#"death");
  trigger thread function_7202d9526dd6c493();

  trigger thread drawtrigger();

  while(true) {
    trigger waittill(#"trigger", guy);

    if(guy.var_3729e99427f12e73 || guy.ztron.boss || !isalive(guy)) {
      continue;
    }

    if(isPlayer(guy) || guy vehicle::is_vehicle()) {
      guy dodamage(guy.health + 100, guy.origin, trigger);
      continue;
    }

    if(!guy.marked_for_death) {
      guy thread namespace_52aba2f352ef9408::function_ea0a0be5c5468c48(0.1, undefined, undefined, 0);
    }
  }
}

function function_c93fb1e58e55875a() {
  self notify(#"hash_d979ab004ba9f80a");
  self endon(#"hash_d979ab004ba9f80a");
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  wait 0.5;
  self delete();
}

function function_7202d9526dd6c493() {
  self notify(#"hash_c264572af2f7e3c1");
  self endon(#"hash_c264572af2f7e3c1");
  self endon(#"death");
  thread namespace_8fc6e0acc4895634::function_4d643b159a80c647();
  self waittill(#"destroy_hazard");
  namespace_c6844df2197438db::function_7f6675ec960961b3(self);
  wait 0.5;
  self delete();
}

function drawtrigger() {
  self notify(#"hash_e77623d3705956da");
  self endon(#"hash_e77623d3705956da");
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  self endon(#"destroy_hazard");

  while(true) {
    if(getdvarint(@ "hash_e0d1acd921d5fdb5", 0) >= 1) {
      drawtrigger(self, (0, 1, 0), 0, 1, 0, (0, 1, 0));
    }

    waitframe();
  }
}

# /