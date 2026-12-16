/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_shade\zombie_shade_swipe.gsc
***************************************************************/

#namespace namespace_c8cb952e01d6508f;

function function_31600f8787f68800() {
  self._blackboard.var_f98a47aa5cd0dadf = 50;
  thread function_2b47e5d6bd48cb65();
}

function private function_2b47e5d6bd48cb65() {
  self endon(#"death");

  while(true) {
    self waittill(#"hash_28aeac46e235e85a");
    var_a2c28ffc50b982fa = self.var_6c41e8e873b7594e;
    self.var_6c41e8e873b7594e = int(self.var_6c41e8e873b7594e * 0.5);
    self waittill(#"hash_ecd275b508608ccf");
    self.var_6c41e8e873b7594e = var_a2c28ffc50b982fa;
  }
}