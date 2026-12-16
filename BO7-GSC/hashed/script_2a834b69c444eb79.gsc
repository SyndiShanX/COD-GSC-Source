/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a834b69c444eb79.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\utility;
#using scripts\ob\systems\ob_armor;

#namespace skill_armor_upgrade;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"armor_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"armor_upgrade", #"hash_8b7b39470f2518c2", &function_c0b208094095448);
  utility::registersharedfunc(#"armor_upgrade", #"hash_4aa03f4559ac50a5", &function_6c74751fd7faec6f);
}

function function_c0b208094095448(rarity) {
  skillbundle = level.var_5ff959d4abc65644[#"armor_upgrade"][rarity];

  if(skillbundle) {
    namespace_b8f5cba718e6c263::function_fdbe2cad6d8bb7e7(skillbundle.var_4b73c136896b176b);
    self.var_cb31536c75322929 = #"armor_upgrade";
    return true;
  }

  return false;
}

function function_6c74751fd7faec6f(rarity) {
  namespace_b8f5cba718e6c263::function_fdbe2cad6d8bb7e7(1);
  return true;
}