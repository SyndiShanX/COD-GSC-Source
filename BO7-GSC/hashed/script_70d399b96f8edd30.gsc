/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_70d399b96f8edd30.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_2b51dca51198db31;
#using script_2bf5529af94c9a0;
#using script_33e3590e7eb028f3;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_56e2519a4d33f9a2;
#using script_596b87215f1ff115;
#using script_6549c4611bbb9960;
#using script_7b1e082b2533e255;
#using script_86dd12fbdc320b2;
#using script_f7ccad482b72676;
#using scripts\common\anim;
#using scripts\common\callbacks;
#using scripts\common\killstreaks\killstreak_shared;
#using scripts\common\scene;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_omnvar_utility;
#using scripts\mp\hostmigration;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;

#namespace gunship;

function init() {
  bundle = level.streakglobals.streakbundles["gunship"];

  if(!isDefined(bundle)) {
    return;
  }

  gunship_mp::init();
  level thread function_e58f6b5192e25a38();
  level function_f256ea7bb93ee165();
  level callback::add(#"player_death", &onplayerdeath);

  setdevdvarifuninitialized(@ "hash_fa402c92e4148a39", level.gunshipsettings.gunship_lifetime);
  setdevdvarifuninitialized(@ "hash_f49f4fd233809e37", 0);
  setdevdvarifuninitialized(@ "hash_a59a7da9fa17c00", 0);
  setdevdvarifuninitialized(@ "hash_cc9d9505b48bc357", 0);
  setdevdvarifuninitialized(@ "hash_302d41b2b6f9d002", 0);
  setdevdvarifuninitialized(@ "hash_9a9f1499825922aa", 0);
  setdevdvarifuninitialized(@ "scr_debug_gunship", 0);
  setdevdvarifuninitialized(@ "hash_55b253d027368418", 1);
  setdevdvarifuninitialized(@ "hash_9852a22e959385f5", 0);
  setdevdvarifuninitialized(@ "hash_1fa8dffa69ff4ed8", 0);
  setdevdvarifuninitialized(@ "hash_ed9c0ec25e8ecdc8", 0);
  setdevdvarifuninitialized(@ "hash_89d68c6d998d0ebb", 0);
  setdevdvarifuninitialized(@ "hash_59c03db485d3a0fd", 0);
  setdevdvarifuninitialized(@ "hash_e7993fd91f348e3b", 0);
  setdevdvarifuninitialized(@ "hash_923725d8ac07cbfd", 0);
  setdevdvarifuninitialized(@ "hash_ecd4b3e4e39d1b72", 0);
  setdevdvarifuninitialized(@ "hash_44b03914771df268", 0);

  level function_9bd1480a49c1638b();
  level initanims();
  level initvo();
  level initfx();
  level function_8f73f88b26913bc1();
  thread function_3253e5cb864786e8();
  utility::registersharedfunc(#"gunship", #"dronegun_emp", &function_67317c05031f7cd);
}

function private weapongivengunship(streakinfo) {
  return true;
}

function private function_e58f6b5192e25a38() {
  level endon(#"game_ended");
  utility::flag_wait("onStartGameTypeFinished");

  if(isDefined(level.mapcenter)) {
    level.var_98dbb41900a1c266 = level.mapcenter;
    return;
  }

  level.var_98dbb41900a1c266 = (0, 0, 0);
}

function private function_f256ea7bb93ee165() {
  level.gunshipsettings = {};
  level.gunshipsettings.bundle = level.streakglobals.streakbundles["gunship"];
  level.gunshipsettings.streakname = "gunship";
  bundle = level.gunshipsettings.bundle;
  level.gunship_speed["move"] = bundle.gunship_movespeed ?? 250;
  level.gunship_speed["rotate"] = bundle.var_5a39d5c65a452803 ?? 120;
  level.gunshipsettings.gunshipweaponname = bundle.deployweaponname ?? "ks_remote_gunship_mp";
  level.gunshipsettings.var_fc63eab9f4ceecb4 = bundle.var_fb20540c7689647f ?? 3;
  level.gunshipsettings.var_5e9719bd45e14a53 = bundle.var_5e9719bd45e14a53;
  level.gunshipsettings.var_830820d791a6783a = bundle.var_830820d791a6783a;
  level.gunshipsettings.var_afaeffc7324f7236 = bundle.var_afaeffc7324f7236;
  level.gunshipsettings.var_3edfb285d2efa861 = bundle.var_3edfb285d2efa861 ?? "gunship_25mm_mp";
  level.gunshipsettings.var_8969fe590c36e582 = bundle.var_8969fe590c36e582 ?? "gunship_40mm_mp";
  level.gunshipsettings.var_dd4272f777baf396 = bundle.var_dd4272f777baf396 ?? "gunship_hellfire_mp";
  level.gunshipsettings.var_152ac6848697d05d = bundle.gunship_intromodel ?? "veh9_mil_air_gunship";
  level.gunshipsettings.var_8625e7a185efd6a9 = bundle.var_2a731994aaaece1e ?? "veh9_mil_air_gunship_small";
  level.gunshipsettings.var_1b10f71d7a437fb6 = bundle.var_91b7bccce883a863 ?? "ks_gunship_mp_mesh";
  level.gunshipsettings.var_c47e9ebf69d1024c = bundle.var_2439d410fc37c529 ?? "ks_gunship_mp";
  level.gunshipsettings.gunshiphealth = bundle.maxhealth ?? 1000;
  level.gunshipsettings.gunship_lifetime = bundle.gunship_lifetime ?? 45;
  level.gunshipsettings.var_3704670b1d6e922d = bundle.var_3704670b1d6e922d ?? 2;
  level.gunshipsettings.var_da5345e316d69de5 = bundle.var_da5345e316d69de5 ?? 15;
  level.gunshipsettings.var_7dae8eac0f4e2c4d = bundle.var_7dae8eac0f4e2c4d ?? 3;
  level.gunshipsettings.var_af7b727c426a923e = bundle.var_af7b727c426a923e ?? 750;
  level.gunshipsettings.var_7063645f39c4e8a9 = bundle.var_7063645f39c4e8a9 ?? 500;
  level.gunshipsettings.var_268c9e4d27c54be8 = bundle.var_268c9e4d27c54be8 ?? 250;
  level.gunshipsettings.var_2a3a48b766451677 = bundle.var_2a3a48b766451677 ?? 0.33;
  level.gunshipsettings.var_86e7453202e9136e = bundle.var_9b389ea300afc528 ?? "maaws_reticle_tracking";
  level.gunshipsettings.var_32cf511b535edae2 = bundle.var_f7066422a0a10d20 ?? "ac130_25mm_fire";
  level.gunshipsettings.var_9e3f4922db98b423 = bundle.var_92335b86cfbf1a9 ?? "maaws_reticle_locked";
  level.gunshipsettings.var_581289a0c3b74aa9 = bundle.var_c43106544e0858a3 ?? "ac130_25mm_fire";
  level.gunshipsettings.var_3f42768381334bfa = istrue(bundle.var_3f42768381334bfa);
  level.gunshipsettings.var_1f29af48422f9483 = bundle.var_3d9c853ae933bdc7 && isDefined(level.gunshipsettings.var_afaeffc7324f7236) && isDefined(level.gunshipsettings.var_830820d791a6783a) && isDefined(level.gunshipsettings.var_5e9719bd45e14a53);
  level.gunshipsettings.var_37213baa31c85bcc = istrue(bundle.var_530aae406c1a6a84);
  level.gunshipsettings.var_d3375d11c0ccfdde = istrue(bundle.var_d9cde7c4561c22d);
  level.gunshipsettings.var_f6dc45b7d0c693ea = isDefined(bundle.var_24bdaa7fb61065e8);
  level.gunshipsettings.var_98db2718a76c31fb = bundle.var_24bdaa7fb61065e8;
  level.gunshipsettings.var_b625d3773a2c5a1b = istrue(bundle.var_126c707249182207);
  level.gunshipsettings.var_190c63df5f5371f0 = bundle.var_e1e9444027b8aa61 ?? 0.15;
  level.gunshipsettings.var_6f3e461922ca6886 = bundle.var_de82d1631f99b23d ?? 0.15;
  level.gunshipsettings.var_5f7f3fa06b25e3e1 = bundle.var_98a79fb63b1323bc ?? 0.25;
  level.gunshipsettings.var_1d543c4b5a8c5abd = bundle.var_93de0d62a7d954f2 ?? 0.2;
  level.gunshipsettings.var_dfed95600552872 = bundle.var_48a027ed68400bd ?? 0.2;
  level.gunshipsettings.var_72a49deb1d4ec8f0 = bundle.var_e9111b7c6d57cac9 ?? 1;
  level.gunshipsettings.var_281a6e7f3d0c6719 = bundle.var_8de716ed336c51e ?? 0.125;
  level.gunshipsettings.var_50c6d899745b6485 = bundle.var_ee4d3eb962d8488c ?? 0.5;
  level.gunshipsettings.var_92ca6bfce725bc61 = bundle.var_92ca6bfce725bc61 ?? 0.1;
  level.gunshipsettings.var_4803b04008a3b83d = bundle.var_4803b04008a3b83d ?? 0.5;
  level.gunshipsettings.var_573e81858665c43e = bundle.var_3e8c3cc808a26a23 ?? 0.25;
  level.gunshipsettings.var_6934dc1897daba2c = bundle.var_32122fba6797426f ?? 2;
  level.gunshipsettings.var_59bd70f71e98149 = bundle.var_e9cd76f125370a8a ?? -2;
  level.gunshipsettings.var_15b893825838499f = bundle.var_3e3a1c4b2bbcfcb7 ?? 1;
  level.gunshipsettings.var_2cc09ae2dee32ec4 = bundle.var_9f898ebe6e8aba1c ?? 1;
  level.gunshipsettings.var_e657fae18cf76e0 = bundle.var_924a01a18c7945a4 ?? 1;
  level.gunshipsettings.var_2ecb46e24fe87e6d = bundle.var_34f5bb83deaf41e9 ?? 0;
  level.gunshipsettings.var_986adc36e6ac981b = !level.gunshipsettings.var_2ecb46e24fe87e6d;
  level.gunshipsettings.var_7d98054b482fa45c = bundle.var_2e5bfcf74c419f88 ?? 0;
  level.gunshipsettings.var_e41d5294c7366ac8 = istrue(bundle.var_e41d5294c7366ac8);
  level.var_6b27ab061f7b8da9 = makeweapon(level.gunshipsettings.gunshipweaponname);
  level.physicssphereradius[level.gunshipsettings.var_3edfb285d2efa861] = bundle.var_1fbe2905dedd25eb ?? 60;
  level.physicssphereradius[level.gunshipsettings.var_8969fe590c36e582] = bundle.var_f6227ee61bc62732 ?? 600;
  level.physicssphereradius[level.gunshipsettings.var_dd4272f777baf396] = bundle.var_97375da621d3e786 ?? 1000;
  level.physicssphereforce[level.gunshipsettings.var_3edfb285d2efa861] = bundle.var_2f06cc2092dba80c ?? 0;
  level.physicssphereforce[level.gunshipsettings.var_8969fe590c36e582] = bundle.var_e83a04b986f077f ?? 3;
  level.physicssphereforce[level.gunshipsettings.var_dd4272f777baf396] = bundle.var_76875f7dbaa43f33 ?? 6;
  level.weaponreloadtime[level.gunshipsettings.var_3edfb285d2efa861] = bundle.var_1890e39fd6f7cb8c ?? 2;
  level.weaponreloadtime[level.gunshipsettings.var_8969fe590c36e582] = bundle.var_88e5faf537fee7a7 ?? 4;
  level.weaponreloadtime[level.gunshipsettings.var_dd4272f777baf396] = bundle.var_f44e93f0ab3ecf06 ?? 6;
  level.gunshipsettings.var_844ddb347844ae3c = bundle.var_c220a3a2930b697f ?? "vfx_iw8_mp_strk_ac130_flares";
  level.gunshipsettings.var_d3b98880b1fa4c8e = bundle.var_ba939d791d11f30b ?? "tag_left_outer_prop";
  level.gunshipsettings.var_d0e262d42566e01 = bundle.var_49d685ae084790d2 ?? "tag_right_outer_prop";
  level.gunshiprigs = [];
  level.gunship_lockon = getdvarint(@ "hash_55b253d027368418", 1);

  if(level.gunshipsettings.var_e41d5294c7366ac8) {
    level.gunshipsettings.var_b1e81140fcabe6ac = bundle.var_1c4975504f1350e0 ?? 500;
    level.gunshipsettings.bombmaxdamage = bundle.var_196e48f7e47e1bd ?? 500;
    level.gunshipsettings.bombmindamage = bundle.var_29da3ceab124854b ?? 10;
    level.gunshipsettings.var_b28f35adb63a9d70 = bundle.var_8d5b68fb30e65adc ?? 700;
    level.gunshipsettings.var_4568e4427c094610 = bundle.var_68851c36cd8fd136 ?? 700;
    level.gunshipsettings.var_10d024f3e1978f85 = bundle.var_3cde052e10af265f ?? 150;
    level.gunshipsettings.var_1b5b99ac89b38d47 = bundle.var_10e628492fbfb045 ?? 200;
    level.gunshipsettings.var_db3a7294c8e2dd4c = bundle.var_1f900f36d6dcbf6d ?? 0.75;
    level.gunshipsettings.var_5040220f808d8fe2 = bundle.var_ab6b014a203989d9 ?? 1.6;
    level.gunshipsettings.var_8873162f0a9643fc = bundle.var_82a07f22614ec667 ?? 2000;
    level.gunshipsettings.bombweapon = bundle.projectileweapon;
  }

  killstreak_utility::registervisibilityomnvarforkillstreak("gunship", "on", 9);
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("gunship", level.gunshipsettings.var_3edfb285d2efa861, #"oneshot");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("gunship", level.gunshipsettings.var_8969fe590c36e582, #"oneshot");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("gunship", level.gunshipsettings.var_dd4272f777baf396, #"oneshot");

  if(level.gunshipsettings.var_e41d5294c7366ac8) {
    namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("gunship", level.gunshipsettings.bombweapon, #"large");
  }
}

function private function_9bd1480a49c1638b() {
  val::group_register("gunshipCutScene", ["fire", "offhand_weapons"]);
  val::group_register("gunshipInUse", ["killstreaks", "allow_movement", "weapon_switch", "melee", "usability", "supers", "gesture", "shellshock"]);
}

#using_animtree("script_model");

function private initanims() {
  bundle = level.streakglobals.streakbundles["gunship"];
  level.scr_animtree["gunship"] = #animtree;
  animindex = "intro_gunship";
  level.scr_anim["gunship"][animindex] = % mp_acharlie130_intro;
  animindex = "intro_gunship_exterior";
  level.scr_anim["gunship"][animindex] = % iw9_mp_acharlie130_intro;
  animindex = "intro_gunner";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_player_intro;
  animindex = "intro_co_gunner";
  level.scr_anim["gunship"][animindex] = % wm_ks_gunship_pilot2_intro;
  animindex = "intro_desk";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_desk_intro;
  animindex = "intro_clipboard_1";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_clipboard1_intro;
  animindex = "intro_clipboard_2";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_clipboard2_intro;
  animindex = "intro_paper";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_paper1_intro;
  animindex = "intro_pen_1";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_pen1_intro;
  animindex = "intro_pen_2";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_pen2_intro;
  animindex = "intro_smartphone";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_smartphone1_intro;
  animindex = "intro_tablet";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_tablet1_intro;
  animindex = "intro_binder";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_binder_intro;
  animindex = "intro_joystick";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_joystick_intro;
  animindex = "outro_gunner";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_player_outro;
  animindex = "outro_co_gunner";
  level.scr_anim["gunship"][animindex] = % wm_ks_gunship_pilot2_outro;
  animindex = "outro_desk";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_desk_outro;
  animindex = "outro_clipboard_1";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_clipboard1_outro;
  animindex = "outro_clipboard_2";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_clipboard2_outro;
  animindex = "outro_paper";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_paper1_outro;
  animindex = "outro_pen_1";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_pen1_outro;
  animindex = "outro_pen_2";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_pen2_outro;
  animindex = "outro_smartphone";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_smartphone1_outro;
  animindex = "outro_tablet";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_tablet1_outro;
  animindex = "outro_binder";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_binder_outro;
  animindex = "outro_joystick";
  level.scr_anim["gunship"][animindex] = % vm_ks_gunship_joystick_outro;
  animindex = "outro_gunship_death";
  level.scr_anim["gunship"][animindex] = bundle.var_70f5835defc4b6bc.animname.id ?? % mp_acharlie130_death;
  function_ea30d1da5c77df12("gunship");

  if(level.gunshipsettings.var_e41d5294c7366ac8) {
    level.scr_animtree["gunship_bomb"] = #animtree;
    animindex = "bomb_drop";
    level.scr_anim["gunship_bomb"][animindex] = bundle.var_3f1e8f123843c0f6.animname.id ?? % mp_carepackage_ckpg_flyin_10500;
    level.scr_animtree["gunship_chute"] = #animtree;
    animindex = "bomb_drop_chute";
    level.scr_anim["gunship_chute"][animindex] = bundle.var_7f6c2c1a3b110f6b.animname.id ?? % mp_carepackage_parachute_flyin_10500;
    level.scr_animtree["gunship_bomb_sled"] = #animtree;
    animindex = "bomb_drop_sled";
    level.scr_anim["gunship_bomb_sled"][animindex] = bundle.var_7839801103aecc94.animname.id ?? % t10_killstreak_gunboat_sled_flyin_3000;
    function_ea30d1da5c77df12("gunship_bomb");
    function_ea30d1da5c77df12("gunship_chute");
    function_ea30d1da5c77df12("gunship_bomb_sled");
  }

  level.var_a9e2be5d10e14c84 = [];
  level.var_a9e2be5d10e14c84["gunship_exterior"] = level.gunshipsettings.var_152ac6848697d05d;
  level.var_a9e2be5d10e14c84["gunner"] = "body_sp_ally_sensor_operator_vm_1_1_noface";
  level.var_a9e2be5d10e14c84["co_gunner"] = "fullbody_sp_ally_sensor_operator_wm_1_1";
  level.var_a9e2be5d10e14c84["desk"] = "misc_gunship_interior_desk";
  level.var_a9e2be5d10e14c84["clipboard_1"] = "misc_un_office_clipboard_01";
  level.var_a9e2be5d10e14c84["clipboard_2"] = "misc_un_office_clipboard_01";
  level.var_a9e2be5d10e14c84["paper"] = "misc_un_office_paper_01";
  level.var_a9e2be5d10e14c84["pen_1"] = "misc_un_office_pen_01";
  level.var_a9e2be5d10e14c84["pen_2"] = "misc_un_office_pen_01";
  level.var_a9e2be5d10e14c84["smartphone"] = "offhand1h_smartphone_static_v0";
  level.var_a9e2be5d10e14c84["tablet"] = "offhand2h_tablet_static_v0";
  level.var_a9e2be5d10e14c84["binder"] = "misc_un_office_binder_open";
  level.var_a9e2be5d10e14c84["joystick"] = "misc_gunship_interior_joystick";
  level.gunship_animtype = getdvarint(@ "hash_a59a7da9fa17c00", 0);
}

function private function_ea30d1da5c77df12(animgroupname) {
  foreach(animindex, scr_anim in level.scr_anim[animgroupname]) {
    level.scr_animlength[animgroupname][animindex] = animation::get_scr_animlength(animgroupname, animindex);
  }
}

function private initvo() {
  game["dialog"]["gunship" + "_use"] = "killstreak_remote_operator" + "_request_response";
  game["dialog"]["gunship" + "_leave"] = "killstreak_remote_operator" + "_leave";
  game["dialog"]["gunship" + "_engage"] = "killstreak_remote_operator" + "_engage";
  game["dialog"]["gunship" + "_random_radio"] = "killstreak_remote_operator" + "_radio_chatter";
  game["dialog"]["gunship" + "_flares"] = "killstreak_remote_operator" + "_flare_release";
  game["dialog"]["gunship" + "_light_damage"] = "killstreak_remote_operator" + "_light_damage";
  game["dialog"]["gunship" + "_med_damage"] = "killstreak_remote_operator" + "_med_damage";
  game["dialog"]["gunship" + "_heavy_damage"] = "killstreak_remote_operator" + "_heavy_damage";
  game["dialog"]["gunship" + "_lockedon"] = "killstreak_remote_operator" + "_missile_lock_warning";
  game["dialog"]["gunship" + "_crash"] = "killstreak_remote_operator" + "_crash";
  game["dialog"]["gunship" + "_hit_target"] = "killstreak_remote_operator" + "_hit_target";
  game["dialog"]["gunship" + "_miss_target"] = "killstreak_remote_operator" + "_miss_target";
  game["dialog"]["gunship" + "_spotted_single_target"] = "killstreak_remote_operator" + "_target_spotted_single";
  game["dialog"]["gunship" + "_spotted_multi_target"] = "killstreak_remote_operator" + "_miss_target";
  game["dialog"]["gunship" + "_hellfire_reload"] = "killstreak_remote_operator" + "_hellfire_reload";
  game["dialog"]["gunship" + "_40mm_reload"] = "killstreak_remote_operator" + "_40mm_reload";
  game["dialog"]["gunship" + "_25mm_reload"] = "killstreak_remote_operator" + "_25mm_reload";
}

function private initfx() {
  if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
    level._effect["clouds"] = loadfxasset("vfx_iw8_mp_strk_ac130_view_clouds");
  }

  level._effect["gunship_flares"] = loadfxasset(level.gunshipsettings.var_844ddb347844ae3c);

  if(level.gunshipsettings.var_2cc09ae2dee32ec4) {
    level._effect["camera_spotlight"] = loadfxasset("vfx_iw8_mp_strk_ac130_ir_spotlight");
  }
}

function private function_8f73f88b26913bc1() {
  if(isDefined(level.gunshipvisionset)) {
    killstreak_shared::function_28d986de72ce85f8(level.gunshipvisionset);
  }

  bundle = level.streakglobals.streakbundles["gunship"];

  if(isDefined(bundle.var_267384a0c5d77a8a)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_267384a0c5d77a8a);
  }

  if(isDefined(bundle.var_f50cdf51c024eae2)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_f50cdf51c024eae2);
  }

  if(isDefined(bundle.var_9436c6e87cde5928)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_9436c6e87cde5928, 0.1, 0.2, 0.5);
  }

  if(isDefined(bundle.var_5d769cc8c879f535)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_5d769cc8c879f535, 0.1, 0.1, 0.3);
  }

  if(isDefined(bundle.var_d8f5d2fd737152a0)) {
    killstreak_shared::function_28d986de72ce85f8(bundle.var_d8f5d2fd737152a0, 0.1, 0.1, 0.2);
  }
}

