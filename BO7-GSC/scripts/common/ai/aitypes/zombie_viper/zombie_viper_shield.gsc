/**************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_viper\zombie_viper_shield.gsc
**************************************************************************/

#using script_338ec3ea121b70eb;
#using script_33e3590e7eb028f3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_55d309d02637a41;

function init() {
  if(!self.var_d6894f01a36b4ff3.var_a8c018f581370760.size) {
    return;
  }

  foreach(var_7925904a1cea643c in self.var_d6894f01a36b4ff3.var_a8c018f581370760) {
    if(var_7925904a1cea643c.healthpct > 0 && var_7925904a1cea643c.reducedamage > 0) {
      zombie_utils::function_6035a36f7698f5f6(var_7925904a1cea643c.healthpct, &function_bf1e16f95fac59bd);
    }
  }

  self.var_c6a8d665ee275d61 = 1;
  self.var_142a22f5e3e307a6 = 1;
  thread function_7086f7c5e7eedc99();
}

function private function_bf1e16f95fac59bd(healthpct, params) {
  if(metabone::function_81906360882441d4("tesla_coil_left") == "destroyed" && metabone::function_81906360882441d4("tesla_coil_right") == "destroyed") {
    return;
  }

  if(self.var_74bad6b4dec91f95) {
    return;
  }

  self.var_74bad6b4dec91f95 = 1;
  utility::function_32b24db3127bff40("tesla_coil_shield", "on");
  zombie_utils::function_584d912c70295d81(healthpct, ["j_attachment_2_le", "j_attachment_2_ri"]);
  metabone::function_169ab69956ed127("head_bot", 0);
}

function function_a48335f43ee76886(destroyed) {
  if(self.var_74bad6b4dec91f95) {
    self.var_74bad6b4dec91f95 = 0;
    zombie_utils::function_6467c6da3b68c7e5();
    utility::function_32b24db3127bff40("tesla_coil_shield", destroyed ? "destroyed" : "off");

    if(metabone::function_81906360882441d4("helmet") == "destroyed") {
      metabone::function_169ab69956ed127("head_bot", 1);
    }
  }
}

function function_db73948dc02ab553(part_name) {
  assert(part_name == "<dev string:x24>" || part_name == "<dev string:x34>");

  if(part_name == "<dev string:x24>") {
    self.var_c6a8d665ee275d61 = 0;
  } else if(part_name == "<dev string:x34>") {
    self.var_142a22f5e3e307a6 = 0;
  }

  function_a48335f43ee76886(1);
  namespace_74153a8beab672ef::function_78cd6de62f87cb3a();
}

function function_6628f4ddea2e4b67(params) {
  assert(params.metabone_name == "<dev string:x24>" || params.metabone_name == "<dev string:x34>");

  if(self getscriptablehaspart(params.metabone_name) && self getscriptablepartstate(params.metabone_name) == "on") {
    max_health = metabone::function_7b81be2ff0d35c4f(params.metabone_name, "on");

    if(params.health <= max_health * 0.5) {
      utility::function_32b24db3127bff40(params.metabone_name, "damaged");

      if(self.var_74bad6b4dec91f95) {
        utility::function_32b24db3127bff40("tesla_coil_shield", "damaged");
      }
    }
  }
}

function private function_7086f7c5e7eedc99() {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"hash_887f7778ef7c4ff7");

  while(self.var_c6a8d665ee275d61 || self.var_142a22f5e3e307a6) {
    if(getdvarint(@ "hash_47a477661a4e8bcc", 0) != 1) {
      waitframe();
      continue;
    }

    if(self.var_c6a8d665ee275d61) {
      pos = self gettagorigin("<dev string:x45>");
      level thread debug_utility::drawsphere(pos, 5, level.framedurationseconds, (0, 1, 0));
    }

    if(self.var_142a22f5e3e307a6) {
      pos = self gettagorigin("<dev string:x57>");
      level thread debug_utility::drawsphere(pos, 5, level.framedurationseconds, (0, 1, 0));
    }

    waitframe();
  }
}

# /