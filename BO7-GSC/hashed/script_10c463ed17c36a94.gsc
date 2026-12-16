/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10c463ed17c36a94.gsc
**********************************************/

#using script_747a3e7e01d497c7;
#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\metabone;
#using scripts\common\utility;

#namespace namespace_eafdfed25a469c69;

function autoexec main() {
  var_fb56e56d94279338 = "zombie_aeon";
  metabone::function_cd947f1a3391c065(var_fb56e56d94279338, &on_metabone_destroyed);
}

function function_d9268321c44a9d50() {
  settings = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  self.var_c30ec14f0014fa87 = ["weakpoint1", "weakpoint2", "weakpoint3", "weakpoint4", "weakpoint5", "weakpoint6", "weakpoint7", "weakpoint8", "weakpoint9"];
  self.var_7c869460b9ff527 = [];

  foreach(weakpoint in self.var_c30ec14f0014fa87) {
    self.var_7c869460b9ff527[weakpoint] = "hidden";
  }

  self.var_dabf7ef272768947 = settings.var_c88f725d920e98e5;
  self.var_6dc4baee3d752f46 = [];

  if(isDefined(self.var_dabf7ef272768947)) {
    foreach(weakpoint in self.var_c30ec14f0014fa87) {
      tag = "tag_" + weakpoint;
      tag_pos = self gettagorigin(tag);
      ping = utility::spawn_model(self.var_dabf7ef272768947, tag_pos, (0, 0, 0));
      ping linkTo(self, tag);
      self.var_6dc4baee3d752f46[weakpoint] = ping;
    }
  }

  function_dd30667d3a49ba9();
  callback::add("health_regenerated", &function_de995474acab5265);
}

function function_dd30667d3a49ba9() {
  self.var_d2ad52f5a966ec25 = [];
  self.var_d2ad52f5a966ec25[0] = [];
  self.var_d2ad52f5a966ec25[1] = [];
  self.var_d2ad52f5a966ec25[2] = [];
  var_985f17fd3cde764a = [];
  center = self.origin;

  foreach(weakpoint in self.var_c30ec14f0014fa87) {
    tag = "tag_" + weakpoint;
    var_eadc135bec5c51f0 = self gettagorigin(tag);
    dir = var_eadc135bec5c51f0 - center;
    dir = (dir[0], dir[1], 0);

    if(length(dir) < 1) {
      yaw = 0;
    } else {
      yaw = vectortoangles(vectorNormalize(dir))[1];
    }

    if(yaw < 0) {
      yaw += 360;
    }

    entry = spawnStruct();
    entry.name = weakpoint;
    entry.yaw = yaw;
    var_985f17fd3cde764a[var_985f17fd3cde764a.size] = entry;
  }

  for(i = 0; i < var_985f17fd3cde764a.size - 1; i++) {
    for(j = i + 1; j < var_985f17fd3cde764a.size; j++) {
      if(var_985f17fd3cde764a[j].yaw < var_985f17fd3cde764a[i].yaw) {
        temp = var_985f17fd3cde764a[i];
        var_985f17fd3cde764a[i] = var_985f17fd3cde764a[j];
        var_985f17fd3cde764a[j] = temp;
      }
    }
  }

  remaining = var_985f17fd3cde764a;

  for(var_e9a3cbd3004be68d = 0; var_e9a3cbd3004be68d < 3; var_e9a3cbd3004be68d++) {
    if(remaining.size < 3) {
      foreach(entry in remaining) {
        self.var_d2ad52f5a966ec25[var_e9a3cbd3004be68d][self.var_d2ad52f5a966ec25[var_e9a3cbd3004be68d].size] = entry.name;
      }

      break;
    }

    var_4adc105210c8b9c3 = [];
    var_f3b81be2374e1a9e = 999999;

    for(i = 0; i <= remaining.size - 3; i++) {
      spread = remaining[i + 2].yaw - remaining[i].yaw;

      if(i == 0 && remaining.size >= 3) {
        var_144e2a5119176cb0 = 360 - remaining[remaining.size - 1].yaw + remaining[1].yaw;

        if(var_144e2a5119176cb0 < spread) {
          spread = var_144e2a5119176cb0;
        }
      }

      if(spread < var_f3b81be2374e1a9e) {
        var_f3b81be2374e1a9e = spread;
        var_4adc105210c8b9c3 = [remaining[i], remaining[i + 1], remaining[i + 2]];
      }
    }

    foreach(entry in var_4adc105210c8b9c3) {
      self.var_d2ad52f5a966ec25[var_e9a3cbd3004be68d][self.var_d2ad52f5a966ec25[var_e9a3cbd3004be68d].size] = entry.name;
    }

    var_6ca0a9e25f20c07 = [];

    foreach(entry in remaining) {
      var_83a43d2af5e6682b = 0;

      foreach(var_8d62e4ef732a2639 in var_4adc105210c8b9c3) {
        if(entry.name == var_8d62e4ef732a2639.name) {
          var_83a43d2af5e6682b = 1;
          break;
        }
      }

      if(!var_83a43d2af5e6682b) {
        var_6ca0a9e25f20c07[var_6ca0a9e25f20c07.size] = entry;
      }
    }

    remaining = var_6ca0a9e25f20c07;
  }
}

