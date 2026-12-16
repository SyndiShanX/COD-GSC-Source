/********************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_phone.gsc
********************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\zm\systems\zm_save.gsc;
#using script_16ea1b94f0f381b3;
#using scripts\mp\player_banter.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_pap_quest.gsc;
#using scripts\common\active_env\portals.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\maps\zm_sat_scarab\zm_sat_scarab_rb.gsc;
#using scripts\mp\doorbuy.gsc;
#using script_7c5632db7555b4f5;
#using scripts\mp\zm\systems\zm_quest.gsc;
#using scripts\common\active_env\utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\equipment;

#namespace zm_sat_scarab_phone;

function init() {
  var_23a4e85a48865d84 = utility::getStruct("zm_sat_scarab_phone", "targetname");

  if(!var_23a4e85a48865d84) {
    return;
  }

  level utility::flag_wait("scriptables_ready");
  var_ce1153548bef4375 = getscriptablearray("doorbuy_door_18", #targetname);
  a_doors = arraycombineunique(a_doors, var_ce1153548bef4375);
  var_acc3550c7b0f250a = getentitylessscriptablearray("doorbuy_door_18", #targetname);
  a_doors = arraycombineunique(a_doors, var_acc3550c7b0f250a);
  var_96b9bafc58ce0301 = getEntArray("doorbuy_door_18", #targetname);
  a_doors = arraycombineunique(a_doors, var_96b9bafc58ce0301);

  foreach(door in a_doors) {
    door.script_noteworthy = "no_minimap";

    if(door.var_954ab25ca7274839) {
      door.var_954ab25ca7274839 freescriptable();
    }
  }

  level utility::add_fx("teleport_3p", "vfx_t10_gameplay_zm_bgb_anywhere_but_here_teleport_zmb_3p");
  var_23a4e85a48865d84 scene::play([], "init", "sat_scene_scarab_answer_call_zm");
  [var_4fbe82bc1129cd0e] = var_23a4e85a48865d84 scene::get_entities();
  var_4fbe82bc1129cd0e.scene_root = var_23a4e85a48865d84;

  if(level utility::flag("only_scarab_phone_visuals")) {
    return;
  }

  var_4fbe82bc1129cd0e.interact = zm_quest::function_91f9590e98d57ff6(var_4fbe82bc1129cd0e.origin + (0, 0, 8), &function_d879c005a663e484, &function_ab30f2d192df9206, "extrasmall_unusablewhenobstructed");
  var_4fbe82bc1129cd0e.interact.var_4fbe82bc1129cd0e = var_4fbe82bc1129cd0e;
  level.var_f20e30393c1c5f9f = var_4fbe82bc1129cd0e;
  level.var_255753bd26bf0bdd = 0;
  level.var_71af9b4e3751cbbf = 0;
  level callback::add("on_round_end", &on_round_end);
  level.var_2b2c09e72081e859 = getEnt("portal_brush", #targetname);
  level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362 = getEnt("scarab_portal_forward", #targetname);

  if(level.var_2b2c09e72081e859) {
    level.var_2b2c09e72081e859 hide();
  }

  level thread function_490540b1f3015d18();
  level thread function_37b1be0dcede9301();
  level thread function_b72cb5eadc2539c8();
  level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_2758a512189db7aa = 1;
  level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_670c0bc02418cdc3 = &function_4dbccf80de5ac9;
  level namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_ed1be3d917da49ba", &function_4cb5b7295a7621a3);

  level thread function_f7493d96ad7faf74();

  level thread function_dc160a480e12c05b();
}

function private function_490540b1f3015d18() {
  level utility::flag_wait("doorbuy_init_complete");
  var_5ab037e695dff2c2 = getEnt("doorbuy_door_18", "target2");
  var_5ab037e695dff2c2.var_a0d364b16ee53ab6 = "";
  var_5ab037e695dff2c2 interaction::function_316e9b54139e4683();
  var_5ab037e695dff2c2 makeunusable();
  level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5 = [];
  var_ed92d3edd3eded9 = utility::getStruct("zm_sat_scarab_phone_spirit_path0", "targetname");

  for(i = 0;; i++) {
    if(!isDefined(level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5)) {
      level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5 = [];
    }

    level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5[level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5.size] = var_ed92d3edd3eded9.origin;

    if(!var_ed92d3edd3eded9.target) {
      break;
    }

    var_ed92d3edd3eded9 = utility::getStruct(var_ed92d3edd3eded9.target, "targetname");
  }

  level utility::add_fx("phone_spirit", "vfx_sat_levels_zm_scarab_spirit");
}

function private function_b72cb5eadc2539c8() {
  level endon(#"game_ended");
  level zm_quest::register_quest_step(#"hash_9f1bb06f19fe2521", #"survive");
  level zm_quest::register_quest_step(#"hash_9f1bb06f19fe2521", #"Answer");
  level zm_quest::register_quest_step(#"hash_9f1bb06f19fe2521", #"escape");
  level zm_save::function_1f44a48caae2acbf();
  level.var_f20e30393c1c5f9f.var_b249c3f5faace516 = level zm_quest::function_73720cdf21c3cfd7(#"hash_9f1bb06f19fe2521", #"hash_9c0ac2a3b56a997d") ?? 0;
  level utility::flag_wait_all("initial_player_connected", "zone_setup_finished", "begin_round_logic");

  if(level.var_f20e30393c1c5f9f.var_b249c3f5faace516) {
    level notify(#"phone_portal_initialized");
    level utility::flag_set("phone_portal_initialized");
    portals::function_4ff68ca81365cfbc();
    var_66565a6231a1994a = namespace_b390d82c7dc91370::function_41160421ad0382b();

    if(var_66565a6231a1994a.size > 0) {
      function_857b200df7e6b159();
    }

    var_64977c0d702cc59d = namespace_b390d82c7dc91370::function_64977c0d702cc59d();

    if(var_64977c0d702cc59d) {
      level thread function_a92efbbd3982daf4(#"survive");
      level thread function_a92efbbd3982daf4(#"Answer", undefined, #"escape", 2, 1);
      level.var_f20e30393c1c5f9f.var_12c3e41f78d1cce2 = 1;
    } else {
      level.var_f20e30393c1c5f9f.var_aa3febe5f666b58f = 1;
    }
  } else {
    level thread function_a92efbbd3982daf4(undefined, undefined, #"survive", 1);
  }

  level utility::flag_set("load_phone_finished");
  level thread zm_quest::start_quest(#"hash_9f1bb06f19fe2521");
}

function private function_37b1be0dcede9301() {
  level endon(#"game_ended");
  level utility::flag_wait("open_sesame");
  level thread function_92c12a64aea31e3(1);
  level function_52badc8ddadcbbd6();
}

function private on_round_end(sparams) {
  self notify(#"hash_73556d88b8a8e44b");
  self endon(#"hash_73556d88b8a8e44b");
  var_ce3ed9b3b5f106bc = sparams.roundnumber ?? zm_utility::get_round_number();
  var_926826280888e3a7 = var_ce3ed9b3b5f106bc + 1;

  if(!function_3e30880ab508e27e(sparams)) {
    return;
  }

  wait 3.5;

  if(!function_3e30880ab508e27e(sparams)) {
    return;
  }

  if(!level.var_b68b1e1ce895ade) {
    if(var_926826280888e3a7 < 3) {
      utility::flag_wait("round_1_vo_done");
    } else {
      utility::flag_wait("round_2_vo_done");
    }
  }

  level thread function_b1d4510dc40ed224();
}

function private function_3e30880ab508e27e(sparams) {
  var_ce3ed9b3b5f106bc = sparams.roundnumber ?? zm_utility::get_round_number();
  var_926826280888e3a7 = var_ce3ed9b3b5f106bc + 1;

  if(level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8 || level.var_f20e30393c1c5f9f utility::ent_flag("is_opening_portal_sequence")) {
    return false;
  }

  if(var_926826280888e3a7 < 3) {
    return false;
  }

  if(var_926826280888e3a7 == 3 && !sparams.var_e7c2c09903c13bf7) {
    return false;
  }

  if(level.var_255753bd26bf0bdd) {
    return false;
  }

  if(level.var_71af9b4e3751cbbf) {
    return false;
  }

  if(level utility::callsharedfunc(#"zm_quest", #"hash_9b839bc2ba7777ff")) {
    return false;
  }

  var_66565a6231a1994a = namespace_b390d82c7dc91370::function_41160421ad0382b();

  if(var_66565a6231a1994a.size < 1) {
    return false;
  }

  return true;
}

function function_b1d4510dc40ed224() {
  level thread function_a92efbbd3982daf4(#"survive", undefined, #"Answer", 2);
  level function_b7aa182285be08da();

  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516 && !level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8 && !level.var_71af9b4e3751cbbf) {
    level thread function_a92efbbd3982daf4(#"Answer", undefined, #"survive", 2);
  }
}

function private function_b7aa182285be08da(var_258b9d1887ab385b) {
  level endon(#"hash_e0f5a7e7b88d658b", #"phone_portal_initialized", #"phone_ring_end");

  if(level utility::flag("phone_ring_end")) {
    return;
  }

  level.var_255753bd26bf0bdd = 1;
  logstring("Scarab Safehouse Phone: Phone is ringing at " + gettime());

  iprintlnbold("<dev string:x24>" + gettime());

  var_c76d090dd357f189 = 15;

  if(!level.var_f20e30393c1c5f9f.var_98ef83a2556a73e7) {
    var_c76d090dd357f189 = 30;
  }

  var_d8aaf42cd12a101 = var_c76d090dd357f189 / 5;
  level.var_f20e30393c1c5f9f.var_98ef83a2556a73e7 = 1;

  for(i = 0; i < var_d8aaf42cd12a101; i++) {
    playsoundatpos(level.var_f20e30393c1c5f9f.origin, "evt_zm_phonebooth_ring_far");
    wait 5;
  }

  level.var_255753bd26bf0bdd = 0;
  logstring("Scarab Safehouse Phone: Phone stopped ringing at " + gettime());

  iprintlnbold("<dev string:x51>" + gettime());
}

function function_8d579bd589a6afea() {
  level endon(#"hash_e0f5a7e7b88d658b");
  level.var_b68b1e1ce895ade = 1;

  while(!level.var_255753bd26bf0bdd) {
    level function_b7aa182285be08da(1);
  }
}

function private function_d879c005a663e484(player) {
  player iprintlnbold("<dev string:x83>");

  if(level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8) {
    logstring("Scarab Safehouse Phone: Phone is currently being answered");

    player iprintlnbold("<dev string:x8e>");

    return;
  }

  if(!level.var_255753bd26bf0bdd) {
    logstring("Scarab Safehouse Phone: Phone isn't ringing");

    player iprintlnbold("<dev string:xc8>");

    return;
  }

  if(zm_utility::get_round_number() < 3 && !level.var_b68b1e1ce895ade) {
    logstring("Scarab Safehouse Phone: Current round is too early to activate the phone");

    player iprintlnbold("<dev string:xf4>");

    return;
  }

  if(player.var_6df713f21e9075d1 && player.var_6df713f21e9075d1.var_536177437db76a1f && player.var_6df713f21e9075d1.var_536177437db76a1f.third_person) {
    player.var_6df713f21e9075d1.var_536177437db76a1f hide();
    player.var_6df713f21e9075d1.var_536177437db76a1f hidefromplayer(player);
    player.var_242c89ca96990d82 = 1;
  }

  self.var_4fbe82bc1129cd0e stoploopsound("evt_phone_ring");
  level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8 = 1;
  player function_28be90b6a188a2e0(self.var_4fbe82bc1129cd0e);
  level.var_f20e30393c1c5f9f.var_44a91d6a5c9357f8 = 0;
}

function private function_ab30f2d192df9206(usable, player) {
  if(player.interactions_disabled || !level.var_255753bd26bf0bdd) {
    return {
      #var_26bbd300351fde34: 0, #string: &"", #type: "HINT_NOICON"};
  }

  return {
    #var_26bbd300351fde34: 0, #string: &"ZM_SAT_SCARAB/ANSWER_PHONE", #type: "HINT_BUTTON"};
}

function function_28be90b6a188a2e0(phone) {
  level endon(#"game_ended");
  level notify(#"hash_e0f5a7e7b88d658b");
  level.var_255753bd26bf0bdd = 0;
  logstring("Scarab Safehouse Phone: Phone stopped ringing at " + gettime());

  iprintlnbold("<dev string:x51>" + gettime());

  val::set("answered_scarab_phone", "ignoreme", 1);
  val::set_array("answered_scarab_phone", ["allow_ping", "show_hud_names", "allow_equipment_wheel"], 0);
  val::set("answered_scarab_phone", "lerp_fov_scale", [0, 0.25]);
  self setstance("stand", 1, 1);

  if(!level utility::flag("safehouse_exterior_door_bought")) {
    level musicbank_utility::function_683e33ddcb824d18(#"round_start");
    level musicbank_utility::function_683e33ddcb824d18(#"round_end");
    level utility::delaythread(10, &musicbank_utility::function_e146ca500a84f52f, #"round_start");
    level utility::delaythread(10, &musicbank_utility::function_e146ca500a84f52f, #"round_end");
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_2dd6c63a1e1a7bc5");
  }

  level thread function_92c12a64aea31e3();
  level player_banter::function_4682263196c4e001();
  level overlord::function_f2fedd3be0be82ef();
  waitframe();
  scene::add_scene_func("sat_scene_scarab_answer_call_zm", &function_84a798b6b2458582, "callback_play");
  phone.scene_root scene::play(self, "enter", "sat_scene_scarab_answer_call_zm");
  level thread zm_quest::function_d5ef98341fd6a057(["scarab_pap_a_p"], level.players, undefined, 1);

  if(isDefined(self)) {
    thread utility::delay_notify(7.63, "phone_done");
    phone.scene_root thread scene::play(self, "loop", "sat_scene_scarab_answer_call_zm");
    utility::waittill_any("phone_done", "death_or_disconnect");
  }

  phone.scene_root scene::play(self, "exit", "sat_scene_scarab_answer_call_zm");

  if(isDefined(self)) {
    self.var_242c89ca96990d82 = undefined;
    utility::delaythread(2, &val::reset, "answered_scarab_phone", "ignoreme");
    val::reset("answered_scarab_phone", "lerp_fov_scale");
    val::reset("answered_scarab_phone", "allow_ping");
    val::reset("answered_scarab_phone", "show_hud_names");
    val::reset("answered_scarab_phone", "allow_equipment_wheel");
  }
}

function function_92c12a64aea31e3(var_1b1d0287f11f4d15) {
  level endon(#"game_ended");
  var_525d18e32e9e0adb = getEntArray("doorbuy_door_18", "targetname");
  var_5ab037e695dff2c2 = getEnt("doorbuy_door_18", "target2");

  if(var_1b1d0287f11f4d15) {
    level utility::array_thread(var_525d18e32e9e0adb, &doorbuy::function_f3160e450543b4f1);
    earthquake(0.5, 2, var_5ab037e695dff2c2.origin, 3000);
    playrumbleonposition("zm_cannon_rumble", var_5ab037e695dff2c2.origin);
    function_a73a959c613427b3();
    return;
  }

  if(level.var_f20e30393c1c5f9f utility::ent_flag("is_spirit_opening_door")) {
    return;
  }

  level.var_f20e30393c1c5f9f utility::ent_flag_set("is_spirit_opening_door");
  level.var_f20e30393c1c5f9f utility::ent_flag_set("is_opening_portal_sequence");
  level thread function_a92efbbd3982daf4(#"survive");
  level thread function_a92efbbd3982daf4(#"Answer");
  var_ab099f4e13d362e5 = level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5[0];
  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f = utility::spawn_model("tag_origin", var_ab099f4e13d362e5, (0, 0, 0));
  playFXOnTag(utility::getfx("phone_spirit"), level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f, "tag_origin");
  level thread function_4deb1d2ff2005921();
  var_3bd7aced70cf9167 = level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5[7];

  do {
    if(!level utility::flag("safehouse_exterior_door_bought") && distancesquared(level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f.origin, var_3bd7aced70cf9167) <= squared(8)) {
      level utility::array_thread(var_525d18e32e9e0adb, &doorbuy::function_f3160e450543b4f1);

      if(var_5ab037e695dff2c2) {
        earthquake(0.5, 2, var_5ab037e695dff2c2.origin, 3000);
        playrumbleonposition("zm_cannon_rumble", var_5ab037e695dff2c2.origin);
        playsoundatpos(var_5ab037e695dff2c2.origin, #"evt_papq_house_door_blast");
      }
    }

    waitframe();
  }
  while(!level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f utility::ent_flag("is_spline_finished"));

  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f bobbing((0, 0, 1), 12, 1.25);
  wait 2.75;
  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f delete();
  level.var_f20e30393c1c5f9f utility::ent_flag_clear("is_spirit_opening_door");
  function_a73a959c613427b3();
  level.var_a4dcfacd7ce9e0f5 = 1;
  level.var_f20e30393c1c5f9f utility::ent_flag_clear("is_opening_portal_sequence");
}

function function_4deb1d2ff2005921() {
  level endon(#"open_sesame");
  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f endon(#"death");
  var_16e3c2dec63d7e6 = 7;
  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f utility::function_2159dd4196ff4b81(level.var_f20e30393c1c5f9f.var_c2f5fb7b32a806d5, var_16e3c2dec63d7e6, 1, 1, 0, 1, 0.5);
  level.var_f20e30393c1c5f9f.var_4c36c3f356f0a64f utility::ent_flag_set("is_spline_finished");
}

function function_a73a959c613427b3() {
  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516 && !level utility::flag("phone_portal_initialized")) {
    portals::function_4ff68ca81365cfbc();
    level notify(#"phone_portal_initialized");
    level utility::flag_set("phone_portal_initialized");
    level zm_quest::function_4eefe6de31f5ddab(#"hash_9f1bb06f19fe2521", #"hash_9c0ac2a3b56a997d", 1);
  }

  function_857b200df7e6b159();

  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516) {
    wait 2.5;
    level thread function_a92efbbd3982daf4(#"survive");
    level thread function_a92efbbd3982daf4(#"Answer", undefined, #"escape", 2);
  }
}

function private function_e163da40515b7cda() {
  wait 3;

  if(isPlayer(self)) {
    self.var_40ecaafdee9445f1 = undefined;
  }
}

function function_4dbccf80de5ac9(var_fd3a9f9e9a2a06c2) {
  var_fd3a9f9e9a2a06c2 endon(#"death");

  if(!isPlayer(var_fd3a9f9e9a2a06c2)) {
    return;
  }

  e_player = var_fd3a9f9e9a2a06c2;

  if(!isalive(e_player)) {
    return;
  }

  if(e_player.var_91fcb25e477b80f9) {
    return;
  }

  if(!level.var_71af9b4e3751cbbf) {
    return;
  }

  var_fd3a9f9e9a2a06c2.var_40ecaafdee9445f1 = 1;
  var_fd3a9f9e9a2a06c2 thread function_e163da40515b7cda();
  var_fd3a9f9e9a2a06c2 endon(#"death_or_disconnect");
  player_position = var_fd3a9f9e9a2a06c2 getorigin();
  var_6fd2b5670aa472fb = var_fd3a9f9e9a2a06c2 getplayerangles();
  player_forward = anglesToForward(var_6fd2b5670aa472fb);
  var_f969f0d8df1cfda5 = anglestoup(var_6fd2b5670aa472fb);
  playFX(level._effect["teleport_3p"], player_position, player_forward, var_f969f0d8df1cfda5);
  trigger = self;
  var_229de8f72718880b = function_7f3b987936c7714f(e_player getplayerangles(), trigger);
  var_8c04fa0af1c9355c = function_4ef03da65b0ecbfc(e_player getvelocity(), trigger);

  if(trigger.var_3a87370b07a6c406 === (1, 1, 1)) {
    var_363abe40bb74d86 = var_fd3a9f9e9a2a06c2.origin + trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 - trigger.var_d989bdd2f7142386;
  } else {
    var_e30d6120c156005c = var_fd3a9f9e9a2a06c2.origin - trigger.var_d989bdd2f7142386;
    var_e30d6120c156005c = utility::function_6b6c127afa12d17((0, 0, 0), var_e30d6120c156005c, trigger.angles * -1);
    var_e30d6120c156005c = (clamp(var_e30d6120c156005c[0], trigger.var_98b525faf6361e54[0] * -1, trigger.var_98b525faf6361e54[0]), clamp(var_e30d6120c156005c[1], trigger.var_98b525faf6361e54[1] * -1, trigger.var_98b525faf6361e54[1]), clamp(var_e30d6120c156005c[2], trigger.var_98b525faf6361e54[2] * -1, trigger.var_98b525faf6361e54[2]));
    var_d0578d07d14a547 = var_e30d6120c156005c * trigger.var_3a87370b07a6c406;
    var_d0578d07d14a547 = utility::function_6b6c127afa12d17((0, 0, 0), var_d0578d07d14a547, trigger.angles);
    var_363abe40bb74d86 = trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 + var_d0578d07d14a547;
  }

  var_363abe40bb74d86 = utility::function_6b6c127afa12d17(trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386, var_363abe40bb74d86, trigger.var_7568471ee00ffbec);
  e_player dontinterpolate();
  e_player setOrigin(var_363abe40bb74d86);
  e_player setplayerangles(var_229de8f72718880b);
  e_player setvelocity(var_8c04fa0af1c9355c);
  var_a99e9591d3290aa3 = e_player function_45d2d1c66809e8b9();
  e_player function_fe1d70a07d74725(var_a99e9591d3290aa3 + trigger.var_7568471ee00ffbec[1]);
  e_player utility::function_7c10ea82c1e305b8("playerTeleport", "scarabOn");
  e_player function_3f0aea77323b200a();

  if(isDefined(trigger.var_68cbf87d1d84490b)) {
    trigger.var_68cbf87d1d84490b utility::function_7c10ea82c1e305b8("portal_anim", "trigger_player");
  }

  if(isDefined(trigger.var_843c6c39b36a7fa6.var_68cbf87d1d84490b)) {
    trigger.var_843c6c39b36a7fa6.var_68cbf87d1d84490b utility::function_7c10ea82c1e305b8("portal_anim", "trigger_player");
  }

  level thread function_fd6b8fc65fe0a410();

  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516 || level.var_f20e30393c1c5f9f.var_12c3e41f78d1cce2) {
    var_12c3e41f78d1cce2 = level.var_f20e30393c1c5f9f.var_12c3e41f78d1cce2;

    if(level.var_f20e30393c1c5f9f.var_12c3e41f78d1cce2) {
      level.var_f20e30393c1c5f9f.var_12c3e41f78d1cce2 = 0;
    }

    level thread function_52badc8ddadcbbd6(var_12c3e41f78d1cce2);
  }

  if(e_player.var_2e140f2978133017) {
    e_player.var_2e140f2978133017 = undefined;
    e_player equipment_mp::giveequipment(e_player.var_4775c069681147bb, "secondary");
  }

  player_position = var_fd3a9f9e9a2a06c2 getorigin();
  var_6fd2b5670aa472fb = var_fd3a9f9e9a2a06c2 getplayerangles();
  player_forward = anglesToForward(var_6fd2b5670aa472fb);
  var_f969f0d8df1cfda5 = anglestoup(var_6fd2b5670aa472fb);
  playFX(level._effect["teleport_3p"], player_position, player_forward, var_f969f0d8df1cfda5);
}

function private function_fd6b8fc65fe0a410() {
  wait 1;
  var_66565a6231a1994a = namespace_b390d82c7dc91370::function_41160421ad0382b();

  if(var_66565a6231a1994a.size < 1) {
    function_e31fd04f8a18de90();
    level thread function_75f1473b5491e1db();
  }
}

function private function_75f1473b5491e1db() {
  level endon(#"hash_e494e5680ca5ed90", #"hash_462c836468431b7b");
  var_98518238e7ad3c9c = gettime();

  while(!utility::time_has_passed(var_98518238e7ad3c9c, 30)) {
    var_66565a6231a1994a = namespace_b390d82c7dc91370::function_41160421ad0382b();

    if(var_66565a6231a1994a.size > 0 && !level utility::flag("rh_trial_active")) {
      level thread function_857b200df7e6b159();
      break;
    }

    wait 1;
  }
}

function private function_84a798b6b2458582() {
  var_79a1b4c592a0d24d = scene::function_5fe163f439457bd0();

  foreach(player in var_79a1b4c592a0d24d) {
    if(isPlayer(player)) {
      player thread function_3f0aea77323b200a();
    }
  }
}

function private function_3f0aea77323b200a() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(level utility::flag("its_raining")) {
    if(level utility::issharedfuncdefined(#"scarab_rain", #"hash_bd3ce90cea3f86b5")) {
      utility::callsharedfunc(#"scarab_rain", #"hash_bd3ce90cea3f86b5");
    }
  }
}

function private function_7f3b987936c7714f(var_887f6781de1dc6fa, trigger) {
  if(trigger.var_843c6c39b36a7fa6.var_ba6c19a8ac426aff) {
    var_61fbd8cc0d14a973 = trigger.var_843c6c39b36a7fa6.angles;

    if(!trigger.var_843c6c39b36a7fa6.var_4e3b2b81eae2b045) {
      var_61fbd8cc0d14a973 += (0, 180, 0);
    }

    return (var_887f6781de1dc6fa[0], var_61fbd8cc0d14a973[1], var_887f6781de1dc6fa[2]);
  }

  if(isDefined(trigger.var_843c6c39b36a7fa6.script_rotation_amount)) {
    return trigger.var_843c6c39b36a7fa6.script_rotation_amount;
  }

  return (var_887f6781de1dc6fa[0], var_887f6781de1dc6fa[1] + trigger.var_7568471ee00ffbec[1], var_887f6781de1dc6fa[2]);
}

function private function_4ef03da65b0ecbfc(var_1ac5aa9d55bd6513, trigger) {
  if(trigger.var_843c6c39b36a7fa6.var_ba6c19a8ac426aff) {
    var_d1f605a42e48e93b = anglesToForward(trigger.var_843c6c39b36a7fa6.angles);

    if(!trigger.var_843c6c39b36a7fa6.var_4e3b2b81eae2b045) {
      var_d1f605a42e48e93b *= -1;
    }

    var_76d9d358545ef74 = length(var_1ac5aa9d55bd6513) * var_d1f605a42e48e93b;
  } else {
    var_76d9d358545ef74 = function_60a30c7aa21c4587(var_1ac5aa9d55bd6513, trigger.angles, trigger.var_843c6c39b36a7fa6.angles);
  }

  var_76d9d358545ef74 *= trigger.var_843c6c39b36a7fa6.var_24fc9c98b7363929 ?? 1;
  return var_76d9d358545ef74;
}

function private function_60a30c7aa21c4587(var_4cf6bb3de7021811, var_1e74cadce9bae5ba, var_ec285c40cae2723) {
  var_a5fea4b5b174628 = utility::function_136bd9aeb8121a6b(var_4cf6bb3de7021811, var_1e74cadce9bae5ba);
  var_5da0e93623194c38 = anglestoright(var_ec285c40cae2723) * var_a5fea4b5b174628[0] + anglestoup(var_ec285c40cae2723) * var_a5fea4b5b174628[1] + anglesToForward(var_ec285c40cae2723) * var_a5fea4b5b174628[2];
  return var_5da0e93623194c38;
}

function function_857b200df7e6b159() {
  if(level.var_71af9b4e3751cbbf) {
    return;
  }

  level notify(#"hash_e494e5680ca5ed90");
  var_cd5e283e9b465c9a = level utility::flag("power_on") ? "on_forge_active" : "on";

  if(level.var_2b2c09e72081e859) {
    level.var_2b2c09e72081e859 show();
    level.var_2b2c09e72081e859 notsolid();

    if(level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_68cbf87d1d84490b) {
      level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_68cbf87d1d84490b setscriptablepartstate("base", var_cd5e283e9b465c9a);
    }
  }

  level.var_71af9b4e3751cbbf = 1;

  foreach(player in level.players) {
    if(!player) {
      return;
    }

    player.var_91fcb25e477b80f9 = undefined;

    if(ispointinvolume(player.origin, level.var_2b2c09e72081e859, 1)) {
      level.var_2b2c09e72081e859 function_4dbccf80de5ac9(player);
    }
  }
}

function function_e31fd04f8a18de90() {
  if(!level.var_71af9b4e3751cbbf) {
    return;
  }

  level notify(#"hash_462c836468431b7b");

  if(level.var_2b2c09e72081e859) {
    level.var_2b2c09e72081e859 hide();

    if(level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_68cbf87d1d84490b) {
      level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.var_68cbf87d1d84490b setscriptablepartstate("base", "off");
    }
  }

  level.var_71af9b4e3751cbbf = 0;

  foreach(player in level.players) {
    player.var_91fcb25e477b80f9 = 1;
  }
}

function private function_52badc8ddadcbbd6(var_12c3e41f78d1cce2 = 0) {
  if(level.var_f20e30393c1c5f9f.var_ff2e50a04a5d549a) {
    return;
  }

  level thread function_a92efbbd3982daf4(undefined, undefined, undefined, undefined, var_12c3e41f78d1cce2);
  level.var_f20e30393c1c5f9f.var_ff2e50a04a5d549a = 1;
  level.var_f20e30393c1c5f9f.var_b249c3f5faace516 = 1;
  level zm_quest::function_4eefe6de31f5ddab(#"hash_9f1bb06f19fe2521", #"hash_9c0ac2a3b56a997d", 1);

  if(!level utility::flag("power_on") && !level utility::flag("open_sesame")) {
    wait 2;
    level zm_quest::get_quest(#"hash_fbb52a4fe83b2f5c").var_94c5b7d04e0c2501 = 0;
    level thread namespace_1eb5f9e2f2c67288::function_51f12524c830dd09();
    level.var_f20e30393c1c5f9f.var_aa3febe5f666b58f = 1;
  }
}

function private function_a92efbbd3982daf4(var_ebc34e9ccd213e2f, var_750cf763a0a272 = 0, var_6db23e09279394a1, var_318b62725988b864 = 2, forceupdate = 0) {
  self notify(#"hash_320335a326b62d31");
  self endon(#"hash_320335a326b62d31");

  if(level.var_f20e30393c1c5f9f.var_b249c3f5faace516 && !forceupdate) {
    return;
  }

  if(var_ebc34e9ccd213e2f) {
    level zm_quest::function_fb3af5600f6a9441(var_750cf763a0a272, 1, #"hash_9f1bb06f19fe2521", var_ebc34e9ccd213e2f);
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_9f1bb06f19fe2521", var_ebc34e9ccd213e2f);

    if((var_ebc34e9ccd213e2f == #"Answer" || var_ebc34e9ccd213e2f == #"escape") && level.var_f20e30393c1c5f9f.objectiveid) {
      level zm_quest::function_935902a323ff8f4a(level.var_f20e30393c1c5f9f.objectiveid);
      level.var_f20e30393c1c5f9f.objectiveid = undefined;
    }
  }

  if(var_6db23e09279394a1) {
    level zm_quest::function_fba942a1cfd85f5d(1, 1, #"hash_9f1bb06f19fe2521", var_6db23e09279394a1);
    level zm_quest::function_fb3af5600f6a9441(var_318b62725988b864, 1, #"hash_9f1bb06f19fe2521", var_6db23e09279394a1);

    if(var_6db23e09279394a1 == #"Answer") {
      level.var_f20e30393c1c5f9f.objectiveid = zm_quest::function_dc297429579c6e7f("phone_ringing", 1, "ui_icon_zm_objective", "icon_small_medium", "current", level.var_f20e30393c1c5f9f, 24, &"ZM_SAT_SCARAB/ANSWER_PHONE", undefined, 0, 1);
    } else if(var_6db23e09279394a1 == #"escape") {
      var_a22f17ee71dedccd = level.var_2b2c09e72081e859.var_b7b7f0c65bcf1362.origin;
      level.var_f20e30393c1c5f9f.objectiveid = zm_quest::function_b98d4144845ffc13("enter_portal", 1, "ui_icon_zm_objective", "icon_small_medium", "current", var_a22f17ee71dedccd, 64, &"ZM_SAT_SCARAB/FLEE_PHONE_PORTAL", undefined, 0, 1);
    }
  }

  if(!var_ebc34e9ccd213e2f && !var_6db23e09279394a1) {
    level zm_quest::function_fb3af5600f6a9441(4, 1, #"hash_9f1bb06f19fe2521", #"escape");

    if(level.var_f20e30393c1c5f9f.objectiveid) {
      level zm_quest::function_935902a323ff8f4a(level.var_f20e30393c1c5f9f.objectiveid);
      level.var_f20e30393c1c5f9f.objectiveid = undefined;
    }

    waitframe();
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_9f1bb06f19fe2521", #"survive");
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_9f1bb06f19fe2521", #"Answer");
    level zm_quest::function_fba942a1cfd85f5d(0, 1, #"hash_9f1bb06f19fe2521", #"escape");
    level notify(#"hash_76ba2c056d00a314");
  }
}

function function_4cb5b7295a7621a3(var_fb51301c9d3c7255 = 0) {
  var_66565a6231a1994a = namespace_b390d82c7dc91370::function_41160421ad0382b();

  if(var_66565a6231a1994a.size < 1) {
    function_e31fd04f8a18de90();
    return;
  }

  if(!level.var_f20e30393c1c5f9f.var_b249c3f5faace516) {
    var_525d18e32e9e0adb = getEntArray("doorbuy_door_18", "targetname");

    foreach(var_5ab037e695dff2c2 in var_525d18e32e9e0adb) {
      var_5ab037e695dff2c2 thread doorbuy::function_f3160e450543b4f1();
    }

    var_5ab037e695dff2c2 = getEnt("doorbuy_door_18", "target2");

    if(!level utility::flag("open_sesame") && var_5ab037e695dff2c2) {
      earthquake(0.5, 2, var_5ab037e695dff2c2.origin, 3000);
      playrumbleonposition("zm_cannon_rumble", var_5ab037e695dff2c2.origin);
    }

    level function_a73a959c613427b3();

    if(!var_fb51301c9d3c7255) {
      level thread function_52badc8ddadcbbd6();
    }
  }
}

function function_dc160a480e12c05b() {
  level utility::flag_wait("begin_round_logic");
  level utility::flag_wait_any("scarab_boss_fight_complete", "rh_sees_complete", "rh_tb_return");
  level.var_a85e35e531222e69 = getEnt("scarab_safehouse_portal_forward", #targetname);

  foreach(player in level.players) {
    var_7c170ceae0649b57 = [#"teamselect", player getentitynumber()];
    player.var_aedd4e9402450e41 = spawnscriptable(%"zm_sat_scarab_mq_shadowsmith_spawn", level.var_a85e35e531222e69.origin + (0, 0, -32), level.var_a85e35e531222e69.angles + (0, 180, 0), undefined, var_7c170ceae0649b57);
  }

  level.var_a85e35e531222e69.var_670c0bc02418cdc3 = &function_a96f8c4ab3162560;
  level.var_a85e35e531222e69.var_91fcb25e477b80f9 = 1;

  while(true) {
    level utility::flag_wait("exfil_window_active");
    function_c41dbdae8abb944f();
    level utility::flag_waitopen("exfil_window_active");
    level thread function_fd6b8fc65fe0a410();
    function_eab0e6f353b5be68();
  }
}

function function_c41dbdae8abb944f() {
  level.var_a85e35e531222e69.var_91fcb25e477b80f9 = 0;

  if(level utility::flag("rh_tb_return") && !level utility::flag("scarab_boss_fight_complete") && !level utility::flag("rh_sees_complete")) {
    foreach(player in level.players) {
      if(isDefined(player) && isalive(player)) {
        if(player.var_a10da01c9aea8bf2) {
          player.var_81b5624950f93a39 = undefined;
          player.var_aedd4e9402450e41 setscriptablepartstate("visual", "on_safehouse");
          continue;
        }

        player.var_81b5624950f93a39 = 1;
      }
    }

    return;
  }

  if(level utility::flag("rh_tb_return") && level utility::flag("rh_sees_complete")) {
    foreach(player in level.players) {
      if(isDefined(player) && isalive(player)) {
        if(player.var_a10da01c9aea8bf2) {
          player.var_81b5624950f93a39 = undefined;
          player.var_aedd4e9402450e41 setscriptablepartstate("visual", "on_safehouse");
          continue;
        }

        if(!player utility::ent_flag("rh_toy_placed")) {
          player.var_81b5624950f93a39 = undefined;
          player.var_aedd4e9402450e41 setscriptablepartstate("visual", "on_safehouse");
          continue;
        }

        player.var_81b5624950f93a39 = 1;
      }
    }

    return;
  }

  foreach(player in level.players) {
    if(isDefined(player) && isalive(player)) {
      player.var_81b5624950f93a39 = undefined;
      player.var_aedd4e9402450e41 setscriptablepartstate("visual", "on_safehouse");
    }
  }
}

function function_eab0e6f353b5be68() {
  if(isDefined(level.var_a85e35e531222e69)) {
    level.var_a85e35e531222e69.var_91fcb25e477b80f9 = 1;
  }

  foreach(player in level.players) {
    if(isalive(player) && isDefined(player)) {
      player.var_81b5624950f93a39 = 1;
      player.var_aedd4e9402450e41 setscriptablepartstate("visual", "hidden");
    }
  }
}

function function_a96f8c4ab3162560(var_fd3a9f9e9a2a06c2) {
  var_fd3a9f9e9a2a06c2 endon(#"death");

  if(!isPlayer(var_fd3a9f9e9a2a06c2)) {
    return;
  }

  e_player = var_fd3a9f9e9a2a06c2;

  if(!isalive(e_player)) {
    return;
  }

  if(e_player.var_81b5624950f93a39) {
    return;
  }

  if(isDefined(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8) && arraycontains(level.var_d59cf14644e9665e.var_926b5e4bfc8821e8, e_player)) {
    return;
  }

  var_fd3a9f9e9a2a06c2 endon(#"death_or_disconnect");
  player_position = var_fd3a9f9e9a2a06c2 getorigin();
  var_6fd2b5670aa472fb = var_fd3a9f9e9a2a06c2 getplayerangles();
  player_forward = anglesToForward(var_6fd2b5670aa472fb);
  var_f969f0d8df1cfda5 = anglestoup(var_6fd2b5670aa472fb);
  playFX(level._effect["teleport_3p"], player_position, player_forward, var_f969f0d8df1cfda5);
  trigger = self;
  var_229de8f72718880b = function_7f3b987936c7714f(e_player getplayerangles(), trigger);
  var_8c04fa0af1c9355c = function_4ef03da65b0ecbfc(e_player getvelocity(), trigger);

  if(trigger.var_3a87370b07a6c406 === (1, 1, 1)) {
    var_363abe40bb74d86 = var_fd3a9f9e9a2a06c2.origin + trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 - trigger.var_d989bdd2f7142386;
  } else {
    var_e30d6120c156005c = var_fd3a9f9e9a2a06c2.origin - trigger.var_d989bdd2f7142386;
    var_e30d6120c156005c = utility::function_6b6c127afa12d17((0, 0, 0), var_e30d6120c156005c, trigger.angles * -1);
    var_e30d6120c156005c = (clamp(var_e30d6120c156005c[0], trigger.var_98b525faf6361e54[0] * -1, trigger.var_98b525faf6361e54[0]), clamp(var_e30d6120c156005c[1], trigger.var_98b525faf6361e54[1] * -1, trigger.var_98b525faf6361e54[1]), clamp(var_e30d6120c156005c[2], trigger.var_98b525faf6361e54[2] * -1, trigger.var_98b525faf6361e54[2]));
    var_d0578d07d14a547 = var_e30d6120c156005c * trigger.var_3a87370b07a6c406;
    var_d0578d07d14a547 = utility::function_6b6c127afa12d17((0, 0, 0), var_d0578d07d14a547, trigger.angles);
    var_363abe40bb74d86 = trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386 + var_d0578d07d14a547;
  }

  var_363abe40bb74d86 = utility::function_6b6c127afa12d17(trigger.var_843c6c39b36a7fa6.var_d989bdd2f7142386, var_363abe40bb74d86, trigger.var_7568471ee00ffbec);
  e_player setOrigin(var_363abe40bb74d86);
  e_player setplayerangles(var_229de8f72718880b);
  e_player setvelocity(var_8c04fa0af1c9355c);
  var_a99e9591d3290aa3 = e_player function_45d2d1c66809e8b9();
  e_player function_fe1d70a07d74725(var_a99e9591d3290aa3 + trigger.var_7568471ee00ffbec[1]);
  e_player utility::function_7c10ea82c1e305b8("playerTeleport", "scarabOn");

  if(isDefined(trigger.var_68cbf87d1d84490b)) {
    trigger.var_68cbf87d1d84490b utility::function_7c10ea82c1e305b8("portal_anim", "trigger_player");
  }

  if(isDefined(trigger.var_843c6c39b36a7fa6.var_68cbf87d1d84490b)) {
    trigger.var_843c6c39b36a7fa6.var_68cbf87d1d84490b utility::function_7c10ea82c1e305b8("portal_anim", "trigger_player");
  }

  e_player.var_81b5624950f93a39 = 1;
  e_player.var_aedd4e9402450e41 setscriptablepartstate("visual", "hidden");

  if(function_598b7d6767c2ec28(e_player)) {
    e_player equipment_mp::takeequipment("secondary");
  }

  player_position = var_fd3a9f9e9a2a06c2 getorigin();
  var_6fd2b5670aa472fb = var_fd3a9f9e9a2a06c2 getplayerangles();
  player_forward = anglesToForward(var_6fd2b5670aa472fb);
  var_f969f0d8df1cfda5 = anglestoup(var_6fd2b5670aa472fb);
  playFX(level._effect["teleport_3p"], player_position, player_forward, var_f969f0d8df1cfda5);
  function_857b200df7e6b159();
}

function private function_598b7d6767c2ec28(player) {
  var_24dc036a2bd9a4e0 = player equipment_mp::getcurrentequipment("secondary");

  if(var_24dc036a2bd9a4e0 == "equip_grappling_hook" || var_24dc036a2bd9a4e0 == "equip_grappling_hook_upgraded") {
    player.var_2e140f2978133017 = 1;
    player.var_4775c069681147bb = var_24dc036a2bd9a4e0;
    return 1;
  }
}

function function_717f311c709ea2db() {
  level.players[0] setOrigin((184.964, -3716.1, 1746.45));
  level.players[0] setplayerangles((0, 7.73403, 0));
  wait 1;
  level.players[0] function_28be90b6a188a2e0(level.var_f20e30393c1c5f9f);
}

function function_12396212f4e46ba() {
  level thread function_8d579bd589a6afea();
}

function function_f7493d96ad7faf74() {
  devgui::function_9082edeb5db93280("<dev string:x13d>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x14e>", "<dev string:x15f>", &function_717f311c709ea2db, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x170>", "<dev string:x17d>", &function_12396212f4e46ba, 0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x18a>", "<dev string:x1a8>", &function_4cb5b7295a7621a3, 0);
  devgui::function_77df7fe7dd273e10();
}

# /