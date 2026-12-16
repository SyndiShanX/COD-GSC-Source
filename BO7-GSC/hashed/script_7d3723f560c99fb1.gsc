/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d3723f560c99fb1.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_save.gsc;
#using script_3b6eb865087dc118;
#using script_49e4a4c208f44b76;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\anim\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_2f1b7b33eb8edd8b;

function private autoexec __init__system__() {
  system::register(#"hash_5eb584a6274d193e", undefined, undefined, &init);
}

function init() {
  if(!getdvarint(@ "hash_70ef86ad43e08120", 0) && !level.var_8a98c33a6b47db4a) {
    return;
  }

  if(game_utility::getgametype() == "zm_rb_r_mod_survival") {
    return;
  }

  if(!getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    level utility::flag_wait_or_timeout("cursed_mode_validation_set", 120);
  }

  if(!level.var_bffa8890dbd9dca && !getdvarint(@ "hash_be4855acac8d71e9", 0)) {
    return;
  }

  if(!level.var_bffa8890dbd9dca && !getdvarint(@ "hash_307752bc7a505a1f", 0)) {
    return;
  }

  level callback::add("zm_perk_purchased", &function_e6744befac2e84ea);
  level callback::add("zm_perk_obtained", &function_ca8cbd726ee395f3);
  level utility::waittill_notify_or_timeout("relic_level_set", 15);
  level callback::add("on_round_start", &function_5aea60ff18d0f508);

  switch (level.var_7b4a8d359bf67f40) {
    case 0:
      function_487f9e5930842a56();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 0");
      break;
    case 1:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 1");
      break;
    case 2:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 2");
      break;
    case 3:
      function_487f9e5930842a56();
      function_463fd72850c2f91b();
      function_162ad694402905d0();
      logstring("[R_MOD] Locust Relic EE's unlocked successfully, Tier 3");
      break;
  }

  level._effect[#"hash_f035928178dab68c"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_trail_red");
  level._effect[#"zombie_impact"] = loadfxasset("vfx_sat_gameplay_zm_cr_sc_impact_red");
  level callback::add(#"hash_cc320162d769daec", &function_f7f8879b0284af5c);
  level callback::add(#"hash_1c0d5271eaecb02d", &function_1ddd99ce98d6dab8);

  level thread function_73c9bcc0bccf708c();
}

function function_f7f8879b0284af5c(params) {
  level utility::flag_set("relic_challenge_active");
}

function function_691023c6e407d0bd() {
  level.var_9d5e6c6a6ded4a2c = utility::getStructArray("dh_1");
  level.var_9d5e6f6a6ded50c5 = utility::getStructArray("dh_2");
  level.var_9d5e6e6a6ded4e92 = utility::getStructArray("dh_3");
  level.var_9d5e696a6ded4393 = utility::getStructArray("dh_4");
  var_5469c20c30b0ffbc = arrayrandomize([1, 2, 3, 4]);
  level.var_9d5e6c6a6ded4a2c[level.var_9d5e6c6a6ded4a2c.size] = var_5469c20c30b0ffbc[0];
  level.var_9d5e6f6a6ded50c5[level.var_9d5e6f6a6ded50c5.size] = var_5469c20c30b0ffbc[1];
  level.var_9d5e6e6a6ded4e92[level.var_9d5e6e6a6ded4e92.size] = var_5469c20c30b0ffbc[2];
  level.var_9d5e696a6ded4393[level.var_9d5e696a6ded4393.size] = var_5469c20c30b0ffbc[3];

  for(i = 0; i < level.var_9d5e6c6a6ded4a2c[4]; i++) {
    utility::spawn_model("t10_decor_deer_skull_01", level.var_9d5e6c6a6ded4a2c[i].origin, level.var_9d5e6c6a6ded4a2c[i].angles);
  }

  for(i = 0; i < level.var_9d5e6f6a6ded50c5[4]; i++) {
    utility::spawn_model("t10_decor_deer_skull_01", level.var_9d5e6f6a6ded50c5[i].origin, level.var_9d5e6f6a6ded50c5[i].angles);
  }

  for(i = 0; i < level.var_9d5e6e6a6ded4e92[4]; i++) {
    utility::spawn_model("t10_decor_deer_skull_01", level.var_9d5e6e6a6ded4e92[i].origin, level.var_9d5e6e6a6ded4e92[i].angles);
  }

  for(i = 0; i < level.var_9d5e696a6ded4393[4]; i++) {
    utility::spawn_model("t10_decor_deer_skull_01", level.var_9d5e696a6ded4393[i].origin, level.var_9d5e696a6ded4393[i].angles);
  }
}

function function_5aea60ff18d0f508(params) {
  round_number = params.roundnumber;

  if(round_number >= 40 && level.var_7b4a8d359bf67f40 >= 1 && !level utility::flag("round_40_triggered") && !level.var_2d551b2a23bf56fb) {
    level utility::flag_set("round_40_triggered");
    function_9c595ed2d99d1855();
  }

  if(round_number >= 60 && level.var_7b4a8d359bf67f40 >= 2) {
    function_e79f0c1a2068c143();
    level callback::remove("on_round_start", &function_5aea60ff18d0f508);
    return;
  }
}

function function_1ddd99ce98d6dab8(params) {
  var_2cec3a304ac8ac34 = params.var_2cec3a304ac8ac34;
  level utility::flag_clear("relic_challenge_active");

  switch (var_2cec3a304ac8ac34) {
    case % "hash_539fc82cb7248b92":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_7be57b8d6e0798e1":
      level utility::flag_clear("gp_already_spawned");
      break;
    case % "hash_706a1b2d98067f67":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_264618d7bc91d4d2":
      level utility::flag_clear("yp_already_spawned");
      break;
    case % "hash_3994b3eb24ea7a7d":
      level utility::flag_clear("rp_already_spawned");
      break;
    case % "hash_123e7ddc71d8e14f":
      level utility::flag_clear("rp_already_spawned");
      break;
  }
}

function function_f0455727c434a739() {
  foreach(player in level.players) {
    player playlocalsound("evt_relic_challenge_unlocked_mrpeeks_stinger");
  }

  iprintlnbold("<dev string:x24>");
}

function function_487f9e5930842a56() {
  level.var_a49b140122c8a6d7 = [];
  level callback::add("wallbuy_purchase", &function_8bf77174ebf2c7f3);
  level callback::add("zm_packed_weapon", &function_2d1d8ab6add359e6);
  function_4334541de0652465();
  function_691023c6e407d0bd();
  var_2641948c6b739386 = utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_1").origin, utility::getStruct("dh_gh_1").angles);
  var_2641938c6b739153 = utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_2").origin, utility::getStruct("dh_gh_2").angles);
  var_2641928c6b738f20 = utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_3").origin, utility::getStruct("dh_gh_3").angles);
  var_2641998c6b739e85 = utility::spawn_model("sat_zm_locust_animal_fur_01", utility::getStruct("dh_gh_4").origin, utility::getStruct("dh_gh_4").angles);
  var_2641948c6b739386 thread damage_watcher(level.var_9d5e6f6a6ded50c5[4], "hide_1_hit");
  var_2641938c6b739153 thread damage_watcher(level.var_9d5e6c6a6ded4a2c[4], "hide_2_hit");
  var_2641928c6b738f20 thread damage_watcher(level.var_9d5e6e6a6ded4e92[4], "hide_3_hit");
  var_2641998c6b739e85 thread damage_watcher(level.var_9d5e696a6ded4393[4], "hide_4_hit");
  level.var_df0b2ac967404cdd = 1;
}

function function_463fd72850c2f91b() {
  function_2b0537422a9174bc();
  function_60e1f47706b67c9();
}

function function_162ad694402905d0() {
  function_953ad4ae3db80899();
}

function function_9c595ed2d99d1855() {
  function_272a3fd53805d845();
}

function function_e79f0c1a2068c143() {
  level callback::add("zone_changed", &function_c456c4c9e25ff79d);
}

function function_4334541de0652465() {
  level.var_7c97037849014862 = utility::spawn_model(%"prop_sat_dm_solomon_peeks_mag", (7049.38, 1230.4, 1603.41), (0.0896118, 26.5993, 90.8209));
  level.var_89324a06278f897d = zm_quest::function_91f9590e98d57ff6(level.var_7c97037849014862.origin, &function_e79365ac5f5d23ff, &function_c348a4303d46261f, "small");
}

function function_c348a4303d46261f(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_e79365ac5f5d23ff(player) {
  level endon(#"game_ended");
  level.var_7c97037849014862 delete();
  level.var_89324a06278f897d freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level utility::flag_set("peeks_mag_picked_up");
  level callback::add("on_zombie_ai_killed", &function_c75abda0166d9fb6);
  level.var_85bd5c53ee8e0864 = 0;
  level.var_9cdda278b9b424ac = 0;
  level.var_4945016f5b503b43 = 0;
  level.var_d986d245b452abac = 0;
  level.var_44f4fce4667c50bc = 0;
  level.var_439e30b21d2b25be = 0;
  level.var_ef8af3384fb082f0 = 0;
  level.var_ff107a57f5ec0616 = 0;
  level.var_959594fa56b71962 = 0;
  level.var_30577e32ef904da2 = 0;
  level.var_fc810144c1ed2eb3 = 0;
  level.var_59ba92eb0748a6b9 = 0;
  level.var_22cbf0ed2c2ca0cc = 0;
  level.var_aa8527fa22956af1 = 0;
  level.var_700400c768144f5f = 0;
  level.var_6916bd55707271a4 = 0;
  level.var_b5abc8d6fe200d60 = 0;
  level.var_beccde34f1d389a9 = 0;
}

function function_8bf77174ebf2c7f3(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(isweapon(params.objweapon)) {
    level.var_a49b140122c8a6d7[level.var_a49b140122c8a6d7.size] = params.objweapon;

    if(params.objweapon.hasalternate) {
      altweapon = params.objweapon getaltweapon();
      level.var_a49b140122c8a6d7[level.var_a49b140122c8a6d7.size] = altweapon;
    }
  }
}

function function_2d1d8ab6add359e6(params) {
  if(!isPlayer(self)) {
    return;
  }

  var_24f4060128be2b2f = params.var_101633ed971732ba getaltweapon();
  oldweapon = params.var_39044599845b54cf;
  var_7bdf08af13d4f1a9 = params.var_101633ed971732ba;
  var_da9895ad63747df9 = params.var_39044599845b54cf getaltweapon();
  self.var_b728f74baa7e0b47 = 1;

  if(isDefined(oldweapon)) {
    if(isDefined(var_7bdf08af13d4f1a9)) {
      params.objweapon = var_7bdf08af13d4f1a9;

      if(arraycontains(level.var_a49b140122c8a6d7, params.var_39044599845b54cf) || arraycontains(level.var_a49b140122c8a6d7, var_da9895ad63747df9)) {
        level.var_a49b140122c8a6d7[level.var_a49b140122c8a6d7.size] = params.objweapon;
        return;
      }
    }

    if(isDefined(var_24f4060128be2b2f)) {
      params.objweapon = var_24f4060128be2b2f;

      if(arraycontains(level.var_a49b140122c8a6d7, params.var_39044599845b54cf) || arraycontains(level.var_a49b140122c8a6d7, var_da9895ad63747df9)) {
        level.var_78b06bc85775ee0[level.var_78b06bc85775ee0.size] = params.objweapon;
        return;
      }
    }
  }
}

function function_c75abda0166d9fb6(params) {
  if(isPlayer(params.eattacker)) {
    if(arraycontains(level.var_a49b140122c8a6d7, params.objweapon)) {
      switch (params.objweapon.basename) {
        case #"hash_a8732e71577dba8f":
          if(level.var_85bd5c53ee8e0864 < 50) {
            level.var_85bd5c53ee8e0864++;

            if(level.var_85bd5c53ee8e0864 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_d0faed243bf185b7":
          if(level.var_9cdda278b9b424ac < 50) {
            level.var_9cdda278b9b424ac++;

            if(level.var_9cdda278b9b424ac >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_e46df264972befb0":
          if(level.var_4945016f5b503b43 < 50) {
            level.var_4945016f5b503b43++;

            if(level.var_4945016f5b503b43 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_147fbfa420fffdf7":
          if(level.var_d986d245b452abac < 50) {
            level.var_d986d245b452abac++;

            if(level.var_d986d245b452abac >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_a77bfda2108d3a5":
          if(level.var_439e30b21d2b25be < 50) {
            level.var_439e30b21d2b25be++;

            if(level.var_439e30b21d2b25be >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_d2e208af1049b83b":
          if(level.var_44f4fce4667c50bc < 50) {
            level.var_44f4fce4667c50bc++;

            if(level.var_44f4fce4667c50bc >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_4aa9cc5005d6af5f":
          if(level.var_ef8af3384fb082f0 < 50) {
            level.var_ef8af3384fb082f0++;

            if(level.var_ef8af3384fb082f0 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_29de240aad1ece69":
          if(level.var_ff107a57f5ec0616 < 50) {
            level.var_ff107a57f5ec0616++;

            if(level.var_ff107a57f5ec0616 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_22ac67dc9e7defc9":
          if(level.var_959594fa56b71962 < 50) {
            level.var_959594fa56b71962++;

            if(level.var_959594fa56b71962 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_6eb0b5dce242d11":
          if(level.var_30577e32ef904da2 < 50) {
            level.var_30577e32ef904da2++;

            if(level.var_30577e32ef904da2 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_996300eec1031ce0":
          if(level.var_fc810144c1ed2eb3 < 50) {
            level.var_fc810144c1ed2eb3++;

            if(level.var_fc810144c1ed2eb3 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_1e08728921d03416":
          if(level.var_59ba92eb0748a6b9 < 50) {
            level.var_59ba92eb0748a6b9++;

            if(level.var_59ba92eb0748a6b9 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_c0d081fecac3ad43":
          if(level.var_aa8527fa22956af1 < 50) {
            level.var_aa8527fa22956af1++;

            if(level.var_aa8527fa22956af1 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_204f8d47ab7c6dde":
          if(level.var_22cbf0ed2c2ca0cc < 50) {
            level.var_22cbf0ed2c2ca0cc++;

            if(level.var_22cbf0ed2c2ca0cc >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_47ff7b6685837679":
          if(level.var_700400c768144f5f < 50) {
            level.var_700400c768144f5f++;

            if(level.var_700400c768144f5f >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_6601abb79140f145":
          if(level.var_6916bd55707271a4 < 50) {
            level.var_6916bd55707271a4++;

            if(level.var_6916bd55707271a4 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        case #"hash_27128cdb5424cf31":
          if(level.var_b5abc8d6fe200d60 < 50) {
            level.var_b5abc8d6fe200d60++;

            if(level.var_b5abc8d6fe200d60 >= 50) {
              iprintlnbold("Weapon has reached the required kills!");
            }
          }

          break;
        default:
          break;
      }
    }

    if(params.objweapon.basename == "sat_ww_locust_zm" && level.var_beccde34f1d389a9 < 50) {
      level.var_beccde34f1d389a9++;
    }
  }

  function_c32132bdfb3b2977();
}

function function_c32132bdfb3b2977() {
  if(level.var_85bd5c53ee8e0864 >= 50 && level.var_9cdda278b9b424ac >= 50 && level.var_4945016f5b503b43 >= 50 && level.var_d986d245b452abac >= 50 && level.var_439e30b21d2b25be >= 50 && level.var_ef8af3384fb082f0 >= 50 && level.var_ff107a57f5ec0616 >= 50 && level.var_959594fa56b71962 >= 50 && level.var_30577e32ef904da2 >= 50 && level.var_59ba92eb0748a6b9 >= 50 && level.var_aa8527fa22956af1 >= 50 && level.var_700400c768144f5f >= 50 && level.var_6916bd55707271a4 >= 50 && level.var_22cbf0ed2c2ca0cc >= 50 && level.var_44f4fce4667c50bc >= 50 && level.var_beccde34f1d389a9 >= 50 && level.var_fc810144c1ed2eb3 >= 50 && level.var_b5abc8d6fe200d60 >= 50 && !level utility::flag("wallbuy_challenge_completed")) {
    level utility::flag_set("wallbuy_challenge_completed");
    level callback::remove("wallbuy_purchase", &function_8bf77174ebf2c7f3);
    level callback::remove("zm_packed_weapon", &function_2d1d8ab6add359e6);
    level callback::remove("on_zombie_ai_killed", &function_c75abda0166d9fb6);
    function_5dbe610b6774ceff();
  }
}

function function_5dbe610b6774ceff() {
  level thread function_f0455727c434a739();
  Relic = % "hash_7be57b8d6e0798e1";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  level utility::flag_set("gp_already_spawned");
  level utility::flag_set("belt_portal_spawned");
}

function damage_watcher(number, flag) {
  self endon(#"death");
  level endon(#"power_switch_portal_spawned");
  val::set("hide", "damage", 1);
  self.health = 99999;

  while(true) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_IMPACT") {
        if(level.var_df0b2ac967404cdd == number && objweapon.basename == "sat_combataxe_zm" && !level utility::flag(flag)) {
          level utility::flag_set(flag);
          level.var_df0b2ac967404cdd++;
          iprintlnbold("CORRECT HIDE");

          if(level.var_df0b2ac967404cdd >= 5) {
            iprintlnbold("HIDES COMPLETE");
            function_4a8d3b13cde785fb();
          }
        } else if(level.var_df0b2ac967404cdd != number) {
          iprintlnbold("FAILURE: TRY AGAIN");
          level.var_df0b2ac967404cdd = 1;
          level utility::flag_clear("hide_1_hit");
          level utility::flag_clear("hide_2_hit");
          level utility::flag_clear("hide_3_hit");
          level utility::flag_clear("hide_4_hit");
        }
      }
    }

    self.health += damage;
  }
}

function function_4a8d3b13cde785fb() {
  level thread function_f0455727c434a739();
  Relic = % "hash_539fc82cb7248b92";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("easy" + "_" + index, level.var_90792de34fb52a71[index], Relic);
  level utility::flag_set("gp_already_spawned");
  level utility::flag_set("power_switch_portal_spawned");
  level notify(#"power_switch_portal_spawned");
}

function function_ca8cbd726ee395f3(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.var_ffc1674def575bfa)) {
    return;
  }

  level.var_1241723eaf9538b = 1;
}

function function_e6744befac2e84ea(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(params.perkref)) {
    return;
  }

  level.var_1241723eaf9538b = 1;
}

function function_60e1f47706b67c9() {
  if(zm_save::function_1dda3554974a999e()) {
    if(level.var_1241723eaf9538b) {
      level callback::remove("zm_perk_purchased", &function_e6744befac2e84ea);
      level callback::remove("zm_perk_obtained", &function_ca8cbd726ee395f3);
    }
  }
}

function function_272a3fd53805d845() {
  if(!level.var_1241723eaf9538b && !level.var_2d551b2a23bf56fb) {
    level thread function_f0455727c434a739();
    Relic = % "hash_706a1b2d98067f67";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
    level utility::flag_set("yp_already_spawned");
    level utility::flag_set("elephant_portal_spawned");
    level.var_2d551b2a23bf56fb = 1;
  }
}

function function_2b0537422a9174bc() {
  level.var_b5a2cb0fcc55b5bd = utility::spawn_model("zm_sat_c_kp", (5079.05, 5813.79, 223.601), (0, 30.5997, 0));
  level.var_c3ffddb145b561e8 = zm_quest::function_91f9590e98d57ff6(level.var_b5a2cb0fcc55b5bd.origin, &function_2bd632fb693deee7, &function_851c146b4db9eaca, "extrasmallnohint");
}

function function_2bd632fb693deee7(player) {
  level endon(#"game_ended");
  level.var_b5a2cb0fcc55b5bd delete();
  level.var_c3ffddb145b561e8 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.var_93ca37b3af2a0810 = zm_quest::function_91f9590e98d57ff6((4841.15, 3927.39, 176.71), &function_6abedde16d102793, &function_851c146b4db9eaca, "small");
  level utility::flag_set("peek_pot_picked_up");
}

function function_6abedde16d102793(player) {
  level endon(#"game_ended");
  level.var_93ca37b3af2a0810 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level.var_4d7338dd1052341e = spawnscriptable("zm_sat_c_cs", (4841.15, 3927.39, 176.71), (0, 30.5997, 0));
  level.var_4641470c66a7e295 = zm_quest::function_91f9590e98d57ff6((4841.15, 3927.39, 176.71), &function_474b26c02137f5e0, &function_851c146b4db9eaca, "small");
  level.var_82e7786f8336eb0c = spawnscriptable("zm_sat_bm_cr", (2430.89, 3209.01, 102.757), (0, 53, 0));
  level.var_a7a862ef750e3303 = zm_quest::function_91f9590e98d57ff6((2430.89, 3209.01, 102.757), &function_f5258c6fbfbc19f5, &function_851c146b4db9eaca, "small");
  level utility::flag_set("peek_pot_picked_up");
}

function function_f5258c6fbfbc19f5(player) {
  level endon(#"game_ended");
  level.var_82e7786f8336eb0c freescriptable();
  level.var_a7a862ef750e3303 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level utility::flag_set("beer_collected");
}

function function_474b26c02137f5e0(player) {
  if(level utility::flag("beer_collected") && !level utility::flag("beer_added")) {
    level utility::flag_set("beer_added");
    level.var_4d7338dd1052341e setscriptablepartstate("reaction", "splash");
    level.var_4d7338dd1052341e setscriptablepartstate("vfx", "start");
    return;
  }

  if(level utility::flag("ww_burgess_step_02") && !level utility::flag("seal_added") && level utility::flag("beer_added") && !level utility::flag("b_used_block")) {
    level utility::flag_set("seal_added");
    level utility::flag_set("ww_quest_block_cr");
    zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"Bait", 0);
    level thread function_5a3872c290cf4af7();
    level.var_4d7338dd1052341e setscriptablepartstate("reaction", "splash");
  }

  if(level utility::flag("seal_added") && level utility::flag("beer_added") && !level utility::flag("cooking_stage_2")) {
    level utility::flag_set("cooking_stage_2");
    level callback::add("on_zombie_ai_killed", &function_e7019fbedb234e40);
    return;
  }

  if(level utility::flag("lobster_tail_picked_up") && !level utility::flag("tail_added")) {
    level utility::flag_set("tail_added");
    level.var_4d7338dd1052341e setscriptablepartstate("reaction", "splash");
    level utility::flag_set("cooking_near_complete");
    level callback::add("fergus_general_catch_success", &function_635743201abf430);
    return;
  }

  if(level utility::flag("fish_spawned") && !level utility::flag("fish_added")) {
    level utility::flag_set("fish_added");
    level.var_4d7338dd1052341e setscriptablepartstate("reaction", "splash");
    level utility::flag_set("cooking_complete");
    level callback::add("on_zombie_ai_killed", &function_b731e9c9e412b576);
    level.var_fa84a38dd5c24560 = spawnscriptable("zm_sat_mrp_ck", (4841.15, 3927.39, 176.71) + (0, 0, 7));
    level.var_2bedc05a158adb7f = 0;
    level.var_4641470c66a7e295 freescriptable();
    return;
  }
}

function function_b731e9c9e412b576(params) {
  level endon(#"game_ended");
  var_251f4e1af05f5cd3 = zone_manager::get_current_zone();

  if(isPlayer(params.eattacker) || isPlayer(params.eattacker.owner)) {
    if(var_251f4e1af05f5cd3.script_zone_name == "zone_downtown_meadhall" && params.objweapon.basename == "sat_ww_locust_zm") {
      level.var_2bedc05a158adb7f++;
      utility::function_24215250530eaebc(self getcentroid(), (4841.15, 3927.39, 176.71), level._effect[#"hash_f035928178dab68c"], level._effect[#"zombie_impact"]);
    }

    if(level.var_2bedc05a158adb7f >= 50 && !level utility::flag("cooking_finished")) {
      level utility::flag_set("cooking_finished");
      level callback::remove("on_zombie_ai_killed", &function_b731e9c9e412b576);
      level.var_fa84a38dd5c24560 setscriptablepartstate("visual", "exit");
      level thread function_3968cd5b3c0a8e99();
      wait 1;
      level.var_fa84a38dd5c24560 setscriptablepartstate("visual", "off");
      level.var_fa84a38dd5c24560 freescriptable();
    }
  }
}

function function_5a3872c290cf4af7() {
  level.var_9b6a9b334971fc7a = getEnt("tdt_sc", "targetname");
  level.var_9b6a9b334971fc7a thread function_720be1df5a71a17();
}

function function_720be1df5a71a17() {
  self endon(#"death");

  while(isDefined(self)) {
    self waittill(#"damage", damage, eattacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, origin, angles, normal, inflictor);

    if(isPlayer(eattacker)) {
      if(smeansofdeath == "MOD_EXPLOSION" || smeansofdeath == "MOD_GRENADE_SPLASH" && !level utility::flag("ww_meat_spawned")) {
        level utility::flag_set("ww_meat_spawned");
        level.var_57129e676401b3ff = utility::spawn_model(%"sat_locust_zm_chester_01", (1290.59, 7596.61, 569.458));
        level.var_57129e676401b3ff hudoutlineenable("outline_depth_orange");
        playFXOnTag(level._effect[#"hash_f035928178dab68c"], level.var_57129e676401b3ff, "tag_origin");
        level.var_57129e676401b3ff utility::function_8001268940441423(level.var_57129e676401b3ff.origin, (1152.03, 7712.53, 490.735), (1182.15, 7644.64, 562.408), 0.5, undefined, 1);
        stopFXOnTag(level._effect[#"hash_f035928178dab68c"], level.var_57129e676401b3ff, "tag_origin");
        zm_quest::function_91f9590e98d57ff6(level.var_57129e676401b3ff.origin, &function_15666ead0d3894f0, &function_851c146b4db9eaca, "small");
      }
    }
  }
}

function function_15666ead0d3894f0(player) {
  self freescriptable();

  if(isDefined(level.var_57129e676401b3ff)) {
    level.var_57129e676401b3ff delete();
  }

  level.var_9b6a9b334971fc7a delete();
  zm_quest::function_b57dfe9625966b0b(#"hash_709d77ab2b2005c5", 0, #"Bait", 1);
  level utility::flag_clear("ww_quest_block_cr");
}

function function_635743201abf430(params) {
  round_number = zm_round_logic::function_c00961f92fc28240();
  special_round = zm_round_spawning::function_2aca523b730669ad(round_number);
  var_c23a8cb334b43f16 = params.fishing_hole.scriptable.var_c170a9e77722475d.origin;
  mid_point = params.fishing_hole.scriptable.var_c170a9e77722475d.origin + (0, 150, 200);
  ground_pos = utility::drop_to_ground(var_c23a8cb334b43f16, 10);

  if(round_number >= 35 && special_round && params.fishing_hole.groupid == "fishing_spot_3" && !level utility::flag("fish_spawned")) {
    level utility::flag_set("fish_spawned");
    level callback::remove("fergus_general_catch_success", &function_635743201abf430);
    level.fish = utility::spawn_model("vfx_animals_fish_med_school_disperse", var_c23a8cb334b43f16);
    level.fish hudoutlineenable("outline_depth_orange");
    playFXOnTag(level._effect[#"hash_f035928178dab68c"], level.fish, "tag_origin");
    level.fish utility::function_8001268940441423(params.fishing_hole.origin, ground_pos + (0, 10, 0), mid_point, 1.5, undefined, 1);
    stopFXOnTag(level._effect[#"hash_f035928178dab68c"], level.fish, "tag_origin");
    zm_quest::function_91f9590e98d57ff6(level.fish.origin, &function_3d5778298df30830, &function_851c146b4db9eaca, "small");
    level thread object_cleanup(level.fish);
  }
}

function function_e7019fbedb234e40(params) {
  if(isstartstr(self.subclass, "zombie_karkinos") && params.einflictor.var_fcda7168a743663a == "fire_trap_switch") {
    ground_pos = utility::drop_to_ground(self.origin, 10);
    level.var_e9558e0c79dfbe9e = utility::spawn_model("t10_food_lobster_01", ground_pos);
    level.var_e9558e0c79dfbe9e hudoutlineenable("outline_depth_orange");
    zm_quest::function_91f9590e98d57ff6(level.var_e9558e0c79dfbe9e.origin, &function_96c7b029a8a5c0ea, &function_851c146b4db9eaca, "small");
    level utility::flag_set("lobster_tail_spawned");
    level thread object_cleanup(level.var_e9558e0c79dfbe9e);
    level callback::remove("on_zombie_ai_killed", &function_e7019fbedb234e40);
  }
}

function function_3d5778298df30830(player) {
  self freescriptable();

  if(isDefined(level.fish)) {
    level.fish delete();
  }

  level utility::flag_set("fish_picked_up");
}

function function_96c7b029a8a5c0ea(player) {
  self freescriptable();
  level.var_e9558e0c79dfbe9e delete();
  level utility::flag_set("lobster_tail_picked_up");
}

function object_cleanup(item) {
  level endon(#"game_ended");
  wait 90;

  if(isDefined(item) && !level utility::flag("lobster_tail_picked_up")) {
    level utility::flag_clear("lobster_tail_spawned");
    item delete();
  }

  if(isDefined(item) && !level utility::flag("fish_picked_up")) {
    level utility::flag_clear("fish_spawned");
    item delete();
  }
}

function function_3968cd5b3c0a8e99() {
  level thread function_f0455727c434a739();
  Relic = % "hash_264618d7bc91d4d2";
  index = level.var_c4ffb30e278ebec8[Relic].portalindex;
  namespace_a6c33b614364964::portal_spawn("medium" + "_" + index, level.var_6db8e79c25b8c282[index], Relic);
  level utility::flag_set("yp_already_spawned");
  level utility::flag_set("cooking_portal_spawned");
}

function function_c456c4c9e25ff79d(params) {
  if(params.zone_struct.zone_name == "zone_robot_head" && !utility::ent_flag("player_in_head")) {
    utility::ent_flag_set("player_in_head");

    if(!level callback::exists("on_zombie_ai_killed", &function_39ba99f1e76a9ef6)) {
      level callback::add("on_zombie_ai_killed", &function_39ba99f1e76a9ef6);
    }

    self.var_3d6e5b2ed54269b1 = 0;
    return;
  }

  if(params.zone_struct.zone_name != "zone_robot_head" && utility::ent_flag("player_in_head")) {
    utility::ent_flag_clear("player_in_head");
    self.var_3d6e5b2ed54269b1 = 0;
  }
}

function function_39ba99f1e76a9ef6(params) {
  if(isPlayer(params.eattacker) && self.last_dmg_struct.biscritical && params.eattacker utility::ent_flag("player_in_head")) {
    params.eattacker.var_3d6e5b2ed54269b1++;
    iprintlnbold("Critical kills in head: " + params.eattacker.var_3d6e5b2ed54269b1);

    if(params.eattacker.var_3d6e5b2ed54269b1 >= 5) {
      level callback::remove("zone_changed", &function_c456c4c9e25ff79d);
      level callback::remove("on_zombie_ai_killed", &function_39ba99f1e76a9ef6);
      function_db45f32ca6c13d2f();
    }
  }
}

function function_db45f32ca6c13d2f() {
  if(!level utility::flag("music_box_portal_spawned")) {
    level thread function_f0455727c434a739();
    Relic = % "hash_123e7ddc71d8e14f";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("music_box_portal_spawned");
  }
}

function function_953ad4ae3db80899() {
  level.var_7026012f7b88be74 = spawn("script_model", (7062.78, 9711.88, 671.34));
  level.var_7026012f7b88be74.angles = (358.701, 149.145, 2.40049);
  level.var_7026012f7b88be74 setscale(0.75);
  level.var_7026012f7b88be74 setModel("wm_ob_mrp");
  level.var_1eee6272f7e64f4b = zm_quest::function_91f9590e98d57ff6(level.var_7026012f7b88be74.origin, &function_602e0fe52e834320, &function_851c146b4db9eaca, "small");
  level.var_b24138012ff2c852 = utility::spawn_model(%"zm_sat_r_prop", (1244.68, 5922.94, 67.867), (0.272183, 220.296, -90.6443));
  level.var_eedaed3d09e8e235 = zm_quest::function_91f9590e98d57ff6(level.var_b24138012ff2c852.origin, &function_b4321b0de24f185f, &function_851c146b4db9eaca, "small");
  level.var_501cb3cb5069f3f0 = utility::spawn_model(%"zm_sat_h_prop", (6470.2, 9624.98, 694.289), (0, 0, 0));
  level.var_9a563f92fe3795f = zm_quest::function_91f9590e98d57ff6(level.var_501cb3cb5069f3f0.origin, &function_e25eb47a3b448789, &function_851c146b4db9eaca, "small");
}

function function_851c146b4db9eaca(interact, player) {
  return {
    #string: &"", #type: "HINT_NOBUTTON"};
}

function function_602e0fe52e834320(player) {
  level endon(#"game_ended");
  level.var_7026012f7b88be74 delete();
  level.var_1eee6272f7e64f4b freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level utility::flag_set("motel_peeks_picked_up");
  function_54ef1302320ef7a8();
}

function function_b4321b0de24f185f(player) {
  level endon(#"game_ended");
  level.var_b24138012ff2c852 delete();
  level.var_eedaed3d09e8e235 freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level utility::flag_set("radio_cr_picked_up");
  function_54ef1302320ef7a8();
}

function function_e25eb47a3b448789(player) {
  level endon(#"game_ended");
  level.var_501cb3cb5069f3f0 delete();
  level.var_9a563f92fe3795f freescriptable();
  player thread utility::function_72b6372d2d8c997("iw8_ges_plyr_loot_pickup", 1);
  level utility::flag_set("helmet_cr_picked_up");
  function_54ef1302320ef7a8();
}

function function_54ef1302320ef7a8() {
  if(level utility::flag("motel_peeks_picked_up") && level utility::flag("radio_cr_picked_up") && level utility::flag("helmet_cr_picked_up")) {
    level.var_ec8dbccc455b3762 = zm_quest::function_91f9590e98d57ff6((7388.09, 10293.9, 691.476), &function_b7f8e7a3826eb037, &function_851c146b4db9eaca, "small");
  }
}

function function_b7f8e7a3826eb037(player) {
  level endon(#"game_ended");

  if(level utility::flag("rr_scene_complete")) {
    level.var_ec8dbccc455b3762 freescriptable();
    var_b76d7e40e851276e = spawn("script_model", (7388.09, 10293.9, 691.476));
    var_b76d7e40e851276e.angles = (9.19203, 180.253, 2.1211);
    var_b76d7e40e851276e setscale(1.5);
    var_b76d7e40e851276e setModel("wm_ob_mrp");
    utility::spawn_model(%"zm_sat_r_prop", (7380.77, 10293.7, 691.643), (13.174, 202.732, -38.4572));
    helmet = spawn("script_model", (7385.88, 10294, 710.106));
    helmet.angles = (359.237, 282.786, -24.5999);
    helmet setscale(1.75);
    helmet setModel(%"zm_sat_h_prop");
    level utility::flag_set("throne_peeks_placed");
    function_c6189cc49267b10d();
  }
}

function function_c6189cc49267b10d() {
  if(level utility::flag("throne_peeks_placed")) {
    level thread function_f0455727c434a739();
    Relic = % "hash_3994b3eb24ea7a7d";
    index = level.var_c4ffb30e278ebec8[Relic].portalindex;
    namespace_a6c33b614364964::portal_spawn("hard" + "_" + index, level.var_6f3871e3c5318901[index], Relic);
    level utility::flag_set("rp_already_spawned");
    level utility::flag_set("agarthan_device_portal_spawned");
  }
}

function private function_73c9bcc0bccf708c() {
  devgui::function_9082edeb5db93280("<dev string:x33>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x53>", &function_5b3ae4475a5a278d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x5d>", "<dev string:x7d>", &function_e4bae8d991abe684);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x93>", "<dev string:xb3>", &function_2308fe5e663014c9);
  devgui::function_77df7fe7dd273e10();
}

function function_5b3ae4475a5a278d() {
  if(isDefined(level.var_4d7338dd1052341e)) {
    level.var_4d7338dd1052341e freescriptable();
  }

  level.var_4d7338dd1052341e = spawnscriptable("<dev string:xc0>", (4841.15, 3927.39, 176.71), (0, 30.5997, 0));
}

function function_e4bae8d991abe684() {
  if(!isDefined(level.var_4d7338dd1052341e)) {
    level.var_4d7338dd1052341e = spawnscriptable("<dev string:xc0>", (4841.15, 3927.39, 176.71), (0, 30.5997, 0));
  }

  level.var_4d7338dd1052341e setscriptablepartstate("<dev string:xcc>", "<dev string:xd0>");
}

function function_2308fe5e663014c9() {
  if(!isDefined(level.var_4d7338dd1052341e)) {
    level.var_4d7338dd1052341e = spawnscriptable("<dev string:xc0>", (4841.15, 3927.39, 176.71), (0, 30.5997, 0));
  }

  level.var_4d7338dd1052341e setscriptablepartstate("<dev string:xd6>", "<dev string:xdf>");
}

# /