/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_spawns.gsc
*********************************************/

#using scripts\autotests\autotests;

#namespace test_spawns;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_spawns.gsc", #"GP", &function_749fab9fb8e11de7, &setup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  var_1677fc3d920947c9 = ["NO ERROR", "SPAWN IN SOLID", "SPAWN FREE FLOATING", "SPAWN ON ENTITY", "MISSING TAC POINT"];

  str = "<dev string:x24>" + getxhashsourcename(level.gametypebundle.var_13262a698a5f782f.spawnpointkey) + "<dev string:x2d>";
  var_63a718d91714219d = autotests::function_36ed835262a19e53(str, level.var_c28a44c6d6f41080, "<dev string:x36>", 28);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_967b2dab53de0618 = 0;
  var_937bc97ee08ccbd9 = 0;

  foreach(spawns in level.var_c28a44c6d6f41080) {
    foreach(spawn in spawns) {
      if(spawn.error_code) {
        foreach(index, value in var_1677fc3d920947c9) {
          if(index &spawn.error_code) {
            str = "SPAWN ERROR (" + value + ") at " + spawn.origin;
            break;
          }
        }

        autotests::function_e50d1006e5d65c04(str, spawn.error_code, 0, "scripts/autotests/test_spawns.gsc", 49);
        var_937bc97ee08ccbd9++;
      }
    }

    var_967b2dab53de0618 += spawns.size;
  }

  var_470a3b4cf0272c64 = var_967b2dab53de0618 - var_937bc97ee08ccbd9;
  str = "Spawns status (fail/pass): (" + var_937bc97ee08ccbd9 + "/" + var_470a3b4cf0272c64 + ")";
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04(str, var_937bc97ee08ccbd9, 0, "scripts/autotests/test_spawns.gsc", 59);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}