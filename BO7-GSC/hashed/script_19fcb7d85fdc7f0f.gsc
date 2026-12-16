/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19fcb7d85fdc7f0f.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_44acfd2c9666404b;

function function_2f6d38d0a0c29f62() {
  if(utility::flag("deathworm_audio")) {
    return;
  }

  utility::flag_set("deathworm_audio");
  function_d7d2a215fff6d088("vox_ai_deathworm_headbanger_bite", "vox_ai_deathworm_headbanger_bite", 5);
  function_d7d2a215fff6d088("vox_ai_deathworm_pain", "vox_ai_deathworm_pain", 4.6, 1);
  function_d7d2a215fff6d088("vox_ai_deathworm_beam", "vox_ai_deathworm_beam", 6);
  function_d7d2a215fff6d088("vox_ai_deathworm_beam_outro", "vox_ai_deathworm_beam_outro", 3.5);
  function_d7d2a215fff6d088("vox_ai_deathworm_death", "vox_ai_deathworm_death", 5, 1);
  function_d7d2a215fff6d088("vox_ai_deathworm_tunnel", "vox_ai_deathworm_tunnel", 3.6);
  function_d7d2a215fff6d088("vox_ai_deathworm_spittle", "vox_ai_deathworm_spittle", 5.8);
  function_d7d2a215fff6d088("vox_ai_deathworm_spawner", "vox_ai_deathworm_spawner", 7.6);
  function_d7d2a215fff6d088("vox_ai_deathworm_idle", "vox_ai_deathworm_idle", 4.5);
  function_d7d2a215fff6d088("vox_ai_deathworm_idle_pre", "vox_ai_deathworm_idle_pre", 2);
  function_d7d2a215fff6d088("vox_ai_deathworm_roar_short", "vox_ai_deathworm_roar_short", 3.4);
  function_d7d2a215fff6d088("vox_ai_deathworm_headbanger_roar", "vox_ai_deathworm_headbanger_roar", 3.4);
  function_d7d2a215fff6d088("vox_ai_deathworm_bite", "vox_ai_deathworm_bite", 9.7);
  function_d7d2a215fff6d088("vox_ai_deathworm_bite_fast", "vox_ai_deathworm_bite_fast", 5);
  function_d7d2a215fff6d088("vox_ai_deathworm_emerge", "vox_ai_deathworm_emerge", 5.1);
  function_d7d2a215fff6d088("vox_ai_deathworm_bite_short", "vox_ai_deathworm_bite_short", 3);
  function_d7d2a215fff6d088("vox_ai_deathworm_bite_long", "vox_ai_deathworm_bite_long", 4);
  function_d7d2a215fff6d088("vox_ai_deathworm_shark_bite", "vox_ai_deathworm_shark_bite", 4.6);
}

function function_72a2a4830f0feb2c() {
  self.var_b2ad1e9d78432fca = &function_8ce3b5eec35735a9;
  self.var_f0f9dddeb59fc7c9 = [];
}

function private function_8ce3b5eec35735a9(event) {
  if(!isDefined(self)) {
    return;
  }

  if(!isDefined(level.var_3f81e25c84a064a8)) {
    return;
  }

  var_ef1f0d3ceff86400 = level.var_3f81e25c84a064a8[event];

  if(!isDefined(var_ef1f0d3ceff86400)) {
    return;
  }

  scriptable_part = var_ef1f0d3ceff86400.scriptable_part;
  var_78d2051e49f3d432 = var_ef1f0d3ceff86400.var_78d2051e49f3d432;
  var_4e3f1dc11e6ad959 = var_ef1f0d3ceff86400.var_4e3f1dc11e6ad959;
  thread function_ad4f92129141f574(scriptable_part, var_78d2051e49f3d432, var_4e3f1dc11e6ad959);
}

function function_ad4f92129141f574(scriptable_part, var_78d2051e49f3d432, var_4e3f1dc11e6ad959) {
  self endon(#"death");

  if(self isscriptable()) {
    if(self getscriptablepartstate("base") == "off") {
      return;
    }

    if(var_4e3f1dc11e6ad959) {
      if(self getscriptablehaspart(scriptable_part)) {
        self setscriptablepartstate(scriptable_part, "on");
        self.var_f0f9dddeb59fc7c9[self.var_f0f9dddeb59fc7c9.size] = scriptable_part;
        thread function_27ebc59ea302022e(var_78d2051e49f3d432, scriptable_part);
      }

      foreach(var_212181f87f1ba4a3 in self.var_f0f9dddeb59fc7c9) {
        if(var_212181f87f1ba4a3 != scriptable_part) {
          self notify("stop" + var_212181f87f1ba4a3);
          function_c8df53128f4f380e(var_212181f87f1ba4a3);
          waitframe();
        }
      }

      return;
    } else if(self.var_f0f9dddeb59fc7c9.size > 1) {
      foreach(var_212181f87f1ba4a3 in self.var_f0f9dddeb59fc7c9) {
        if(var_212181f87f1ba4a3 == scriptable_part) {
          self notify("stop" + scriptable_part);
          function_c8df53128f4f380e(scriptable_part);
          waitframe();
        }
      }
    }

    if(self getscriptablehaspart(scriptable_part) && self getscriptablepartstate(scriptable_part) != "on") {
      utility::function_32b24db3127bff40(scriptable_part, "on");
      self.var_f0f9dddeb59fc7c9[self.var_f0f9dddeb59fc7c9.size] = scriptable_part;
      thread function_27ebc59ea302022e(var_78d2051e49f3d432, scriptable_part);
    }
  }
}

function function_27ebc59ea302022e(var_78d2051e49f3d432, scriptable_part) {
  self endon(#"death");
  self endon(#"hash_65974dfd01352ee7");
  self endon("stop" + scriptable_part);
  wait var_78d2051e49f3d432;
  function_c8df53128f4f380e(scriptable_part);
}

function function_c8df53128f4f380e(scriptable_part) {
  if(self isscriptable()) {
    if(self getscriptablehaspart(scriptable_part) && self getscriptablepartstate(scriptable_part) != "off") {
      utility::function_32b24db3127bff40(scriptable_part, "off");
      self.var_f0f9dddeb59fc7c9 = arrayremove(self.var_f0f9dddeb59fc7c9, scriptable_part);
    }
  }
}

function function_d7d2a215fff6d088(event, scriptable_part, var_78d2051e49f3d432, var_4e3f1dc11e6ad959) {
  if(!isDefined(level.var_3f81e25c84a064a8)) {
    level.var_3f81e25c84a064a8 = [];
  }

  state = spawnStruct();
  state.scriptable_part = scriptable_part;
  state.var_78d2051e49f3d432 = var_78d2051e49f3d432;
  state.var_4e3f1dc11e6ad959 = var_4e3f1dc11e6ad959 ?? 0;
  level.var_3f81e25c84a064a8[event] = state;
}