function tryusegunship() {
  streakinfo = killstreak_utility::createstreakinfo("gunship", self);
  return tryusegunshipfromstruct(streakinfo);
}

function tryusegunshipfromstruct(streakinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self notify(#"using_remote");
  streakinfo.var_5c576910469d4fde = &function_5c576910469d4fde;

  if(isDefined(level.killstreaktriggeredfunc)) {
    if(!level[[level.killstreaktriggeredfunc]](streakinfo)) {
      return 0;
    }
  }

  self setclientomnvar("ui_gunship_active", 1);
  deployresult = namespace_9d8e359c3b1041e5::streakdeploy_doweapontabletdeploysharedfunc(streakinfo, &function_d31b358aaf49c03b, streakinfo.weaponswitchendedcallback, undefined, &function_95433b622dc0cd59, level.gunshipsettings.gunshipweaponname);

  if(!deployresult) {
    return 0;
  }

  streakinfo.streakduration = level.gunshipsettings.gunship_lifetime;

  if(isDefined(level.killstreakbeginusefunc)) {
    if(!level[[level.killstreakbeginusefunc]](streakinfo)) {
      streakinfo notify(#"killstreak_finished_with_deploy_weapon");
      return 0;
    }
  }

  if(level.gameended) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return 0;
  }

  result = startuse(self, streakinfo);

  if(!result) {
    if(utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
      self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](%"killstreaks/air_space_too_crowded");
    }

    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return 0;
  }

  killstreak_utility::function_e4f54128963e182(level.gunshipsettings.var_dd4272f777baf396);
  killstreak_utility::function_3fcc14f5507d62f4(level.gunshipsettings.var_dd4272f777baf396, level.gunshipsettings.var_8969fe590c36e582);
  killstreak_utility::function_3fcc14f5507d62f4(level.gunshipsettings.var_dd4272f777baf396, level.gunshipsettings.var_3edfb285d2efa861);

  if(level.gunshipsettings.var_e41d5294c7366ac8) {
    killstreak_utility::function_3fcc14f5507d62f4(level.gunshipsettings.var_dd4272f777baf396, level.gunshipsettings.bombweapon);
  }

  return result;
}

function private function_d31b358aaf49c03b(streakinfo) {
  return true;
}