function function_a667a064d7eb15ff(var_b0e23ec528cdbab5) {
  foreach(var_69cfd338aada538e in self.var_c30ec14f0014fa87) {
    metabone::function_169ab69956ed127(var_69cfd338aada538e, 1);
  }
}

function function_dc9f50c17f958a22(metabone_name) {
  var_20e9f99640b1dc07 = arraycontains(self.var_c30ec14f0014fa87, metabone_name);

  if(var_20e9f99640b1dc07) {
    return (self.var_7c869460b9ff527[metabone_name] == "exposed");
  }

  return false;
}

function function_3018e490aaf0d38a(metabone_name) {
  var_20e9f99640b1dc07 = arraycontains(self.var_c30ec14f0014fa87, metabone_name);

  if(var_20e9f99640b1dc07) {
    return (self.var_7c869460b9ff527[metabone_name] == "hidden");
  }

  return false;
}

function function_53205c85c44537e7(var_b0e23ec528cdbab5) {
  var_518584b6d494c854 = [];

  foreach(weakpoint in var_b0e23ec528cdbab5.var_c30ec14f0014fa87) {
    if(var_b0e23ec528cdbab5.var_7c869460b9ff527[weakpoint] == "hidden") {
      var_518584b6d494c854[var_518584b6d494c854.size] = weakpoint;
    }
  }

  return var_518584b6d494c854;
}

function function_cfc93042d2392cba(var_b0e23ec528cdbab5) {
  var_9bf391f573126d13 = [];

  foreach(weakpoint in var_b0e23ec528cdbab5.var_c30ec14f0014fa87) {
    if(var_b0e23ec528cdbab5.var_7c869460b9ff527[weakpoint] == "hidden" || var_b0e23ec528cdbab5.var_7c869460b9ff527[weakpoint] == "exposed") {
      var_9bf391f573126d13[var_9bf391f573126d13.size] = weakpoint;
    }
  }

  return var_9bf391f573126d13;
}

function function_642236b263d675d5(var_b0e23ec528cdbab5) {
  var_96598aaf15ecf034 = [];

  foreach(weakpoint in var_b0e23ec528cdbab5.var_c30ec14f0014fa87) {
    if(var_b0e23ec528cdbab5.var_7c869460b9ff527[weakpoint] == "exposed") {
      var_96598aaf15ecf034[var_96598aaf15ecf034.size] = weakpoint;
    }
  }

  return var_96598aaf15ecf034;
}

