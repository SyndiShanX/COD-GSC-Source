/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ed5c8921b4c1572.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\currency.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_b4f8beeca5404ee1;

function private autoexec __init__system__() {
  system::register("specialty_vulture_aid", undefined, &__init__, undefined);
}

function autoexec preinit() {
  level callback::add(#"register_perk", &function_86f88f5c5daaefd5);
}

function __init__() {
  level thread function_3cdfd0ddf6e86470();
}

function function_86f88f5c5daaefd5(params) {
  bundle = level.perkbundles["specialty_vulture_aid"];

  if(!bundle) {
    return;
  }

  if(isfunction(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_vulture_aid", &function_607c1a7db3abbf01, &function_d73562237bebfda7);
  }
}

function function_3cdfd0ddf6e86470() {
  if(!level.var_c86b662f976464a8) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_init("specialty_vulture_aid" + "init_complete");
  level._effect["vulture_aid_m_attack_fx"] = loadfxasset("vfx_t10_gameplay_zm_a_mod_attack");
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  str_currency = currency::function_445f3db498a93435("specialty_vulture_aid");
  var_fcb7626c79b3c98f = currency::get_perk_machine_cost("specialty_vulture_aid");
  level thread zombie_perks::function_a01321e09bcca843("specialty_vulture_aid", str_currency, var_fcb7626c79b3c98f, &function_607c1a7db3abbf01, &function_d73562237bebfda7);
  callback::add("on_zombie_ai_killed", &function_ad230a47a7aa7f54);
  level utility::flag_set("specialty_vulture_aid" + "init_complete");
  scriptable::scriptable_addnotifycallback("vulture_aid_attack", &function_d0d1546369c08275);
}

function function_607c1a7db3abbf01() {
  function_761bccfac9a60012();
}

function function_d73562237bebfda7(var_d93428f5ff5cb05d, str_perk, str_result, var_e97a4f4962bc3f25) {
  function_a2ad222cee640ae0();
}

function function_761bccfac9a60012() {
  zombie_perks::function_5d65c3d58cc084ec("specialty_vulture_aid");
  callback::callback("give_vulture_aid");
}

function function_a2ad222cee640ae0() {
  zombie_perks::function_25539251d02082("specialty_vulture_aid");
}

function function_ad230a47a7aa7f54(params) {
  if(!isagent(self) || !isalive(params.eattacker)) {
    return;
  }

  if(!params.eattacker zombie_perks::has_perk("specialty_vulture_aid")) {
    return;
  }

  if(self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f) {
    return;
  }

  var_8cf46c187ecd0579 = level.perkbundles["specialty_vulture_aid"].var_f25d9b66608cc0e2;
  dropped_item = utility::percent_chance(level.perkbundles["specialty_vulture_aid"].var_c30ee4a155a9ea2f ?? 50);
  var_149193b37ce2e826 = level.perkbundles["specialty_vulture_aid"].var_91a690d121868494 ?? 0.2;

  if(isDefined(var_8cf46c187ecd0579) && isalive(params.eattacker) && dropped_item) {
    spawn_options = common_item::function_65c7b093a7001815(self.var_5e0be30a5816a64d, self.angles);
    spawn_options.dropradiusscale = var_149193b37ce2e826;
    spawn_options.var_4a4b419f66681601 = [params.eattacker];
    spawn_options.var_c580c0e8b49f1fcc = 1;
    item = params.eattacker common_item::function_38cde6a6acb68ea6(var_8cf46c187ecd0579, 1, spawn_options);

    if(isarray(item) && isDefined(item[0])) {
      item[0].owner = params.eattacker;
      primary_weapons = item[0].owner getweaponslistprimaries();

      if(isDefined(item[0].type) && isstartstr(item[0].type, "zmloot_ammo_vultureaid")) {
        item[0].var_1a82ea81e4335d1a = level.perkbundles["specialty_vulture_aid"].var_2d64a284f5d01b3 ?? 0.01;
        item[0].var_5efacbf4bc864893 = level.perkbundles["specialty_vulture_aid"].var_1e6478f8c295ebc1 ?? 0.2;
        item[0].var_c1fccb53c0121a8 = level.perkbundles["specialty_vulture_aid"].var_29d3f6d82bdaf5da ?? 0.05;
        item[0].var_280e80414af5cabd = level.perkbundles["specialty_vulture_aid"].var_52f01cd4c0642093 ?? 0;
        item[0].var_319af4bdf57f5b2f = level.perkbundles["specialty_vulture_aid"].var_d3895eb3e671a871 ?? 1;

        if(params.eattacker utility::callsharedfunc(#"zombie", #"hash_5b5c73998683a47", #"vulture_aid_parting_gift")) {
          item[0].var_1a82ea81e4335d1a = level.zombie_augments[#"vulture_aid_parting_gift"].var_6406bc09d53992e7 ?? 0.01;
        }
      }
    }
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_714e4483f900e0b8")) {
    var_20a9d5ca930e86e1 = ["equip_grappling_hook", "equip_grappling_hook_upgraded"];
    params.var_20a9d5ca930e86e1 = var_20a9d5ca930e86e1;
    utility::callsharedfunc(#"zombie", #"hash_714e4483f900e0b8", params);
  }
}

function function_d0d1546369c08275(instance, note, param, var_64ffacba090c91be) {
  triggermaxsize = 80;
  position = instance.entity gettagorigin("tag_hint") + anglesToForward(instance.entity.angles) * 20;
  ai_array = getaiarrayinradius(position, triggermaxsize, "team_two_hundred");

  foreach(ai in ai_array) {
    if(isalive(ai) && isagent(ai)) {
      if(ai.aicategory == "normal") {
        ai.forceannihilate = 1;
        ai dodamage(ai.health, position, undefined, undefined, "MOD_MELEE");
        continue;
      }

      ai dodamage(ai.health * 0.2, position, undefined, undefined, "MOD_MELEE");
    }
  }

  waitframe();
  playFX(level._effect["vulture_aid_m_attack_fx"], position);
}