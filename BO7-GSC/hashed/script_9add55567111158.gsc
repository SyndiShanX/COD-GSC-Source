/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_9add55567111158.gsc
*********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_melee.gsc;
#using scripts\common\status_effects\effect_burn;
#using scripts\common\utility;

#namespace namespace_55d38ee0bc42059f;

function precache(aitypescriptbundle) {
  settings = zombie_utils::function_a225e7aa4a243fb2(aitypescriptbundle);

  if(isDefined(settings)) {
    utility::add_fx("rocket_boots_burn_fx", settings.var_e64eb891295031d7);
  }
}

function function_5e4e942574025b35() {
  zombie_melee::function_7919d25c0559f49a();
}

function function_d59f28fc40422831() {
  zombie_melee::function_81d434ad7966b6f4();
  self function_786bb6aa1b76c7ee("melee_attack_cooldown", 2000);
  self function_695b8e1b655c2796("melee", "melee");
  self.var_d6ab292256a5595 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_3690a3771af28b16 ?? 75;
  self.var_948252794d3c5c78 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_b6111dba6e6674fc ?? 100;
  self.var_dd22fbc019e4597 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_208686cdb1998b3b ?? 5;
  self.var_417bf93553f3e986 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_8e916c1349db68e2 ?? 2;
  self.var_8e300490f3a118b = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_e8e2fdd1f60ac27 ?? 0.5;
  thread function_7e2f14bbc8c866b9();
}

function private function_7e2f14bbc8c866b9() {
  self endon(#"death");

  while(true) {
    self waittill(#"burn_kick");
    var_c6ef046cc74180c4 = getaiarrayinradius(self.origin, self.var_948252794d3c5c78);

    foreach(ai in var_c6ef046cc74180c4) {
      if(ai != self && isalive(ai)) {
        if((!isDefined(ai.aicategory) || ai.aicategory == "normal") && !ai zombie_knockdown::function_19d6107cb6bdff5c()) {
          ai zombie_knockdown::function_6fc167d4a3590991(self.origin, 200);
        }

        ai effect_burn::burn(self.var_417bf93553f3e986, self.var_dd22fbc019e4597, self.var_8e300490f3a118b, self, "rocket_boots", "_rocket_boots", undefined, "fire");
      }
    }

    var_1d3c3a0252927eb8 = getplayersinradius(self.origin, self.var_948252794d3c5c78);

    foreach(player in var_1d3c3a0252927eb8) {
      if(isalive(player)) {
        if(self.var_417bf93553f3e986 > 0) {
          var_dd22fbc019e4597 = self.var_dd22fbc019e4597;

          if(isDefined(self.var_fe048a2106d8ef00[#"rocket_boots_burn"])) {
            var_dd22fbc019e4597 *= self.var_fe048a2106d8ef00[#"rocket_boots_burn"];
          }

          player effect_burn::burn(self.var_417bf93553f3e986, var_dd22fbc019e4597, self.var_8e300490f3a118b, self, "rocket_boots", "_rocket_boots", undefined, "fire");
          playfxontagforclients(utility::getfx("rocket_boots_burn_fx"), player, "j_head", player);
        }

        if(self.var_c8cf90daee0f67a3 > 0) {
          player utility::knockback_flat(player.origin - self.origin, self.var_c8cf90daee0f67a3);
        }

        if(self.var_d6ab292256a5595 > 0) {
          var_d6ab292256a5595 = self.var_d6ab292256a5595;

          if(isDefined(self.var_fe048a2106d8ef00[#"rocket_boots_kick"])) {
            var_d6ab292256a5595 *= self.var_fe048a2106d8ef00[#"rocket_boots_kick"];
          }

          player dodamage(var_d6ab292256a5595, player.origin, self, self, "MOD_FIRE", "<explicitweaponnone>");
        }
      }
    }
  }
}