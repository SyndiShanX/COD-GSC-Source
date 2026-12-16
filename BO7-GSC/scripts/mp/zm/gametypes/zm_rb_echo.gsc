/**************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\gametypes\zm_rb_echo.gsc
**************************************************/

#using scripts\mp\zm\systems\zm_laststand.gsc;
#using script_1ade2fa7cae9593d;
#using scripts\mp\zm\systems\zm_curse_inducer.gsc;
#using scripts\mp\zm\systems\zm_fasttravel.gsc;
#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\augments\zombie_augments.gsc;
#using scripts\mp\zm\systems\zm_armor.gsc;
#using scripts\mp\currency.gsc;
#using scripts\mp\weaponmetadata.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_49e4a4c208f44b76;
#using script_4ceb91afc83c5e1;
#using scripts\mp\zm\systems\zm_round_spawning.gsc;
#using scripts\mp\pack_a_punch.gsc;
#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_5560f3066718e34c;
#using scripts\mp\doorbuy.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_734dce84c468439b;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\mp\content_manager.gsc;
#using scripts\mp\zm\gametypes\zm_rb.gsc;
#using script_9b5f893c39bde3a;
#using script_c9364426f358755;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\visibility_mode;
#using scripts\common\weapon;
#using scripts\mp\armor;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\class;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\playerachievements;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;

#namespace zm_rb_echo;

function private autoexec __init__system__() {
  system::register(#"zm_rb_echo", #"hash_57d064258c711271", &pre_main, &post_main);
}

function main() {
  if(!function_71f346cd7ddd0613()) {
    return;
  }

  zm_rb::main();
  level thread function_5e6c1bbf08406e7c();
  utility::add_fx("vfx_essence_sign", "vfx_jup_ob_gameplay_zm_essence_container_sm");
}

function private pre_main() {
  if(!function_71f346cd7ddd0613()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  [[level.var_2add2332a4635bbb.create_script_func]]();
  level.var_2877abcdb93fa63e = 1;
  level.var_f26901c860968ae9 = 1;
  level.var_8a98c33a6b47db4a = 1;
  level.var_4be693528db27813 = &function_9bd4aa58f8aee070;
  function_7be039dfb809a6e3();
  setdvarifuninitialized(@ "hash_1a200a5b437d0133", 1);

  foreach(str_flag in level.var_2add2332a4635bbb.var_7a3684a13718a7 ?? []) {
    function_5facde78949e303f(str_flag);
  }

  level.var_6b28f0a43ed09cc = &function_50fe2b88556cf38a;
  callback::add("on_player_hotjoin_spectate", &function_9707356b9da2a1d7);
  level utility::flag_set("zm_rb_echo_pre_main_complete");
}

function private function_5facde78949e303f(str_flag) {
  switch (str_flag) {
    case #"hash_8bbc720ec066d53e":
      level.var_b71eb502934eb3cd = 1;
      break;
    case #"hash_72f3cd567bd48410":
      level.var_a43b8b0d6b71d0a1 = 1;
      break;
    default:
      assert(0, "<dev string:x39>" + str_flag + "<dev string:x64>");
      break;
  }
}

function private function_7be039dfb809a6e3() {
  level.var_81a2e10a67d09162 = undefined;
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_c4ed9a51d5fce004", &function_4336a44932fbf4c6);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_78de8874248212c3", &function_1a2d26e16b6aebcf);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_d37fbe68389463f9", &function_eae81e972be31ab5);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_ab3bff0597479fbb", &function_1efb7e2d21257d7f);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_5d18d2ad12102cce", &function_dd46dff1f32f74d2);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_c84cf21c5ea2259", &function_ede012a042a1e475);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_a89b70835b81e289", &function_88e35cca694c6fcd);
  level utility::registersharedfunc(#"hash_b3c4d2efd5e41e30", #"hash_c6cf0dc28815b1a", &function_2aff2760352e7afe);
}

function function_4336a44932fbf4c6(var_1e7a85b9f5d7d8e5) {
  level.var_81a2e10a67d09162 = var_1e7a85b9f5d7d8e5;
}

function private function_7d3e45d7e3420e44() {
  assert(isDefined(level.var_2add2332a4635bbb), "<dev string:x66>");
  assert(isDefined(level.var_2add2332a4635bbb.create_script_func), "<dev string:xbd>");
  assert(isDefined(level.var_2add2332a4635bbb.var_bcf87c357a7634ec), "<dev string:xf1>");
  assert(isDefined(level.var_2add2332a4635bbb.var_8074703df595efae), "<dev string:x125>");
  assert(isDefined(level.var_2add2332a4635bbb.var_4aa676077979d1dd), "<dev string:x15b>");
  assert(isDefined(level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c), "<dev string:x190>");
  assert(isDefined(level.var_2add2332a4635bbb.var_8eac6e744e8c5bf1), "<dev string:x1cc>");
}

