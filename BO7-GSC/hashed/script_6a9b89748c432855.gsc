/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6a9b89748c432855.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using script_5bb3a0801b10adf3;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_cf8fd9db84928439;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"flame_blast_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_64e64b094ad00886", &function_6b5e652b3723897);
  utility::registersharedfunc(#"flame_blast_upgrade", #"hash_4bed473d5147db4d", &function_547d04540d5b3e76);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"flame_blast_upgrade"][rarity];
  var_6f7f6d2d4737a958 = var_337abaf6a67108d0.var_feae510b6bef852c;

  if(var_6f7f6d2d4737a958) {
    self.var_83cb359bdc0ff6c1 = {
      #duration: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_dfb7cf6a7ba38d43, "flameBlastUpgradeStunDuration is not defined in skill_flame_blast_upgrade bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_d739f4eb9b46abe5, "flameBlastUpgradeStunRadius is not defined in skill_flame_blast_upgrade bundle")
    };
    assert(!callback::exists(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268));
    callback::add(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268);
  }

  if(var_337abaf6a67108d0.var_8000ee4890a0ac94) {
    self.var_c08a4777d16e3f9d = var_337abaf6a67108d0.var_8000ee4890a0ac94;
  }

  if(var_337abaf6a67108d0.var_364df38409e63865) {
    self.var_e455d0840a8bbff4 = {
      #tick: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_a3ed6f915e5067c4, "flameBlastUpgradePlayerBurnEnemiesTick is not defined in skill_flame_blast_upgrade bundle"), #height: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_85e87f302d2fd762, "flameBlastUpgradePlayerBurnEnemiesHeight is not defined in skill_flame_blast_upgrade bundle"), #radius: utility::function_b720276ae54a4d70(var_337abaf6a67108d0.var_4ab2714b61d3d9b3, "flameBlastUpgradePlayerBurnEnemiesRadius is not defined in skill_flame_blast_upgrade bundle")
    };
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  if(self.var_83cb359bdc0ff6c1) {
    assert(callback::exists(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268));
    callback::remove(#"hash_327a67cb6dd97f77", &function_ee43e7bfcf231268);
  }

  self.var_83cb359bdc0ff6c1 = undefined;
  self.var_c08a4777d16e3f9d = undefined;
  self.var_e455d0840a8bbff4 = undefined;
}

function private function_ee43e7bfcf231268(params) {
  var_e3aa705aa59671ab = self.var_83cb359bdc0ff6c1;
  var_e3aa705aa59671ab = {
    #var_794fc2a038c4bc78: self.origin, #var_c27a2418f1d8f32d: 1, #playersstunduration: var_e3aa705aa59671ab.duration, #aistunduration: var_e3aa705aa59671ab.duration, #var_e5ce0701eab1c69c: var_e3aa705aa59671ab.radius, #source: #"flame_blast_upgrade"
  };
  thread namespace_1737a6b20b5b89c4::function_f3eb76017907e72f(var_e3aa705aa59671ab);
}

function private function_6b5e652b3723897() {
  return self.var_c08a4777d16e3f9d;
}

function private function_547d04540d5b3e76() {
  return self.var_e455d0840a8bbff4;
}