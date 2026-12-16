/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78cb0feeb34404ec.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\status_effects\status_effects;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_16df19e2ab9ccb78;

function poison(durations, maxduration, var_cde40bd7709ac952, graceperiod, inflictor, var_75285b1df018599f) {
  if(utility::ent_flag("poison_effect_grace_period")) {
    return;
  }

  if(self.status_effects["poison"]) {
    s_poison_effect = self.status_effects["poison"][0];
  }

  if(s_poison_effect) {
    if(isDefined(s_poison_effect.end_time) && isDefined(s_poison_effect.durations) && isDefined(s_poison_effect.var_8114f7a539248a1) && isDefined(s_poison_effect.var_bdc4b2eb823f5f77) && isDefined(s_poison_effect.var_2ca1cd018ecc2b85)) {
      if(s_poison_effect.var_2ca1cd018ecc2b85 < s_poison_effect.var_8114f7a539248a1) {
        increase = s_poison_effect.var_bdc4b2eb823f5f77;

        if(s_poison_effect.var_2ca1cd018ecc2b85 + increase > s_poison_effect.var_8114f7a539248a1) {
          increase = s_poison_effect.var_8114f7a539248a1 - s_poison_effect.var_2ca1cd018ecc2b85;
        }

        s_poison_effect.var_2ca1cd018ecc2b85 += increase;
        s_poison_effect.end_time += utility::function_4b74c15943231980(increase);
      }
    }

    return;
  }

  poison_effect = status_effects::function_93edde8d0fe48bb6("poison", durations, undefined, &function_9d1a0f3edd4823df, &function_a3534ca6141ce78);
  poison_effect.inflictor = inflictor;
  poison_effect.var_8114f7a539248a1 = maxduration;
  poison_effect.var_bdc4b2eb823f5f77 = var_cde40bd7709ac952;
  poison_effect.var_2ca1cd018ecc2b85 = durations;
  poison_effect.screenfx = var_75285b1df018599f;
  poison_effect.var_5d68017a61bd7d32 = graceperiod;
  return status_effects::function_3747671c47b03216(poison_effect);
}

function private function_9d1a0f3edd4823df(s_poison_effect) {
  if(isalive(self) && isDefined(s_poison_effect)) {
    utility::ent_flag_set("poison_effect");
    val::set("poison", "supers", 0);
    callback::callback("s_poison_effect", s_poison_effect);

    if(isPlayer(self)) {
      if(isDefined(s_poison_effect.screenfx)) {
        utility::callsharedfunc(#"fullscreenfx", #"hash_382df7654f0561bd", {
          #postfxbundlename: s_poison_effect.screenfx
        }, 1, 1);
      }

      thread function_3ff98d365fce2130(s_poison_effect.var_2ca1cd018ecc2b85);
    }
  }
}

function private function_3ff98d365fce2130(duration) {
  self notify("9d4e183aff01aa7b");
  self endon("9d4e183aff01aa7b");

  if(isPlayer(self)) {
    if(self getscriptablehaspart("poison_vfx")) {
      self setscriptablepartstate("poison_vfx", "off", 0);
      waitframe();
    }
  }
}

function private function_a3534ca6141ce78(s_poison_effect) {
  utility::ent_flag_clear("poison_effect");
  val::reset("poison", "supers");

  if(isPlayer(self)) {
    if(isDefined(s_poison_effect.screenfx)) {
      utility::callsharedfunc(#"fullscreenfx", #"hash_494b07757cd511a5", {
        #postfxbundlename: s_poison_effect.screenfx
      });
    }

    if(self getscriptablehaspart("poison_vfx")) {
      self setscriptablepartstate("poison_vfx", "off", 0);
    }
  }

  if(s_poison_effect.var_5d68017a61bd7d32 > 0 && isalive(self)) {
    thread function_f3150e29540502d3(s_poison_effect.var_5d68017a61bd7d32);
  }

  if(!isalive(self) && utility::ent_flag("poison_effect_grace_period")) {
    utility::ent_flag_clear("poison_effect_grace_period");
  }
}

function private function_f3150e29540502d3(var_5d68017a61bd7d32) {
  self notify("93be8c54e0a4511c");
  self endon("93be8c54e0a4511c");
  self endon(#"death_or_disconnect");
  utility::ent_flag_set("poison_effect_grace_period");
  utility::ent_flag_clear_delayed("poison_effect_grace_period", var_5d68017a61bd7d32);
}