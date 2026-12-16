/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2186c13c5826ef3b.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_shade\zombie_shade_loot_consume.gsc;
#using scripts\asm\asm;
#using scripts\asm\shared\utility;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_aabc808cea52c054;

function private function_2d492483959b4965(var_154b4687e6fe3308) {
  if(!isDefined(var_154b4687e6fe3308)) {
    namespace_5b17cb78d88b124c::function_4dfb06dcc4d8d032();
    self._blackboard.zombieislooting = 0;
    return false;
  }

  return true;
}

function function_a5003adbfd3d3a0b(asmname, statename, params) {
  if(isDefined(self.loot_consume.var_cae2d35df1556d37)) {
    return function_19684e1d61f7748d(statename, self.loot_consume.var_cae2d35df1556d37);
  } else {
    archetype = self.animsetname;
    aliases = archetypegetaliases(archetype, statename);

    if(isDefined(aliases)) {
      self.loot_consume.var_cae2d35df1556d37 = aliases[randomint(aliases.size)];
    }
  }

  if(isDefined(self.loot_consume.var_cae2d35df1556d37)) {
    return function_19684e1d61f7748d(statename, self.loot_consume.var_cae2d35df1556d37);
  }
}

function private function_19684e1d61f7748d(statename, alias) {
  arcname = utility::function_18bf04f16702b9b2();
  assert(isDefined(arcname), "<dev string:x24>");
  animresult = archetypegetrandomalias(arcname, statename, alias);

  if(!isDefined(animresult)) {
    return;
  }

  return animresult;
}

function function_c8a1d87bb8a0a689(asmname, statename, params) {
  self._blackboard.var_38c9594200d0e862 = undefined;
  self.loot_consume.var_cae2d35df1556d37 = undefined;
  self function_786bb6aa1b76c7ee("is_consuming_loot", 0);

  if(isDefined(self.var_943ad14007148d84)) {
    self.var_943ad14007148d84--;

    if(self.var_943ad14007148d84 == 0) {
      utility::ent_flag_clear("going_to_or_loot_consuming_currently", 1);
    }
  }
}

