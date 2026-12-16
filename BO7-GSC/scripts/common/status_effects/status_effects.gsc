/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\status_effects\status_effects.gsc
************************************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace status_effects;

function function_36719164038cc9ce() {
  level thread function_2d62b50dfc05b9b9();

  utility::registersharedfunc(#"status_effects", #"hash_5a9731327b5c2a13", &function_dfbbd41120ea8eca);
  utility::registersharedfunc(#"status_effects", #"hash_91e247f23b28ce36", &function_7ce691f9a36ea8a1);
}

function function_dfbbd41120ea8eca(var_749345f344f55b77) {
  if(!isDefined(level.var_78d4983161fad819)) {
    level.var_78d4983161fad819 = [];
  }

  level.var_78d4983161fad819 = arraycombineunique(level.var_78d4983161fad819, [var_749345f344f55b77]);
}

function function_7ce691f9a36ea8a1(var_749345f344f55b77) {
  if(!isDefined(level.var_78d4983161fad819)) {
    level.var_78d4983161fad819 = [];
  }

  level.var_78d4983161fad819 = arrayremove(level.var_78d4983161fad819, var_749345f344f55b77);
}

function function_98e705c3c729bbbc(var_721a3ba8345b9108, var_c497c441f40d363a = 0) {
  if(isDefined(self.status_effects[var_721a3ba8345b9108]) && self.status_effects[var_721a3ba8345b9108].size > 0) {
    return true;
  }

  if(var_c497c441f40d363a) {
    return (isDefined(self.var_bf11856f2e1cd584[var_721a3ba8345b9108]) && self.var_bf11856f2e1cd584[var_721a3ba8345b9108].size > 0);
  }

  return false;
}

function function_e947cf9a9f176b2e(var_721a3ba8345b9108, var_749345f344f55b77) {
  if(isDefined(self.status_effects[var_721a3ba8345b9108])) {
    foreach(status in self.status_effects[var_721a3ba8345b9108]) {
      if(status.var_749345f344f55b77 === var_749345f344f55b77) {
        return true;
      }
    }
  }

  return false;
}

function function_fa35fc2723e956eb(var_721a3ba8345b9108, effect_id, var_c497c441f40d363a = 0) {
  assert(isstring(effect_id), "<dev string:x24>");

  if(!function_98e705c3c729bbbc(var_721a3ba8345b9108, var_c497c441f40d363a)) {
    return false;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects[var_721a3ba8345b9108]) {
    if(effect_id === var_c6321cb8cd32b6a0.unique_id) {
      return true;
    }
  }

  if(var_c497c441f40d363a) {
    foreach(var_bf1294af43e0e559 in self.var_bf11856f2e1cd584[var_721a3ba8345b9108]) {
      if(effect_id === var_bf1294af43e0e559.unique_id) {
        return true;
      }
    }
  }

  return false;
}

function function_a541569a5cf7126b(var_721a3ba8345b9108, effect_id, duration) {
  assert(isstring(effect_id), "<dev string:x24>");

  if(!function_98e705c3c729bbbc(var_721a3ba8345b9108)) {
    return;
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects[var_721a3ba8345b9108]) {
    if(effect_id === var_c6321cb8cd32b6a0.unique_id) {
      time_left = var_c6321cb8cd32b6a0.end_time - gettime();
      var_c6321cb8cd32b6a0.end_time = gettime() + max(time_left, utility::function_4b74c15943231980(duration));
    }
  }
}

function function_93edde8d0fe48bb6(var_721a3ba8345b9108, durations, unique_id, start_func, end_func, var_749345f344f55b77, cooldowns) {
  var_c49e50eb54d3a7a9 = spawnStruct();
  var_c49e50eb54d3a7a9.var_721a3ba8345b9108 = var_721a3ba8345b9108;
  var_c49e50eb54d3a7a9.unique_id = unique_id;
  var_c49e50eb54d3a7a9.durations = durations;
  var_c49e50eb54d3a7a9.start_func = start_func;
  var_c49e50eb54d3a7a9.end_func = end_func;
  var_c49e50eb54d3a7a9.end_time = gettime() + utility::function_4b74c15943231980(var_c49e50eb54d3a7a9.durations);
  var_c49e50eb54d3a7a9.var_efcde2142240af7 = 0;
  var_c49e50eb54d3a7a9.var_749345f344f55b77 = var_749345f344f55b77;
  var_c49e50eb54d3a7a9.cooldowns = cooldowns;
  return var_c49e50eb54d3a7a9;
}

function function_3747671c47b03216(effect) {
  assert(isalive(self), "<dev string:x41>");

  if(!isDefined(self.status_effects)) {
    self.status_effects = [];
  }

  if(!isDefined(self.status_effects[effect.var_721a3ba8345b9108])) {
    self.status_effects[effect.var_721a3ba8345b9108] = [];
  }

  if(self.var_bf11856f2e1cd584[effect.var_721a3ba8345b9108] && self.var_bf11856f2e1cd584[effect.var_721a3ba8345b9108].size > 0) {
    if(effect.unique_id) {
      foreach(var_bf1294af43e0e559 in self.var_bf11856f2e1cd584[effect.var_721a3ba8345b9108]) {
        if(var_bf1294af43e0e559.unique_id == effect.unique_id) {
          return false;
        }
      }
    } else {
      return false;
    }
  }

  foreach(var_c6321cb8cd32b6a0 in self.status_effects[effect.var_721a3ba8345b9108]) {
    if(var_c6321cb8cd32b6a0.cooldowns > 0) {
      if(!effect.unique_id || var_c6321cb8cd32b6a0.unique_id == effect.unique_id) {
        return false;
      }
    }
  }

  if(isDefined(effect.unique_id)) {
    foreach(var_c6321cb8cd32b6a0 in self.status_effects[effect.var_721a3ba8345b9108]) {
      if(effect.unique_id == var_c6321cb8cd32b6a0.unique_id) {
        var_c6321cb8cd32b6a0.var_efcde2142240af7 = 1;
      }
    }
  }

  self.status_effects[effect.var_721a3ba8345b9108][self.status_effects[effect.var_721a3ba8345b9108].size] = effect;

  if(isDefined(effect.start_func)) {
    self[[effect.start_func]](effect);
  }

  if(isDefined(self)) {
    thread function_dd4701950a3f56f5();
  }

  return true;
}

function private function_dd4701950a3f56f5() {
  self notify(#"hash_69b8b2d378fc730d");
  self endon(#"hash_69b8b2d378fc730d");
  self endon(#"disconnect");

  if(!isDefined(self) || !isDefined(self.status_effects)) {
    println("<dev string:x91>");
    return;
  }

  if(!isDefined(self.var_bf11856f2e1cd584)) {
    self.var_bf11856f2e1cd584 = [];
  }

  if(isPlayer(self)) {
    if(!callback::exists(#"player_death", &function_d4ab436c2953fc33)) {
      callback::add(#"player_death", &function_d4ab436c2953fc33);
    }
  } else if(isai(self)) {
    if(!callback::exists(#"on_ai_killed", &function_d4ab436c2953fc33)) {
      callback::add(#"on_ai_killed", &function_d4ab436c2953fc33);
    }
  }

  var_38b5f44f1eb591b = self.status_effects.size;

  while(isDefined(self) && var_38b5f44f1eb591b > 0 && (isalive(self) || self.inlaststand)) {
    now = gettime();
    var_e47d2bf8292dea9a = [];

    foreach(var_721a3ba8345b9108, effects in self.var_bf11856f2e1cd584) {
      var_87564546d9865fb5 = [];

      foreach(effect in effects) {
        if(now < effect.var_a7368d134a1f0e4f) {
          var_87564546d9865fb5[var_87564546d9865fb5.size] = effect;
        }
      }

      self.var_bf11856f2e1cd584[var_721a3ba8345b9108] = var_87564546d9865fb5;
    }

    if(isDefined(self.status_effects)) {
      foreach(var_721a3ba8345b9108, effects in self.status_effects) {
        var_12ebfd6b46881209 = [];

        foreach(effect in effects) {
          if(effect.var_efcde2142240af7) {
            var_e47d2bf8292dea9a[var_e47d2bf8292dea9a.size] = effect;
            continue;
          }

          if(level.var_78d4983161fad819 && arraycontains(level.var_78d4983161fad819, effect.var_749345f344f55b77)) {
            var_12ebfd6b46881209[var_12ebfd6b46881209.size] = effect;
            continue;
          }

          if(effect.durations < -1) {
            var_12ebfd6b46881209[var_12ebfd6b46881209.size] = effect;
            continue;
          }

          if(now < effect.end_time) {
            var_12ebfd6b46881209[var_12ebfd6b46881209.size] = effect;
            continue;
          }

          if(effect.cooldowns > 0) {
            effect.var_a7368d134a1f0e4f = now + utility::function_4b74c15943231980(effect.cooldowns);

            if(!isDefined(self.var_bf11856f2e1cd584[var_721a3ba8345b9108])) {
              self.var_bf11856f2e1cd584[var_721a3ba8345b9108] = [];
            }

            self.var_bf11856f2e1cd584[var_721a3ba8345b9108][self.var_bf11856f2e1cd584[var_721a3ba8345b9108].size] = effect;
          }

          var_e47d2bf8292dea9a[var_e47d2bf8292dea9a.size] = effect;
        }

        self.status_effects[var_721a3ba8345b9108] = var_12ebfd6b46881209;
      }
    }

    foreach(effect in var_e47d2bf8292dea9a) {
      function_3753f3428c9ec551(effect);
    }

    if(isDefined(self.status_effects) && isDefined(self.status_effects.size)) {
      var_38b5f44f1eb591b = self.status_effects.size;
    } else {
      var_38b5f44f1eb591b = 0;
    }

    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  if(isPlayer(self)) {
    callback::remove(#"player_death", &function_d4ab436c2953fc33);
    return;
  }

  if(isai(self)) {
    callback::remove(#"on_ai_killed", &function_d4ab436c2953fc33);
  }
}

function private function_3753f3428c9ec551(effect) {
  if(isDefined(effect.end_func)) {
    self[[effect.end_func]](effect);
  }
}

function private function_d4ab436c2953fc33(params) {
  function_4306f85454d862ba();
}

function function_4306f85454d862ba() {
  if(!self.status_effects) {
    return;
  }

  foreach(key, effects in self.status_effects) {
    self.status_effects[key] = [];

    foreach(effect in effects) {
      thread function_3753f3428c9ec551(effect);
    }
  }
}

function private function_2d62b50dfc05b9b9() {
  level endon(#"game_ended");

  while(true) {
    entity_num = getdvarint(@ "hash_f429fe6098c1896a", -1);
    entity = getentbynum(entity_num);

    if(isDefined(entity)) {
      now = gettime();
      print_x = 400;
      print_y = 300;
      printtoscreen2d(print_x, print_y, "<dev string:xbf>");

      if(isDefined(entity.status_effects)) {
        foreach(var_721a3ba8345b9108, effects in entity.status_effects) {
          if(effects.size == 0) {
            continue;
          }

          var_ef9f33a98df048f8 = [];
          var_68d5c64e3eb8bc82 = 0;

          foreach(effect in effects) {
            var_7ca3989f860d14f0 = effect.end_time - now;

            if(var_7ca3989f860d14f0 > var_68d5c64e3eb8bc82) {
              var_68d5c64e3eb8bc82 = var_7ca3989f860d14f0;
            }

            if(isDefined(effect.unique_id)) {
              var_ef9f33a98df048f8 = arraycombineunique(var_ef9f33a98df048f8, [effect.unique_id]);
            }
          }

          print_y += 20;
          var_4110413779d8ceb1 = var_721a3ba8345b9108 + "<dev string:xce>" + effects.size + "<dev string:xd1>" + utility::function_6f5d2e1f1ff70482(var_68d5c64e3eb8bc82) + "<dev string:xd4>";
          printtoscreen2d(print_x, print_y, var_4110413779d8ceb1);

          foreach(id in var_ef9f33a98df048f8) {
            print_y += 20;
            printtoscreen2d(print_x + 10, print_y, id);
          }
        }
      }

      print_y += 20;
      printtoscreen2d(print_x, print_y, "<dev string:xd6>");

      if(isDefined(entity.var_bf11856f2e1cd584)) {
        foreach(var_721a3ba8345b9108, effects in entity.var_bf11856f2e1cd584) {
          if(effects.size == 0) {
            continue;
          }

          var_68d5c64e3eb8bc82 = 0;

          foreach(effect in effects) {
            var_7ca3989f860d14f0 = effect.var_a7368d134a1f0e4f - now;

            if(var_7ca3989f860d14f0 > var_68d5c64e3eb8bc82) {
              var_68d5c64e3eb8bc82 = var_7ca3989f860d14f0;
            }
          }

          print_y += 20;
          var_4110413779d8ceb1 = var_721a3ba8345b9108 + "<dev string:xce>" + effects.size + "<dev string:xd1>" + utility::function_6f5d2e1f1ff70482(var_68d5c64e3eb8bc82) + "<dev string:xd4>";
          printtoscreen2d(print_x, print_y, var_4110413779d8ceb1);
        }
      }
    }

    waitframe();
  }
}

# /