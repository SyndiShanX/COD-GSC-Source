/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_52f4e2b322ec41ef.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using script_27f04264fa1bb0cd;
#using script_5151aa1c43d055dc;
#using script_678806a161fee2b3;
#using script_764cab28b23ab290;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2363734efed6552;

function private autoexec __init__system__() {
  system::register(#"hash_e1de5fd2a9240bf5", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(#"monkey_bomb", #"use", &function_6aabd8b7389d12a4);
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_monkey_goodbye_explo_OS", "evt_ztron_pickup_monkeybomb_byebye");
  namespace_c6844df2197438db::function_4ac735395b173fe("ztron_pickup_monkey_go_boom", "evt_ztron_pickup_monkeybomb_explode");
  utility::add_fx("monkey_reveal", "vfx_t10_gameplay_zm_equip_monkey_bomb_oob");
  utility::add_fx("monkey_detonate", "vfx_sat_exp_rpg_purple_ztron");
}

function private function_6aabd8b7389d12a4(params) {
  iprintlnbold("<dev string:x24>");

  owner = params.player;
  ground_pos = namespace_52aba2f352ef9408::function_3fe38741460a4a49(params.scriptable.origin);
  var_f35444e931974eda = utility::spawn_model("ztron_monkey_bomb", ground_pos);
  var_f35444e931974eda.owner = owner;
  var_f35444e931974eda thread function_dec5b80d24381c1e();
  var_f35444e931974eda thread function_11dc2c61597ef6e5();
  radius = 384;

  if(owner.ztron.var_2588c7465d7536b2 & 8192) {
    radius *= 2;
  }

  var_f35444e931974eda.attractor = zombie_attractor_manager::add_attractor(var_f35444e931974eda, 7, radius, 0, undefined, &function_3b6f15358945b9d8, 0, undefined, 1);
  var_f35444e931974eda thread ztron_monkey_bomb_dance();
  var_f35444e931974eda thread function_d878d33d958be60d();
  var_f35444e931974eda thread function_205c5573e54a8bf1();
}

function private ztron_monkey_bomb_dance() {
  self endon(#"death");
  self endon(#"detonate_bomb");
  self scriptmodelplayanim("ztron_monkey_bomb_dance");
  time = self.owner namespace_5dacfe5e65973b06::function_10777122eee28fa8(6.5);
  wait time;
  self notify(#"detonate_bomb");
}

function private function_205c5573e54a8bf1() {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  self waittill(#"detonate_bomb");
  playFX(utility::getfx("monkey_reveal"), self.origin);
  wait 1;

  if(isent(self.owner)) {
    radiusdamage(self.origin, 256, 6000, 4000, self.owner, "MOD_EXPLOSIVE", makeweapon("sat_ztron_monkey_bomb_missile"));
    playFX(utility::getfx("monkey_detonate"), self.origin, anglestoup(self.angles));
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_monkey_goodbye_explo_OS", self.origin);
    namespace_c6844df2197438db::function_877f67a87f79e14d("ztron_pickup_monkey_go_boom", self.origin);
  }

  thread function_d0847b43294014bd();
}

function private function_d878d33d958be60d() {
  level endon(#"ztron_game_is_over");
  result = level utility::waittill_any_return("ztron_exit_taken", "ztron_teleporter_taken");
  self notify(#"detonate_bomb");
}

function private function_dec5b80d24381c1e() {
  self endon(#"death");
  wait 0.15;
  utility::function_7c10ea82c1e305b8("vfx", "active");
}

function private function_11dc2c61597ef6e5() {
  self endon(#"death");
  wait 0.3;
  utility::function_7c10ea82c1e305b8("sound", "song");
}

function private function_d0847b43294014bd() {
  self endon(#"death");
  self hide();
  zombie_attractor_manager::remove_attractor(self.attractor);
  wait 0.15;
  self delete();
}

function private function_3b6f15358945b9d8(attractor, zombie) {
  if(zombie.var_e85287a13ff33eba) {
    return 0;
  }

  if(!val::get("allow_secondary_attack_damage")) {
    return 0;
  }

  if(zombie.subclass == "zombie_hellhound") {
    return 0;
  }

  if(zombie.var_840153567385cc6b) {
    return 0;
  }

  if(zombie.aicategory == "normal" || zombie.aicategory == "special" || zombie.aicategory == "elite") {
    if(zombie.team != attractor.source.team) {
      return 1;
    } else {
      return 0;
    }

    return;
  }

  return 0;
}