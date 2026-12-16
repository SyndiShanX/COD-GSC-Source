/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d78c4c640e7fef2.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_489951dd86bc3532;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_f89bcdb8a25d840d;

function private autoexec __init__system__() {
  system::register(#"babylon", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("babylon", &function_cf1c180c4ee1c4fa, &function_2fcecd1388648ca2);
  namespace_e1711960173e16b5::registerchallenge("babylon", "babylon", &function_8c2c85548dbdd6f1, &function_dcef67b5315fb777, 1, &function_3c07247246c5dcda);
}

function function_8c2c85548dbdd6f1() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("light_armored_zombie");
}

function function_dcef67b5315fb777() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_3c07247246c5dcda() {
  chance = 70;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 40;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_cf1c180c4ee1c4fa() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("babylon", "Wetness", 5, "round_about_to_start");
  thread function_bdf2e15c102b94cf();
  level thread function_4c58ddcc0f0144bc();
}

function function_4c58ddcc0f0144bc() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("racing");
    }
  }
}

function function_2fcecd1388648ca2() {
  self notify(#"hash_7a9c7ba8c35f85eb");
}

function private function_bdf2e15c102b94cf() {
  self notify(#"hash_be92b3c531452016");
  self endon(#"hash_be92b3c531452016");
  self endon(#"hash_7a9c7ba8c35f85eb");
  self.var_a1b095082e69a9c8 = namespace_e8cf454f51a4286b::function_eb3bad474c41ae42("rats_horde");

  for(roundcount = 0; true; roundcount++) {
    level waittill(#"round_about_to_start");
    wait 5;
    thread function_cba52a1b469710ee(roundcount);
  }
}

function private function_cba52a1b469710ee(roundcount) {
  self notify(#"hash_82ebd1f6819e4db3");
  self endon(#"hash_82ebd1f6819e4db3");
  level endon(#"round_over");
  self endon(#"hash_7a9c7ba8c35f85eb");

  while(true) {
    traps = arrayrandomize(self.var_a1b095082e69a9c8);
    var_aaee53e272603974 = roundcount + 1;

    for(i = 0; i < var_aaee53e272603974; i++) {
      if(i < self.var_a1b095082e69a9c8.size) {
        trap = traps[i];
        trap.trigger_radius = 30;
        trap.trigger_height = 45;
        trap.speed = 150;
        namespace_8fc6e0acc4895634::function_ed33fea23f0d8109(#"rats_horde", #"create", trap, 0);
      }
    }

    wait 10;
  }
}