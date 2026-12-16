/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1eb8127cd5f2800f.gsc
**********************************************/

#namespace namespace_f7e5bc4fc266882;

function function_4cbcbcdb92f86de2() {
  if(level.gamemodebundle.var_466182224fed917d && isDefined(level.gamemodebundle.var_d99b08c8f66883f4) && level.gamemodebundle.var_7d3e8d5033d22ced) {
    if(isDefined(level.var_71749a9a1664454)) {
      var_256dd51aa3a88b57 = getscriptbundle(level.var_71749a9a1664454);

      if(isDefined(var_256dd51aa3a88b57) && isDefined(var_256dd51aa3a88b57.classlist)) {
        return (var_256dd51aa3a88b57.classlist.size > 0);
      }
    }
  }

  return false;
}

function function_d98ce6cdd84441eb() {
  if(!isbot(self) && !istestclient(self) && !isai(self)) {
    if(function_4cbcbcdb92f86de2()) {
      statsgroup = function_1f8e46a325f962ce();
      var_9dc1014067fb76e9 = self getplayerdata(statsgroup, #"challengeid");
      return (var_9dc1014067fb76e9 ?? 0);
    }
  }

  return false;
}

function function_ba46581a84b1edac() {
  challengeid = function_d98ce6cdd84441eb();
  return challengeid > 0;
}

function function_9bdd875e7b63531e() {
  if(!isDefined(level.var_910b6660150e3c51)) {
    level.var_910b6660150e3c51 = "prestige";

    if(level.gamemodebundle.var_466182224fed917d && isDefined(level.gamemodebundle.var_d99b08c8f66883f4) && level.gamemodebundle.var_7d3e8d5033d22ced) {
      var_b783bb9b353a1075 = getscriptbundle(level.gamemodebundle.var_d99b08c8f66883f4);

      if(isDefined(var_b783bb9b353a1075.var_43fc7e25790d9097)) {
        level.var_910b6660150e3c51 = var_b783bb9b353a1075.var_43fc7e25790d9097;
      }
    }
  }

  return level.var_910b6660150e3c51;
}

function function_1f8e46a325f962ce() {
  statsgroup = "weaponsetups";

  if(level.gamemodebundle.var_466182224fed917d && isDefined(level.gamemodebundle.var_d99b08c8f66883f4) && level.gamemodebundle.var_7d3e8d5033d22ced) {
    var_b783bb9b353a1075 = getscriptbundle(level.gamemodebundle.var_d99b08c8f66883f4);

    if(isDefined(var_b783bb9b353a1075.var_71d94e93c0e60cf1)) {
      statsgroup = var_b783bb9b353a1075.var_71d94e93c0e60cf1;
    }
  }

  return statsgroup;
}

function function_38b6d988f3bd7208(classname) {
  return issubstr(classname, function_9bdd875e7b63531e());
}

function function_615e6a7465344cf5() {
  if(function_4cbcbcdb92f86de2()) {
    var_379a098e70fe3155 = function_d98ce6cdd84441eb();
    var_2d7ec63573974bcb = getscriptbundle(level.gamemodebundle.var_d99b08c8f66883f4);
    var_256dd51aa3a88b57 = getscriptbundle(level.var_71749a9a1664454);

    if(isDefined(var_2d7ec63573974bcb)) {
      foreach(var_e1801bfb5caf3711 in var_2d7ec63573974bcb.var_8ea685eed5e5b415) {
        var_ff4154fff831f8e4 = getscriptbundle(var_e1801bfb5caf3711);

        if(var_ff4154fff831f8e4.achievementid == var_379a098e70fe3155) {
          foreach(loadout in var_ff4154fff831f8e4.var_d36993f5d3cd87e2) {
            var_d1277ab38c506456 = function_f02c63b99c9614c9(var_256dd51aa3a88b57.classlist, loadout);

            if(isDefined(var_d1277ab38c506456)) {
              return (function_9bdd875e7b63531e() + string(var_d1277ab38c506456 + 1));
            }
          }
        }
      }
    }
  }

  return "default1";
}