/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_67ffbe87dc9436fa.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using script_640b69521097c6a5;
#using scripts\asm\asm;

#namespace namespace_f8b8d50b63bcec41;

function function_623484f9e2ef43f6() {
  if(zombie_stun::is_stunned()) {
    return;
  }

  self clearbtgoal(0);

  if(getdvarint(@ "hash_98f8e4d931159c0f", 0)) {
    namespace_fc8170c245b5da82::function_f8aee546f5ed4cfb("<dev string:x24>", "<dev string:x70>");
  }

  asm::function_7256f5ba459c840b("summon_stingers");
}

function function_36394163e6e2ab8d() {
  if(isalive(self) && isai(self) && asm::asm_getcurrentstatename(self.asmname) == "summon_stingers") {
    return true;
  }

  return false;
}