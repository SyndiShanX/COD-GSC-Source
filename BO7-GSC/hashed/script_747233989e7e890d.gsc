/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_747233989e7e890d.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_e35cf5e19cb4a348;

function function_51e38bfee277eed1() {
  thread function_c0edb18c2722f871();
}

function private function_c0edb18c2722f871() {
  self endon(#"death");
  self endon(#"puke_end");
  asm::function_7256f5ba459c840b("puke_in");
  wait 3;
  self notify(#"puke_zombies");
}