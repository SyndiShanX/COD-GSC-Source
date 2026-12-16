/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1c6358679ee73bff.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\targetmarkergroups;
#using scripts\common\utility;
#using scripts\mp\emp_debuff;

#namespace namespace_ff35ee0212f06c9d;

function autoexec init() {
  callback::add(#"player_spawned", &function_50be3b9c6153c816);
}

function function_e3ba27e24cce0da0() {
  return isDefined(self.perks["specialty_targetfinder"]);
}

function function_50be3b9c6153c816(params) {
  level.var_51b3db7be0baa336 = gettime();

  if(isbot(self)) {
    return;
  }

  thread function_3a18c4aec57acd35();
}

function function_3a18c4aec57acd35() {
  self endon(#"death_or_disconnect");

  while(true) {
    childthread function_763826fbf39178ec();
    utility::waittill_any("weapon_change", "giveLoadout");
  }
}

function private function_763826fbf39178ec() {
  self notify(#"hash_b11523c35b9277a9");
  self endon(#"hash_b11523c35b9277a9");
  wait 0.1;

  if(function_e3ba27e24cce0da0()) {
    function_90cb27dc92b723e1();
    thread function_918b16f87540980e();
    return;
  }

  function_a69af933f97d83c9();
  self notify(#"hash_bd743a1afbb3c7bb");
}

function private function_90cb27dc92b723e1() {
  if(isDefined(self.var_806a49ebe5bf37e0) && targetmarkergroups::targetmarkergroupexists(self.var_806a49ebe5bf37e0)) {
    targetmarkergroups::function_fb26696556bb5e3d(self.var_806a49ebe5bf37e0);
    return;
  }

  var_12756e16f03f4f4e = [];
  self.var_806a49ebe5bf37e0 = targetmarkergroups::targetmarkergroup_on(%"targetmarkeroptics", self, var_12756e16f03f4f4e, self, 0, 0, 1);
}

function private function_a69af933f97d83c9() {
  if(!isDefined(self.var_806a49ebe5bf37e0) || !targetmarkergroups::targetmarkergroupexists(self.var_806a49ebe5bf37e0)) {
    return;
  }

  namespace_9d8e359c3b1041e5::targetmarkergroup_offsharedfunc(self.var_806a49ebe5bf37e0);
  self.var_806a49ebe5bf37e0 = undefined;
}

function function_237a731d5dfb6ee2() {
  return self playerads() >= 0.75 && !emp_debuff::is_empd() && !self function_25af1328b3e8da54(self.currentweapon);
}

function private function_839d7f0bc0ee450a(eyepos, eyeangles, enemypos) {
  if(withinfov(eyepos, eyeangles, enemypos, 0.992546) && distancesquared(eyepos, enemypos) < 3873024) {
    return true;
  }

  return false;
}

function function_918b16f87540980e() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_bd743a1afbb3c7bb");

  if(!isDefined(self.var_806a49ebe5bf37e0) || !targetmarkergroups::targetmarkergroupexists(self.var_806a49ebe5bf37e0)) {
    return;
  }

  enemies = [];
  markedenemies = [];
  var_4cb234fca68fbcfa = -1;

  while(true) {
    while(function_237a731d5dfb6ee2()) {
      eyepos = self getvieworigin();
      eyeangles = self getgunangles();

      if(var_4cb234fca68fbcfa < level.var_51b3db7be0baa336 || var_4cb234fca68fbcfa < level.var_31086716d15138bb) {
        while(gettime() == level.var_51b3db7be0baa336) {
          waitframe();
        }

        var_dd1b870db28f873c = arraycopy(enemies);
        enemies = [];

        foreach(p in level.players) {
          if(self.team != p.team) {
            if(isDefined(p.perks["specialty_noscopeoutline"]) || isDefined(p.perks["specialty_blindeye"])) {
              continue;
            }

            enemies[enemies.size] = p;
          }
        }

        var_33502ff8d532713 = arrayremove(var_dd1b870db28f873c, enemies);

        if(var_33502ff8d532713.size > 0) {
          foreach(p in var_33502ff8d532713) {
            if(markedenemies[p.entnum ?? utility::get_entity_number(p)]) {
              markedenemies[p.entnum] = undefined;
              targetmarkergroups::targetmarkergroup_unmarkentity(p, self.var_806a49ebe5bf37e0);
            }
          }
        }

        var_4cb234fca68fbcfa = gettime();
      }

      if(level.gametypebundle.var_446b8fdac052ecb7 && utility::issharedfuncdefined(#"hash_89d58a735db02360", #"hash_d2ecc9c85468418f")) {
        enemies = utility::callsharedfunc(#"hash_89d58a735db02360", #"hash_d2ecc9c85468418f", enemies, markedenemies);
      }

      foreach(p in enemies) {
        if(!isDefined(p)) {
          continue;
        }

        centroid = p getcentroid();
        shouldmark = withinfov(eyepos, eyeangles, centroid, 0.992546) && distancesquared(eyepos, centroid) < 3873024;
        var_89812fbe9230c169 = markedenemies[p.entnum ?? utility::get_entity_number(p)];

        if(shouldmark) {
          if(!var_89812fbe9230c169) {
            markedenemies[p.entnum] = p;
            targetmarkergroups::targetmarkergroup_markentity(p, self.var_806a49ebe5bf37e0, 1);
            var_ac2057b42090c19e = 1;
          }

          continue;
        }

        if(var_89812fbe9230c169) {
          markedenemies[p.entnum] = undefined;
          targetmarkergroups::targetmarkergroup_unmarkentity(p, self.var_806a49ebe5bf37e0);
        }
      }

      wait 0.048;
    }

    if(var_ac2057b42090c19e) {
      markedenemies = [];
      var_ac2057b42090c19e = 0;
      targetmarkergroups::function_fb26696556bb5e3d(self.var_806a49ebe5bf37e0);
    }

    wait 0.1;
  }
}