function function_91d95d3298311c34(asmname, statename, params) {
  if(!function_1f11e7e593d93901(asmname, statename, params)) {
    return;
  }

  self endon(#"death");
  self endon(#"loot_target_cleared");
  self endon(#"hash_8cccb4a96e4f4e01");
  wait 0.7;
  self notify(#"hash_b53801316c4fc40b");
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  if(isDefined(var_154b4687e6fe3308)) {
    utility::function_7c10ea82c1e305b8("loot_consume", "consume");
    var_154b4687e6fe3308 utility::scriptable_clearparententity();
    var_6b53816b26b5fab4 = self.loot_consume.anchor;

    if(isDefined(var_6b53816b26b5fab4)) {
      var_ab093498d28f3140 = trace::create_item_contents();
      var_6b53816b26b5fab4.var_dcb854065ffb333f = var_154b4687e6fe3308.origin - utility::drop_to_ground(var_154b4687e6fe3308.origin, 0, -10, undefined, var_ab093498d28f3140);
      var_6b53816b26b5fab4.var_40bba9cb229b04e4 = (var_154b4687e6fe3308.angles[0], self.angles[1], var_154b4687e6fe3308.angles[2]);
      var_6b53816b26b5fab4.origin = self gettagorigin("tag_fx_loot");
      var_6b53816b26b5fab4.angles = self gettagangles("tag_fx_loot");

      if(!isDefined(var_154b4687e6fe3308.linkedparent) && isDefined(var_154b4687e6fe3308) && var_154b4687e6fe3308 isscriptableinstance()) {
        var_154b4687e6fe3308 utility::scriptable_setparententity(var_6b53816b26b5fab4);
      }

      var_6b53816b26b5fab4 linktoblendtotag(self, "tag_fx_loot", 0);
      var_6b53816b26b5fab4.loot = var_154b4687e6fe3308;
    }
  }
}

function function_7a7721f26907e432(asmname, statename, params) {
  self notify(#"hash_8cccb4a96e4f4e01");
  utility::function_7c10ea82c1e305b8("loot_consume", "off");
  var_6b53816b26b5fab4 = self.loot_consume.anchor;
  var_23dac274b3142819 = self.loot_consume.anchor.loot;
  var_33d8b1cee18e9205 = asm::asm_eventfired(asmname, "loot_consumed");
  var_21c3b67f1a74cd8e = self.var_5e0be30a5816a64d + (self.loot_consume.anchor.var_dcb854065ffb333f ?? (0, 0, 10));
  var_40bba9cb229b04e4 = self.loot_consume.anchor.var_40bba9cb229b04e4 ?? (0, self.angles[1], 0);

  if(isDefined(var_6b53816b26b5fab4)) {
    var_6b53816b26b5fab4 unlink();
    var_6b53816b26b5fab4.loot = undefined;
    var_6b53816b26b5fab4.var_dcb854065ffb333f = undefined;
    var_6b53816b26b5fab4.var_40bba9cb229b04e4 = undefined;
  }

  if(isDefined(var_23dac274b3142819)) {
    if(!var_33d8b1cee18e9205) {
      var_6b53816b26b5fab4.origin = var_21c3b67f1a74cd8e;
      var_6b53816b26b5fab4.angles = var_40bba9cb229b04e4;
      var_23dac274b3142819 endon(#"death");
      waitframe();
    }

    var_23dac274b3142819 utility::scriptable_clearparententity();

    if(!var_33d8b1cee18e9205) {
      var_23dac274b3142819 utility::callsharedfunc(#"item", #"hash_8c623dab98d6f709");
    }
  }
}

function function_1f11e7e593d93901(asmname, statename, params) {
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  if(!function_2d492483959b4965(var_154b4687e6fe3308)) {
    return false;
  }

  var_f1e3b653200d45b3 = vectornormalize2(self.origin - var_154b4687e6fe3308.origin);
  var_e54ccb710aa52172 = var_154b4687e6fe3308.origin + 18 * var_f1e3b653200d45b3;
  self.loot_consume.anchor.origin = (var_e54ccb710aa52172[0], var_e54ccb710aa52172[1], self.origin[2]);
  self._blackboard.var_38c9594200d0e862 = self.loot_consume.anchor;
  self orientmode("face point", var_154b4687e6fe3308.origin);
  return true;
}

function function_ced56dc08373f8a0(asmname, statename, params) {
  var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;

  if(!function_2d492483959b4965(var_154b4687e6fe3308)) {
    return;
  }

  self endon(#"death");
  self endon(#"loot_target_cleared");
  self endon(#"stop_loot_consume");
  val::set("loot_consume", "script_pushable", 0);
  val::set("loot_consume", "script_pushable_by_ai", 0);
  utility::function_7c10ea82c1e305b8("loot_consume", "consume");
  var_2c02b0437b7bde24 = self.loot_consume.var_13c956c6e1021248.var_2c02b0437b7bde24;
  thread function_b11de3c2e773054b(var_2c02b0437b7bde24);
  self function_786bb6aa1b76c7ee("is_consuming_loot", 1);

  if(var_2c02b0437b7bde24 > 0) {
    wait var_2c02b0437b7bde24;
  } else {
    waitframe();
  }

  asm::asm_fireevent(asmname, "loot_consumed");
}

function stop_loot_consume(asmname, statename, params) {
  self notify(#"stop_loot_consume");
  val::reset_all("loot_consume");
  utility::function_7c10ea82c1e305b8("loot_consume", "off");
}

function function_a435128a6e4129d7(asmname, statename, params) {
  if(isDefined(self.loot_consume) && isDefined(self.loot_consume.var_13c956c6e1021248)) {
    if(isDefined(self.loot_consume.var_13c956c6e1021248.var_871fa550cd6d4ba7)) {
      self.loot_consume.var_84e9820581ef030c += self.loot_consume.var_13c956c6e1021248.var_871fa550cd6d4ba7;
    }

    var_154b4687e6fe3308 = self.loot_consume.var_13c956c6e1021248.loot;
    callback::callback("on_loot_consumed", {
      #loot: var_154b4687e6fe3308
    });

    if(isDefined(var_154b4687e6fe3308)) {
      var_154b4687e6fe3308.var_8bb8a5f40b911466 = undefined;
      var_154b4687e6fe3308.var_415a014f98ba23de = 1;
      level utility::callsharedfunc(#"game", #"hash_46d169cc2f231f1b", var_154b4687e6fe3308);
    }

    namespace_5b17cb78d88b124c::function_4dfb06dcc4d8d032();
    return;
  }

  namespace_5b17cb78d88b124c::function_b28479ffb94894e4(0);
}

function private function_b11de3c2e773054b(var_2c02b0437b7bde24) {
  var_9977eb8c43617a5b = self gettagorigin("tag_fx_loot");
  var_e71d3ed2bcb80071 = spawnscriptable("scriptable_zombie_shade_loot_consume", var_9977eb8c43617a5b, (0, 0, 1));

  if(isDefined(var_e71d3ed2bcb80071) && isDefined(self.loot_consume.var_13c956c6e1021248.rarity)) {
    var_87b8900004ec4875 = 4;

    if(self.loot_consume.var_13c956c6e1021248.subtype == "ww") {
      var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_gold");
    } else {
      switch (self.loot_consume.var_13c956c6e1021248.rarity) {
        case 0:
          var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_white");
          break;
        case 1:
          var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_green");
          break;
        case 2:
          var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_blue");
          break;
        case 3:
          var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_purple");
          break;
        case 4:
          var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "rarity_orange");
          break;
      }
    }

    var_fc7a810cff8853cf = utility::waittill_any_in_array_or_timeout(["loot_target_cleared", "stop_loot_consume"], var_2c02b0437b7bde24);
    var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "off");

    if(var_fc7a810cff8853cf == "timeout") {
      if(self.loot_consume.var_13c956c6e1021248.subtype == "ww") {
        var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "large");
      } else {
        switch (self.loot_consume.var_13c956c6e1021248.rarity) {
          case 0:
            var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "medium");
            break;
          case 1:
            var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "medium");
            break;
          case 2:
            var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "medium");
            break;
          case 3:
            var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "medium");
            break;
          case 4:
            var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "large");
            break;
        }
      }

      wait var_87b8900004ec4875;
    }

    var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_rarity", "off");
    var_e71d3ed2bcb80071 setscriptablepartstate("loot_consume_size", "off");
    var_e71d3ed2bcb80071 freescriptable();
  }
}