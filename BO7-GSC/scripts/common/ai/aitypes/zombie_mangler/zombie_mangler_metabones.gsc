/*********************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_metabones.gsc
*********************************************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\ai\aitypes\shared\zombie\zombie_stun.gsc;
#using scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_berserk.gsc;
#using scripts\common\ai\aitypes\zombie_mangler\zombie_mangler_ranged_attack.gsc;
#using scripts\asm\asm;
#using scripts\common\metabone;
#using scripts\common\utility;
#using scripts\common\values;

#namespace zombie_mangler_metabones;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_mangler";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;
  metabone::set_metabone_state(metabone_name, "destroyed");
  metabone::function_169ab69956ed127(metabone_name, 1);
  var_f0eef09f67c94327 = "destroyed";

  if(metabone_name == "armored_torso" || metabone_name == "armored_head") {
    namespace_ac69c03f7b7eefc2::function_dd6d54fa5b6feae8(15, 1);
  } else if(metabone_name == "j_weapon_spin") {
    namespace_aef48b18f1c4d84c::function_2685f4f10e1b1b49(0);
    self function_786bb6aa1b76c7ee("torpedo_attack_interrupted", 1);
    utility::function_32b24db3127bff40("cannon_charge", "default");
    utility::function_32b24db3127bff40("cannon_recharge", "default");
    self.var_d54138bfd4334f7d = 1;
    var_81a4fbc692f40f48 = self.maxhealth * self.var_727f4a2566bea620;

    if(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_4d9464af93daa25c && isDefined(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.manglercannonlootname)) {
      dropchance = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.var_27b449417905ea78 ?? 0;

      if(randomint(100) < dropchance || level.var_4879283758a678fb) {
        self.var_86440d94c4aed335 = 1;
        level.var_4879283758a678fb = undefined;
      }

      if(getdvarint(@ "hash_be96e016c71f234d", 0)) {
        self.var_86440d94c4aed335 = 1;
      }
    }

    if(self.var_86440d94c4aed335 && !self.var_a13bed1ac47e1b2c && !self.var_895476d327fa9e31) {
      pos = self gettagorigin("j_weapon_spin");
      spawnoptions = namespace_9d8e359c3b1041e5::initspawnoptions_spawnfrompositionsharedfunc(pos);
      spawnoptions.spawningentity = self;
      namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb.manglercannonlootname, 3, spawnoptions);
      var_f0eef09f67c94327 += "_loot";
    }

    self dodamage(var_81a4fbc692f40f48, self.origin, params.eattacker, params.einflictor, "MOD_EXPLOSIVE", undefined, "right_arm_upper", undefined, 65536);

    if(isalive(self)) {
      namespace_ac69c03f7b7eefc2::function_dd6d54fa5b6feae8(0, 1);
    } else if(isPlayer(params.eattacker)) {
      params.eattacker namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"mangler_mangled");
    }
  }

  if(!self getaiblackboarddynamic("in_torpedo_attack") && !zombie_stun::is_stunned() && !self isintraverse()) {
    if(isalive(self) && val::get("special_pain")) {
      self notify(#"vox_pain");
      asm::function_7256f5ba459c840b("special_pain_in");
    }
  }

  if(isalive(self)) {
    utility::function_32b24db3127bff40(metabone_name, var_f0eef09f67c94327);
  }
}