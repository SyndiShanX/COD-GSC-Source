/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4704c8249f0a7ce5.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b2b1c2ef406f47e0;

function private autoexec __init__system__() {
  system::register("explosive_flourish", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("explosive_flourish", "time", 120, &enable, &disable, &validation);
}

function enable() {
  thread function_2ea3b3a013f619f();
}

function disable() {
  self notify(#"hash_6772f0b5d76d1842");
  self.var_586d91d0be05695a = undefined;
}

function validation() {
  return true;
}

function function_2ea3b3a013f619f() {
  self endon(#"disconnect", #"hash_6772f0b5d76d1842");
  self.var_9fbc8e07784f3ceb = [];
  self.var_31b3a0eb94ce4613 = 0;

  while(true) {
    self waittill(#"reload_start");
    current_weapon = self getcurrentweapon();

    if(arraycontains(self.var_9fbc8e07784f3ceb, current_weapon)) {
      continue;
    }

    if(current_weapon.var_d37f6a384340d490) {
      continue;
    }

    self.var_9fbc8e07784f3ceb[self.var_9fbc8e07784f3ceb.size] = current_weapon;
    self.var_31b3a0eb94ce4613++;
    var_83e55048826dcd05 = self getweaponammoclip(current_weapon);
    var_b11feea92c35d08e = weaponclipsize(current_weapon);

    if(var_b11feea92c35d08e <= 0) {
      continue;
    }

    var_361f9c4ebf7a714f = 1 - var_83e55048826dcd05 / var_b11feea92c35d08e;
    var_5d05503c69d97725 = 256;
    var_ebcc90c69d045cb1 = mapfloat(0, 1, 100, 575, var_361f9c4ebf7a714f);
    thread function_a64bab56109d34(current_weapon);

    if(isDefined(self)) {
      switch (self.var_31b3a0eb94ce4613) {
        case 0:
        case 1:
          var_1750e29c4552e157 = undefined;
          break;
        case 2:
          var_1750e29c4552e157 = 8;
          break;
        case 3:
          var_1750e29c4552e157 = 4;
          break;
        case 4:
          var_1750e29c4552e157 = 2;
          break;
        default:
          var_1750e29c4552e157 = 0;
          break;
      }

      thread function_c83f846de6de6b18(current_weapon);

      if(var_1750e29c4552e157 === 0) {
        continue;
      }

      thread function_4bc41d070eeefd21(var_361f9c4ebf7a714f);
      self notify(#"hash_30bb8120b6489d6a");
      a_zombies = getplayersandaiarrayinradius(self.origin, var_5d05503c69d97725);
      var_56fb443d4cb62322 = 0;

      for(i = 0; i < a_zombies.size; i++) {
        if(self.team == a_zombies[i].team) {
          continue;
        }

        if(isalive(self) && isalive(a_zombies[i])) {
          if(isDefined(var_1750e29c4552e157)) {
            if(var_56fb443d4cb62322 < var_1750e29c4552e157) {
              var_56fb443d4cb62322++;
            } else {
              break;
            }
          }

          if(isPlayer(a_zombies[i])) {} else if(a_zombies[i].health <= var_ebcc90c69d045cb1) {
            a_zombies[i] thread function_c2fc7f8e150fc45e();

            if(!isDefined(self.var_a3f58435b1b4e264)) {
              self.var_a3f58435b1b4e264 = 0;
            }

            self.var_a3f58435b1b4e264++;
          } else if(!isDefined(a_zombies[i].var_1279adada07449f2)) {}

          wait 0.1;

          if(isalive(a_zombies[i])) {
            a_zombies[i] dodamage(var_ebcc90c69d045cb1, self.origin, self, self, "MOD_EXPLOSIVE", "<explicitweaponnone>");
          }
        }
      }

      self notify(#"hash_eb46fe1757f91efb");
    }
  }
}

function function_a64bab56109d34(weapon) {
  self endon(#"disconnect", #"hash_6772f0b5d76d1842", "player_lost_weapon_" + weapon.basename);
  thread function_b82147060c38f1e2(weapon);

  while(true) {
    utility::waittill_any("reload", "zmb_max_ammo_level");
    current_weapon = self getcurrentweapon();

    if(current_weapon == weapon) {
      self.var_9fbc8e07784f3ceb = arrayremove(self.var_9fbc8e07784f3ceb, weapon);
      self notify("weapon_reload_complete_" + weapon.basename);
      break;
    }
  }
}

function function_b82147060c38f1e2(weapon) {
  self endon(#"disconnect", #"hash_6772f0b5d76d1842", "weapon_reload_complete_" + weapon.basename);

  while(true) {
    self waittill(#"weapon_change");
    primaryweapons = self getweaponslistprimaries();

    if(!arraycontains(primaryweapons, weapon)) {
      self notify("player_lost_weapon_" + weapon.basename);
      self.var_9fbc8e07784f3ceb = arrayremove(self.var_9fbc8e07784f3ceb, weapon);
      break;
    }
  }
}

function function_c83f846de6de6b18(current_weapon) {
  self endon(#"disconnect", #"hash_6772f0b5d76d1842");

  if(self.var_31b3a0eb94ce4613 > 4 && !isDefined(self.var_586d91d0be05695a)) {
    self.var_586d91d0be05695a = 1;
    var_30d690136b92e914 = 0.25;
    var_633285f53d38fbc0 = var_30d690136b92e914 + 3;
    wait var_633285f53d38fbc0;
    self.var_31b3a0eb94ce4613 = 0;
    self.var_586d91d0be05695a = undefined;
  }
}

function function_4bc41d070eeefd21(var_361f9c4ebf7a714f) {
  self endon(#"disconnect", #"hash_6772f0b5d76d1842");
  self setscriptablepartstate("bgb_explosive_flourish", "bgb_fx_on", 0);

  if(var_361f9c4ebf7a714f >= 0.67) {} else if(var_361f9c4ebf7a714f >= 0.33 && var_361f9c4ebf7a714f < 0.67) {}

  wait 2;
  self setscriptablepartstate("bgb_explosive_flourish", "bgb_fx_off", 0);
}

function function_c2fc7f8e150fc45e() {
  self endon(#"death");

  if(!self.head_gibbed) {}
}