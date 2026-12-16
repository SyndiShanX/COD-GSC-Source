/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b56d7e66ae770bc.gsc
**********************************************/

#using script_5fbb037f63a7a8a1;
#using scripts\asm\asm;

#namespace namespace_4971355493d96d89;

function function_1adf760b26931d8a() {
  self.var_38d233852f7395bb = "leap_in";
  namespace_b82486f9cd0a65e8::function_3d8cd69a5c5394a0(200, getdvarfloat(@ "hash_7208ca943d047cb2", 0.2), getdvarfloat(@ "hash_7208ca943d047cb2", 1));
}

function function_f7d845fe8c934a7a() {
  asm::function_7256f5ba459c840b("leap_in");
}

function function_a842a936c41c5dde() {
  asm::function_7256f5ba459c840b("post_leap_attack_in");
}