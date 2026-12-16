/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5e7dba7c18c08f5a.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_fc27622d9019ee2f;

function init() {
  if(getdvarint(@ "hash_124531c7380b8e64", 0)) {
    level callback::add("on_zombie_ai_spawned", &function_589342a9c3b10055);
  }
}

function private function_589342a9c3b10055(params) {
  var_31a025cdd36577c7 = zone_manager::function_90e5c3e2272b0130(self.origin);

  if(issubstr(var_31a025cdd36577c7.script_zone_name, "zone_ts")) {
    function_f5a7f87fa945eeae(self);
    iprintlnbold("zombie Spawned");
  }
}

function private function_f5a7f87fa945eeae(zombie) {
  zombie.no_powerups = 1;

  if(zombie.aicategory == "normal") {
    zombie.kiastring = #"zombie_kia_mission_kill";
  }

  if(zombie.subclass == "zombie_base") {
    zombie utility::function_7c10ea82c1e305b8("base", "base_purple_eyes");
  }

  var_66f56bff2a7e4bbf = zm_round_logic::function_c00961f92fc28240() + 5;
  zombie zombie_utils::function_b9f07a39b299f9d6(var_66f56bff2a7e4bbf);
  zombie zombie_utils::function_a8ce00e0448cb6f0(level.gametypebundle.var_25934546ad2751f3 && level.gametypebundle.var_ed84de94958fe6c0 && ("super_sprint" == "super_sprint" || "super_sprint" == "sprint") ? "run" : level.gametypebundle.var_25934546ad2751f3 && "super_sprint" == "super_sprint" ? "sprint" : level.gametypebundle.var_ed84de94958fe6c0 && "super_sprint" == "sprint" ? "run" : "super_sprint", "zm_tz_zombie", 6);
}