function private post_main() {
  if(!function_71f346cd7ddd0613()) {
    return;
  }

  function_7d3e45d7e3420e44();
  function_1ef78a0e3bc62b40();
  level._effect["echo_portal_teleport_3p"] = loadfxasset("vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  function_85de097d9835fbfd();
  function_12d55f6a737795b9();
  level thread function_6e4066f97409fbef();
  function_cf84442771fceb67();
  function_aa7484b026c94c2b();
  function_24ecb66295f8f2e5();
  function_2c9ca6bc8da0b125();
  level.echo_portals = [];
  level.var_2099a31bd7242769 = [];
  level.var_426524a88a587a04 = [];
  level.var_8f9e5e6c5e6959a3 = "";
  level.var_b71496deb2f6852e = 1;
  function_1743d8e97e350646();
  function_4dd7b85873427fd();
  function_163f1c895105f646();
  level.var_ec48a8802bc5bec1 = &function_725a65a77daacfac;
  level thread utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_16f7a837e5dabe5f");
  level thread utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_3b26c24c45b712a3");
  level callback::add(#"player_spawned", &function_92bcaa1f58045f02);
  level callback::add(#"player_connect", &function_302abc17beca67c2);
  level callback::add(#"hash_22fdd0c3eb081084", &function_3b20acf2a09b6561);

  iprintlnbold("<dev string:x1fe>" + level.var_ad0c50e3383a3d97.size + "<dev string:x21e>");

  level thread function_540a8e92136bd018();
  level thread function_84e945a31804e3ad();
  level thread zm_round_spawning::function_c134fd55f45903e6(level.var_ff633893b6fa75c3.var_476de8df6b95d2f6, 1);
  level.var_545d992d40a9d7de = &function_8cde626170fb15b0;
  level.var_6781718da4f78d1c.spawndelay = 0.5;
  level callback::add("on_zombie_ai_spawned", &function_ca646f852e9d0d35);
  level callback::add("on_zombie_ai_spawned", &function_ababdb4db38b0d7b);
  function_5e1c509a0fa6c934();
  level callback::add("on_powerup_nuke_pickup", &function_aeb4a44969920364);
  level thread namespace_1fd313b1d0d63e6b::function_1682ed43380d6452();
  level thread function_6b3b838e36a620ae();

  level thread function_aac14197b12f159f();
  level thread function_8e780e0a9a12304d();
  level thread namespace_1fd313b1d0d63e6b::function_d3a5a539b3bb20e1();
  function_e0caf6c024281bbb();

  function_2a5128c332a620ea();
}

function private function_2a5128c332a620ea() {
  if(!getdvarint(@ "hash_355264c46b268345", 0)) {
    return;
  }

  if(!(level.var_2add2332a4635bbb.var_d23b400600effd18 ?? 0)) {
    return;
  }

  var_c509fbbab288a520 = utility::getStructArray("curse_inducer", "targetname");

  if(!var_c509fbbab288a520.size) {
    iprintlnbold("<dev string:x230>");

    return;
  }

  level.var_f3262792261367c6 = [];

  foreach(var_16af6624858ffa21 in var_c509fbbab288a520) {
    var_6c5ea5e7f0c17c8d = var_16af6624858ffa21.script_noteworthy;

    if(isDefined(var_6c5ea5e7f0c17c8d)) {
      level.var_f3262792261367c6[var_6c5ea5e7f0c17c8d] = var_16af6624858ffa21;
    }
  }

  var_4803645b4f2e603b = utility::registersharedfunc(#"curse_inducer", #"hash_49a2df9ae8bd04b9", &function_f1b9d6589b42dcc3);
  var_cd3fdf9590d7ee1d = level.var_2add2332a4635bbb.var_1ea74a4676fa9871;
  namespace_8e1a3e79f02ee303::function_5c7ec33581a52ca4(var_cd3fdf9590d7ee1d, var_4803645b4f2e603b);

  if(isDefined(level.var_fa6a79a281dfe2a3)) {
    level.var_eab836491208ed9f = 1;
  }
}

function private function_f1b9d6589b42dcc3() {
  return level.var_f3262792261367c6[level.var_2add2332a4635bbb.var_8074703df595efae];
}

function function_6b3b838e36a620ae() {
  level utility::flag_wait_all("StartGameTypeCallbackFinished", "zombie_perks_init_complete");
  wait 0.1;
  level._custom_perks["specialty_z_mod"] = undefined;
}

function private function_5e6c1bbf08406e7c() {
  level utility::flag_wait("begin_round_logic");
  func = utility::getsharedfunc(#"zm_rb_echo", #"intro_sequence");

  if(isDefined(func)) {
    level thread[[func]]();
    return;
  }
}

function private function_540a8e92136bd018() {
  level utility::flag_wait("begin_round_logic");

  if(level.var_2add2332a4635bbb.var_fa13ef47a8925257 ?? 0) {
    doorbuy::function_c709b3a87635155e();
  } else {
    foreach(s_doorbuy in level.a_s_doorbuys) {
      if(s_doorbuy isscriptable() || !isent(s_doorbuy) && s_doorbuy isscriptableinstance()) {
        if(s_doorbuy getscriptablehaspart("icon") && self getscriptableparthasstate("icon", "hide")) {
          s_doorbuy utility::ent_flag_wait("minimap_floor_setup_complete");
          s_doorbuy calloutmarkerping::function_608710c894185549();
          s_doorbuy setscriptablepartstate("icon", "hide");
        }
      }

      foreach(door in s_doorbuy.doors) {
        if(isDefined(door.var_954ab25ca7274839)) {
          door.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
          door.var_954ab25ca7274839 freescriptable();
        }
      }

      if(s_doorbuy.interact) {
        s_doorbuy.interact delete();
      }

      if(isDefined(s_doorbuy.var_954ab25ca7274839)) {
        s_doorbuy.var_954ab25ca7274839 calloutmarkerping::function_608710c894185549();
        s_doorbuy.var_954ab25ca7274839 freescriptable();
      }
    }
  }

  if(isDefined(level.var_2add2332a4635bbb.var_4a2c2959ee1a04b2)) {
    zone_manager::function_b59ce32b3b1a7b17(level.var_2add2332a4635bbb.var_4a2c2959ee1a04b2, 1);
  }

  if(level.var_2add2332a4635bbb.var_f2ca359ba559c822 ?? 0) {
    foreach(var_cfdcb332178e0755 in level.var_2add2332a4635bbb.var_8eac6e744e8c5bf1) {
      foreach(var_4cdafb4532dd9de4 in var_cfdcb332178e0755) {
        zone_manager::function_b59ce32b3b1a7b17(var_4cdafb4532dd9de4, 1);
      }
    }
  }

  function_45e3d1f9c4799e62(level.var_2add2332a4635bbb.var_8074703df595efae);
}

function private function_71f346cd7ddd0613() {
  return game_utility::getgametype() == "zm_rb_echo";
}

function private function_85de097d9835fbfd() {
  var_23d56965a546c812 = getdvarint(@ "hash_6b4b2a2350b69461", 0);

  switch (var_23d56965a546c812) {
    case 1:
      level.var_ff633893b6fa75c3 = {
        #var_476de8df6b95d2f6: level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c, #var_e6cc809893320971: [ &function_4b2985c54da15df0], #var_272915a5526bc115: [20], #var_f86c7c66df8d11d6: "zombie_ghoul_hvt_echo", #var_23d56965a546c812: 1
      };
      break;
    case 2:
      level.var_ff633893b6fa75c3 = {
        #var_476de8df6b95d2f6: level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c, #var_e6cc809893320971: [ &function_a859b8fe6bb38a40], #var_272915a5526bc115: [20], #var_f86c7c66df8d11d6: "zombie_amalgam_hvt_echo", #var_23d56965a546c812: 2
      };
      break;
    case 3:
      level.var_ff633893b6fa75c3 = {
        #var_476de8df6b95d2f6: level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c, #var_e6cc809893320971: [ &function_4e56b1c0b59df2fb], #var_272915a5526bc115: [20], #var_f86c7c66df8d11d6: "zombie_abom_hvt_echo", #var_23d56965a546c812: 3
      };
      break;
    case 4:
      var_13b1c2430cd7c947 = arrayrandomize([ &function_4b2985c54da15df0, &function_4e56b1c0b59df2fb, &function_a859b8fe6bb38a40]);
      level.var_ff633893b6fa75c3 = {
        #var_476de8df6b95d2f6: level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c, #var_e6cc809893320971: var_13b1c2430cd7c947, #var_272915a5526bc115: [20, 30, 40], #var_f86c7c66df8d11d6: "zombie_amalgam", #var_23d56965a546c812: 4
      };
      break;
    default:
      level.var_ff633893b6fa75c3 = {
        #var_476de8df6b95d2f6: level.var_2add2332a4635bbb.var_ecaa27f35aef5b3c, #var_e6cc809893320971: [], #var_272915a5526bc115: [], #var_f86c7c66df8d11d6: undefined, #var_23d56965a546c812: 0
      };
      break;
  }

  iprintlnbold("<dev string:x280>" + var_23d56965a546c812);

  if(level.var_ff633893b6fa75c3.var_272915a5526bc115.size) {
    level.var_cf5927ac4c367a67 = 1;
    level.var_592e0ef82d974fe7 = 0;
    level.var_bcdcacffcfacfe95 = level.var_ff633893b6fa75c3.var_272915a5526bc115.size;
    return;
  }

  level.var_cf5927ac4c367a67 = 0;
  level.var_592e0ef82d974fe7 = 0;
  level.var_bcdcacffcfacfe95 = 0;
}

function private function_12d55f6a737795b9() {
  level.var_f6902967d180948a = [{
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 80, #type: "rarity_upgrade"}, {
    #var_48b7be3f6289b25f: 15, #var_f023b791f94a8a51: undefined, #weight: 30, #type: "pap1"}, {
    #var_48b7be3f6289b25f: 25, #var_f023b791f94a8a51: 10, #weight: 50, #type: "pap2"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: 20, #weight: 25, #type: "pap3"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: 20, #weight: 15, #type: "pap4"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 1520, #type: "ammo_mod"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 30, #type: "wonder_weapon"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 1520, #type: "perk"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 100, #type: "essence"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 80, #type: "field_upgrade"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 300, #type: "loadout_refill"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 80, #type: "armor_upgrade"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 40, #type: "golden_armor"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 500, #type: "augment"}, {
    #var_48b7be3f6289b25f: undefined, #var_f023b791f94a8a51: undefined, #weight: 1500, #type: "weapon"}];
  level.var_1bc7a9eda89a078d = level.var_7b4a8d359bf67f40 ?? 0;
  level.var_81ce411cb6528e21 = [{
    #weight: 500, #type: "weapon_ar", #class: "ar"}, {
    #weight: 500, #type: "weapon_smg", #class: "smg"}, {
    #weight: 500, #type: "weapon_lmg", #class: "lmg"}, {
    #weight: 500, #type: "weapon_sh", #class: "sh"}, {
    #weight: 500, #type: "weapon_sn", #class: "sn"}, {
    #weight: 500, #type: "weapon_dm", #class: "dm"}, {
    #weight: 500, #type: "weapon_pi", #class: "pi"}, {
    #weight: 500, #type: "weapon_melee", #class: "me"}];
  level.var_b1f66e209d5b5c60 = [200, 700, 100];
  level.var_e1277df6c7b0d16e = [{
    #weight: 800, #perk: "specialty_juggernog"}, {
    #weight: 800, #perk: "specialty_quickrevive"}, {
    #weight: 800, #perk: "specialty_speedcola"}, {
    #weight: 600, #perk: "specialty_staminup"}, {
    #weight: 400, #perk: "specialty_deadshot"}, {
    #weight: 400, #perk: "specialty_death_perception"}, {
    #weight: 800, #perk: "specialty_elemental_pop"}, {
    #weight: 300, #perk: "specialty_phd_flopper"}, {
    #weight: 300, #perk: "specialty_vulture_aid"}, {
    #weight: 400, #perk: "specialty_m_mod"}, {
    #weight: 400, #perk: "specialty_d_mod"}, {
    #weight: 800, #perk: "specialty_w_mod"}, {
    #weight: 800, #perk: "specialty_y_mod"}];
  level.var_5e4906d509cd618f = [{
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_brainrot", #weight: 500, #ammo_mod: "brainrot"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_cryofreeze", #weight: 500, #ammo_mod: "cryofreeze"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_deadwire", #weight: 500, #ammo_mod: "deadwire"}, {
    #var_afdcadb44a80e6a2: "fw_ammomod_sat", #weight: 500, #ammo_mod: "fw_ammomod"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_napalmburst", #weight: 500, #ammo_mod: "napalmburst"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_lightray", #weight: 500, #ammo_mod: "lightray"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_shadowvortex", #weight: 500, #ammo_mod: "shadowvortex"}, {
    #var_afdcadb44a80e6a2: "zm_t10_ammomod_shatterblast", #weight: 500, #ammo_mod: "shatterblast"}];
  level.var_108676f50d3d5999 = [{
    #weight: 500, #field_upgrade: "super_aether_shroud"}, {
    #weight: 500, #field_upgrade: "super_energy_mine"}, {
    #weight: 500, #field_upgrade: "super_frenzied_guard"}, {
    #weight: 500, #field_upgrade: "super_frost_blast"}, {
    #weight: 500, #field_upgrade: "super_healing_aura"}, {
    #weight: 500, #field_upgrade: "super_tesla_storm"}, {
    #weight: 500, #field_upgrade: "super_dark_flare"}, {
    #weight: 500, #field_upgrade: "super_mary_paris"}, {
    #weight: 500, #field_upgrade: "super_toxic_growth"}, {
    #weight: 500, #field_upgrade: "super_wiley_fox"}];
  level.var_98451248a70b7bb3 = [];
  level.var_98451248a70b7bb3["specialty_juggernog"] = [#"juggernog_well_constructed", #"juggernog_juggernaut", #"juggernog_turtle_shell", #"juggernog_reactive_armor", #"juggernog_thicker_plates", #"juggernog_retaliation", #"juggernog_iron_core", #"juggernog_perfect_counter"];
  level.var_98451248a70b7bb3["specialty_quickrevive"] = [#"quick_revive_die_hard", #"quick_revive_escape_plan", #"quick_revive_last_chance", #"quick_revive_dying_wish", #"quick_revive_adrenaline_rush"];
  level.var_98451248a70b7bb3["specialty_speedcola"] = [#"speedcola_faster_field_upgrade", #"speedcola_phantom_reload", #"speedcola_classic_formula", #"speedcola_faster_equipment", #"speedcola_faster_switch", #"speedcola_sprint_reload"];
  level.var_98451248a70b7bb3["specialty_staminup"] = [#"staminup_endurance", #"staminup_multitask", #"staminup_speed_boost", #"staminup_slippery_target", #"staminup_stalker", #"staminup_light_footed", #"staminup_guns_up", #"staminup_footwork"];
  level.var_98451248a70b7bb3["specialty_deadshot"] = [#"deadshot_first_strike", #"deadshot_piercing_rounds", #"deadshot_critical_efficiency", #"deadshot_fmj", #"deadshot_gunslinger", #"deadshot_dead_heat", #"deadshot_dead_to_rights"];
  level.var_98451248a70b7bb3["specialty_death_perception"] = [#"deathperception_birds_eye_view", #"deathperception_critical_eye", #"deathperception_death_stare", #"deathperception_extra_change", #"deathperception_further_insight", #"deathperception_hidden_gems", #"deathperception_sixth_sense"];
  level.var_98451248a70b7bb3["specialty_elemental_pop"] = [#"elemental_pop_advantage", #"elemental_pop_elemental_protection", #"elemental_pop_tuned_frequency", #"elemental_pop_electric_cherry", #"elemental_pop_elemental_equipment", #"elemental_pop_more_pop", #"elemental_pop_refresh_mint", #"elemental_pop_rainbow_pop"];
  level.var_98451248a70b7bb3["specialty_phd_flopper"] = [#"phdflopper_slider", #"phdflopper_explosive_fall", #"phdflopper_hair_trigger", #"phdflopper_safe_slide", #"phdflopper_shove", #"phdflopper_slide_boost", #"phdflopper_double_whammy", #"phdflopper_wall_flopper"];
  level.var_98451248a70b7bb3["specialty_vulture_aid"] = [#"vulture_aid_camouflage", #"vulture_aid_condors_reach", #"vulture_aid_fetidupgraid", #"vulture_aid_picky_eater", #"vulture_aid_extra_serving", #"vulture_aid_replate"];
  level.var_98451248a70b7bb3["specialty_m_mod"] = [#"m_mod_hidden_impact", #"m_mod_overwhelming_force", #"m_mod_pressure_points", #"m_mod_backpedal", #"m_mod_vampirism", #"m_mod_faster_melee", #"m_mod_panic_knife", #"m_mod_closing_argument"];
  level.var_98451248a70b7bb3["specialty_d_mod"] = [#"d_mod_double_jeopardy", #"d_mod_double_or_nothing", #"d_mod_double_play", #"d_mod_double_standard", #"d_mod_double_time", #"d_mod_double_impact", #"d_mod_double_dealer", #"d_mod_low_ammo"];
  level.var_98451248a70b7bb3["specialty_w_mod"] = [#"w_mod_extension", #"w_mod_haste", #"w_mod_demon_mask", #"w_mod_savior", #"w_mod_will_o_wisp", #"w_mod_lure", #"w_mod_pretty_mask", #"w_mod_fetcher"];
  level.var_98451248a70b7bb3["specialty_y_mod"] = [#"hash_2e6d8d4ba0bb588", #"hash_60fc1b7dd874df02", #"hash_3e927067b70622c2", #"hash_36b4c021f21444c4", #"hash_bb2fae4f9b121e13", #"hash_18a7813e613476d", #"hash_b61cae07ff0b8ec6", #"hash_e4d96d8d913d6331"];
  level.var_6c3426d7b2e5e264 = [];
  level.var_6c3426d7b2e5e264["cryofreeze"] = [#"cryofreeze_big_game", #"cryofreeze_ice_cloud", #"cryofreeze_full_frost", #"cryofreeze_damage_boost", #"cryofreeze_focus", #"cryofreeze_extension", #"cryofreeze_aoe_proc", #"cryofreeze_post_freeze_damage"];
  level.var_6c3426d7b2e5e264["brainrot"] = [#"brainrot_big_game", #"brainrot_extension", #"brainrot_haste", #"brainrot_explosive", #"brainrot_bloat", #"brainrot_plague", #"brainrot_irradiated", #"brainrot_more_damage"];
  level.var_6c3426d7b2e5e264["deadwire"] = [#"deadwire_big_game", #"deadwire_extension", #"deadwire_damage_boost", #"deadwire_haste", #"deadwire_chain_lightning", #"deadwire_lightning_strike", #"deadwire_aftershock", #"deadwire_ball_lightning"];
  level.var_6c3426d7b2e5e264["napalmburst"] = [#"napalmburst_big_game", #"napalmburst_contact_burn", #"napalmburst_damage_boost", #"napalmburst_extension", #"napalmburst_incendiary", #"napalmburst_pyro", #"napalmburst_backdraft", #"napalmburst_petrol"];
  level.var_6c3426d7b2e5e264["shatterblast"] = [#"shatterblast_big_game", #"shatterblast_blast_boost", #"shatterblast_blast_chain", #"shatterblast_blast_repair", #"shatterblast_blast_wave", #"shatterblast_blast_zone", #"shatterblast_blast_off", #"shatterblast_blast_shield"];
  level.var_6c3426d7b2e5e264["shadowvortex"] = [#"shadowvortex_big_game", #"shadowvortex_explosive_rain", #"shadowvortex_topple_danger", #"shadowvortex_supermassive", #"shadowvortex_targeted", #"shadowvortex_haste", #"shadowvortex_blackhole", #"shadowvortex_reload"];
  level.var_6c3426d7b2e5e264["lightray"] = [#"lightray_antibiotic", #"lightray_big_game", #"lightray_dual_action", #"lightray_express_remedy", #"lightray_extra_strength", #"lightray_longer_life", #"lightray_booster_shot", #"lightray_mitosis"];
  level.var_6c3426d7b2e5e264["fw_ammomod"] = [#"fw_big_game", #"fw_condensed_yield", #"fw_starlight", #"fw_farfalle", #"fw_weeping_willow", #"fw_big_bang", #"fw_fire_wheel", #"fw_haste"];
  level.var_151effd1b9580cae = [];
  level.var_151effd1b9580cae["super_aether_shroud"] = [#"aether_shroud_aether_dash", #"aether_shroud_shadow_blade", #"aether_shroud_group_shroud", #"aether_shroud_otherworldly_reload", #"aether_shroud_high_capacity", #"aether_shroud_extension", #"aether_shroud_afterimage", #"aether_shroud_taken"];
  level.var_151effd1b9580cae["super_energy_mine"] = [#"energy_mine_carousel", #"energy_mine_high_capacity", #"energy_mine_scatter_mine", #"energy_mine_spire", #"energy_mine_frequency_boost", #"energy_mine_siren", #"energy_mine_recycle", #"energy_mine_smart_mine"];
  level.var_151effd1b9580cae["super_frenzied_guard"] = [#"frenzied_guard_frenzy_fire", #"frenzied_guard_phalanx", #"frenzied_guard_retribution", #"frenzied_guard_extension", #"frenzied_guard_rally", #"frenzied_guard_repair_boost", #"frenzied_guard_fists_of_frenzy", #"frenzied_guard_high_defense"];
  level.var_151effd1b9580cae["super_frost_blast"] = [#"frost_blast_cast", #"frost_blast_flash_freeze", #"frost_blast_slick", #"frost_blast_extension", #"frost_blast_high_capacity", #"frost_blast_frostbite", #"frost_blast_stone_cold_stronghold", #"frost_blast_slow_extend"];
  level.var_151effd1b9580cae["super_healing_aura"] = [#"healingaura_inner_strength", #"healingaura_pillar_of_light", #"healingaura_protection", #"healingaura_stoic_presence", #"healingaura_resilience", #"healingaura_keep_perks", #"healingaura_necromancer", #"healingaura_bountiful_harvest"];
  level.var_151effd1b9580cae["super_tesla_storm"] = [#"tesla_storm_lithium_charged", #"tesla_storm_overclocked", #"tesla_storm_power_grid", #"tesla_storm_shockwave", #"tesla_storm_static_discharge", #"tesla_storm_transformer", #"tesla_storm_sat_minor", #"tesla_storm_sat_major"];
  level.var_151effd1b9580cae["super_dark_flare"] = [#"dark_flare_big_beam", #"dark_flare_dark_pact", #"dark_flare_extension", #"dark_flare_high_capacity", #"dark_flare_shadow_ball", #"dark_flare_slowdown", #"dark_flare_phantasmal", #"dark_flare_shadow_burn"];
  level.var_151effd1b9580cae["super_mary_paris"] = [#"mary_paris_social_butterfly", #"mary_paris_party_animal", #"mary_paris_apex_hunter", #"mary_paris_arcane_fury", #"mary_paris_dance_party", #"mary_paris_peek_health"];
  level.var_151effd1b9580cae["super_toxic_growth"] = [#"toxic_growth_ankle_shredder", #"toxic_growth_cordyception", #"toxic_growth_crescent", #"toxic_growth_extra_charge", #"toxic_growth_green_thumb", #"toxic_growth_pollination", #"toxic_growth_zoochory", #"toxic_growth_plant_food"];
  level.var_9726014da3c8d6c1 = [];
  level.var_9726014da3c8d6c1[#"juggernog_iron_core"] = "juggernog_iron_core_sat";
  level.var_9726014da3c8d6c1[#"juggernog_juggernaut"] = "juggernog_juggernaut_cer";
  level.var_9726014da3c8d6c1[#"juggernog_perfect_counter"] = "juggernog_perfect_counter_sat";
  level.var_9726014da3c8d6c1[#"juggernog_reactive_armor"] = "juggernog_reactive_armor_cer";
  level.var_9726014da3c8d6c1[#"juggernog_retaliation"] = "juggernog_retaliation_cer";
  level.var_9726014da3c8d6c1[#"juggernog_thicker_plates"] = "juggernog_thicker_plates_cer";
  level.var_9726014da3c8d6c1[#"juggernog_turtle_shell"] = "juggernog_turtle_shell_cer";
  level.var_9726014da3c8d6c1[#"juggernog_well_constructed"] = "juggernog_well_constructed_cer";
  level.var_9726014da3c8d6c1[#"quick_revive_adrenaline_rush"] = "quick_revive_adrenaline_rush_sat";
  level.var_9726014da3c8d6c1[#"quick_revive_die_hard"] = "quick_revive_die_hard_cer";
  level.var_9726014da3c8d6c1[#"quick_revive_dying_wish"] = "quick_revive_dying_wish_cer";
  level.var_9726014da3c8d6c1[#"quick_revive_escape_plan"] = "quick_revive_escape_plan_cer";
  level.var_9726014da3c8d6c1[#"quick_revive_last_chance"] = "quick_revive_last_chance_cer";
  level.var_9726014da3c8d6c1[#"speedcola_classic_formula"] = "speedcola_classic_formula_cer";
  level.var_9726014da3c8d6c1[#"speedcola_faster_equipment"] = "speedcola_faster_equipment_cer";
  level.var_9726014da3c8d6c1[#"speedcola_faster_field_upgrade"] = "speedcola_faster_field_upgrade_cer";
  level.var_9726014da3c8d6c1[#"speedcola_faster_switch"] = "speedcola_faster_switch_cer";
  level.var_9726014da3c8d6c1[#"speedcola_phantom_reload"] = "speedcola_phantom_reload_cer";
  level.var_9726014da3c8d6c1[#"speedcola_sprint_reload"] = "speedcola_sprint_reload_sat";
  level.var_9726014da3c8d6c1[#"staminup_endurance"] = "staminup_endurance_cer";
  level.var_9726014da3c8d6c1[#"staminup_footwork"] = "staminup_footwork_sat";
  level.var_9726014da3c8d6c1[#"staminup_guns_up"] = "staminup_guns_up_sat";
  level.var_9726014da3c8d6c1[#"staminup_light_footed"] = "staminup_light_footed_cer";
  level.var_9726014da3c8d6c1[#"staminup_multitask"] = "staminup_multitask_cer";
  level.var_9726014da3c8d6c1[#"staminup_slippery_target"] = "staminup_slippery_target_cer";
  level.var_9726014da3c8d6c1[#"staminup_speed_boost"] = "staminup_speed_boost_cer";
  level.var_9726014da3c8d6c1[#"staminup_stalker"] = "staminup_stalker_cer";
  level.var_9726014da3c8d6c1[#"deadshot_critical_efficiency"] = "deadshot_critical_efficiency_cer";
  level.var_9726014da3c8d6c1[#"deadshot_dead_heat"] = "deadshot_dead_heat_sat";
  level.var_9726014da3c8d6c1[#"deadshot_dead_to_rights"] = "deadshot_dead_to_rights_sat";
  level.var_9726014da3c8d6c1[#"deadshot_first_strike"] = "deadshot_first_strike_cer";
  level.var_9726014da3c8d6c1[#"deadshot_fmj"] = "deadshot_fmj_cer";
  level.var_9726014da3c8d6c1[#"deadshot_gunslinger"] = "deadshot_gunslinger_cer";
  level.var_9726014da3c8d6c1[#"deadshot_piercing_rounds"] = "deadshot_piercing_rounds_cer";
  level.var_9726014da3c8d6c1[#"deathperception_birds_eye_view"] = "deathperception_birds_eye_view_cer";
  level.var_9726014da3c8d6c1[#"deathperception_critical_eye"] = "deathperception_critical_eye_cer";
  level.var_9726014da3c8d6c1[#"deathperception_death_stare"] = "deathperception_death_stare_cer";
  level.var_9726014da3c8d6c1[#"deathperception_extra_change"] = "deathperception_extra_change_cer";
  level.var_9726014da3c8d6c1[#"deathperception_further_insight"] = "deathperception_further_insight_cer";
  level.var_9726014da3c8d6c1[#"deathperception_hidden_gems"] = "deathperception_hidden_gems_sat";
  level.var_9726014da3c8d6c1[#"deathperception_sixth_sense"] = "deathperception_sixth_sense_sat";
  level.var_9726014da3c8d6c1[#"elemental_pop_advantage"] = "elemental_pop_advantage_cer";
  level.var_9726014da3c8d6c1[#"elemental_pop_electric_cherry"] = "elemental_pop_electric_cherry_cer";
  level.var_9726014da3c8d6c1[#"elemental_pop_elemental_equipment"] = "elemental_pop_elemental_equipment_cer";
  level.var_9726014da3c8d6c1[#"elemental_pop_elemental_protection"] = "elemental_pop_elemental_protection_cer";
  level.var_9726014da3c8d6c1[#"elemental_pop_more_pop"] = "elemental_pop_more_pop_cer";
  level.var_9726014da3c8d6c1[#"elemental_pop_rainbow_pop"] = "elemental_pop_rainbow_pop_sat";
  level.var_9726014da3c8d6c1[#"elemental_pop_refresh_mint"] = "elemental_pop_refresh_mint_sat";
  level.var_9726014da3c8d6c1[#"elemental_pop_tuned_frequency"] = "elemental_pop_tuned_frequency_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_double_whammy"] = "phdflopper_double_whammy_sat";
  level.var_9726014da3c8d6c1[#"phdflopper_explosive_fall"] = "phdflopper_explosive_fall_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_hair_trigger"] = "phdflopper_hair_trigger_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_safe_slide"] = "phdflopper_safe_slide_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_shove"] = "phdflopper_shove_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_slide_boost"] = "phdflopper_slide_boost_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_slider"] = "phdflopper_slider_cer";
  level.var_9726014da3c8d6c1[#"phdflopper_wall_flopper"] = "phdflopper_wall_flopper_sat";
  level.var_9726014da3c8d6c1[#"vulture_aid_camouflage"] = "vulture_aid_camouflage_cer";
  level.var_9726014da3c8d6c1[#"vulture_aid_condors_reach"] = "vulture_aid_condors_reach_cer";
  level.var_9726014da3c8d6c1[#"vulture_aid_extra_serving"] = "vulture_aid_extra_serving_sat";
  level.var_9726014da3c8d6c1[#"vulture_aid_fetidupgraid"] = "vulture_aid_fetidupgraid_cer";
  level.var_9726014da3c8d6c1[#"vulture_aid_picky_eater"] = "vulture_aid_picky_eater_cer";
  level.var_9726014da3c8d6c1[#"vulture_aid_replate"] = "vulture_aid_replate_sat";
  level.var_9726014da3c8d6c1[#"m_mod_backpedal"] = "m_mod_backpedal_cer";
  level.var_9726014da3c8d6c1[#"m_mod_closing_argument"] = "m_mod_closing_argument_sat";
  level.var_9726014da3c8d6c1[#"m_mod_faster_melee"] = "m_mod_faster_melee_cer";
  level.var_9726014da3c8d6c1[#"m_mod_hidden_impact"] = "m_mod_hidden_impact_cer";
  level.var_9726014da3c8d6c1[#"m_mod_overwhelming_force"] = "m_mod_overwhelming_force_cer";
  level.var_9726014da3c8d6c1[#"m_mod_panic_knife"] = "m_mod_panic_knife_sat";
  level.var_9726014da3c8d6c1[#"m_mod_pressure_points"] = "m_mod_pressure_points_cer";
  level.var_9726014da3c8d6c1[#"m_mod_vampirism"] = "m_mod_vampirism_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_dealer"] = "d_mod_double_dealer_sat";
  level.var_9726014da3c8d6c1[#"d_mod_double_impact"] = "d_mod_double_impact_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_jeopardy"] = "d_mod_double_jeopardy_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_or_nothing"] = "d_mod_double_or_nothing_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_play"] = "d_mod_double_play_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_standard"] = "d_mod_double_standard_cer";
  level.var_9726014da3c8d6c1[#"d_mod_double_time"] = "d_mod_double_time_cer";
  level.var_9726014da3c8d6c1[#"d_mod_low_ammo"] = "d_mod_low_ammo_sat";
  level.var_9726014da3c8d6c1[#"w_mod_demon_mask"] = "w_mod_demon_mask_sat";
  level.var_9726014da3c8d6c1[#"w_mod_extension"] = "w_mod_extension_sat";
  level.var_9726014da3c8d6c1[#"w_mod_fetcher"] = "w_mod_fetcher_sat";
  level.var_9726014da3c8d6c1[#"w_mod_haste"] = "w_mod_haste_sat";
  level.var_9726014da3c8d6c1[#"w_mod_lure"] = "w_mod_lure_sat";
  level.var_9726014da3c8d6c1[#"w_mod_pretty_mask"] = "w_mod_pretty_mask_sat";
  level.var_9726014da3c8d6c1[#"w_mod_savior"] = "w_mod_savior_sat";
  level.var_9726014da3c8d6c1[#"w_mod_will_o_wisp"] = "w_mod_will_o_wisp_sat";
  level.var_9726014da3c8d6c1[#"hash_2e6d8d4ba0bb588"] = "y_mod_web_spinner_sat";
  level.var_9726014da3c8d6c1[#"hash_60fc1b7dd874df02"] = "y_mod_widows_bite_sat";
  level.var_9726014da3c8d6c1[#"hash_3e927067b70622c2"] = "y_mod_hatchling_sat";
  level.var_9726014da3c8d6c1[#"hash_36b4c021f21444c4"] = "y_mod_tangled_web_sat";
  level.var_9726014da3c8d6c1[#"hash_bb2fae4f9b121e13"] = "y_mod_haste_sat";
  level.var_9726014da3c8d6c1[#"hash_18a7813e613476d"] = "y_mod_extension_sat";
  level.var_9726014da3c8d6c1[#"hash_b61cae07ff0b8ec6"] = "y_mod_wide_web_sat";
  level.var_9726014da3c8d6c1[#"hash_e4d96d8d913d6331"] = "y_mod_lethal_equipment_sat";
  level.var_9726014da3c8d6c1[#"cryofreeze_aoe_proc"] = "cryofreeze_aoe_proc_sat";
  level.var_9726014da3c8d6c1[#"cryofreeze_big_game"] = "cryofreeze_big_game_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_damage_boost"] = "cryofreeze_damage_boost_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_extension"] = "cryofreeze_extension_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_focus"] = "cryofreeze_focus_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_full_frost"] = "cryofreeze_full_frost_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_ice_cloud"] = "cryofreeze_ice_cloud_cer";
  level.var_9726014da3c8d6c1[#"cryofreeze_post_freeze_damage"] = "cryofreeze_post_freeze_damage_sat";
  level.var_9726014da3c8d6c1[#"brainrot_big_game"] = "brainrot_big_game_cer";
  level.var_9726014da3c8d6c1[#"brainrot_bloat"] = "brainrot_bloat_cer";
  level.var_9726014da3c8d6c1[#"brainrot_explosive"] = "brainrot_explosive_cer";
  level.var_9726014da3c8d6c1[#"brainrot_extension"] = "brainrot_extension_cer";
  level.var_9726014da3c8d6c1[#"brainrot_haste"] = "brainrot_haste_cer";
  level.var_9726014da3c8d6c1[#"brainrot_irradiated"] = "brainrot_irradiated_sat";
  level.var_9726014da3c8d6c1[#"brainrot_more_damage"] = "brainrot_more_damage_sat";
  level.var_9726014da3c8d6c1[#"brainrot_plague"] = "brainrot_plague_cer";
  level.var_9726014da3c8d6c1[#"deadwire_aftershock"] = "deadwire_aftershock_sat";
  level.var_9726014da3c8d6c1[#"deadwire_ball_lightning"] = "deadwire_ball_lightning_sat";
  level.var_9726014da3c8d6c1[#"deadwire_big_game"] = "deadwire_big_game_cer";
  level.var_9726014da3c8d6c1[#"deadwire_chain_lightning"] = "deadwire_chain_lightning_cer";
  level.var_9726014da3c8d6c1[#"deadwire_damage_boost"] = "deadwire_damage_boost_cer";
  level.var_9726014da3c8d6c1[#"deadwire_extension"] = "deadwire_extension_cer";
  level.var_9726014da3c8d6c1[#"deadwire_haste"] = "deadwire_haste_cer";
  level.var_9726014da3c8d6c1[#"deadwire_lightning_strike"] = "deadwire_lightning_strike_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_backdraft"] = "napalmburst_backdraft_sat";
  level.var_9726014da3c8d6c1[#"napalmburst_big_game"] = "napalmburst_big_game_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_contact_burn"] = "napalmburst_contact_burn_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_damage_boost"] = "napalmburst_damage_boost_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_extension"] = "napalmburst_extension_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_incendiary"] = "napalmburst_incendiary_cer";
  level.var_9726014da3c8d6c1[#"napalmburst_petrol"] = "napalmburst_petrol_sat";
  level.var_9726014da3c8d6c1[#"napalmburst_pyro"] = "napalmburst_pyro_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_big_game"] = "shatterblast_big_game_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_boost"] = "shatterblast_blast_boost_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_chain"] = "shatterblast_blast_chain_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_off"] = "shatterblast_blast_off_sat";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_repair"] = "shatterblast_blast_repair_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_shield"] = "shatterblast_blast_shield_sat";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_wave"] = "shatterblast_blast_wave_cer";
  level.var_9726014da3c8d6c1[#"shatterblast_blast_zone"] = "shatterblast_blast_zone_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_big_game"] = "shadowvortex_big_game_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_blackhole"] = "shadowvortex_blackhole_sat";
  level.var_9726014da3c8d6c1[#"shadowvortex_explosive_rain"] = "shadowvortex_explosive_rain_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_haste"] = "shadowvortex_haste_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_reload"] = "shadowvortex_reload_sat";
  level.var_9726014da3c8d6c1[#"shadowvortex_supermassive"] = "shadowvortex_supermassive_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_targeted"] = "shadowvortex_targeted_cer";
  level.var_9726014da3c8d6c1[#"shadowvortex_topple_danger"] = "shadowvortex_topple_danger_cer";
  level.var_9726014da3c8d6c1[#"lightray_antibiotic"] = "lightray_antibiotic_cer";
  level.var_9726014da3c8d6c1[#"lightray_big_game"] = "lightray_big_game_cer";
  level.var_9726014da3c8d6c1[#"lightray_booster_shot"] = "lightray_booster_shot_sat";
  level.var_9726014da3c8d6c1[#"lightray_dual_action"] = "lightray_dual_action_cer";
  level.var_9726014da3c8d6c1[#"lightray_express_remedy"] = "lightray_express_remedy_cer";
  level.var_9726014da3c8d6c1[#"lightray_extra_strength"] = "lightray_extra_strength_cer";
  level.var_9726014da3c8d6c1[#"lightray_longer_life"] = "lightray_longer_life_cer";
  level.var_9726014da3c8d6c1[#"lightray_mitosis"] = "lightray_mitosis_sat";
  level.var_9726014da3c8d6c1[#"fw_big_bang"] = "fw_big_bang";
  level.var_9726014da3c8d6c1[#"fw_big_game"] = "fw_big_game";
  level.var_9726014da3c8d6c1[#"fw_condensed_yield"] = "fw_condensed_yield";
  level.var_9726014da3c8d6c1[#"fw_farfalle"] = "fw_farfalle";
  level.var_9726014da3c8d6c1[#"fw_fire_wheel"] = "fw_fire_wheel";
  level.var_9726014da3c8d6c1[#"fw_haste"] = "fw_haste";
  level.var_9726014da3c8d6c1[#"fw_starlight"] = "fw_starlight";
  level.var_9726014da3c8d6c1[#"fw_weeping_willow"] = "fw_weeping_willow";
  level.var_9726014da3c8d6c1[#"aether_shroud_aether_dash"] = "aether_shroud_aether_dash_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_afterimage"] = "aether_shroud_afterimage_sat";
  level.var_9726014da3c8d6c1[#"aether_shroud_extension"] = "aether_shroud_extension_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_group_shroud"] = "aether_shroud_group_shroud_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_high_capacity"] = "aether_shroud_high_capacity_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_otherworldly_reload"] = "aether_shroud_otherworldly_reload_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_shadow_blade"] = "aether_shroud_shadow_blade_cer";
  level.var_9726014da3c8d6c1[#"aether_shroud_taken"] = "aether_shroud_taken_sat";
  level.var_9726014da3c8d6c1[#"energy_mine_carousel"] = "energy_mine_carousel_cer";
  level.var_9726014da3c8d6c1[#"energy_mine_frequency_boost"] = "energy_mine_frequency_boost_cer";
  level.var_9726014da3c8d6c1[#"energy_mine_high_capacity"] = "energy_mine_high_capacity_cer";
  level.var_9726014da3c8d6c1[#"energy_mine_recycle"] = "energy_mine_recycle_sat";
  level.var_9726014da3c8d6c1[#"energy_mine_scatter_mine"] = "energy_mine_scatter_mine_cer";
  level.var_9726014da3c8d6c1[#"energy_mine_siren"] = "energy_mine_siren_cer";
  level.var_9726014da3c8d6c1[#"energy_mine_smart_mine"] = "energy_mine_smart_mine_sat";
  level.var_9726014da3c8d6c1[#"energy_mine_spire"] = "energy_mine_spire_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_extension"] = "frenzied_guard_extension_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_fists_of_frenzy"] = "frenzied_guard_fists_of_frenzy_sat";
  level.var_9726014da3c8d6c1[#"frenzied_guard_frenzy_fire"] = "frenzied_guard_frenzy_fire_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_high_defense"] = "frenzied_guard_high_defense_sat";
  level.var_9726014da3c8d6c1[#"frenzied_guard_phalanx"] = "frenzied_guard_phalanx_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_rally"] = "frenzied_guard_rally_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_repair_boost"] = "frenzied_guard_repair_boost_cer";
  level.var_9726014da3c8d6c1[#"frenzied_guard_retribution"] = "frenzied_guard_retribution_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_cast"] = "frost_blast_cast_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_extension"] = "frost_blast_extension_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_flash_freeze"] = "frost_blast_flash_freeze_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_frostbite"] = "frost_blast_frostbite_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_high_capacity"] = "frost_blast_high_capacity_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_slick"] = "frost_blast_slick_cer";
  level.var_9726014da3c8d6c1[#"frost_blast_slow_extend"] = "frost_blast_slow_extend_sat";
  level.var_9726014da3c8d6c1[#"frost_blast_stone_cold_stronghold"] = "frost_blast_stone_cold_stronghold_sat";
  level.var_9726014da3c8d6c1[#"healingaura_bountiful_harvest"] = "healingaura_bountiful_harvest_sat";
  level.var_9726014da3c8d6c1[#"healingaura_inner_strength"] = "healingaura_inner_strength_cer";
  level.var_9726014da3c8d6c1[#"healingaura_keep_perks"] = "healingaura_keep_perks_cer";
  level.var_9726014da3c8d6c1[#"healingaura_necromancer"] = "healingaura_necromancer_sat";
  level.var_9726014da3c8d6c1[#"healingaura_pillar_of_light"] = "healingaura_pillar_of_light_cer";
  level.var_9726014da3c8d6c1[#"healingaura_protection"] = "healingaura_protection_cer";
  level.var_9726014da3c8d6c1[#"healingaura_resilience"] = "healingaura_resilience_cer";
  level.var_9726014da3c8d6c1[#"healingaura_stoic_presence"] = "healingaura_stoic_presence_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_lithium_charged"] = "tesla_storm_lithium_charged_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_overclocked"] = "tesla_storm_overclocked_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_power_grid"] = "tesla_storm_power_grid_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_sat_major"] = "tesla_storm_sat_major_sat";
  level.var_9726014da3c8d6c1[#"tesla_storm_sat_minor"] = "tesla_storm_sat_minor_sat";
  level.var_9726014da3c8d6c1[#"tesla_storm_shockwave"] = "tesla_storm_shockwave_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_static_discharge"] = "tesla_storm_static_discharge_cer";
  level.var_9726014da3c8d6c1[#"tesla_storm_transformer"] = "tesla_storm_transformer_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_big_beam"] = "dark_flare_big_beam_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_dark_pact"] = "dark_flare_dark_pact_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_extension"] = "dark_flare_extension_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_high_capacity"] = "dark_flare_high_capacity_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_phantasmal"] = "dark_flare_phantasmal_sat";
  level.var_9726014da3c8d6c1[#"dark_flare_shadow_ball"] = "dark_flare_shadow_ball_cer";
  level.var_9726014da3c8d6c1[#"dark_flare_shadow_burn"] = "dark_flare_shadow_burn_sat";
  level.var_9726014da3c8d6c1[#"dark_flare_slowdown"] = "dark_flare_slowdown_cer";
  level.var_9726014da3c8d6c1[#"mary_paris_apex_hunter"] = "mary_paris_apex_hunter_cer";
  level.var_9726014da3c8d6c1[#"mary_paris_arcane_fury"] = "mary_paris_arcane_fury_cer";
  level.var_9726014da3c8d6c1[#"mary_paris_dance_party"] = "mary_paris_dance_party_cer";
  level.var_9726014da3c8d6c1[#"mary_paris_party_animal"] = "mary_paris_party_animal_cer";
  level.var_9726014da3c8d6c1[#"mary_paris_peek_health"] = "mary_paris_peek_health_sat";
  level.var_9726014da3c8d6c1[#"mary_paris_social_butterfly"] = "mary_paris_social_butterfly_cer";
  level.var_9726014da3c8d6c1[#"toxic_growth_ankle_shredder"] = "toxic_growth_ankle_shredder_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_cordyception"] = "toxic_growth_cordyception_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_crescent"] = "toxic_growth_crescent_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_extra_charge"] = "toxic_growth_extra_charge_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_green_thumb"] = "toxic_growth_green_thumb_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_plant_food"] = "toxic_growth_plant_food_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_pollination"] = "toxic_growth_pollination_sat";
  level.var_9726014da3c8d6c1[#"toxic_growth_zoochory"] = "toxic_growth_zoochory_sat";
  level.var_3355343961c11683 = [];
  level.var_3355343961c11683["brainrot"] = "zm_t10_ammomod_brainrot";
  level.var_3355343961c11683["cryofreeze"] = "zm_t10_ammomod_cryofreeze";
  level.var_3355343961c11683["deadwire"] = "zm_t10_ammomod_deadwire";
  level.var_3355343961c11683["napalmburst"] = "zm_t10_ammomod_napalmburst";
  level.var_3355343961c11683["shatterblast"] = "zm_t10_ammomod_shatterblast";
  level.var_3355343961c11683["shadowvortex"] = "zm_t10_ammomod_shadowvortex";
  level.var_3355343961c11683["lightray"] = "zm_t10_ammomod_lightray";
  level.var_3355343961c11683["fw_ammomod"] = "fw_ammomod_sat";

  iprintlnbold("<dev string:x2af>" + level.var_f6902967d180948a.size + "<dev string:x2c8>");
  var_bc458ab0d59b3b73 = 0;

  foreach(str_perk, var_830326dd5a861cee in level.var_98451248a70b7bb3) {
    foreach(var_e085a86afc5b708b in var_830326dd5a861cee) {
      if(!isDefined(level.zombie_augments[var_e085a86afc5b708b])) {
        println("<dev string:x2d8>" + str_perk + "<dev string:x2f1>" + var_e085a86afc5b708b + "<dev string:x2f7>");
        var_bc458ab0d59b3b73++;
      }
    }
  }

  foreach(var_4c506782108851c7, var_830326dd5a861cee in level.var_6c3426d7b2e5e264) {
    foreach(var_e085a86afc5b708b in var_830326dd5a861cee) {
      if(!isDefined(level.zombie_augments[var_e085a86afc5b708b])) {
        println("<dev string:x30f>" + var_4c506782108851c7 + "<dev string:x2f1>" + var_e085a86afc5b708b + "<dev string:x2f7>");
        var_bc458ab0d59b3b73++;
      }
    }
  }

  foreach(var_4d1919d5a6c8a229, var_830326dd5a861cee in level.var_151effd1b9580cae) {
    foreach(var_e085a86afc5b708b in var_830326dd5a861cee) {
      if(!isDefined(level.zombie_augments[var_e085a86afc5b708b])) {
        println("<dev string:x32c>" + var_4d1919d5a6c8a229 + "<dev string:x2f1>" + var_e085a86afc5b708b + "<dev string:x2f7>");
        var_bc458ab0d59b3b73++;
      }
    }
  }

  if(var_bc458ab0d59b3b73 == 0) {
    println("<dev string:x34e>");
    return;
  }

  println("<dev string:x392>" + var_bc458ab0d59b3b73 + "<dev string:x3a3>");
}

function private function_cf84442771fceb67() {
  level.var_e8b652abd3805da2 = [];
  level.var_e8b652abd3805da2[0] = ["loadout_refill", "field_upgrade", "rarity_upgrade", "wonder_weapon", "armor_upgrade", "golden_armor", "pap1", "pap2", "pap3", "pap4"];
  level.var_e8b652abd3805da2[1] = ["perk", "ammo_mod", "weapon"];
  level.var_e8b652abd3805da2[2] = ["perk", "ammo_mod", "weapon"];
  level.var_e8b652abd3805da2[3] = ["augment"];
  level.var_e8b652abd3805da2[4] = [];

  for(i = 0; i < 3; i++) {
    level.var_e8b652abd3805da2[4] = arraycombine(level.var_e8b652abd3805da2[4], level.var_e8b652abd3805da2[i]);
  }
}

function private function_aa7484b026c94c2b() {
  level.var_feed53d8447f7479 = [];
  level.var_feed53d8447f7479["ar"] = [];
  level.var_feed53d8447f7479["ar"][0] = % "hash_5f63ffb6b66abcdf";
  level.var_feed53d8447f7479["ar"][1] = % "hash_641b7c1636894e5";
  level.var_feed53d8447f7479["ar"][2] = % "hash_3d65c6b6eb4d0eb2";
  level.var_feed53d8447f7479["ar"][3] = % "hash_1f0fb55b1dc72278";
  level.var_feed53d8447f7479["ar"][4] = % "hash_2a0f81b1a28ad54c";
  level.var_feed53d8447f7479["ar"][5] = level.var_feed53d8447f7479["ar"][4];
  level.var_feed53d8447f7479["smg"] = [];
  level.var_feed53d8447f7479["smg"][0] = % "hash_1d60db8e7ae0aada";
  level.var_feed53d8447f7479["smg"][1] = % "hash_288480d8679ceb6e";
  level.var_feed53d8447f7479["smg"][2] = % "hash_3f6ce48e460a44d3";
  level.var_feed53d8447f7479["smg"][3] = % "hash_59697ff372b40ddd";
  level.var_feed53d8447f7479["smg"][4] = % "hash_2d0636b1572bef1d";
  level.var_feed53d8447f7479["smg"][5] = level.var_feed53d8447f7479["smg"][4];
  level.var_feed53d8447f7479["lmg"] = [];
  level.var_feed53d8447f7479["lmg"][0] = % "hash_fbd71b8c64a41eb";
  level.var_feed53d8447f7479["lmg"][1] = % "hash_45541b9ad543c9f1";
  level.var_feed53d8447f7479["lmg"][2] = % "hash_1fa960b886f487fe";
  level.var_feed53d8447f7479["lmg"][3] = % "hash_756d3595b507754";
  level.var_feed53d8447f7479["lmg"][4] = % "hash_3d8c31d0132cb080";
  level.var_feed53d8447f7479["lmg"][5] = level.var_feed53d8447f7479["lmg"][4];
  level.var_feed53d8447f7479["sh"] = [];
  level.var_feed53d8447f7479["sh"][0] = % "hash_3f9a2a7a3a572baf";
  level.var_feed53d8447f7479["sh"][1] = % "hash_5a2c90f2d92a1cd5";
  level.var_feed53d8447f7479["sh"][2] = % "hash_1d9cf17a6f3b3082";
  level.var_feed53d8447f7479["sh"][3] = % "hash_51e93a08c13648a8";
  level.var_feed53d8447f7479["sh"][4] = % "hash_2cdc0bcb9ad4e1c";
  level.var_feed53d8447f7479["sh"][5] = level.var_feed53d8447f7479["sh"][4];
  level.var_feed53d8447f7479["sn"] = [];
  level.var_feed53d8447f7479["sn"][0] = % "hash_32aa7fc2723e1ee5";
  level.var_feed53d8447f7479["sn"][1] = % "hash_764b58cd8e758bd3";
  level.var_feed53d8447f7479["sn"][2] = % "hash_4c2d16c2808eff3c";
  level.var_feed53d8447f7479["sn"][3] = % "hash_4abc90ff8e83b80a";
  level.var_feed53d8447f7479["sn"][4] = % "hash_2626d273ff76fa0a";
  level.var_feed53d8447f7479["sn"][5] = level.var_feed53d8447f7479["sn"][4];
  level.var_feed53d8447f7479["dm"] = [];
  level.var_feed53d8447f7479["dm"][0] = % "hash_edf3f989d1d6583";
  level.var_feed53d8447f7479["dm"][1] = % "hash_38b5f4a760caea9";
  level.var_feed53d8447f7479["dm"][2] = % "hash_2b829e98ae158fe6";
  level.var_feed53d8447f7479["dm"][3] = % "hash_15a51a989dd85f9c";
  level.var_feed53d8447f7479["dm"][4] = % "hash_7b951e608792ec18";
  level.var_feed53d8447f7479["dm"][5] = level.var_feed53d8447f7479["dm"][4];
  level.var_feed53d8447f7479["pi"] = [];
  level.var_feed53d8447f7479["pi"][0] = % "hash_321407fe80c9d383";
  level.var_feed53d8447f7479["pi"][1] = % "hash_2a9e46c540b98a9";
  level.var_feed53d8447f7479["pi"][2] = % "hash_4eb766fe91c1fde6";
  level.var_feed53d8447f7479["pi"][3] = % "hash_156b5324d5fffd9c";
  level.var_feed53d8447f7479["pi"][4] = % "hash_7b5b56ecbfba8a18";
  level.var_feed53d8447f7479["pi"][5] = level.var_feed53d8447f7479["pi"][4];
  level.var_feed53d8447f7479["me"] = [];
  level.var_feed53d8447f7479["me"][0] = % "hash_107c6c10b5c615f0";
  level.var_feed53d8447f7479["me"][1] = % "hash_f2bd0bd4573914";
  level.var_feed53d8447f7479["me"][2] = % "hash_2f14ad107e00a8b5";
  level.var_feed53d8447f7479["me"][3] = % "hash_29e392366aeeefe7";
  level.var_feed53d8447f7479["me"][4] = % "hash_19b0e25e0d91d003";
  level.var_feed53d8447f7479["me"][5] = level.var_feed53d8447f7479["me"][4];
  function_54e29d0ee4382f42();
}

function private function_54e29d0ee4382f42() {
  level.var_1488e4d2a4ace466 = [];
  level.var_1488e4d2a4ace466["ar_" + 0] = &"ZM_RB_ECHO/REWARD_AR_WHITE";
  level.var_1488e4d2a4ace466["ar_" + 1] = &"ZM_RB_ECHO/REWARD_AR_GREEN";
  level.var_1488e4d2a4ace466["ar_" + 2] = &"ZM_RB_ECHO/REWARD_AR_BLUE";
  level.var_1488e4d2a4ace466["ar_" + 3] = &"ZM_RB_ECHO/REWARD_AR_PURPLE";
  level.var_1488e4d2a4ace466["ar_" + 4] = &"ZM_RB_ECHO/REWARD_AR_ORANGE";
  level.var_1488e4d2a4ace466["ar_" + 5] = &"ZM_RB_ECHO/REWARD_AR_RED";
  level.var_1488e4d2a4ace466["smg_" + 0] = &"ZM_RB_ECHO/REWARD_SMG_WHITE";
  level.var_1488e4d2a4ace466["smg_" + 1] = &"ZM_RB_ECHO/REWARD_SMG_GREEN";
  level.var_1488e4d2a4ace466["smg_" + 2] = &"ZM_RB_ECHO/REWARD_SMG_BLUE";
  level.var_1488e4d2a4ace466["smg_" + 3] = &"ZM_RB_ECHO/REWARD_SMG_PURPLE";
  level.var_1488e4d2a4ace466["smg_" + 4] = &"ZM_RB_ECHO/REWARD_SMG_ORANGE";
  level.var_1488e4d2a4ace466["smg_" + 5] = &"ZM_RB_ECHO/REWARD_SMG_RED";
  level.var_1488e4d2a4ace466["lmg_" + 0] = &"ZM_RB_ECHO/REWARD_LMG_WHITE";
  level.var_1488e4d2a4ace466["lmg_" + 1] = &"ZM_RB_ECHO/REWARD_LMG_GREEN";
  level.var_1488e4d2a4ace466["lmg_" + 2] = &"ZM_RB_ECHO/REWARD_LMG_BLUE";
  level.var_1488e4d2a4ace466["lmg_" + 3] = &"ZM_RB_ECHO/REWARD_LMG_PURPLE";
  level.var_1488e4d2a4ace466["lmg_" + 4] = &"ZM_RB_ECHO/REWARD_LMG_ORANGE";
  level.var_1488e4d2a4ace466["lmg_" + 5] = &"ZM_RB_ECHO/REWARD_LMG_RED";
  level.var_1488e4d2a4ace466["sh_" + 0] = &"ZM_RB_ECHO/REWARD_SH_WHITE";
  level.var_1488e4d2a4ace466["sh_" + 1] = &"ZM_RB_ECHO/REWARD_SH_GREEN";
  level.var_1488e4d2a4ace466["sh_" + 2] = &"ZM_RB_ECHO/REWARD_SH_BLUE";
  level.var_1488e4d2a4ace466["sh_" + 3] = &"ZM_RB_ECHO/REWARD_SH_PURPLE";
  level.var_1488e4d2a4ace466["sh_" + 4] = &"ZM_RB_ECHO/REWARD_SH_ORANGE";
  level.var_1488e4d2a4ace466["sh_" + 5] = &"ZM_RB_ECHO/REWARD_SH_RED";
  level.var_1488e4d2a4ace466["sn_" + 0] = &"ZM_RB_ECHO/REWARD_SN_WHITE";
  level.var_1488e4d2a4ace466["sn_" + 1] = &"ZM_RB_ECHO/REWARD_SN_GREEN";
  level.var_1488e4d2a4ace466["sn_" + 2] = &"ZM_RB_ECHO/REWARD_SN_BLUE";
  level.var_1488e4d2a4ace466["sn_" + 3] = &"ZM_RB_ECHO/REWARD_SN_PURPLE";
  level.var_1488e4d2a4ace466["sn_" + 4] = &"ZM_RB_ECHO/REWARD_SN_ORANGE";
  level.var_1488e4d2a4ace466["sn_" + 5] = &"ZM_RB_ECHO/REWARD_SN_RED";
  level.var_1488e4d2a4ace466["dm_" + 0] = &"ZM_RB_ECHO/REWARD_DM_WHITE";
  level.var_1488e4d2a4ace466["dm_" + 1] = &"ZM_RB_ECHO/REWARD_DM_GREEN";
  level.var_1488e4d2a4ace466["dm_" + 2] = &"ZM_RB_ECHO/REWARD_DM_BLUE";
  level.var_1488e4d2a4ace466["dm_" + 3] = &"ZM_RB_ECHO/REWARD_DM_PURPLE";
  level.var_1488e4d2a4ace466["dm_" + 4] = &"ZM_RB_ECHO/REWARD_DM_ORANGE";
  level.var_1488e4d2a4ace466["dm_" + 5] = &"ZM_RB_ECHO/REWARD_DM_RED";
  level.var_1488e4d2a4ace466["pi_" + 0] = &"ZM_RB_ECHO/REWARD_PI_WHITE";
  level.var_1488e4d2a4ace466["pi_" + 1] = &"ZM_RB_ECHO/REWARD_PI_GREEN";
  level.var_1488e4d2a4ace466["pi_" + 2] = &"ZM_RB_ECHO/REWARD_PI_BLUE";
  level.var_1488e4d2a4ace466["pi_" + 3] = &"ZM_RB_ECHO/REWARD_PI_PURPLE";
  level.var_1488e4d2a4ace466["pi_" + 4] = &"ZM_RB_ECHO/REWARD_PI_ORANGE";
  level.var_1488e4d2a4ace466["pi_" + 5] = &"ZM_RB_ECHO/REWARD_PI_RED";
  level.var_1488e4d2a4ace466["me_" + 0] = &"ZM_RB_ECHO/REWARD_ME_WHITE";
  level.var_1488e4d2a4ace466["me_" + 1] = &"ZM_RB_ECHO/REWARD_ME_GREEN";
  level.var_1488e4d2a4ace466["me_" + 2] = &"ZM_RB_ECHO/REWARD_ME_BLUE";
  level.var_1488e4d2a4ace466["me_" + 3] = &"ZM_RB_ECHO/REWARD_ME_PURPLE";
  level.var_1488e4d2a4ace466["me_" + 4] = &"ZM_RB_ECHO/REWARD_ME_ORANGE";
  level.var_1488e4d2a4ace466["me_" + 5] = &"ZM_RB_ECHO/REWARD_ME_RED";
}

function private function_24ecb66295f8f2e5() {
  level.var_a94675d7f0f10828 = [];
  level.var_a94675d7f0f10828["specialty_juggernog"] = &"zombie_perks/juggernog";
  level.var_a94675d7f0f10828["specialty_quickrevive"] = &"zombie_perks/quick_revive";
  level.var_a94675d7f0f10828["specialty_speedcola"] = &"zombie_perks/speedcola";
  level.var_a94675d7f0f10828["specialty_staminup"] = &"zombie_perks/staminup";
  level.var_a94675d7f0f10828["specialty_deadshot"] = &"zombie_perks/deadshot";
  level.var_a94675d7f0f10828["specialty_death_perception"] = &"zombie_perks/deathperception";
  level.var_a94675d7f0f10828["specialty_elemental_pop"] = &"zombie_perks/elemental_pop";
  level.var_a94675d7f0f10828["specialty_phd_flopper"] = &"zombie_perks/phd_flopper";
  level.var_a94675d7f0f10828["specialty_vulture_aid"] = &"zombie_perks/vulture_aid";
  level.var_a94675d7f0f10828["specialty_m_mod"] = &"zombie_perks/mmod";
  level.var_a94675d7f0f10828["specialty_d_mod"] = &"zombie_perks/d_mod";
  level.var_a94675d7f0f10828["specialty_w_mod"] = &"zombie_perks/w_mod";
  level.var_a94675d7f0f10828["specialty_y_mod"] = &"ZOMBIE_PERKS/Y_MOD";
  level.var_4ad95315c22d9719 = [];
  level.var_4ad95315c22d9719["specialty_juggernog"] = &"zombie_perks/juggernog_desc";
  level.var_4ad95315c22d9719["specialty_quickrevive"] = &"zombie_perks/quick_revive_desc";
  level.var_4ad95315c22d9719["specialty_speedcola"] = &"zombie_perks/speedcola_desc";
  level.var_4ad95315c22d9719["specialty_staminup"] = &"zombie_perks/staminup_desc";
  level.var_4ad95315c22d9719["specialty_deadshot"] = &"zombie_perks/deadshot_desc";
  level.var_4ad95315c22d9719["specialty_death_perception"] = &"zombie_perks/deathperception_desc";
  level.var_4ad95315c22d9719["specialty_elemental_pop"] = &"zombie_perks/elemental_pop_desc";
  level.var_4ad95315c22d9719["specialty_phd_flopper"] = &"zombie_perks/phd_flopper_desc";
  level.var_4ad95315c22d9719["specialty_vulture_aid"] = &"zombie_perks/vulture_aid_desc";
  level.var_4ad95315c22d9719["specialty_m_mod"] = &"zombie_perks/mmod_desc";
  level.var_4ad95315c22d9719["specialty_d_mod"] = &"zombie_perks/d_mod_desc";
  level.var_4ad95315c22d9719["specialty_w_mod"] = &"zombie_perks/w_mod_desc";
  level.var_4ad95315c22d9719["specialty_y_mod"] = &"ZOMBIE_PERKS/Y_MOD_DESC";
  level.var_3f3e6e7f86bf475a = [];
  level.var_3f3e6e7f86bf475a["brainrot"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_BRAINROT";
  level.var_3f3e6e7f86bf475a["cryofreeze"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_CRYOFREEZE";
  level.var_3f3e6e7f86bf475a["deadwire"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_DEADWIRE";
  level.var_3f3e6e7f86bf475a["fw_ammomod"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_FW";
  level.var_3f3e6e7f86bf475a["napalmburst"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_NAPALMBURST";
  level.var_3f3e6e7f86bf475a["lightray"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_LIGHTRAY";
  level.var_3f3e6e7f86bf475a["shadowvortex"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_SHADOWVORTEX";
  level.var_3f3e6e7f86bf475a["shatterblast"] = &"ZM_RB_ECHO/REWARD_AMMO_MOD_SHATTERBLAST";
  level.var_cb67e4cb2ce9c0f8 = [];
  level.var_cb67e4cb2ce9c0f8["super_aether_shroud"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_AETHER_SHROUD";
  level.var_cb67e4cb2ce9c0f8["super_energy_mine"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_ENERGY_MINE";
  level.var_cb67e4cb2ce9c0f8["super_frenzied_guard"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_FRENZIED_GUARD";
  level.var_cb67e4cb2ce9c0f8["super_frost_blast"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_FROST_BLAST";
  level.var_cb67e4cb2ce9c0f8["super_healing_aura"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_HEALING_AURA";
  level.var_cb67e4cb2ce9c0f8["super_tesla_storm"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_TESLA_STORM";
  level.var_cb67e4cb2ce9c0f8["super_dark_flare"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_DARK_FLARE";
  level.var_cb67e4cb2ce9c0f8["super_mary_paris"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_MARY_PARIS";
  level.var_cb67e4cb2ce9c0f8["super_toxic_growth"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_TOXIC_GROWTH";
  level.var_cb67e4cb2ce9c0f8["super_wiley_fox"] = &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE_WILEY_FOX";
}

function private function_2c9ca6bc8da0b125() {
  level.var_9bcc792067acc484 = [];
  level.var_9bcc792067acc484["specialty_juggernog"] = "ui_icon_perks_zm_juggernaut";
  level.var_9bcc792067acc484["specialty_quickrevive"] = "ui_icon_perks_zm_quickrevive";
  level.var_9bcc792067acc484["specialty_speedcola"] = "ui_icon_perks_zm_speedloader";
  level.var_9bcc792067acc484["specialty_staminup"] = "ui_icon_perks_zm_staminup";
  level.var_9bcc792067acc484["specialty_deadshot"] = "ui_icon_perks_zm_deadshot";
  level.var_9bcc792067acc484["specialty_death_perception"] = "ui_icon_perks_zm_deathperception";
  level.var_9bcc792067acc484["specialty_elemental_pop"] = "ui_icon_perks_zm_elemental_pop";
  level.var_9bcc792067acc484["specialty_phd_flopper"] = "ui_icon_perks_zm_phdslider";
  level.var_9bcc792067acc484["specialty_vulture_aid"] = "ui_icon_perks_vulture_aid";
  level.var_9bcc792067acc484["specialty_m_mod"] = "ui_icon_perks_melee_macchiato";
  level.var_9bcc792067acc484["specialty_d_mod"] = "ui_icon_perks_double_tap";
  level.var_9bcc792067acc484["specialty_w_mod"] = "ui_icon_perks_wisp_tea";
  level.var_9bcc792067acc484["specialty_y_mod"] = "ui_icon_perks_widows_wine";
  level.var_9797eca6334f344a = [];
  level.var_9797eca6334f344a["brainrot"] = "ui_icons_elementaldamage_toxic";
  level.var_9797eca6334f344a["cryofreeze"] = "ui_icons_elementaldamage_cold";
  level.var_9797eca6334f344a["deadwire"] = "ui_icons_elementaldamage_electrical";
  level.var_9797eca6334f344a["fw_ammomod"] = "ui_icon_zombie_purchasemenu_ammomod_fireworks";
  level.var_9797eca6334f344a["napalmburst"] = "ui_icons_elementaldamage_fire";
  level.var_9797eca6334f344a["lightray"] = "ui_icons_elementaldamage_light";
  level.var_9797eca6334f344a["shadowvortex"] = "ui_icons_elementaldamage_dark";
  level.var_9797eca6334f344a["shatterblast"] = "ui_icons_elementaldamage_explosive";
  level.var_d1f37df33bd2604f = [];
  level.var_d1f37df33bd2604f["super_aether_shroud"] = "ui_icon_fieldupgrade_zm_aether_shroud";
  level.var_d1f37df33bd2604f["super_energy_mine"] = "ui_icon_fieldupgrade_zm_energy_mine";
  level.var_d1f37df33bd2604f["super_frenzied_guard"] = "ui_icon_fieldupgrade_zm_frenzied_guard";
  level.var_d1f37df33bd2604f["super_frost_blast"] = "ui_icon_fieldupgrade_zm_frost_blast";
  level.var_d1f37df33bd2604f["super_healing_aura"] = "ui_icon_fieldupgrade_zm_healing_aura";
  level.var_d1f37df33bd2604f["super_tesla_storm"] = "ui_icon_fieldupgrade_zm_lightning_links";
  level.var_d1f37df33bd2604f["super_dark_flare"] = "ui_icon_fieldupgrade_zm_dark_flare";
  level.var_d1f37df33bd2604f["super_mary_paris"] = "ui_icon_fieldupgrade_zm_bunny";
  level.var_d1f37df33bd2604f["super_toxic_growth"] = "ui_icon_fieldupgrade_zm_toxic_growth";
  level.var_d1f37df33bd2604f["super_wiley_fox"] = "sat_ui_icon_zm_fieldupgrade_wildfire";
}

function private function_1ef78a0e3bc62b40() {
  level.var_d8e750fbdcbb10bd = [];
  level.var_d8e750fbdcbb10bd[0] = {
    #var_bf5bf325aa8d9077: undefined, #var_d55fb892d0366341: 0, #var_e63ea63fe0f44197: 0
  };
  level.var_d8e750fbdcbb10bd[1] = {
    #var_bf5bf325aa8d9077: undefined, #var_d55fb892d0366341: 0, #var_e63ea63fe0f44197: 1
  };
  level.var_d8e750fbdcbb10bd[2] = {
    #var_bf5bf325aa8d9077: undefined, #var_d55fb892d0366341: 0, #var_e63ea63fe0f44197: 2
  };
  level.var_d8e750fbdcbb10bd[3] = {
    #var_bf5bf325aa8d9077: "extra_portal", #var_d55fb892d0366341: 1, #var_e63ea63fe0f44197: 3
  };
  level.var_d8e750fbdcbb10bd[4] = {
    #var_bf5bf325aa8d9077: "extra_portal_2", #var_d55fb892d0366341: 1, #var_e63ea63fe0f44197: 4
  };
  level.var_7b14f8737692b012 = [];
  var_9b1b9a592e88c59d = level.var_2add2332a4635bbb.var_bcf87c357a7634ec;
  var_a2e5bbda4afb747 = level.var_2add2332a4635bbb.var_faa951df3f188328 ?? [];
  var_9b1b9a592e88c59d = arraycombine(var_9b1b9a592e88c59d, var_a2e5bbda4afb747);

  foreach(var_fe4693541ae50b5c in var_9b1b9a592e88c59d) {
    a_structs = utility::getStructArray(var_fe4693541ae50b5c, "script_noteworthy");
    var_54e612115e4be87a = [];

    foreach(var_16af6624858ffa21 in a_structs) {
      if(!isDefined(var_16af6624858ffa21.script_index)) {
        iprintlnbold("<dev string:x3cf>" + var_fe4693541ae50b5c + "<dev string:x3ed>" + var_16af6624858ffa21.origin + "<dev string:x3f3>");

        continue;
      }

      n_index = int(var_16af6624858ffa21.script_index);

      if(!isDefined(level.var_d8e750fbdcbb10bd[n_index])) {
        iprintlnbold("<dev string:x3cf>" + var_fe4693541ae50b5c + "<dev string:x3ed>" + var_16af6624858ffa21.origin + "<dev string:x413>" + n_index + "<dev string:x42e>");

        continue;
      }

      var_8c4fe62d01999d1e = zone_manager::function_90e5c3e2272b0130(var_16af6624858ffa21.origin);
      var_4cdafb4532dd9de4 = isDefined(var_8c4fe62d01999d1e) ? var_8c4fe62d01999d1e.script_zone_name : undefined;

      if(!isDefined(var_4cdafb4532dd9de4)) {
        iprintlnbold("<dev string:x3cf>" + var_fe4693541ae50b5c + "<dev string:x3ed>" + var_16af6624858ffa21.origin + "<dev string:x43a>");

        continue;
      }

      var_1344b6c6ccd6e526 = level.var_d8e750fbdcbb10bd[n_index];
      var_54e612115e4be87a[n_index] = {
        #var_bf5bf325aa8d9077: var_1344b6c6ccd6e526.var_bf5bf325aa8d9077, #var_d55fb892d0366341: var_1344b6c6ccd6e526.var_d55fb892d0366341, #var_e63ea63fe0f44197: var_1344b6c6ccd6e526.var_e63ea63fe0f44197, #noteworthy: n_index, #var_4cdafb4532dd9de4: var_4cdafb4532dd9de4, #angles: var_16af6624858ffa21.angles ?? (0, 0, 0), #origin: var_16af6624858ffa21.origin
      };
    }

    assert(var_54e612115e4be87a.size >= 5, "<dev string:x44f>" + var_fe4693541ae50b5c + "<dev string:x468>" + var_54e612115e4be87a.size + "<dev string:x46f>" + 5);
    var_54e612115e4be87a[0].var_fe4693541ae50b5c = var_fe4693541ae50b5c;
    level.var_7b14f8737692b012[level.var_7b14f8737692b012.size] = var_54e612115e4be87a;

    if(var_fe4693541ae50b5c == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
      level.var_4c9111b731176f = var_54e612115e4be87a;
    }
  }

  assert(level.var_7b14f8737692b012.size > 0, "<dev string:x47f>");

  iprintlnbold("<dev string:x4e1>" + level.var_7b14f8737692b012.size + "<dev string:x4f5>");
}

function private function_59a26b1bd7f03317() {
  var_226ce6d57a347343 = [];

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    var_8c4fe62d01999d1e = player zone_manager::get_current_zone();

    if(isDefined(var_8c4fe62d01999d1e)) {
      var_226ce6d57a347343 = arraycombineunique(var_226ce6d57a347343, [var_8c4fe62d01999d1e.script_zone_name]);
    }
  }

  var_2dce74f114436884 = [];

  foreach(var_54e612115e4be87a in level.var_7b14f8737692b012) {
    if(level.var_cf5927ac4c367a67 && var_54e612115e4be87a[0].var_fe4693541ae50b5c == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
      continue;
    }

    var_6469c1e4d3ac4060 = var_54e612115e4be87a[0];

    if(!isDefined(var_6469c1e4d3ac4060) || !zone_manager::function_215a1f8a5989e55f(var_6469c1e4d3ac4060.var_4cdafb4532dd9de4)) {
      continue;
    }

    var_fe4693541ae50b5c = var_6469c1e4d3ac4060.var_fe4693541ae50b5c;
    var_a96ce8e20d104671 = level.var_2add2332a4635bbb.var_8eac6e744e8c5bf1[var_fe4693541ae50b5c];
    var_cb4ad280dae1e101 = 0;

    if(isDefined(var_a96ce8e20d104671)) {
      foreach(var_2762308bdbfb9e78 in var_a96ce8e20d104671) {
        if(arraycontains(var_226ce6d57a347343, var_2762308bdbfb9e78)) {
          var_cb4ad280dae1e101 = 1;
          break;
        }
      }
    }

    if(var_cb4ad280dae1e101) {
      var_2dce74f114436884[var_2dce74f114436884.size] = var_54e612115e4be87a;
    }
  }

  if(!var_2dce74f114436884.size) {
    if(level.var_cf5927ac4c367a67) {
      var_2dce74f114436884 = [];

      foreach(var_54e612115e4be87a in level.var_7b14f8737692b012) {
        if(var_54e612115e4be87a[0].var_fe4693541ae50b5c != level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
          var_2dce74f114436884[var_2dce74f114436884.size] = var_54e612115e4be87a;
        }
      }
    } else {
      var_2dce74f114436884 = level.var_7b14f8737692b012;
    }
  }

  var_4947d42b2ba36493 = var_2dce74f114436884[0];
  var_9565693b5c2000e4 = 999999;

  foreach(var_54e612115e4be87a in var_2dce74f114436884) {
    var_6469c1e4d3ac4060 = var_54e612115e4be87a[0];

    if(!isDefined(var_6469c1e4d3ac4060)) {
      continue;
    }

    foreach(player in level.players) {
      if(!isalive(player)) {
        continue;
      }

      var_b6081b1b6ba5e8b5 = distance(var_6469c1e4d3ac4060.origin, player.origin);

      if(var_b6081b1b6ba5e8b5 < var_9565693b5c2000e4) {
        var_9565693b5c2000e4 = var_b6081b1b6ba5e8b5;
        var_4947d42b2ba36493 = var_54e612115e4be87a;
      }
    }
  }

  level.var_ad0c50e3383a3d97 = var_4947d42b2ba36493;

  iprintlnbold("<dev string:x504>" + var_4947d42b2ba36493[0].origin + "<dev string:x52e>");
}

function private function_a64ebab41f0b1956() {
  var_62638af37653ded7 = level.var_2add2332a4635bbb.var_bcf87c357a7634ec;
  var_2fbb4138cf0f855f = [];

  foreach(str_name in var_62638af37653ded7) {
    if(str_name == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
      if(level.var_cf5927ac4c367a67) {
        continue;
      }
    }

    if(str_name == level.var_2add2332a4635bbb.var_8074703df595efae && level.var_b71496deb2f6852e) {
      continue;
    }

    var_2fbb4138cf0f855f[var_2fbb4138cf0f855f.size] = str_name;
  }

  level.var_b71496deb2f6852e = 0;
  var_2fbb4138cf0f855f = arrayrandomize(var_2fbb4138cf0f855f);

  if(var_2fbb4138cf0f855f.size > 1 && var_2fbb4138cf0f855f[0] == level.var_8f9e5e6c5e6959a3) {
    var_7ef15048590c2cd2 = randomintrange(1, var_2fbb4138cf0f855f.size);
    var_1f6e9186f2b19820 = var_2fbb4138cf0f855f[0];
    var_2fbb4138cf0f855f[0] = var_2fbb4138cf0f855f[var_7ef15048590c2cd2];
    var_2fbb4138cf0f855f[var_7ef15048590c2cd2] = var_1f6e9186f2b19820;
  }

  level.var_426524a88a587a04 = var_2fbb4138cf0f855f;
}

function private function_d93966b836170afd() {
  var_926826280888e3a7 = (level.round_number ?? 0) + 1;

  if(function_d021285743f00125(var_926826280888e3a7) && isDefined(level.var_4c9111b731176f)) {
    s_dest = level.var_4c9111b731176f[0];
    return {
      #var_fe4693541ae50b5c: level.var_2add2332a4635bbb.var_4aa676077979d1dd, #angles: s_dest.angles, #origin: s_dest.origin
    };
  }

  if(!level.var_426524a88a587a04.size) {
    function_a64ebab41f0b1956();
  }

  var_511624104e136637 = level.var_426524a88a587a04[0];
  level.var_426524a88a587a04 = arrayremove(level.var_426524a88a587a04, var_511624104e136637);
  level.var_8f9e5e6c5e6959a3 = var_511624104e136637;

  foreach(var_54e612115e4be87a in level.var_7b14f8737692b012) {
    if(var_54e612115e4be87a[0].var_fe4693541ae50b5c == var_511624104e136637) {
      s_dest = var_54e612115e4be87a[0];
      return {
        #var_fe4693541ae50b5c: s_dest.var_fe4693541ae50b5c, #angles: s_dest.angles, #origin: s_dest.origin
      };
    }
  }

  s_dest = level.var_7b14f8737692b012[0][0];
  return {
    #var_fe4693541ae50b5c: s_dest.var_fe4693541ae50b5c, #angles: s_dest.angles, #origin: s_dest.origin
  };
}

function private function_9707356b9da2a1d7(params) {
  waitframe();

  if(isPlayer(self)) {
    self.var_74acee1c62f38269 = undefined;
  }
}

function private function_50fe2b88556cf38a(params) {
  if(!self.var_74acee1c62f38269) {
    waitframe();

    if(isPlayer(self)) {
      self.var_74acee1c62f38269 = 1;
      armor::givestartingarmor();
      namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(1);
    }

    return;
  }

  waitframe();

  if(isPlayer(self)) {
    armor::givestartingarmor();
  }
}

function private function_92bcaa1f58045f02(params) {
  self endon(#"death_or_disconnect");
  thread function_924f107baf9162a8();
  thread function_dbb1be22310e4a82();

  if(self.var_cff5c6b8e3a3aec4 && self.var_1b3b90bb5ee87f51) {
    self.var_cff5c6b8e3a3aec4 = undefined;

    if(isDefined(self.a_saved_weapons)) {
      if(!self.var_553655096f6ba26) {
        self.a_saved_weapons["super"]["ref"] = undefined;
        perkpackage::perkpackage_giveimmediate("none");
        perkpackage::perkpackage_reset();
      }

      zm_utility::function_663d59490abc834f();
    } else {
      function_b546ad1adb3d7895();
    }

    thread function_182f9140a9e02219();
    level.var_7ec0fa784f8d9bef--;

    if(level.var_7ec0fa784f8d9bef <= 0) {
      level notify(#"echo_dead_respawns_done");
    }

    return;
  }

  self.a_saved_weapons = undefined;
  self.var_553655096f6ba26 = 0;
  thread function_63338426a835291();
  self.var_4d71b356f97bb810 = 0;

  if(!callback::exists(#"reload", &function_22f60716c327f499)) {
    callback::add(#"reload", &function_22f60716c327f499);
  }

  if(!callback::exists("phantom_augment_reload_completed", &function_22f60716c327f499)) {
    callback::add("phantom_augment_reload_completed", &function_22f60716c327f499);
  }

  level utility::flag_wait("begin_round_logic");
  function_b546ad1adb3d7895();

  thread function_d113bbec975d1d13();

  thread function_20a81b7dbd347e3f();

  zombie_augments::function_aac93cc049fd5090();
  self.var_1b3b90bb5ee87f51 = 1;
}

function private function_488b2d4006c47afd() {
  if(function_ca8ffa3d9e0d16c9("start_pistol_rare")) {
    return 2;
  }

  if(function_ca8ffa3d9e0d16c9("start_pistol_uncommon")) {
    return 1;
  }

  return 0;
}

function private function_ccfdc1c153aef79() {
  if(!self.var_282313ba8fafa8c6) {
    return;
  }

  if(!self.var_1b3b90bb5ee87f51) {
    return;
  }

  var_efe133da0fd52cb4 = function_488b2d4006c47afd();

  if(var_efe133da0fd52cb4 <= 0) {
    return;
  }

  weapon = function_67888fed3455ee18();

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    return;
  }

  if(weapon::isfistweapon(weapon) || weapon.ismeleeweapon || weapon::function_6b74ecd475e99b4(weapon) || weapon::iswonderweapon(weapon) || weapon::iskillstreakweapon(weapon)) {
    return;
  }

  var_6d5d0b86fd27bb58 = item_weapon::function_fb81bd2fe070faa6(weapon);

  if(var_6d5d0b86fd27bb58 >= var_efe133da0fd52cb4) {
    return;
  }

  item_weapon::function_40e1cbd0e1f47d1a(weapon, var_efe133da0fd52cb4, 1);

  iprintlnbold("<dev string:x530>" + var_efe133da0fd52cb4);
}

function private function_b546ad1adb3d7895() {
  self takeallweapons();
  equipment_mp::takeequipment("primary");
  equipment_mp::takeequipment("secondary");
  perkpackage::perkpackage_giveimmediate("none");
  perkpackage::perkpackage_reset();
  val::set("forever", "super_switching", 0);
  val::set("forever", "weapon_first_raise_anims", 0);
  var_5889c126ebd7f93c = function_488b2d4006c47afd();
  s_data = {
    #rarity: var_5889c126ebd7f93c, #class: "pi"};
  function_5e77f92368581dee({
    #data: s_data
  }, 1);
  function_50fe2b88556cf38a();
}

function private function_924f107baf9162a8() {
  self endon(#"death_or_disconnect");

  for(;;) {
    self waittill(#"last_stand_enter");
    zm_utility::function_d47920bb0d5fa327("rbecho_laststand");
  }
}

function private function_22f60716c327f499(params) {
  weapon = self getcurrentweapon();

  if(weapon::iswonderweapon(weapon) || weapon.ismeleeweapon) {
    return;
  }

  if(weapon.basename == "t10_ks_m202") {
    return;
  }

  if(weapon.isalternate) {
    if(weapon.classname == "grenade" && weapon.basename != "sat_pi_alcor_mp") {
      return;
    }

    if(weapon.classname == "spread" && weapon.basename == "sat_sn_caspian_mp") {
      return;
    }
  }

  thread function_d9896feb71747e4c(weapon);
}

function private function_d9896feb71747e4c(weapon) {
  self notify(#"hash_498323ecd1d6f2c7");
  self endon(#"hash_498323ecd1d6f2c7");
  self endon(#"death_or_disconnect");
  self endon(#"weapon_change");
  var_8ce42b247652fc18 = weaponmaxammo(weapon);
  var_221205f4a49f83ef = self getweaponammostock(weapon);

  if(var_221205f4a49f83ef >= var_8ce42b247652fc18) {
    return;
  }

  var_6d5430a0fa352bcb = int(max((var_8ce42b247652fc18 - var_221205f4a49f83ef) / 20, 1));

  while(var_221205f4a49f83ef < var_8ce42b247652fc18) {
    wait 0.1;
    var_221205f4a49f83ef = min(var_221205f4a49f83ef + var_6d5430a0fa352bcb, var_8ce42b247652fc18);
    self setweaponammostock(weapon, int(var_221205f4a49f83ef));
  }
}

function private function_dbb1be22310e4a82() {
  self notify(#"hash_8762af186d962442");
  self endon(#"hash_8762af186d962442");
  self endon(#"death_or_disconnect");
  level endon(#"game_ended");

  while(true) {
    wait 1;
    var_45346ba0b8b44a4a = self hasperk("specialty_ammodrainsfromstockfirst");
    var_3df86f0b126863ab = self getweaponslistprimaries();

    foreach(weapon in var_3df86f0b126863ab) {
      if(weapon::iswonderweapon(weapon) || weapon.ismeleeweapon || weapon.isalternate) {
        continue;
      }

      if(function_f5481110088f9c56(weapon)) {
        self setweaponammoclip(weapon, weaponclipsize(weapon));
        continue;
      }

      if(var_45346ba0b8b44a4a) {
        self givemaxammo(weapon);
      }
    }
  }
}

function private function_f5481110088f9c56(weapon) {
  if(function_fbb6adbc1a89658a(weapon)) {
    return true;
  }

  if(issubstr(weapon.magazine, "beltfed")) {
    return true;
  }

  if(weapon.reloaddisabled) {
    return true;
  }

  return false;
}

function private function_9bd4aa58f8aee070(var_41b74f6a56a15c14, var_ac07512145efb190) {
  var_de517f97a9d8d594 = zm_round_spawning::function_4ed4fdc352e66c9(var_41b74f6a56a15c14);

  switch (var_ac07512145efb190) {
    case 1:
      max_count = var_de517f97a9d8d594.roundcount;
      break;
    case 2:
      max_count = var_de517f97a9d8d594.var_a42625720c9305fb;
      break;
    case 3:
      max_count = var_de517f97a9d8d594.var_a4221f720c8f02f2;
      break;
    default:
      max_count = var_de517f97a9d8d594.var_a42f31720c9d3f0d;
      break;
  }

  if(var_de517f97a9d8d594.roundnumber != var_41b74f6a56a15c14) {
    if(var_ac07512145efb190 == 1) {
      var_43e8a3181b2fbda5 = level.var_a009ab14ee0d3223.linearscalarsolo;
    } else {
      var_43e8a3181b2fbda5 = level.var_a009ab14ee0d3223.linearscalarcoop;
    }

    multiplier = (var_41b74f6a56a15c14 - var_de517f97a9d8d594.roundnumber) * var_43e8a3181b2fbda5;
    max_count += int(max_count * multiplier);
  }

  var_56365baa6a830fce = 200 + max(0, var_ac07512145efb190 - 1) * 100;
  max_count = clamp(max_count, zm_round_spawning::function_4ed4fdc352e66c9(1).roundcount, var_56365baa6a830fce);
  return max_count;
}

function private function_163f1c895105f646() {
  level.var_8bf06892f4be21c = level.var_2add2332a4635bbb.var_82ea5be5455d5401 ?? ["zombie_ghoul_hvt", "zombie_amalgam", "zombie_viper_hvt", "zombie_callisto_hvt", "zombie_abom_hvt"];
  level.var_eab60c4a1e53dcdb = [];
  var_272915a5526bc115 = level.var_ff633893b6fa75c3.var_272915a5526bc115;
  var_e6cc809893320971 = level.var_ff633893b6fa75c3.var_e6cc809893320971;

  for(i = 0; i < var_272915a5526bc115.size; i++) {
    if(isDefined(var_e6cc809893320971[i])) {
      level.var_eab60c4a1e53dcdb[var_272915a5526bc115[i]] = var_e6cc809893320971[i];
    }
  }
}

function private function_ca646f852e9d0d35(params) {
  self endon(#"death");

  if(zm_round_logic::function_c00961f92fc28240() < 10) {
    if(issubstr(self.subclass, "zombie_base") && utility::cointoss()) {
      if(zm_round_logic::function_c00961f92fc28240() < 6) {
        thread zombie_utils::function_a8ce00e0448cb6f0("run", "rampage_inducer", 31);
      } else {
        thread zombie_utils::function_a8ce00e0448cb6f0("sprint", "rampage_inducer", 31);
      }
    }

    return;
  }

  level callback::remove("on_zombie_ai_spawned", &function_ca646f852e9d0d35);
}

function private function_ababdb4db38b0d7b(params) {
  if(!issubstr(self.subclass, "zombie_base")) {
    return;
  }

  round_number = zm_round_logic::function_c00961f92fc28240();

  switch (round_number) {
    case 1:
      ai::function_38dbe69f03da5207(50);
      break;
    case 2:
      ai::function_38dbe69f03da5207(80);
      break;
    case 3:
      ai::function_38dbe69f03da5207(110);
      break;
    case 4:
      ai::function_38dbe69f03da5207(140);
      break;
    case 5:
      ai::function_38dbe69f03da5207(170);
      break;
    case 6:
      ai::function_38dbe69f03da5207(225);
      break;
    case 7:
      ai::function_38dbe69f03da5207(280);
      break;
    case 8:
      ai::function_38dbe69f03da5207(335);
      break;
    case 9:
      ai::function_38dbe69f03da5207(390);
      break;
    case 10:
      ai::function_38dbe69f03da5207(445);
      break;
    case 11:
      ai::function_38dbe69f03da5207(500);
      break;
    case 12:
      ai::function_38dbe69f03da5207(615);
      break;
    case 13:
      ai::function_38dbe69f03da5207(730);
      break;
    case 14:
      ai::function_38dbe69f03da5207(845);
      break;
    case 15:
      ai::function_38dbe69f03da5207(960);
      break;
    default:
      break;
  }

  if(round_number > 15) {
    level callback::remove("on_zombie_ai_spawned", &function_ababdb4db38b0d7b);
  }
}

function private function_5e1c509a0fa6c934() {
  var_33a8fe8c60ffc725 = getdvarint(@ "hash_2216f1745cf4ca17", 1);
  var_7e8f334b4563c8d3 = undefined;

  if(var_33a8fe8c60ffc725 == 2) {
    var_7e8f334b4563c8d3 = getDvar(@ "hash_b0eeae1e599f6669", "run");
  } else if(var_33a8fe8c60ffc725 == 3) {
    var_7e8f334b4563c8d3 = getDvar(@ "hash_b0eead1e599f6436", "sprint");
  }

  level.var_7c12c81c2ca8f8d7 = {
    #var_3515b1dcce563e49: var_7e8f334b4563c8d3, #var_ba07e2be6da3e238: 1, #var_d8de6cd80d263e6c: 1, #var_aa12b9c391f93859: 1, #var_33a8fe8c60ffc725: var_33a8fe8c60ffc725
  };

  if(var_33a8fe8c60ffc725 > 1) {
    level callback::add("on_round_start", &function_27ac210bbc2def37);
  }

  level callback::add("on_zombie_ai_spawned", &function_862c2249cd06de88);
}

function private function_27ac210bbc2def37(params) {
  round_number = params.roundnumber;
  var_33a8fe8c60ffc725 = level.var_7c12c81c2ca8f8d7.var_33a8fe8c60ffc725;

  if(var_33a8fe8c60ffc725 == 2) {
    if(round_number < 10) {
      level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_c000cf96af4fbc5c", 1.25);
    } else if(round_number < 16) {
      level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_c000d296af4fc2f5", 1.5);
    } else if(round_number < 21) {
      level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_c000d196af4fc0c2", 2);
    } else {
      level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_c000cc96af4fb5c3", 2.5);
    }
  } else if(round_number < 10) {
    level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_ccc28896b8052237", 1.5);
  } else if(round_number < 16) {
    level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_ccc28996b805246a", 2);
  } else if(round_number < 21) {
    level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_ccc28a96b805269d", 3);
  } else {
    level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 = getdvarfloat(@ "hash_ccc28396b8051738", 4);
  }

  if(var_33a8fe8c60ffc725 == 2) {
    if(round_number < 10) {
      level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_ae0058ee9dbf488d", 1.25);
    } else if(round_number < 16) {
      level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_ae0055ee9dbf41f4", 1.5);
    } else if(round_number < 21) {
      level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_ae0056ee9dbf4427", 2);
    } else {
      level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_ae0053ee9dbf3d8e", 2.5);
    }
  } else if(round_number < 10) {
    level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_a13e1fee9508c932", 1.5);
  } else if(round_number < 16) {
    level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_a13e1eee9508c6ff", 2);
  } else if(round_number < 21) {
    level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_a13e1dee9508c4cc", 3);
  } else {
    level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c = getdvarfloat(@ "hash_a13e1cee9508c299", 4);
  }

  if(var_33a8fe8c60ffc725 == 2) {
    if(round_number < 10) {
      level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_ad2323ef1c69c6d", 1.25);
    } else if(round_number < 16) {
      level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_ad22f3ef1c695d4", 1.5);
    } else if(round_number < 21) {
      level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_ad2303ef1c69807", 2);
    } else {
      level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_ad22d3ef1c6916e", 2.5);
    }

    return;
  }

  if(round_number < 10) {
    level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_f9aa793ee43b0d92", 1.5);
    return;
  }

  if(round_number < 16) {
    level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_f9aa783ee43b0b5f", 2);
    return;
  }

  if(round_number < 21) {
    level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_f9aa773ee43b092c", 3);
    return;
  }

  level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 = getdvarfloat(@ "hash_f9aa763ee43b06f9", 4);
}

function private function_862c2249cd06de88(params) {
  if(isDefined(self.var_c542902f7936ac8e)) {
    if(issubstr(self.subclass, "zombie_base")) {
      self.var_6c41e8e873b7594e = int(self.var_c542902f7936ac8e * (level.var_7c12c81c2ca8f8d7.var_aa12b9c391f93859 ?? 1));
    } else if(self.aicategory == "special") {
      self.var_6c41e8e873b7594e = int(self.var_c542902f7936ac8e * (level.var_7c12c81c2ca8f8d7.var_d8de6cd80d263e6c ?? 1));
    } else if(self.aicategory == "elite" || self.aicategory == "hvt") {
      self.var_6c41e8e873b7594e = int(self.var_c542902f7936ac8e * (level.var_7c12c81c2ca8f8d7.var_ba07e2be6da3e238 ?? 1));
    }
  }

  var_7e8f334b4563c8d3 = level.var_7c12c81c2ca8f8d7.var_3515b1dcce563e49;

  if(isDefined(var_7e8f334b4563c8d3) && issubstr(self.subclass, "zombie_base")) {
    thread zombie_utils::function_a8ce00e0448cb6f0(var_7e8f334b4563c8d3, "rampage_inducer", 31);
  }
}

function private function_1ce67f3b4ca4e165(var_d322564563b13b89, var_3078ba5f7bb828ec) {
  var_6d3d003dd1a8d270 = level.var_e8b652abd3805da2[var_3078ba5f7bb828ec];
  var_838c31c163be5a72 = [];

  while(true) {
    var_3309d0eaa7261604 = arraycombine(var_d322564563b13b89 ?? [], var_838c31c163be5a72);
    var_a05268f65a66e130 = function_831ae0f272db49b7(var_3309d0eaa7261604, var_6d3d003dd1a8d270);

    if(!isDefined(var_a05268f65a66e130)) {
      return {
        #var_cb7c3168b258f2b: undefined, #data: function_2284026ad380271c(), #type: "essence"};
    }

    var_1344b6c6ccd6e526 = level.var_f6902967d180948a[var_a05268f65a66e130];
    var_c56b6ee6272e1ddf = function_28e6b54a7fe6513f(var_1344b6c6ccd6e526);

    if(isDefined(var_c56b6ee6272e1ddf)) {
      var_c56b6ee6272e1ddf.var_cb7c3168b258f2b = var_a05268f65a66e130;
      return var_c56b6ee6272e1ddf;
    }

    var_838c31c163be5a72[var_838c31c163be5a72.size] = var_a05268f65a66e130;
  }
}

function private function_4476990f31d891a1(str_type) {
  switch (str_type) {
    case #"hash_c7320b84b20ec6ae":
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      return !function_ca8ffa3d9e0d16c9("unlock_pap_crystals");
    case #"hash_4e20f52fe10f267d":
      return !function_ca8ffa3d9e0d16c9("unlock_aether_tools");
    case #"hash_617c0facb611c9cb":
      return !function_ca8ffa3d9e0d16c9("unlock_armor_upgrade");
    case #"hash_ac7114576080f3cf":
      return !function_ca8ffa3d9e0d16c9("unlock_wonder_weapons");
    case #"hash_47611497d0263858":
      return !function_ca8ffa3d9e0d16c9("extra_portal");
    default:
      return 0;
  }
}

function private function_831ae0f272db49b7(var_8b05c0691aa5983a, var_6d3d003dd1a8d270, var_345404e18beb9da2 = 0) {
  var_49f7091014d2c59 = level.round_number ?? 1;
  var_ee2b6c8c0fff3ad = [];
  var_c7b118e568b0c229 = [];
  var_b1f7ccf9a7025db2 = 0;
  var_59ddc617b847765a = undefined;

  if(var_345404e18beb9da2 && isDefined(level.var_81a2e10a67d09162) && isDefined(level.var_81a2e10a67d09162.var_a3bc3d09d69c9c6b)) {
    var_59ddc617b847765a = [[level.var_81a2e10a67d09162.var_a3bc3d09d69c9c6b]]();
  }

  for(i = 0; i < level.var_f6902967d180948a.size; i++) {
    if(isDefined(var_8b05c0691aa5983a) && arraycontains(var_8b05c0691aa5983a, i)) {
      continue;
    }

    var_1344b6c6ccd6e526 = level.var_f6902967d180948a[i];

    if(isDefined(var_6d3d003dd1a8d270) && !arraycontains(var_6d3d003dd1a8d270, var_1344b6c6ccd6e526.type)) {
      continue;
    }

    if(!function_f50c3a3bfda3f267(var_1344b6c6ccd6e526, var_49f7091014d2c59)) {
      continue;
    }

    if(!function_56c22f196c66c161(var_1344b6c6ccd6e526.type)) {
      continue;
    }

    if(!var_345404e18beb9da2 && function_4476990f31d891a1(var_1344b6c6ccd6e526.type)) {
      continue;
    }

    var_a58b9f66285b1c55 = var_1344b6c6ccd6e526.weight;

    if(isDefined(var_59ddc617b847765a) && isDefined(var_59ddc617b847765a[var_1344b6c6ccd6e526.type])) {
      var_a58b9f66285b1c55 = var_59ddc617b847765a[var_1344b6c6ccd6e526.type];
    }

    if(var_a58b9f66285b1c55 <= 0) {
      continue;
    }

    var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
    var_c7b118e568b0c229[var_c7b118e568b0c229.size] = var_a58b9f66285b1c55;
    var_b1f7ccf9a7025db2 += var_a58b9f66285b1c55;
  }

  if(!var_ee2b6c8c0fff3ad.size || var_b1f7ccf9a7025db2 <= 0) {
    return;
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  for(i = 0; i < var_ee2b6c8c0fff3ad.size; i++) {
    n_roll -= var_c7b118e568b0c229[i];

    if(n_roll < 0) {
      return var_ee2b6c8c0fff3ad[i];
    }
  }

  return var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size - 1];
}

function private function_f50c3a3bfda3f267(var_1344b6c6ccd6e526, n_round) {
  if(n_round < var_1344b6c6ccd6e526.var_f023b791f94a8a51) {
    return false;
  }

  if(n_round > var_1344b6c6ccd6e526.var_48b7be3f6289b25f) {
    return false;
  }

  return true;
}

function private function_87774c1028706c4d(var_c56b6ee6272e1ddf) {
  if(function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf)) {
    return function_35d43d80df260198(var_c56b6ee6272e1ddf);
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      return "Rarity Upgrade";
    case #"hash_c7321084b20ece8d":
      return "Pack-a-Punch I";
    case #"hash_c7320d84b20ec9d4":
      return "Pack-a-Punch II";
    case #"hash_c7320e84b20ecb67":
      return "Pack-a-Punch III";
    case #"hash_c7320b84b20ec6ae":
      return "Pack-a-Punch IV";
    case #"hash_be4e031e7acb7b74":
      return "Ammo Mod";
    case #"hash_ac7114576080f3cf":
      return "Wonder Weapon";
    case #"hash_ab671284a3fc4e3d":
      return "Perk";
    case #"hash_17cd1fd5f990f7dd":
      return ("" + var_c56b6ee6272e1ddf.data + " Essence");
    case #"hash_b60679835e82a584":
      return "Field Upgrade";
    case #"hash_fdefe402d20f8998":
      return "Loadout Refill";
    case #"hash_617c0facb611c9cb":
      return "Armor Upgrade";
    case #"hash_622103c8ad3b11c8":
      return "Golden Armor";
    case #"hash_47611497d0263858":
      return "Augment";
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      var_8d849ae74095c740 = var_c56b6ee6272e1ddf.data.class + " [R" + var_c56b6ee6272e1ddf.data.rarity + "]";

      if(var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a > 0) {
        var_8d849ae74095c740 += " PAP" + var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a;
      }

      return var_8d849ae74095c740;
    default:
      return "Unknown Reward";
  }
}

function private function_56c22f196c66c161(str_type) {
  switch (str_type) {
    case #"hash_4e20f52fe10f267d":
      return function_470c12b5b33a33ef();
    case #"hash_c7321084b20ece8d":
      return function_f1243ac0dfad8595(1);
    case #"hash_c7320d84b20ec9d4":
      return function_f1243ac0dfad8595(2);
    case #"hash_c7320e84b20ecb67":
      return function_f1243ac0dfad8595(3);
    case #"hash_c7320b84b20ec6ae":
      return function_f1243ac0dfad8595(4);
    case #"hash_be4e031e7acb7b74":
      return function_3840701bf6752996();
    case #"hash_ac7114576080f3cf":
      return function_aa7ed21954902831();
    case #"hash_ab671284a3fc4e3d":
      return function_bb17445816468f93();
    case #"hash_b60679835e82a584":
      return function_a4b8e8475fcf2d2e();
    case #"hash_fdefe402d20f8998":
      return 1;
    case #"hash_617c0facb611c9cb":
      return function_b930a0aa46ef283d();
    case #"hash_622103c8ad3b11c8":
      return function_698262e196f8aad2();
    case #"hash_47611497d0263858":
      return function_6c4071607fa7a402();
    case #"hash_bef5ec0b3e197ae":
    case #"hash_17cd1fd5f990f7dd":
    case #"hash_27124c6c97ccffa1":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      return 1;
    default:
      return 0;
  }
}

function private function_d072bbe5cb36b391(var_c56b6ee6272e1ddf) {
  if(!isDefined(var_c56b6ee6272e1ddf) || !isDefined(var_c56b6ee6272e1ddf.data)) {
    return false;
  }

  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone || !pack_a_punch::can_pap(weapon)) {
    return false;
  }

  var_ea77b73fc54f0a79 = var_c56b6ee6272e1ddf.data;
  var_b68b19d9aed8b14e = function_f4bc24729fcdafca();

  if(var_ea77b73fc54f0a79 > var_b68b19d9aed8b14e) {
    return false;
  }

  return var_ea77b73fc54f0a79 > pack_a_punch::get_pap_level(weapon);
}

function private function_28e6b54a7fe6513f(var_1344b6c6ccd6e526, var_e2560635af8a29db = 0, var_31c77814d3f874c3 = []) {
  var_c56b6ee6272e1ddf = {
    #type: var_1344b6c6ccd6e526.type
  };

  switch (var_1344b6c6ccd6e526.type) {
    case #"hash_4e20f52fe10f267d":
      break;
    case #"hash_c7321084b20ece8d":
      var_c56b6ee6272e1ddf.data = 1;
      break;
    case #"hash_c7320d84b20ec9d4":
      var_c56b6ee6272e1ddf.data = 2;
      break;
    case #"hash_c7320e84b20ecb67":
      var_c56b6ee6272e1ddf.data = 3;
      break;
    case #"hash_c7320b84b20ec6ae":
      var_c56b6ee6272e1ddf.data = 4;
      break;
    case #"hash_be4e031e7acb7b74":
      var_c56b6ee6272e1ddf.data = function_e3b82f2ce2813ff6(var_e2560635af8a29db);

      if(!isDefined(var_c56b6ee6272e1ddf.data)) {
        return;
      }

      foreach(var_49a8cba96c1f4bac in level.var_5e4906d509cd618f) {
        if(var_49a8cba96c1f4bac.ammo_mod == var_c56b6ee6272e1ddf.data) {
          var_c56b6ee6272e1ddf.var_afdcadb44a80e6a2 = var_49a8cba96c1f4bac.var_afdcadb44a80e6a2;
          break;
        }
      }

      break;
    case #"hash_ac7114576080f3cf":
      var_c56b6ee6272e1ddf.data = utility::array_random(["sat_ww_raygun_mp", "sat_ww_raygunmark2_mp"]);
      break;
    case #"hash_ab671284a3fc4e3d":
      var_c56b6ee6272e1ddf.data = function_4f1934a9fb7b72b3(var_31c77814d3f874c3);

      if(!isDefined(var_c56b6ee6272e1ddf.data)) {
        return;
      }

      break;
    case #"hash_17cd1fd5f990f7dd":
      var_c56b6ee6272e1ddf.data = function_2284026ad380271c();
      break;
    case #"hash_b60679835e82a584":
      var_c56b6ee6272e1ddf.data = function_8434d0987195c0e();
      break;
    case #"hash_fdefe402d20f8998":
      break;
    case #"hash_617c0facb611c9cb":
      break;
    case #"hash_622103c8ad3b11c8":
      break;
    case #"hash_47611497d0263858":
      var_9e9cac9f003de860 = function_a877932ca0ed606d(var_31c77814d3f874c3);

      if(var_9e9cac9f003de860.size) {
        var_c56b6ee6272e1ddf.data = var_9e9cac9f003de860[randomint(var_9e9cac9f003de860.size)];
      }

      break;
    case #"hash_27124c6c97ccffa1":
      var_eb8ad6ec992c60 = function_9ed9288b6e3e4834();
      var_5be33a172f0b3d3c = function_7892867ba10e3a9(var_eb8ad6ec992c60.class);
      var_c56b6ee6272e1ddf.type = var_eb8ad6ec992c60.type;
      var_c56b6ee6272e1ddf.data = {
        #var_28b2111b72fc4c8a: var_5be33a172f0b3d3c.var_28b2111b72fc4c8a, #rarity: var_5be33a172f0b3d3c.rarity, #class: var_eb8ad6ec992c60.class
      };
      break;
  }

  return var_c56b6ee6272e1ddf;
}

function private function_86c3af0191640716(var_c56b6ee6272e1ddf) {
  if(function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf)) {
    function_7361be97a6acf949(self, var_c56b6ee6272e1ddf);
    return;
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      function_a305c74e1e4a27a1(var_c56b6ee6272e1ddf);
      break;
    case #"hash_c7320b84b20ec6ae":
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      function_f08342e3447015ed(var_c56b6ee6272e1ddf);
      break;
    case #"hash_be4e031e7acb7b74":
      function_641f99823dda0040(var_c56b6ee6272e1ddf);
      break;
    case #"hash_ac7114576080f3cf":
      function_442116ac12bb8c6b(var_c56b6ee6272e1ddf);
      break;
    case #"hash_ab671284a3fc4e3d":
      str_perk = var_c56b6ee6272e1ddf.data;

      if(!isDefined(str_perk)) {
        if(!false) {
          if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
            assert(0, "<dev string:x566>" + "<dev string:x574>");
          } else {
            println("<dev string:x5a6>" + "<dev string:x574>");
          }
        }

        break;
      }

      if(zombie_perks::has_perk(str_perk)) {
        function_e71aa5e03fbf0a49(var_c56b6ee6272e1ddf, 1);
      } else {
        function_e71aa5e03fbf0a49(var_c56b6ee6272e1ddf, 0);
      }

      break;
    case #"hash_17cd1fd5f990f7dd":
      function_b57559bd5ddee2f9(var_c56b6ee6272e1ddf);
      break;
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_ab10f9c080fe4faf":
      function_5e77f92368581dee(var_c56b6ee6272e1ddf);
      break;
    case #"hash_86b11ac21f992552":
      function_7eae3596ad913376(var_c56b6ee6272e1ddf);
      break;
    case #"hash_b60679835e82a584":
      function_191de3bdbf061258(var_c56b6ee6272e1ddf);
      break;
    case #"hash_fdefe402d20f8998":
      function_8da0f53cfd0b2374(var_c56b6ee6272e1ddf);
      break;
    case #"hash_617c0facb611c9cb":
      function_c19964ee151575af(var_c56b6ee6272e1ddf);
      break;
    case #"hash_622103c8ad3b11c8":
      function_484557ce9be06e04(var_c56b6ee6272e1ddf);
      break;
    case #"hash_47611497d0263858":
      function_94a244afe823e5c4(var_c56b6ee6272e1ddf);
      break;
  }

  switch (var_c56b6ee6272e1ddf.rarity) {
    case #"hash_1393412d7401c646":
      var_87d0df148817c8b1 = #"hash_59747012fdb85ad1";
      break;
    case #"hash_883ff07272b4f9c":
      var_87d0df148817c8b1 = #"hash_2e0558dd7f383a7a";
      break;
    case #"hash_778bb52ecd08072d":
      var_87d0df148817c8b1 = #"hash_1528f00e3793c0e8";
      break;
    case #"hash_598a30e44f53045f":
      var_87d0df148817c8b1 = #"hash_e0caee9dd3834ee5";
      break;
    case #"hash_35bb3bd014c77f4b":
    case #"hash_97430f6c58e61cbc":
      var_87d0df148817c8b1 = #"hash_f63238ad7dbd2c15";
      break;
    default:
      var_87d0df148817c8b1 = #"hash_f67e057c98ad4947";
      break;
  }

  if(var_c56b6ee6272e1ddf.loot_id) {
    self setclientomnvar("ui_zm_echo_portal_splash_reward_lootid", var_c56b6ee6272e1ddf.loot_id);
    thread hud_message::showsplash(var_87d0df148817c8b1);
    return;
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_17cd1fd5f990f7dd":
      thread hud_message::showsplash(#"hash_c816265364b76a9a");
      break;
    case #"hash_fdefe402d20f8998":
      thread hud_message::showsplash(#"hash_84747f59362b0814");
      break;
    case #"hash_617c0facb611c9cb":
      thread hud_message::showsplash(#"hash_721bffaaad501d47");
      break;
    case #"hash_622103c8ad3b11c8":
      thread hud_message::showsplash(#"hash_3f1230d0a52e8c3e");
      break;
    case #"hash_c7320b84b20ec6ae":
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      thread hud_message::showsplash(#"hash_1da6dbc4da52d349");
      break;
    case #"hash_4e20f52fe10f267d":
      thread hud_message::showsplash(#"hash_6ebdc42f2dacb38b");
      break;
  }
}

function private function_bfa2e58c4ee9a0b4(n_rarity = 0, var_354f0bfb29010e0c) {
  var_98aa86cdce0ce7bc = [1, 1.5, 2, 3, 4, 5];
  var_c6eb636812a33766 = [1, 2, 4, 8, 16];
  var_103f05ff093d438d = isDefined(var_354f0bfb29010e0c) ? var_354f0bfb29010e0c + 1 : 0;
  var_103f05ff093d438d = clamp(var_103f05ff093d438d, 0, var_c6eb636812a33766.size - 1);
  n_rarity = clamp(n_rarity, 0, var_98aa86cdce0ce7bc.size - 1);
  return var_98aa86cdce0ce7bc[n_rarity] * var_c6eb636812a33766[var_103f05ff093d438d];
}

function private function_470c12b5b33a33ef() {
  var_bc04d89890b0d04d = function_e86e9a96bffedef9();
  var_3df86f0b126863ab = self getweaponslistprimaries();

  foreach(weapon in var_3df86f0b126863ab) {
    if(weapon::isfistweapon(weapon) || weapon::iskillstreakweapon(weapon) || weapon::iswonderweapon(weapon)) {
      continue;
    }

    rarity = item_weapon::function_fb81bd2fe070faa6(weapon);

    if(rarity < var_bc04d89890b0d04d) {
      return true;
    }
  }

  return false;
}

function private function_a4b8e8475fcf2d2e() {
  return true;
}

function private function_6c4071607fa7a402() {
  return function_a877932ca0ed606d().size > 0;
}

function private function_f1243ac0dfad8595(var_ea77b73fc54f0a79) {
  var_b68b19d9aed8b14e = function_f4bc24729fcdafca();

  if(var_ea77b73fc54f0a79 > var_b68b19d9aed8b14e) {
    return false;
  }

  var_3df86f0b126863ab = self getweaponslistprimaries();

  foreach(weapon in var_3df86f0b126863ab) {
    if(!pack_a_punch::can_pap(weapon)) {
      continue;
    }

    var_951c89546ec50477 = pack_a_punch::get_pap_level(weapon);

    if(var_951c89546ec50477 < var_ea77b73fc54f0a79) {
      return true;
    }
  }

  return false;
}

function private function_67888fed3455ee18() {
  return item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");
}

function private function_b0e0765ed2d41a30() {
  return isDefined(self.var_cc1262e66dbb1c79) && self hasweapon(self.var_cc1262e66dbb1c79);
}

function private function_3840701bf6752996() {
  primary = function_67888fed3455ee18();

  if(!isDefined(primary)) {
    return 0;
  }

  return ammo_mod::function_7bbc1db07694f31d(primary);
}

function private function_3a2d220008394cac(var_4c506782108851c7) {
  var_3df86f0b126863ab = self getweaponslistprimaries();

  foreach(weapon in var_3df86f0b126863ab) {
    if(ammo_mod::get_ammo_mod_name(weapon) == var_4c506782108851c7) {
      return true;
    }
  }

  return false;
}

function private function_aa7ed21954902831() {
  return true;
}

function private function_72d0bc62cd2b7569() {
  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    return 0;
  }

  return weapon::iswonderweapon(weapon);
}

function private function_44dddd0482cce54(str_perk) {
  return isDefined(str_perk) && !zombie_perks::function_b8960d650787a048(str_perk);
}

function private function_bb17445816468f93() {
  foreach(perk in ["specialty_juggernog", "specialty_quickrevive", "specialty_speedcola", "specialty_staminup", "specialty_deadshot", "specialty_death_perception", "specialty_elemental_pop", "specialty_phd_flopper", "specialty_vulture_aid", "specialty_m_mod", "specialty_d_mod", "specialty_w_mod", "specialty_y_mod"]) {
    if(function_44dddd0482cce54(perk)) {
      return true;
    }
  }

  return false;
}

function private function_b930a0aa46ef283d() {
  var_4446fb7b6b8c9fc2 = level.var_c4ffb30e278ebec8[%"hash_2a3c31ac35b565e6"];

  if(isDefined(var_4446fb7b6b8c9fc2) && utility::issharedfuncdefined(#"relics", #"hash_9264c89cf44e24ee")) {
    if(utility::callsharedfunc(#"relics", #"hash_9264c89cf44e24ee", var_4446fb7b6b8c9fc2.modifiertype)) {
      return false;
    }
  }

  return (self.platecarrierlevel ?? 1) < 3;
}

function private function_698262e196f8aad2() {
  if(!function_2651dec385c4959(1)) {
    return false;
  }

  return !(self.var_a1faa64d8c07872e ?? 0);
}

function private function_9ed9288b6e3e4834() {
  var_b1f7ccf9a7025db2 = 0;

  foreach(var_49a8cba96c1f4bac in level.var_81ce411cb6528e21) {
    var_b1f7ccf9a7025db2 += var_49a8cba96c1f4bac.weight;
  }

  if(var_b1f7ccf9a7025db2 <= 0) {
    return;
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  foreach(var_49a8cba96c1f4bac in level.var_81ce411cb6528e21) {
    n_roll -= var_49a8cba96c1f4bac.weight;

    if(n_roll < 0) {
      return var_49a8cba96c1f4bac;
    }
  }

  return level.var_81ce411cb6528e21[level.var_81ce411cb6528e21.size - 1];
}

function private function_7892867ba10e3a9(var_a78385fd14df6d61) {
  var_98aa86cdce0ce7bc = [1, 1.5, 2, 3, 4, 5];
  var_c6eb636812a33766 = [1, 2, 4, 8, 16];
  var_bc04d89890b0d04d = function_e86e9a96bffedef9();
  var_b68b19d9aed8b14e = function_f4bc24729fcdafca();
  var_270f6b404f62f197 = [-1, 0, 1, 2];

  if(var_b68b19d9aed8b14e >= 4) {
    var_270f6b404f62f197[var_270f6b404f62f197.size] = 3;
  }

  var_e575401f51a9af53 = [];

  foreach(var_c1aa3a77526d77c5 in var_270f6b404f62f197) {
    var_103f05ff093d438d = var_c1aa3a77526d77c5 >= 0 ? var_c1aa3a77526d77c5 + 1 : 0;

    for(n_rarity = 0; n_rarity <= var_bc04d89890b0d04d; n_rarity++) {
      var_c8c607c014acbbeb = var_98aa86cdce0ce7bc[n_rarity] * var_c6eb636812a33766[var_103f05ff093d438d];
      var_2f3a78b4d90aa879 = var_c1aa3a77526d77c5 >= 0 ? var_c1aa3a77526d77c5 : undefined;
      var_5be33a172f0b3d3c = {
        #var_5061852a2493cce8: var_c8c607c014acbbeb, #var_28b2111b72fc4c8a: var_2f3a78b4d90aa879, #rarity: n_rarity
      };
      var_e575401f51a9af53[var_e575401f51a9af53.size] = var_5be33a172f0b3d3c;
    }
  }

  var_2db52f21cc11f355 = 1;

  if(var_a78385fd14df6d61 == "me") {
    weapon = self.var_cc1262e66dbb1c79;
  } else {
    weapon = item_weapon::function_e7484276ad85f220(#"hash_95573b006ee1ee86");

    if(isDefined(self.var_601e02a7a3cf108f) && isDefined(self.var_601e02a7a3cf108f.var_1dada9372a229a6b) && !isDefined(weapon) && self.var_e39ecdb6e8092826 == 1) {
      foreach(var_9527ca5a2006f9d1 in self.var_601e02a7a3cf108f.var_1dada9372a229a6b) {
        if(!var_9527ca5a2006f9d1.ismeleeoverrideweapon && !weapon::iswonderweapon(var_9527ca5a2006f9d1.weaponobj)) {
          weapon = var_9527ca5a2006f9d1.weaponobj;
          break;
        }
      }
    }
  }

  if(isDefined(weapon) && (self hasweapon(weapon) || self.var_e39ecdb6e8092826 == 1)) {
    if(self.var_e39ecdb6e8092826 == 1 && isDefined(self.var_863bc696d31749ec)) {
      var_6d5d0b86fd27bb58 = 0;

      foreach(var_e7523a254b7f2b20 in self.var_863bc696d31749ec) {
        if(var_e7523a254b7f2b20.baseweapon == weapon.basename) {
          var_6d5d0b86fd27bb58 = var_e7523a254b7f2b20.weapondata.rarity ?? 0;
          break;
        }
      }
    } else {
      var_6d5d0b86fd27bb58 = item_weapon::function_fb81bd2fe070faa6(weapon);
    }

    var_f4aae40a4d487488 = pack_a_punch::get_pap_level(weapon);
    var_2fc9c515847ba4d7 = var_f4aae40a4d487488 > 0 ? var_f4aae40a4d487488 - 1 : undefined;
    var_2db52f21cc11f355 = function_bfa2e58c4ee9a0b4(var_6d5d0b86fd27bb58, var_2fc9c515847ba4d7);
  }

  var_23676db26464c6b5 = [];

  foreach(var_5be33a172f0b3d3c in var_e575401f51a9af53) {
    if(var_5be33a172f0b3d3c.var_5061852a2493cce8 < var_2db52f21cc11f355) {
      continue;
    }

    if(var_5be33a172f0b3d3c.var_5061852a2493cce8 == var_2db52f21cc11f355) {
      if(!isDefined(var_23676db26464c6b5[0])) {
        var_23676db26464c6b5[0] = [];
      }

      var_23676db26464c6b5[0][var_23676db26464c6b5[0].size] = var_5be33a172f0b3d3c;
      continue;
    }

    var_22fbb6f62b14a435 = 0;
    var_ad1e4605c71bf624 = var_2db52f21cc11f355;

    foreach(var_678dae76d95010b0 in var_e575401f51a9af53) {
      if(var_678dae76d95010b0.var_5061852a2493cce8 > var_ad1e4605c71bf624 && var_678dae76d95010b0.var_5061852a2493cce8 <= var_5be33a172f0b3d3c.var_5061852a2493cce8) {
        var_22fbb6f62b14a435++;
        var_ad1e4605c71bf624 = var_678dae76d95010b0.var_5061852a2493cce8;
      }
    }

    if(!isDefined(var_23676db26464c6b5[var_22fbb6f62b14a435])) {
      var_23676db26464c6b5[var_22fbb6f62b14a435] = [];
    }

    var_23676db26464c6b5[var_22fbb6f62b14a435][var_23676db26464c6b5[var_22fbb6f62b14a435].size] = var_5be33a172f0b3d3c;
  }

  var_5ffed69610bd3e20 = level.var_b1f66e209d5b5c60;
  var_b1f7ccf9a7025db2 = 0;
  var_f64c57272d29705a = [];
  var_6d9eacdfdb9f38ca = [];

  foreach(var_b6081b1b6ba5e8b5, var_f6c19145a1a79305 in var_23676db26464c6b5) {
    var_d4a0bbf011e4ca66 = var_b6081b1b6ba5e8b5;

    if(var_d4a0bbf011e4ca66 >= var_5ffed69610bd3e20.size) {
      continue;
    }

    var_a58b9f66285b1c55 = var_5ffed69610bd3e20[var_d4a0bbf011e4ca66];
    var_f64c57272d29705a[var_f64c57272d29705a.size] = var_b6081b1b6ba5e8b5;
    var_6d9eacdfdb9f38ca[var_6d9eacdfdb9f38ca.size] = var_a58b9f66285b1c55;
    var_b1f7ccf9a7025db2 += var_a58b9f66285b1c55;
  }

  if(!var_f64c57272d29705a.size || var_b1f7ccf9a7025db2 <= 0) {
    var_2509aa9a2fc9dec3 = var_e575401f51a9af53[var_e575401f51a9af53.size - 1];
    return {
      #var_28b2111b72fc4c8a: var_2509aa9a2fc9dec3.var_28b2111b72fc4c8a, #rarity: var_2509aa9a2fc9dec3.rarity
    };
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);
  var_2ae0213e0ac01e8 = var_f64c57272d29705a[var_f64c57272d29705a.size - 1];

  for(i = 0; i < var_f64c57272d29705a.size; i++) {
    n_roll -= var_6d9eacdfdb9f38ca[i];

    if(n_roll < 0) {
      var_2ae0213e0ac01e8 = var_f64c57272d29705a[i];
      break;
    }
  }

  var_f6c19145a1a79305 = var_23676db26464c6b5[var_2ae0213e0ac01e8];
  var_e73d24757f27e192 = var_f6c19145a1a79305[0];

  foreach(var_5370b0ed5362e525 in var_f6c19145a1a79305) {
    if(!isDefined(var_5370b0ed5362e525.var_28b2111b72fc4c8a)) {
      var_e73d24757f27e192 = var_5370b0ed5362e525;
      break;
    }

    if(!isDefined(var_e73d24757f27e192.var_28b2111b72fc4c8a)) {
      continue;
    }

    if(var_5370b0ed5362e525.var_28b2111b72fc4c8a < var_e73d24757f27e192.var_28b2111b72fc4c8a) {
      var_e73d24757f27e192 = var_5370b0ed5362e525;
    }
  }

  return {
    #var_28b2111b72fc4c8a: var_e73d24757f27e192.var_28b2111b72fc4c8a, #rarity: var_e73d24757f27e192.rarity
  };
}

function private function_4f1934a9fb7b72b3(var_31c77814d3f874c3 = []) {
  var_ee2b6c8c0fff3ad = [];
  var_b1f7ccf9a7025db2 = 0;

  for(i = 0; i < level.var_e1277df6c7b0d16e.size; i++) {
    var_49a8cba96c1f4bac = level.var_e1277df6c7b0d16e[i];

    if(!function_44dddd0482cce54(var_49a8cba96c1f4bac.perk)) {
      continue;
    }

    if(function_e60f07f125bb1a2c({
        #data: var_49a8cba96c1f4bac.perk, #type: "perk"}, var_31c77814d3f874c3)) {
      continue;
    }

    var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
    var_b1f7ccf9a7025db2 += var_49a8cba96c1f4bac.weight;
  }

  if(!var_ee2b6c8c0fff3ad.size || var_b1f7ccf9a7025db2 <= 0) {
    return;
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  foreach(n_index in var_ee2b6c8c0fff3ad) {
    n_roll -= level.var_e1277df6c7b0d16e[n_index].weight;

    if(n_roll < 0) {
      return level.var_e1277df6c7b0d16e[n_index].perk;
    }
  }

  return level.var_e1277df6c7b0d16e[var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size - 1]].perk;
}

function private function_e3b82f2ce2813ff6(var_e2560635af8a29db = 0) {
  primary = function_67888fed3455ee18();
  var_f01a1ccf161a3b48 = isDefined(primary) ? ammo_mod::get_ammo_mod_name(primary) : undefined;
  var_ee2b6c8c0fff3ad = [];
  var_b1f7ccf9a7025db2 = 0;

  for(i = 0; i < level.var_5e4906d509cd618f.size; i++) {
    if(var_e2560635af8a29db && function_3a2d220008394cac(level.var_5e4906d509cd618f[i].ammo_mod)) {
      continue;
    }

    if(!var_e2560635af8a29db && var_f01a1ccf161a3b48 && level.var_5e4906d509cd618f[i].ammo_mod == var_f01a1ccf161a3b48) {
      continue;
    }

    var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
    var_b1f7ccf9a7025db2 += level.var_5e4906d509cd618f[i].weight;
  }

  if(!var_e2560635af8a29db && !var_ee2b6c8c0fff3ad.size) {
    var_b1f7ccf9a7025db2 = 0;

    for(i = 0; i < level.var_5e4906d509cd618f.size; i++) {
      var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
      var_b1f7ccf9a7025db2 += level.var_5e4906d509cd618f[i].weight;
    }
  }

  if(!var_ee2b6c8c0fff3ad.size || var_b1f7ccf9a7025db2 <= 0) {
    return;
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  foreach(n_index in var_ee2b6c8c0fff3ad) {
    n_roll -= level.var_5e4906d509cd618f[n_index].weight;

    if(n_roll < 0) {
      return level.var_5e4906d509cd618f[n_index].ammo_mod;
    }
  }

  return level.var_5e4906d509cd618f[var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size - 1]].ammo_mod;
}

function private function_8434d0987195c0e() {
  var_ee2b6c8c0fff3ad = [];
  var_b1f7ccf9a7025db2 = 0;

  for(i = 0; i < level.var_108676f50d3d5999.size; i++) {
    var_49a8cba96c1f4bac = level.var_108676f50d3d5999[i];

    if(supers_mp::getcurrentsuperref() == var_49a8cba96c1f4bac.field_upgrade) {
      continue;
    }

    var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
    var_b1f7ccf9a7025db2 += var_49a8cba96c1f4bac.weight;
  }

  if(!var_ee2b6c8c0fff3ad.size || var_b1f7ccf9a7025db2 <= 0) {
    var_b1f7ccf9a7025db2 = 0;

    for(i = 0; i < level.var_108676f50d3d5999.size; i++) {
      var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size] = i;
      var_b1f7ccf9a7025db2 += level.var_108676f50d3d5999[i].weight;
    }
  }

  n_roll = randomint(var_b1f7ccf9a7025db2);

  foreach(n_index in var_ee2b6c8c0fff3ad) {
    n_roll -= level.var_108676f50d3d5999[n_index].weight;

    if(n_roll < 0) {
      return level.var_108676f50d3d5999[n_index].field_upgrade;
    }
  }

  return level.var_108676f50d3d5999[var_ee2b6c8c0fff3ad[var_ee2b6c8c0fff3ad.size - 1]].field_upgrade;
}

function private function_a877932ca0ed606d(var_31c77814d3f874c3 = []) {
  var_2fbb4138cf0f855f = [];

  foreach(str_perk, var_830326dd5a861cee in level.var_98451248a70b7bb3) {
    if(zombie_perks::has_perk(str_perk) || zombie_perks::function_b8960d650787a048(str_perk)) {
      var_2fbb4138cf0f855f = arraycombine(var_2fbb4138cf0f855f, var_830326dd5a861cee);
    }
  }

  foreach(var_4c506782108851c7, var_830326dd5a861cee in level.var_6c3426d7b2e5e264) {
    if(function_3a2d220008394cac(var_4c506782108851c7)) {
      var_2fbb4138cf0f855f = arraycombine(var_2fbb4138cf0f855f, var_830326dd5a861cee);
    }
  }

  var_4d1919d5a6c8a229 = supers_mp::getcurrentsuperref();

  if(isDefined(var_4d1919d5a6c8a229) && isDefined(level.var_151effd1b9580cae[var_4d1919d5a6c8a229])) {
    var_2fbb4138cf0f855f = arraycombine(var_2fbb4138cf0f855f, level.var_151effd1b9580cae[var_4d1919d5a6c8a229]);
  }

  var_e8cf774436ac245e = function_b0e0765ed2d41a30();
  var_f0697635a778e6f = [];

  foreach(var_e085a86afc5b708b in var_2fbb4138cf0f855f) {
    if(zombie_augments::function_8c90512a9957da00(var_e085a86afc5b708b)) {
      continue;
    } else if(var_e085a86afc5b708b == #"m_mod_panic_knife" && !var_e8cf774436ac245e) {
      continue;
    } else if(function_e60f07f125bb1a2c({
        #data: var_e085a86afc5b708b, #type: "augment"}, var_31c77814d3f874c3)) {
      continue;
    }

    var_f0697635a778e6f[var_f0697635a778e6f.size] = var_e085a86afc5b708b;
  }

  return var_f0697635a778e6f;
}

function private function_2284026ad380271c() {
  return 5000;
}

function private function_a305c74e1e4a27a1(var_c56b6ee6272e1ddf) {
  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x5c7>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x5c7>");
    }

    return;
  }

  if(weapon::isfistweapon(weapon) || weapon::iskillstreakweapon(weapon) || weapon::iswonderweapon(weapon)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x5f8>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x5f8>");
    }

    return;
  }

  rarity = item_weapon::function_fb81bd2fe070faa6(weapon);
  var_bc04d89890b0d04d = function_e86e9a96bffedef9();

  if(isDefined(var_c56b6ee6272e1ddf.var_24989ad7e047fe2b)) {
    var_7c0d29caa7b948c6 = int(clamp(var_c56b6ee6272e1ddf.var_24989ad7e047fe2b, rarity + 1, var_bc04d89890b0d04d));
  } else {
    var_7c0d29caa7b948c6 = int(clamp(rarity + 1, 1, var_bc04d89890b0d04d));
  }

  item_weapon::function_40e1cbd0e1f47d1a(weapon, var_7c0d29caa7b948c6);

  iprintlnbold("<dev string:x633>" + var_7c0d29caa7b948c6);
}

function private function_f08342e3447015ed(var_c56b6ee6272e1ddf) {
  var_ea77b73fc54f0a79 = var_c56b6ee6272e1ddf.data;
  var_b68b19d9aed8b14e = function_f4bc24729fcdafca();
  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x647>" + var_ea77b73fc54f0a79);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x647>" + var_ea77b73fc54f0a79);
    }

    return;
  }

  if(!pack_a_punch::can_pap(weapon)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x67d>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x67d>");
    }

    return;
  }

  var_d4c351a28cb71463 = pack_a_punch::get_pap_level(weapon);

  if(var_d4c351a28cb71463 >= var_ea77b73fc54f0a79) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x6b0>" + var_d4c351a28cb71463 + "<dev string:x6da>" + var_ea77b73fc54f0a79);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x6b0>" + var_d4c351a28cb71463 + "<dev string:x6da>" + var_ea77b73fc54f0a79);
    }

    return;
  }

  if(var_ea77b73fc54f0a79 > var_b68b19d9aed8b14e) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x6ed>" + var_ea77b73fc54f0a79 + "<dev string:x704>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x6ed>" + var_ea77b73fc54f0a79 + "<dev string:x704>");
    }

    return;
  }

  pack_a_punch::pap_weapon(weapon, var_d4c351a28cb71463, undefined, undefined, undefined, undefined, undefined, var_ea77b73fc54f0a79);
}

function private function_641f99823dda0040(var_c56b6ee6272e1ddf) {
  var_4c506782108851c7 = var_c56b6ee6272e1ddf.data;
  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x726>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x726>");
    }

    return;
  }

  if(!ammo_mod::function_7bbc1db07694f31d(weapon)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x751>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x751>");
    }

    return;
  }

  ammo_mod::add_ammo_mod_to_weapon(weapon, var_4c506782108851c7);
  var_c56b6ee6272e1ddf.loot_id = loot::getlootidfromref(level.var_3355343961c11683[var_4c506782108851c7]);

  iprintlnbold("<dev string:x780>" + var_4c506782108851c7);
}

function private function_442116ac12bb8c6b(var_c56b6ee6272e1ddf) {
  var_2e08e94c9cb1747c = var_c56b6ee6272e1ddf.data;
  weapon = weapon_utility::function_d2c8356dc369d9ce(var_2e08e94c9cb1747c);

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x791>" + var_2e08e94c9cb1747c);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x791>" + var_2e08e94c9cb1747c);
    }

    return;
  }

  var_5bb482f8fce9e283 = 0;
  var_77f211b45c8727a1 = self getweaponslistprimaries();

  foreach(held_weapon in var_77f211b45c8727a1) {
    if(weapon::iswonderweapon(held_weapon)) {
      var_5bb482f8fce9e283 = max(var_5bb482f8fce9e283, pack_a_punch::get_pap_level(held_weapon));
      self takeweapon(held_weapon);
    }
  }

  fakeitem = spawnStruct();
  fakeitem.weaponobj = weapon;
  clipammo = weaponclipsize(weapon);
  fakeitem.count = common_item::function_598dd39282efb544(clipammo);
  item_bundle = common_item::function_b202b16941992cca(challenges::getweaponlootid(weapon, weapon.basename));
  var_839d6ed0cef544c2 = common_item::function_3f39e7be347cf7e1(item_bundle, fakeitem);
  weapon = var_839d6ed0cef544c2[1];

  if(var_5bb482f8fce9e283 > 0) {
    weapon = pack_a_punch::pap_weapon(weapon, 0, undefined, undefined, undefined, undefined, undefined, var_5bb482f8fce9e283);
  }

  self givemaxammo(weapon);
  thread function_be3ccd58e8322f2b();
  var_c56b6ee6272e1ddf.loot_id = challenges::getweaponlootid(weapon, weapon.basename);

  iprintlnbold("<dev string:x7c0>" + var_2e08e94c9cb1747c);
}

function private function_e71aa5e03fbf0a49(var_c56b6ee6272e1ddf, var_96bf6a2826dd7dd5) {
  str_perk = var_c56b6ee6272e1ddf.data;

  if(!isDefined(str_perk)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x7d8>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x7d8>");
    }

    return;
  }

  if(zombie_perks::has_perk(str_perk) && !var_96bf6a2826dd7dd5 || zombie_perks::function_b8960d650787a048(str_perk) && var_96bf6a2826dd7dd5) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x7fb>" + str_perk + (var_96bf6a2826dd7dd5 ? "<dev string:x820>" : "<dev string:x82d>"));
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x7fb>" + str_perk + (var_96bf6a2826dd7dd5 ? "<dev string:x820>" : "<dev string:x82d>"));
    }

    return;
  }

  if(var_96bf6a2826dd7dd5) {
    gesture = level._custom_perks[str_perk].perk_bottle_weapon ?? "cer_zm_vm_ges_001";
    thread zombie_perks::function_13cc8b1c31dda8c4(gesture);
    zombie_perks::function_3c5c75cec72d90aa(str_perk);
  } else {
    zombie_perks::grab_and_use_perk(str_perk, 1, undefined, var_96bf6a2826dd7dd5);
  }

  var_c56b6ee6272e1ddf.loot_id = loot::getlootidfromref(str_perk);

  iprintlnbold("<dev string:x82e>" + str_perk + (var_96bf6a2826dd7dd5 ? "<dev string:x820>" : "<dev string:x82d>"));
}

function private function_b57559bd5ddee2f9(var_c56b6ee6272e1ddf) {
  var_679667f78224332d = var_c56b6ee6272e1ddf.data;
  currency::add_currency_amount(#"essence", var_679667f78224332d);

  iprintlnbold("<dev string:x83d>" + var_679667f78224332d);
}

function private function_191de3bdbf061258(var_c56b6ee6272e1ddf) {
  var_23fb24fda171daeb = var_c56b6ee6272e1ddf.data;

  if(!isDefined(var_23fb24fda171daeb)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x84f>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x84f>");
    }

    return;
  }

  perkpackage::perkpackage_giveimmediate(var_23fb24fda171daeb, undefined, undefined, undefined, 0);
  perkpackage::perkpackage_reset();
  self.var_553655096f6ba26 = 1;
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

  if(isDefined(var_c0c4324d255baab3)) {
    supers_mp::givesuperpoints(supers_mp::getsuperpointsneeded(), undefined, 1);
    var_c56b6ee6272e1ddf.loot_id = challenges::getweaponlootid(var_c0c4324d255baab3.weaponobj, var_c0c4324d255baab3.weaponobj.basename);
  }

  iprintlnbold("<dev string:x87f>" + var_23fb24fda171daeb);
}

function private function_94a244afe823e5c4(var_c56b6ee6272e1ddf) {
  var_e085a86afc5b708b = var_c56b6ee6272e1ddf.data;

  if(!isDefined(var_e085a86afc5b708b)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x897>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x897>");
    }

    return;
  }

  var_2fbb4138cf0f855f = function_a877932ca0ed606d();

  if(!var_2fbb4138cf0f855f.size) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x8bb>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x8bb>");
    }

    return;
  }

  if(!arraycontains(var_2fbb4138cf0f855f, var_e085a86afc5b708b)) {
    var_e085a86afc5b708b = var_2fbb4138cf0f855f[randomint(var_2fbb4138cf0f855f.size)];
  }

  zombie_augments::function_a049aaca693a5205(var_e085a86afc5b708b);
  function_2f25da4ec76a951a(var_e085a86afc5b708b);
  loot_id = function_ab83a25610815a07(var_e085a86afc5b708b);
  var_c56b6ee6272e1ddf.loot_id = loot_id ?? 0;

  iprintlnbold("<dev string:x90c>" + var_e085a86afc5b708b);
}

function function_1a2d26e16b6aebcf(str_type) {
  if(!function_56c22f196c66c161(str_type)) {
    return;
  }

  var_1344b6c6ccd6e526 = {
    #var_48b7be3f6289b25f: 999, #var_f023b791f94a8a51: 1, #type: str_type
  };
  return function_28e6b54a7fe6513f(var_1344b6c6ccd6e526);
}

function function_eae81e972be31ab5(var_8b05c0691aa5983a, var_31c77814d3f874c3 = []) {
  var_9824f4f7d5730ff0 = [];

  foreach(var_525d68f6005d678b in level.var_e8b652abd3805da2) {
    foreach(str_type in var_525d68f6005d678b) {
      if(str_type == "loadout_refill" || str_type == "weapon" || str_type == "essence") {
        continue;
      }

      if(!arraycontains(var_9824f4f7d5730ff0, str_type)) {
        var_9824f4f7d5730ff0[var_9824f4f7d5730ff0.size] = str_type;
      }
    }
  }

  var_838c31c163be5a72 = [];
  var_bab2f0324c3fa22b = [];

  while(true) {
    var_3309d0eaa7261604 = arraycombine(var_8b05c0691aa5983a ?? [], var_838c31c163be5a72);
    var_1ac62513a1e7fe07 = arraycombine(var_31c77814d3f874c3 ?? [], var_bab2f0324c3fa22b);
    var_a05268f65a66e130 = function_831ae0f272db49b7(var_3309d0eaa7261604, var_9824f4f7d5730ff0, 1);

    if(!isDefined(var_a05268f65a66e130)) {
      return;
    }

    var_1344b6c6ccd6e526 = level.var_f6902967d180948a[var_a05268f65a66e130];
    var_c56b6ee6272e1ddf = function_28e6b54a7fe6513f(var_1344b6c6ccd6e526, 1, var_1ac62513a1e7fe07);

    if(isDefined(var_c56b6ee6272e1ddf) && !function_e60f07f125bb1a2c(var_c56b6ee6272e1ddf, var_1ac62513a1e7fe07) && function_1efb7e2d21257d7f(var_c56b6ee6272e1ddf)) {
      var_c56b6ee6272e1ddf.var_cb7c3168b258f2b = var_a05268f65a66e130;
      return var_c56b6ee6272e1ddf;
    }

    if(isDefined(var_c56b6ee6272e1ddf) && function_11abdf7a1ef79552(var_c56b6ee6272e1ddf.type) && isDefined(var_c56b6ee6272e1ddf.data)) {
      var_bab2f0324c3fa22b[var_bab2f0324c3fa22b.size] = {
        #data: var_c56b6ee6272e1ddf.data, #type: var_c56b6ee6272e1ddf.type
      };
      continue;
    }

    var_838c31c163be5a72[var_838c31c163be5a72.size] = var_a05268f65a66e130;
  }
}

function private function_e60f07f125bb1a2c(var_c56b6ee6272e1ddf, var_31c77814d3f874c3) {
  foreach(var_702f1727c2bd4ea0 in var_31c77814d3f874c3 ?? []) {
    if(var_702f1727c2bd4ea0.type == var_c56b6ee6272e1ddf.type && var_702f1727c2bd4ea0.data == var_c56b6ee6272e1ddf.data) {
      return true;
    }
  }

  return false;
}

function private function_11abdf7a1ef79552(str_type) {
  return str_type == "perk" || str_type == "augment";
}

function function_1efb7e2d21257d7f(var_c56b6ee6272e1ddf) {
  if(!isDefined(var_c56b6ee6272e1ddf) || !function_56c22f196c66c161(var_c56b6ee6272e1ddf.type)) {
    return 0;
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_be4e031e7acb7b74":
      weapon = self getcurrentweapon();
      return (isDefined(var_c56b6ee6272e1ddf.data) && isDefined(weapon) && weapon != level.weaponnone && ammo_mod::function_7bbc1db07694f31d(weapon) && !function_3a2d220008394cac(var_c56b6ee6272e1ddf.data));
    case #"hash_ac7114576080f3cf":
      return isDefined(var_c56b6ee6272e1ddf.data);
    case #"hash_c7320b84b20ec6ae":
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      return function_d072bbe5cb36b391(var_c56b6ee6272e1ddf);
    case #"hash_ab671284a3fc4e3d":
      return function_44dddd0482cce54(var_c56b6ee6272e1ddf.data);
    case #"hash_b60679835e82a584":
      return isDefined(var_c56b6ee6272e1ddf.data);
    case #"hash_47611497d0263858":
      var_9e9cac9f003de860 = function_a877932ca0ed606d();
      return (isDefined(var_c56b6ee6272e1ddf.data) && arraycontains(var_9e9cac9f003de860, var_c56b6ee6272e1ddf.data));
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      return isDefined(var_c56b6ee6272e1ddf.data);
    default:
      return 1;
  }
}

function function_dd46dff1f32f74d2() {
  weapon = self getcurrentweapon();

  if(!isDefined(weapon) || weapon == level.weaponnone || !pack_a_punch::can_pap(weapon)) {
    return;
  }

  var_b68b19d9aed8b14e = function_f4bc24729fcdafca();
  var_ea77b73fc54f0a79 = int(clamp(pack_a_punch::get_pap_level(weapon) + 1, 1, var_b68b19d9aed8b14e));

  if(!function_f1243ac0dfad8595(var_ea77b73fc54f0a79)) {
    return;
  }

  return {
    #data: var_ea77b73fc54f0a79, #type: "pap" + var_ea77b73fc54f0a79
  };
}

function function_ede012a042a1e475(var_c56b6ee6272e1ddf) {
  function_99c679ed8d8117ea(var_c56b6ee6272e1ddf);
  function_86c3af0191640716(var_c56b6ee6272e1ddf);
}

function function_88e35cca694c6fcd(var_f37a807a7234afea = 0) {
  var_e9eea6904ed4db95 = [];

  foreach(str_perk in ["specialty_juggernog", "specialty_quickrevive", "specialty_speedcola", "specialty_staminup", "specialty_deadshot", "specialty_death_perception", "specialty_elemental_pop", "specialty_phd_flopper", "specialty_vulture_aid", "specialty_m_mod", "specialty_d_mod", "specialty_w_mod", "specialty_y_mod"]) {
    if(!zombie_perks::function_b8960d650787a048(str_perk)) {
      var_e9eea6904ed4db95[var_e9eea6904ed4db95.size] = str_perk;
    }
  }

  if(var_f37a807a7234afea) {
    return (var_e9eea6904ed4db95.size > 0);
  }

  if(!var_e9eea6904ed4db95.size) {
    return false;
  }

  var_c56b6ee6272e1ddf = {
    #data: utility::array_random(var_e9eea6904ed4db95), #type: "perk"};
  function_e71aa5e03fbf0a49(var_c56b6ee6272e1ddf, 1);
  return true;
}

function function_2aff2760352e7afe(n_count, var_f37a807a7234afea = 0) {
  if(var_f37a807a7234afea) {
    return (function_a877932ca0ed606d().size >= n_count);
  }

  for(i = 0; i < n_count; i++) {
    if(!function_6c4071607fa7a402()) {
      break;
    }

    var_c56b6ee6272e1ddf = function_28e6b54a7fe6513f({
      #var_48b7be3f6289b25f: 999, #var_f023b791f94a8a51: 1, #type: "augment"});
    function_94a244afe823e5c4(var_c56b6ee6272e1ddf);
  }
}

function private function_9bc1a1ca30592294() {
  if(isDefined(level.var_81a2e10a67d09162.var_b5454e3ef8cf41d3)) {
    [[level.var_81a2e10a67d09162.var_b5454e3ef8cf41d3]]();
  }
}

function private function_913dfa5d96a49920(var_e988b54247727114) {
  if(isDefined(level.var_81a2e10a67d09162.var_375848ddb8abe1df)) {
    [[level.var_81a2e10a67d09162.var_375848ddb8abe1df]](var_e988b54247727114);
  }
}

function private function_50a1f2c9e3033a00(n_index) {
  if(isDefined(level.var_81a2e10a67d09162.var_c6fba96d642a7b92)) {
    return [[level.var_81a2e10a67d09162.var_c6fba96d642a7b92]](n_index);
  }

  return 0;
}

function private function_ec07079d2ddad4f2() {
  if(isDefined(level.var_81a2e10a67d09162.var_c79c923e01fbe78c)) {
    return [[level.var_81a2e10a67d09162.var_c79c923e01fbe78c]]();
  }

  return 0;
}

function private function_f83947c2133aee9b(player) {
  if(isDefined(level.var_81a2e10a67d09162.var_f481b13005658611)) {
    return [[level.var_81a2e10a67d09162.var_f481b13005658611]](player);
  }
}

function private function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf) {
  if(!isDefined(var_c56b6ee6272e1ddf) || !isDefined(level.var_81a2e10a67d09162.var_cbb56a90912d8a25)) {
    return 0;
  }

  return [[level.var_81a2e10a67d09162.var_cbb56a90912d8a25]](var_c56b6ee6272e1ddf);
}

function private function_6373aa10b19ac19c(e_scriptable, var_c56b6ee6272e1ddf) {
  if(isDefined(level.var_81a2e10a67d09162.var_9ed3cff4a938b546)) {
    [[level.var_81a2e10a67d09162.var_9ed3cff4a938b546]](e_scriptable, var_c56b6ee6272e1ddf);
  }
}

function private function_367fe1cb552a24f4() {
  if(isDefined(level.var_81a2e10a67d09162.var_2958cad803fc995d)) {
    return [[level.var_81a2e10a67d09162.var_2958cad803fc995d]]();
  }
}

function private function_dc19656d2fcd8e29(var_c56b6ee6272e1ddf) {
  if(isDefined(level.var_81a2e10a67d09162.var_f3a5e6cbc419005e)) {
    return [[level.var_81a2e10a67d09162.var_f3a5e6cbc419005e]](var_c56b6ee6272e1ddf);
  }
}

function private function_35d43d80df260198(var_c56b6ee6272e1ddf) {
  if(isDefined(level.var_81a2e10a67d09162.var_da4ecee46f6f7f5b)) {
    return [[level.var_81a2e10a67d09162.var_da4ecee46f6f7f5b]](var_c56b6ee6272e1ddf);
  }

  return "Event Reward";
}

function private function_a90c5330e4b4abdc() {
  if(isDefined(level.var_81a2e10a67d09162.var_b3429a1e7d0a5765)) {
    return [[level.var_81a2e10a67d09162.var_b3429a1e7d0a5765]](self);
  }
}

function private function_7361be97a6acf949(player, var_c56b6ee6272e1ddf) {
  if(isDefined(level.var_81a2e10a67d09162.var_1ada6fc7442ee783)) {
    [[level.var_81a2e10a67d09162.var_1ada6fc7442ee783]](player, var_c56b6ee6272e1ddf);
  }
}

function private function_2f25da4ec76a951a(var_e085a86afc5b708b) {
  self endon(#"death_or_disconnect");
  str_perk = undefined;

  foreach(var_44cebb1964a3605b, var_830326dd5a861cee in level.var_98451248a70b7bb3) {
    if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b)) {
      str_perk = var_44cebb1964a3605b;
      break;
    }
  }

  if(!str_perk) {
    return;
  }

  if(!zombie_perks::has_perk(str_perk)) {
    return;
  }

  var_554891e1d9670449 = undefined;

  for(i = 0; i < self.perks_active.size; i++) {
    if(self.perks_active[i] == str_perk) {
      var_554891e1d9670449 = i;
      break;
    }
  }

  if(!isDefined(var_554891e1d9670449)) {
    return;
  }

  var_984ebb42c4a9a697 = isDefined(self.var_435e0d69c85c6949) && arraycontains(self.var_435e0d69c85c6949, str_perk);
  var_f5b73cb40aba92fc = isDefined(self.var_9617244d7b4c2ae0) && self.var_9617244d7b4c2ae0[str_perk];
  zombie_perks::take_perk(str_perk, 1);
  var_737a50c9a105dbd3 = isDefined(self.var_435e0d69c85c6949) && arraycontains(self.var_435e0d69c85c6949, str_perk);
  var_7b297e17d8615058 = var_984ebb42c4a9a697 && !var_737a50c9a105dbd3;
  waitframe();
  zombie_perks::give_perk(str_perk, var_f5b73cb40aba92fc, 0, var_554891e1d9670449, var_7b297e17d8615058);

  if(var_554891e1d9670449 == 0 && self.perks_active[0] != str_perk) {
    var_a402ae1eb0bf0f34 = [str_perk];

    foreach(perk in self.perks_active) {
      if(perk != str_perk) {
        var_a402ae1eb0bf0f34[var_a402ae1eb0bf0f34.size] = perk;
      }
    }

    self.perks_active = var_a402ae1eb0bf0f34;
    zombie_perks::function_c11ba4bb3d0a676b();
  }
}

function private function_8da0f53cfd0b2374(var_c56b6ee6272e1ddf) {
  weapons = self getweaponslistprimaries();

  foreach(weapon in weapons) {
    if(weapon::iskillstreakweapon(weapon)) {
      continue;
    }

    var_83e55048826dcd05 = self getweaponammoclip(weapon);
    var_b11feea92c35d08e = weaponclipsize(weapon);

    if(var_83e55048826dcd05 < var_b11feea92c35d08e) {
      self setweaponammoclip(weapon, var_b11feea92c35d08e);
    }

    self givemaxammo(weapon);

    if(weapon.hasalternate && !weapon::function_33e74163843b348e(weapon)) {
      weaponaltobj = weapon getaltweapon();
      var_e12849c04a3fb7 = utility::get_max_stock_ammo(weaponaltobj, 0);
      self setweaponammostock(weaponaltobj, var_e12849c04a3fb7);
      var_6b46b9c78a280f95 = self getweaponammoclip(weaponaltobj);
      var_2af87dee056d39be = weaponclipsize(weaponaltobj);

      if(var_6b46b9c78a280f95 < var_2af87dee056d39be) {
        self setweaponammoclip(weaponaltobj, var_2af87dee056d39be);
      }
    }
  }

  var_34c4dd9d4544b3b1 = equipment_mp::getcurrentequipment("primary");
  var_382c92ced2f61c35 = equipment_mp::getequipmentmaxammo(var_34c4dd9d4544b3b1);
  equipment_mp::setequipmentammo(var_34c4dd9d4544b3b1, var_382c92ced2f61c35);
  var_d1a0fa1d6b601ee1 = equipment_mp::getcurrentequipment("secondary");
  var_f9720a7bbc3dc8a5 = equipment_mp::getequipmentmaxammo(var_d1a0fa1d6b601ee1);
  equipment_mp::setequipmentammo(var_d1a0fa1d6b601ee1, var_f9720a7bbc3dc8a5);
  var_c0c4324d255baab3 = supers_mp::getcurrentsuper();

  if(isDefined(var_c0c4324d255baab3) && !var_c0c4324d255baab3.isinuse) {
    var_6093574d698918df = supers_mp::getsuperpointsneeded();
    var_1a4fb98d936f6e17 = supers_mp::getcurrentsuperpoints();
    var_d532e397ecea6843 = var_6093574d698918df - var_1a4fb98d936f6e17;

    if(var_d532e397ecea6843 > 0) {
      supers_mp::givesuperpoints(var_d532e397ecea6843, undefined, 1);
    }
  }

  iprintlnbold("<dev string:x91e>");
}

function private function_c19964ee151575af(var_c56b6ee6272e1ddf) {
  var_d4c351a28cb71463 = self.platecarrierlevel ?? 1;
  var_779deb3bbfb339c4 = int(clamp(var_d4c351a28cb71463 + 1, 1, 3));
  namespace_74c85f0ddf2d285f::function_fdbe2cad6d8bb7e7(var_779deb3bbfb339c4);

  iprintlnbold("<dev string:x935>" + var_d4c351a28cb71463 + "<dev string:x946>" + var_779deb3bbfb339c4);
}

function private function_484557ce9be06e04(var_c56b6ee6272e1ddf) {
  var_2d9da1254dde0626 = isDefined(level.var_d387a7914df3c24a) && level.var_d387a7914df3c24a.var_2dc492758425fa76;
  utility::callsharedfunc(#"zombie", #"set_golden_armor");
  self.platecarrierlevel = 3;
  var_3dc0c4e27d22d986 = level.var_1e9e024bcfca2274.var_c02aad60bddb8f16 ?? 501;
  self.maxarmorhealth = var_3dc0c4e27d22d986;
  armor::setarmorhealth(var_3dc0c4e27d22d986);
  self setclientomnvar("ui_armor_current_level", self.platecarrierlevel);

  if(var_2d9da1254dde0626) {
    self setclientomnvar("ui_show_armor_global", 1);
    params = spawnStruct();
    params.player = self;
    params.activate = 1;
    callback::callback("toggle_squad_armor", params);
  }

  iprintlnbold("<dev string:x94b>");
}

function private function_5e77f92368581dee(var_c56b6ee6272e1ddf, var_884ee97111a5c3c1 = 0) {
  s_data = var_c56b6ee6272e1ddf.data;
  var_9093d06b0f284ea = s_data.class;
  n_rarity = s_data.rarity;
  itemspawnlist = level.var_feed53d8447f7479[var_9093d06b0f284ea][n_rarity];

  if(!isDefined(itemspawnlist)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x972>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x972>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity);
    }

    return;
  }

  var_3588b8db589bf253 = common_item::function_e36125b8d87d8baf(itemspawnlist, 1);

  if(!var_3588b8db589bf253.size) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x9b1>" + var_9093d06b0f284ea);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x9b1>" + var_9093d06b0f284ea);
    }

    return;
  }

  item_bundle_name = var_3588b8db589bf253[0];
  item_bundle = getscriptbundle(item_bundle_name);

  if(!isDefined(item_bundle) || !isDefined(item_bundle.baseweapon)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x9e6>" + item_bundle_name);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x9e6>" + item_bundle_name);
    }

    return;
  }

  weapon = item_weapon::function_477bf1207c6672a5(item_bundle, {});

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:xa1b>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:xa1b>");
    }

    return;
  }

  var_45e2a5990e58404e = weaponmetadata::function_c68204eff69ed046(item_bundle.baseweapon);

  if(isDefined(var_45e2a5990e58404e)) {
    weapon = var_45e2a5990e58404e;
  }

  var_dc6239c3be0e0d0c = undefined;
  var_77f211b45c8727a1 = self getweaponslistprimaries();

  foreach(held_weapon in var_77f211b45c8727a1) {
    if(!weapon::iswonderweapon(held_weapon) && !weapon::iscurrenttertiaryweapon(self, held_weapon)) {
      if(!isDefined(var_dc6239c3be0e0d0c)) {
        var_4c506782108851c7 = ammo_mod::get_ammo_mod_name(held_weapon);

        if(var_4c506782108851c7) {
          var_dc6239c3be0e0d0c = var_4c506782108851c7;
        }
      }

      self takeweapon(held_weapon);
    }
  }

  self giveweapon(weapon);
  self givemaxammo(weapon);
  self switchtoweapon(weapon);
  item_weapon::function_40e1cbd0e1f47d1a(weapon, n_rarity);

  if(isDefined(s_data.var_28b2111b72fc4c8a)) {
    weapon = pack_a_punch::pap_weapon(weapon, s_data.var_28b2111b72fc4c8a);
  }

  if(isDefined(var_dc6239c3be0e0d0c) && ammo_mod::function_7bbc1db07694f31d(weapon)) {
    weapon = ammo_mod::add_ammo_mod_to_weapon(weapon, var_dc6239c3be0e0d0c);
  }

  if(!var_884ee97111a5c3c1) {
    thread function_be3ccd58e8322f2b();
  }

  var_c56b6ee6272e1ddf.loot_id = challenges::getweaponlootid(weapon, weapon.basename);

  var_fe5ee3c04516d794 = "<dev string:x82d>";

  if(isDefined(s_data.var_28b2111b72fc4c8a)) {
    var_fe5ee3c04516d794 = "<dev string:xa52>" + s_data.var_28b2111b72fc4c8a;
  }

  iprintlnbold("<dev string:xa57>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity + var_fe5ee3c04516d794);
}

function private function_7eae3596ad913376(var_c56b6ee6272e1ddf) {
  s_data = var_c56b6ee6272e1ddf.data;
  var_9093d06b0f284ea = s_data.class;
  n_rarity = s_data.rarity;
  itemspawnlist = level.var_feed53d8447f7479[var_9093d06b0f284ea][n_rarity];

  if(!isDefined(itemspawnlist)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:xa7b>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:xa7b>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity);
    }

    return;
  }

  var_3588b8db589bf253 = common_item::function_e36125b8d87d8baf(itemspawnlist, 1);

  if(!var_3588b8db589bf253.size) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:xab1>" + var_9093d06b0f284ea);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:xab1>" + var_9093d06b0f284ea);
    }

    return;
  }

  item_bundle_name = var_3588b8db589bf253[0];
  item_bundle = getscriptbundle(item_bundle_name);

  if(!isDefined(item_bundle) || !isDefined(item_bundle.baseweapon)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:xae6>" + item_bundle_name);
        return;
      }

      println("<dev string:x5a6>" + "<dev string:xae6>" + item_bundle_name);
    }

    return;
  }

  weapon = item_weapon::function_477bf1207c6672a5(item_bundle, {});

  if(!isDefined(weapon) || weapon == level.weaponnone) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:xb1b>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:xb1b>");
    }

    return;
  }

  var_45e2a5990e58404e = weaponmetadata::function_c68204eff69ed046(item_bundle.baseweapon);

  if(isDefined(var_45e2a5990e58404e)) {
    weapon = var_45e2a5990e58404e;
  }

  var_dc6239c3be0e0d0c = undefined;

  if(isDefined(self.var_cc1262e66dbb1c79) && self hasweapon(self.var_cc1262e66dbb1c79)) {
    var_4c506782108851c7 = ammo_mod::get_ammo_mod_name(self.var_cc1262e66dbb1c79);

    if(var_4c506782108851c7) {
      var_dc6239c3be0e0d0c = var_4c506782108851c7;
    }

    self takeweapon(self.var_cc1262e66dbb1c79);
    self.var_cc1262e66dbb1c79 = undefined;
  }

  self giveweapon(weapon);
  self assignweaponmeleeslot(weapon);
  self switchtoweapon(weapon);
  self.var_cc1262e66dbb1c79 = weapon;
  item_weapon::function_40e1cbd0e1f47d1a(weapon, n_rarity);

  if(isDefined(s_data.var_28b2111b72fc4c8a)) {
    weapon = pack_a_punch::pap_weapon(weapon, s_data.var_28b2111b72fc4c8a);
  }

  if(isDefined(var_dc6239c3be0e0d0c) && ammo_mod::function_7bbc1db07694f31d(weapon)) {
    weapon = ammo_mod::add_ammo_mod_to_weapon(weapon, var_dc6239c3be0e0d0c);
    weapon::function_b4c9549dee5d0fc5(weapon);
  }

  thread function_be3ccd58e8322f2b();
  var_c56b6ee6272e1ddf.loot_id = challenges::getweaponlootid(weapon, weapon.basename);

  var_fe5ee3c04516d794 = "<dev string:x82d>";

  if(isDefined(s_data.var_28b2111b72fc4c8a)) {
    var_fe5ee3c04516d794 = "<dev string:xa52>" + s_data.var_28b2111b72fc4c8a;
  }

  iprintlnbold("<dev string:xb52>" + var_9093d06b0f284ea + "<dev string:x9a8>" + n_rarity + var_fe5ee3c04516d794);
}

function private function_be3ccd58e8322f2b() {
  self endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  self forceweaponinspect();
  waitframe();

  while(self function_985124b0e1e74f2e()) {
    if(self useButtonPressed() || self attackButtonPressed() || self fragButtonPressed() || self secondaryoffhandbuttonPressed() || self meleeButtonPressed()) {
      break;
    }

    waitframe();
  }

  val::set("echo_force_inspect", "weapon_inspect", 0);
  waitframe();
  val::reset("echo_force_inspect", "weapon_inspect");
}

function private function_1743d8e97e350646() {
  level utility::flag_init("echo_challenge_active");
  level utility::flag_init("echo_challenge_complete");
}

function private function_4dd7b85873427fd() {
  level.var_d0ac5374bbc2b3a0 = [{
    #reward: "extra_portal", #var_ffc0e40243b43a21: "progress", #achievement_id: 71012, #key: "extra_portal"}, {
    #reward: "extra_portal_2", #var_ffc0e40243b43a21: "progress", #achievement_id: 71007, #key: "extra_portal_2"}, {
    #reward: "start_pistol_uncommon", #var_ffc0e40243b43a21: "progress", #achievement_id: 71018, #key: "start_pistol_uncommon"}, {
    #reward: "start_pistol_rare", #var_ffc0e40243b43a21: "progress", #achievement_id: 71020, #key: "start_pistol_rare"}, {
    #reward: "unlock_pap_crystals", #var_ffc0e40243b43a21: "progress", #achievement_id: 71011, #key: "unlock_pap_crystals"}, {
    #reward: "unlock_aether_tools", #var_ffc0e40243b43a21: "progress", #achievement_id: 71004, #key: "unlock_aether_tools"}, {
    #reward: "unlock_armor_upgrade", #var_ffc0e40243b43a21: "progress", #achievement_id: 71019, #key: "unlock_armor_upgrade"}, {
    #reward: "unlock_wonder_weapons", #var_ffc0e40243b43a21: "progress", #achievement_id: 71003, #key: "unlock_wonder_weapons"}];
}

function private function_302abc17beca67c2(params) {
  self.var_10553c552a4c4f22 = [];
  self.var_2d3554bb80c816e2 = 0;

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    if(var_5dc3a271f3cb3d31.achievement_id > 0) {
      if(!arraycontains(self.var_10553c552a4c4f22, var_5dc3a271f3cb3d31.achievement_id)) {
        self.var_10553c552a4c4f22[self.var_10553c552a4c4f22.size] = var_5dc3a271f3cb3d31.achievement_id;
      }

      playerachievements::getstate(self, var_5dc3a271f3cb3d31.achievement_id);
    }
  }
}

function private function_3b20acf2a09b6561(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(!isDefined(self.var_e0b80cc615b06c35)) {
    self.var_e0b80cc615b06c35 = [];
  }

  var_5c631378cd122aa7 = 0;

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    if(params.achievementid != var_5dc3a271f3cb3d31.achievement_id) {
      continue;
    }

    var_5c631378cd122aa7 = 1;
    var_3471316e3ec32d4a = playerachievements::function_ce48098d17912e1f(self, var_5dc3a271f3cb3d31.achievement_id, var_5dc3a271f3cb3d31.var_ffc0e40243b43a21, 0);
    self.var_e0b80cc615b06c35[var_5dc3a271f3cb3d31.key] = var_3471316e3ec32d4a > 0;

    if(var_3471316e3ec32d4a > 0) {
      iprintlnbold("<dev string:xb76>" + self.name + "<dev string:xb8a>" + var_5dc3a271f3cb3d31.key + "<dev string:x64>");
    }

    break;
  }

  if(!var_5c631378cd122aa7) {
    return;
  }

  var_6ac431935948a266 = arraycontains(self.var_10553c552a4c4f22, params.achievementid);

  if(var_6ac431935948a266) {
    self.var_10553c552a4c4f22 = arrayremove(self.var_10553c552a4c4f22, params.achievementid);
  }

  if(var_6ac431935948a266 && !self.var_10553c552a4c4f22.size) {
    self.var_2d3554bb80c816e2 = 1;
    function_ccfdc1c153aef79();
  }
}

function private function_63338426a835291() {
  self endon(#"death_or_disconnect");

  if(!self.var_2d3554bb80c816e2) {
    return;
  }

  wait 3;
  self.var_2d3554bb80c816e2 = 0;
  function_99aaa70d7f22bb69();
}

function private function_9d160b85ae107fc3(player) {
  player thread hud_message::showsplash("zm_rb_echo_perm_unlock_all", -1, player, undefined, 1);
}

function private function_5495d51c70af0e5c(player, achievement_id) {
  player thread hud_message::showsplash("zm_rb_echo_perm_unlock_single", achievement_id, player, undefined, 1);
}

function private function_99aaa70d7f22bb69(var_3a098b1687206f5a = undefined) {
  var_40e93243b9aca288 = level.var_d0ac5374bbc2b3a0.size;
  var_d066e212c677c9ae = 0;
  var_2982dbdde5536337 = [];

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    if(self.var_e0b80cc615b06c35[var_5dc3a271f3cb3d31.key] == 1) {
      var_d066e212c677c9ae++;
      var_2982dbdde5536337[var_2982dbdde5536337.size] = var_5dc3a271f3cb3d31;
    }
  }

  if(var_d066e212c677c9ae <= 0 || var_40e93243b9aca288 <= 0) {
    return;
  }

  if(var_d066e212c677c9ae == var_40e93243b9aca288) {
    function_9d160b85ae107fc3(self);
    return;
  }

  var_99b74c3a86ff5853 = var_2982dbdde5536337;

  if(isDefined(var_3a098b1687206f5a)) {
    var_99b74c3a86ff5853 = [];

    foreach(var_5dc3a271f3cb3d31 in var_2982dbdde5536337) {
      if(arraycontains(var_3a098b1687206f5a, var_5dc3a271f3cb3d31.key)) {
        var_99b74c3a86ff5853[var_99b74c3a86ff5853.size] = var_5dc3a271f3cb3d31;
      }
    }
  }

  foreach(var_5dc3a271f3cb3d31 in var_99b74c3a86ff5853) {
    function_5495d51c70af0e5c(self, var_5dc3a271f3cb3d31.achievement_id);
  }
}

function function_ca8ffa3d9e0d16c9(str_key) {
  if(function_ba307b8ec163444b()) {
    return true;
  }

  if(!isDefined(self.var_e0b80cc615b06c35)) {
    return false;
  }

  return self.var_e0b80cc615b06c35[str_key] == 1;
}

function function_ba307b8ec163444b() {
  if(isPlayer(self) && getdvarint(@ "hash_26059b36e3d000a4", 0) && self ishost()) {
    return true;
  }

  return false;
}

function function_2651dec385c4959(var_83aa75f77b75d8ad) {
  if(function_ba307b8ec163444b()) {
    return true;
  }

  var_af09892ee7a01b41 = level.var_7b4a8d359bf67f40 ?? 0;
  return var_af09892ee7a01b41 >= var_83aa75f77b75d8ad;
}

function function_e86e9a96bffedef9() {
  if(function_2651dec385c4959(2)) {
    return 5;
  }

  return 4;
}

function function_f4bc24729fcdafca() {
  if(function_2651dec385c4959(3)) {
    return 4;
  }

  return 3;
}

function private function_b3f172e87980986(var_33a8fe8c60ffc725) {
  switch (var_33a8fe8c60ffc725) {
    case 1:
      var_87d0df148817c8b1 = #"hash_311daa619f31ebda";
      break;
    case 2:
      var_87d0df148817c8b1 = #"hash_bfb53fe0bfcb8ec2";
      break;
    case 3:
      var_87d0df148817c8b1 = #"hash_f88b3d2ef10dd8b5";
      break;
    default:
      return;
  }

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player thread hud_message::showsplash(var_87d0df148817c8b1);
    }
  }
}

function private function_6e4066f97409fbef() {
  self notify(#"hash_fb58190d97406c41");
  self endon(#"hash_fb58190d97406c41");
  level endon(#"game_ended");

  while(true) {
    level waittill(#"hash_e9e3249a0ac480ad");
    level thread function_e999a847057399af();
  }
}

function private function_e999a847057399af() {
  self notify(#"hash_a510ce4f2e622b74");
  self endon(#"hash_a510ce4f2e622b74");
  level endon(#"game_ended");
  var_af09892ee7a01b41 = level.var_7b4a8d359bf67f40 ?? 0;
  var_ed98aaf1356a7ab = level.var_1bc7a9eda89a078d ?? 0;

  if(var_af09892ee7a01b41 <= var_ed98aaf1356a7ab) {
    return;
  }

  for(var_33a8fe8c60ffc725 = var_ed98aaf1356a7ab + 1; var_33a8fe8c60ffc725 <= var_af09892ee7a01b41; var_33a8fe8c60ffc725++) {
    function_b3f172e87980986(var_33a8fe8c60ffc725);

    if(var_33a8fe8c60ffc725 < var_af09892ee7a01b41) {
      wait 0.5;
    }
  }

  level.var_1bc7a9eda89a078d = var_af09892ee7a01b41;
}

function function_d4c6517cd433db41(str_key) {
  if(!isDefined(self.var_e0b80cc615b06c35)) {
    self.var_e0b80cc615b06c35 = [];
  }

  if(self.var_e0b80cc615b06c35[str_key] == 1) {
    return;
  }

  self.var_e0b80cc615b06c35[str_key] = 1;
  function_99aaa70d7f22bb69([str_key]);

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    if(var_5dc3a271f3cb3d31.key == str_key) {
      function_6068a7bd5b1b3cee(var_5dc3a271f3cb3d31.reward);
      break;
    }
  }

  iprintlnbold("<dev string:xb76>" + self.name + "<dev string:xb8a>" + str_key + "<dev string:x64>");
}

function private function_6068a7bd5b1b3cee(var_392ae69e2d6ffe6e) {
  switch (var_392ae69e2d6ffe6e) {
    case #"hash_e01b8310a704ce38":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xbae>");

      break;
    case #"hash_2fb83b766823a835":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xbdf>");

      break;
    case #"hash_4a5a390dce3cd9ba":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xc17>");

      break;
    case #"hash_dafb2d4bd3cd8928":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xc51>");

      break;
    case #"hash_8a6906b76942f927":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xc87>");

      break;
    case #"hash_f3d69017f07ea357":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xcbf>");

      break;
    case #"hash_50ba50863a6587f6":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xcf7>");

      break;
    case #"hash_c40477ad8ea68c3b":

      iprintlnbold("<dev string:xba1>" + self.name + "<dev string:xd30>");

      break;
    default:

      iprintlnbold("<dev string:xd6a>" + var_392ae69e2d6ffe6e + "<dev string:x64>");

      break;
  }
}

function private function_d18a6912cc9e3137(n_round = level.round_number) {
  if(n_round % 5 == 0) {
    return true;
  }

  return false;
}

function private function_4797c19299b2015f() {
  return function_d18a6912cc9e3137((level.round_number ?? 1) + 1);
}

function private function_d021285743f00125(n_round = level.round_number) {
  return arraycontains(level.var_ff633893b6fa75c3.var_272915a5526bc115, n_round);
}

function private function_f6dcea1f3c112eed(params) {
  namespace_1fd313b1d0d63e6b::function_d690ddb7282b79d6();
  level utility::flag_set("echo_challenge_complete");
}

function private function_4b2985c54da15df0() {
  namespace_1fd313b1d0d63e6b::function_4af0d452f670d77b();
}

function private function_4e56b1c0b59df2fb() {
  namespace_1fd313b1d0d63e6b::function_bea07082371b1620();
}

function private function_a859b8fe6bb38a40() {
  namespace_1fd313b1d0d63e6b::function_ce9bdad8e5c6360b();
}

function private function_cca1baadf44f49dc() {
  level utility::flag_set("echo_challenge_active");
  level utility::flag_clear("echo_challenge_complete");

  if(function_d021285743f00125(level.round_number + 1)) {
    iprintlnbold("<dev string:xd96>" + level.round_number + "<dev string:xdae>" + level.var_ff633893b6fa75c3.var_23d56965a546c812 + "<dev string:x52e>");
  } else {
    iprintlnbold("<dev string:xdc2>" + level.round_number + "<dev string:xddf>");
  }

  var_e7e38999eb320165 = zm_round_logic::function_c00961f92fc28240() + 1;
  var_ab89032f6318c3c = function_d021285743f00125(var_e7e38999eb320165);
  level utility::flag_set("powerup_disable_nuke");

  if(var_ab89032f6318c3c && isDefined(level.var_eab60c4a1e53dcdb[var_e7e38999eb320165])) {
    level thread[[level.var_eab60c4a1e53dcdb[var_e7e38999eb320165]]]();
  } else if(var_ab89032f6318c3c) {
    level thread namespace_1fd313b1d0d63e6b::spawn_hvt(undefined, &function_f6dcea1f3c112eed);
  } else {
    level thread namespace_1fd313b1d0d63e6b::spawn_hvt();
  }

  level utility::flag_wait("echo_challenge_complete");
  level utility::flag_clear("echo_challenge_active");
  level utility::flag_clear("powerup_disable_nuke");

  iprintlnbold("<dev string:xdc2>" + level.round_number + "<dev string:xde9>");
}

function private function_aeb4a44969920364(params) {
  if(function_d021285743f00125()) {
    return;
  }

  foreach(player in level.players) {
    if(isalive(player)) {
      player thread function_b48b27cf80b32416();
    }
  }

  zm_utility::function_d65026d5f7ec85db();
  zm_round_logic::function_895fdc21ab019efe();
}

function private function_943267039d5c721a(var_8af19d987d7b4c61) {
  level.var_7ec0fa784f8d9bef = var_8af19d987d7b4c61.size;

  foreach(player in var_8af19d987d7b4c61) {
    player thread function_541dfdb83a2c6b80();
  }

  level utility::waittill_any_timeout(5, "echo_dead_respawns_done");
}

function private function_541dfdb83a2c6b80() {
  self endon(#"disconnect");
  waitframe();
  self.var_cff5c6b8e3a3aec4 = 1;
  self.var_14955bc056bab547 = 1;
  self.var_5c81ab2cabcc273f = 0;

  if(!class::isvalidclass(self.class)) {
    self.class = "default6";
  }

  visibility_mode::visibilitymode_unpackvalue();
  thread playerlogic::spawnclient();
}

function private function_182f9140a9e02219() {
  self endon(#"death_or_disconnect");
  var_ca7cc3cf41a40aa6 = self.pers["sharedGamerProfiles"]["invertedFlashEnabled"];

  if(!isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 = newclienthudelem(self);
    self.var_893a22cc81088643.x = 0;
    self.var_893a22cc81088643.y = 0;

    if(var_ca7cc3cf41a40aa6) {
      self.var_893a22cc81088643 setshader("black", 640, 480);
    } else {
      self.var_893a22cc81088643 setshader("white", 640, 480);
    }

    self.var_893a22cc81088643.alignx = "left";
    self.var_893a22cc81088643.aligny = "top";
    self.var_893a22cc81088643.sort = 1;
    self.var_893a22cc81088643.horzalign = "fullscreen";
    self.var_893a22cc81088643.vertalign = "fullscreen";
    self.var_893a22cc81088643.foreground = 1;
    self.var_893a22cc81088643.archived = 0;
    self.var_893a22cc81088643.scramblerdisabled = 1;
  }

  self.var_893a22cc81088643.alpha = 1;
  zm_utility::function_bc948fc39bbbb4bc(1, "white_reward_flash", 0);
  wait 1;

  if(!isDefined(self.var_893a22cc81088643)) {
    return;
  }

  self.var_893a22cc81088643 fadeovertime(1);
  self.var_893a22cc81088643.alpha = 0;
  wait 0.9;
  zm_utility::function_bc948fc39bbbb4bc(0, "white_reward_flash");
  wait 0.1;

  if(isDefined(self.var_893a22cc81088643)) {
    self.var_893a22cc81088643 destroy();
    self.var_893a22cc81088643 = undefined;
  }
}

function private function_74774640cf9afce4(var_fe4693541ae50b5c) {
  var_e1d246124da6bf1d = level.var_2add2332a4635bbb.var_8eac6e744e8c5bf1;

  if(isDefined(var_e1d246124da6bf1d[var_fe4693541ae50b5c])) {
    return var_e1d246124da6bf1d[var_fe4693541ae50b5c];
  }

  return [];
}

function private function_45e3d1f9c4799e62(var_fe4693541ae50b5c) {
  if(isDefined(level.var_4286d29be577f0b4)) {
    namespace_ed38d631807ab6b0::function_b6e1bfb4a3c023ef(level.var_4286d29be577f0b4);
  }

  var_2dc9a245c65d2786 = function_74774640cf9afce4(var_fe4693541ae50b5c);
  var_36912c081a7aa83c = [];

  foreach(str_name, var_8c4fe62d01999d1e in zone_manager::function_3a8bdac72d732eda()) {
    if(!arraycontains(var_2dc9a245c65d2786, str_name)) {
      var_36912c081a7aa83c[var_36912c081a7aa83c.size] = str_name;
    }
  }

  if(var_36912c081a7aa83c.size) {
    level.var_55bc6f15db372852 = undefined;
    namespace_ed38d631807ab6b0::function_8b6ed56c2aa29c10(var_36912c081a7aa83c);
  }

  level.var_4286d29be577f0b4 = var_36912c081a7aa83c;
}

function private function_537d16a12d9565a3() {
  zombies = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in zombies) {
    if(!isalive(zombie)) {
      continue;
    }

    if(zombie.magic_bullet_shield || zombie.damageshield) {
      zombie utility::callsharedfunc(#"ai", #"hash_c649178f35fe47cf");
    }

    zombie kill();
    waitframe();
  }

  function_f6e6a6f146e199ef();
}

function private function_f6e6a6f146e199ef() {
  if(!isDefined(level.var_bdaf1d69422ab15b) || !utility::issharedfuncdefined(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6")) {
    return;
  }

  var_2e916c957246dafc = [];

  foreach(prop in level.var_bdaf1d69422ab15b) {
    if(prop.var_46b1f5d89aec84a9) {
      var_2e916c957246dafc[var_2e916c957246dafc.size] = prop;
    }
  }

  foreach(prop in var_2e916c957246dafc) {
    if(!isDefined(prop) || prop.var_3a5e1847367d6fc3) {
      continue;
    }

    prop.var_3a5e1847367d6fc3 = 1;
    level.var_7376e4ac664af8e0 = maxint(0, level.var_7376e4ac664af8e0 - 1);
    level thread utility::callsharedfunc(#"hash_8529be4fdf7d702e", #"hash_fcfe4302fe1691b6", prop, 1);
  }
}

function private function_725a65a77daacfac(params) {
  if(level.var_f55a0f728c0b515f || level.var_41e82ca9c2b4c55a) {
    return;
  }

  function_9bc1a1ca30592294();

  iprintlnbold("<dev string:xdf4>");
  function_385f92351045b5e4();

  if(function_d18a6912cc9e3137()) {
    level utility::flag_waitopen("echo_challenge_active");
  }

  if(isDefined(level.var_9e9366af1da2dc4) && level.var_9e9366af1da2dc4.var_fe4693541ae50b5c == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
    foreach(player in level.players) {
      player function_d88e8eab88c50c13(0);
    }
  }

  zm_round_spawning::function_b1aacaee86092345(1, "echo_portals");
  level.var_eeb6ebe322e71cd1 = 1;
  level thread function_537d16a12d9565a3();
  level.var_2099a31bd7242769 = [];
  level.var_21e761b6576c714d = [];
  function_59a26b1bd7f03317();
  level.var_9e9366af1da2dc4 = function_d93966b836170afd();
  a_alive_players = get_alive_players();
  zm_laststand::function_3b2825685e8bfee8();
  var_8af19d987d7b4c61 = function_7e6645d2d12fb2e8();

  if(var_8af19d987d7b4c61.size) {
    function_943267039d5c721a(var_8af19d987d7b4c61);

    foreach(player in var_8af19d987d7b4c61) {
      a_alive_players[a_alive_players.size] = player;
    }
  }

  wait 0.1;

  foreach(player in a_alive_players) {
    player thread function_b48b27cf80b32416();
  }

  wait 0.3;
  function_249fb51c5d69b8fa();
  var_8d8b235b1cc7731b = function_267130a6796df5f7(a_alive_players);

  foreach(var_41844c2148aede0b in level.var_ad0c50e3383a3d97) {
    if(var_41844c2148aede0b.var_d55fb892d0366341) {
      function_925460999cffb2f6(var_41844c2148aede0b, a_alive_players, var_8d8b235b1cc7731b);
    }
  }

  function_be64f0037e762e52(a_alive_players);
  wait 2.2;

  foreach(player in level.players) {
    player thread hud_message::showsplash(#"zm_rb_echo_portal");
  }

  iprintlnbold("<dev string:xe21>" + level.echo_portals.size + "<dev string:xe36>");

  if(level.players.size == 1) {
    var_c15656dcd5c866bb = 60;
  } else {
    var_c15656dcd5c866bb = 30;
  }

  if(getdvarint(@ "hash_870522f179f53d2a", 0)) {
    var_c15656dcd5c866bb = 10;
  }

  var_dd40cf6520d59892 = gettime() + var_c15656dcd5c866bb * 1000;
  level.var_9df5a7fab79cbd5e = 1;

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_echo_portal_time", var_dd40cf6520d59892);
    player setclientomnvar("ui_zm_echo_portal_timer_vis", 1);
  }

  while(!function_f33a503af3b09058() && gettime() < var_dd40cf6520d59892) {
    wait 0.5;
  }

  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(arraycontains(level.var_2099a31bd7242769, player)) {
      continue;
    }

    level.var_2099a31bd7242769[level.var_2099a31bd7242769.size] = player;
    var_b21381d2422a875e = player getentitynumber();
    var_873f3be04b627cd2 = player function_72d0bc62cd2b7569();
    var_69db7167af6290ec = [];

    foreach(var_599a45c993e5624e in level.echo_portals) {
      var_c56b6ee6272e1ddf = var_599a45c993e5624e.var_bb0ff47788a6c592[var_b21381d2422a875e];

      if(!isDefined(var_c56b6ee6272e1ddf)) {
        continue;
      }

      if(var_873f3be04b627cd2 && (var_c56b6ee6272e1ddf.type == "ammo_mod" || var_c56b6ee6272e1ddf.type == "rarity_upgrade")) {
        continue;
      }

      if(var_c56b6ee6272e1ddf.type == "rarity_upgrade") {
        weapon = player getcurrentweapon();
        var_bc04d89890b0d04d = player function_e86e9a96bffedef9();
        rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);

        if(rarity >= var_bc04d89890b0d04d) {
          continue;
        }
      }

      if(var_c56b6ee6272e1ddf.type == "golden_armor" && !player function_698262e196f8aad2()) {
        continue;
      }

      var_69db7167af6290ec[var_69db7167af6290ec.size] = var_599a45c993e5624e;
    }

    if(var_69db7167af6290ec.size) {
      var_f259e9e04c82c86 = var_69db7167af6290ec[randomint(var_69db7167af6290ec.size)];
      var_9f12c0a56c8cc4c9 = var_f259e9e04c82c86.var_bb0ff47788a6c592[var_b21381d2422a875e];
      player thread function_3e7d12b2211c0759(var_9f12c0a56c8cc4c9);
      continue;
    }

    if(level.echo_portals.size) {
      var_d94342e0eee60744 = player function_1ce67f3b4ca4e165([], 0);
      function_99c679ed8d8117ea(var_d94342e0eee60744);
      player thread function_3e7d12b2211c0759(var_d94342e0eee60744);
      continue;
    }

    player thread function_2a46d382a4123572();
  }

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_echo_portal_timer_vis", 0);
    player setclientomnvar("ui_zm_echo_portal_time", 0);
  }

  level.var_9df5a7fab79cbd5e = 0;

  foreach(player in level.players) {
    player setclientomnvar("ui_zm_echo_chose_portal_reward", 0);
  }

  function_84e3143c6886a4c2();
  wait 7;
  function_45e3d1f9c4799e62(level.var_9e9366af1da2dc4.var_fe4693541ae50b5c);

  if(level.var_eab836491208ed9f && !level.var_1fc058405b53460d) {
    var_203b3c623fc5036e = level.var_f3262792261367c6[level.var_9e9366af1da2dc4.var_fe4693541ae50b5c];

    if(isDefined(var_203b3c623fc5036e)) {
      namespace_8e1a3e79f02ee303::function_efe6b1936113d24b(var_203b3c623fc5036e);
    }
  }

  if(function_4797c19299b2015f()) {
    level thread function_cca1baadf44f49dc();
  }

  zm_round_spawning::function_b1aacaee86092345(0, "echo_portals");
  level.var_eeb6ebe322e71cd1 = undefined;

  foreach(player in level.players) {
    player.var_a953a1f4189ee0a = undefined;
  }

  iprintlnbold("<dev string:xe65>");
}

function private get_alive_players() {
  var_7acb27c8ba1a2693 = [];

  foreach(player in level.players) {
    if(isalive(player)) {
      var_7acb27c8ba1a2693[var_7acb27c8ba1a2693.size] = player;
    }
  }

  return var_7acb27c8ba1a2693;
}

function private function_7e6645d2d12fb2e8() {
  var_f8a9c81b0a4cca80 = [];

  foreach(player in level.players) {
    if(!isalive(player) || player.sessionstate == "spectator") {
      var_f8a9c81b0a4cca80[var_f8a9c81b0a4cca80.size] = player;
    }
  }

  return var_f8a9c81b0a4cca80;
}

function private function_249fb51c5d69b8fa() {
  foreach(var_41844c2148aede0b in level.var_ad0c50e3383a3d97) {
    var_f0110ccab3f4a8a6 = getlootscriptablearrayinradius(undefined, undefined, var_41844c2148aede0b.origin, 128);

    foreach(item in var_f0110ccab3f4a8a6) {
      common_item::function_869d7676e359a627(item, 1);
    }
  }
}

function private function_267130a6796df5f7(a_alive_players) {
  var_bafd06cf5edd4f1b = [];

  foreach(var_41844c2148aede0b in level.var_ad0c50e3383a3d97) {
    if(!var_41844c2148aede0b.var_d55fb892d0366341) {
      var_bafd06cf5edd4f1b[var_bafd06cf5edd4f1b.size] = var_41844c2148aede0b;
    }
  }

  function_913dfa5d96a49920(var_bafd06cf5edd4f1b.size);
  var_c8e6c41c95ba54b7 = [];

  for(i = 0; i < var_bafd06cf5edd4f1b.size; i++) {
    var_c8e6c41c95ba54b7[i] = [];
  }

  var_8d8b235b1cc7731b = [];

  foreach(player in a_alive_players) {
    var_a6c5babb56b7ca9b = [];

    for(i = 0; i < var_bafd06cf5edd4f1b.size; i++) {
      if(function_50a1f2c9e3033a00(i)) {
        var_c56b6ee6272e1ddf = function_f83947c2133aee9b(player);
      } else {
        var_c56b6ee6272e1ddf = player function_1ce67f3b4ca4e165(var_a6c5babb56b7ca9b, var_bafd06cf5edd4f1b[i].var_e63ea63fe0f44197);
      }

      if(isDefined(var_c56b6ee6272e1ddf.var_cb7c3168b258f2b)) {
        var_a6c5babb56b7ca9b[var_a6c5babb56b7ca9b.size] = var_c56b6ee6272e1ddf.var_cb7c3168b258f2b;
      }

      var_c8e6c41c95ba54b7[i][player getentitynumber()] = var_c56b6ee6272e1ddf;
    }

    var_8d8b235b1cc7731b[player getentitynumber()] = var_a6c5babb56b7ca9b;
  }

  for(i = 0; i < var_bafd06cf5edd4f1b.size; i++) {
    function_63866c5a59d1bede(var_bafd06cf5edd4f1b[i].origin, var_bafd06cf5edd4f1b[i].angles, var_bafd06cf5edd4f1b[i].noteworthy, var_c8e6c41c95ba54b7[i]);
  }

  return var_8d8b235b1cc7731b;
}

function private function_925460999cffb2f6(var_41844c2148aede0b, a_alive_players, var_8d8b235b1cc7731b) {
  var_2fbb4138cf0f855f = [];

  foreach(player in a_alive_players) {
    if(player function_ca8ffa3d9e0d16c9(var_41844c2148aede0b.var_bf5bf325aa8d9077)) {
      var_2fbb4138cf0f855f[var_2fbb4138cf0f855f.size] = player;
    }
  }

  if(!var_2fbb4138cf0f855f.size) {
    return;
  }

  var_47cc2962d774a662 = [];
  var_1ad5cd06c5e0f43b = function_ec07079d2ddad4f2();

  foreach(player in var_2fbb4138cf0f855f) {
    var_b21381d2422a875e = player getentitynumber();

    if(var_1ad5cd06c5e0f43b) {
      var_c56b6ee6272e1ddf = function_f83947c2133aee9b(player);
    } else {
      var_d17eb98d373fefe0 = var_8d8b235b1cc7731b[var_b21381d2422a875e] ?? [];
      var_c56b6ee6272e1ddf = player function_1ce67f3b4ca4e165(var_d17eb98d373fefe0, var_41844c2148aede0b.var_e63ea63fe0f44197);
    }

    var_47cc2962d774a662[var_b21381d2422a875e] = var_c56b6ee6272e1ddf;
  }

  function_b09f2561dba13046(var_41844c2148aede0b.origin, var_41844c2148aede0b.angles, var_41844c2148aede0b.noteworthy, var_47cc2962d774a662, var_2fbb4138cf0f855f);
}

function private function_be64f0037e762e52(a_alive_players) {
  if(!level.echo_portals.size || !a_alive_players.size) {
    return;
  }

  level notify(#"hash_f4a9c0af6aa0324d");

  foreach(player in level.players) {
    player.var_a953a1f4189ee0a = 1;
  }

  var_fe4693541ae50b5c = level.var_ad0c50e3383a3d97[0].var_fe4693541ae50b5c;
  var_cde175dea7d94dc4 = function_126347a9a48eab91(var_fe4693541ae50b5c);
  var_d910e29c7783f459 = level.echo_portals[0];
  v_forward = anglesToForward(var_d910e29c7783f459.angles);
  v_right = anglestoright(var_d910e29c7783f459.angles);
  var_1264ec0f1e7016c1 = var_d910e29c7783f459.var_a6b623c58a0eb12c + v_forward * 256;
  var_d4618bae38561cb8 = var_d910e29c7783f459.angles[1] + 180;
  var_16bfd01cf29c3299 = (0, var_d4618bae38561cb8, 0);
  var_743f0771541f85d0 = (a_alive_players.size - 1) * 0.5;

  foreach(i, player in a_alive_players) {
    if(!isalive(player)) {
      continue;
    }

    var_c4dbda4969a702ac = player getentitynumber();

    if(isDefined(var_cde175dea7d94dc4)) {
      var_46ef66f9ee751863 = var_cde175dea7d94dc4[var_c4dbda4969a702ac].origin;
      var_16bfd01cf29c3299 = var_cde175dea7d94dc4[var_c4dbda4969a702ac].angles;
    } else {
      v_pos = var_1264ec0f1e7016c1 + v_right * (i - var_743f0771541f85d0) * 48;
      var_46ef66f9ee751863 = getclosestpointonnavmesh(v_pos, 128);

      if(!isDefined(var_46ef66f9ee751863)) {
        var_46ef66f9ee751863 = v_pos;
      }
    }

    player thread function_5287eb22e064817b(var_46ef66f9ee751863, var_16bfd01cf29c3299);
  }
}

function private function_126347a9a48eab91(var_fe4693541ae50b5c) {
  var_18a4d3351b219461 = utility::getStructArray("player_echo_reward_point", "targetname");

  foreach(spawn_group in var_18a4d3351b219461) {
    if(spawn_group.script_noteworthy != var_fe4693541ae50b5c || !isDefined(spawn_group.target)) {
      continue;
    }

    return utility::getStructArray(spawn_group.target, "targetname");
  }
}

function private function_6ab2d29fcf633acd() {
  self endon(#"death_or_disconnect");

  while(self ismantling() || self isonascender() || self isonladder() || self.var_a2356d4b9a785bfc || self.var_5d4535f6b04fb141) {
    waitframe();
  }
}

function private function_5287eb22e064817b(v_origin, v_angles) {
  self endon(#"death_or_disconnect");
  function_6ab2d29fcf633acd();
  self setOrigin(v_origin);
  self setplayerangles(v_angles);
}

function private function_6614c8e915ea13c6(v_origin) {
  var_a46d031b029111f8 = spawn("script_model", v_origin);

  if(!isDefined(var_a46d031b029111f8)) {
    return;
  }

  var_a46d031b029111f8 setModel("player32x32x256");
  return var_a46d031b029111f8;
}

function private function_63866c5a59d1bede(v_origin, v_angles, n_index, var_36f37ac9ad6b4160) {
  var_f16446b13af8d27d = v_origin;

  if(!isDefined(var_f16446b13af8d27d)) {
    var_f16446b13af8d27d = v_origin;
  }

  v_spawn_origin = var_f16446b13af8d27d + (0, 0, 0);
  var_2e2af39291ce962e = var_f16446b13af8d27d + (0, 0, 24);
  var_599a45c993e5624e = {
    #var_ff74eea8ab924bbb: undefined, #var_ea6ac752e9068235: [], #var_6b7d39fbd73b5ae8: [], #var_3caab10004e1d159: [], #var_1a5d876d83f4dd2c: [], #var_bb0ff47788a6c592: var_36f37ac9ad6b4160, #var_a6b623c58a0eb12c: var_f16446b13af8d27d, #var_c8ad009b77fe0a2d: n_index, #angles: v_angles, #origin: v_spawn_origin
  };
  var_599a45c993e5624e.var_ff74eea8ab924bbb = function_6614c8e915ea13c6(var_f16446b13af8d27d);

  foreach(player in level.players) {
    var_b21381d2422a875e = player getentitynumber();

    if(!isDefined(var_36f37ac9ad6b4160[var_b21381d2422a875e])) {
      continue;
    }

    var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
    e_scriptable = spawnscriptable("teleport_chest_zm_rb_echo_standard", v_spawn_origin, v_angles, undefined, var_7c170ceae0649b57);

    if(!isDefined(e_scriptable)) {
      if(!false) {
        if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
          assert(0, "<dev string:x566>" + "<dev string:xea3>" + var_b21381d2422a875e);
        } else {
          println("<dev string:x5a6>" + "<dev string:xea3>" + var_b21381d2422a875e);
        }
      }

      continue;
    }

    waitframe();
    var_599a45c993e5624e.var_6b7d39fbd73b5ae8[var_b21381d2422a875e] = e_scriptable;
  }

  waitframe();

  foreach(var_b21381d2422a875e, e_scriptable in var_599a45c993e5624e.var_6b7d39fbd73b5ae8) {
    e_scriptable setscriptablepartstate("base", "outdoor");
    var_46ab8ae5cd900db7 = function_99c679ed8d8117ea(var_36f37ac9ad6b4160[var_b21381d2422a875e]);
    e_scriptable setscriptablepartstate("glow", var_46ab8ae5cd900db7);
    function_6373aa10b19ac19c(e_scriptable, var_36f37ac9ad6b4160[var_b21381d2422a875e]);
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", e_scriptable, "icon");
  }

  var_599a45c993e5624e.var_e6d3c5ae69c7617a = interaction::register_interact(var_2e2af39291ce962e, 72, &function_bcdd681e362c1522, &function_ac5b2169d9134fb);

  if(isDefined(var_599a45c993e5624e.var_e6d3c5ae69c7617a)) {
    var_599a45c993e5624e.var_e6d3c5ae69c7617a.var_2a42a0e0b6c71d62 = var_599a45c993e5624e;
    var_599a45c993e5624e.var_e6d3c5ae69c7617a sethintonobstruction("show");
  }

  level.echo_portals[level.echo_portals.size] = var_599a45c993e5624e;

  foreach(player in level.players) {
    var_b21381d2422a875e = player getentitynumber();

    if(isDefined(var_36f37ac9ad6b4160[var_b21381d2422a875e])) {
      function_691830097f91298a(var_599a45c993e5624e, var_36f37ac9ad6b4160[var_b21381d2422a875e], player);
    }
  }

  iprintlnbold("<dev string:xee4>" + n_index + "<dev string:xef9>" + var_599a45c993e5624e.var_6b7d39fbd73b5ae8.size + "<dev string:xf21>");
}

function private function_b09f2561dba13046(v_origin, v_angles, n_index, var_36f37ac9ad6b4160, var_9fbb424cdc30af12) {
  var_f16446b13af8d27d = getclosestpointonnavmesh(v_origin, 128);
  var_2e2af39291ce962e = v_origin + (0, 0, 24);
  var_599a45c993e5624e = {
    #var_ff74eea8ab924bbb: undefined, #var_d7131cd77791a040: var_9fbb424cdc30af12, #var_cca27ca21b2f6053: 1, #var_ea6ac752e9068235: [], #var_6b7d39fbd73b5ae8: [], #var_3caab10004e1d159: [], #var_1a5d876d83f4dd2c: [], #var_bb0ff47788a6c592: var_36f37ac9ad6b4160, #var_a6b623c58a0eb12c: var_f16446b13af8d27d, #var_c8ad009b77fe0a2d: n_index, #angles: v_angles, #origin: v_origin
  };
  var_599a45c993e5624e.var_ff74eea8ab924bbb = function_6614c8e915ea13c6(var_f16446b13af8d27d);

  if(isDefined(var_599a45c993e5624e.var_ff74eea8ab924bbb)) {
    foreach(player in level.players) {
      if(!arraycontains(var_9fbb424cdc30af12, player)) {
        var_599a45c993e5624e.var_ff74eea8ab924bbb hidefromplayer(player, 1);
      }
    }
  }

  foreach(player in var_9fbb424cdc30af12) {
    var_b21381d2422a875e = player getentitynumber();

    if(!isDefined(var_36f37ac9ad6b4160[var_b21381d2422a875e])) {
      continue;
    }

    var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
    e_scriptable = spawnscriptable("teleport_chest_zm_rb_echo_standard", v_origin, v_angles, undefined, var_7c170ceae0649b57);

    if(!isDefined(e_scriptable)) {
      if(!false) {
        if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
          assert(0, "<dev string:x566>" + "<dev string:xf2d>" + var_b21381d2422a875e);
        } else {
          println("<dev string:x5a6>" + "<dev string:xf2d>" + var_b21381d2422a875e);
        }
      }

      continue;
    }

    waitframe();
    var_599a45c993e5624e.var_6b7d39fbd73b5ae8[var_b21381d2422a875e] = e_scriptable;
  }

  waitframe();

  foreach(var_b21381d2422a875e, e_scriptable in var_599a45c993e5624e.var_6b7d39fbd73b5ae8) {
    e_scriptable setscriptablepartstate("base", "outdoor");
    var_46ab8ae5cd900db7 = function_99c679ed8d8117ea(var_36f37ac9ad6b4160[var_b21381d2422a875e]);
    e_scriptable setscriptablepartstate("glow", var_46ab8ae5cd900db7);
    function_6373aa10b19ac19c(e_scriptable, var_36f37ac9ad6b4160[var_b21381d2422a875e]);
    utility::callsharedfunc(#"scriptable", #"hash_10d5e3bb8a551724", e_scriptable, "icon");
  }

  var_599a45c993e5624e.var_e6d3c5ae69c7617a = interaction::register_interact(var_2e2af39291ce962e, 72, &function_bcdd681e362c1522, &function_ac5b2169d9134fb);

  if(isDefined(var_599a45c993e5624e.var_e6d3c5ae69c7617a)) {
    var_599a45c993e5624e.var_e6d3c5ae69c7617a.var_2a42a0e0b6c71d62 = var_599a45c993e5624e;
    var_599a45c993e5624e.var_e6d3c5ae69c7617a sethintonobstruction("show");
  }

  level.echo_portals[level.echo_portals.size] = var_599a45c993e5624e;

  foreach(player in var_9fbb424cdc30af12) {
    var_b21381d2422a875e = player getentitynumber();

    if(isDefined(var_36f37ac9ad6b4160[var_b21381d2422a875e])) {
      function_691830097f91298a(var_599a45c993e5624e, var_36f37ac9ad6b4160[var_b21381d2422a875e], player);
    }
  }

  iprintlnbold("<dev string:xf6d>" + n_index + "<dev string:xf88>" + var_9fbb424cdc30af12.size + "<dev string:xf97>");
}

function private function_b48b27cf80b32416() {
  self notify(#"hash_81d751ac438a69e0");
  self endon(#"hash_81d751ac438a69e0");
  self endon(#"death_or_disconnect");
  var_ca7cc3cf41a40aa6 = self.pers["sharedGamerProfiles"]["invertedFlashEnabled"];

  if(!isDefined(self.var_8b1e3b7871c312e4)) {
    self.var_8b1e3b7871c312e4 = newclienthudelem(self);
    self.var_8b1e3b7871c312e4.x = 0;
    self.var_8b1e3b7871c312e4.y = 0;

    if(var_ca7cc3cf41a40aa6) {
      self.var_8b1e3b7871c312e4 setshader("black", 640, 480);
    } else {
      self.var_8b1e3b7871c312e4 setshader("white", 640, 480);
    }

    self.var_8b1e3b7871c312e4.alignx = "left";
    self.var_8b1e3b7871c312e4.aligny = "top";
    self.var_8b1e3b7871c312e4.sort = 1;
    self.var_8b1e3b7871c312e4.horzalign = "fullscreen";
    self.var_8b1e3b7871c312e4.vertalign = "fullscreen";
    self.var_8b1e3b7871c312e4.alpha = 0;
    self.var_8b1e3b7871c312e4.foreground = 1;
    self.var_8b1e3b7871c312e4.archived = 0;
    self.var_8b1e3b7871c312e4.scramblerdisabled = 1;
    self playsoundevent(%"sndevent_powerup_nuke");
    self setclientomnvar("ui_hide_hud", 1);
  }

  self.var_8b1e3b7871c312e4 fadeovertime(0.3);
  self.var_8b1e3b7871c312e4.alpha = 1;
  wait 0.3;

  if(!isDefined(self.var_8b1e3b7871c312e4)) {
    return;
  }

  zm_utility::function_bc948fc39bbbb4bc(1, "white_reward_flash", 0);
  wait 1;

  if(!isDefined(self.var_8b1e3b7871c312e4)) {
    zm_utility::function_bc948fc39bbbb4bc(0, "white_reward_flash");
    return;
  }

  self.var_8b1e3b7871c312e4 fadeovertime(1);
  self.var_8b1e3b7871c312e4.alpha = 0;
  self setclientomnvar("ui_hide_hud", 0);
  wait 0.9;
  zm_utility::function_bc948fc39bbbb4bc(0, "white_reward_flash");
  wait 0.1;

  if(isDefined(self.var_8b1e3b7871c312e4)) {
    self.var_8b1e3b7871c312e4 destroy();
    self.var_8b1e3b7871c312e4 = undefined;
  }
}

function private function_691830097f91298a(var_1ee5c708ea46e6ec, var_c56b6ee6272e1ddf, player) {
  var_d700d2d96a675afc = function_4cd058b6f864f007(var_c56b6ee6272e1ddf);

  if(!isDefined(var_d700d2d96a675afc)) {
    return;
  }

  v_forward = anglesToForward(var_1ee5c708ea46e6ec.angles);
  v_right = anglestoright(var_1ee5c708ea46e6ec.angles);
  v_offset = var_d700d2d96a675afc.v_offset;
  var_9fec04c1fcf09a99 = var_1ee5c708ea46e6ec.origin + v_forward * v_offset[0] + v_right * v_offset[1] + (0, 0, v_offset[2]);
  var_79a77fc29c962e43 = var_1ee5c708ea46e6ec.angles + var_d700d2d96a675afc.var_e45619251daac78e;

  if(!isDefined(var_d700d2d96a675afc.var_64df425e7d5d3fc5)) {
    var_57f9cdc3b21185eb = utility::spawn_model(var_d700d2d96a675afc.model, var_9fec04c1fcf09a99, var_79a77fc29c962e43, undefined, var_d700d2d96a675afc.var_2023057124245de3);
    var_57f9cdc3b21185eb hide();
    var_57f9cdc3b21185eb showtoplayer(player);
    var_1ee5c708ea46e6ec.var_1a5d876d83f4dd2c[player getentitynumber()] = var_57f9cdc3b21185eb;

    if(isDefined(var_d700d2d96a675afc.var_cbfb9d93ee7677cd)) {
      playfxontagforclients(utility::getfx(var_d700d2d96a675afc.var_cbfb9d93ee7677cd), var_57f9cdc3b21185eb, "tag_origin", player);
    }

    return;
  }

  var_1ee5c708ea46e6ec thread[[var_d700d2d96a675afc.var_64df425e7d5d3fc5]](var_c56b6ee6272e1ddf.data.class, var_d700d2d96a675afc.rarity, var_d700d2d96a675afc.var_28b2111b72fc4c8a, var_9fec04c1fcf09a99, var_79a77fc29c962e43, player);
}

function private function_4cd058b6f864f007(var_c56b6ee6272e1ddf) {
  if(function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf)) {
    return function_367fe1cb552a24f4();
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 58), #model: % "jup_zm_wrench_epic"};
    case #"hash_c7321084b20ece8d":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_crystal_rarity_small_rare"};
    case #"hash_c7320d84b20ec9d4":
      return {
        #var_2023057124245de3: 0.8, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 50), #model: % "jup_zm_crystal_rarity_small_epic"};
    case #"hash_c7320e84b20ecb67":
      return {
        #var_2023057124245de3: 0.9, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 50), #model: % "jup_zm_crystal_rarity_small_legendary"};
    case #"hash_c7320b84b20ec6ae":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 50), #model: % "jup_zm_crystal_rarity_small_legendary"};
    case #"hash_be4e031e7acb7b74":
      return function_9d20e64136b620a5(var_c56b6ee6272e1ddf.data);
    case #"hash_ac7114576080f3cf":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, -3, 52), #model: % "prop_wpn_sat_vm_ww_raygun"};
    case #"hash_ab671284a3fc4e3d":
      return function_8cb85018135b2934(var_c56b6ee6272e1ddf.data);
    case #"hash_17cd1fd5f990f7dd":
      return {
        #var_cbfb9d93ee7677cd: "vfx_essence_sign", #var_2023057124245de3: 1.8, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 52), #model: % "jup_zm_tube_essence_01"};
    case #"hash_b60679835e82a584":
      return function_898caad47c8fc1f5(var_c56b6ee6272e1ddf.data);
    case #"hash_fdefe402d20f8998":
      return {
        #var_2023057124245de3: 0.3, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 42), #model: % "sat_zm_large_ammo_crate"};
    case #"hash_617c0facb611c9cb":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "vest_prototype_nophys"};
    case #"hash_622103c8ad3b11c8":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "hash_50e7f6d0594b1b5c"};
    case #"hash_47611497d0263858":
      return function_e5b2dee6c6cdaed1(var_c56b6ee6272e1ddf.data);
    case #"hash_5ce3bd22c7f44be9":
      return {
        #var_28b2111b72fc4c8a: var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a, #rarity: var_c56b6ee6272e1ddf.data.rarity, #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, -3, 50), #var_64df425e7d5d3fc5: &function_337c31dcb574c8ef
      };
    case #"hash_ab10f9c080fe4faf":
      return {
        #var_28b2111b72fc4c8a: var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a, #rarity: var_c56b6ee6272e1ddf.data.rarity, #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, -4, 50), #var_64df425e7d5d3fc5: &function_337c31dcb574c8ef
      };
    case #"hash_5caede22c7cb31d5":
      return {
        #var_28b2111b72fc4c8a: var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a, #rarity: var_c56b6ee6272e1ddf.data.rarity, #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, -7, 50), #var_64df425e7d5d3fc5: &function_337c31dcb574c8ef
      };
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5cedda22c7fcc855":
      return {
        #var_28b2111b72fc4c8a: var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a, #rarity: var_c56b6ee6272e1ddf.data.rarity, #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #var_64df425e7d5d3fc5: &function_337c31dcb574c8ef
      };
    case #"hash_86b11ac21f992552":
      return {
        #var_28b2111b72fc4c8a: var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a, #rarity: var_c56b6ee6272e1ddf.data.rarity, #var_2023057124245de3: undefined, #var_e45619251daac78e: (90, 90, 0), #v_offset: (0, 0, 46), #var_64df425e7d5d3fc5: &function_337c31dcb574c8ef
      };
    default:
      return;
  }
}

function private function_99c679ed8d8117ea(var_c56b6ee6272e1ddf) {
  if(function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf)) {
    return var_c56b6ee6272e1ddf.rarity;
  }

  var_2cac064571fff7 = ["white", "green", "blue", "purple", "orange", "red"];

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      var_c56b6ee6272e1ddf.rarity = "blue";
      break;
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      var_c56b6ee6272e1ddf.rarity = "orange";
      break;
    case #"hash_c7320b84b20ec6ae":
      var_c56b6ee6272e1ddf.rarity = "red";
      break;
    case #"hash_be4e031e7acb7b74":
      var_c56b6ee6272e1ddf.rarity = "green";
      break;
    case #"hash_ac7114576080f3cf":
      var_c56b6ee6272e1ddf.rarity = "orange";
      break;
    case #"hash_ab671284a3fc4e3d":
      var_c56b6ee6272e1ddf.rarity = "blue";
      break;
    case #"hash_17cd1fd5f990f7dd":
      var_c56b6ee6272e1ddf.rarity = "white";
      break;
    case #"hash_b60679835e82a584":
      var_c56b6ee6272e1ddf.rarity = "purple";
      break;
    case #"hash_fdefe402d20f8998":
      var_c56b6ee6272e1ddf.rarity = "white";
      break;
    case #"hash_617c0facb611c9cb":
      var_c56b6ee6272e1ddf.rarity = "purple";
      break;
    case #"hash_622103c8ad3b11c8":
      var_c56b6ee6272e1ddf.rarity = "red";
      break;
    case #"hash_47611497d0263858":
      var_c56b6ee6272e1ddf.rarity = "purple";
      break;
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      n_rarity = var_c56b6ee6272e1ddf.data.rarity ?? 0;

      if(n_rarity >= 5 || var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a == 3) {
        var_c56b6ee6272e1ddf.rarity = "red";
        break;
      }

      var_c56b6ee6272e1ddf.rarity = var_2cac064571fff7[n_rarity];
      break;
    default:
      var_c56b6ee6272e1ddf.rarity = "white";
      break;
  }

  return var_c56b6ee6272e1ddf.rarity;
}

function private function_8cb85018135b2934(str_perk) {
  switch (str_perk) {
    case #"hash_4485ea5afc8ef4ec":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_juggernog_can"};
    case #"hash_47874f94af82bbae":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_quick_revive_can"};
    case #"hash_5b88c6956390309e":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_speed_cola_can"};
    case #"hash_8ce81fd37af3e66b":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_stamina_up_can"};
    case #"hash_8f7f900f28dfcf96":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_deadshot_can"};
    case #"hash_f8756efed2ffb6f4":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_death_perception_can"};
    case #"hash_d5e621d55a8082dd":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_elemental_can"};
    case #"hash_474f00cba8142b0b":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_phd_flopper_can"};
    case #"hash_8b9ba3dfc17ec0a4":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_vulture_aid_can"};
    case #"hash_ad7ceb3a37ee891c":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_melee_macchiato_can"};
    case #"hash_a05b09269a304697":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_t10_wm_zmb_perk_double_tap_can"};
    case #"hash_911728a3d7e223b2":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_sat_wm_zmb_perk_w_mod_can"};
    case #"hash_e5e3d5b102e77800":
      return {
        #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_sat_wm_zmb_perk_y_mod_can"};
  }

  return {
    #var_2023057124245de3: 1.6, #var_e45619251daac78e: (0, 180, 0), #v_offset: (0, 0, 40), #model: % "offhand_sat_wm_zmb_perk_mystery_can"};
}

function private function_9d20e64136b620a5(var_4c506782108851c7) {
  switch (var_4c506782108851c7) {
    case #"hash_853faa00a9ff1020":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_brainrot"};
    case #"hash_fe0fd5228eda0f07":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_cryofreeze"};
    case #"hash_afaaf053b2461f8a":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_deadwire"};
    case #"hash_181a8e483a8ecc93":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "sat_zm_ammo_mod_fireworks"};
    case #"hash_4f5cd54aaf7f106":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_napalmburst"};
    case #"hash_646d6f8aee3339b1":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_lightmend"};
    case #"hash_ac0effad69e31045":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_shadowrift"};
    case #"hash_41d942d30dd3f804":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "jup_zm_ammo_mod_shatterblast"};
  }

  return {
    #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 42), #model: % "sat_zm_ammo_mod_fireworks"};
}

function private function_898caad47c8fc1f5(var_4d1919d5a6c8a229) {
  switch (var_4d1919d5a6c8a229) {
    case #"hash_d508880fd30faf68":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_aether_shroud"};
    case #"hash_25d6c8e468976601":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_energy_mine"};
    case #"hash_aa20722d2fc8768c":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_frenzied_guard"};
    case #"hash_95aa0913ab7d91a0":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_frost_blast"};
    case #"hash_96f27034a876b211":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_healing_aura"};
    case #"hash_62554bb1c5b6193e":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_tesla_storm"};
    case #"hash_ad69ce526df0cbf2":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_dog_fox"};
    case #"hash_47e1c1c639fcf136":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_mary_paris"};
    case #"hash_62c5f25842f5d90e":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_t10_vm_zmb_wand_toxic_growth"};
    case #"hash_1a1cd157ef5ae29f":
      return {
        #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "offhand_sat_vm_zmb_wand_wiley_fox"};
  }

  return {
    #var_2023057124245de3: undefined, #var_e45619251daac78e: (0, 90, 0), #v_offset: (0, 0, 46), #model: % "hash_1150d07a75343f70"};
}

function private function_e5b2dee6c6cdaed1(var_e085a86afc5b708b) {
  if(isDefined(var_e085a86afc5b708b)) {
    foreach(str_perk, var_830326dd5a861cee in level.var_98451248a70b7bb3) {
      if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b)) {
        switch (str_perk) {
          case #"hash_4485ea5afc8ef4ec":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_12db75c36b7b4c3a"};
          case #"hash_47874f94af82bbae":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_5fd0f26a65f58d44"};
          case #"hash_5b88c6956390309e":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_7c4514082f3984"};
          case #"hash_8ce81fd37af3e66b":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_337a6a0cc0f53d01"};
          case #"hash_8f7f900f28dfcf96":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_56e9d86fe5ecd6c4"};
          case #"hash_f8756efed2ffb6f4":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_28e9e6e1d2761d9e"};
          case #"hash_d5e621d55a8082dd":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_3e225e9788e3fdbb"};
          case #"hash_474f00cba8142b0b":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_a5c6b80d324d95"};
          case #"hash_8b9ba3dfc17ec0a4":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_28d12751e8882332"};
          case #"hash_ad7ceb3a37ee891c":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_502fcf0a10a6f06e"};
          case #"hash_a05b09269a304697":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_34e44d6f5d527a89"};
          case #"hash_911728a3d7e223b2":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_5e2d071db05fa688"};
          case #"hash_e5e3d5b102e77800":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_3ca53e9c3e6eea2a"};
        }
      }
    }

    foreach(var_4c506782108851c7, var_830326dd5a861cee in level.var_6c3426d7b2e5e264) {
      if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b)) {
        switch (var_4c506782108851c7) {
          case #"hash_853faa00a9ff1020":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_686eb980bb8083b"};
          case #"hash_fe0fd5228eda0f07":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_e35b1720b8a9a80"};
          case #"hash_afaaf053b2461f8a":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_7291052bae27f729"};
          case #"hash_4f5cd54aaf7f106":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_133381e6e4789f6f"};
          case #"hash_41d942d30dd3f804":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_240c1346597bbdb3"};
          case #"hash_ac0effad69e31045":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_1a41b35d577118c6"};
          case #"hash_646d6f8aee3339b1":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_32bad78ce22f222a"};
          case #"hash_181a8e483a8ecc93":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_48e119a66c44dce4"};
        }
      }
    }

    foreach(var_4d1919d5a6c8a229, var_830326dd5a861cee in level.var_151effd1b9580cae) {
      if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b)) {
        switch (var_4d1919d5a6c8a229) {
          case #"hash_d508880fd30faf68":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_63639f7827218788"};
          case #"hash_25d6c8e468976601":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_4cb1c17dade8b61"};
          case #"hash_aa20722d2fc8768c":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_7e477c3f3d29abac"};
          case #"hash_95aa0913ab7d91a0":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_3989df8ae21015c0"};
          case #"hash_96f27034a876b211":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_55114daa13489411"};
          case #"hash_62554bb1c5b6193e":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_486b6d3d695e947e"};
          case #"hash_ad69ce526df0cbf2":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_45a6d32988aa23b2"};
          case #"hash_47e1c1c639fcf136":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_1fc01069f9c42e1b"};
          case #"hash_62c5f25842f5d90e":
            return {
              #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "hash_6c600b1879c864e"};
        }
      }
    }
  }

  return {
    #var_2023057124245de3: 1.5, #var_e45619251daac78e: (0, 0, 0), #v_offset: (0, 0, 40), #model: % "t10_zm_vials_flask_ammomod_brainrot"};
}

function private function_337c31dcb574c8ef(weapon_class, n_rarity, var_951c89546ec50477, v_position, v_angles, player) {
  level endon(#"hash_8f1bd629e007334c");
  player endon(#"disconnect");
  itemlist = level.var_feed53d8447f7479[weapon_class][n_rarity];
  var_3192e5ad18b59399 = [];
  function_a2cc1b40cfe26156(itemlist, var_3192e5ad18b59399);
  var_1e9615d50e6f0fec = [];

  foreach(var_2e08e94c9cb1747c in var_3192e5ad18b59399) {
    if(isDefined(var_951c89546ec50477)) {
      var_619aa3791b99968c = weapon::buildweapon(level.weaponmetadata[var_2e08e94c9cb1747c].weapon);
      var_92f23b4827fba18e = pack_a_punch::function_e190a315803e2870(var_619aa3791b99968c, var_951c89546ec50477 + 1);
      var_1e9615d50e6f0fec[var_2e08e94c9cb1747c] = var_92f23b4827fba18e;
      var_619aa3791b99968c = undefined;
      continue;
    }

    var_1e9615d50e6f0fec[var_2e08e94c9cb1747c] = level.weaponmetadata[var_2e08e94c9cb1747c].weapon;
  }

  if(!isDefined(self.var_ea6ac752e9068235)) {
    self.var_ea6ac752e9068235 = [];
  }

  foreach(var_2e08e94c9cb1747c, weapon_obj in var_1e9615d50e6f0fec) {
    var_9677eeff5f600462 = v_angles + function_9d1d476f76579591(var_2e08e94c9cb1747c);
    var_b5a670031fe7115d = function_2535619d314c1099(weapon_obj, self.origin - (0, 0, 100), var_9677eeff5f600462);
    self.var_ea6ac752e9068235[self.var_ea6ac752e9068235.size] = var_b5a670031fe7115d;
    var_b5a670031fe7115d val::set("echo_reward", "hide", 2);
  }

  wait 1;
  var_b21381d2422a875e = player getentitynumber();
  thread function_b287d7a9deb05636(var_b21381d2422a875e, player);

  while(true) {
    foreach(var_2e08e94c9cb1747c, weapon_obj in var_1e9615d50e6f0fec) {
      var_9677eeff5f600462 = v_angles + function_9d1d476f76579591(var_2e08e94c9cb1747c);
      self.var_3caab10004e1d159[var_b21381d2422a875e] = function_2535619d314c1099(weapon_obj, v_position, var_9677eeff5f600462);
      self.var_3caab10004e1d159[var_b21381d2422a875e] hide();

      if(isPlayer(player)) {
        self.var_3caab10004e1d159[var_b21381d2422a875e] showtoplayer(player);
      }

      wait 0.3;
      self.var_3caab10004e1d159[var_b21381d2422a875e] delete();
    }

    waitframe();
  }
}

function private function_b287d7a9deb05636(var_b21381d2422a875e, player) {
  level endon(#"hash_8f1bd629e007334c");
  player waittill(#"disconnect");

  if(isDefined(self.var_3caab10004e1d159[var_b21381d2422a875e])) {
    self.var_3caab10004e1d159[var_b21381d2422a875e] delete();
  }
}

function private function_9d1d476f76579591(var_2e08e94c9cb1747c) {
  if(isDefined(level.var_b7f752f4c5a71657[var_2e08e94c9cb1747c])) {
    return level.var_b7f752f4c5a71657[var_2e08e94c9cb1747c];
  }

  return (0, 0, 0);
}

function private function_a2cc1b40cfe26156(var_eb843f2d05a87d06, var_f0110ccab3f4a8a6) {
  if(!isDefined(var_eb843f2d05a87d06)) {
    return;
  }

  s_bundle = getscriptbundle(var_eb843f2d05a87d06);

  if(!isDefined(s_bundle) && isstring(var_eb843f2d05a87d06)) {
    s_bundle = getscriptbundle(hashcat(%"itemspawnlist:", var_eb843f2d05a87d06));
  }

  if(isarray(s_bundle.itementries)) {
    foreach(var_fcda989fa30f1f51 in s_bundle.itementries) {
      if(!isDefined(var_fcda989fa30f1f51.itemspawnentry)) {
        println("<dev string:xfab>" + var_eb843f2d05a87d06 + "<dev string:xfcf>");
        continue;
      }

      if(!isDefined(var_fcda989fa30f1f51.weight) || var_fcda989fa30f1f51.weight == 0) {
        continue;
      }

      var_e42faf2869bf56b9 = getscriptbundle(var_fcda989fa30f1f51.itemspawnentry);

      if(!isDefined(var_e42faf2869bf56b9.ref)) {
        continue;
      }

      item_name = getxhashasset(var_e42faf2869bf56b9.ref);
      var_f0110ccab3f4a8a6[item_name] = item_name;
    }
  }

  if(isarray(s_bundle.itemlistentries)) {
    foreach(var_8fe1c40c3cabe229 in s_bundle.itemlistentries) {
      if(!isDefined(var_8fe1c40c3cabe229.weight) || var_8fe1c40c3cabe229.weight == 0) {
        continue;
      }

      if(isDefined(var_8fe1c40c3cabe229.itemspawnlist)) {
        function_a2cc1b40cfe26156(var_8fe1c40c3cabe229.itemspawnlist, var_f0110ccab3f4a8a6);
      }
    }
  }
}

function private function_c06e46bcbdb058e3(interact, player) {
  var_1ee5c708ea46e6ec = interact.var_2a42a0e0b6c71d62;
  var_c56b6ee6272e1ddf = var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()];
  var_9673a43f08a57005 = function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player);
  var_52062635914fb73d = function_51ebb26584fa97e8(var_c56b6ee6272e1ddf, player);
  hint = {
    #icon: function_231bf14e109835e3(var_c56b6ee6272e1ddf), #description: var_52062635914fb73d, #title: var_9673a43f08a57005, #string: &"ZM_RB_ECHO/PORTAL_USE", #type: "HINT_BUTTON"};
  var_b93ac2ab1d0a7c34 = function_ccb9acb26f2228a0(var_c56b6ee6272e1ddf, player);

  if(isDefined(var_b93ac2ab1d0a7c34)) {
    hint.var_609f30dc7ba9270 = var_b93ac2ab1d0a7c34.var_609f30dc7ba9270;
    hint.loot_id = var_b93ac2ab1d0a7c34.loot_id;
  }

  return hint;
}

function private function_ab83a25610815a07(var_e085a86afc5b708b) {
  if(!isDefined(var_e085a86afc5b708b) || !isDefined(level.var_9726014da3c8d6c1[var_e085a86afc5b708b])) {
    return;
  }

  var_afdcadb44a80e6a2 = level.var_9726014da3c8d6c1[var_e085a86afc5b708b];
  loot_id = loot::getlootidfromref(var_afdcadb44a80e6a2);

  if(!isDefined(loot_id) || loot_id <= 0) {
    loot_id = loot::getlootidfromref("sat_" + var_afdcadb44a80e6a2);
  }

  if(!isDefined(loot_id) || loot_id <= 0) {
    return;
  }

  return loot_id;
}

function private function_68832fa860a36e7c(player, var_e085a86afc5b708b) {
  if(!isDefined(player) || !isDefined(var_e085a86afc5b708b) || !isDefined(level.zombie_augments[var_e085a86afc5b708b])) {
    return;
  }

  var_bc6b1fe149d9067a = level.zombie_augments[var_e085a86afc5b708b];
  var_ccd5f9db7e606e72 = var_bc6b1fe149d9067a.augmenttype;
  var_f8578b04255b31f8 = var_bc6b1fe149d9067a.ismajor;

  if(!player zombie_augments::function_b0d3026dadf39ee5(var_ccd5f9db7e606e72, var_f8578b04255b31f8)) {
    return;
  }

  if(var_f8578b04255b31f8) {
    var_e7166a11201eeb2b = player.zombie_augments[var_ccd5f9db7e606e72].var_4c411197d5638fd4;
  } else {
    var_e7166a11201eeb2b = player.zombie_augments[var_ccd5f9db7e606e72].var_4d84340989ac7ec0;
  }

  if(!isDefined(var_e7166a11201eeb2b) || var_e7166a11201eeb2b == "none") {
    return;
  }

  return function_ab83a25610815a07(var_e7166a11201eeb2b);
}

function private function_ccb9acb26f2228a0(var_c56b6ee6272e1ddf, player) {
  if(!isDefined(var_c56b6ee6272e1ddf) || !isDefined(player)) {
    return;
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_be4e031e7acb7b74":
      weapon = player getcurrentweapon();

      if(isDefined(weapon) && weapon != level.weaponnone) {
        var_336954392cf419d0 = player ammo_mod::get_ammo_mod_name(weapon);

        if(isDefined(var_336954392cf419d0) && var_336954392cf419d0 != "" && isDefined(level.var_3355343961c11683[var_336954392cf419d0])) {
          return {
            #loot_id: loot::getlootidfromref(level.var_3355343961c11683[var_336954392cf419d0]), #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
        }
      }

      return;
    case #"hash_b60679835e82a584":
      var_c0c4324d255baab3 = player supers_mp::getcurrentsuper();

      if(isDefined(var_c0c4324d255baab3) && isDefined(var_c0c4324d255baab3.weaponobj)) {
        return {
          #loot_id: challenges::getweaponlootid(var_c0c4324d255baab3.weaponobj, var_c0c4324d255baab3.weaponobj.basename), #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
      }

      return;
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_ab10f9c080fe4faf":
      var_3df86f0b126863ab = player getweaponslistprimaries();

      foreach(held_weapon in var_3df86f0b126863ab) {
        if(!weapon::iswonderweapon(held_weapon) && !weapon::iscurrenttertiaryweapon(player, held_weapon)) {
          return {
            #loot_id: challenges::getweaponlootid(held_weapon, held_weapon.basename), #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
        }
      }

      return;
    case #"hash_86b11ac21f992552":
      if(isDefined(player.var_cc1262e66dbb1c79) && player hasweapon(player.var_cc1262e66dbb1c79)) {
        return {
          #loot_id: challenges::getweaponlootid(player.var_cc1262e66dbb1c79, player.var_cc1262e66dbb1c79.basename), #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
      }

      return;
    case #"hash_ac7114576080f3cf":
      var_3df86f0b126863ab = player getweaponslistprimaries();

      foreach(held_weapon in var_3df86f0b126863ab) {
        if(weapon::iswonderweapon(held_weapon)) {
          return {
            #loot_id: challenges::getweaponlootid(held_weapon, held_weapon.basename), #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
        }
      }

      return;
    case #"hash_47611497d0263858":
      loot_id = function_68832fa860a36e7c(player, var_c56b6ee6272e1ddf.data);

      if(isDefined(loot_id)) {
        return {
          #loot_id: loot_id, #var_609f30dc7ba9270: &"ZM_RB_ECHO/PORTAL_WARNING_REPLACE"};
      }

      return;
    default:
      return;
  }
}

function private function_ac5b2169d9134fb(interact, player, var_2f385dafed4699c8 = 0) {
  var_1ee5c708ea46e6ec = interact.var_2a42a0e0b6c71d62;

  if(isDefined(var_1ee5c708ea46e6ec) && !isDefined(var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()])) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(!var_2f385dafed4699c8) {
    if(isDefined(player) && arraycontains(level.var_2099a31bd7242769, player)) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }

    if(!isDefined(player) || !player val::get("interactions")) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  var_c56b6ee6272e1ddf = var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()];

  if(isDefined(var_c56b6ee6272e1ddf)) {
    if(function_c2ddf4f1f3a51c53(var_c56b6ee6272e1ddf)) {
      return function_dc19656d2fcd8e29(var_c56b6ee6272e1ddf);
    }

    weapon = player getcurrentweapon();

    if(var_c56b6ee6272e1ddf.type == "ammo_mod") {
      if(!isDefined(weapon) || weapon == level.weaponnone || !ammo_mod::function_7bbc1db07694f31d(weapon)) {
        return {
          #icon: function_231bf14e109835e3(var_c56b6ee6272e1ddf), #description: &"ZM_RB_ECHO/PORTAL_AMMO_MOD_WONDER_WEAPON", #title: function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player), #string: &"ZM_RB_ECHO/PORTAL_AMMO_MOD_WONDER_WEAPON", #type: "HINT_NOBUTTON"};
      }
    }

    if(var_c56b6ee6272e1ddf.type == "rarity_upgrade") {
      if(!isDefined(weapon) || weapon == level.weaponnone || weapon::isfistweapon(weapon) || weapon::iskillstreakweapon(weapon) || weapon::iswonderweapon(weapon)) {
        return {
          #icon: function_231bf14e109835e3(var_c56b6ee6272e1ddf), #description: &"ZM_RB_ECHO/PORTAL_RARITY_WONDER_WEAPON", #title: function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player), #string: &"ZM_RB_ECHO/PORTAL_RARITY_WONDER_WEAPON", #type: "HINT_NOBUTTON"};
      }

      rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);
      var_bc04d89890b0d04d = player function_e86e9a96bffedef9();

      if(rarity >= var_bc04d89890b0d04d) {
        return {
          #icon: function_231bf14e109835e3(var_c56b6ee6272e1ddf), #description: &"ZM_RB_ECHO/PORTAL_RARITY_WONDER_WEAPON", #title: function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player), #string: &"ZM_RB_ECHO/PORTAL_RARITY_WONDER_WEAPON", #type: "HINT_NOBUTTON"};
      }
    }

    if(var_c56b6ee6272e1ddf.type == "pap1" || var_c56b6ee6272e1ddf.type == "pap2" || var_c56b6ee6272e1ddf.type == "pap3" || var_c56b6ee6272e1ddf.type == "pap4") {
      if(!isDefined(weapon) || weapon == level.weaponnone || !player pack_a_punch::can_pap(weapon) || var_c56b6ee6272e1ddf.data <= player pack_a_punch::get_pap_level(weapon)) {
        return {
          #icon: function_231bf14e109835e3(var_c56b6ee6272e1ddf), #description: &"ZM_RB_ECHO/PORTAL_PAP_INVALID_WEAPON", #title: function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player), #string: &"ZM_RB_ECHO/PORTAL_PAP_INVALID_WEAPON", #type: "HINT_NOBUTTON"};
      }
    }

    if(var_c56b6ee6272e1ddf.type == "golden_armor" && !player function_698262e196f8aad2()) {
      return {
        #string: &"", #type: "HINT_NOBUTTON"};
    }
  }

  return function_c06e46bcbdb058e3(interact, player);
}

function private function_e9e829ce507370b2(var_c56b6ee6272e1ddf, player) {
  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      return &"ZM_RB_ECHO/PORTAL_TITLE_RARITY_UPGRADE";
    case #"hash_c7321084b20ece8d":
      return &"shared_hintstrings/aether_crystal";
    case #"hash_c7320d84b20ec9d4":
      return &"shared_hintstrings/aether_crystal_2";
    case #"hash_c7320e84b20ecb67":
      return &"shared_hintstrings/aether_crystal_3";
    case #"hash_c7320b84b20ec6ae":
      return &"SHARED_HINTSTRINGS/AETHER_CRYSTAL_4";
    case #"hash_be4e031e7acb7b74":
      return &"ZM_RB_ECHO/PORTAL_TITLE_AMMO_MOD";
    case #"hash_ac7114576080f3cf":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WONDER_WEAPON";
    case #"hash_ab671284a3fc4e3d":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(player) && player zombie_perks::has_perk(var_c56b6ee6272e1ddf.data)) {
        return &"ZM_RB_ECHO/PORTAL_TITLE_PERMANENT_PERK";
      }

      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.var_a94675d7f0f10828[var_c56b6ee6272e1ddf.data])) {
        return level.var_a94675d7f0f10828[var_c56b6ee6272e1ddf.data];
      }

      return &"ZM_RB_ECHO/PORTAL_TITLE_PERK";
    case #"hash_17cd1fd5f990f7dd":
      return &"ZM_RB_ECHO/PORTAL_TITLE_ESSENCE";
    case #"hash_b60679835e82a584":
      return &"ZM_RB_ECHO/PORTAL_TITLE_FIELD_UPGRADE";
    case #"hash_fdefe402d20f8998":
      return &"ZM_RB_ECHO/PORTAL_TITLE_LOADOUT_REFILL";
    case #"hash_617c0facb611c9cb":
      return &"ZM_RB_ECHO/PORTAL_TITLE_ARMOR_UPGRADE";
    case #"hash_622103c8ad3b11c8":
      return &"ZM_RB_ECHO/PORTAL_TITLE_GOLDEN_ARMOR";
    case #"hash_47611497d0263858":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.zombie_augments[var_c56b6ee6272e1ddf.data])) {
        return level.zombie_augments[var_c56b6ee6272e1ddf.data].displayname;
      }

      return &"ZM_RB_ECHO/PORTAL_TITLE_AUGMENT";
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      return function_6c99d3df7f7b87eb(var_c56b6ee6272e1ddf);
  }

  return &"ZM_RB_ECHO/PORTAL_TITLE";
}

function private function_231bf14e109835e3(var_c56b6ee6272e1ddf) {
  if(!isDefined(var_c56b6ee6272e1ddf)) {
    return;
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      return "jup_hud_icon_item_aethertool_legendary";
    case #"hash_c7320b84b20ec6ae":
    case #"hash_c7320d84b20ec9d4":
    case #"hash_c7320e84b20ecb67":
    case #"hash_c7321084b20ece8d":
      return "v_ui_icon_pap_white";
    case #"hash_be4e031e7acb7b74":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.var_9797eca6334f344a[var_c56b6ee6272e1ddf.data])) {
        return level.var_9797eca6334f344a[var_c56b6ee6272e1ddf.data];
      }

      return;
    case #"hash_ac7114576080f3cf":
      return "ui_icon_weapon_zm_ww_raygun";
    case #"hash_ab671284a3fc4e3d":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.var_9bcc792067acc484[var_c56b6ee6272e1ddf.data])) {
        return level.var_9bcc792067acc484[var_c56b6ee6272e1ddf.data];
      }

      return;
    case #"hash_17cd1fd5f990f7dd":
      return "sat_ui_icon_zm_large_essence_vial";
    case #"hash_b60679835e82a584":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.var_d1f37df33bd2604f[var_c56b6ee6272e1ddf.data])) {
        return level.var_d1f37df33bd2604f[var_c56b6ee6272e1ddf.data];
      }

      return;
    case #"hash_fdefe402d20f8998":
      return "sat_ui_icon_zm_ammo_cache";
    case #"hash_617c0facb611c9cb":
      return "sat_ui_icon_zm_armor";
    case #"hash_622103c8ad3b11c8":
      return "sat_ui_icon_zm_armor";
    case #"hash_47611497d0263858":
      return function_4d720a46bf323cdd(var_c56b6ee6272e1ddf.data);
    case #"hash_5ce3bd22c7f44be9":
      return "sat_icon_weapon_seasonal_event_ar_category";
    case #"hash_ab10f9c080fe4faf":
      return "sat_icon_weapon_seasonal_event_sm_category";
    case #"hash_bef5ec0b3e197ae":
      return "sat_icon_weapon_seasonal_event_lm_category";
    case #"hash_5cabb722c7c8b5d9":
      return "sat_icon_weapon_seasonal_event_sh_category";
    case #"hash_5cabb922c7c8b8ff":
      return "sat_icon_weapon_seasonal_event_sn_category";
    case #"hash_5cedda22c7fcc855":
      return "sat_icon_weapon_seasonal_event_dm_category";
    case #"hash_5caede22c7cb31d5":
      return "sat_icon_weapon_seasonal_event_pi_category";
    case #"hash_86b11ac21f992552":
      return "sat_icon_weapon_seasonal_event_me_category";
    default:
      return;
  }
}

function private function_4d720a46bf323cdd(var_e085a86afc5b708b) {
  if(!isDefined(var_e085a86afc5b708b)) {
    return;
  }

  foreach(str_perk, var_830326dd5a861cee in level.var_98451248a70b7bb3) {
    if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b) && isDefined(level.var_9bcc792067acc484[str_perk])) {
      return level.var_9bcc792067acc484[str_perk];
    }
  }

  foreach(var_4c506782108851c7, var_830326dd5a861cee in level.var_6c3426d7b2e5e264) {
    if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b) && isDefined(level.var_9797eca6334f344a[var_4c506782108851c7])) {
      return level.var_9797eca6334f344a[var_4c506782108851c7];
    }
  }

  foreach(var_4d1919d5a6c8a229, var_830326dd5a861cee in level.var_151effd1b9580cae) {
    if(arraycontains(var_830326dd5a861cee, var_e085a86afc5b708b) && isDefined(level.var_d1f37df33bd2604f[var_4d1919d5a6c8a229])) {
      return level.var_d1f37df33bd2604f[var_4d1919d5a6c8a229];
    }
  }
}

function private function_6c99d3df7f7b87eb(var_c56b6ee6272e1ddf) {
  if(isDefined(var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a)) {
    switch (var_c56b6ee6272e1ddf.data.var_28b2111b72fc4c8a) {
      case 0:
        return &"ZM_RB_ECHO/PORTAL_TITLE_PAP1";
      case 1:
        return &"ZM_RB_ECHO/PORTAL_TITLE_PAP2";
      case 2:
        return &"ZM_RB_ECHO/PORTAL_TITLE_PAP3";
      case 3:
        return &"ZM_RB_ECHO/PORTAL_TITLE_PAP4";
    }
  }

  return function_a2a459b3b469ad9(var_c56b6ee6272e1ddf.type);
}

function private function_a2a459b3b469ad9(str_type) {
  switch (str_type) {
    case #"hash_5ce3bd22c7f44be9":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_AR";
    case #"hash_ab10f9c080fe4faf":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_SMG";
    case #"hash_bef5ec0b3e197ae":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_LMG";
    case #"hash_5cabb722c7c8b5d9":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_SH";
    case #"hash_5cabb922c7c8b8ff":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_SN";
    case #"hash_5cedda22c7fcc855":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_DM";
    case #"hash_5caede22c7cb31d5":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_PI";
    case #"hash_86b11ac21f992552":
      return &"ZM_RB_ECHO/PORTAL_TITLE_WEAPON_ME";
    default:
      return &"ZM_RB_ECHO/PORTAL_TITLE";
  }
}

function private function_51ebb26584fa97e8(var_c56b6ee6272e1ddf, player = undefined) {
  if(!isDefined(var_c56b6ee6272e1ddf)) {
    return &"ZM_RB_ECHO/REWARD_UNKNOWN";
  }

  switch (var_c56b6ee6272e1ddf.type) {
    case #"hash_4e20f52fe10f267d":
      return &"ZM_RB_ECHO/REWARD_RARITY_UPGRADE";
    case #"hash_c7321084b20ece8d":
      return &"shared_hintstrings/aether_crystal_desc";
    case #"hash_c7320d84b20ec9d4":
      return &"shared_hintstrings/aether_crystal_2_desc";
    case #"hash_c7320e84b20ecb67":
      return &"shared_hintstrings/aether_crystal_3_desc";
    case #"hash_c7320b84b20ec6ae":
      return &"SHARED_HINTSTRINGS/AETHER_CRYSTAL_4_DESC";
    case #"hash_be4e031e7acb7b74":
      var_5a74003d195f2cde = var_c56b6ee6272e1ddf.data;

      if(isDefined(var_5a74003d195f2cde) && isDefined(level.var_3f3e6e7f86bf475a[var_5a74003d195f2cde])) {
        return level.var_3f3e6e7f86bf475a[var_5a74003d195f2cde];
      }

      return &"ZM_RB_ECHO/REWARD_AMMO_MOD";
    case #"hash_ac7114576080f3cf":
      return &"ZM_RB_ECHO/REWARD_WONDER_WEAPON";
    case #"hash_ab671284a3fc4e3d":
      str_perk = var_c56b6ee6272e1ddf.data;

      if(isDefined(player) && isDefined(str_perk)) {
        if(player zombie_perks::function_b8960d650787a048(str_perk)) {
          return &"ZM_RB_ECHO/REWARD_PERK_OWNED";
        }

        if(player zombie_perks::has_perk(str_perk)) {
          return &"ZM_RB_ECHO/REWARD_PERK_MAKE_PERMANENT";
        }
      }

      if(isDefined(str_perk) && isDefined(level.var_4ad95315c22d9719[str_perk])) {
        return level.var_4ad95315c22d9719[str_perk];
      }

      return &"ZM_RB_ECHO/REWARD_PERK";
    case #"hash_17cd1fd5f990f7dd":
      return &"ZM_RB_ECHO/REWARD_ESSENCE";
    case #"hash_b60679835e82a584":
      var_4d1919d5a6c8a229 = var_c56b6ee6272e1ddf.data;

      if(isDefined(var_4d1919d5a6c8a229) && isDefined(level.var_cb67e4cb2ce9c0f8[var_4d1919d5a6c8a229])) {
        return level.var_cb67e4cb2ce9c0f8[var_4d1919d5a6c8a229];
      }

      return &"ZM_RB_ECHO/REWARD_FIELD_UPGRADE";
    case #"hash_fdefe402d20f8998":
      return &"ZM_RB_ECHO/REWARD_LOADOUT_REFILL";
    case #"hash_617c0facb611c9cb":
      return &"ZM_RB_ECHO/REWARD_ARMOR_UPGRADE";
    case #"hash_622103c8ad3b11c8":
      return &"ZM_RB_ECHO/REWARD_GOLDEN_ARMOR";
    case #"hash_47611497d0263858":
      if(isDefined(var_c56b6ee6272e1ddf.data) && isDefined(level.zombie_augments[var_c56b6ee6272e1ddf.data])) {
        return level.zombie_augments[var_c56b6ee6272e1ddf.data].description;
      }

      return &"ZM_RB_ECHO/REWARD_AUGMENT";
    case #"hash_bef5ec0b3e197ae":
    case #"hash_5cabb722c7c8b5d9":
    case #"hash_5cabb922c7c8b8ff":
    case #"hash_5caede22c7cb31d5":
    case #"hash_5ce3bd22c7f44be9":
    case #"hash_5cedda22c7fcc855":
    case #"hash_86b11ac21f992552":
    case #"hash_ab10f9c080fe4faf":
      var_7c7481ec1695f107 = var_c56b6ee6272e1ddf.data.class + "_" + var_c56b6ee6272e1ddf.data.rarity;

      if(isDefined(level.var_1488e4d2a4ace466[var_7c7481ec1695f107])) {
        return level.var_1488e4d2a4ace466[var_7c7481ec1695f107];
      }

      return function_a2a459b3b469ad9(var_c56b6ee6272e1ddf.type);
    default:
      return &"ZM_RB_ECHO/REWARD_UNKNOWN";
  }
}

function private function_f33a503af3b09058() {
  foreach(player in level.players) {
    if(!isalive(player)) {
      continue;
    }

    if(!function_50049dbed5208dcc(player)) {
      continue;
    }

    if(!arraycontains(level.var_2099a31bd7242769, player)) {
      return false;
    }
  }

  return true;
}

function private function_50049dbed5208dcc(player) {
  var_b21381d2422a875e = player getentitynumber();

  foreach(var_599a45c993e5624e in level.echo_portals) {
    if(isDefined(var_599a45c993e5624e.var_bb0ff47788a6c592[var_b21381d2422a875e])) {
      return true;
    }
  }

  return false;
}

function private function_bcdd681e362c1522(player) {
  if(arraycontains(level.var_2099a31bd7242769, player) && !getdvarint(@ "hash_eb4fedb357252325", 0)) {
    return;
  }

  var_1ee5c708ea46e6ec = self.var_2a42a0e0b6c71d62;

  if(!isDefined(var_1ee5c708ea46e6ec)) {
    if(!false) {
      if(getdvarint(@ "hash_446b797b170dee3e", 0)) {
        assert(0, "<dev string:x566>" + "<dev string:x1019>");
        return;
      }

      println("<dev string:x5a6>" + "<dev string:x1019>");
    }

    return;
  }

  if(var_1ee5c708ea46e6ec.var_cca27ca21b2f6053 == 1 && !arraycontains(var_1ee5c708ea46e6ec.var_d7131cd77791a040, player)) {
    return;
  }

  var_9f12c0a56c8cc4c9 = var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()];
  weapon = player getcurrentweapon();

  if(isDefined(var_9f12c0a56c8cc4c9) && (player function_72d0bc62cd2b7569() || !ammo_mod::function_7bbc1db07694f31d(weapon))) {
    if(var_9f12c0a56c8cc4c9.type == "ammo_mod" || var_9f12c0a56c8cc4c9.type == "rarity_upgrade") {
      return;
    }
  }

  if(isDefined(var_9f12c0a56c8cc4c9) && var_9f12c0a56c8cc4c9.type == "rarity_upgrade") {
    var_bc04d89890b0d04d = player function_e86e9a96bffedef9();
    rarity = player item_weapon::function_fb81bd2fe070faa6(weapon);

    if(rarity >= var_bc04d89890b0d04d) {
      return;
    }
  }

  if(isDefined(var_9f12c0a56c8cc4c9) && (var_9f12c0a56c8cc4c9.type == "pap1" || var_9f12c0a56c8cc4c9.type == "pap2" || var_9f12c0a56c8cc4c9.type == "pap3" || var_9f12c0a56c8cc4c9.type == "pap4")) {
    if(!isDefined(weapon) || weapon == level.weaponnone || !player pack_a_punch::can_pap(weapon) || var_9f12c0a56c8cc4c9.data <= player pack_a_punch::get_pap_level(weapon)) {
      return;
    }
  }

  if(isDefined(var_9f12c0a56c8cc4c9) && var_9f12c0a56c8cc4c9.type == "golden_armor" && !player function_698262e196f8aad2()) {
    return;
  }

  level.var_2099a31bd7242769[level.var_2099a31bd7242769.size] = player;

  iprintlnbold("<dev string:xb76>" + player.name + "<dev string:x1057>" + var_1ee5c708ea46e6ec.var_c8ad009b77fe0a2d + "<dev string:x1065>" + level.var_2099a31bd7242769.size + "<dev string:x1068>");

  player setclientomnvar("ui_zm_echo_chose_portal_reward", 1);
  var_9f12c0a56c8cc4c9 = var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()];

  if(!isDefined(var_9f12c0a56c8cc4c9)) {
    return;
  }

  player thread function_3e7d12b2211c0759(var_9f12c0a56c8cc4c9);
}

function private function_3e7d12b2211c0759(var_c56b6ee6272e1ddf) {
  self endon(#"disconnect");
  a_spawns = function_74774640cf9afce4(level.var_9e9366af1da2dc4.var_fe4693541ae50b5c);
  var_f8e5a8644c90272b = arrayrandomize(a_spawns);

  foreach(goal_zone in var_f8e5a8644c90272b) {
    var_3bdd455166e4e8ee = zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, [goal_zone]);

    if(isDefined(var_3bdd455166e4e8ee)) {
      break;
    }
  }

  if(isDefined(var_3bdd455166e4e8ee)) {
    var_1b902f8ffbd61873 = var_3bdd455166e4e8ee.origin;
    var_b5d94448829ca237 = var_3bdd455166e4e8ee.angles ?? (0, 0, 0);
  } else {
    v_destination = level.var_9e9366af1da2dc4.origin;
    n_offset = self getentitynumber() * 48;
    v_right = anglestoright(level.var_9e9366af1da2dc4.angles ?? (0, 0, 0));
    var_7290ca02b21d12bf = v_destination + v_right * n_offset;
    var_1b902f8ffbd61873 = getclosestpointonnavmesh(var_7290ca02b21d12bf, 128);

    if(!isDefined(var_1b902f8ffbd61873)) {
      var_1b902f8ffbd61873 = getclosestpointonnavmesh(v_destination, 128);
    }

    if(!isDefined(var_1b902f8ffbd61873)) {
      var_1b902f8ffbd61873 = v_destination;
    }

    var_b5d94448829ca237 = level.var_9e9366af1da2dc4.angles ?? (0, 0, 0);
  }

  if(self isonladder()) {
    val::set(#"hash_d8530a1b1d84c15b", "ladder", 0);
    var_12574d85e5170df = 1;
    waitframe();
  }

  function_6ab2d29fcf633acd();
  playFX(level._effect["echo_portal_teleport_3p"], self.origin);
  thread zm_fasttravel::function_60628df0e15b562b();
  thread zm_utility::teleport_player(var_1b902f8ffbd61873, var_b5d94448829ca237, "echo_portal_teleport", 0, 1, -1, -1);
  self setclientomnvar("ui_hide_hud", 1);
  wait 5;

  if(level.var_9e9366af1da2dc4.var_fe4693541ae50b5c == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
    self function_d88e8eab88c50c13(1);
  }

  self setclientomnvar("ui_hide_hud", 0);

  if(var_12574d85e5170df) {
    val::set(#"hash_d8530a1b1d84c15b", "ladder", 1);
  }

  self setclientomnvar("ui_zm_echo_portal_timer_vis", 0);
  wait 0.5;

  if(isDefined(var_c56b6ee6272e1ddf)) {
    function_86c3af0191640716(var_c56b6ee6272e1ddf);

    iprintlnbold("<dev string:xba1>" + self.name + "<dev string:x1071>" + function_87774c1028706c4d(var_c56b6ee6272e1ddf));

    wait 4;

    if(level.var_9df5a7fab79cbd5e) {
      self setclientomnvar("ui_zm_echo_portal_timer_vis", 1);
    }
  }

  var_3df86f0b126863ab = self getweaponslistprimaries();

  foreach(weapon in var_3df86f0b126863ab) {
    if(!weapon.ismeleeweapon) {
      self setweaponammoclip(weapon, weapon.clipsize);
    }
  }
}

function private function_2a46d382a4123572() {
  self endon(#"disconnect");
  thread function_b48b27cf80b32416();
  wait 0.3;
  a_spawns = function_74774640cf9afce4(level.var_9e9366af1da2dc4.var_fe4693541ae50b5c);
  var_16c928814e596e1d = utility::array_random(a_spawns);
  var_3bdd455166e4e8ee = zone_manager::function_aeaa8dd788ed9b16(undefined, 0, undefined, [var_16c928814e596e1d]);

  if(isDefined(var_3bdd455166e4e8ee)) {
    var_1b902f8ffbd61873 = var_3bdd455166e4e8ee.origin;
    var_b5d94448829ca237 = var_3bdd455166e4e8ee.angles ?? (0, 0, 0);
  } else {
    v_destination = level.var_9e9366af1da2dc4.origin;
    n_offset = self getentitynumber() * 48;
    v_right = anglestoright(level.var_9e9366af1da2dc4.angles ?? (0, 0, 0));
    var_7290ca02b21d12bf = v_destination + v_right * n_offset;
    var_1b902f8ffbd61873 = getclosestpointonnavmesh(var_7290ca02b21d12bf, 128);

    if(!isDefined(var_1b902f8ffbd61873)) {
      var_1b902f8ffbd61873 = getclosestpointonnavmesh(v_destination, 128);
    }

    if(!isDefined(var_1b902f8ffbd61873)) {
      var_1b902f8ffbd61873 = v_destination;
    }

    var_b5d94448829ca237 = level.var_9e9366af1da2dc4.angles ?? (0, 0, 0);
  }

  playFX(level._effect["echo_portal_teleport_3p"], self.origin);
  thread zm_fasttravel::function_60628df0e15b562b();
  thread zm_utility::teleport_player(var_1b902f8ffbd61873, var_b5d94448829ca237, "echo_portal_teleport", 0, 1, -1, -1);
  wait 5;

  if(level.var_9e9366af1da2dc4.var_fe4693541ae50b5c == level.var_2add2332a4635bbb.var_4aa676077979d1dd) {
    self function_d88e8eab88c50c13(1);
  }
}

function private function_84e3143c6886a4c2() {
  level notify(#"hash_8f1bd629e007334c");

  foreach(var_599a45c993e5624e in level.echo_portals) {
    if(!isDefined(var_599a45c993e5624e)) {
      continue;
    }

    if(isDefined(var_599a45c993e5624e.var_ff74eea8ab924bbb)) {
      var_599a45c993e5624e.var_ff74eea8ab924bbb delete();
    }

    if(var_599a45c993e5624e.var_ea6ac752e9068235) {
      foreach(mdl in var_599a45c993e5624e.var_ea6ac752e9068235) {
        mdl delete();
      }
    }

    if(isDefined(var_599a45c993e5624e.var_1a5d876d83f4dd2c)) {
      foreach(var_b21381d2422a875e, var_57f9cdc3b21185eb in var_599a45c993e5624e.var_1a5d876d83f4dd2c) {
        if(isDefined(var_57f9cdc3b21185eb)) {
          var_57f9cdc3b21185eb delete();
        }
      }
    }

    if(isDefined(var_599a45c993e5624e.var_3caab10004e1d159)) {
      foreach(var_b21381d2422a875e, var_57f9cdc3b21185eb in var_599a45c993e5624e.var_3caab10004e1d159) {
        if(isDefined(var_57f9cdc3b21185eb)) {
          var_57f9cdc3b21185eb delete();
        }
      }
    }

    if(isDefined(var_599a45c993e5624e.var_e6d3c5ae69c7617a)) {
      var_599a45c993e5624e.var_e6d3c5ae69c7617a makeunusable();
      var_599a45c993e5624e.var_e6d3c5ae69c7617a delete();
    }

    if(isDefined(var_599a45c993e5624e.var_6b7d39fbd73b5ae8)) {
      foreach(var_b21381d2422a875e, e_scriptable in var_599a45c993e5624e.var_6b7d39fbd73b5ae8) {
        if(isDefined(e_scriptable)) {
          e_scriptable freescriptable();
        }
      }
    }
  }

  level.echo_portals = [];
}

function private function_8cde626170fb15b0() {
  return true;
}

function private function_3624618e424812c4() {
  iprintlnbold("<dev string:x107c>");

  for(i = 0; i < level.var_f6902967d180948a.size; i++) {
    var_1344b6c6ccd6e526 = level.var_f6902967d180948a[i];
    var_f88478ff8ed3fc7 = "<dev string:x1097>";

    if(isDefined(var_1344b6c6ccd6e526.var_48b7be3f6289b25f)) {
      var_f88478ff8ed3fc7 = "<dev string:x82d>" + var_1344b6c6ccd6e526.var_48b7be3f6289b25f;
    }

    var_d732afcaccef6bc9 = "<dev string:x1097>";

    if(isDefined(var_1344b6c6ccd6e526.var_f023b791f94a8a51)) {
      var_d732afcaccef6bc9 = "<dev string:x82d>" + var_1344b6c6ccd6e526.var_f023b791f94a8a51;
    }

    var_99d4f37580eeacf8 = "<dev string:x82d>";

    if(isDefined(var_1344b6c6ccd6e526.var_28b2111b72fc4c8a)) {
      var_99d4f37580eeacf8 = "<dev string:x109c>" + var_1344b6c6ccd6e526.var_28b2111b72fc4c8a;
    }

    iprintlnbold("<dev string:x10a5>" + i + "<dev string:x10a7>" + var_1344b6c6ccd6e526.type + "<dev string:x10aa>" + var_1344b6c6ccd6e526.weight + "<dev string:x10b6>" + var_d732afcaccef6bc9 + "<dev string:x10c2>" + var_f88478ff8ed3fc7 + var_99d4f37580eeacf8);
  }
}

function private function_de92d726f0a2c888() {
  n_round = level.round_number ?? 1;
  player = level.players[0];
  var_b1f7ccf9a7025db2 = 0;
  iprintlnbold("<dev string:x10c4>" + n_round + "<dev string:x10e1>");

  for(i = 0; i < level.var_f6902967d180948a.size; i++) {
    var_1344b6c6ccd6e526 = level.var_f6902967d180948a[i];
    var_cee3f15d75612646 = function_f50c3a3bfda3f267(var_1344b6c6ccd6e526, n_round);
    var_2aab14866ad0e147 = player function_56c22f196c66c161(var_1344b6c6ccd6e526.type);

    if(var_cee3f15d75612646 && var_2aab14866ad0e147) {
      var_b1f7ccf9a7025db2 += var_1344b6c6ccd6e526.weight;
      iprintlnbold("<dev string:x10a5>" + i + "<dev string:x10a7>" + var_1344b6c6ccd6e526.type + "<dev string:x10aa>" + var_1344b6c6ccd6e526.weight);
    }
  }

  iprintlnbold("<dev string:x10e7>" + var_b1f7ccf9a7025db2);
}

function private function_5a131d883710cae1(n_index, var_a58b9f66285b1c55) {
  if(n_index < 0 || n_index >= level.var_f6902967d180948a.size) {
    iprintlnbold("<dev string:x10f6>" + n_index);
    return;
  }

  var_2688b8471879ea4c = level.var_f6902967d180948a[n_index].weight;
  level.var_f6902967d180948a[n_index].weight = var_a58b9f66285b1c55;
  iprintlnbold("<dev string:x1108>" + level.var_f6902967d180948a[n_index].type + "<dev string:x110d>" + var_2688b8471879ea4c + "<dev string:x946>" + var_a58b9f66285b1c55);
}

function private function_70e6a27634d75ada(n_index, var_79a484f36b0de656) {
  if(n_index < 0 || n_index >= level.var_f6902967d180948a.size) {
    iprintlnbold("<dev string:x10f6>" + n_index);
    return;
  }

  level.var_f6902967d180948a[n_index].var_48b7be3f6289b25f = var_79a484f36b0de656;
  var_5a5a083d1943156c = "<dev string:x1097>";

  if(isDefined(var_79a484f36b0de656)) {
    var_5a5a083d1943156c = "<dev string:x82d>" + var_79a484f36b0de656;
  }

  iprintlnbold("<dev string:x1108>" + level.var_f6902967d180948a[n_index].type + "<dev string:x1117>" + var_5a5a083d1943156c);
}

function private function_20a81b7dbd347e3f() {
  self endon(#"disconnect");
  self endon(#"death");

  for(;;) {
    while(!getdvarint(@ "hash_599f1420bddece94", 0)) {
      wait 0.5;
    }

    setDvar(@ "hash_599f1420bddece94", 0);
    weapon = function_67888fed3455ee18();

    if(!isDefined(weapon) || weapon == level.weaponnone) {
      iprintlnbold("<dev string:x1124>");
      continue;
    }

    item_weapon::function_40e1cbd0e1f47d1a(weapon, 0, 1);
    var_c85f009ecc98752a = item_weapon::function_fb81bd2fe070faa6(weapon);

    if(!isDefined(self.var_e0b80cc615b06c35)) {
      self.var_e0b80cc615b06c35 = [];
    }

    var_328e37b531357293 = self.var_e0b80cc615b06c35["<dev string:x116a>"];
    self.var_e0b80cc615b06c35["<dev string:x116a>"] = 1;
    var_9237c879da7a6520 = self.var_282313ba8fafa8c6;
    self.var_282313ba8fafa8c6 = 1;
    function_ccfdc1c153aef79();
    self.var_282313ba8fafa8c6 = var_9237c879da7a6520;
    self.var_e0b80cc615b06c35["<dev string:x116a>"] = var_328e37b531357293;
    var_c75f5690f78adb45 = item_weapon::function_fb81bd2fe070faa6(weapon);
    iprintlnbold("<dev string:x117c>" + var_c85f009ecc98752a + "<dev string:x946>" + var_c75f5690f78adb45);
  }
}

function private function_d113bbec975d1d13() {
  self endon(#"disconnect");
  self endon(#"death");
  level utility::flag_wait("<dev string:x11b7>");

  while(!getdvarint(@ "hash_eb4fedb357252325", 0)) {
    wait 1;
  }

  zm_round_spawning::function_b1aacaee86092345(1, "<dev string:x11c9>");

  if(isDefined(level.var_4c9111b731176f)) {
    var_e6addf73de340819 = level.var_4c9111b731176f[0];
    var_3e2f7dfa7bb86372 = getclosestpointonnavmesh(var_e6addf73de340819.origin, 128);

    if(!isDefined(var_3e2f7dfa7bb86372)) {
      var_3e2f7dfa7bb86372 = var_e6addf73de340819.origin;
    }

    self setOrigin(var_3e2f7dfa7bb86372);
    self setplayerangles(var_e6addf73de340819.angles);
    wait 0.5;
    iprintlnbold("<dev string:x11d6>");
  } else {
    iprintlnbold("<dev string:x1203>");
  }

  v_origin = self.origin;
  v_forward = anglesToForward(self.angles);
  v_right = anglestoright(self.angles);
  v_angles = self.angles;
  level.var_cdd40897b4d30c96 = v_origin;
  level.var_e1caac2208c2b34c = v_angles;
  var_f9fe83157fb8e5ef = [{
    #type: "<dev string:x1254>"}, {
    #data: 1, #type: "<dev string:x1263>"}, {
    #data: 2, #type: "<dev string:x1268>"}, {
    #data: 3, #type: "<dev string:x126d>"}, {
    #data: 4, #type: "<dev string:x1272>"}, {
    #data: "<dev string:x1285>", #type: "<dev string:x1277>"}, {
    #data: 5000, #type: "<dev string:x1296>"}, {
    #type: "<dev string:x129e>"}, {
    #type: "<dev string:x12ad>"}, {
    #type: "<dev string:x12bb>"}];
  var_f9fe82157fb8e3bc = [{
    #data: {
      #var_28b2111b72fc4c8a: 0, #rarity: 5, #class: "<dev string:x12d2>"}, #type: "<dev string:x12c8>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 0, #rarity: 5, #class: "<dev string:x12e0>"}, #type: "<dev string:x12d5>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 1, #rarity: 5, #class: "<dev string:x12ef>"}, #type: "<dev string:x12e4>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 1, #rarity: 5, #class: "<dev string:x12fd>"}, #type: "<dev string:x12f3>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 2, #rarity: 5, #class: "<dev string:x130a>"}, #type: "<dev string:x1300>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 2, #rarity: 5, #class: "<dev string:x1317>"}, #type: "<dev string:x130d>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 3, #rarity: 5, #class: "<dev string:x1324>"}, #type: "<dev string:x131a>"}, {
    #data: {
      #var_28b2111b72fc4c8a: 3, #rarity: 5, #class: "<dev string:x1334>"}, #type: "<dev string:x1327>"}];
  var_f9fe85157fb8ea55 = [{
    #data: "<dev string:x133c>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x1350>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x1366>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x137a>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x138d>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x13a0>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x13bb>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x13d3>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x13e9>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x13ff>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x140f>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x141f>", #type: "<dev string:x1337>"}, {
    #data: "<dev string:x142f>", #type: "<dev string:x1337>"}];
  var_f9fe80157fb8df56 = [{
    #data: "<dev string:x1448>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x1451>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x145c>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x1465>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x1470>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x147c>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x1485>", #type: "<dev string:x143f>"}, {
    #data: "<dev string:x1492>", #type: "<dev string:x143f>"}];
  var_f9fe81157fb8e189 = [{
    #data: "<dev string:x14ad>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x14c1>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x14d3>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x14e8>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x14fa>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x150d>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x151f>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x1530>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x1541>", #type: "<dev string:x149f>"}, {
    #data: "<dev string:x1554>", #type: "<dev string:x149f>"}];
  var_f9fe7e157fb8daf0 = [];

  foreach(var_e085a86afc5b708b in level.var_98451248a70b7bb3["<dev string:x133c>"]) {
    var_f9fe7e157fb8daf0[var_f9fe7e157fb8daf0.size] = {
      #data: var_e085a86afc5b708b, #type: "<dev string:x1564>"};
  }

  foreach(var_e085a86afc5b708b in level.var_98451248a70b7bb3["<dev string:x137a>"]) {
    var_f9fe7e157fb8daf0[var_f9fe7e157fb8daf0.size] = {
      #data: var_e085a86afc5b708b, #type: "<dev string:x1564>"};
  }

  foreach(var_e085a86afc5b708b in level.var_6c3426d7b2e5e264["<dev string:x1465>"]) {
    var_f9fe7e157fb8daf0[var_f9fe7e157fb8daf0.size] = {
      #data: var_e085a86afc5b708b, #type: "<dev string:x1564>"};
  }

  var_f9fe7f157fb8dd23 = [];

  foreach(var_e085a86afc5b708b in level.var_98451248a70b7bb3["<dev string:x142f>"]) {
    var_f9fe7f157fb8dd23[var_f9fe7f157fb8dd23.size] = {
      #data: var_e085a86afc5b708b, #type: "<dev string:x1564>"};
  }

  var_f9fe8c157fb8f9ba = function_a90c5330e4b4abdc();
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 200, var_f9fe85157fb8ea55);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 400, var_f9fe82157fb8e3bc);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 600, var_f9fe83157fb8e5ef);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 800, var_f9fe80157fb8df56);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 1000, var_f9fe81157fb8e189);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 1200, var_f9fe7e157fb8daf0);
  function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 1400, var_f9fe7f157fb8dd23);

  if(isDefined(var_f9fe8c157fb8f9ba) && var_f9fe8c157fb8f9ba.size) {
    function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, 1600, var_f9fe8c157fb8f9ba);
  }

  var_32d5f1a13dec853 = 0;

  if(isDefined(var_f9fe8c157fb8f9ba)) {
    var_32d5f1a13dec853 = var_f9fe8c157fb8f9ba.size;
  }

  iprintlnbold("<dev string:x156c>" + var_f9fe85157fb8ea55.size + var_f9fe82157fb8e3bc.size + var_f9fe83157fb8e5ef.size + var_f9fe80157fb8df56.size + var_f9fe81157fb8e189.size + var_f9fe7e157fb8daf0.size + var_f9fe7f157fb8dd23.size + var_32d5f1a13dec853 + "<dev string:x1589>");
}

function private function_bde527fb9fad60c5(v_origin, v_forward, v_right, v_angles, var_c62baead69d3a7d3, var_47cc2962d774a662) {
  var_743f0771541f85d0 = (var_47cc2962d774a662.size - 1) * 0.5;
  var_1264ec0f1e7016c1 = v_origin + v_forward * var_c62baead69d3a7d3;

  for(i = 0; i < var_47cc2962d774a662.size; i++) {
    v_pos = var_1264ec0f1e7016c1 + v_right * (i - var_743f0771541f85d0) * 150;
    var_c1f88f1b737563be = getclosestpointonnavmesh(v_pos, 128);

    if(!isDefined(var_c1f88f1b737563be)) {
      var_c1f88f1b737563be = utility::drop_to_ground(v_pos);

      if(!isDefined(var_c1f88f1b737563be)) {
        var_c1f88f1b737563be = v_pos;
      }
    }

    level thread function_cbcaac06867ffaff(var_c1f88f1b737563be, v_angles, var_47cc2962d774a662[i]);
    wait 0.05;
  }
}

function private function_cbcaac06867ffaff(v_origin, v_angles, var_c56b6ee6272e1ddf) {
  v_spawn_origin = v_origin + (0, 0, 0);
  var_2e2af39291ce962e = v_origin + (0, 0, 24);
  var_7c170ceae0649b57 = [#"teamselect", level.players[0] getentitynumber()];
  var_1ee5c708ea46e6ec = spawnscriptable("<dev string:x15cb>", v_spawn_origin, v_angles, undefined, var_7c170ceae0649b57);

  if(!isDefined(var_1ee5c708ea46e6ec)) {
    iprintlnbold("<dev string:x15ee>" + var_c56b6ee6272e1ddf.type);
    return;
  }

  waitframe();
  var_1ee5c708ea46e6ec setscriptablepartstate("<dev string:x1632>", "<dev string:x1637>");
  var_46ab8ae5cd900db7 = function_99c679ed8d8117ea(var_c56b6ee6272e1ddf);
  var_1ee5c708ea46e6ec setscriptablepartstate("<dev string:x163f>", var_46ab8ae5cd900db7);
  function_6373aa10b19ac19c(var_1ee5c708ea46e6ec, var_c56b6ee6272e1ddf);
  var_1ee5c708ea46e6ec.var_bb0ff47788a6c592 = [];
  var_1ee5c708ea46e6ec.var_1a5d876d83f4dd2c = [];
  var_1ee5c708ea46e6ec.var_3caab10004e1d159 = [];

  foreach(player in level.players) {
    var_1ee5c708ea46e6ec.var_bb0ff47788a6c592[player getentitynumber()] = var_c56b6ee6272e1ddf;
  }

  var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a = interaction::register_interact(var_2e2af39291ce962e, 72, &function_ec7c42150592d4a6, &function_b702886416f76ab7);

  if(isDefined(var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a)) {
    var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a.var_2a42a0e0b6c71d62 = var_1ee5c708ea46e6ec;
    var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a sethintonobstruction("<dev string:x1644>");
  }

  if(!isDefined(level.var_b32f6e083bef2dbb)) {
    level.var_b32f6e083bef2dbb = [];
  }

  level.var_b32f6e083bef2dbb[level.var_b32f6e083bef2dbb.size] = var_1ee5c708ea46e6ec;

  foreach(player in level.players) {
    function_691830097f91298a(var_1ee5c708ea46e6ec, var_c56b6ee6272e1ddf, player);
  }
}

function private function_385f92351045b5e4() {
  if(!isDefined(level.var_b32f6e083bef2dbb) || !level.var_b32f6e083bef2dbb.size) {
    return;
  }

  level notify(#"hash_8f1bd629e007334c");

  foreach(var_1ee5c708ea46e6ec in level.var_b32f6e083bef2dbb) {
    if(!isDefined(var_1ee5c708ea46e6ec)) {
      continue;
    }

    if(isDefined(var_1ee5c708ea46e6ec.var_ea6ac752e9068235)) {
      foreach(mdl in var_1ee5c708ea46e6ec.var_ea6ac752e9068235) {
        if(isDefined(mdl)) {
          mdl delete();
        }
      }
    }

    if(isDefined(var_1ee5c708ea46e6ec.var_1a5d876d83f4dd2c)) {
      foreach(var_b21381d2422a875e, var_57f9cdc3b21185eb in var_1ee5c708ea46e6ec.var_1a5d876d83f4dd2c) {
        if(isDefined(var_57f9cdc3b21185eb)) {
          var_57f9cdc3b21185eb delete();
        }
      }
    }

    if(isDefined(var_1ee5c708ea46e6ec.var_3caab10004e1d159)) {
      foreach(var_b21381d2422a875e, var_57f9cdc3b21185eb in var_1ee5c708ea46e6ec.var_3caab10004e1d159) {
        if(isDefined(var_57f9cdc3b21185eb)) {
          var_57f9cdc3b21185eb delete();
        }
      }
    }

    if(isDefined(var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a)) {
      var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a makeunusable();
      var_1ee5c708ea46e6ec.var_e6d3c5ae69c7617a delete();
    }

    var_1ee5c708ea46e6ec freescriptable();
  }

  level.var_b32f6e083bef2dbb = [];
}

function private function_ec7c42150592d4a6(player) {
  if(!isDefined(level.var_cdd40897b4d30c96)) {
    return;
  }

  level.var_9e9366af1da2dc4 = {
    #var_fe4693541ae50b5c: level.var_2add2332a4635bbb.var_4aa676077979d1dd, #angles: level.var_e1caac2208c2b34c, #origin: level.var_cdd40897b4d30c96
  };
  function_bcdd681e362c1522(player);
}

function private function_b702886416f76ab7(interact, player) {
  return function_ac5b2169d9134fb(interact, player, 1);
}

function private function_aac14197b12f159f() {
  level endon(#"game_ended");
  var_847eaff419cc4848 = 0;

  while(true) {
    var_a77fb29e155c69b0 = getdvarint(@ "hash_5543e76325a0516d", 0);

    if(var_a77fb29e155c69b0 == 1 && !var_847eaff419cc4848) {
      var_847eaff419cc4848 = 1;
      iprintlnbold("<dev string:x1649>");
      function_725a65a77daacfac(undefined);
    } else if(var_a77fb29e155c69b0 == 0 && var_847eaff419cc4848) {
      var_847eaff419cc4848 = 0;
      iprintlnbold("<dev string:x1682>");
    }

    wait 0.1;
  }
}

function private function_8e780e0a9a12304d() {
  level endon(#"game_ended");
  level utility::flag_wait("<dev string:x11b7>");

  while(true) {
    level waittill(#"on_round_start");

    if(!getdvarint(@ "hash_870522f179f53d2a", 0)) {
      continue;
    }

    iprintlnbold("<dev string:x16ae>" + 5 + "<dev string:x16da>");
    wait 5;

    if(!getdvarint(@ "hash_870522f179f53d2a", 0)) {
      continue;
    }

    iprintlnbold("<dev string:x16df>");
    zm_round_logic::function_895fdc21ab019efe();
    zm_utility::function_d65026d5f7ec85db();
  }
}

function private function_e0caf6c024281bbb() {
  devgui::function_9082edeb5db93280("<dev string:x1711>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x171a>", "<dev string:x172c>", &function_1bcf6538fbafa870);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1743>", "<dev string:x175e>", &function_9f364e7e5d164d2e);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x177e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x178a>", "<dev string:x17a3>", &function_96fb8429321b1aa3);

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    devgui::function_cd4e263c1f3018ae("<dev string:x17bc>" + var_5dc3a271f3cb3d31.key, "<dev string:x17d2>" + var_5dc3a271f3cb3d31.key, &function_8700275375ca8abc);
  }

  devgui::function_77df7fe7dd273e10();
}

function private function_96fb8429321b1aa3() {
  if(!isPlayer(level.player)) {
    iprintlnbold("<dev string:x17e6>");
    return;
  }

  function_9d160b85ae107fc3(level.player);
}

function private function_8700275375ca8abc(params) {
  if(!isPlayer(level.player)) {
    iprintlnbold("<dev string:x17e6>");
    return;
  }

  if(!isDefined(params) || !params.size) {
    iprintlnbold("<dev string:x1819>");
    return;
  }

  var_9dd3a6b01b6e901b = params[0];

  foreach(var_5dc3a271f3cb3d31 in level.var_d0ac5374bbc2b3a0) {
    if(var_5dc3a271f3cb3d31.key == var_9dd3a6b01b6e901b) {
      function_5495d51c70af0e5c(level.player, var_5dc3a271f3cb3d31.achievement_id);
      return;
    }
  }

  iprintlnbold("<dev string:x1858>" + var_9dd3a6b01b6e901b + "<dev string:x64>");
}

function private function_c7309dfde1183ed5() {
  level endon(#"game_ended");

  if(level.players.size != 1 || !isPlayer(level.player)) {
    iprintlnbold("<dev string:x1893>");
    return;
  }

  player = level.player;
  iprintlnbold("<dev string:x18ea>");

  foreach(var_afa92bee7b5e900f in level.var_7b14f8737692b012) {
    var_fe4693541ae50b5c = var_afa92bee7b5e900f[0].var_fe4693541ae50b5c;
    var_cde175dea7d94dc4 = function_126347a9a48eab91(var_fe4693541ae50b5c);
    assert(isDefined(var_cde175dea7d94dc4), "<dev string:x44f>" + var_fe4693541ae50b5c + "<dev string:x1930>");
    assert(var_cde175dea7d94dc4.size == 4, "<dev string:x44f>" + var_fe4693541ae50b5c + "<dev string:x468>" + var_cde175dea7d94dc4.size + "<dev string:x1956>" + 4);

    foreach(var_9c0d5a3999bed0cf, s_spawn in var_cde175dea7d94dc4) {
      assert(isDefined(s_spawn.origin) && isDefined(s_spawn.angles), "<dev string:x44f>" + var_fe4693541ae50b5c + "<dev string:x1976>" + var_9c0d5a3999bed0cf);
    }

    iprintlnbold("<dev string:x19a4>" + var_fe4693541ae50b5c + "<dev string:x19ce>");

    foreach(var_9c0d5a3999bed0cf, s_spawn in var_cde175dea7d94dc4) {
      if(!isalive(player)) {
        iprintlnbold("<dev string:x19f5>");
        return;
      }

      iprintlnbold("<dev string:x1a4e>" + var_fe4693541ae50b5c + "<dev string:x1a75>" + var_9c0d5a3999bed0cf + "<dev string:x1a7f>" + s_spawn.origin + "<dev string:x1a84>");
      player thread function_b48b27cf80b32416();
      wait 0.3;
      player thread function_5287eb22e064817b(s_spawn.origin, s_spawn.angles);
      iprintlnbold("<dev string:x1a9a>" + var_9c0d5a3999bed0cf + "<dev string:x1ad0>");
      level thread function_c6c481ea6df57566();
      level utility::waittill_any_timeout(20, "<dev string:x1ae9>");
      level notify(#"hash_e95d9d35e89721a0");
    }
  }

  iprintlnbold("<dev string:x1b02>");
}

function private function_c6c481ea6df57566() {
  level endon(#"game_ended");
  level endon(#"hash_e95d9d35e89721a0");

  while(true) {
    foreach(player in level.players) {
      if(isalive(player) && (player useButtonPressed() || player attackButtonPressed())) {
        iprintlnbold("<dev string:x1b60>");
        level notify(#"hash_587e7b6c30276edf");
        return;
      }
    }

    waitframe();
  }
}

function private function_9f364e7e5d164d2e() {
  level thread function_c7309dfde1183ed5();
}

function private function_1bcf6538fbafa870() {
  level endon(#"game_ended");
  var_272915a5526bc115 = level.var_ff633893b6fa75c3.var_272915a5526bc115;

  if(!var_272915a5526bc115.size) {
    iprintlnbold("<dev string:x1b95>");
    return;
  }

  var_24045e34f2b548a3 = var_272915a5526bc115[0];
  var_a1d3d44e0fc6f1a9 = var_24045e34f2b548a3 - 1;
  iprintlnbold("<dev string:x1bd2>" + var_a1d3d44e0fc6f1a9 + "<dev string:x1bf4>" + var_24045e34f2b548a3 + "<dev string:x1bff>");
  zm_round_logic::function_68bdb49c82c0f892(var_a1d3d44e0fc6f1a9);
  level waittill(#"on_round_start");
  iprintlnbold("<dev string:x1c04>" + var_a1d3d44e0fc6f1a9 + "<dev string:x1c1a>");
  wait 1;
  zm_round_logic::function_895fdc21ab019efe();
  zm_utility::function_d65026d5f7ec85db();
  iprintlnbold("<dev string:x1c36>" + var_24045e34f2b548a3 + "<dev string:x1c61>");
}

function private function_84e945a31804e3ad() {
  level endon(#"game_ended");
  level utility::flag_wait("content_manager_initialized");
  level utility::flag_wait("arsenal_ready");
  var_fd76c2153d0b8db1 = content_manager::function_39a34be7399d0a05("arsenal");

  if(isDefined(var_fd76c2153d0b8db1) && var_fd76c2153d0b8db1.size > 0) {
    foreach(var_dbc63e0dd801ae66 in var_fd76c2153d0b8db1) {
      if(isDefined(var_dbc63e0dd801ae66.var_ed56d91af64d44bc)) {
        var_dbc63e0dd801ae66.var_ed56d91af64d44bc utility::ent_flag_wait("minimap_floor_setup_complete");
        var_dbc63e0dd801ae66.var_ed56d91af64d44bc thread function_dae72b8886a70018();
      }
    }
  }

  level thread utility::callsharedfunc(#"hash_b40a9d0e3ded2b0f", #"hash_cce3eee982ef66e2");
  var_4d2c2ec242217444 = content_manager::function_39a34be7399d0a05("crafting_table");
  var_1a531c3f3baa1c2 = [];

  foreach(crafting_table in var_4d2c2ec242217444) {
    if(crafting_table.script_gameobjectname && !issubstr(level.gametype, crafting_table.script_gameobjectname)) {
      var_1a531c3f3baa1c2[var_1a531c3f3baa1c2.size] = crafting_table;
    }
  }

  var_4d2c2ec242217444 = arrayremove(var_4d2c2ec242217444, var_1a531c3f3baa1c2);

  if(isDefined(var_4d2c2ec242217444) && var_4d2c2ec242217444.size > 0) {
    content_manager::function_dfa95bc1980d594(var_4d2c2ec242217444, "crafting_table");

    foreach(var_dbc63e0dd801ae66 in var_4d2c2ec242217444) {
      if(isDefined(var_dbc63e0dd801ae66.var_7fac639c5e7fd54)) {
        var_dbc63e0dd801ae66.var_7fac639c5e7fd54 utility::ent_flag_wait("minimap_floor_setup_complete");
        var_dbc63e0dd801ae66.var_7fac639c5e7fd54 thread function_dae72b8886a70018();
      }
    }
  }

  var_298fe7dcdb17fe4f = content_manager::function_39a34be7399d0a05("perk_machine");

  if(isDefined(var_298fe7dcdb17fe4f) && var_298fe7dcdb17fe4f.size > 0) {
    content_manager::function_dfa95bc1980d594(var_298fe7dcdb17fe4f, "perk_machine");

    foreach(var_dbc63e0dd801ae66 in var_298fe7dcdb17fe4f) {
      if(isDefined(var_dbc63e0dd801ae66.var_b69810c6c14b1634)) {
        var_dbc63e0dd801ae66.var_b69810c6c14b1634 thread function_dae72b8886a70018();
      }
    }
  }

  if(isDefined(level.var_5e4c2eee8a74dff0)) {
    foreach(var_c0a89f990cafaa0c in level.var_5e4c2eee8a74dff0) {
      if(isDefined(var_c0a89f990cafaa0c.interact)) {
        var_c0a89f990cafaa0c.interact makeunusable();
      }
    }
  }

  function_afcd3bffccd8de44();
  function_8936108ec9dfe4f9();
  var_843356cf4044d5 = level.var_2add2332a4635bbb.var_83677ce04289f250;

  if(isDefined(var_843356cf4044d5)) {
    level utility::flag_wait(var_843356cf4044d5);
  }

  if(isDefined(level.var_2add2332a4635bbb.var_b6f7856c65e288f9)) {
    level thread[[level.var_2add2332a4635bbb.var_b6f7856c65e288f9]]();
  }
}

function private function_8936108ec9dfe4f9() {
  if(!isDefined(level.var_f301c0b95ea728e2)) {
    return;
  }

  foreach(var_ff879b2ba2ca991c in level.var_f301c0b95ea728e2) {
    if(!isDefined(var_ff879b2ba2ca991c.var_2ef127ef5e8d76fc)) {
      continue;
    }

    var_ff879b2ba2ca991c.var_2ef127ef5e8d76fc = undefined;

    if(isDefined(var_ff879b2ba2ca991c.var_8cb293bbcf96b67)) {
      foreach(var_2b90838a040513bb in var_ff879b2ba2ca991c.var_8cb293bbcf96b67) {
        if(isDefined(var_2b90838a040513bb.interact)) {
          var_2b90838a040513bb.interact.state = "buyable";
        }

        if(isDefined(var_2b90838a040513bb.var_8622ed559ae149a4)) {
          var_2b90838a040513bb.var_8622ed559ae149a4 setscriptablepartstate("base", "ready");
        }
      }
    }

    if(isDefined(var_ff879b2ba2ca991c.var_243a1acc47edb76)) {
      foreach(var_bcd2663b0711c8dc in var_ff879b2ba2ca991c.var_243a1acc47edb76) {
        if(isDefined(var_bcd2663b0711c8dc.var_7aec9808165fa725)) {
          var_bcd2663b0711c8dc.var_7aec9808165fa725 setscriptablepartstate("base", "ready");
        }
      }
    }
  }
}

function private function_afcd3bffccd8de44() {
  if(!isDefined(level.var_29dee4dd5bc6e9a0)) {
    return;
  }

  level.var_96d4f8dc0c3cfea3 = 1;

  foreach(var_47aa52fbfb03fb03 in level.var_29dee4dd5bc6e9a0) {
    if(isDefined(var_47aa52fbfb03fb03.scriptable)) {
      var_47aa52fbfb03fb03.scriptable setscriptablepartstate("light", "offline");
      var_47aa52fbfb03fb03.scriptable setscriptablepartstate("left_monitor", "offline");
      var_47aa52fbfb03fb03.scriptable setscriptablepartstate("right_monitor", "offline");
      var_47aa52fbfb03fb03.scriptable setscriptablepartstate("ping", "off");
      var_47aa52fbfb03fb03.scriptable thread function_dae72b8886a70018();
    }

    if(isDefined(var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb)) {
      var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb setscriptablepartstate("left_arrow", "offline");
      var_47aa52fbfb03fb03.var_b98d4f775e8ad6cb setscriptablepartstate("right_arrow", "offline");
    }

    if(isDefined(var_47aa52fbfb03fb03.var_daa3d3ee44cd3aae)) {
      var_47aa52fbfb03fb03.var_daa3d3ee44cd3aae setscriptablepartstate("light", "no_power");
      var_47aa52fbfb03fb03.var_daa3d3ee44cd3aae setscriptablepartstate("ping", "off");
    }
  }
}

function function_dae72b8886a70018() {
  if(!self isscriptable() && !self isscriptableinstance()) {
    return;
  }

  if(!self getscriptablehaspart("icon")) {
    return;
  }

  utility::ent_flag_wait("minimap_floor_setup_complete");
  self setscriptablepartstate("icon", "idle");
}