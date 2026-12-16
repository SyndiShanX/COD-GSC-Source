/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6de1b9fbdf8db6bb.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_640b69521097c6a5;
#using scripts\asm\asm;

#namespace namespace_77f0670c8a2e733c;

function function_d7144ac95cf9f789() {
  if(zombie_stun::is_stunned()) {
    return;
  }

  self clearbtgoal(0);

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x6a>");
  }

  asm::function_7256f5ba459c840b("bomb_attack");
}

function function_37f4de727b08b964() {
  if(isalive(self) && isai(self) && asm::asm_getcurrentstatename(self.asmname) == "bomb_attack") {
    return true;
  }

  return false;
}