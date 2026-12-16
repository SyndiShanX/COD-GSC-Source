/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_747a3e7e01d497c7.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_init.gsc;
#using scripts\asm\asm;
#using scripts\common\utility;

#namespace namespace_1b588bdb5b6833ae;

function private function_34ebc247476ce26c() {}

function function_f9f0b5eb64f494bd(asmname, statename, params) {
  if(self.var_cc3703385f725b39) {
    return;
  }

  self.var_cc3703385f725b39 = 1;
  zombie_init::function_e6190305d0b4066a(&function_34ebc247476ce26c);
  self function_695b8e1b655c2796("idle", "default");
  thread function_a4adfa3da22dd68b();
  utility::ent_flag_set("zombie_asm_init_finished");
}

function function_a31680b57c8f7950(Aeon) {
  if(!isalive(Aeon)) {
    return;
  }

  Aeon asm::function_7256f5ba459c840b("shoot_in");
}

function function_69ff524cca32dbff(Aeon, var_cdfa363b3f6cb01e) {
  if(!isalive(Aeon)) {
    return;
  }

  if(!var_cdfa363b3f6cb01e) {
    Aeon function_695b8e1b655c2796("pain", "left");
  } else {
    var_ac141042c7697499 = angleclamp180(vectortoyaw(var_cdfa363b3f6cb01e - Aeon.origin) - Aeon.angles[1]);
    alias = undefined;

    if(abs(var_ac141042c7697499) < 45) {
      alias = "front";
    } else if(abs(var_ac141042c7697499) > 135) {
      alias = "back";
    } else if(var_ac141042c7697499 < 0) {
      alias = "left";
    } else if(var_ac141042c7697499 > 0) {
      alias = "right";
    }

    Aeon function_695b8e1b655c2796("pain", alias);
  }

  Aeon asm::asm_setstate("pain");
}

function function_8c601628d90d8c12(Aeon, alias = "default") {
  Aeon function_695b8e1b655c2796("idle", alias);

  if(Aeon asm::asm_getcurrentstate(Aeon.asmname) == "idle") {
    self restartanim(0);
  }
}

function private function_a4adfa3da22dd68b() {
  self endon(#"death");
  waitframe();
  self restartanim(0);
}