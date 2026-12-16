/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5490321f01c7322e.gsc
**********************************************/

#using scripts\asm\asm;

#namespace namespace_d7e0f3477e1b80d7;

function function_fd826af93f9f6d94(state_name) {
  assert(isstring(state_name));
  self.var_c653b313b080a68e = state_name;
}

function function_19af1b9d276b9860() {
  if(self.var_665ee6dc9b56bc2d) {
    return;
  }

  self.var_665ee6dc9b56bc2d = 1;
  asm::function_7256f5ba459c840b(self.var_c653b313b080a68e ?? "bite_in");
}