/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\autotests_utility.gsc
***************************************************/

#using scripts\autotests\autotests;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace autotests_utility;

function setup(var_9313bbd634b1a124 = 1, var_30b93fd85ee08ceb = 1, var_ca7262d22f18a302 = 1, shutdowngulag = 0) {
  if(utility::issharedfuncdefined(#"autotest", #"setup")) {
    params = {
      #shutdowngulag: shutdowngulag
    };
    utility::callsharedfunc(#"autotest", #"setup", params);
  }

  function_5b7644eb26bb0da5(var_9313bbd634b1a124, var_30b93fd85ee08ceb, var_ca7262d22f18a302);
}

function private function_5b7644eb26bb0da5(var_9313bbd634b1a124 = 1, var_30b93fd85ee08ceb = 1, var_ca7262d22f18a302 = 1) {
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", var_9313bbd634b1a124);

  if(var_ca7262d22f18a302) {
    kick_all_bots();
  }

  if(var_30b93fd85ee08ceb) {
    autotests::function_236bde2f214dc486(@ "br_minplayers", 1);
    autotests::function_236bde2f214dc486(@ "live_lobby_minplayers_start", 1);
  }
}

function function_ecdb840c49382ae5(bundle) {
  if(!issubstr(bundle.var_4d6e7e3028a81906, "Base Positions")) {
    return;
  }

  if(bundle.var_52c16279149a0065) {
    level.autotests.var_2d8db9854390eecd.standbyposition = autotests::function_1539d7ad95693374(bundle.var_52c16279149a0065);
  }

  if(bundle.var_a8f94423d23cf0c0) {
    level.autotests.var_2d8db9854390eecd.testposition = autotests::function_1539d7ad95693374(bundle.var_a8f94423d23cf0c0);
  }
}

function kick_all_bots() {
  for(index = level.players.size - 1; index >= 0; index--) {
    player = level.players[index];

    if(isbot(player)) {
      kick(player getentitynumber());
    }
  }
}

function stringtovec3(input, default_value = (0, 0, 0), delim = ",") {
  output = default_value;

  if(isstring(input)) {
    values = strtok(input, delim);

    if(values.size == 3) {
      output = (float(values[0]), float(values[1]), float(values[2]));
    }
  }

  return output;
}

function function_8ea000c274f2063e() {
  autotests::function_236bde2f214dc486(@ "hash_28dfd17294380da3", 0);
  autotests::function_236bde2f214dc486(@ "hash_d391034358a8f258", 60);
  var_14502d9de7963944 = 1800;
  var_af6f5a351c39e3bb = getdvarint(@ "hash_9e49766c62b3af0d");

  if(var_14502d9de7963944 > var_af6f5a351c39e3bb) {
    autotests::function_236bde2f214dc486(@ "hash_9e49766c62b3af0d", var_14502d9de7963944);
  }
}

function function_4cd42a15157be748() {
  if(utility::callsharedfunc(#"game_utility", #"hash_c7bd2494f8cf6f3c")) {
    level waittill(#"game_ended");
    println("<dev string:x24>");
    wait 3;
    return;
  }

  level waittill(#"hash_ee6c6cbce51ca4db");
  println("<dev string:x3f>");
}

function cleanup() {
  if(utility::issharedfuncdefined(#"autotest", #"cleanup")) {
    utility::callsharedfunc(#"autotest", #"cleanup");
  }

  function_d84c22be029c5b12();
}

function private function_d84c22be029c5b12() {}

function function_45bd3f7c256d2e0e(var_eed85646c82b691a = 1) {
  timems = 65000;
  starttime = gettime();
  var_43bde23ee7ce4df3 = 0;
  isbr = isbrgamemode();

  while(true) {
    if(!isbr && utility::callsharedfunc(#"game", #"hash_cc3439d8b0f2281f", "prematch_done")) {
      return 0;
    }

    if(utility::callsharedfunc(#"game", #"hash_cc3439d8b0f2281f", "prematch_fade_done")) {
      if(isbr && var_43bde23ee7ce4df3 && var_eed85646c82b691a) {
        self waittill(#"hash_c9e821c763a85478");

        while(true) {
          self waittill(#"weapon_change");

          if(self.primaryweaponobj == self getcurrentweapon()) {
            while(self isswitchingweapon()) {
              waitframe();
            }

            return 0;
          }
        }
      }

      return 0;
    } else {
      var_43bde23ee7ce4df3 = 1;
    }

    if(gettime() >= starttime + timems) {
      return 1;
    }

    waitframe();
  }
}

function change_camera(ent) {
  if(getdvarint(@ "hash_9f93161692afe33b", 0)) {
    return;
  }

  if(isautopilot(ent)) {
    return;
  }

  self cameralinkTo(ent, "tag_camera");
}

function function_f7d35a857766a465() {
  self cameraunlink();
}

function flag_set(flag_name, setter) {
  level.autotests.var_2d8db9854390eecd.flags[flag_name] = 1;

  if(isDefined(setter)) {
    level notify(flag_name, setter);
    return;
  }

  level notify(flag_name);
}

function flag(flag_name) {
  assert(isDefined(flag_name), "<dev string:x60>");
  flag = level.autotests.var_2d8db9854390eecd.flags[flag_name];
  return flag;
}

function flag_wait(flag_name) {
  while(!flag(flag_name)) {
    level waittill(flag_name);
  }
}

function flag_wait_or_timeout(flag_name, timeout) {
  self endon(#"death_or_disconnect");
  timeout_struct = function_3d2fae7d92f1546b();
  timeout_struct childthread utility::timeout_struct(timeout);
  timeout_struct childthread function_986313163af23174(flag_name);
  msg = timeout_struct function_dd969576825fadd0();
  timeout_struct notify(#"die");
  return msg;
}

function private function_986313163af23174(flag_name) {
  self endon(#"die");
  self.flag_count++;

  while(!flag(flag_name)) {
    level waittill(flag_name);
  }

  self.flag_count--;
  self notify(#"returned", flag_name);
}

function private function_dd969576825fadd0() {
  while(self.flag_count) {
    self waittill(#"returned", msg);

    if(msg == "timeout") {
      break;
    }
  }

  return msg;
}

function private function_8ae9af3a16b26288(var_a249bb4c842ce874) {
  while(self.flag_count == var_a249bb4c842ce874) {
    self waittill(#"returned", msg);

    if(msg == "timeout") {
      break;
    }
  }

  return msg;
}

function function_a81589036dc90e3(var_d971405f1ff3bef3, timeout) {
  self endon(#"death_or_disconnect");
  timeout_struct = function_3d2fae7d92f1546b();
  timeout_struct childthread utility::timeout_struct(timeout);

  foreach(flag_name in var_d971405f1ff3bef3) {
    timeout_struct childthread function_986313163af23174(flag_name);
  }

  msg = timeout_struct function_8ae9af3a16b26288(var_d971405f1ff3bef3.size);
  timeout_struct notify(#"die");
  return msg;
}

function function_120660d7a6eafe0c(var_d971405f1ff3bef3, timeout) {
  self endon(#"death_or_disconnect");
  timeout_struct = function_3d2fae7d92f1546b();
  timeout_struct childthread utility::timeout_struct(timeout);

  foreach(flag_name in var_d971405f1ff3bef3) {
    timeout_struct childthread function_986313163af23174(flag_name);
  }

  msg = timeout_struct function_dd969576825fadd0();
  timeout_struct notify(#"die");
  return msg != "timeout";
}

function function_4104f641c0755805(event, flag_name) {
  callback::add(event, &function_f72e44a6ac199022, {
    #flag_name: flag_name
  });
}

function private function_f72e44a6ac199022(params, additionalparams) {
  flag_set(additionalparams.flag_name);
}

function function_d7024dbc3f1b86f5(event, flag_name) {
  callback::remove(event, &function_f72e44a6ac199022, {
    #flag_name: flag_name
  });
}

function flag_clear(flag_name) {
  if(!flag(flag_name)) {
    return;
  }

  level.autotests.var_2d8db9854390eecd.flags[flag_name] = 0;
  level notify(flag_name);
}

function function_353a27b8c29e1016() {
  flags = level.autotests.var_2d8db9854390eecd.flags;

  foreach(flag, value in flags) {
    level.autotests.var_2d8db9854390eecd.flags[flag] = 0;
    level notify(flag);
  }
}

function function_1aeaa45f4f966689(message) {
  level.autotests.var_2d8db9854390eecd.flag[message] = undefined;
}

function function_e1dde393cecb67b9() {
  level.autotests.var_2d8db9854390eecd.flags = undefined;
}

function private function_3d2fae7d92f1546b() {
  return {
    #flag_count: 0
  };
}

function function_4fdc6ff85bd47c9(list, item, count) {
  for(i = 0; i < count; i++) {
    list[list.size] = item;
  }

  return list;
}

function function_ed3ac0ff940c72d8(var_6fdb4a6b2150ce92, var_f6b68ccc9fbd326c, count) {
  foreach(item in var_f6b68ccc9fbd326c) {
    for(i = 0; i < count; i++) {
      var_6fdb4a6b2150ce92[var_6fdb4a6b2150ce92.size] = item;
    }
  }

  return var_6fdb4a6b2150ce92;
}

function function_78cce6d4dbd203c0(position) {
  groundposition = utility::drop_to_ground(position);
  return groundposition ? (position[0], position[1], groundposition[2]) : position;
}

function function_fc09add23c4398c1(type, index = 0, var_9292b7847e9b76ba, var_957b819b3863d7c = 1, var_e58c3fa6d542fad8, group) {
  count = 0;
  projectstring = function_2da7d4694fda2fdd() + "_";

  foreach(weaponref, weaponstruct in level.weaponmapdata) {
    if(weaponref == var_9292b7847e9b76ba) {
      continue;
    }

    if(var_957b819b3863d7c && weaponstruct.uihidden) {
      continue;
    }

    if(!var_e58c3fa6d542fad8 && !issubstr(weaponref, projectstring)) {
      continue;
    }

    if(group && weaponstruct.group != group) {
      continue;
    }

    if(issubstr(weaponref, "_" + type + "_")) {
      if(count == index) {
        return [weaponref, weaponstruct.assetname];
      }

      count++;
    }
  }
}

function function_2da7d4694fda2fdd() {
  projectname = tolower(getprojectname());

  if(projectname == "wz2") {
    projectname = "t10";
  } else if(projectname == "saw") {
    projectname = "sat";
  } else if(projectname == "REW") {
    projectname = "rex";
  }

  return projectname;
}

function function_8354eb3723f722f4(bundlelist, var_634f07bdc32e184f, var_79e8034b4c51c735) {
  foreach(bundle in bundlelist) {
    if(!function_16e4b52e47772eb5(bundle, var_79e8034b4c51c735)) {
      continue;
    }

    if(bundle.killstreakref) {
      var_634f07bdc32e184f[var_634f07bdc32e184f.size] = bundle.killstreakref;
      continue;
    }

    var_634f07bdc32e184f[var_634f07bdc32e184f.size] = bundle.ref;
  }
}

function function_16e4b52e47772eb5(bundle, var_79e8034b4c51c735) {
  if(!isDefined(bundle)) {
    return 0;
  }

  switch (var_79e8034b4c51c735) {
    case 0:
      var_96e979086fe947a9 = bundle.bundle ?? bundle;
      return (var_96e979086fe947a9.var_edcd564c889c9c58 != "None");
    case 1:
      var_96e979086fe947a9 = bundle.bundle ?? bundle;
      return (!isDefined(var_96e979086fe947a9.var_edcd564c889c9c58) || var_96e979086fe947a9.var_edcd564c889c9c58 == "All");
    default:
      var_63a718d91714219d = autotests::function_d84657f448aaeef6("Unhandled testingLevel enum value " + var_79e8034b4c51c735, 0, "scripts/autotests/autotests_utility.gsc", 630);

      if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
        if(autotests::function_561cb32cd7469145()) {
          return;
        }

        autotests::function_fd908a9139754710(var_63a718d91714219d);
      }

      break;
  }
}