function function_4e25f3fc2f1664f0(var_b0e23ec528cdbab5, var_69cfd338aada538e) {
  var_b0e23ec528cdbab5.var_7c869460b9ff527[var_69cfd338aada538e] = "exposed";
  var_b0e23ec528cdbab5 metabone::set_metabone_state(var_69cfd338aada538e, "exposed");
  var_b0e23ec528cdbab5 metabone::function_169ab69956ed127(var_69cfd338aada538e, 1);
  var_b0e23ec528cdbab5 utility::function_7c10ea82c1e305b8(var_69cfd338aada538e, "exposed");

  if(isDefined(var_b0e23ec528cdbab5.var_6dc4baee3d752f46[var_69cfd338aada538e])) {
    var_b0e23ec528cdbab5.var_6dc4baee3d752f46[var_69cfd338aada538e] setscriptablepartstate("base", "on");
  }
}

function function_351c63ac6de217fe(var_b0e23ec528cdbab5, count, delay) {
  var_b0e23ec528cdbab5 endon(#"death");
  var_b0e23ec528cdbab5.var_d6659fe7f64c3240 = [];
  max_iterations = count * 3;
  iterations = 0;

  for(var_e9a3cbd3004be68d = 0; var_b0e23ec528cdbab5.var_d6659fe7f64c3240.size < count && iterations < max_iterations; var_e9a3cbd3004be68d = (var_e9a3cbd3004be68d + 1) % 3) {
    iterations++;
    group_hidden = [];

    foreach(var_3c961a0682c21601 in var_b0e23ec528cdbab5.var_d2ad52f5a966ec25[var_e9a3cbd3004be68d]) {
      if(var_b0e23ec528cdbab5.var_7c869460b9ff527[var_3c961a0682c21601] == "hidden") {
        group_hidden[group_hidden.size] = var_3c961a0682c21601;
      }
    }

    if(group_hidden.size > 0) {
      group_hidden = utility::array_randomize(group_hidden);
      weakpoint = group_hidden[0];
      function_4e25f3fc2f1664f0(var_b0e23ec528cdbab5, weakpoint);
      var_b0e23ec528cdbab5.var_d6659fe7f64c3240[var_b0e23ec528cdbab5.var_d6659fe7f64c3240.size] = weakpoint;

      if(delay) {
        wait delay;
      }
    }
  }

  return var_b0e23ec528cdbab5.var_d6659fe7f64c3240;
}

function function_2b197c8d18e2a270(var_b0e23ec528cdbab5) {
  return var_b0e23ec528cdbab5.var_c30ec14f0014fa87;
}

function function_8b02ad4fd6b45d4c(weakpoint) {
  return "tag_" + weakpoint;
}

function function_43f0fc6deb33b06c(var_b0e23ec528cdbab5, disabled) {
  if(disabled) {
    var_9bf391f573126d13 = function_cfc93042d2392cba(var_b0e23ec528cdbab5);
    var_b0e23ec528cdbab5.var_b088f338327474c5 = var_9bf391f573126d13;

    foreach(weakpoint in var_9bf391f573126d13) {
      var_b0e23ec528cdbab5 metabone::function_169ab69956ed127(weakpoint, 0);

      if(var_b0e23ec528cdbab5 function_dc9f50c17f958a22(weakpoint)) {
        var_b0e23ec528cdbab5 utility::function_7c10ea82c1e305b8(weakpoint, "exposed_none");
      }
    }

    return;
  }

  if(var_b0e23ec528cdbab5.var_b088f338327474c5) {
    foreach(weakpoint in var_b0e23ec528cdbab5.var_b088f338327474c5) {
      var_b0e23ec528cdbab5 metabone::function_169ab69956ed127(weakpoint, 1);

      if(var_b0e23ec528cdbab5 function_dc9f50c17f958a22(weakpoint)) {
        var_b0e23ec528cdbab5 utility::function_7c10ea82c1e305b8(weakpoint, "exposed");
      }
    }

    var_b0e23ec528cdbab5.var_b088f338327474c5 = undefined;
  }
}

function function_7fdafa1b5338fc8e(var_b0e23ec528cdbab5) {
  var_9bf391f573126d13 = function_cfc93042d2392cba(var_b0e23ec528cdbab5);
  var_9bf391f573126d13 = utility::array_randomize(var_9bf391f573126d13);

  foreach(weakpoint in var_9bf391f573126d13) {
    var_b0e23ec528cdbab5 metabone::destroy_metabone(weakpoint);
    var_b0e23ec528cdbab5 utility::function_7c10ea82c1e305b8(weakpoint, "destroyed");
    wait randomfloatrange(0.2, 0.3);
  }
}

function function_54ad3980e4eebee7(var_b0e23ec528cdbab5) {
  var_9bf391f573126d13 = function_642236b263d675d5(var_b0e23ec528cdbab5);
  var_9bf391f573126d13 = utility::array_randomize(var_9bf391f573126d13);

  foreach(weakpoint in var_9bf391f573126d13) {
    var_b0e23ec528cdbab5 metabone::destroy_metabone(weakpoint);
    var_b0e23ec528cdbab5 utility::function_7c10ea82c1e305b8(weakpoint, "destroyed");
    wait randomfloatrange(0.2, 0.3);
  }
}

function private on_metabone_destroyed(params) {
  metabone_name = params.metabone_name;
  var_20e9f99640b1dc07 = arraycontains(self.var_c30ec14f0014fa87, metabone_name);
  var_52839237459c1395 = metabone::function_81906360882441d4(metabone_name);
  new_state = "destroyed";

  if(var_20e9f99640b1dc07 && var_52839237459c1395 == "hidden" && !utility::ent_flag("marked_for_death")) {
    new_state = "exposed";
  }

  if(var_20e9f99640b1dc07) {
    self.var_d8c9e89e2a95806 = params.eattacker;
    utility::ent_flag_set("weakpoint_state_recently_changed");
    thread utility::ent_flag_clear_delayed("weakpoint_state_recently_changed", 4);
  }

  if(self getscriptablehaspart(metabone_name)) {
    self setscriptablepartstate(metabone_name, new_state);

    if(var_20e9f99640b1dc07) {
      if(new_state == "exposed") {
        metabone::set_metabone_state(metabone_name, new_state);
        metabone::function_169ab69956ed127(metabone_name, 1);

        if(isDefined(self.var_6dc4baee3d752f46[metabone_name])) {
          self.var_6dc4baee3d752f46[metabone_name] setscriptablepartstate("base", "on");
        }
      }

      self.var_7c869460b9ff527[metabone_name] = new_state;

      if(new_state == "destroyed" && isDefined(self.var_d6659fe7f64c3240)) {
        self.var_d6659fe7f64c3240 = arrayremove(self.var_d6659fe7f64c3240, metabone_name);

        if(self.var_d6659fe7f64c3240.size == 0) {
          self notify(#"hash_7e53aadb0de14726");
        }

        namespace_1b588bdb5b6833ae::function_69ff524cca32dbff(self, params.vpoint);
      }

      if(new_state == "destroyed" && isDefined(self.var_6dc4baee3d752f46[metabone_name])) {
        self.var_6dc4baee3d752f46[metabone_name] delete();
        self.var_6dc4baee3d752f46[metabone_name] = undefined;
      }
    }
  }
}

function function_c430441b9b6ccf51(var_b0e23ec528cdbab5) {
  var_43b663cf503083ca = [];

  foreach(var_69cfd338aada538e in var_b0e23ec528cdbab5.var_c30ec14f0014fa87) {
    var_31ba46fce3c9ee93 = var_b0e23ec528cdbab5 metabone::function_81906360882441d4(var_69cfd338aada538e) == "hidden";

    if(var_31ba46fce3c9ee93) {
      var_43b663cf503083ca[var_43b663cf503083ca.size] = var_69cfd338aada538e;
    }
  }

  return var_43b663cf503083ca;
}

function function_b0df59e0c3f6ca2c(dmg_struct, var_23951e347d9ae3d6, var_226b73c98cfbac52, var_136ced1af39b67bc, var_c1174d0d728bf9f0) {
  if(lengthsquared(var_226b73c98cfbac52 * var_136ced1af39b67bc) <= 0) {
    return;
  }

  var_e83a1076fe00fec3 = [];

  foreach(weakpoint in self.var_c30ec14f0014fa87) {
    var_bc26be3af0352391 = self gettagorigin("tag_" + weakpoint);
    var_251cde9f018edba3 = function_714341c51423832d(var_23951e347d9ae3d6, var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc, var_bc26be3af0352391);

    if(var_251cde9f018edba3 < squared(var_c1174d0d728bf9f0)) {
      var_729980ea6a2137a8 = {
        #origin: var_bc26be3af0352391, #name: weakpoint
      };
      var_e83a1076fe00fec3[var_e83a1076fe00fec3.size] = var_729980ea6a2137a8;

      if(debug_metabones()) {
        line(var_23951e347d9ae3d6, var_bc26be3af0352391, (0.4, 0.2, 0.6));
        sphere(var_bc26be3af0352391, 15, (0.4, 0.2, 0.6));
        print3d(var_bc26be3af0352391, "<dev string:x24>" + sqrt(var_251cde9f018edba3) + "<dev string:x40>" + weakpoint, (0.4, 0.2, 0.6));
      }
    }
  }

  if(debug_metabones()) {
    line(var_23951e347d9ae3d6, var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc, (0, 0.2, 0.6));
    sphere(var_23951e347d9ae3d6 + var_226b73c98cfbac52 * var_136ced1af39b67bc * 0.5, var_c1174d0d728bf9f0, (0, 0.2, 0.6));
  }

  if(var_e83a1076fe00fec3.size > 0) {
    var_2aa829e19092c250 = utility::get_array_of_closest(var_23951e347d9ae3d6, var_e83a1076fe00fec3);
    return var_2aa829e19092c250[0].name;
  }
}

function function_810d58a8ee1a7d79() {
  foreach(weakpoint in self.var_c30ec14f0014fa87) {
    if(isDefined(self.var_6dc4baee3d752f46[weakpoint])) {
      self.var_6dc4baee3d752f46[weakpoint] delete();
      self.var_6dc4baee3d752f46[weakpoint] = undefined;
    }
  }
}

function private function_de995474acab5265(params) {
  health_regenerated = params.new_health - params.var_fb2f98f9e8f799fa;
  var_96598aaf15ecf034 = function_642236b263d675d5(self);
  var_ccfd5e6202a9a669 = var_96598aaf15ecf034.size;
  var_ce79ce128c2a473d = int(health_regenerated / var_ccfd5e6202a9a669);

  foreach(weakpoint in var_96598aaf15ecf034) {
    metabone::function_dbe4a2c3b0797294(weakpoint, var_ce79ce128c2a473d);
  }
}

function private debug_metabones() {
  return getdvarint(@ "hash_a49e95594d8d06fa", 0) > 0;
}

function private function_d4c92e5f76dc94c6() {
  devgui::function_9082edeb5db93280("<dev string:x44>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5a>", "<dev string:x6a>", &function_3a4b57ae26f996a5, 1);
  devgui::function_77df7fe7dd273e10();

  if(debug_metabones()) {
    level thread function_88f4c8a4de2a5c3d();
  }
}

function private function_3a4b57ae26f996a5(params) {
  devgui::function_3f8a26ec96988e80("<dev string:x7f>", @ "hash_a49e95594d8d06fa");

  if(debug_metabones()) {
    level thread function_88f4c8a4de2a5c3d();
    return;
  }

  level notify(#"hash_99830560aec01fe");
}

function private function_88f4c8a4de2a5c3d() {
  level endon(#"hash_99830560aec01fe");

  while(true) {
    var_b0e23ec528cdbab5 = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x94>");

    if(!isDefined(var_b0e23ec528cdbab5)) {
      waitframe();
      continue;
    }

    waitframe();
  }
}

# /