/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e85f76b70c4a19d.gsc
**********************************************/

#using scripts\common\callbacks;

#namespace specialty_stowed_ammo_regen;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_f3df392eff5e2870);
}

function function_f3df392eff5e2870(params) {
  if(params.var_bf34439fc0ca3cec) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_stowed_ammo_regen", &function_67e877b4eec3d124, &function_eed5af4c97dfd5ed);
  }
}

function function_67e877b4eec3d124(params) {
  var_33eb9653c605b125 = self getcurrentweapon();
  var_2324841d16f52f59 = function_17dce41890868226(var_33eb9653c605b125);
  thread function_3585ab4039daf8e6(var_33eb9653c605b125, var_2324841d16f52f59);
  return true;
}

function function_eed5af4c97dfd5ed() {}

function function_3585ab4039daf8e6(var_33eb9653c605b125, var_2324841d16f52f59) {
  self endon(#"death_or_disconnect");
  var_2324841d16f52f59 *= 1000;
  var_9ad2289f3f55b729 = gettime();

  while(true) {
    time_remaining = gettime() - var_9ad2289f3f55b729;

    if(time_remaining > var_2324841d16f52f59) {
      var_9ad2289f3f55b729 = gettime();
      weapons = self getweaponslist("primary");
      var_89a9c41aa7f09b84 = 0;

      foreach(weapon in weapons) {
        current_weapon = self getcurrentweapon();

        if(current_weapon.basename != weapon.basename && var_33eb9653c605b125 == weapon) {
          function_9caf751db92fbe54(weapon);

          if(weapon.hasalternate) {
            var_1f06de6815f47d32 = weapon getaltweapon();

            if(isDefined(var_1f06de6815f47d32) && var_1f06de6815f47d32 != weapon) {
              var_c0a84c871f4165a7 = isDefined(weapon.underbarrel) && getattachmentbasetype(weapon, weapon.underbarrel) == "selectfire";

              if(!var_c0a84c871f4165a7) {
                function_9caf751db92fbe54(var_1f06de6815f47d32);
              }
            }
          }
        }

        if(weapon == var_33eb9653c605b125) {
          var_89a9c41aa7f09b84 = 1;
        }
      }

      if(!var_89a9c41aa7f09b84) {
        return 0;
      }
    }

    wait 0.2;
  }
}

function function_9caf751db92fbe54(weapon) {
  var_f40d3888c3a0cd44 = weaponmaxammo(weapon);
  var_b11feea92c35d08e = weaponclipsize(weapon);

  if(var_f40d3888c3a0cd44 > 0 && var_b11feea92c35d08e > 0) {
    var_83e55048826dcd05 = self getweaponammoclip(weapon);
    var_7a98ae64be9c0943 = self getweaponammostock(weapon);

    if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
      var_83e55048826dcd05++;
      self setweaponammoclip(weapon, var_83e55048826dcd05);
    }

    if(var_7a98ae64be9c0943 < var_f40d3888c3a0cd44) {
      var_7a98ae64be9c0943++;
      self setweaponammostock(weapon, var_7a98ae64be9c0943);
    }

    assert(!weapon.isdualwield, "<dev string:x24>");
  }
}

function function_17dce41890868226(var_33eb9653c605b125) {
  var_db42f8bdd39cd1df = self.var_9842326056fd7207.var_504bab49d5bd51b1;
  var_de11f221dcc0c20f = var_db42f8bdd39cd1df - weaponmaxammo(var_33eb9653c605b125) / 100;
  var_2324841d16f52f59 = max(0.8, var_de11f221dcc0c20f);
  return var_2324841d16f52f59;
}