function private function_95433b622dc0cd59(streakinfo) {
  self notify(#"finished_deploy_weapon");
}

function private function_db20416dd6bce29b(owner, streakinfo) {
  level endon(#"game_ended");
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  owner endon(#"disconnect");

  if(utility::issharedfuncdefined(#"killstreak", #"allowridekillstreakplayerexit")) {
    self thread[[utility::getsharedfunc(#"killstreak", #"allowridekillstreakplayerexit")]]();
  }

  self waittill(#"hash_8b2bd9da0e884a07");

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    level game_utility::fadetoblackforplayer(owner, 1, 0.3);
    level thread game_utility::fadetoblackforplayer(owner, 0, 0);
    thread function_1b107792000791bd(owner, streakinfo);
    return;
  }

  thread function_1b107792000791bd(owner, streakinfo);
}

function private startuse(player, streakinfo) {
  level endon(#"game_ended");

  if(utility::issharedfuncdefined(#"game", #"disable_backpack_inventory")) {
    player[[utility::getsharedfunc(#"game", #"disable_backpack_inventory")]](1);
  }

  player function_134cd2c60d3a7edf(0);
  player val::group_set("gunshipInUse", 0);
  launchorigin = level.var_98dbb41900a1c266;

  if(game_utility::islargemap()) {
    if(level.gametype == "arm" || level.gametype == "conflict" || level.gametype == "gwtdm") {
      if(isDefined(level.hqmidpoint)) {
        launchorigin = level.hqmidpoint;
      } else if(isDefined(level.gunship_origin_override)) {
        launchorigin = level.gunship_origin_override;
      }
    } else {
      launchorigin = player.origin;
    }
  } else if(level.gametype == "dd") {
    launchorigin = player.origin;
  }

  var_f0574b4cc0f1975a = function_cfa7457e008e0496(player, launchorigin);

  if(!isDefined(var_f0574b4cc0f1975a)) {
    return false;
  }

  bundle = level.streakglobals.streakbundles["gunship"];
  introangle = randomint(360);
  radiusoffset = 9000;
  zoffset = 8000;

  foreach(map in bundle.var_5eff0b1b3fceefe8) {
    if(issubstr(level.mapname, map.name)) {
      if(isDefined(map.gunship_radiusoffset)) {
        radiusoffset = map.gunship_radiusoffset;
      }

      if(isDefined(map.gunship_zoffset)) {
        zoffset += map.gunship_zoffset;
      }

      break;
    }
  }

  var_e7b0b9270f1a2621 = getdvarint(@ "hash_9852a22e959385f5", 0);
  zoffset += var_e7b0b9270f1a2621;
  radiusoffsetoverride = getdvarint(@ "hash_74da12841dc5abf8", 0);

  if(radiusoffsetoverride != 0) {
    radiusoffset = radiusoffsetoverride;
  }

  zoffsetoverride = getdvarint(@ "hash_e9998dac93d948d8", 0);

  if(zoffsetoverride != 0) {
    zoffset = 8000 + zoffsetoverride;
  }

  xoffset = cos(introangle) * radiusoffset;
  yoffset = sin(introangle) * radiusoffset;
  introanglevector = vectorNormalize((xoffset, yoffset, zoffset));
  introanglevector *= zoffset;
  level.gunshipinuse = 1;
  gunshipintro = playintro(player, streakinfo, introangle, introanglevector, var_f0574b4cc0f1975a);

  if(!isDefined(gunshipintro)) {
    level.gunshipinuse = 0;
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
    return false;
  }

  gunship = function_53e8b64eb5551bc7(player, streakinfo, introangle, introanglevector, gunshipintro, var_f0574b4cc0f1975a);
  gunship.var_f0574b4cc0f1975a = var_f0574b4cc0f1975a;

  if(isent(gunshipintro)) {
    gunshipintro delete();
  }

  gunship thread function_50fcc4a4d52940f3(gunship, player);

  if(level.killstreak_emp_initialized) {
    gunship.ksempapplycallback = &empapplied;
  }

  if(!isDefined(gunship)) {
    level.gunshipinuse = 0;
    return false;
  }

  if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
    thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]]("used_gunship", player);
  }

  if(level.forcethirdperson) {
    if(utility::issharedfuncdefined(#"player", #"hash_c2eed707cc193392")) {
      player[[utility::getsharedfunc(#"player", #"hash_c2eed707cc193392")]](0);
    }
  }

  if(utility::issharedfuncdefined(#"killstreak", #"addtoactivekillstreaklist")) {
    gunship[[utility::getsharedfunc(#"killstreak", #"addtoactivekillstreaklist")]](gunship.streakinfo.streakname, "Killstreak_Air", player);
  }

  if(utility::issharedfuncdefined(#"flare_system", #"defender_init")) {
    gunship[[utility::getsharedfunc(#"flare_system", #"defender_init")]](gunship.flaresreservecount, level.gunshipsettings.var_da5345e316d69de5, level.gunshipsettings.var_7dae8eac0f4e2c4d);
  }

  weapon_utility::setlockedoncallback(gunship, &lockedoncallback);
  weapon_utility::setlockedonremovedcallback(gunship, &lockedonremovedcallback);
  player function_eb00542899b022bf(1);

  if(gunship getscriptablehaspart("audio_engine_sounds")) {
    gunship setscriptablepartstate("audio_engine_sounds", "on");
  }

  gunship function_e2447fc882111230(player);
  gunship thread function_b8735eee6e218a26(player);
  gunship thread watchweaponfired(player);

  if(level.gunshipsettings.var_2cc09ae2dee32ec4) {
    gunship thread function_2cc09ae2dee32ec4(player);
  }

  gunship thread watchdamage(player);

  if(level.gunshipsettings.var_2ecb46e24fe87e6d) {
    gunship thread function_2ecb46e24fe87e6d();
    player function_a03d91ac6446bf35();
  }

  gunship thread function_c3b770691f1a9620(player, streakinfo);
  gunship thread watchgameend(player, streakinfo);
  gunship thread function_4bcd954a3891a042(player);

  if(level.gunshipsettings.var_15b893825838499f) {
    gunship thread function_15b893825838499f(player);
  }

  gunship thread function_3c833f36d79e4cbe(player, "disconnect", streakinfo);
  gunship thread function_3c833f36d79e4cbe(player, "joined_team", streakinfo);
  gunship thread function_3c833f36d79e4cbe(player, "joined_spectators", streakinfo);
  gunship thread function_3c833f36d79e4cbe(player, "team_kill_punish", streakinfo);

  if(level.gunshipsettings.var_e657fae18cf76e0) {
    gunship thread function_3c833f36d79e4cbe(player, "player_fatal_death");
  }

  gunship thread function_a780979c2ed97570(player);

  if(level.gunshipsettings.var_3f42768381334bfa) {
    gunship thread function_9856b690be332ab4(gunship, player);
  }

  gunship thread function_69e38913f7064023(player);

  if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
    gunship thread function_368a8a0dab1a6640(player);
  }

  gunship thread function_9f2d57938d3c3109();
  gunship thread function_93a4ea4df3da9d39();
  gunship thread function_db20416dd6bce29b(player, streakinfo);
  gunship thread function_8cbfb7e011013aaa(player);
  gunship thread function_4c18fed241b95609(player);
  gunship thread function_e0793e6ee5c08cbb(player);

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    gunship thread function_8b30c5afebb93084();
    gunship thread function_7df89bf5857ced3a(var_f0574b4cc0f1975a);
  }

  if(!level.gunshipsettings.var_3f42768381334bfa) {
    if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
      gunship thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_f0e58570c2d7b23b);
    }
  }

  if(player.ksempd) {
    gunship thread Crash(player);
  }

  return true;
}

function private function_a03d91ac6446bf35() {
  bundle = level.streakglobals.streakbundles["gunship"];

  if(isDefined(bundle.var_715ee0e8aa8d7659) && isDefined(bundle.var_715ee0e8aa8d7659)) {
    fullscreenfxparams = {
      #visionset: bundle.var_425a3dfcedfca72e, #postfxbundlename: bundle.var_715ee0e8aa8d7659
    };
    self[[level.sharedfuncs[#"fullscreenfx"][#"hash_d6d2b1e7868b8f30"]]](fullscreenfxparams);
  }
}

function private function_7da926874a3a1ae8(var_effab7a63f64cd3d) {
  self[[level.sharedfuncs[#"fullscreenfx"][#"hash_fd9af8d6ec7cc6fb"]]]({
    #postfxbundlename: var_effab7a63f64cd3d
  });
}

function private function_cfa7457e008e0496(owner, launchorigin) {
  gunshiprig = undefined;

  if(!game_utility::islargemap()) {
    if(level.gunshiprigs.size > 0) {
      gunshiprig = level.gunshiprigs[0];
    }
  } else if(isDefined(level.gunshiprigs) && level.gunshiprigs.size >= 1) {
    return;
  }

  if(!isDefined(gunshiprig)) {
    gunshiprig = spawn("script_model", launchorigin);
    gunshiprig setModel("tag_origin");
    gunshiprig.angles = (0, 115, 0);
    gunshiprig hide();
    level.gunshiprigs[level.gunshiprigs.size] = gunshiprig;
    gunshiprig thread function_6b3f5c495f61451d();

    if(!game_utility::islargemap()) {
      gunshiprig thread function_c9d578fd190af200();
    }
  }

  return gunshiprig;
}

function onplayerdeath(params) {
  if(isDefined(self.var_6ad7cfadfe8874f)) {
    self.var_6ad7cfadfe8874f = undefined;
  }

  if(params.inflictor.streakinfo.streakname != "gunship") {
    return;
  }

  var_55f2cc24941ee5eb = params.inflictor.weapon_name;

  if(!isDefined(var_55f2cc24941ee5eb)) {
    return;
  }

  if(var_55f2cc24941ee5eb == level.gunshipsettings.var_3edfb285d2efa861) {
    params.inflictor.owner thread function_73d9e3763f49caaa(params.inflictor.streakinfo);
    return;
  }

  if(var_55f2cc24941ee5eb == level.gunshipsettings.var_8969fe590c36e582) {
    params.inflictor.owner thread function_e2353fad8274ac75(params.inflictor.streakinfo);
    return;
  }

  if(var_55f2cc24941ee5eb == level.gunshipsettings.var_dd4272f777baf396) {
    params.inflictor.owner thread function_7ec3f8629354ba7f(params.inflictor.streakinfo);
  }
}

function function_73d9e3763f49caaa(streakinfo) {
  self notify(#"hash_a6fa815d5d5cb033");
  self endon(#"hash_a6fa815d5d5cb033");

  if(!isDefined(self.var_927556e8907f11d0)) {
    self.var_927556e8907f11d0 = 0;
  }

  self.var_927556e8907f11d0 += 1;
  wait 2;

  if(!isDefined(self)) {
    return;
  }

  weaponstr = "20mm";
  dialogueref = self.var_927556e8907f11d0 > 3 ? hashcat(#"kill_", weaponstr, "_mult") : hashcat(#"kill_", weaponstr, "_", self.var_927556e8907f11d0);
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, dialogueref, 1);
  self.var_927556e8907f11d0 = undefined;
}

function function_e2353fad8274ac75(streakinfo) {
  self notify(#"hash_5a4b6d8248041472");
  self endon(#"hash_5a4b6d8248041472");

  if(!isDefined(self.var_cd34a84a9aab3467)) {
    self.var_cd34a84a9aab3467 = 0;
  }

  self.var_cd34a84a9aab3467 += 1;
  wait 2;

  if(!isDefined(self)) {
    return;
  }

  weaponstr = "40mm";
  dialogueref = self.var_cd34a84a9aab3467 > 3 ? hashcat(#"kill_", weaponstr, "_mult") : hashcat(#"kill_", weaponstr, "_", self.var_cd34a84a9aab3467);
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, dialogueref, 1);
  self.var_cd34a84a9aab3467 = undefined;
}

function function_7ec3f8629354ba7f(streakinfo) {
  self notify(#"hash_7321ff5ec6acf259");
  self endon(#"hash_7321ff5ec6acf259");

  if(!isDefined(self.var_ca2fcfbf42c44fe9)) {
    self.var_ca2fcfbf42c44fe9 = 0;
  }

  self.var_ca2fcfbf42c44fe9 += 1;
  wait 2;

  if(!isDefined(self)) {
    return;
  }

  weaponstr = "105mm";
  dialogueref = self.var_ca2fcfbf42c44fe9 > 3 ? hashcat(#"kill_", weaponstr, "_mult") : hashcat(#"kill_", weaponstr, "_", self.var_ca2fcfbf42c44fe9);
  thread killstreak_utility::playkillstreaktacomdialog(streakinfo, undefined, dialogueref, 1);
  self.var_ca2fcfbf42c44fe9 = undefined;
}

function private lockedoncallback() {
  killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_lockedon", #"locked_on", 1, undefined, "pilot");
  vehicle_omnvar::show_warning("missileLocking", self.owner, "killstreak");
}

function private lockedonremovedcallback() {
  vehicle_omnvar::hide_warning("missileLocking", self.owner, "killstreak");
}

function private playintro(player, streakinfo, angle, anglevector, var_f0574b4cc0f1975a) {
  level endon(#"game_ended");
  thirdpersoncam = 0;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  }

  streakinfo endon(#"killstreak_finished_with_deploy_weapon");
  player disablephysicaldepthoffieldscripting();
  player allowstances(0);

  if(!thirdpersoncam) {
    player shellshock_utility_cpmp::_stopshellshock();
    player val::group_set("gunshipCutScene", 0);
    player.restoreangles = player getplayerangles();
  }

  gunshipintro = undefined;
  bundle = level.streakglobals.streakbundles["gunship"];

  level.gunship_animtype = getdvarint(@ "hash_a59a7da9fa17c00", 0);

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    gunshipintro = spawn("script_model", var_f0574b4cc0f1975a.origin);
    gunshipintro.angles = var_f0574b4cc0f1975a.angles;
    gunshipintro setotherent(player);
    gunshipintro.owner = player;
    heightoffset = 2000;
    gunshipintro linkTo(var_f0574b4cc0f1975a, "tag_origin", anglevector - (0, 0, heightoffset), (0, angle + 90, 0));
    gunshipintro thread function_6e5d8f7737fbb4dd("disconnect", streakinfo);
    gunshipintro thread function_6e5d8f7737fbb4dd("joined_team", streakinfo);
    gunshipintro thread function_6e5d8f7737fbb4dd("joined_spectators", streakinfo);

    if(level.gunshipsettings.var_e657fae18cf76e0) {
      gunshipintro thread function_6e5d8f7737fbb4dd("player_fatal_death", streakinfo);
    }

    player thread killstreak_utility::playkillstreaktacomdialog(streakinfo, "gunship" + "_use", #"use", 1, 1, "pilot");
    player painvisionoff();
    player killstreak_shared::killstreak_savenvgstate();
    var_53f1604c636098d3 = utility::getStruct("cer_gunship_intro", "targetname");
    var_ea3fd271e96a10c0 = 0;

    var_ea3fd271e96a10c0 = getdvarint(@ "hash_923725d8ac07cbfd", 0);

    scene_struct = {};

    if(isDefined(var_53f1604c636098d3)) {
      sceneroot = structcopy(var_53f1604c636098d3, 1);
      scene_struct.origin = sceneroot.origin;
      scene_struct.angles = sceneroot.angles;
    } else {
      scene_struct.origin = var_f0574b4cc0f1975a.origin + anglevector;
      scene_struct.angles = vectortoangles(anglesToForward(var_f0574b4cc0f1975a.angles + (0, angle + 90, 0)));
    }

    player.animname = "Player 1";

    if(!var_ea3fd271e96a10c0) {
      player setclienttriggeraudiozone("gunship_killstreak", 0.5);
      scene_struct scene::init([player], "shot_010", bundle.var_2dba7743900f3b38 ?? "t10_killstreak_gunship_intro");
      player.var_a114672548e6ddbd = 1;
      scene_struct scene::play([player], "shot_010");
    }

    gunshipintro notify(#"gunship_end_intro");
  } else {
    if(level.gunship_animtype == 1) {
      var_ef888db9e75d9f4f = "intro_gunship";
      gunshipanimlength = animation::get_scr_animlength("gunship", var_ef888db9e75d9f4f);
      gunshipintro = spawn("script_model", var_f0574b4cc0f1975a.origin);
      gunshipintro setModel(level.gunshipsettings.var_152ac6848697d05d);
      gunshipintro.angles = var_f0574b4cc0f1975a.angles;
      gunshipintro setotherent(player);
      gunshipintro.animname = streakinfo.streakname;
      gunshipintro.owner = player;

      if(!thirdpersoncam) {
        foreach(var_2a304e9d2d9189a1 in level.players) {
          if(var_2a304e9d2d9189a1 != player) {
            gunshipintro hidefromplayer(var_2a304e9d2d9189a1);
          }
        }

        gunshipintro thread function_419352e33cfb1af9(player);
      }

      heightoffset = 2000;

      switch (level.mapname) {
        case #"hash_66ce5cdcd3b547f3":
        case #"hash_ff009e5fab42b778":
          heightoffset = 500;
          break;
      }

      gunshipintro linkTo(var_f0574b4cc0f1975a, "tag_origin", anglevector - (0, 0, heightoffset), (0, angle + 90, 0));
      gunshipintro thread function_6e5d8f7737fbb4dd("disconnect", streakinfo);
      gunshipintro thread function_6e5d8f7737fbb4dd("joined_team", streakinfo);
      gunshipintro thread function_6e5d8f7737fbb4dd("joined_spectators", streakinfo);

      if(level.gunshipsettings.var_e657fae18cf76e0) {
        gunshipintro thread function_6e5d8f7737fbb4dd("player_fatal_death", streakinfo);
      }

      waitframe();

      if(!isDefined(gunshipintro)) {
        return;
      }

      gunshipintro animation::setanimtree();
      gunshipintro.var_d511ee197fc9d1c9 = spawn("script_model", gunshipintro.origin);
      gunshipintro.var_d511ee197fc9d1c9.angles = gunshipintro.angles;
      gunshipintro.var_d511ee197fc9d1c9 setModel("tag_origin");

      if(!thirdpersoncam) {
        player cameralinkTo(gunshipintro, "tag_player", 0, 1);
        player painvisionoff();
        player killstreak_shared::killstreak_savenvgstate();
        gunshipintro setscriptablepartstate("clouds_intro", "old", 0);
        gunshipintro setscriptablepartstate("bodyFX_intro", "on", 0);
        gunshipintro thread function_19dc4aaa241db58e(gunshipanimlength, player);
        gunshipintro thread function_d23c81790ecdcc25(gunshipanimlength, player);
        gunshipintro thread function_5304a6718142815d(gunshipanimlength, player);
      }

      player killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_use", #"use", 1, undefined, "pilot");
      gunshipintro.var_d511ee197fc9d1c9 animation::anim_single_solo(gunshipintro, var_ef888db9e75d9f4f);
    } else {
      bundle = level.streakglobals.streakbundles["gunship"];
      introz = 20000;

      foreach(map in bundle.var_5eff0b1b3fceefe8) {
        if(issubstr(level.mapname, map.name) && isDefined(map.introz)) {
          introz = map.introz;
        }
      }

      animpos = player.origin + anglesToForward(player.angles) * 100 + (0, 0, introz);

      var_7c0dd07e6bdb241f = getdvarint(@ "hash_1fa8dffa69ff4ed8", 0);
      animpos += (0, 0, var_7c0dd07e6bdb241f);

      var_63add336c55fd3e9 = spawn("script_model", animpos);
      var_63add336c55fd3e9 setModel("veh9_mil_air_gunship_interior_vm");
      var_8355961ae50efe3f = [];
      var_8355961ae50efe3f["gunship_interior"] = var_63add336c55fd3e9;
      var_d511ee197fc9d1c9 = spawn("script_model", var_63add336c55fd3e9 gettagorigin("tag_control_desk"));
      var_d511ee197fc9d1c9 setModel("tag_origin");
      var_d511ee197fc9d1c9.angles = var_63add336c55fd3e9 gettagangles("tag_control_desk");
      gunshipintro = spawnStruct();
      gunshipintro.owner = player;
      gunshipintro.gunshipinterior = var_63add336c55fd3e9;
      gunshipintro.var_422165848f230436 = player function_fd5b0b86a0b047b1("gunship_interior_probe", "gunship_shadow_brush");
      gunshipintro thread function_6e5d8f7737fbb4dd("disconnect", streakinfo);
      gunshipintro thread function_6e5d8f7737fbb4dd("joined_team", streakinfo);
      gunshipintro thread function_6e5d8f7737fbb4dd("joined_spectators", streakinfo);

      if(level.gunshipsettings.var_e657fae18cf76e0) {
        gunshipintro thread function_6e5d8f7737fbb4dd("player_fatal_death", streakinfo);
      }

      var_22788dafe6e1729c = undefined;

      foreach(modelindex, animmodel in level.var_a9e2be5d10e14c84) {
        var_a229ec1649ef1533 = var_d511ee197fc9d1c9.origin;

        if(modelindex == "gunship_exterior") {
          var_22788dafe6e1729c = var_a229ec1649ef1533 + (0, 0, 200);
        }

        var_cde9a797c7223996 = spawn("script_model", var_d511ee197fc9d1c9.origin);
        var_cde9a797c7223996 setModel(animmodel);
        var_cde9a797c7223996 setotherent(player);
        var_cde9a797c7223996.angles = var_d511ee197fc9d1c9.angles;
        var_cde9a797c7223996.animname = "gunship";
        var_cde9a797c7223996 animation::setanimtree();

        if(modelindex == "desk") {
          var_22788dafe6e1729c = var_cde9a797c7223996;
        }

        if(modelindex == "joystick") {
          var_cde9a797c7223996 dontinterpolate();
          var_cde9a797c7223996.origin = var_22788dafe6e1729c gettagorigin("tag_joystick_1");
          var_cde9a797c7223996 linkTo(var_22788dafe6e1729c);
        }

        var_8355961ae50efe3f[modelindex] = var_cde9a797c7223996;
      }

      foreach(animent in var_8355961ae50efe3f) {
        if(!thirdpersoncam) {
          foreach(var_2a304e9d2d9189a1 in level.players) {
            animent hidefromplayer(var_2a304e9d2d9189a1);
          }

          animent thread function_419352e33cfb1af9(player);
        }
      }

      gunshipintro.var_d511ee197fc9d1c9 = var_d511ee197fc9d1c9;
      gunshipintro.var_8355961ae50efe3f = var_8355961ae50efe3f;
      var_b285779018d51e17 = "gunship_exterior";
      var_a3f7f8f15c86bd51 = "intro_" + var_b285779018d51e17;
      subanimtype = getdvarint(@ "hash_cc9d9505b48bc357", 0);

      if(subanimtype) {
        level.scr_anim["gunship"][var_a3f7f8f15c86bd51] = % iw9_mp_acharlie130_intro_v2;
      } else {
        level.scr_anim["gunship"][var_a3f7f8f15c86bd51] = % iw9_mp_acharlie130_intro;
      }

      player killstreak_utility::playkillstreaktacomdialog(streakinfo, "gunship" + "_use", #"use", 1, undefined, "pilot");
      player painvisionoff();
      player killstreak_shared::killstreak_savenvgstate();
      player function_59a8405783effe95(gunshipintro, var_a3f7f8f15c86bd51);
      gunshipintro function_5d16cd690851e4dc(player, "light_interior_intro", "on", "ks_gunship_interior_intro", 0);
      player function_59a8405783effe95(gunshipintro, "intro");
      gunshipintro function_5d16cd690851e4dc(player, "light_interior_intro", "off", "ks_gunship_interior_intro", 0.5);
    }

    gunshipintro notify(#"gunship_end_intro");
  }

  if(!thirdpersoncam) {
    player disablephysicaldepthoffieldscripting();
    shellshock_utility_cpmp::_stopshellshock();
    player val::group_reset("gunshipCutScene");
  }

  return gunshipintro;
}

function function_6e5d8f7737fbb4dd(action, streakinfo) {
  self endon(#"death");
  self endon(#"gunship_end_intro");
  level endon(#"game_ended");
  gunshipowner = self.owner;
  gunshipowner waittill(action);

  if(action == "disconnect") {
    level.gunshipinuse = 0;
    level callback::callback(#"killstreak_finish_use", {
      #streakinfo: streakinfo
    });
  }

  function_28ac049cadb92cde(gunshipowner, streakinfo);
}

function private function_28ac049cadb92cde(gunshipowner, streakinfo) {
  thirdpersoncam = 0;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(isDefined(gunshipowner) && !thirdpersoncam) {
    gunshipowner cameraunlink();
    gunshipowner shellshock_utility_cpmp::_stopshellshock();
    gunshipowner disablephysicaldepthoffieldscripting();
    gunshipowner val::group_reset("gunshipCutScene");
    gunshipowner killstreak_utility::function_d546aaa588f088c3(streakinfo.streakname, "off");
    gunshipowner setclientomnvar("ui_gunship_hud", 0);
    gunshipowner painvisionon();
    gunshipowner killstreak_shared::killstreak_restorenvgstate();
    gunshipowner function_4733bbf1b2fafcab("");
    gunshipowner killstreak_utility::function_f1c03b279632ba1e();
    gunshipowner notify(#"detach_gunship_intro");
    level thread game_utility::fadetoblackforplayer(gunshipowner, 0);
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  function_7be0e9ca69392745(self);
}

function private function_4733bbf1b2fafcab(visionsetname) {
  if(level.gunshipsettings.var_986adc36e6ac981b) {
    killstreak_utility::killstreak_setmainvision(visionsetname);
  }
}

function private function_419352e33cfb1af9(owner) {
  self endon(#"death");
  owner endon(#"disconnect");

  while(true) {
    level waittill(#"connected", player);
    self hidefromplayer(player);
  }
}

function private function_5304a6718142815d(animlength, owner, introsequence) {
  self endon(#"death");
  owner endon(#"disconnect");
  owner endon(#"detach_gunship_intro");
  owner enablephysicaldepthoffieldscripting();

  if(!isDefined(introsequence)) {
    return;
  }

  if(introsequence == "intro_gunship_exterior") {
    owner setphysicaldepthoffield(1.4, 87, 10, 10);
    phase1dof = animlength * 0.25;
    phase2dof = animlength * 0.65;
    thread function_901ce03d3ce90b09(owner, phase1dof, 2.2, 87, 50, 50);
    thread function_901ce03d3ce90b09(owner, phase2dof, 4, 350, 1, 1);
    return;
  }

  if(introsequence == "intro") {
    owner setphysicaldepthoffield(1.4, 21, 1000, 1000);
    phase1dof = animlength * 0.8;
    thread function_901ce03d3ce90b09(owner, phase1dof, 1.4, 43, 50, 50);
    return;
  }

  owner setphysicaldepthoffield(1.4, 43, 1000, 1000);
  phase1dof = animlength * 0.5;
  phase2dof = animlength * 0.7;
  thread function_901ce03d3ce90b09(owner, phase1dof, 1.4, 20, 50, 50);
  thread function_901ce03d3ce90b09(owner, phase2dof, 3, 100, 50, 50);
}

function private function_901ce03d3ce90b09(owner, delaytime, fstop, focusdistance, focusspeed, var_6bde45c712e6685b) {
  self endon(#"death");
  owner endon(#"disconnect");
  owner endon(#"detach_gunship_intro");
  wait delaytime;
  owner setphysicaldepthoffield(fstop, focusdistance, focusspeed, var_6bde45c712e6685b);
}

function private function_19dc4aaa241db58e(animlength, owner, introsequence) {
  self endon(#"death");
  owner endon(#"disconnect");
  owner endon(#"detach_gunship_intro");
  animtime = animlength;
  eqscale = 0.45;
  shaketime = 0.05;

  if(isDefined(introsequence)) {
    if(introsequence == "intro_gunship_exterior") {
      eqscale = 0.01;
      shaketime = 0.25;
    }
  }

  while(animtime > 0) {
    owner earthquakeforplayer(eqscale, shaketime, self.origin, 5000);

    if(isDefined(introsequence)) {
      if(introsequence == "intro_gunship_exterior") {
        eqscale += 0.01;

        if(eqscale >= 0.1) {
          eqscale = 0.1;
        }
      }
    } else {
      eqscale -= 0.01;

      if(eqscale <= 0.12) {
        eqscale = 0.12;
      }
    }

    animtime -= shaketime;
    wait shaketime;
  }
}

function private function_d23c81790ecdcc25(animlength, owner) {
  self endon(#"death");
  owner endon(#"disconnect");
  owner endon(#"detach_gunship_intro");
  hostmigration::function_e4966571d4968fe9(animlength - 0.2);
  owner function_4733bbf1b2fafcab("killstreak_slamzoom");
  hostmigration::function_e4966571d4968fe9(0.1);
  level thread game_utility::fadetoblackforplayer(owner, 1, 0.1);
}

function private function_1f4c8bda2ae625a2(animlength, owner) {
  owner endon(#"disconnect");
  level endon(#"game_ended");
  owner endon(#"detach_gunship_intro");
  wait animlength - 0.3;
  level thread game_utility::fadetoblackforplayer(owner, 1, 0.3);
  wait 0.7;
  level thread game_utility::fadetoblackforplayer(owner, 0, 0.3);
}

function private function_b4d0f6bb37e2191(player, crashing) {
  if(!isDefined(player)) {
    return;
  }

  player endon(#"disconnect");
  thirdpersoncam = 0;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(!thirdpersoncam) {
    player shellshock_utility_cpmp::_stopshellshock();
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](0);
  }

  player setclientomnvar("ui_killstreak_thermal_mode", 0);
  player player_utility::setthermalvision(0);
  player killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "off");
  player setclientomnvar("ui_gunship_hud", 0);
  player stoploopsound();
  player function_4733bbf1b2fafcab("");
  player painvisionon();
  player shellshock_utility_cpmp::_stopshellshock();
  player clearcinematicmotionoverride();
}

function private returnplayer(player, crashing) {
  if(self.currentdamagestate > 0) {
    if(isDefined(self.owner) && self.ispiloted) {
      self.owner setclientomnvar("ui_killstreak_damage_state", 0);
    }

    self.currentdamagestate = 0;
  }

  lockedonremovedcallback();

  if(level.gunshipsettings.var_2ecb46e24fe87e6d) {
    function_6cf65f0b258d941d();
  }

  if(isDefined(player)) {
    player endon(#"disconnect");

    if(utility::issharedfuncdefined(#"game", #"disable_backpack_inventory")) {
      player[[utility::getsharedfunc(#"game", #"disable_backpack_inventory")]](0);
    }

    player function_134cd2c60d3a7edf(1);
    player val::reset("gunship_weap_swap_safety", "weapon_switch");
    player notify(#"returning_killstreak_player");
    player.usinggunship = undefined;
    player.var_f92369164340ad6e = undefined;

    if(level.forcethirdperson) {
      if(utility::issharedfuncdefined(#"player", #"hash_c2eed707cc193392")) {
        player[[utility::getsharedfunc(#"player", #"hash_c2eed707cc193392")]](1);
      }
    }

    if(isDefined(player.gunship_cloudsfx)) {
      player.gunship_cloudsfx delete();
    }

    bundle = level.streakglobals.streakbundles["gunship"];
    thirdpersoncam = 0;

    thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

    if(!thirdpersoncam) {
      player unlink();

      if(crashing && level.gunshipsettings.var_b625d3773a2c5a1b) {
        if(!level.gunshipsettings.var_2ecb46e24fe87e6d) {
          thread function_35bc8018e8437b38(player);
        }

        player cameraunlink();
        player thread killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"destroyed", 1);
      } else if(crashing && level.gunship_animtype == 0) {
        player waittill(#"hash_7388b4127b097634");
        player function_4733bbf1b2fafcab("killstreak_static");
        wait 1;
        player cameraunlink();
        player function_4733bbf1b2fafcab("");
        player thread killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"destroyed", 1);
      }

      if(level.gunshipsettings.var_b625d3773a2c5a1b) {
        player val::group_reset("gunshipCutScene");
      }

      player allowstances(1);
      player killstreak_utility::function_f1c03b279632ba1e();
      player killstreak_shared::killstreak_restorenvgstate();
      player function_91db6c896cc45ff1(self.streakinfo);
      player val::group_reset("gunshipInUse");
    } else {
      self.streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    }
  }

  if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
    function_7be0e9ca69392745(self.gunshipintro);
  }

  player killstreak_shared::function_b3302c4317df36c6();

  if(utility::issharedfuncdefined(#"gunship", #"br_respawn")) {
    [[utility::getsharedfunc(#"gunship", #"br_respawn")]](player);
  }

  level.gunshipinuse = 0;
  player setclientomnvar("ui_gunship_active", 0);
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: self.streakinfo
  });
}

function private function_35bc8018e8437b38(player) {
  player function_4733bbf1b2fafcab("killstreak_static");
  wait 1.8;
  player function_4733bbf1b2fafcab("");
}

function private function_91db6c896cc45ff1(streakinfo) {
  self endon(#"disconnect");

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    thread function_6e4d28e7db86fb1c();
  }

  streakinfo notify(#"killstreak_finished_with_deploy_weapon");
  dropanimtime = getanimlength(%vm_ks_tablet_drop);
  bundle = level.streakglobals.streakbundles["gunship"];

  if(level.gunshipsettings.var_e657fae18cf76e0 && !player::isreallyalive()) {
    return;
  }

  wait 0.05;
  function_6ec39bdad539663();
  namespace_9d8e359c3b1041e5::killstreak_switchbacklastweaponsharedfunc(level.gunshipsettings.gunshipweaponname, 1, streakinfo.var_5fa75a5415c9168 ?? 1);

  if(namespace_9d8e359c3b1041e5::isalivesharedfunc()) {
    level thread namespace_9d8e359c3b1041e5::restorekillstreakplayeranglessharedfunc(self);
  }

  inventory_utility::_takeweapon(level.gunshipsettings.var_dd4272f777baf396);
  inventory_utility::_takeweapon(level.gunshipsettings.var_8969fe590c36e582);
  inventory_utility::_takeweapon(level.gunshipsettings.var_3edfb285d2efa861);
  inventory_utility::_takeweapon(level.var_6b27ab061f7b8da9);
}

function private function_6e4d28e7db86fb1c() {
  level endon(#"game_ended");
  thread function_388793f0227b9323();
  level game_utility::fadetoblackforplayer(self, 1, 0);
  wait 1.8;
  level game_utility::fadetoblackforplayer(self, 0, 0.3);
  self notify(#"hash_b4636820ad00bc8");
}

function private function_388793f0227b9323() {
  self endon(#"hash_b4636820ad00bc8");
  level waittill(#"game_ended");
  level game_utility::fadetoblackforplayer(self, 0, 0, 1);
}

function private watchdamage(gunner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"hash_aa74550203874047");
  level endon(#"game_ended");
  self.damagetaken = 0;
  self.attractor = missile_createattractorent(self, 1000, 4096);
  bundle = level.streakglobals.streakbundles["gunship"];

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon, null, null, null, inflictor);
    thirdpersoncam = undefined;
    debugdamage = undefined;

    thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);
    debugdamage = istrue(self.debugdamage);

    if(isDefined(level.teambased) && isPlayer(attacker) && attacker.team == self.team && !thirdpersoncam && !debugdamage) {
      continue;
    }

    if(!level.gunshipsettings.var_37213baa31c85bcc) {
      if(smeansofdeath == "MOD_RIFLE_BULLET" || smeansofdeath == "MOD_PISTOL_BULLET" || smeansofdeath == "MOD_EXPLOSIVE_BULLET") {
        continue;
      }
    }

    if(isDefined(gunner) && gunner isusinggunship()) {
      var_44320290cb66d730 = "light";

      if(isexplosivedamagemod(smeansofdeath)) {
        if(level.gunshipsettings.var_3f42768381334bfa) {
          thread function_fbd55c37c1407924();
        }

        if(ceil(damage / self.maxhealth) >= level.gunshipsettings.var_2a3a48b766451677) {
          gunner earthquakeforplayer(level.gunshipsettings.var_5f7f3fa06b25e3e1, level.gunshipsettings.var_1d543c4b5a8c5abd, self.camera.origin, 150);
          gunner playRumbleOnEntity("damage_heavy");
          var_44320290cb66d730 = "heavy";
        } else {
          gunner earthquakeforplayer(level.gunshipsettings.var_190c63df5f5371f0, level.gunshipsettings.var_6f3e461922ca6886, self.camera.origin, 150);
          gunner playRumbleOnEntity("damage_light");
        }
      }

      if(level.gunshipsettings.var_986adc36e6ac981b && isDefined(self.currentvisionset) && self.currentvisionset != "") {
        gunner killstreak_shared::function_9fd22f7d1a941d8a(self.currentvisionset, var_44320290cb66d730);
      }
    }

    self.wasdamaged = 1;
    modifieddamage = damage;

    if(!debugdamage) {
      if(level.var_deb9d2b3de25799b && utility::issharedfuncdefined(#"killstreak", #"getmodifieddamageusingdamagetuning")) {
        bundle = level.streakglobals.streakbundles["gunship"];
        modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifieddamageusingdamagetuning")]](attacker, objweapon, smeansofdeath, modifieddamage, self.maxhealth, bundle.var_20cb8f4e47f3353e, {
          #iskillstreak: 1, #inflictor: inflictor
        });
      } else if(utility::issharedfuncdefined(#"killstreak", #"getmodifiedantikillstreakdamage")) {
        modifieddamage = self[[utility::getsharedfunc(#"killstreak", #"getmodifiedantikillstreakdamage")]](attacker, objweapon, smeansofdeath, damage, self.maxhealth, 4, 5, 25, 0, 350);
      }
    }

    data = {
      #objweapon: objweapon, #idflags: idflags, #partname: partname, #tagname: tagname, #modelname: modelname, #meansofdeath: smeansofdeath, #point: point, #direction_vec: direction_vec, #inflictor: inflictor, #attacker: attacker, #damage: damage, #victim: self
    };

    if(utility::issharedfuncdefined(#"killstreak", #"killstreakhit")) {
      [[utility::getsharedfunc(#"killstreak", #"killstreakhit")]](attacker, objweapon, self, smeansofdeath, modifieddamage, data);
    }

    self.damagetaken += modifieddamage;
    self.currenthealth -= modifieddamage;
    killstreak_utility::killstreak_updatedamagestate(self.currenthealth);

    if(isPlayer(attacker)) {
      if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
        var_7731d58f6f82f082 = {
          #mod: smeansofdeath, #direction_vec: direction_vec, #point: point, #objweapon: objweapon, #victim: self
        };
        attacker[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("", self.damagetaken >= self.maxhealth, 0, undefined, undefined, undefined, undefined, undefined, undefined, var_7731d58f6f82f082, undefined, 3);
      }
    }

    if(isPlayer(attacker.owner)) {
      if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback")) {
        attacker.owner[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("hitequip");
      }
    }

    if(self.damagetaken >= self.maxhealth) {
      streakname = self.streakinfo.streakname;
      damagetype = smeansofdeath;
      scorepopupname = "destroyed_" + streakname;
      leaderdialog = undefined;
      cardsplash = "callout_destroyed_" + streakname;
      skipdeathnotify = 1;

      if(isPlayer(attacker)) {
        if(utility::issharedfuncdefined(#"hud", #"teamplayercardsplash")) {
          thread[[utility::getsharedfunc(#"hud", #"teamplayercardsplash")]](cardsplash, attacker);
        }
      }

      if(utility::issharedfuncdefined(#"damage", #"onkillstreakkilled") && isDefined(attacker) && (isPlayer(attacker) || isDefined(attacker.owner))) {
        notifyattacker = self[[utility::getsharedfunc(#"damage", #"onkillstreakkilled")]](streakname, attacker, objweapon, damagetype, damage, scorepopupname, leaderdialog, cardsplash, skipdeathnotify);
      }

      thread Crash(gunner);
    }
  }
}

function private function_1e7a24b3b34a4208(var_d7e7d43e937ac478, var_321b6d152363a988) {
  if(isDefined(var_d7e7d43e937ac478) && isDefined(var_321b6d152363a988)) {
    centerpos = level.mapcenter ?? (0, 0, 0);
    directionvec = vectorNormalize(var_321b6d152363a988.origin - centerpos);
    directionvec = (directionvec[0], directionvec[1], 0);
    var_d7e7d43e937ac478 moveTo(var_321b6d152363a988.origin + directionvec * 5000, var_321b6d152363a988.animlength, var_321b6d152363a988.animlength);
    wait var_321b6d152363a988.animlength;
    var_321b6d152363a988 delete();
    var_d7e7d43e937ac478 delete();
  }
}

function private function_ef385e615a1a0ce4(gunship, chute) {
  self endon(#"death");
  self endon(#"crashing");
  level endon(#"game_ended");
  gunship endon(#"hash_e9ef59b646e54f90");
  self.damagetaken = 0;
  self.attractor = missile_createattractorent(self, 1000, 4096);
  bundle = level.streakglobals.streakbundles["gunship"];

  while(true) {
    self waittill(#"damage", damage, attacker, direction_vec, point, smeansofdeath, modelname, tagname, partname, idflags, objweapon);

    if(isDefined(level.teambased) && isPlayer(attacker) && attacker != self.owner && attacker.team == self.owner.team) {
      continue;
    }

    if(self.exploding) {
      continue;
    }

    self.damagetaken += damage;
    self.currenthealth -= damage;

    if(utility::issharedfuncdefined(#"damage", #"updatedamagefeedback") && objweapon) {
      var_7731d58f6f82f082 = {
        #mod: smeansofdeath, #direction_vec: direction_vec, #point: point, #objweapon: objweapon, #victim: self
      };
      attacker[[utility::getsharedfunc(#"damage", #"updatedamagefeedback")]]("", self.damagetaken >= self.maxhealth, 0, undefined, undefined, undefined, undefined, undefined, undefined, var_7731d58f6f82f082, undefined, 3);
    }

    if(self.damagetaken >= self.maxhealth) {
      if(bundle.var_39c08509e3fb7d26 && utility::issharedfuncdefined(#"player", #"doscoreevent")) {
        attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](bundle.var_39c08509e3fb7d26);
      }

      function_11c3f21f110300b4(gunship, chute);
    }
  }
}

function function_efe9c99b0cf41141() {
  self setscriptablepartstate("body_damage_light", "off");
  self setscriptablepartstate("body_damage_medium", "off");

  if(isDefined(self.flashlight)) {
    self.flashlight setscriptablepartstate("camera_damage_heavy", "off");
  }

  self setscriptablepartstate("contrails", "on");

  if(isDefined(self.leftwingfxent)) {
    self.leftwingfxent setscriptablepartstate("engine_blowout", "off");
    self.leftwingfxent setscriptablepartstate("body_damage_heavy", "off");
  }

  if(isDefined(self.rightwingfxent)) {
    self.rightwingfxent setscriptablepartstate("engine_blowout", "off");
    self.rightwingfxent setscriptablepartstate("body_damage_heavy", "off");
  }
}

function private function_2b92632daaa6b4c0() {
  self setscriptablepartstate("body_damage_light", "on");
  gunner = self.owner;

  if(isDefined(gunner) && gunner isusinggunship()) {
    if(isDefined(self.flashlight)) {
      self.flashlight setscriptablepartstate("camera_damage_light", "on");
    }

    gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_light_damage", #"damage_light", 1, undefined, "pilot");
  }
}

function private function_12540d67807e8391() {
  self setscriptablepartstate("body_damage_light", "off");
  self setscriptablepartstate("body_damage_medium", "on");
  gunner = self.owner;

  if(isDefined(gunner) && gunner isusinggunship()) {
    if(isDefined(self.flashlight)) {
      self.flashlight setscriptablepartstate("camera_damage_medium", "on");
    }

    gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_med_damage", #"damage_medium", 1, undefined, "pilot");
    gunner playlocalsound("veh_rex_air_gunship_dmg_alarm_plr");
    gunner setclienttriggeraudiozone("gunship_killstreak_damaged", 0.5);
  }
}

function private function_5c489b2269deec85() {
  self setscriptablepartstate("body_damage_medium", "off");
  self setscriptablepartstate("contrails", "off");
  thread function_eff4fc84e85bc7da();
  gunner = self.owner;

  if(isDefined(gunner) && gunner isusinggunship()) {
    if(isDefined(self.flashlight)) {
      self.flashlight setscriptablepartstate("camera_damage_heavy", "on");
    }

    gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_heavy_damage", #"damage_heavy", 1, undefined, "pilot");
  }
}

function private function_eff4fc84e85bc7da() {
  level endon(#"game_ended");

  if(isDefined(self.leftwingfxent)) {
    self.leftwingfxent setscriptablepartstate("engine_blowout", "on");
    self.leftwingfxent setscriptablepartstate("body_damage_heavy", "on");
  }

  randomwait = randomfloatrange(0.5, 1);
  hostmigration::function_e4966571d4968fe9(randomwait);

  if(isDefined(self.rightwingfxent)) {
    self.rightwingfxent setscriptablepartstate("engine_blowout", "on");
    self.rightwingfxent setscriptablepartstate("body_damage_heavy", "on");
  }
}

function private function_69e38913f7064023(owner) {
  self endon(#"death");
  self endon(#"hash_cb0010b7d6d040e6");
  level endon(#"game_ended");
  self.lifetimeendtime = int(level.gunshipsettings.gunship_lifetime * 1000 + gettime());
  timepassed = 0;
  currenttime = gettime();
  owner setclientomnvar("ui_gunship_arming_time_remaining", -1);

  while(timepassed < level.gunshipsettings.gunship_lifetime && isDefined(owner)) {
    timepassed += level.framedurationseconds;
    owner setclientomnvar("ui_killstreak_lifetime", 1 - timepassed / level.gunshipsettings.gunship_lifetime);

    if(level.gunshipsettings.gunship_lifetime - timepassed <= 10) {
      owner setclientomnvar("ui_gunship_arming_time_remaining", int(level.gunshipsettings.gunship_lifetime - timepassed));
    }

    waitframe();
  }
}

function private function_c3b770691f1a9620(gunner, streakinfo) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  halfwaytimeout = self.timeout * 0.5;
  wait halfwaytimeout;

  if(self.owner) {
    self.owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, undefined, #"halfway", 1);
  }

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    fadeouttime = 0.3;
    hostmigration::function_e4966571d4968fe9(halfwaytimeout - fadeouttime);
    level thread game_utility::fadetoblackforplayer(gunner, 1, fadeouttime);
    hostmigration::function_e4966571d4968fe9(fadeouttime);
    level thread game_utility::fadetoblackforplayer(gunner, 0, 0);
  } else {
    hostmigration::function_e4966571d4968fe9(halfwaytimeout);
  }

  thread function_1b107792000791bd(gunner, streakinfo);
}

function private watchgameend(gunner, streakinfo) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level utility::waittill_any("start_game_ended", "game_ended");
  thread function_1b107792000791bd(gunner, streakinfo);
}

function private function_1b107792000791bd(gunner, streakinfo) {
  self endon(#"death");
  self endon(#"crashing");
  level endon(#"game_ended");

  if(gunner) {
    gunner function_eb00542899b022bf(0);
  }

  var_b671a8d020efcaf4 = getdvarint(@ "hash_ed9c0ec25e8ecdc8", 0);

  if(var_b671a8d020efcaf4) {
    thread Crash(gunner);
    return;
  }

  self notify(#"leaving");
  self.var_b8aae568e66b4bc7 = 1;
  bundle = level.streakglobals.streakbundles["gunship"];

  if(level.gunshipsettings.var_2ecb46e24fe87e6d && gunner) {
    gunner function_7da926874a3a1ae8();
  }

  thread function_b4d0f6bb37e2191(gunner);

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    if(gunner) {
      gunner val::group_set("gunshipCutScene", 0);
    }

    self notify(#"hash_aa74550203874047");
    var_53f1604c636098d3 = utility::getStruct("cer_gunship_intro", "targetname");
    scene_struct = {};

    if(isDefined(var_53f1604c636098d3)) {
      sceneroot = structcopy(var_53f1604c636098d3, 1);
      scene_struct.origin = sceneroot.origin;
      scene_struct.angles = sceneroot.angles;
    } else {
      scene_struct.origin = self.origin;
      scene_struct.angles = vectortoangles(anglesToForward(self.angles));
    }

    var_ea3fd271e96a10c0 = 0;

    var_ea3fd271e96a10c0 = getdvarint(@ "hash_923725d8ac07cbfd", 0);

    if(gunner) {
      gunner painvisionoff();
    }

    if(!var_ea3fd271e96a10c0) {
      self.owner.animname = "Player 1";
      scene_struct.gunship = self;
      scene_struct scene::set_scriptbundle(bundle.var_80a291bed13e2b23 ?? "t10_killstreak_gunship_outro");
      scene::add_scene_func(scene_struct.script_scenescriptbundle, &function_1b23effa8130e6ed, "callback_done");
      scene_struct thread scene::play([self.owner], "shot_010", bundle.var_80a291bed13e2b23 ?? "t10_killstreak_gunship_outro");
    }
  }

  if(level.gunshipsettings.var_e41d5294c7366ac8) {
    thread function_201a7cd42d74f48b(streakinfo);
    return;
  }

  thread function_a2f4e65d5a45a14a(gunner, streakinfo);
}

function private function_1b23effa8130e6ed() {
  self.gunship notify(#"hash_d9caaa990d06a5b");

  if(self.gunship.owner) {
    self.gunship.owner clearclienttriggeraudiozone(0.5);
    self.gunship.owner.var_a114672548e6ddbd = undefined;
  }
}

function private function_42737e4347fea43c() {
  if(self.gunship.owner) {
    self.gunship.owner.var_a114672548e6ddbd = undefined;
  }
}

function private function_a2f4e65d5a45a14a(gunner, streakinfo) {
  var_ea3fd271e96a10c0 = 0;

  var_ea3fd271e96a10c0 = getdvarint(@ "hash_923725d8ac07cbfd", 0);

  if(level.gunshipsettings.var_b625d3773a2c5a1b && !var_ea3fd271e96a10c0) {
    self waittill(#"hash_d9caaa990d06a5b");
  }

  self notify(#"hash_cb0010b7d6d040e6");
  bundle = level.streakglobals.streakbundles["gunship"];
  self unlink();
  self rotateroll(30, 3);
  currentangles = self.angles;
  currentdir = anglesToForward(currentangles);

  if(self.owner) {
    self.owner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_leave", #"leave", 1, undefined, "pilot");
  }

  thread returnplayer(gunner);
  self moveTo(self.origin + currentdir * 50000, 10, 10, 0);
  function_210e0f73f58d72c(self.origin + currentdir * 50000);

  if(self getscriptablehaspart("audio_engine_sounds")) {
    self setscriptablepartstate("audio_engine_sounds", "off");
  }

  function_a43da3fdcb138100(0);
}

function private function_8571bbd28a99ad55(enemyteam, playersinrange) {
  var_bd3ada4f508f3620 = 0;
  var_d1d8378a64256171 = undefined;
  var_4a4f435567cb3978 = [];
  var_159b2d857206dbff = [];
  contents = trace::create_contents(0, 1, 0, 1, 1, 0);
  players = playersinrange ?? level.players;

  foreach(player in players) {
    if(!level.teambased && player != self.owner || player.team === enemyteam) {
      targetpos = player.origin;

      if(trace::ray_trace_passed(targetpos, targetpos + (0, 0, 1000), player, contents)) {
        var_4a4f435567cb3978[var_4a4f435567cb3978.size] = player;
        player.var_7a6fc5fb880e3493 = 1;
        continue;
      }

      var_159b2d857206dbff[var_159b2d857206dbff.size] = player;
      player.var_fcf52b46de87ed30 = 1;
    }
  }

  foreach(player in var_4a4f435567cb3978) {
    if(player.var_7a6fc5fb880e3493) {
      potentialtargets = player_utility::script_getplayersinradius(player.origin, level.gunshipsettings.var_b28f35adb63a9d70, enemyteam, var_159b2d857206dbff);

      if(potentialtargets.size > var_bd3ada4f508f3620) {
        var_bd3ada4f508f3620 = potentialtargets.size;
        var_d1d8378a64256171 = player;
      }
    }
  }

  foreach(player in level.players) {
    player.var_7a6fc5fb880e3493 = undefined;
    player.var_fcf52b46de87ed30 = undefined;
  }

  return var_d1d8378a64256171;
}

function private function_3963a1df84df7b48(bomb, enemyteam, lasttargetposition, starttimems, endtimems, currenttimems) {
  var_d1d8378a64256171 = undefined;

  if(!isDefined(lasttargetposition)) {
    var_d1d8378a64256171 = function_8571bbd28a99ad55(enemyteam);
  } else {
    var_ba6f378a7942ebab = distance2d(lasttargetposition, bomb.origin);
    searchrange = max(var_ba6f378a7942ebab, 200);
    playersinrange = player_utility::script_getplayersinradius(lasttargetposition, searchrange, enemyteam);
    var_d1d8378a64256171 = function_8571bbd28a99ad55(enemyteam, playersinrange);

    if(getdvarint(@ "hash_44b03914771df268", 0) != 0) {
      if(var_d1d8378a64256171.origin) {
        thread debug_utility::drawsphere(var_d1d8378a64256171.origin, searchrange, 0.1, (0, 1, 0));
      }
    }

  }

  retval = (0, 0, 0);

  if(isDefined(var_d1d8378a64256171)) {
    retval = var_d1d8378a64256171.origin;
  } else if(isDefined(lasttargetposition)) {
    retval = lasttargetposition;
  } else if(isDefined(level.mapcenter)) {
    retval = level.mapcenter;
  }

  if(getdvarint(@ "hash_44b03914771df268", 0) != 0) {
    thread debug_utility::drawsphere(retval, 200, 0.1, (1, 0, 0));
  }

  return retval;
}

function private function_201a7cd42d74f48b(streakinfo) {
  self endon(#"hash_e9ef59b646e54f90");
  self.owner unlink();
  self.var_ce6835d644d27b88 = 1;
  wait 10.5;
  bundle = level.streakglobals.streakbundles["gunship"];
  var_d8181378272cd2 = 0;
  var_2bc962a6da90ea81 = -2000;
  gunshipposition = self.origin;
  gunshipangles = self.angles;
  gunshipforward = anglesToForward(gunshipangles);
  startposition = (gunshipposition[0], gunshipposition[1], gunshipposition[2] + var_d8181378272cd2) + gunshipforward * var_2bc962a6da90ea81;
  var_82366194bc1e1a0b = vectortoangles(gunshipforward * -1);

  if(getdvarint(@ "hash_44b03914771df268", 0) != 0) {
    thread debug_utility::drawsphere(gunshipposition, 500, 30, (1, 0, 0));
    thread debug_utility::drawsphere(startposition, 500, 30, (0, 0, 1));
  }

  parent = spawn("script_model", startposition);
  parent setModel("tag_origin");
  parent.angles = var_82366194bc1e1a0b;
  chute = spawn("script_model", parent.origin);
  chute.angles = var_82366194bc1e1a0b;

  if(self.owner) {
    chute setentityowner(self.owner);
  }

  chute setModel(bundle.var_c84ddb73799cac4d ?? "veh9_mil_lnd_parachute_carepackage_mp");
  chute.animname = "gunship_chute";
  chute animation::setanimtree();
  chute linkTo(parent, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_6d416c47fdb13979 = "bomb_drop_chute";
  chute.animlength = animation::get_scr_animlength(chute.animname, var_6d416c47fdb13979);
  var_d7e7d43e937ac478 = spawn("script_model", startposition);
  var_d7e7d43e937ac478.angles = var_82366194bc1e1a0b;
  var_d7e7d43e937ac478 setModel("tag_origin");
  var_d7e7d43e937ac478.angles = var_82366194bc1e1a0b;
  var_321b6d152363a988 = spawn("script_model", var_d7e7d43e937ac478.origin);
  var_321b6d152363a988.angles = var_82366194bc1e1a0b;

  if(self.owner) {
    var_321b6d152363a988 setentityowner(self.owner);
  }

  var_321b6d152363a988 setModel(bundle.var_4bdad3f41f3a85be ?? "veh_t10_mil_air_gunboat_bomb_sled");
  var_321b6d152363a988.animname = "gunship_bomb_sled";
  var_321b6d152363a988 animation::setanimtree();
  var_321b6d152363a988 linkTo(var_d7e7d43e937ac478, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_d067e9053d9734ac = "bomb_drop_sled";
  var_321b6d152363a988.animlength = animation::get_scr_animlength(var_321b6d152363a988.animname, var_d067e9053d9734ac);
  bomb = spawn("script_model", parent.origin);
  bomb.angles = var_82366194bc1e1a0b;

  if(self.owner) {
    bomb setentityowner(self.owner);
  }

  bomb setCanDamage(1);
  bomb.currenthealth = level.gunshipsettings.var_b1e81140fcabe6ac;
  bomb.maxhealth = bomb.currenthealth;
  bomb.health = 99999;
  bomb.owner = self.owner;
  bomb.team = self.owner.team;
  bomb setModel(bundle.var_28c219e1a94416e0 ?? "veh_t10_mil_air_bomb_deltacharlie");
  bomb.animname = "gunship_bomb";
  bomb.weapon_name = bundle.projectileweapon ?? "veh_t10_mil_air_bomb_deltacharlie";
  bomb animation::setanimtree();
  bomb linkTo(parent, "tag_origin", (0, 0, 0), (0, 0, 0));
  var_41c507e9543cee = "bomb_drop";
  bomb.animlength = animation::get_scr_animlength(bomb.animname, var_41c507e9543cee);
  bomb.streakinfo = streakinfo;

  if(getdvarint(@ "hash_44b03914771df268", 0) != 0) {
    level thread debug_utility::drawline(parent.origin, parent.origin + anglesToForward(parent.angles) * 1000, 30, (1, 0, 0));
    level thread debug_utility::drawline(bomb.origin, bomb.origin + anglesToForward(bomb.angles) * 1000, 30, (0, 1, 0));
    level thread debug_utility::drawline(chute.origin, chute.origin + anglesToForward(chute.angles) * 1000, 30, (0, 0, 1));
  }

  bomb thread function_ef385e615a1a0ce4(self, chute);
  thread function_a2f4e65d5a45a14a(self.owner, streakinfo);
  thread function_1e7a24b3b34a4208(var_d7e7d43e937ac478, var_321b6d152363a988);

  bomb thread animation::anim_single_solo(bomb, var_41c507e9543cee);
  chute thread animation::anim_single_solo(chute, var_6d416c47fdb13979);
  var_321b6d152363a988 thread animation::anim_single_solo(var_321b6d152363a988, var_d067e9053d9734ac);
  bomb thread function_5ac7b12489f7a57e(self);
  function_5fdfda2b36a06947(parent, startposition, bomb.animlength, self.enemyteam);

  if(isDefined(bomb)) {
    bomb function_7c7528f18f28de22();
  }
}

function private function_7c7528f18f28de22(contactpoint, force) {
  self notify(#"hash_bedef8920634c0a6");
  self endon(#"monitorimpactend");
  self unlink();
  var_6c756bdd1c66de0 = 500;
  var_54f5cce3f0e25b20 = anglestoright(self.angles);
  var_6fc4450d22b6d93f = anglestoup(self.angles);
  var_9e922f60b00adbff = anglesToForward(self.angles);
  self physicslaunchserver(self.origin, (0, 0, -1 * var_6c756bdd1c66de0 * 400));
  killcament = spawn("script_model", self.origin + (-500, 0, 0));
  killcament setscriptmoverkillcam("airstrike");
  killcament linkTo(self);
  killcament.starttime = gettime();
  self.killcament = killcament;

  if(isDefined(self.killcament) && !self.killcament.linked) {
    self.killcament linkTo(self, "tag_origin", (-500, 0, 0), (0, 0, 0));
  }

  self.physicsactivated = 1;
  thread monitorimpact();
  waitframe();
  self physics_applyimpulse(self.origin, (0, 0, -1 * var_6c756bdd1c66de0 * 400));
  wait 0.05;
  self physics_applyimpulse(self.origin + 100 * var_6fc4450d22b6d93f, var_6c756bdd1c66de0 * 50 * var_54f5cce3f0e25b20);
  wait 0.05;
  self physics_applyimpulse(self.origin + -100 * var_6fc4450d22b6d93f, var_6c756bdd1c66de0 * 20 * var_9e922f60b00adbff);
  wait 0.05;

  while(isDefined(self)) {
    self physics_applyimpulse(self.origin, (0, 0, -1 * var_6c756bdd1c66de0 * 33));
    wait 0.05;
  }
}

function private monitorimpact(delay) {
  monitorimpactend();
  self endon(#"monitorimpactend");
  self.monitoringimpact = 1;
  bundle = level.streakglobals.streakbundles["gunship"];
  self physics_registerforcollisioncallback();
  monitorimpactinternal(delay);

  if(isDefined(self)) {
    thread monitorimpactend();
  }
}

function private monitorimpactend() {
  if(!self.monitoringimpact) {
    return;
  }

  self notify(#"monitorimpactend");
  self.monitoringimpact = undefined;
  bundle = level.streakglobals.streakbundles["gunship"];
  self physics_unregisterforcollisioncallback();
}

function private monitorimpactinternal(delay) {
  self endon(#"death");
  self endon(#"exploded");

  if(isDefined(delay)) {
    wait delay;
  }

  var_a0dc21757f0d4d96 = 0;
  firstimpact = 0;

  while(true) {
    self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);

    if(self.exploding) {
      continue;
    }

    if(!firstimpact) {
      if(isDefined(self.killcament)) {
        self.killcament unlink();
        self.killcament.linked = 0;
      }

      firstimpact = 1;
      explodeinfo = {};
      explodeinfo.param1 = body0;
      explodeinfo.param2 = body1;
      explodeinfo.param3 = flag0;
      explodeinfo.param4 = flag1;
      explodeinfo.param5 = position;
      explodeinfo.param6 = normal;
      explodeinfo.param7 = impulse;
      explodeinfo.param8 = ent;
      function_6c2c70a343a49fd0(explodeinfo);
    }
  }
}

function private function_11c3f21f110300b4(gunship, chute) {
  self.exploding = 1;

  if(isDefined(self.owner)) {
    self radiusdamage(self.origin, level.gunshipsettings.var_b28f35adb63a9d70, level.gunshipsettings.bombmaxdamage, level.gunshipsettings.bombmindamage, self.owner, "MOD_EXPLOSIVE", self.weapon_name);
  }

  physicsexplosionsphere(self.origin, level.gunshipsettings.var_4568e4427c094610, level.gunshipsettings.var_10d024f3e1978f85, level.gunshipsettings.var_1b5b99ac89b38d47);
  earthquake(level.gunshipsettings.var_db3a7294c8e2dd4c, level.gunshipsettings.var_5040220f808d8fe2, self.origin, level.gunshipsettings.var_8873162f0a9643fc);
  self setscriptablepartstate("air_explosion", "on", 0);
  self setscriptablepartstate("visibility", "hide", 0);

  if(isDefined(chute)) {
    chute delete();
  }

  gunship notify(#"hash_e9ef59b646e54f90");
  self notify(#"exploded");
  function_4bef7662b6c2c08a(self.owner, self.streakinfo);
  wait 0.5;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_6c2c70a343a49fd0(explodeinfo) {
  self.exploding = 1;

  if(isDefined(self.owner)) {
    self radiusdamage(self.origin, level.gunshipsettings.var_b28f35adb63a9d70, level.gunshipsettings.bombmaxdamage, level.gunshipsettings.bombmindamage, self.owner, "MOD_EXPLOSIVE", self.weapon_name);
  }

  physicsexplosionsphere(self.origin, level.gunshipsettings.var_4568e4427c094610, level.gunshipsettings.var_10d024f3e1978f85, level.gunshipsettings.var_1b5b99ac89b38d47);
  earthquake(level.gunshipsettings.var_db3a7294c8e2dd4c, level.gunshipsettings.var_5040220f808d8fe2, self.origin, level.gunshipsettings.var_8873162f0a9643fc);
  thread function_cabd8c60dde2905b(explodeinfo);
  function_4bef7662b6c2c08a(self.owner, self.streakinfo);
}

function private function_4bef7662b6c2c08a(player, streakinfo) {
  if(isDefined(player) && isDefined(streakinfo)) {
    player killstreak_utility::recordkillstreakendstats(streakinfo);
  }
}

function private function_cabd8c60dde2905b(explodeinfo) {
  fxent = self;

  if(isDefined(explodeinfo) && explodeinfo.msg == "explode_collision") {
    worldup = (0, 0, 1);
    surfacenormal = explodeinfo.param6;
    self.angles = vectortoangles(surfacenormal);
    angledirection = vectordot(surfacenormal, worldup);

    if(angledirection >= 0.7) {
      self setscriptablepartstate("ground_explosion", "on", 0);
    } else {
      self setscriptablepartstate("air_explosion", "on", 0);
    }
  } else {
    self setscriptablepartstate("ground_explosion", "on", 0);
  }

  self setscriptablepartstate("visibility", "hide", 0);
  wait 0.5;

  if(isDefined(self)) {
    self delete();
  }
}

function private function_5fdfda2b36a06947(parent, startposition, totaltimesec, enemyteam) {
  wait 1;
  totaltimesec -= 1;
  totaltimems = int(totaltimesec * 1000);
  endtimems = gettime() + totaltimems;
  starttimems = gettime();
  currenttimems = starttimems;
  var_5132ecf2816a8696 = totaltimems / 4;
  var_bf668a6eb28a4509 = var_5132ecf2816a8696;
  owner = self.owner;
  targetposition = undefined;

  while(currenttimems < endtimems) {
    elapsedtimems = currenttimems - starttimems;
    timeleftms = totaltimems - elapsedtimems;
    timeleftsec = timeleftms / 1000;
    var_7ddc0257e00b9514 = (var_5132ecf2816a8696 - elapsedtimems < 0 ? 0 : var_5132ecf2816a8696 - elapsedtimems) / 1000;
    var_bd9f07e722674e7d = (timeleftms < var_bf668a6eb28a4509 ? timeleftms : var_bf668a6eb28a4509) / 1000;
    lasttargetposition = targetposition;
    targetposition = function_3963a1df84df7b48(parent, enemyteam, lasttargetposition, starttimems, endtimems, currenttimems);
    parent moveTo((targetposition[0], targetposition[1], startposition[2]), timeleftsec, var_7ddc0257e00b9514, var_bd9f07e722674e7d);
    waittime = timeleftsec < 0.1 ? timeleftsec : 0.1;
    wait waittime;
    currenttimems = gettime();
  }
}

function private function_5ac7b12489f7a57e(gunship) {
  self endon(#"hash_bedef8920634c0a6");
  gunship endon(#"hash_e9ef59b646e54f90");
  gunship endon(#"death");
  gunship endon(#"crashing");
  gunship endon(#"leaving");
  level endon(#"game_ended");
  self.velocity = (0, 0, 0);

  while(true) {
    self.lastorigin = self.origin;
    wait level.framedurationseconds;
    self.velocity = (self.origin - self.lastorigin) / level.framedurationseconds;
  }
}

function private function_210e0f73f58d72c(destination) {
  while(isDefined(self) && self.origin != destination) {
    waitframe();
  }
}

function private function_3c833f36d79e4cbe(gunner, exitaction, streakinfo) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  level endon(#"game_ended");
  gunner waittill(exitaction);

  if(exitaction == "player_fatal_death") {
    thread function_1b107792000791bd(gunner, streakinfo);
    return;
  }

  thread Crash(gunner);
}

function private function_a780979c2ed97570(gunner) {
  self endon(#"death", #"crashing", #"leaving");
  gunner endon(#"disconnect");
  level waittill(#"game_ended");
  gunner killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "off");
  gunner setclientomnvar("ui_gunship_hud", 0);

  if(self.owner && self.streakinfo) {
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"killstreak"][#"hash_bf17c172d25e8b3d"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self.owner[[var_32dbca3143d9c4a5]](self.streakinfo);
    }
  }
}

function private function_9856b690be332ab4(veh, owner) {
  veh endon(#"death");
  veh endon(#"leaving");
  veh endon(#"crashing");
  level endon(#"game_ended");
  owner endon(#"disconnect");

  if(owner.var_b4cfe5a580d97b4f) {
    return;
  }

  owner notifyonplayercommand("inputReceivedFlares", "+smoke");

  while(true) {
    cmd = owner utility::waittill_any_return("inputReceivedFlares", "deployDebugFlare");

    if(!isDefined(veh)) {
      break;
    }

    if(!isDefined(cmd)) {
      continue;
    }

    if(cmd == "<dev string:x24>") {
      veh thread function_7924d9967f3a63c3();
      veh killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "<dev string:x35>" + "<dev string:x3d>", #"flares", 1, undefined, "<dev string:x45>");
      continue;
    }

    if(cmd == "inputReceivedFlares") {
      if(utility::issharedfuncdefined(#"flare_system", #"hash_1101719e6ff74ce")) {
        if(veh[[utility::getsharedfunc(#"flare_system", #"hash_1101719e6ff74ce")]]()) {
          if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
            [[utility::getsharedfunc(#"flares", #"reducereserves")]](veh);
          }

          var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

          if(isDefined(var_32dbca3143d9c4a5)) {
            self[[var_32dbca3143d9c4a5]](0);
          }

          veh thread function_7924d9967f3a63c3();
          veh thread function_76f7b62145f8c09c(veh, owner);
          veh thread function_e66799a10331deb9(veh, owner);
          veh killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_flares", #"flares", 1, undefined, "pilot");
        }
      }

      function_83c7bdbb14db33c4(veh, owner);
    }
  }
}

function private function_e66799a10331deb9(veh, owner) {
  if(owner.var_b4cfe5a580d97b4f) {
    return;
  }

  if(self.flaresystem.lockontimegraceperiod) {
    var_3e6b7a81a9e11033 = self.flaresystem.lockontimegraceperiod * 0.001;
    wait var_3e6b7a81a9e11033;
    var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

    if(isDefined(var_32dbca3143d9c4a5)) {
      self[[var_32dbca3143d9c4a5]](1);
    }

    return;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](1);
  }
}

function private function_76f7b62145f8c09c(veh, owner) {
  if(owner.var_b4cfe5a580d97b4f) {
    return;
  }

  for(i = 0; i < level.gunshipsettings.var_da5345e316d69de5; i++) {
    owner setclientomnvar("ui_killstreak_flares_cooldown", i + 1);
    wait 1;
  }

  var_32dbca3143d9c4a5 = level.sharedfuncs[#"flare_system"][#"hash_93285145eafb4db4"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    self[[var_32dbca3143d9c4a5]](1);
  }

  function_83c7bdbb14db33c4(veh, owner);
}

function private function_83c7bdbb14db33c4(veh, owner) {
  if(owner.var_b4cfe5a580d97b4f) {
    return;
  }

  if(utility::issharedfuncdefined(#"flare_system", #"hash_aa84d9f6a2574574")) {
    if(veh[[utility::getsharedfunc(#"flare_system", #"hash_aa84d9f6a2574574")]]()) {
      owner setclientomnvar("ui_killstreak_flares_available", 1);
      return;
    }

    owner setclientomnvar("ui_killstreak_flares_available", 0);
  }
}

function private function_8cbfb7e011013aaa(gunner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  level endon(#"game_ended");
  self.velocity = (0, 0, 0);

  while(true) {
    self.lastorigin = self.origin;
    wait level.framedurationseconds;
    self.velocity = (self.origin - self.lastorigin) / level.framedurationseconds;
  }
}

function function_53e8b64eb5551bc7(owner, streakinfo, angle, anglevector, gunshipintro, var_f0574b4cc0f1975a) {
  gunship = spawn("script_model", var_f0574b4cc0f1975a.origin);
  gunship setModel(level.gunshipsettings.var_8625e7a185efd6a9);
  gunship setCanDamage(1);
  gunship.currenthealth = level.gunshipsettings.gunshiphealth;
  gunship.maxhealth = gunship.currenthealth;
  gunship.health = 99999;
  gunship.owner = owner;
  gunship.team = owner.team;
  gunship.enemyteam = team_utility::getotherteam(owner.team);
  gunship.gunshipintro = gunshipintro;
  gunship.var_f0574b4cc0f1975a = var_f0574b4cc0f1975a;
  gunship.ispiloted = 1;
  gunship.timeout = level.gunshipsettings.gunship_lifetime;

  if(utility::issharedfuncdefined(#"gunship", #"attachxrays")) {
    gunship = [[utility::getsharedfunc(#"gunship", #"attachxrays")]](gunship);
  }

  gunship.missileloaded = 1;
  hellfiretarget = spawn("script_model", gunship.origin);
  hellfiretarget setModel("tag_origin");
  gunship.hellfiretarget = hellfiretarget;

  if(game_utility::islargemap()) {
    var_f0574b4cc0f1975a thread function_4186d441fa667f7c(gunship);
  }

  gunship sentientpoolmanager::registersentient("Killstreak_Air", owner, undefined, undefined, 1, 0);
  gunship killstreak_utility::function_b555369eba6b0252(1, level.gunshipsettings.var_af7b727c426a923e, &function_2b92632daaa6b4c0);
  gunship killstreak_utility::function_b555369eba6b0252(2, level.gunshipsettings.var_7063645f39c4e8a9, &function_12540d67807e8391);
  gunship killstreak_utility::function_b555369eba6b0252(3, level.gunshipsettings.var_268c9e4d27c54be8, &function_5c489b2269deec85);

  timeoutoverride = getdvarint(@ "hash_fa402c92e4148a39", level.gunshipsettings.gunship_lifetime);
  var_ae24eaad32921ae2 = getdvarint(@ "hash_2c01d701bac5d9d3", 0);
  var_7fe73e19f465f7fa = getdvarint(@ "hash_89d68c6d998d0ebb", 0);

  if(var_ae24eaad32921ae2 || var_7fe73e19f465f7fa) {
    timeoutoverride = 9999;
  }

  var_665e2fab7c9a2e9a = getdvarint(@ "hash_e7993fd91f348e3b", 0);

  if(var_665e2fab7c9a2e9a) {
    timeoutoverride = 1;
  }

  gunship.timeout = timeoutoverride;

  if(isDefined(level.var_ac31aff8b6606951)) {
    gunship.timeout = level.var_ac31aff8b6606951;
  }

  gunship.flaresreservecount = level.gunshipsettings.var_3704670b1d6e922d;
  gunship.streakinfo = streakinfo;
  gunship.streakinfo.var_bbd40c52f0758e34 = 1;
  gunship scriptmoveroutline();
  gunship scriptmoverthermal();
  gunship setotherent(owner);
  bundle = level.streakglobals.streakbundles["gunship"];
  var_854ac459327c7548 = bundle.minimapicon ?? "hud_icon_minimap_killstreak_gunship";
  gunship.minimapid = gunship objidpoolmanager::createobjective(var_854ac459327c7548, gunship.team, 1, 1, 1);
  objidpoolmanager::function_e4d6a71507372662(gunship.minimapid, 0);
  function_38c992e07c477802(gunship.minimapid, 1);

  if(isDefined(level.var_6f47ece75eebb413)) {
    profilestart();
    gunship.var_16f8fcd927d3c930 = gunship namespace_9d8e359c3b1041e5::killstreak_registerminimapinfosharedfunc(bundle, #"gunship");
    profilestop();
    function_38c992e07c477802(gunship.var_16f8fcd927d3c930, 1);
  }

  namespace_9d8e359c3b1041e5::function_f6af4ffa6dbb4645("gunship", "on");
  killstreak_shared::function_9fc2f7ee10890d99("gunship");
  gunship linkTo(var_f0574b4cc0f1975a, "tag_origin", anglevector, (0, angle + 90, -30));
  level notify(#"hash_a5a8563d907d6bf0", gunship);
  return gunship;
}

function private function_b33d2bec95a94e73(plane) {
  plane endon(#"death");
  plane endon(#"crashing");
  plane endon(#"leaving");
  self endon(#"disconnect");
  level endon(#"game_ended");
  wait 0.05;
  thread function_4f7e689b6532ee06(plane);
  thread function_6d8f1aa29c2ffa67(plane);
  thread function_2530661b7c14cb96(plane);
}

function private function_4f7e689b6532ee06(plane) {
  plane endon(#"death");
  plane endon(#"crashing");
  plane endon(#"leaving");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    self setclientomnvar("ui_gunship_coord1_posx", int(plane.origin[0]));
    self setclientomnvar("ui_gunship_coord1_posy", int(plane.origin[1]));
    self setclientomnvar("ui_gunship_coord1_posz", int(plane.origin[2]));
    wait 0.5;
  }
}

function private function_6d8f1aa29c2ffa67(plane) {
  plane endon(#"death");
  plane endon(#"crashing");
  plane endon(#"leaving");
  self endon(#"disconnect");
  level endon(#"game_ended");
  waitframe();
  self setclientomnvar("ui_gunship_coord2_posx", int(self.origin[0]));
  self setclientomnvar("ui_gunship_coord2_posy", int(self.origin[1]));
  self setclientomnvar("ui_gunship_coord2_posz", int(self.origin[2]));
}

function private function_2530661b7c14cb96(plane) {
  plane endon(#"death");
  plane endon(#"crashing");
  plane endon(#"leaving");
  self endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    starttrace = self getvieworigin();
    endtrace = starttrace + anglesToForward(self getplayerangles()) * 15000;
    endpos = physicstrace(starttrace, endtrace);
    self setclientomnvar("ui_gunship_coord3_posx", int(endpos[0]));
    self setclientomnvar("ui_gunship_coord3_posy", int(endpos[1]));
    self setclientomnvar("ui_gunship_coord3_posz", int(endpos[2]));
    wait 0.1;
  }
}

function private function_6b3f5c495f61451d() {
  self endon(#"death");
  var_ee4c6e2afcb5b82c = 10;
  rotatetime = level.gunship_speed["rotate"] / 360 * var_ee4c6e2afcb5b82c;
  self rotateYaw(self.angles[2] + var_ee4c6e2afcb5b82c, rotatetime, rotatetime, 0);
  degreespersecond = 360 / level.gunship_speed["rotate"];
  var_47a3f478a98f61d5 = degreespersecond * 0.0174533;
  level.gunship_magnitude = var_47a3f478a98f61d5 * 9000;

  while(true) {
    self rotateYaw(360, level.gunship_speed["rotate"]);
    wait level.gunship_speed["rotate"];
  }
}

function private function_7667d244fcb9de09(gunner) {
  level thread game_utility::fadetoblackforplayer(gunner, 1);
  wait 1;
  level thread game_utility::fadetoblackforplayer(gunner, 0, 0.3);
}

function private function_e2447fc882111230(gunner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  gunner function_4733bbf1b2fafcab("");

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    function_7667d244fcb9de09(gunner);
  }

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
      if(level.gunship_animtype == 1) {
        function_7be0e9ca69392745(self.gunshipintro);
      } else {
        gunner function_567600cd70aa0f85(self.gunshipintro);
      }
    }

    self.streakinfo notify(#"killstreak_finished_with_deploy_weapon");
    return;
  }

  bundle = level.streakglobals.streakbundles["gunship"];
  gunner function_6a8dc30f1a6c4838();
  gunner inventory_utility::_giveweapon(level.gunshipsettings.var_dd4272f777baf396, undefined, undefined, 1);
  gunner inventory_utility::_giveweapon(level.gunshipsettings.var_8969fe590c36e582, undefined, undefined, 1);
  gunner inventory_utility::_giveweapon(level.gunshipsettings.var_3edfb285d2efa861, undefined, undefined, 1);
  gunner inventory_utility::_switchtoweaponimmediate(level.gunshipsettings.var_dd4272f777baf396);
  gunner val::set("gunship_weap_swap_safety", "weapon_switch", 0);

  if(isDefined(level.gunshipvisionset)) {
    self.currentvisionset = level.gunshipvisionset;
  } else {
    self.currentvisionset = bundle.var_267384a0c5d77a8a;

    if(isDefined(level.mapname) && (issubstr(level.mapname, "_shipment") || issubstr(level.mapname, "mp_skerries"))) {
      self.currentvisionset = bundle.var_f50cdf51c024eae2;
    }
  }

  waitframe();
  gunner cameraunlink();

  if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
    if(level.gunship_animtype == 1) {
      function_7be0e9ca69392745(self.gunshipintro);
    } else {
      gunner function_567600cd70aa0f85(self.gunshipintro);
    }
  }

  self.camera = spawn("script_model", self.origin - (0, 0, 20));
  self.camera setModel("tag_player");
  self.camera.angles = vectortoangles(self.var_f0574b4cc0f1975a.origin - self.camera.origin);
  self.camera linkTo(self);

  if(isbot(gunner)) {
    gunner cameralinkTo(self.camera, "tag_player");
    return;
  }

  arcclamps = function_a4a53c100050ed22(bundle);
  gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_engage", #"engage", 1, undefined, "pilot");
  gunner.usinggunship = 1;
  gunner.var_f92369164340ad6e = 1;
  gunner playerlinkweaponviewtodelta(self.camera, "tag_player", 1, arcclamps[0], arcclamps[1], arcclamps[2], arcclamps[3], 0, 1, 1);
  gunner playerlinkedsetviewznear(0);

  if(isDefined(self.currentvisionset)) {
    gunner function_4733bbf1b2fafcab(self.currentvisionset);
  }

  gunner setplayerangles(self.camera.angles);

  if(level.gunshipsettings.var_15b893825838499f) {
    gunner val::set("gunshipInUse", "ads", 1);
  }

  gunner setcinematicmotionoverride("player_gunship_ride_mp");
  gunner thread killstreak_utility::function_785239235d790099("65_instant_noscale");
  gunner killstreak_utility::function_d546aaa588f088c3(self.streakinfo.streakname, "on");
  gunner setclientomnvar("ui_gunship_hud", 1);
  gunner setclientomnvar("ui_killstreak_weapon_1_ammo", gunner getweaponammoclip(level.gunshipsettings.var_dd4272f777baf396));
  gunner setclientomnvar("ui_killstreak_weapon_2_ammo", gunner getweaponammoclip(level.gunshipsettings.var_8969fe590c36e582));
  gunner setclientomnvar("ui_killstreak_weapon_3_ammo", gunner getweaponammoclip(level.gunshipsettings.var_3edfb285d2efa861));
  gunner setclientomnvar("ui_killstreak_countdown", gettime() + int(self.timeout * 1000));
  gunner setclientomnvar("ui_killstreak_health", self.currenthealth / self.maxhealth);
  gunner setclientomnvar("ui_killstreak_flares", self.flaresreservecount);
  gunner setclientomnvar("ui_killstreak_damage_state", 0);
  gunner shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_mp", #"top", self.timeout, 0);
  gunner shellshock_utility_cpmp::_stopshellshock();
  params = {
    #var_4c96a742e6e746c9: 1, #var_4ef38b0aefb507c6: bundle.var_f057b69340b14a5c, #var_d33b439c3dce3f3d: bundle.var_598d79add3230927, #hideoverlaytargetmarkerfriendly: bundle.hideoverlaytargetmarkerfriendly
  };
  gunner killstreak_shared::killstreak_assigntargetmarkers(params);
  self.owner thread function_fc87adc3374cc9b3(self);
  gunner thread function_b33d2bec95a94e73(self);
  thread function_18746fa344d836f1(level.gunshipsettings.var_dd4272f777baf396);
}

function private function_6a8dc30f1a6c4838() {
  weaplist = self getweaponslistprimaries();
  var_872582c52643b61e = [];
  meleeoverrideweapon = self getweaponmeleeslot();

  foreach(weap in weaplist) {
    ismeleeoverrideweapon = !isnullweapon(meleeoverrideweapon) && weap == meleeoverrideweapon;

    if(!weap.isalternate) {
      clipammo = self getweaponammoclip(weap);
      stockammo = self getweaponammostock(weap);
      ismeleeoverrideweapon = ismeleeoverrideweapon;
      altweapon = weap getaltweapon();
      altclipammo = self getweaponammoclip(altweapon);
      altstockammo = self getweaponammostock(altweapon);
      weaponentry = {
        #altstockammo: altstockammo, #altclipammo: altclipammo, #altweapon: altweapon, #ismeleeoverrideweapon: ismeleeoverrideweapon, #stockammo: stockammo, #clipammo: clipammo, #weap: weap
      };
      var_872582c52643b61e[var_872582c52643b61e.size] = weaponentry;
      inventory_utility::_takeweapon(weap);
    }
  }

  self.var_6ad7cfadfe8874f = var_872582c52643b61e;
}

function private function_6ec39bdad539663(player) {
  if(isDefined(self.var_6ad7cfadfe8874f)) {
    foreach(weaponentry in self.var_6ad7cfadfe8874f) {
      if(!self hasweapon(weaponentry.weap)) {
        inventory_utility::_giveweapon(weaponentry.weap, undefined, undefined, 1);
        self setweaponammostock(weaponentry.weap, weaponentry.stockammo);
        self setweaponammoclip(weaponentry.weap, weaponentry.clipammo);
        item_weapon::function_d6a514964e1e7f2c(weaponentry.weap);
        altweapon = weaponentry.weap getaltweapon();

        if(!isnullweapon(altweapon)) {
          self setweaponammoclip(altweapon, weaponentry.altclipammo);
          self setweaponammostock(altweapon, weaponentry.altstockammo);
        }

        if(weaponentry.ismeleeoverrideweapon) {
          self assignweaponmeleeslot(weaponentry.weap);
        }
      }
    }

    self.var_6ad7cfadfe8874f = undefined;
  }
}

function private function_fc87adc3374cc9b3(gunship) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  gunship endon(#"death");
  gunship endon(#"crashing");
  gunship endon(#"leaving");
  var_4565558cb4444c1e = [];
  bundle = killstreak::function_85b2d8e857ab4898("gunship");

  foreach(data in bundle.var_e0715b47471288fb) {
    var_4565558cb4444c1e[var_4565558cb4444c1e.size] = data.killstreakname;
  }

  killstreak_shared::function_505d16f50dee75d2(var_4565558cb4444c1e);
}

function private function_a4a53c100050ed22(bundle) {
  rightarcclamp = 100;
  leftarcclamp = 100;
  toparcclamp = 17;
  bottomarcclamp = 90;

  foreach(map in bundle.var_5eff0b1b3fceefe8) {
    if(issubstr(level.mapname, map.name)) {
      if(isDefined(map.rightarcclamp)) {
        rightarcclamp = map.var_458d45cf385909d0;
      }

      if(isDefined(map.leftarcclamp)) {
        leftarcclamp = map.var_9ea04823d5df50ad;
      }

      if(isDefined(map.toparcclamp)) {
        toparcclamp = map.var_6bc4800d0cd0d83d;
      }

      if(isDefined(map.bottomarcclamp)) {
        bottomarcclamp = map.var_6281572a9316eea3;
      }

      break;
    }
  }

  if(getdvarint(@ "hash_a9dd72f919820c3c", -1) >= 0) {
    rightarcclamp = getdvarint(@ "hash_a9dd72f919820c3c", -1);
  }

  if(getdvarint(@ "hash_f6f54c4504a08e99", -1) >= 0) {
    leftarcclamp = getdvarint(@ "hash_f6f54c4504a08e99", -1);
  }

  if(getdvarint(@ "hash_be524367b2923ffd", -1) >= 0) {
    toparcclamp = getdvarint(@ "hash_be524367b2923ffd", -1);
  }

  if(getdvarint(@ "hash_276a14d37ceed71f", -1) >= 0) {
    bottomarcclamp = getdvarint(@ "hash_276a14d37ceed71f", -1);
  }

  return [rightarcclamp, leftarcclamp, toparcclamp, bottomarcclamp];
}

function private function_4c84ff3a304c29a8(gunner) {
  gunner endon(#"disconnect");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  level endon(#"game_ended");

  if(!utility::ismp()) {
    return;
  }

  if(!level.gunship_lockon) {
    return;
  }

  thread function_e656bbfbca2f200a(gunner);

  while(true) {
    if(gunner adsButtonPressed()) {
      currentweapon = gunner getcurrentweapon();

      if(currentweapon.basename == level.gunshipsettings.var_dd4272f777baf396) {
        function_888a33d29f7ae304(gunner, 1);
        self notify(#"gunship_reset_hellfire_lockon");
      }
    }

    waitframe();
  }
}

function private function_e656bbfbca2f200a(gunner) {
  gunner endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    result = utility::waittill_any_return("death", "leaving", "crashing", "gunship_reset_hellfire_lockon");

    if(utility::issharedfuncdefined(#"gunship", #"resetmissilelauncherlocking")) {
      gunner[[utility::getsharedfunc(#"gunship", #"resetmissilelauncherlocking")]]();
    }

    gunner.var_81818553befe6f26 = undefined;
    gunner setclientomnvar("ui_gunship_hellfire_lockon", 0);

    if(result != "gunship_reset_hellfire_lockon") {
      break;
    }
  }
}

function private function_888a33d29f7ae304(gunner, var_9c25cb51814c9a55) {
  gunner endon(#"disconnect");
  level endon(#"game_ended");

  while(gunner adsButtonPressed()) {
    if((gunner playerads() >= 0.95 || var_9c25cb51814c9a55) && self.missileloaded) {
      gunner.missilelauncheruseentered = 1;
      targets = [];

      if(utility::issharedfuncdefined(#"gunship", #"hash_aad609da4b585443")) {
        targets = [[utility::getsharedfunc(#"gunship", #"hash_aad609da4b585443")]](0);
      }

      if(targets.size == 0) {
        self notify(#"gunship_reset_hellfire_lockon");
        waitframe();
        continue;
      }

      targets = sortbydistance(targets, gunner.origin);

      if(!isDefined(gunner.missilelauncherstage)) {
        gunner.missilelauncherstage = 0;
      }

      if(gunner.missilelauncherstage == 0) {
        stingtargstruct = undefined;
        var_f61de127e3e153d4 = 0;

        foreach(target in targets) {
          if(!isDefined(target)) {
            continue;
          }

          stingtargstruct = function_cedefdba23f6afbf(gunner, target);

          if(isDefined(stingtargstruct)) {
            break;
          }
        }

        if(!isDefined(stingtargstruct)) {
          self notify(#"gunship_reset_hellfire_lockon");
          waitframe();
          continue;
        }

        gunner.missilelaunchertarget = stingtargstruct.target;
        gunner.missilelauncherlockstarttime = gettime();
        gunner.missilelauncherlostsightlinetime = 0;

        if(isDefined(gunner.missilelaunchertarget)) {
          weapon_utility::addlockedon(gunner.missilelaunchertarget, gunner);
        }

        thread function_a1faa2ee4488ae67(gunner);
        gunner.missilelauncherstage = 1;
      }

      if(gunner.missilelauncherstage == 1) {
        var_5ed7b2e80af86e68 = function_cedefdba23f6afbf(gunner);

        if(!isDefined(var_5ed7b2e80af86e68)) {
          self notify(#"gunship_reset_hellfire_lockon");
          waitframe();
          continue;
        }

        timepassed = gettime() - gunner.missilelauncherlockstarttime;

        if(timepassed < 500) {
          waitframe();
          continue;
        }

        self notify(#"hash_c4d84e330ea3aed6");
        thread function_2e4fa5dec9af748b(gunner);
        gunner.missilelauncherstage = 2;
      }

      if(gunner.missilelauncherstage == 2) {
        var_5ed7b2e80af86e68 = function_cedefdba23f6afbf(gunner);

        if(!isDefined(var_5ed7b2e80af86e68)) {
          self notify(#"gunship_reset_hellfire_lockon");
          waitframe();
          continue;
        }

        if(!gunner.var_81818553befe6f26) {
          gunner setclientomnvar("ui_gunship_hellfire_lockon", 1);
          gunner.var_81818553befe6f26 = 1;

          if(utility::issharedfuncdefined(#"gunship", #"hash_b0da44ffae9de781")) {
            gunner[[utility::getsharedfunc(#"gunship", #"hash_b0da44ffae9de781")]](var_5ed7b2e80af86e68);
          }

          waitframe();
          continue;
        }
      }
    }

    waitframe();
  }
}

function private function_a1faa2ee4488ae67(gunner) {
  gunner endon(#"disconnect");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"explode");
  self endon(#"gunship_reset_hellfire_lockon");
  self endon(#"hash_c4d84e330ea3aed6");
  level endon(#"game_ended");
  bundle = level.streakglobals.streakbundles["gunship"];

  while(true) {
    gunner playlocalsound(level.gunshipsettings.var_86e7453202e9136e);
    gunner playRumbleOnEntity(level.gunshipsettings.var_32cf511b535edae2);
    wait 0.6;
  }
}

function private function_2e4fa5dec9af748b(gunner) {
  gunner endon(#"disconnect");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"explode");
  self endon(#"gunship_reset_hellfire_lockon");
  level endon(#"game_ended");
  gunner playlocalsound(level.gunshipsettings.var_9e3f4922db98b423);

  while(true) {
    gunner playRumbleOnEntity(level.gunshipsettings.var_581289a0c3b74aa9);
    wait 0.25;
  }
}

function private function_cedefdba23f6afbf(gunner, targetoverride) {
  var_215f461ee332af42 = 0;

  var_215f461ee332af42 = getdvarint(@ "hash_10368af4dee3ba2c", 0);

  lockontarget = undefined;

  if(isDefined(gunner.missilelaunchertarget)) {
    lockontarget = gunner.missilelaunchertarget;
  } else if(isDefined(targetoverride)) {
    lockontarget = targetoverride;
  }

  if(!isDefined(lockontarget)) {
    return;
  }

  if(!var_215f461ee332af42 && lockontarget vehicle::is_vehicle() && vehicle::function_8957ae4cd340941c(lockontarget, gunner)) {
    return;
  }

  stingtargstruct = undefined;

  if(utility::issharedfuncdefined(#"gunship", #"stingtargstruct_create")) {
    stingtargstruct = [[utility::getsharedfunc(#"gunship", #"stingtargstruct_create")]](gunner, lockontarget);
  }

  if(!isDefined(stingtargstruct)) {
    return;
  }

  if(utility::issharedfuncdefined(#"gunship", #"stingtargstruct_getoffsets")) {
    stingtargstruct[[utility::getsharedfunc(#"gunship", #"stingtargstruct_getoffsets")]]();
  }

  if(utility::issharedfuncdefined(#"gunship", #"stingtargstruct_getorigins")) {
    stingtargstruct[[utility::getsharedfunc(#"gunship", #"stingtargstruct_getorigins")]]();
  }

  if(utility::issharedfuncdefined(#"gunship", #"hash_87abf7a064255a7d")) {
    stingtargstruct[[utility::getsharedfunc(#"gunship", #"hash_87abf7a064255a7d")]]();
  }

  if(utility::issharedfuncdefined(#"gunship", #"hash_b5b0702830fbc1d9")) {
    if(!stingtargstruct[[utility::getsharedfunc(#"gunship", #"hash_b5b0702830fbc1d9")]]()) {
      return;
    }
  }

  if(utility::issharedfuncdefined(#"gunship", #"hash_8e84281c4043bbcb")) {
    stingtargstruct[[utility::getsharedfunc(#"gunship", #"hash_8e84281c4043bbcb")]]();
  }

  if(utility::issharedfuncdefined(#"gunship", #"softsighttest")) {
    if(!gunner[[utility::getsharedfunc(#"gunship", #"softsighttest")]](stingtargstruct)) {
      return;
    }
  }

  return stingtargstruct;
}

function private function_b8735eee6e218a26(gunner) {
  gunner endon(#"disconnect");
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  level endon(#"game_ended");

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    return;
  }

  bundle = level.streakglobals.streakbundles["gunship"];
  weaponlistorder = [level.gunshipsettings.var_dd4272f777baf396, level.gunshipsettings.var_8969fe590c36e582, level.gunshipsettings.var_3edfb285d2efa861];
  var_be71f5eb968eab60 = [3, 2, 1];
  var_31b6c8f958e198a7 = [level.gunshipsettings.var_5e9719bd45e14a53, level.gunshipsettings.var_830820d791a6783a, level.gunshipsettings.var_afaeffc7324f7236];

  if(!isai(gunner)) {
    gunner notifyonplayercommand("gunship_switch_weapon_next", "+weapnext");
    gunner notifyonplayercommand("gunship_switch_weapon_next", "selectweapon2");
    gunner notifyonplayercommand("gunship_switch_weapon_prev", "+weapprev");
    gunner notifyonplayercommand("gunship_switch_weapon_prev", "selectweapon1");
  }

  gunner val::set("gunship_weap_swap_safety", "weapon_switch", 1);
  newweapon = level.gunshipsettings.var_dd4272f777baf396;

  if(isDefined(newweapon)) {
    gunner inventory_utility::_switchtoweaponimmediate(newweapon);
    gunner setclientomnvar("ui_killstreak_weapon", 3);
    waitframe();

    if(level.gunshipsettings.var_1f29af48422f9483) {
      function_2954c03154b718cd(gunner, var_31b6c8f958e198a7, 2, bundle);
    }

    thread function_18746fa344d836f1(newweapon);
  }

  while(true) {
    cmd = gunner utility::waittill_any_return("gunship_switch_weapon_prev", "gunship_switch_weapon_next");

    if(!isDefined(cmd)) {
      continue;
    }

    gunner playlocalsound("veh_rex_air_gunship_weapon_switch_plr");
    currentweapon = gunner getcurrentweapon();
    newweapon = undefined;
    newweaponindex = undefined;

    foreach(index, weapon in weaponlistorder) {
      if(currentweapon.basename == weapon) {
        if(cmd == "gunship_switch_weapon_prev") {
          newweaponindex = index - 1;

          if(newweaponindex < 0) {
            newweaponindex = weaponlistorder.size - 1;
          }
        } else if(cmd == "gunship_switch_weapon_next") {
          newweaponindex = index + 1;

          if(newweaponindex > weaponlistorder.size - 1) {
            newweaponindex = 0;
          }
        }

        newweapon = weaponlistorder[newweaponindex];
        var_d9b444e3b46d68f6 = var_be71f5eb968eab60[newweaponindex];
        break;
      }
    }

    if(newweapon) {
      if(self.currentvisionset == killstreak_utility::function_2c6a2b2cb28d923a()) {
        dofinfo = function_cb0fe4c9bb14b37a(newweapon);
        gunner setphysicaldepthoffield(dofinfo.fstop, dofinfo.focusdistance, 20, 20);
      }

      if(newweapon != level.gunshipsettings.var_dd4272f777baf396 && level.gunshipsettings.var_d3375d11c0ccfdde) {
        gunner notify(#"hash_6c0c4bd6c13f24a4");
      }

      gunner inventory_utility::_switchtoweaponimmediate(newweapon);
      gunner setclientomnvar("ui_killstreak_weapon", var_d9b444e3b46d68f6);
      gunner killstreak_shared::function_8bd91ec764c0390b("killstreak_weapon_change_shutter");

      if(level.gunshipsettings.var_1f29af48422f9483) {
        function_2954c03154b718cd(gunner, var_31b6c8f958e198a7, newweaponindex, bundle);
      }

      thread function_18746fa344d836f1(newweapon);
      gunner val::set("gunship_weap_swap_safety", "weapon_switch", 0);
      hostmigration::function_e4966571d4968fe9(0.4);
      gunner val::set("gunship_weap_swap_safety", "weapon_switch", 1);
    }
  }
}

function private function_2954c03154b718cd(gunner, var_31b6c8f958e198a7, currentweaponindex, bundle) {
  var_873a348d136399d8 = bundle.var_b0abfcf50473c451 ?? 0;
  var_d30371b2b02123ce = var_31b6c8f958e198a7[currentweaponindex];

  if(isDefined(var_d30371b2b02123ce)) {
    tagpos = self gettagorigin(var_d30371b2b02123ce);
    tagpos = (tagpos[0], tagpos[1], tagpos[2] + var_873a348d136399d8);
    gunner cameraunlink();
    self.camera.origin = tagpos;
    self.camera.angles = vectortoangles(self.var_f0574b4cc0f1975a.origin - self.camera.origin);
    self.camera setModel("tag_player");
    self.camera linkTo(self);

    if(isbot(gunner)) {
      gunner cameralinkTo(self.camera, "tag_player");
      return;
    }

    arcclamps = function_a4a53c100050ed22(bundle);
    gunner playerlinkweaponviewtodelta(self.camera, "tag_player", 1, arcclamps[0], arcclamps[1], arcclamps[2], arcclamps[3], 0, 1, 0);
    gunner playerlinkedsetviewznear(0);
  }
}

function private watchweaponfired(gunner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  level endon(#"game_ended");

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    return;
  }

  streakinfo = self.streakinfo;
  bundle = level.streakglobals.streakbundles["gunship"];

  while(true) {
    gunner waittill(#"missile_fire", projectile);
    projectile.streakinfo = streakinfo;
    streakinfo.shots_fired++;
    weapon = gunner getcurrentweapon();
    currentammo = gunner getweaponammoclip(weapon);
    weaponbasename = weapon.basename;

    if(weaponbasename == level.gunshipsettings.var_dd4272f777baf396) {
      earthquake(level.gunshipsettings.var_dfed95600552872, level.gunshipsettings.var_72a49deb1d4ec8f0, self.origin, 1000);
      gunner setclientomnvar("ui_killstreak_weapon_1_ammo", currentammo);

      if(level.gunshipsettings.var_d3375d11c0ccfdde) {
        projectile thread function_b81cb2fa3dba641(self, gunner);
      } else if(level.gunshipsettings.var_f6dc45b7d0c693ea) {
        projectile thread function_41cf3e54c7edde14(self, gunner, level.gunshipsettings.var_98db2718a76c31fb);
      } else {
        projectile function_ca80eb24d2ac6f73(self, gunner);
      }
    } else if(weaponbasename == level.gunshipsettings.var_8969fe590c36e582) {
      earthquake(level.gunshipsettings.var_92ca6bfce725bc61, level.gunshipsettings.var_4803b04008a3b83d, self.origin, 1000);
      gunner setclientomnvar("ui_killstreak_weapon_2_ammo", currentammo);
      projectile function_ca80eb24d2ac6f73(self, gunner);
    } else if(weaponbasename == level.gunshipsettings.var_3edfb285d2efa861) {
      gunner setclientomnvar("ui_killstreak_weapon_3_ammo", currentammo);
      projectile function_ca80eb24d2ac6f73(self, gunner);
    }

    projectile thread function_6bd125d9c1119895(self, gunner, weaponbasename);

    if(currentammo == 0) {
      gunner thread function_3da1894ec0a4d323(weapon, self);
    }
  }
}

function private getmissileexplscale(weaponbasename) {
  scale = 1;

  if(weaponbasename == level.gunshipsettings.var_dd4272f777baf396) {
    scale = 0.75;
  } else if(weaponbasename == level.gunshipsettings.var_8969fe590c36e582) {
    scale = 0.5;
  } else if(weaponbasename == level.gunshipsettings.var_3edfb285d2efa861) {
    scale = 0.15;
  }

  return scale;
}

function private getmissileexplradius(weaponbasename) {
  radius = 1;

  if(weaponbasename == level.gunshipsettings.var_dd4272f777baf396) {
    radius = 2000;
  } else if(weaponbasename == level.gunshipsettings.var_8969fe590c36e582) {
    radius = 1300;
  } else if(weaponbasename == level.gunshipsettings.var_3edfb285d2efa861) {
    radius = 700;
  }

  return radius;
}

function private function_41cf3e54c7edde14(gunship, gunner, var_98db2718a76c31fb) {
  gunship endon(#"death");
  gunship endon(#"leaving");
  gunship endon(#"crashing");
  gunner endon(#"disconnect");
  self endon(#"death");
  targetent = gunship.hellfiretarget;
  self missile_settargetpos(gunship.hellfiretarget.origin);
  wait var_98db2718a76c31fb;
  self missile_cleartarget();
}

function private function_b81cb2fa3dba641(gunship, gunner) {
  gunship endon(#"death");
  gunship endon(#"leaving");
  gunship endon(#"crashing");
  gunner endon(#"disconnect");
  self endon(#"death");
  targetent = gunship.hellfiretarget;

  if(isDefined(gunner.missilelaunchertarget) && gunner.missilelauncherstage == 2) {
    targetent = gunner.missilelaunchertarget;
    gunship notify(#"gunship_reset_hellfire_lockon");
  }

  self missile_settargetEnt(targetent);
  gunner waittill(#"hash_6c0c4bd6c13f24a4");
  self missile_cleartarget();
}

function private function_ca80eb24d2ac6f73(gunship, gunner) {
  gunship endon(#"death");
  gunship endon(#"leaving");
  gunship endon(#"crashing");
  gunner endon(#"disconnect");
  self endon(#"death");
  targetent = gunship.hellfiretarget;
  self missile_settargetpos(gunship.hellfiretarget.origin);
}

function private function_2cc09ae2dee32ec4(gunner) {
  if(!isai(gunner)) {
    gunner thread player_utility::watchthermalinputchange();
  }

  function_a87a5db85f940fad(gunner);

  if(isDefined(gunner) && !isai(gunner)) {
    gunner player_utility::stopwatchingthermalinputchange();
  }
}

function private function_a87a5db85f940fad(gunner) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  gunner endon(#"disconnect");
  level endon(#"game_ended");
  self.flashlight = spawn("script_model", self.origin);
  self.flashlight setModel("ks_gunship_mp");
  self.flashlight dontinterpolate();
  self.flashlight thread function_324577211022706c(self, gunner);

  if(utility::isnightmap()) {
    if(isDefined(self.flashlight)) {
      self.flashlight thread function_15c95869df224eb5();
    }
  }

  togglethermal = 0;
  var_92fdfd77367b8a9d = 1;
  bundle = level.streakglobals.streakbundles["gunship"];

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    var_92fdfd77367b8a9d = 0;
  }

  var_36d9406484fcc479 = 12;
  var_4a403cf63d50a47c = 1000;
  thermalvisionset = killstreak_utility::function_2c6a2b2cb28d923a();

  if(utility::isnightmap() && var_92fdfd77367b8a9d) {
    gunner player_utility::setthermalvision(1, var_36d9406484fcc479, var_4a403cf63d50a47c);
    self.currentvisionset = thermalvisionset;

    if(isDefined(self.flashlight)) {
      self.flashlight notify(#"flashlight_on");
    }

    togglethermal = 1;
    gunner shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_flir_mp", #"top", self.timeout, 0);
    gunner setclientomnvar("ui_killstreak_thermal_mode", 1);
    gunner function_4733bbf1b2fafcab(thermalvisionset);
  }

  while(true) {
    gunner waittill(#"switch_thermal_mode");
    currentgunshipweapon = gunner getcurrentweapon();
    dofinfo = function_cb0fe4c9bb14b37a(currentgunshipweapon.basename);

    if(!togglethermal) {
      gunner player_utility::setthermalvision(1, dofinfo.fstop, dofinfo.focusdistance);
      self.currentvisionset = thermalvisionset;
      togglethermal = 1;
      gunner shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_flir_mp", #"top", self.timeout, 0);
      gunner setclientomnvar("ui_killstreak_thermal_mode", 1);
      gunner function_4733bbf1b2fafcab(thermalvisionset);
      continue;
    }

    defaultvisionset = bundle.var_267384a0c5d77a8a;

    if(isDefined(level.mapname) && (issubstr(level.mapname, "_shipment") || issubstr(level.mapname, "mp_skerries") || getdvarint(@ "hash_ef7e2418dc2fe517", 0))) {
      defaultvisionset = bundle.var_f50cdf51c024eae2;
    }

    if(isDefined(level.gunshipvisionset)) {
      gunner function_4733bbf1b2fafcab(level.gunshipvisionset);
      self.currentvisionset = level.gunshipvisionset;
    } else {
      gunner function_4733bbf1b2fafcab(defaultvisionset);
      self.currentvisionset = defaultvisionset;
    }

    togglethermal = 0;
    gunner shellshock_utility_cpmp::_shellshock(%"killstreak_veh_camera_mp", #"top", self.timeout, 0);
    gunner setclientomnvar("ui_killstreak_thermal_mode", 0);
    gunner player_utility::setthermalvision(0);
  }
}

function private function_cb0fe4c9bb14b37a(weaponbasename) {
  dofinfo = {};

  if(weaponbasename == level.gunshipsettings.var_dd4272f777baf396) {
    dofinfo.fstop = 8;
    dofinfo.focusdistance = 600;
  } else if(weaponbasename == level.gunshipsettings.var_8969fe590c36e582) {
    dofinfo.fstop = 8;
    dofinfo.focusdistance = 600;
  } else if(weaponbasename == level.gunshipsettings.var_3edfb285d2efa861) {
    dofinfo.fstop = 8;
    dofinfo.focusdistance = 3500;
  }

  return dofinfo;
}

function private function_324577211022706c(gunship, gunner) {
  self endon(#"death");
  level endon(#"game_ended");
  useplayerangles = 1;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    useplayerangles = 0;
  }

  while(isDefined(gunship) && isDefined(gunner)) {
    self.origin = gunship.origin;

    if(useplayerangles) {
      self.angles = gunner getplayerangles();
    }

    wait 0.05;
  }

  if(isDefined(self)) {
    self delete();
  }
}

function private function_15c95869df224eb5() {
  self endon(#"death");
  level endon(#"game_ended");
  playFXOnTag(utility::getfx("camera_spotlight"), self, "tag_origin");

  while(true) {
    level waittill(#"hash_d94a0708ab9a7c55");
    stopFXOnTag(utility::getfx("camera_spotlight"), self, "tag_origin");
    hostmigration::function_e4966571d4968fe9(0.1);
    playFXOnTag(utility::getfx("camera_spotlight"), self, "tag_origin");
  }
}

function private function_3da1894ec0a4d323(weapon, gunship) {
  gunship endon(#"death");
  gunship endon(#"crashing");
  gunship endon(#"leaving");
  self endon(#"disconnect");
  level endon(#"game_ended");
  bundle = level.streakglobals.streakbundles["gunship"];
  weaponrootname = getgunshipweaponrootname(weapon);
  reloadsound = weaponrootname + "_mp_reload";
  var_e2a20f1ceef2d751 = strtok(weaponrootname, "_");

  if(var_e2a20f1ceef2d751[0] == "gunship") {
    reloadsound = "ac130";

    for(i = 1; i < var_e2a20f1ceef2d751.size; i++) {
      appendstring = var_e2a20f1ceef2d751[i];

      if(appendstring == "hellfire" || appendstring == "missile") {
        appendstring = "105mm";
      }

      reloadsound = reloadsound + "_" + appendstring;
    }

    reloadsound += "_mp_reload";
  }

  self playlocalsound(reloadsound);

  if(weapon.basename == level.gunshipsettings.var_dd4272f777baf396) {
    gunship.missileloaded = 0;
  }

  function_1e4cf09936d823b2(weapon, weaponrootname);
  reloaddialog = weaponrootname + "_reload";
  killstreak_utility::playkillstreaktacomdialog(gunship.streakinfo, reloaddialog, #"reload", undefined, undefined, "pilot");
  maxammo = weaponmaxammo(weapon);
  self setweaponammoclip(weapon, maxammo);

  if(weapon.basename == level.gunshipsettings.var_dd4272f777baf396) {
    gunship.missileloaded = 1;
  }

  var_e735af55bb6b24df = undefined;

  switch (weaponrootname) {
    case #"hash_a595cc01d9fdb1c3":
    case #"hash_cf44fa68e20a0838":
      var_e735af55bb6b24df = "ui_killstreak_weapon_1_ammo";
      break;
    case #"hash_f7dc9df20da28f2":
      var_e735af55bb6b24df = "ui_killstreak_weapon_2_ammo";
      break;
    case #"hash_9e7bbed3c5c35ca3":
      var_e735af55bb6b24df = "ui_killstreak_weapon_3_ammo";
      break;
  }

  self setclientomnvar(var_e735af55bb6b24df, maxammo);
}

function private function_1e4cf09936d823b2(weapon, weaponrootname) {
  reloadtime = level.weaponreloadtime[weapon.basename];
  var_4e129dddbbe48fe4 = undefined;

  switch (weaponrootname) {
    case #"hash_a595cc01d9fdb1c3":
    case #"hash_cf44fa68e20a0838":
      var_4e129dddbbe48fe4 = "ui_killstreak_weapon_1_reloadtime";
      break;
    case #"hash_f7dc9df20da28f2":
      var_4e129dddbbe48fe4 = "ui_killstreak_weapon_2_reloadtime";
      break;
    case #"hash_9e7bbed3c5c35ca3":
      var_4e129dddbbe48fe4 = "ui_killstreak_weapon_3_reloadtime";
      break;
  }

  self setclientomnvar(var_4e129dddbbe48fe4, gettime() + int(reloadtime * 1000));

  while(true) {
    wait 0.05;
    reloadtime -= 0.05;

    if(reloadtime <= 0) {
      break;
    }
  }
}

function private getgunshipweaponrootname(weapon) {
  index = 0;
  weaponname = weapon.basename;
  tokens = strtok(weaponname, "_");

  if(tokens[0] == "sat" || tokens[0] == "cer" || tokens[0] == "zul") {
    index = 1;
  }

  return tokens[index] + "_" + tokens[index + 1];
}

function private function_368a8a0dab1a6640(pilot) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    return;
  }

  pilot.gunship_cloudsfx = spawn("script_model", pilot getEye());
  pilot.gunship_cloudsfx setModel("tag_origin");
  pilot.gunship_cloudsfx linkTo(pilot, "tag_eye");
  waitframe();
  playfxontagforclients(utility::getfx("clouds"), pilot.gunship_cloudsfx, "tag_origin", pilot);
}

function private deleteaftertime(delay) {
  self endon(#"death");
  hostmigration::function_e4966571d4968fe9(delay);
  self delete();
}

function private Crash(gunner) {
  self notify(#"crashing");
  self.crashed = 1;
  level.gunshipinuse = 0;
  streakinfo = self.streakinfo;
  level callback::callback(#"killstreak_finish_use", {
    #streakinfo: streakinfo
  });
  thread function_63db5f70227c25ea(gunner);
  thread function_867fa37b8327bb21();
}

function private function_63db5f70227c25ea(gunner) {
  bundle = level.streakglobals.streakbundles["gunship"];

  if(self getscriptablehaspart("audio_engine_sounds")) {
    self setscriptablepartstate("audio_engine_sounds", "off");
  }

  if(!isDefined(gunner)) {
    return;
  }

  gunner function_eb00542899b022bf(0);

  if(level.gunshipsettings.var_2ecb46e24fe87e6d) {
    gunner function_7da926874a3a1ae8();
  }

  if(!isDefined(self)) {
    return;
  }

  self endon(#"death");
  gunner endon(#"disconnect");
  thread function_b4d0f6bb37e2191(self.owner, 1);

  if(level.gunshipsettings.var_b625d3773a2c5a1b) {
    gunner val::group_set("gunshipCutScene", 0);
    var_53f1604c636098d3 = utility::getStruct("cer_gunship_intro", "targetname");
    scene_struct = {};

    if(isDefined(var_53f1604c636098d3)) {
      sceneroot = structcopy(var_53f1604c636098d3, 1);
      scene_struct.origin = sceneroot.origin;
      scene_struct.angles = sceneroot.angles;
    } else {
      scene_struct.origin = self.origin;
      scene_struct.angles = vectortoangles(anglesToForward(self.angles));
    }

    self.owner.animname = "Player 1";
    var_ea3fd271e96a10c0 = 0;

    var_ea3fd271e96a10c0 = getdvarint(@ "hash_923725d8ac07cbfd", 0);

    if(!var_ea3fd271e96a10c0) {
      if(isDefined(self.owner)) {
        self.owner unlink();
      }

      gunner painvisionoff();
      scene_struct.gunship = self;
      scene_struct scene::init([self.owner], "shot_010", bundle.var_ead3326be466f544 ?? "t10_killstreak_gunship_crash_sequence");
      scene::add_scene_func(scene_struct.script_scenescriptbundle, &function_42737e4347fea43c, "callback_done");
      scene_struct scene::play([self.owner], "shot_010");
      gunner painvisionon();
      self.owner clearclienttriggeraudiozone(0.5);
    }
  } else if(isDefined(self.gunshipintro) && level.gunship_animtype == 0) {
    self.gunshipintro function_5d16cd690851e4dc(gunner, "light_interior_outro", "on", "ks_gunship_interior_outro", 0.5);
    var_d91fc3746fa25ca9 = animation::get_scr_animlength("gunship", "outro_gunner");
    gunner thread function_7a281854f4e856c5(var_d91fc3746fa25ca9);
    gunner function_59a8405783effe95(self.gunshipintro, "outro");
    self.gunshipintro function_5d16cd690851e4dc(gunner, "light_interior_outro", "off", "ks_gunship_interior_outro", 0);
  }

  returnplayer(gunner, 1);
}

function private function_867fa37b8327bb21() {
  level endon(#"game_ended");

  if(isDefined(self.leftwingfxent) && isDefined(self.rightwingfxent)) {
    self.leftwingfxent setscriptablepartstate("engine_blowout", "off");
    self.rightwingfxent setscriptablepartstate("engine_blowout", "off");
  }

  if(isDefined(self.leftwingfxent) && isDefined(self.rightwingfxent)) {
    hostmigration::function_e4966571d4968fe9(3);
    self.leftwingfxent setscriptablepartstate("engine_blowout", "on");
    self.rightwingfxent setscriptablepartstate("engine_blowout", "on");
  }

  self unlink();
  self.var_d511ee197fc9d1c9 = spawn("script_model", self.origin);
  self.var_d511ee197fc9d1c9 setModel("tag_origin");
  self.var_d511ee197fc9d1c9.angles = vectortoangles(anglesToForward(self.angles));

  if(isDefined(self.leftwingfxent) && isDefined(self.rightwingfxent)) {
    self.leftwingfxent setscriptablepartstate("engine_blowout", "off");
    self.rightwingfxent setscriptablepartstate("engine_blowout", "off");
    self.leftwingfxent setscriptablepartstate("body_damage_heavy", "off");
    self.rightwingfxent setscriptablepartstate("body_damage_heavy", "off");
  }

  self setscriptablepartstate("lights", "off");
  crashmodel = spawn("script_model", self.origin);
  crashmodel setModel(level.gunshipsettings.var_1b10f71d7a437fb6);
  crashmodel.angles = self.angles;
  crashmodel.animname = self.streakinfo.streakname;
  crashmodel animation::setanimtree();
  explosionfxent = spawn("script_model", self.origin);
  explosionfxent setModel(level.gunshipsettings.var_c47e9ebf69d1024c);
  explosionfxent.angles = self.angles;
  explosionfxent linkTo(crashmodel, "tag_body");

  crashpart = "crash_air";
  explosionfxent setscriptablepartstate(crashpart, "on", 0);

  if(utility::issharedfuncdefined(#"entity", #"hash_cb0d9e569e0f2002")) {
    explosionfxent thread[[utility::getsharedfunc(#"entity", #"hash_cb0d9e569e0f2002")]](10);
    crashmodel thread[[utility::getsharedfunc(#"entity", #"hash_cb0d9e569e0f2002")]](10);
  }

  crashmodel thread function_e0ce7c6ba1d4a84d();
  var_43b5cb40a1c04c38 = "outro_gunship_death";
  var_235ca49abaff28d0 = animation::get_scr_animlength("gunship", var_43b5cb40a1c04c38);
  thread function_936c5f5a61904d79();
  thread function_eb10b5fb353fd7a6(var_235ca49abaff28d0);
  self.var_d511ee197fc9d1c9 animation::anim_single_solo(crashmodel, var_43b5cb40a1c04c38);
  self.var_d511ee197fc9d1c9 delete();
  function_a43da3fdcb138100(1);
}

function private function_936c5f5a61904d79() {
  level endon(#"game_ended");
  wait 0.05;
  self hide();
}

function private function_eb10b5fb353fd7a6(delaytime) {
  level endon(#"game_ended");
  var_13db2d391d280f54 = self.origin;
  var_156b609ddcf72f46 = max(0, delaytime + level.gunshipsettings.var_59bd70f71e98149);
  hostmigration::function_e4966571d4968fe9(var_156b609ddcf72f46);

  foreach(player in level.players) {
    if(player player::isreallyalive()) {
      player earthquakeforplayer(level.gunshipsettings.var_573e81858665c43e, level.gunshipsettings.var_6934dc1897daba2c, var_13db2d391d280f54, 30000);
    }
  }
}

function private function_7a281854f4e856c5(delaytime) {
  level endon(#"game_ended");
  hostmigration::function_e4966571d4968fe9(delaytime);
  killstreak_utility::function_daa9374e3f6779a5("gunship", "pilot");
}

function private function_e0ce7c6ba1d4a84d() {
  waitframe();
}

function private function_a43da3fdcb138100(wasdestroyed) {
  if(isDefined(self.flashlight)) {
    self.flashlight delete();
  }

  if(isDefined(self.camera)) {
    self.camera delete();
  }

  if(isDefined(self.leftwingfxent)) {
    self.leftwingfxent delete();
  }

  if(isDefined(self.rightwingfxent)) {
    self.rightwingfxent delete();
  }

  if(isDefined(self.lightfxent)) {
    self.lightfxent delete();
  }

  if(isDefined(self.hellfiretarget)) {
    self.hellfiretarget delete();
  }

  if(isDefined(self.minimapid)) {
    if(utility::issharedfuncdefined(#"game", #"returnobjectiveid")) {
      [[utility::getsharedfunc(#"game", #"returnobjectiveid")]](self.minimapid);
    }

    self.minimapid = undefined;
  }

  self.streakinfo.expiredbydeath = istrue(wasdestroyed);

  if(!self.var_ce6835d644d27b88) {
    function_4bef7662b6c2c08a(self.owner, self.streakinfo);
  }

  self delete();
}

function function_7be0e9ca69392745(gunshipintro) {
  if(!isDefined(gunshipintro)) {
    return;
  }

  if(isDefined(gunshipintro.var_d511ee197fc9d1c9)) {
    gunshipintro.var_d511ee197fc9d1c9 delete();
  }

  if(isent(gunshipintro)) {
    if(!level.gunshipsettings.var_b625d3773a2c5a1b) {
      gunshipintro setscriptablepartstate("clouds_intro", "off", 0);
      gunshipintro setscriptablepartstate("bodyFX_intro", "off", 0);
    }

    gunshipintro delete();
    return;
  }

  if(!isDefined(gunshipintro.var_8355961ae50efe3f)) {
    return;
  }

  foreach(animent in gunshipintro.var_8355961ae50efe3f) {
    if(isDefined(animent)) {
      animent delete();
    }
  }
}

function private function_567600cd70aa0f85(gunshipintro) {
  if(!isDefined(gunshipintro.var_8355961ae50efe3f)) {
    return;
  }

  foreach(animent in gunshipintro.var_8355961ae50efe3f) {
    if(isDefined(animent)) {
      animent hidefromplayer(gunshipintro.var_e6005f2ca4f815d7);
    }
  }
}

function private function_59a8405783effe95(gunshipintro, sequence) {
  self endon(#"disconnect");
  thirdpersoncam = 0;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(!isDefined(gunshipintro.var_e6005f2ca4f815d7)) {
    gunshipintro.var_e6005f2ca4f815d7 = self;
  }

  if(!(isDefined(gunshipintro) && isDefined(sequence))) {
    return;
  }

  thread killstreak_utility::function_785239235d790099("80_instant_noscale", 1);

  if(sequence == "intro_gunship_exterior") {
    var_9eb9c570e9ba3b51 = gunshipintro.var_8355961ae50efe3f["gunship_exterior"];
    gunshipanimlength = animation::get_scr_animlength("gunship", sequence);
    var_9eb9c570e9ba3b51 showtoplayer(gunshipintro.var_e6005f2ca4f815d7);
    var_9eb9c570e9ba3b51 setscriptablepartstate("clouds_intro", "old", 0);
    var_9eb9c570e9ba3b51 setscriptablepartstate("bodyFX_intro", "on", 0);
    gunshipintro.var_d511ee197fc9d1c9 thread animation::anim_single_solo(var_9eb9c570e9ba3b51, sequence);

    if(!thirdpersoncam) {
      gunshipintro.var_e6005f2ca4f815d7 cameralinkTo(var_9eb9c570e9ba3b51, "tag_player", 1, 1);
    }

    var_9eb9c570e9ba3b51 thread function_19dc4aaa241db58e(gunshipanimlength, self, sequence);
    var_9eb9c570e9ba3b51 thread function_5304a6718142815d(gunshipanimlength, self, sequence);
    var_9eb9c570e9ba3b51 thread function_1f4c8bda2ae625a2(gunshipanimlength, self);
    wait gunshipanimlength;

    if(!thirdpersoncam) {
      gunshipintro.var_e6005f2ca4f815d7 cameraunlink();
    }
  } else {
    if(sequence == "intro") {
      var_9eb9c570e9ba3b51 = gunshipintro.var_8355961ae50efe3f["gunship_exterior"];
      var_9eb9c570e9ba3b51 setscriptablepartstate("clouds_intro", "off", 0);
      var_9eb9c570e9ba3b51 setscriptablepartstate("bodyFX_intro", "off", 0);
    }

    if(isDefined(gunshipintro.var_8355961ae50efe3f)) {
      foreach(modelindex, animent in gunshipintro.var_8355961ae50efe3f) {
        if(isDefined(animent)) {
          if(modelindex == "gunship_exterior") {
            continue;
          }

          animent showtoplayer(gunshipintro.var_e6005f2ca4f815d7);

          if(modelindex == "gunship_interior") {
            continue;
          }

          var_ad84d7156e99d8aa = sequence + "_" + modelindex;
          gunshipintro.var_d511ee197fc9d1c9 thread animation::anim_single_solo(animent, var_ad84d7156e99d8aa);

          if(!thirdpersoncam && modelindex == "gunner") {
            gunshipintro.var_e6005f2ca4f815d7 cameralinkTo(animent, "tag_camera", 1, 1);
            gunneranimlength = animation::get_scr_animlength("gunship", sequence + "_gunner");
            animent thread function_5304a6718142815d(gunneranimlength, self, sequence);
          }
        }
      }

      gunshipanimlength = animation::get_scr_animlength("gunship", sequence + "_gunner");
      wait gunshipanimlength;
    }
  }

  self notify("finished_gunship_anim_" + sequence);
}

function private function_fd5b0b86a0b047b1(probe_name, brush_name) {
  init_succeed = 1;
  lighting_info = {};
  probe = getEnt(probe_name, #script_noteworthy);

  if(!isDefined(probe)) {
    assert(0, "<dev string:x4b>");
    self iprintln("<dev string:x4b>");

    return;
  }

  shadow_brushes = getEntArray(brush_name, #targetname);

  if(!isDefined(shadow_brushes)) {
    assert(0, "<dev string:x4b>");
    self iprintln("<dev string:x4b>");

    return;
  }

  lighting_info.probe = probe;
  lighting_info.shadow_brushes = shadow_brushes;
  var_fb2126a779c39960 = [];
  var_3465effba18485b6 = [];
  var_fb2126a779c39960["pos"] = probe.origin;
  var_fb2126a779c39960["rot"] = probe.angles;
  lighting_info.var_1bce669644d2d203 = var_fb2126a779c39960;

  foreach(index, brush in shadow_brushes) {
    brush_t = [];
    brush_t["pos"] = brush.origin;
    brush_t["rot"] = brush.angles;
    var_3465effba18485b6[index] = brush_t;
  }

  lighting_info.var_c13fe41474e457bd = var_3465effba18485b6;

  foreach(var_2a304e9d2d9189a1 in level.players) {
    probe hidefromplayer(var_2a304e9d2d9189a1);
    probe thread function_419352e33cfb1af9(self);

    foreach(brush in shadow_brushes) {
      brush hidefromplayer(var_2a304e9d2d9189a1);
      brush thread function_419352e33cfb1af9(self);
    }
  }

  return lighting_info;
}

function private function_848764b697fbcb67(owner, lighting_info, showlighting) {
  if(showlighting) {
    lighting_info.probe showtoplayer(owner);

    foreach(brush in lighting_info.shadow_brushes) {
      brush showtoplayer(owner);
    }

    return;
  }

  lighting_info.probe hidefromplayer(owner);

  foreach(brush in lighting_info.shadow_brushes) {
    brush hidefromplayer(owner);
  }
}

function private function_846007d5837987b(lighting_info) {
  if(!isDefined(lighting_info)) {
    return;
  }

  lighting_info.probe linkTo(self, "tag_origin", (100, 0, 115), (0, 0, 0));
}

function private function_a893f8320e8abec5(lighting_info) {
  if(!isDefined(lighting_info)) {
    return;
  }

  foreach(brush in lighting_info.shadow_brushes) {
    brush linkTo(self, "tag_origin", (0, 0, 0), (0, 0, 0));
  }
}

function private function_d29cc254b6cefa11(lighting_info) {
  if(!isDefined(lighting_info)) {
    return;
  }

  lighting_info.probe unlink();
  lighting_info.probe.origin = lighting_info.var_1bce669644d2d203["pos"];
  lighting_info.probe.angles = lighting_info.var_1bce669644d2d203["rot"];
}

function private function_3253e5cb864786e8() {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") == 0) {
    capture_model = getEntArray("ks_gunship_light_only", #script_noteworthy);

    foreach(m in capture_model) {
      m hide();
    }
  }
}

function private function_36308ad499ce99a3(lighting_info) {
  if(!isDefined(lighting_info)) {
    return;
  }

  foreach(index, brush in lighting_info.shadow_brushes) {
    brush unlink();
    brush.origin = lighting_info.var_c13fe41474e457bd[index]["pos"];
    brush.angles = lighting_info.var_c13fe41474e457bd[index]["rot"];
  }
}

function private function_5d16cd690851e4dc(player, scriptablepart, state, visionset_name, time) {
  thirdpersoncam = undefined;

  thirdpersoncam = getdvarint(@ "hash_f49f4fd233809e37", 0);

  if(thirdpersoncam) {
    return;
  }

  if(!isDefined(player)) {
    return;
  }

  if(state == "on") {
    self.gunshipinterior function_848764b697fbcb67(player, self.var_422165848f230436, 1);
    self.gunshipinterior function_846007d5837987b(self.var_422165848f230436);
    self.gunshipinterior function_a893f8320e8abec5(self.var_422165848f230436);
    self.gunshipinterior setscriptablepartstate(scriptablepart, "on");
    player visionsetnakedforplayer(visionset_name, time);
    return;
  }

  if(state == "off") {
    self.gunshipinterior function_848764b697fbcb67(player, self.var_422165848f230436, 0);
    function_d29cc254b6cefa11(self.var_422165848f230436);
    function_36308ad499ce99a3(self.var_422165848f230436);
    self.gunshipinterior setscriptablepartstate(scriptablepart, "off");
    player visionsetnakedforplayer("", time);
  }
}

function function_c9045a46693dccfe(gunshipintro, animent, var_ad84d7156e99d8aa) {
  animent endon(#"death");
  self notifyonplayercommand("<dev string:xb3>", "<dev string:xc3>");

  while(true) {
    self waittill(#"hash_de716badcf5fe540");
    gunshipintro.var_d511ee197fc9d1c9 thread animation::anim_single_solo(animent, var_ad84d7156e99d8aa);
  }
}

function private function_f0e58570c2d7b23b(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
        [[utility::getsharedfunc(#"flares", #"reducereserves")]](missiletarget);
      }

      missiletarget thread function_7924d9967f3a63c3(fxtagoverride);
      missiletarget killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_flares", #"flares", 1, undefined, "pilot");
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
        missiletarget[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](player);
      }

      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      return;
    } else if(curdist < 300 && missiletarget.flaresreservecount <= 0) {
      missiletarget thread function_fbd55c37c1407924();
      missiledamage = weapongetdamagemax(self.weapon_name, 0);

      if(isDefined(self.owner)) {
        missiletarget dodamage(missiledamage, self.owner.origin, self.owner, self, "MOD_EXPLOSIVE", self.weapon_name);
      }

      self delete();
    }

    waitframe();
  }
}

function private function_fbd55c37c1407924() {
  if(!isDefined(self.missileexplcounter)) {
    self.missileexplcounter = 0;
  }

  self.missileexplcounter++;

  if(self.missileexplcounter > 4) {
    self.missileexplcounter = 0;
  }

  self setscriptablepartstate("fake_missile_expl_" + self.missileexplcounter, "on", 0);
  wait 2;
  self setscriptablepartstate("fake_missile_expl_" + self.missileexplcounter, "off", 0);
}

function private function_7924d9967f3a63c3(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
  flaresgroup = self.flaresreservecount + 1;
  self setscriptablepartstate("fake_flares_" + flaresgroup, "on", 0);
}

function private isusinggunship() {
  return isDefined(self.usinggunship);
}

function private function_9f2d57938d3c3109() {
  self endon(#"death");
  level endon(#"game_ended");
  wait 0.05;
  gunshipforward = anglesToForward(self.angles);
  self setscriptablepartstate("lights", "on");
}

function private function_93a4ea4df3da9d39() {
  self endon(#"death");
  level endon(#"game_ended");
  wait 0.05;
  bundle = level.streakglobals.streakbundles["gunship"];
  var_3fcbef5d8a13140e = self gettagorigin(level.gunshipsettings.var_d3b98880b1fa4c8e, 1);

  if(isDefined(var_3fcbef5d8a13140e)) {
    self.leftwingfxent = spawn("script_model", var_3fcbef5d8a13140e);
    self.leftwingfxent setModel(level.gunshipsettings.var_1b10f71d7a437fb6);
    self.leftwingfxent.angles = self.angles;
    self.leftwingfxent setotherent(self.owner);
    self.leftwingfxent linkTo(self, level.gunshipsettings.var_d3b98880b1fa4c8e, (0, 0, 0), (0, 0, 0));
  }

  var_75ace1b29e67463 = self gettagorigin(level.gunshipsettings.var_d0e262d42566e01, 1);

  if(isDefined(var_75ace1b29e67463)) {
    self.rightwingfxent = spawn("script_model", var_75ace1b29e67463);
    self.rightwingfxent setModel(level.gunshipsettings.var_1b10f71d7a437fb6);
    self.rightwingfxent.angles = self.angles;
    self.rightwingfxent setotherent(self.owner);
    self.rightwingfxent linkTo(self, level.gunshipsettings.var_d0e262d42566e01, (0, 0, 0), (0, 0, 0));
  }

  self setscriptablepartstate("contrails", "on");
}

function private function_cb07cfb6e271eda5(wingfxent) {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    sphere(wingfxent.origin, 100, (1, 0, 0), 0, 1);
    wait 0.05;
  }
}

function private function_4c18fed241b95609(gunner) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  gunner endon(#"disconnect");
  hostmigration::function_e4966571d4968fe9(5);

  while(true) {
    visibletargets = [];

    foreach(player in level.players) {
      if(!isDefined(player) || !player player::isreallyalive()) {
        continue;
      }

      if(self.owner worldpointinreticle_circle(player.origin, 80, 100)) {
        if(level.teambased && player.team == self.team) {
          continue;
        }

        if(player == self.owner) {
          continue;
        }

        if(!killstreak_utility::streakcanseetarget(self.origin, player gettagorigin("j_spineupper"), self)) {
          continue;
        }

        if(isDefined(player.perks["specialty_noscopeoutline"])) {
          continue;
        }

        visibletargets = function_f52477aade327e95(player);
        break;
      }

      wait 0.05;
    }

    if(visibletargets.size > 0 && visibletargets.size < 2) {
      gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_spotted_single_target", #"spotted_single", undefined, undefined, "pilot");
    } else if(visibletargets.size >= 2) {
      gunner killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_spotted_single_multi", #"spotted_multi", undefined, undefined, "pilot");
    }

    wait randomintrange(5, 15);
  }
}

function private function_f52477aade327e95(maintarget) {
  var_917c95ee81d4af40 = utility::playersinsphere(maintarget.origin, 300);
  nearbytargets = [];

  foreach(player in var_917c95ee81d4af40) {
    if(level.teambased && player.team != maintarget.team) {
      continue;
    }

    if(!level.teambased && player == self.owner) {
      continue;
    }

    nearbytargets[nearbytargets.size] = player;
  }

  return nearbytargets;
}

function private function_e0793e6ee5c08cbb(gunner) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  level endon(#"game_ended");
  gunner endon(#"disconnect");
  self.var_def1d41fdfcdaa7 = 0;
  childthread function_9bdf3280559957c6();
  childthread function_bb9eb9e6f01758e3();

  while(true) {
    if(self.var_def1d41fdfcdaa7 != 0) {
      wait 2;

      if(self.var_def1d41fdfcdaa7 >= 3) {
        if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
          gunner thread[[utility::getsharedfunc(#"player", #"doscoreevent")]](#"gunship_triple_kill");
        }
      }

      if(self.var_def1d41fdfcdaa7 >= 1) {
        killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_hit_target", #"hit", undefined, undefined, "pilot");
      } else {
        killstreak_utility::playkillstreaktacomdialog(self.streakinfo, "gunship" + "_miss_target", #"miss", undefined, undefined, "pilot");
      }

      self.var_def1d41fdfcdaa7 = 0;
      wait 1;
    }

    waitframe();
  }
}

function private function_9bdf3280559957c6() {
  while(true) {
    self.owner waittill(#"hash_b3ca0dfb9876c164", recentkills, var_95795539e2a8343);

    if(isDefined(recentkills)) {
      self.var_def1d41fdfcdaa7++;
    }
  }
}

function private function_bb9eb9e6f01758e3() {
  while(true) {
    self.owner waittill(#"hash_2bb3f7d48675213e", recentkills, weaponname);

    if(isDefined(recentkills)) {
      self.var_def1d41fdfcdaa7++;
    }
  }
}

function private iskillstreakweapon(weaponname) {
  return (isDefined(weaponname) && (weaponname == level.gunshipsettings.var_dd4272f777baf396 || weaponname == level.gunshipsettings.var_8969fe590c36e582 || weaponname == level.gunshipsettings.var_3edfb285d2efa861), 1, 0);
}

function private islargemap() {
  largemap = game_utility::islargemap();

  crashtype = getdvarint(@ "hash_302d41b2b6f9d002", 0);

  if(crashtype) {
    largemap = 1;
  }

  return largemap;
}

function private allowstances(boolean) {
  if(!boolean) {
    self.gunship_disabledstances = [];
    currentstance = self getstance();

    switch (currentstance) {
      case #"hash_c6775c88e38f7803":
        self.gunship_disabledstances = ["crouch", "prone"];
        break;
      case #"hash_3fed0cbd303639eb":
        self.gunship_disabledstances = ["stand", "prone"];
        break;
      case #"hash_d91940431ed7c605":
        self.gunship_disabledstances = ["stand", "crouch"];
        break;
    }

    val::group_register("gunshipStance", self.gunship_disabledstances);
    val::group_set("gunshipStance", 0);
    return;
  }

  val::group_reset("gunshipStance");
}

function private function_c9d578fd190af200() {
  self endon(#"death");
  level waittill(#"game_ended");
  level.gunshiprigs = arrayremove(level.gunshiprigs, self);
  self delete();
}

function private function_4186d441fa667f7c(ent) {
  self endon(#"death");
  ent utility::waittill_any("leaving", "death");
  level.gunshiprigs = arrayremove(level.gunshiprigs, self);
  self delete();
}

function private function_4bcd954a3891a042(owner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  owner endon(#"disconnect");
  level endon(#"game_ended");

  while(true) {
    targetpos = function_131d5f9dccd445b3(owner);

    if(isDefined(targetpos)) {
      self.hellfiretarget.origin = targetpos;
    }

    waitframe();
  }
}

function private function_15b893825838499f(owner) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  owner endon(#"disconnect");
  level endon(#"game_ended");
  gunshipbasefov = 65;
  lerptime = 0.2;
  currentfov = gunshipbasefov;
  var_410a4bdf33c3b252 = undefined;
  timeheld = 0;
  playedvision = 0;
  owner setclientomnvar("ui_killstreak_zoom_fov", currentfov);

  while(true) {
    if(!isDefined(self.var_23b42a4928a6efbb)) {
      waitframe();
      continue;
    }

    if(owner adsButtonPressed()) {
      timeheld += 0.05;

      if(timeheld >= lerptime) {
        timeheld = lerptime;
      }

      if(!playedvision) {
        owner killstreak_shared::function_8bd91ec764c0390b("killstreak_ads_shutter");
        playedvision = 1;
      }
    } else if(timeheld > 0) {
      timeheld -= 0.05;

      if(timeheld <= 0) {
        timeheld = 0;
      }

      if(playedvision) {
        playedvision = 0;
      }
    }

    if(timeheld >= 0) {
      var_410a4bdf33c3b252 = self.var_23b42a4928a6efbb;
      timeperc = timeheld / lerptime * 100;
      currentfov = int(timeperc * (var_410a4bdf33c3b252 - gunshipbasefov) / 100 + gunshipbasefov);
    }

    owner setclientomnvar("ui_killstreak_zoom_fov", currentfov);
    wait 0.05;
  }
}

function function_131d5f9dccd445b3(owner) {
  content = ["physicscontents_clipshot", "physicscontents_missileclip", "physicscontents_vehicleclip"];
  contentoverride = physics_createcontents(content);
  starttrace = owner getvieworigin();
  endtrace = starttrace + anglesToForward(owner getplayerangles()) * 50000;
  ignoreents = owner killstreak_utility::playerkillstreakgetownerlookatignoreents();
  trace = trace::ray_trace(starttrace, endtrace, ignoreents, contentoverride);
  endpos = undefined;

  if(isDefined(trace["hittype"]) && trace["hittype"] != "hittype_none") {
    endpos = trace["position"];
  }

  return endpos;
}

function private function_18746fa344d836f1(targetweapon) {
  self endon(#"death");
  self notify(#"hash_802e0b419e61c683");
  self endon(#"hash_4ad689cb9df85616");

  while(true) {
    currentplayerweapon = self.owner getcurrentweapon();

    if(isDefined(currentplayerweapon) && currentplayerweapon.basename == targetweapon) {
      break;
    }

    waitframe();
  }

  self.var_23b42a4928a6efbb = self.owner playergetzoomfov();

  if(!level.gunshipsettings.var_15b893825838499f) {
    self.owner setclientomnvar("ui_killstreak_zoom_fov", self.var_23b42a4928a6efbb);
  }
}

function private function_2ecb46e24fe87e6d() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"leaving");
  self.owner endon(#"disconnect");
  level endon(#"game_ended");
  outlineasset = undefined;

  if(!isDefined(self.owner.outlineents)) {
    self.owner.outlineents = [];
  }

  while(true) {
    allentities = getEntArray();

    foreach(ent in allentities) {
      if(ent == self) {
        continue;
      }

      entnum = ent getentitynumber();

      if(!isDefined(ent.streakname) && !isDefined(ent vehicle::get_ref()) && !isPlayer(ent)) {
        continue;
      }

      if(ent.streakname && ent.streakname == "vtol_warship") {
        continue;
      }

      if(isDefined(self.owner.outlineents[entnum])) {
        if(ent.outlines.size > 0) {
          continue;
        }
      }

      if(level.teambased && ent.team == self.team) {
        if(level.gunshipsettings.var_7d98054b482fa45c) {
          outlineasset = "cer_gunship_killstreak_friendly";
        } else {
          continue;
        }
      } else {
        outlineasset = "cer_gunship_killstreak_enemy";
      }

      if(utility::issharedfuncdefined(#"outline", #"outlineenableforplayer")) {
        self.owner.outlineents[entnum] = {
          #outlineent: ent, #outlineid: [[utility::getsharedfunc(#"outline", #"outlineenableforplayer")]](ent, self.owner, outlineasset, "killstreak_personal")
        };
      }
    }

    wait 0.1;
  }
}

function private function_6cf65f0b258d941d() {
  gunshipowner = self.owner;

  if(!isDefined(gunshipowner.outlineents)) {
    return;
  }

  foreach(outlineinfo in gunshipowner.outlineents) {
    if(!isDefined(outlineinfo.outlineent) || outlineinfo.outlineent == self) {
      continue;
    }

    if(utility::issharedfuncdefined(#"outline", #"outlinedisable")) {
      [[utility::getsharedfunc(#"outline", #"outlinedisable")]](outlineinfo.outlineid, outlineinfo.outlineent);
    }
  }

  gunshipowner.outlineents = undefined;
}

function private function_6bd125d9c1119895(gunship, gunner, weaponbasename) {
  gunship endon(#"death");
  gunship endon(#"leaving");
  gunship endon(#"crashing");
  gunner endon(#"disconnect");
  self waittill(#"death");
  bundle = level.streakglobals.streakbundles["gunship"];

  if(weaponbasename == level.gunshipsettings.var_3edfb285d2efa861) {
    return;
  }

  var_a17ecb78937dcead = bundle.var_d8f5d2fd737152a0;

  if(weaponbasename == level.gunshipsettings.var_dd4272f777baf396) {
    var_a17ecb78937dcead = bundle.var_5d769cc8c879f535;
    earthquake(level.gunshipsettings.var_281a6e7f3d0c6719, level.gunshipsettings.var_50c6d899745b6485, gunship.origin, 1000);
  }

  if(isDefined(var_a17ecb78937dcead)) {
    gunner killstreak_shared::function_8bd91ec764c0390b(var_a17ecb78937dcead);
  }
}

function empapplied(data) {
  if(isDefined(self)) {
    Crash(self.owner);
  }
}

function function_67317c05031f7cd(data) {
  self endon(#"death");
  self notify(#"hash_e2ffa6b148ef5f18");
  self endon(#"hash_e2ffa6b148ef5f18");
  self.owner endon(#"detach_gunship_intro");
  self.owner endon(#"returning_killstreak_player");
  thread function_c40c841409083979();

  if(!isDefined(self.var_fd125a9888e9226e) && self.flaresreservecount > 0) {
    self.var_fd125a9888e9226e = gettime();

    if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
      [[utility::getsharedfunc(#"flares", #"reducereserves")]](self);
    }

    thread function_7924d9967f3a63c3();

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
      self[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](data.attacker);
    }

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("emped_killstreak");
    }

    return;
  }

  if(self.flaresreservecount > 0 && self.var_fd125a9888e9226e <= gettime() - 10000) {
    self.var_fd125a9888e9226e = gettime();

    if(utility::issharedfuncdefined(#"flares", #"reducereserves")) {
      [[utility::getsharedfunc(#"flares", #"reducereserves")]](self);
    }

    thread function_7924d9967f3a63c3();

    if(utility::issharedfuncdefined(#"flares", #"deploy")) {
      self[[utility::getsharedfunc(#"flares", #"deploy")]]();
    }

    if(utility::issharedfuncdefined(#"killstreak", #"hash_b5eddc2dc7204c48")) {
      self[[utility::getsharedfunc(#"killstreak", #"hash_b5eddc2dc7204c48")]](data.attacker);
    }

    if(utility::issharedfuncdefined(#"player", #"doscoreevent")) {
      data.attacker thread[[utility::getsharedfunc(#"player", #"doscoreevent")]]("emped_killstreak");
    }
  }
}

function private function_c40c841409083979() {
  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "off");
  result = utility::waittill_any_ents_or_timeout_return(0.1, self.owner, "detach_gunship_intro", self.owner, "returning_killstreak_player", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "on");
  result = utility::waittill_any_ents_or_timeout_return(0.05, self.owner, "detach_gunship_intro", self.owner, "returning_killstreak_player", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "off");
  result = utility::waittill_any_ents_or_timeout_return(0.25, self.owner, "detach_gunship_intro", self.owner, "returning_killstreak_player", self, "death");

  if(result != "timeout" || !isalive(self)) {
    return;
  }

  self.owner killstreak_utility::function_d546aaa588f088c3(self.streakname, "on");
}

function private function_5c576910469d4fde(params) {
  if(params.objweapon.var_5e3a1c87edc1edd5 == #"gunship_bomb") {
    bundle = level.streakglobals.streakbundles["gunship"];
    return bundle.var_39c08509e3fb7d26;
  }
}

function function_dee90b4abdcbc2c9(bombparent, bomb) {
  self endon(#"death");
  self.owner endon(#"hash_ce2b7155ad7bb99d");
  self.owner endon(#"hash_748e61fd3945540f");

  while(isDefined(bombparent) && isDefined(bomb)) {
    sphere(self.origin, 250, (1, 0, 0), 0, 1);
    sphere(bombparent.origin, 250, (1, 0, 0), 0, 1);
    sphere(bomb.origin, 250, (1, 0, 0), 0, 1);
    waitframe();
  }
}

function function_7df89bf5857ced3a(var_f0574b4cc0f1975a) {
  self endon(#"death");
  self.owner endon(#"hash_ce2b7155ad7bb99d");
  self.owner endon(#"hash_748e61fd3945540f");

  while(isDefined(var_f0574b4cc0f1975a.origin)) {
    trace = trace::ray_trace(self.origin, self.origin - (0, 0, 40000), self);
    line(self.origin, trace["<dev string:xcc>"], (1, 1, 1), 1, 0, 1);
    sphere(var_f0574b4cc0f1975a.origin, 50, (1, 1, 0), 0, 1);
    self.owner iprintlnbold("<dev string:xd5>" + distance(self.origin, trace["<dev string:xcc>"]));
    waitframe();
  }
}

function function_ec72695e596cbde7(tagname, showaxis) {
  self endon(#"death");

  while(true) {
    debuglocation = self.origin;

    if(isDefined(tagname)) {
      debuglocation = self gettagorigin(tagname);
    }

    sphere(debuglocation, 100, (1, 1, 1), 0, 1);

    if(showaxis) {
      testforward = anglesToForward(self.angles);
      testright = anglestoright(self.angles);
      testup = anglestoup(self.angles);
      line(debuglocation, debuglocation + testforward * 1000, (1, 0, 0), 1, 0, 1);
      line(debuglocation, debuglocation + testright * 1000, (0, 1, 0), 1, 0, 1);
      line(debuglocation, debuglocation + testup * 1000, (0, 0, 1), 1, 0, 1);
    }

    wait 0.05;
  }
}

function function_8b30c5afebb93084() {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self.owner notifyonplayercommand("<dev string:xe0>", "<dev string:xfc>");
  self.owner notifyonplayercommand("<dev string:x106>", "<dev string:x123>");
  self.owner notifyonplayercommand("<dev string:x106>", "<dev string:x12d>");

  if(isDefined(self.flashlight)) {
    self.flashlight notify(#"flashlight_on");
  }

  weaponstocycle = [level.gunshipsettings.var_dd4272f777baf396, level.gunshipsettings.var_8969fe590c36e582, level.gunshipsettings.var_3edfb285d2efa861];
  currentdebugweaponindex = 0;
  currentdebugweapon = weaponstocycle[0];

  while(true) {
    result = self.owner utility::waittill_any_return("<dev string:xe0>", "<dev string:x106>");

    if(!isDefined(result)) {
      waitframe();
      continue;
    }

    if(result == "<dev string:xe0>") {
      currentdebugweaponindex++;

      if(currentdebugweaponindex > 2) {
        currentdebugweaponindex = 0;
      }

      currentdebugweapon = weaponstocycle[currentdebugweaponindex];
      self.owner iprintlnbold("<dev string:x138>" + currentdebugweapon);
      continue;
    }

    shotgoal = function_5a6017fda6e81e6d(self.owner);
    thread function_c6d240b541484f8a(shotgoal, currentdebugweapon);
  }
}

function function_4ac2af56af6a6647(weapon) {
  return weaponfiretime(weapon);
}

function function_5a6017fda6e81e6d(owner) {
  content = ["<dev string:x153>", "<dev string:x16c>", "<dev string:x188>"];
  contentoverride = physics_createcontents(content);
  starttrace = owner getvieworigin();
  endtrace = starttrace + anglesToForward(owner getplayerangles()) * 50000;
  trace = trace::ray_trace(starttrace, endtrace, level.characters, contentoverride);
  endpos = trace["<dev string:xcc>"];
  return endpos;
}

function function_c6d240b541484f8a(shotgoal, currentdebugweapon) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self.owner endon(#"hash_ce2b7155ad7bb99d");
  self.owner endon(#"hash_748e61fd3945540f");

  while(true) {
    sphere(shotgoal, 10, (1, 1, 0), 0, 60);
    self.owner iprintlnbold("<dev string:x1a0>" + currentdebugweapon + "<dev string:x1a8>" + shotgoal + "<dev string:x1ad>" + getweaponexplosionradius(currentdebugweapon));
    ammoleft = weaponmaxammo(currentdebugweapon);
    thread function_3bf288e5e1795d8c(shotgoal);

    while(ammoleft > 0) {
      var_5a969db3aa4eb797 = undefined;

      if(utility::issharedfuncdefined(#"gunship", #"getbombingpoint")) {
        var_5a969db3aa4eb797 = [[utility::getsharedfunc(#"gunship", #"getbombingpoint")]](shotgoal, 100);
      }

      projectile = weapon_utility::_magicbullet(makeweapon(currentdebugweapon), self.origin, var_5a969db3aa4eb797, self.owner);
      ammoleft--;

      if(ammoleft == 0) {
        wait 1;
        reloadtimer = level.weaponreloadtime[currentdebugweapon];

        while(reloadtimer > 0) {
          self.owner iprintlnbold("<dev string:x1bf>" + currentdebugweapon);
          reloadtimer--;
          wait 1;
        }
      }

      wait function_4ac2af56af6a6647(currentdebugweapon);
    }
  }
}

function function_3bf288e5e1795d8c(shotgoal) {
  self endon(#"death");
  self endon(#"leaving");
  self endon(#"crashing");
  self.owner endon(#"hash_ce2b7155ad7bb99d");
  self.owner endon(#"hash_748e61fd3945540f");

  while(true) {
    if(isDefined(self.flashlight)) {
      self.flashlight.angles = vectortoangles(shotgoal - self.origin);
    }

    line(self.origin, shotgoal, (1, 1, 1), 1, 0, 1);
    waitframe();
  }
}

function function_e92fa65ab38c2da9() {
  self endon(#"death");
  wait 10;
  data = damage_utility::packdamagedata(self.owner, self, 1, self.currentprimaryweapon, "<dev string:x1ca>", self);
  function_67317c05031f7cd(data);
  wait 10;
  function_67317c05031f7cd(data);
}

function private function_50fcc4a4d52940f3(gunship, owner) {
  setDvar(@ "hash_59c03db485d3a0fd", 0);
  currdamagestate = 0;

  while(true) {
    if(!isDefined(gunship)) {
      break;
    }

    newdamagestate = getdvarint(@ "hash_59c03db485d3a0fd", 0);

    if(newdamagestate != currdamagestate) {
      if(newdamagestate == 0) {
        gunship function_efe9c99b0cf41141();
      } else if(newdamagestate == 1) {
        gunship function_2b92632daaa6b4c0();
      } else if(newdamagestate == 2) {
        gunship function_12540d67807e8391();
      } else if(newdamagestate == 3) {
        gunship function_5c489b2269deec85();
      } else if(newdamagestate == 4) {
        gunship function_eff4fc84e85bc7da();
      }

      currdamagestate = newdamagestate;
    }

    var_4deacce2f2df929f = getdvarint(@ "hash_ecd4b3e4e39d1b72", 0);

    if(var_4deacce2f2df929f) {
      owner notify(#"deployDebugFlare");
      wait 0.1;
      setDvar(@ "hash_ecd4b3e4e39d1b72", 0);
    }

    wait 0.1;
  }
}

# /