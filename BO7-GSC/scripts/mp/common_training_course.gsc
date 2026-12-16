/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common_training_course.gsc
*************************************************/

#using script_18c2f6d91cbc576a;
#using script_30a611dc97bb45c;
#using script_315aa86810d944c;
#using scripts\mp\agents\agent_utils.gsc;
#using script_4f7cbc7a2a2ba890;
#using script_4f9ce8d249a99f4a;
#using script_7af4b8f37e520205;
#using script_9b5f893c39bde3a;
#using scripts\common\damage_effects;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\class;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\gameobjects;
#using scripts\mp\hud_message;
#using scripts\mp\mp_agent;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\operator;
#using scripts\mp\outofbounds;
#using scripts\mp\playerlogic;
#using scripts\mp\supers;
#using scripts\mp\teams;

#namespace namespace_c419434b8e2c5126;

function function_98aa8cdad56b5047() {
  level.registered_triggers = [];
  level.tutorial_dictionary = [];
  level.var_80e907d847fdb68c = [];
  level.var_c03063b5f4fc2dde = [];
  level.var_2e61ab2b37d9ba6f = [];
  level.var_6c97adc07a70b7fc = [];
  level.var_bb4f4ac000751f63 = 0;
}

function onplayerconnect(player) {
  player waittill(#"spawned");

  if(isbot(player)) {
    return;
  }

  player.team = "allies";
  player.sessionteam = player.team;
  player.sessionstate = "playing";

  level.player = player;
}

function function_2ead6d7add3d72(winner, endreasontext, nukedetonated) {
  if(isDefined(level.tutorial_dictionary)) {
    var_4e0fc2dbd25cba8b = 1;

    foreach(tutorial in level.tutorial_dictionary) {
      if(!function_faefa119842f585b(tutorial)) {
        var_4e0fc2dbd25cba8b = 0;
        break;
      }
    }

    if(var_4e0fc2dbd25cba8b && isDefined(level.players[0])) {
      winner = level.players[0].team;
    }
  }
}

function function_e6c0ed093a236b20(player, var_51148b3a280f33e6, tutorial_dictionary) {
  wait var_51148b3a280f33e6;
  tutorial_array = [];

  foreach(tutorial in tutorial_dictionary) {
    tutorial_array[tutorial_array.size] = tutorial;
  }

  var_889beba20932b29b = arraysort(tutorial_array, undefined, &function_c25960b107824fa7);
  assert(var_889beba20932b29b.size <= 15, "<dev string:x24>");
  var_1bee7348e8012def = int(ceil(var_889beba20932b29b.size / 6));

  for(i = 0; i < var_1bee7348e8012def; i++) {
    right_side = int(min(var_889beba20932b29b.size, 6 * (i + 1)));
    left_side = 1 + 6 * i;
    sent_size = right_side - left_side + 1;
    packed_number = function_8b878dec24bedc0e(var_889beba20932b29b[left_side - 1]);

    for(j = left_side; j < right_side; j++) {
      packed_number = packed_number << 4 | function_8b878dec24bedc0e(var_889beba20932b29b[j]);
    }

    packed_number = packed_number << 4 | sent_size;

    if(isDefined(player)) {
      player setclientomnvar("training_course_update_tutorial_list", packed_number);
    }

    wait 1.5;
  }
}

function function_c25960b107824fa7(leftelement, rightelement) {
  return leftelement.order_number < rightelement.order_number;
}

function private function_529df1e6154411d0(v_spawn_position) {
  level endon(#"game_ended");

  if(getdvarint(@ "hash_5bb18d4eb7794e87")) {
    var_18989a0b903e5305 = spawnbot(v_spawn_position, (0, 0, 0));
    var_18989a0b903e5305 playerhide();
    setplayerviewmodel(var_18989a0b903e5305);
    level.var_18989a0b903e5305 = var_18989a0b903e5305;
  }
}

function function_2cb67c7fc6e3fed5(player) {
  player endon(#"death");

  if(isDefined(player.secondaryweaponobj) && player.secondaryweaponobj.basename != "none") {
    player takeweapon(player.secondaryweaponobj);
  }

  if(isDefined(player.primaryweaponobj) && player.primaryweaponobj.basename != "none") {
    player takeweapon(player.primaryweaponobj);
  }

  player equipment_mp::giveequipment("equip_frag", "primary");
  player equipment_mp::giveequipment("equip_smoke", "secondary");

  if(isDefined(level.current_tutorial.var_85a7b95bc3de3767)) {
    [[level.current_tutorial.var_85a7b95bc3de3767]](player, level.current_tutorial);
  } else {
    player equipment_mp::setequipmentslotammo("primary", 0);
    player equipment_mp::setequipmentslotammo("secondary", 0);
    player perkpackage::perkpackage_giveimmediate("super_ammo_drop", undefined, undefined, undefined, 0);
    player supers_mp::clearsuper();
    player equipment_mp::takeequipment("super");
  }

  player class::loadout_clearperks();
  waitframe();
  attachments = ["t10_microreflex02_ar", "t10_ammo_556n", "t10_underbarrel_recoil_ar_coslo", "t10_grips_quickdraw_ar_coslo", "t10_selectsemi_coslo723", "t10_mags_extclip_ar_coslo", "t10_stock_ar_p01", "t10_bar_ar_p01", "t10_rec_coslo723"];
  primary_weapon = weapon::buildweapon("t10_ar_p01_coslo723_mp", attachments);
  player givemaxammo(primary_weapon);
  player setweaponammostock(primary_weapon, weaponmaxammo(primary_weapon));
  player giveweapon(primary_weapon);
  secondary_weapon = weapon::buildweapon("t10_pi_p14_stiger_mp");
  player giveweapon(secondary_weapon);
  player switchtoweapon(primary_weapon);
}

function setplayerviewmodel(player, operator = % "t10_usa_pl_marshall", operator_skin = % "hash_169c5f86858b7caa") {
  player clearcustomization(1);
  models = operator::function_fb2ad6ca3c6b708d(operator_skin);
  player setoperatorcustomization(operator, operator_skin);
  player teams::setcharactermodels(models[0], models[1], models[2]);
  player.operatorcustomization.body = models[0];
  player.operatorcustomization.head = models[1];
}

function function_aa4c8736e7957afd(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player waittill(#"hash_ef47b53296157ce6");
  weapon = player.currentprimaryweapon;
  player givemaxammo(weapon);
  player setweaponammostock(weapon, weaponmaxammo(weapon));
}

function function_26b6c2dd56a45ccf(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player waittill(#"hash_ef47b53296157ce6");
  weapon = player.currentprimaryweapon;
  maxammo = weaponmaxammo(weapon);

  if(player getweaponammostock(weapon) > maxammo / 2) {
    return 0;
  }

  player givemaxammo(weapon);
  player setweaponammostock(weapon, weaponmaxammo(weapon));
}

function createtutorial(id_string, var_81173965ad64569, tutorial_type, var_96e5beb113f41311, onsetup, oncleanup, onfail, onexit, startlogic, var_3dcac807aca26fce, var_fe1e173811f47789, var_47f8fc3de4a91658, respawn_position, respawn_angles, var_b8abd6e1783d0f45, var_daae47f54aee1cc3, respawn_delay, init_trigger_position, var_fab1026204a06d1a, var_ea16235d963e5ec9, var_11b386f1f1fd262a, var_c7da30c496405c56 = 1, var_5953c9ce8530c19a = 110, start_trigger_radius = 100, var_d67fbb77e4f2e2b5 = 1) {
  tutorial_struct = {
    #fail_state: -1, #is_completed: 0, #is_locked: 0, #var_11b386f1f1fd262a: var_11b386f1f1fd262a, #var_ea16235d963e5ec9: var_ea16235d963e5ec9, #var_fab1026204a06d1a: var_fab1026204a06d1a, #respawn_delay: respawn_delay, #respawn_angles: respawn_angles, #respawn_position: respawn_position, #var_daae47f54aee1cc3: var_daae47f54aee1cc3, #var_b8abd6e1783d0f45: var_b8abd6e1783d0f45, #startlogic: startlogic, #var_47f8fc3de4a91658: var_47f8fc3de4a91658, #var_fe1e173811f47789: var_fe1e173811f47789, #var_3dcac807aca26fce: var_3dcac807aca26fce, #onexit: onexit, #onfail: onfail, #oncleanup: oncleanup, #onsetup: onsetup, #oob_chevrons: [], #var_a5fd41050e0ceb34: 0, #var_98cec33d0b4e8c5: 0, #var_5a63045faffa8fee: 0, #state: 3, #var_96e5beb113f41311: var_96e5beb113f41311, #tutorial_type: tutorial_type, #var_81173965ad64569: var_81173965ad64569, #id_string: id_string
  };
  tutorial_struct.order_number = var_81173965ad64569;
  init_trigger = function_4c7f1d74ec378cc9(tutorial_struct, init_trigger_position, start_trigger_radius, &function_3a0aec7f1e9988a3, &function_5c1689103ca32d82);
  init_trigger.var_9fddedc4642cd31e = 1;
  tutorial_struct.init_trigger = init_trigger;
  registertrigger(init_trigger);
  flag = spawn("script_model", init_trigger_position);

  if(var_c7da30c496405c56) {
    flag setModel(function_68d39c6b75e01593("neutral"));
  }

  tutorial_struct.init_trigger.flag = flag;
  flag notsolid();
  flag makeusable();
  flag setuserange(start_trigger_radius * var_d67fbb77e4f2e2b5);
  flag setHintString(&"t10_training_course/enter_station_hint");
  flag sethintdisplayfov(360);
  flag setCursorHint("HINT_NOICON");
  flag sethintonobstruction("show");
  flag setuseprioritymax();
  level thread function_78ed747911e430e7(flag, tutorial_struct);

  if(false) {
    init_trigger.chevrons = function_a017d1ec37595fa("cer_gamemode_chevron", init_trigger_position, start_trigger_radius, 0.9, 0);
  }

  marker = gameobjects::createobjidobject(init_trigger_position, "neutral", (0, 0, var_5953c9ce8530c19a), undefined, "any", 1, "icon_regular");
  objidpoolmanager::update_objective_icon(marker.objidnum, function_de3c47a67959c59e(tutorial_struct.order_number));
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 9);
  objidpoolmanager::function_a9c7f671147b1e21(marker.objidnum, "icon_small");
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::function_373aaf492aabde6f(marker.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_9d4895ed38151e46(marker.objidnum, 1);
  objidpoolmanager::function_586b631e7bbb592a(marker.objidnum, 1);
  objective_setlabel(marker.objidnum, function_e2157f3642beec77(tutorial_struct.order_number));
  objidpoolmanager::objective_playermask_hidefromall(marker.objidnum);
  tutorial_struct.init_trigger.objective_marker = marker;
  utility::callsharedfunc(#"objective", #"hash_10d5e3bb8a551724", marker.objidnum, init_trigger_position);
  level.tutorial_dictionary[id_string] = tutorial_struct;
  return tutorial_struct;
}

function private function_de3c47a67959c59e(var_689f2422a0e3a729) {
  icon_name = "ui_icon_waypoint_training_station_";

  if(var_689f2422a0e3a729 < 0 || var_689f2422a0e3a729 > 7) {
    iprintlnbold("Icon { " + icon_name + var_689f2422a0e3a729 + 1 + " } does not exist. We would need to create one.");
    return (icon_name + "1");
  }

  return icon_name + var_689f2422a0e3a729 + 1;
}

function function_e2157f3642beec77(var_689f2422a0e3a729) {
  labels = [ &"t10_training_course/station_1_label", &"t10_training_course/station_2_label", &"t10_training_course/station_3_label", &"t10_training_course/station_4_label", &"t10_training_course/station_5_label", &"t10_training_course/station_6_label", &"t10_training_course/station_7_label", &"t10_training_course/station_8_label"];
  assert(var_689f2422a0e3a729 < labels.size, "<dev string:x6d>" + var_689f2422a0e3a729 + "<dev string:xb9>");
  return labels[var_689f2422a0e3a729];
}

function private function_68d39c6b75e01593(flag_type) {
  switch (flag_type) {
    case #"hash_a571cacc018623b8":
      return "t10_decor_gunfight_flag_01";
    case #"hash_5f54b9bf7583687f":
      return "t10_decor_gunfight_flag_01";
    case #"hash_7c2d091e6337bf54":
      return "t10_decor_gunfight_flag_01";
    default:
      return "t10_decor_gunfight_flag_01";
  }
}

function private function_f1ec08cd8f74da12(player, tutorial) {
  if(!function_d1d2cf69e63f6596(tutorial)) {
    function_5c1689103ca32d82(player, tutorial);
    level thread starttutorial(player, tutorial, 1, tutorial.var_b8abd6e1783d0f45, 0, 0);
  }
}

function private function_78ed747911e430e7(interactable, tutorial) {
  level endon(#"game_ended");
  interactable endon(#"hash_23f15c705d374165");

  while(true) {
    interactable waittill(#"trigger", player);
    interactable sethintinoperable(1);
    function_f1ec08cd8f74da12(player, tutorial);
    break;
  }
}

function private function_312ad34cc38979e4(interactable, player) {
  level endon(#"game_ended");

  while(true) {
    interactable waittill(#"trigger", player);
    current_value = player getclientomnvar("training_course_leave_game_request");
    player setclientomnvar("training_course_leave_game_request", !current_value);
  }
}

function private function_bfd317f43b3fe8e3(interactable) {
  interactable notify(#"hash_23f15c705d374165");
}

function function_cc9a85feed9c8e34(player, tutorial) {
  foreach(other_tutorial in level.tutorial_dictionary) {
    if(!function_3c77ed00cac74efe(other_tutorial)) {
      function_a49fc858e731dcdb(other_tutorial, 0);
      function_8becb86703380fc7(other_tutorial, 0, 0);
    }
  }
}

function function_89df6b3aced6d8cd() {
  var_826a597648a0c05a = undefined;

  if(level.var_bb4f4ac000751f63 != -1) {
    var_826a597648a0c05a = level.var_80e907d847fdb68c[level.var_bb4f4ac000751f63];
  }

  foreach(other_tutorial in level.tutorial_dictionary) {
    if(!function_3c77ed00cac74efe(other_tutorial)) {
      function_a49fc858e731dcdb(other_tutorial, 1);
      function_8becb86703380fc7(other_tutorial, var_826a597648a0c05a === other_tutorial, 1);
    }
  }
}

function function_bfa865dfd7b9bfd6(tutorial, value) {
  tutorial.is_locked = value;
  function_a49fc858e731dcdb(tutorial, !value);
  function_8becb86703380fc7(tutorial, !value, !value);
}

function function_3f46a4fd28a17454(player, tutorial) {
  if(!isDefined(player.var_66c542c324b6cb43)) {
    player.var_66c542c324b6cb43 = 0;
  }

  if(!player.var_66c542c324b6cb43) {
    player setclientomnvar("ui_hide_hud", 1);
    player.var_66c542c324b6cb43 = 1;
  }
}

function function_649644d8af5d56f(player, tutorial) {
  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(player.var_66c542c324b6cb43)) {
    player.var_66c542c324b6cb43 = 0;
  }

  if(player.var_66c542c324b6cb43) {
    player setclientomnvar("ui_hide_hud", 0);
    player.var_66c542c324b6cb43 = 0;
  }
}

function starttutorial(player, var_ffcd3e04c8dd5add, var_67d56ce428f7a6f9, var_21904a198ae4f24e = 0, var_2b4b07109454f1e4 = 0, was_failed = 0, var_1511c5590534bc27 = undefined) {
  assert(isDefined(var_ffcd3e04c8dd5add), "<dev string:xbb>");
  level notify(#"hash_ab82ae52a4052a44");
  level endon(#"hash_ab82ae52a4052a44");
  level thread function_ee1d3936eb6e1e03(player, var_ffcd3e04c8dd5add);

  if(var_21904a198ae4f24e) {
    player allowmovement(0);
    function_3f46a4fd28a17454(player, var_ffcd3e04c8dd5add);
    namespace_ea83ef75335221dd::function_1575e6db0bcbad11(var_ffcd3e04c8dd5add.var_fab1026204a06d1a);
    wait var_ffcd3e04c8dd5add.var_fab1026204a06d1a;
    player setvelocity((0, 0, 0));
  }

  if(isDefined(level.current_tutorial)) {
    profilestart();
    function_bb59f9b0bdf2d248(level.current_tutorial, 0);
    [[level.current_tutorial.oncleanup]](function_abaed5b5b01f5e28(level.current_tutorial) ? function_729244fb63340d85() : player, level.current_tutorial);
    profilestop();

    if(getdvarint(@ "hash_5bb18d4eb7794e87") && function_abaed5b5b01f5e28(level.current_tutorial)) {
      var_afa8c753a75cb3c3 = !var_2b4b07109454f1e4;
      function_1df2d986a2f9e167(function_729244fb63340d85(), level.current_tutorial, var_afa8c753a75cb3c3);

      if(var_afa8c753a75cb3c3) {
        waitforplayerspawned(player);
      }
    }

    iprintln("<dev string:xe3>" + function_399e310dabe4c2cc(var_ffcd3e04c8dd5add));
  }

  iprintln("<dev string:xed>" + function_399e310dabe4c2cc(var_ffcd3e04c8dd5add));

  removeallcorpses();
  player setclientomnvar("training_course_current_station_unique_id", function_8b878dec24bedc0e(var_ffcd3e04c8dd5add));
  player setclientomnvar("training_course_current_station_type", function_87ff4a0d38e17094(var_ffcd3e04c8dd5add));
  player setclientomnvar("is_in_training_course_tutorial_station", 1);
  player setclientomnvar("current_tutorial_has_preview", isDefined(var_ffcd3e04c8dd5add.var_fe1e173811f47789));
  player setclientomnvar("training_course_station_supports_instructions", function_655349246b97b3a1(var_ffcd3e04c8dd5add));
  function_cc9a85feed9c8e34(player, var_ffcd3e04c8dd5add);
  player hud_message::function_c7ef9b0007b5092d();
  player hud_message::clearsplashqueue();

  if(getdvarint(@ "hash_5bb18d4eb7794e87") && var_2b4b07109454f1e4) {
    preview_bot = function_729244fb63340d85();
    function_d7da7bef32a55e59(player, preview_bot, var_ffcd3e04c8dd5add);
    player = preview_bot;
  }

  weapons = player getweaponslistprimaries();

  foreach(weapon in weapons) {
    if(weapon.basename != "none") {
      player setweaponammoclip(weapon, weaponclipsize(weapon));
    }
  }

  player.health = player.maxhealth;
  player freezecontrols(1);

  if(isDefined(var_1511c5590534bc27)) {
    [[var_1511c5590534bc27]](player, var_ffcd3e04c8dd5add);
  }

  if(isDefined(var_ffcd3e04c8dd5add.var_e7e7977f1d016e4c)) {
    wait var_ffcd3e04c8dd5add.var_e7e7977f1d016e4c;
  }

  profilestart();
  [[var_ffcd3e04c8dd5add.onsetup]](player, var_ffcd3e04c8dd5add);
  profilestop();

  if(var_21904a198ae4f24e) {
    wait var_ffcd3e04c8dd5add.var_11b386f1f1fd262a;
    player setOrigin(var_ffcd3e04c8dd5add.respawn_position);
    player setplayerangles(var_ffcd3e04c8dd5add.respawn_angles);

    if(!var_ffcd3e04c8dd5add.var_98cec33d0b4e8c5) {
      player setstance("stand", 1, 1);
    }
  }

  function_bb59f9b0bdf2d248(var_ffcd3e04c8dd5add, 1);
  function_2125c1ceca157ae2();

  if(var_21904a198ae4f24e) {
    namespace_ea83ef75335221dd::function_157210286b7849ce(var_ffcd3e04c8dd5add.var_ea16235d963e5ec9);
    wait var_ffcd3e04c8dd5add.var_ea16235d963e5ec9;
  }

  level.current_tutorial = var_ffcd3e04c8dd5add;

  if(var_67d56ce428f7a6f9 && function_655349246b97b3a1(var_ffcd3e04c8dd5add)) {
    var_c387f9f8e6ada71d = isbot(player) ? player.spectating_player : player;
    function_dfb331efe033ac6c(var_c387f9f8e6ada71d, var_ffcd3e04c8dd5add, 1);
    var_ffcd3e04c8dd5add waittill(#"triptychs_training_course_station_start");
    function_dfb331efe033ac6c(var_c387f9f8e6ada71d, var_ffcd3e04c8dd5add, 0);
  }

  function_649644d8af5d56f(player, var_ffcd3e04c8dd5add);
  player freezecontrols(0);

  if(!var_ffcd3e04c8dd5add.var_5a63045faffa8fee) {
    player allowmovement(1);
  }

  function_696273ac9d3bea25(var_ffcd3e04c8dd5add, 0, player);

  if(isDefined(var_ffcd3e04c8dd5add.startlogic)) {
    level thread[[var_ffcd3e04c8dd5add.startlogic]](player, var_ffcd3e04c8dd5add);
  }

  if(getdvarint(@ "hash_5bb18d4eb7794e87") && var_2b4b07109454f1e4) {
    level thread function_a2935575b5b51ed6(player, var_ffcd3e04c8dd5add);
    level thread function_b26daaaa9debed6e(player.spectating_player, var_ffcd3e04c8dd5add);
  }

  if(was_failed && !isbot(player) && function_32d334aad6bf0ad3(var_ffcd3e04c8dd5add)) {
    level thread function_aca5b13d0a9a8b5e(player, var_ffcd3e04c8dd5add);
  }

  if(isbot(player)) {
    level thread function_fb78e7c7ad8e2157(player);
  }

  var_ffcd3e04c8dd5add notify(#"tutorial_started");
  player playSound("uin_t10_training_course_tutorial_start");
}

function private function_ee1d3936eb6e1e03(player, tutorial) {
  self notify(#"hash_ea422e8f66b698ab");
  self endon(#"hash_ea422e8f66b698ab");
  level endon(#"hash_ab82ae52a4052a44");
  tutorial endon(#"tutorial_started");

  if(player::isreallyalive(player)) {
    player waittill(#"death");
  }

  while(!function_d1d2cf69e63f6596(tutorial)) {
    if(function_faa438d8de9a4dc9(player)) {
      break;
    }

    waitframe();
  }

  level thread exittutorial(player, tutorial, 1);
}

function onplayerrespawn(reviverespawn) {
  player = self;
  player thread function_9222038b45795d0b(player);
  var_b138c7c63944889f = !isbot(player) || function_abaed5b5b01f5e28(level.current_tutorial);

  if(var_b138c7c63944889f && function_cbcead310c3cf8bd(level.current_tutorial)) {
    wait level.current_tutorial.respawn_delay;

    if(level.current_tutorial.fail_state == 1) {
      level thread exittutorial(player, level.current_tutorial, 1, &function_bf9f86692b45ce4);
    } else {
      var_5b94125469baea75 = level.current_tutorial.fail_state == 0;
      level thread restarttutorial(isbot(player) ? player.spectating_player : player, level.current_tutorial, var_5b94125469baea75, level.current_tutorial.fail_state == 2, 1, !var_5b94125469baea75 ? &function_bf9f86692b45ce4 : undefined);
    }

    level.current_tutorial.fail_state = -1;
  }

  if(!isbot(player)) {
    level thread function_fb78e7c7ad8e2157(player);
  }
}

function private function_9222038b45795d0b(player) {
  player endon(#"death_or_disconnect");
  player waittill(#"giveloadout");
  waitframe();
  player thread function_2cb67c7fc6e3fed5(player);
}

function private function_bf9f86692b45ce4(player, tutorial) {
  assert(isDefined(tutorial), "<dev string:xf7>");
  player playerlogic::spawnplayer(undefined, 0);
  player freezecontrols(1);
  function_3f46a4fd28a17454(player, tutorial);
  player setOrigin(tutorial.respawn_position);
  player setplayerangles(tutorial.respawn_angles);
}

function restarttutorial(player, tutorial, var_2b4b07109454f1e4, var_67d56ce428f7a6f9, was_failed, var_1511c5590534bc27 = undefined) {
  self notify(#"hash_6d41bbda69f8323");
  self endon(#"hash_6d41bbda69f8323");

  iprintln("<dev string:x120>" + function_399e310dabe4c2cc(tutorial));

  if(outofbounds::isoob(player)) {
    outofbounds::clearoob(player);
  }

  function_696273ac9d3bea25(tutorial, 4, player);
  level thread starttutorial(player, tutorial, var_67d56ce428f7a6f9, tutorial.var_daae47f54aee1cc3, var_2b4b07109454f1e4, was_failed, var_1511c5590534bc27);
}

function failtutorial(player, tutorial) {
  self notify(#"hash_2ece4d618f3f4963");
  self endon(#"hash_2ece4d618f3f4963");

  iprintln("<dev string:x12c>" + function_399e310dabe4c2cc(tutorial));

  tutorial notify(#"hash_58ea76570d312445");
  function_696273ac9d3bea25(tutorial, 1, player);

  if(true) {
    function_3f46a4fd28a17454(player, tutorial);
  }

  if(isDefined(tutorial.onfail)) {
    level thread[[tutorial.onfail]](player, tutorial);
  }

  player playSound("uin_t10_training_course_tutorial_fail");
}

function exittutorial(player, tutorial, var_f25dbfde3734d7e6, var_1511c5590534bc27 = undefined) {
  level notify(#"hash_ab82ae52a4052a44");
  level endon(#"hash_ab82ae52a4052a44");
  player setclientomnvar("is_in_training_course_tutorial_station", 0);
  player setclientomnvar("current_tutorial_has_preview", 0);
  player setclientomnvar("training_course_station_supports_instructions", 0);
  function_696273ac9d3bea25(tutorial, 3, player);

  if(var_f25dbfde3734d7e6) {
    function_3f46a4fd28a17454(player);
    player freezecontrols(1);
    namespace_ea83ef75335221dd::function_1575e6db0bcbad11(tutorial.var_fab1026204a06d1a);
    wait tutorial.var_fab1026204a06d1a;
  }

  if(function_faa438d8de9a4dc9(player)) {
    function_dfb331efe033ac6c(player, tutorial, 0);
  }

  iprintln("<dev string:x135>" + function_399e310dabe4c2cc(tutorial));

  profilestart();
  [[tutorial.oncleanup]](function_abaed5b5b01f5e28(tutorial) ? function_729244fb63340d85() : player, tutorial);
  profilestop();

  if(getdvarint(@ "hash_5bb18d4eb7794e87") && function_abaed5b5b01f5e28(tutorial)) {
    function_1df2d986a2f9e167(function_729244fb63340d85(), tutorial, 1);
    waitforplayerspawned(player);
  }

  if(isDefined(tutorial.onexit)) {
    [[tutorial.onexit]](function_abaed5b5b01f5e28(tutorial) ? function_729244fb63340d85() : player, tutorial);
  }

  if(isDefined(var_1511c5590534bc27)) {
    [[var_1511c5590534bc27]](player, tutorial);
  }

  function_89df6b3aced6d8cd();
  function_bb59f9b0bdf2d248(tutorial, 0);
  function_6c0ff087784b7b0(tutorial, undefined);
  function_2d02218ae92b9b9a(1);

  if(var_f25dbfde3734d7e6) {
    player setOrigin(tutorial.respawn_position);
    player setplayerangles(tutorial.respawn_angles);
    player setstance("stand", 1, 1);
    namespace_ea83ef75335221dd::function_157210286b7849ce(tutorial.var_ea16235d963e5ec9);
    wait tutorial.var_ea16235d963e5ec9;
  }

  function_649644d8af5d56f(player);
  player freezecontrols(0);
  player allowmovement(1);

  if(level.current_tutorial === tutorial) {
    level.current_tutorial = undefined;
  }
}

function completetutorial(player, tutorial, var_cb54f480ed623755 = 1) {
  self notify(#"hash_acffc92aaecdd228");
  self endon(#"hash_acffc92aaecdd228");
  level endon(#"hash_ab82ae52a4052a44");

  iprintln("<dev string:x13e>" + function_399e310dabe4c2cc(tutorial));

  tutorial notify(#"tutorial_completed");
  function_696273ac9d3bea25(tutorial, 2, player);

  if(function_abaed5b5b01f5e28(tutorial)) {
    wait 1;
    level thread restarttutorial(function_729244fb63340d85().spectating_player, tutorial, 0, 1, 0, undefined);
    return;
  }

  tutorial.is_completed = 1;
  player setclientomnvar("training_course_tutorial_completed", function_8b878dec24bedc0e(tutorial));

  if(var_cb54f480ed623755) {
    player hud_message::function_78fedf6f526825f4("training_tutorial_completed", level.gametypebundle.var_e662dd7f27d462eb);
  }

  player playSound("uin_t10_training_course_tutorial_success");
  var_3ef8077d0bfd5d0f = 0;
  var_d4ac22c68ea6d8c9 = 0;

  foreach(other_tutorial in level.tutorial_dictionary) {
    if(function_faefa119842f585b(other_tutorial)) {
      var_3ef8077d0bfd5d0f++;
    }
  }

  if(var_3ef8077d0bfd5d0f == level.tutorial_dictionary.size) {
    var_d4ac22c68ea6d8c9 = 1;
  }

  if(level.var_bb4f4ac000751f63 == tutorial.order_number && !var_d4ac22c68ea6d8c9) {
    for(i = level.var_bb4f4ac000751f63 + 1; i < level.var_80e907d847fdb68c.size; i++) {
      if(!function_faefa119842f585b(level.var_80e907d847fdb68c[i])) {
        level.var_bb4f4ac000751f63 = level.var_80e907d847fdb68c[i].order_number;
        break;
      }
    }
  } else if(var_d4ac22c68ea6d8c9) {
    level.var_bb4f4ac000751f63 = -1;
  }

  level thread exittutorial(player, tutorial, 0);
}

function private function_d7da7bef32a55e59(player, bot, tutorial) {
  tutorial.var_a5fd41050e0ceb34 = 1;
  bot playershow();

  if(getdvarint(@ "hash_27519d16bffbc440", 0) == 1) {
    player freezecontrols(0);
    player allowmovement(1);
    player setclientomnvar("ui_hide_hud", 1);

    if(!player isnoclip()) {
      player noclip();
    }

    player notify(#"hash_64685795ee0a632b");
  } else {
    spectatetargetentnum = bot getentitynumber();
    player player::updatesessionstate("spectator");
    player.forcespectatorclient = spectatetargetentnum;
    player notify(#"hash_64685795ee0a632b");
  }

  bot.spectating_player = player;
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("disable_movement", 1);
  bot botsetflag("dont_path_to_enemy", 1);
  bot botsetflag("disable_random_goal", 1);
  bot botsetflag("no_enemy_search", 1);
  bot botsetflag("disable_automatic_sprint", 1);

  if(isDefined(tutorial.var_3dcac807aca26fce)) {
    profilestart();
    [[tutorial.var_3dcac807aca26fce]](bot, tutorial);
    profilestop();
  }

  level thread function_193ffe26151ddf4c(player, tutorial);
}

function private function_a2935575b5b51ed6(bot, tutorial) {
  if(isDefined(tutorial.var_fe1e173811f47789)) {
    level thread[[tutorial.var_fe1e173811f47789]](bot, tutorial);
  }
}

function private function_1df2d986a2f9e167(bot, tutorial, var_afa8c753a75cb3c3, var_f25cf6a3f4b11fd8) {
  bot notify(#"hash_27620d5c2e30b764");
  tutorial.var_a5fd41050e0ceb34 = 0;

  if(isDefined(tutorial.var_47f8fc3de4a91658)) {
    profilestart();
    [[tutorial.var_47f8fc3de4a91658]](bot, tutorial);
    profilestop();
  }

  spectating_player = bot.spectating_player;
  bot botsetstance("stand");

  while(function_ea0c6158d187ce84(bot) || bot getstance() != "stand") {
    waitframe();
  }

  function_f84dc38c3e66bb65(bot);
  bot setOrigin(var_f25cf6a3f4b11fd8);
  bot.spectating_player = undefined;
  bot playerhide();

  if(var_afa8c753a75cb3c3) {
    spectating_player playerlogic::removefromalivecount(0);
    level thread function_9222038b45795d0b(spectating_player);
    level thread function_bf9f86692b45ce4(spectating_player, tutorial);
    level thread function_fb78e7c7ad8e2157(spectating_player);
  }
}

function private function_193ffe26151ddf4c(player, tutorial) {
  self notify(#"hash_d39a577abad2e9ec");
  self endon(#"hash_d39a577abad2e9ec");
  level endon(#"hash_ab82ae52a4052a44");
  wait 45;
  failtutorial(player, tutorial);
}

function private function_696273ac9d3bea25(tutorial, new_state, player) {
  function_df581661be9ca5c5(player);

  if(function_1c1639bf73457e80(player)) {
    function_5e3e773127f754db(player);
  }

  if(function_33427acbfd53222(player)) {
    function_55099ffa73b4eff1(player);
  }

  tutorial.state = new_state;
}

function function_d1d2cf69e63f6596(tutorial) {
  return tutorial.state == 0;
}

function function_cbcead310c3cf8bd(tutorial) {
  return tutorial.state == 1;
}

function function_7bc1290560032d39(tutorial) {
  return tutorial.state == 3;
}

function function_abaed5b5b01f5e28(tutorial) {
  if(!getdvarint(@ "hash_5bb18d4eb7794e87")) {
    return false;
  }

  return istrue(tutorial.var_a5fd41050e0ceb34);
}

function function_3c77ed00cac74efe(tutorial) {
  return tutorial.is_locked;
}

function function_faefa119842f585b(tutorial) {
  return tutorial.is_completed;
}

function function_655349246b97b3a1(tutorial) {
  return tutorial.var_96e5beb113f41311;
}

function function_399e310dabe4c2cc(tutorial) {
  return tutorial.id_string;
}

function function_87ff4a0d38e17094(tutorial) {
  return tutorial.tutorial_type;
}

function function_8b878dec24bedc0e(tutorial) {
  return tutorial.var_81173965ad64569;
}

function spawnagent(origin, angles, health, add_outline = 0, body_model = % "c_t10_gbl_opforce_pantheon_body_3", head_model = % "head_sc_m_colvin", hat_model = % "c_t10_gbl_opforce_pantheon_ast_head_2") {
  agent = mp_agent::spawnnewagentaitype("enemy_mp_benchmark_base", origin, angles);
  agent.team = "axis";
  agent.health = health;
  agent.cannotmelee = 1;
  agent.disablebulletwhizbyreaction = 1;
  agent setcanusecover(0);
  agent.var_410b2aed39fa6f40 = 0;
  agent.disabledodge = 1;
  agent.aggressivemode = 0;
  agent.var_63f1ffef1eafa4e4 = 1;
  agent.allowlongdeath = 0;
  agent.var_e404556cbd0d36fd = &function_2d459ce49ce8b45e;
  agent.var_1bf926518b0cb33 = 1;
  agent.allowpain = 0;
  agent enabletraversals(0);
  agent utility::set_movement_speed(0);
  agent.scripted_mode = 1;
  agent.ignoreme = 1;
  agent agent_utils::function_5a10a41aa3be89a0(1);

  if(add_outline) {
    outline::outlineenableforall(agent, "outline_nodepth_red", "level_script");
  }

  if(isDefined(agent.headmodel)) {
    agent detach(agent.headmodel);
    agent.headmodel = undefined;
  }

  if(isDefined(agent.hatmodel)) {
    agent detach(agent.hatmodel);
    agent.hatmodel = undefined;
  }

  agent setModel(body_model);
  agent attach(head_model, "", 1);
  agent.headmodel = head_model;

  if(hat_model != "") {
    agent attach(hat_model, "", 1);
    agent.hatmodel = hat_model;
  }

  return agent;
}

function function_162ad9008bc2d7d4(player, v_position, var_3b36db39e36618bb, hint_string) {
  if(!isDefined(level.var_fc917fdf6c1ee07)) {
    var_fc917fdf6c1ee07 = spawn("script_model", v_position);
    var_fc917fdf6c1ee07 makeusable();
    var_fc917fdf6c1ee07 setuserange(var_3b36db39e36618bb);
    var_fc917fdf6c1ee07 setHintString(hint_string);
    var_fc917fdf6c1ee07 setCursorHint("HINT_NOICON");
    level.var_fc917fdf6c1ee07 = var_fc917fdf6c1ee07;
    level thread function_312ad34cc38979e4(var_fc917fdf6c1ee07, player);
  }
}

function private function_b9d8e5961402360f() {
  return ["dx_bc_aqsc_atac_aqs1_firing", "dx_bc_aqsc_atac_aqs2_firing", "dx_bc_aqsc_atac_aqs3_firing", "dx_bc_aqsc_atac_aqs5_firing", "dx_bc_aqsc_atac_aqs1_imshooting", "dx_bc_aqsc_atac_aqs2_imshooting", "dx_bc_aqsc_atac_aqs3_imshooting", "dx_bc_aqsc_atac_aqs5_imshooting", "dx_bc_aqsc_atac_aqs1_openingfire", "dx_bc_aqsc_atac_aqs2_openingfire", "dx_bc_aqsc_atac_aqs3_openingfire", "dx_bc_aqsc_atac_aqs4_openingfire", "dx_bc_aqsc_posn_aqs1_lookforward", "dx_bc_aqsc_posn_aqs2_rightinfrontofus", "dx_bc_aqsc_posn_aqs4_rightinfrontofus", "dx_bc_aqsc_posn_aqs1_upthere", "dx_bc_aqsc_posn_aqs2_upthere", "dx_bc_aqsc_posn_aqs3_upthere", "dx_bc_aqsc_posn_aqs4_upthere"];
}

function function_f7e26bf874373e37(entity, shader, alpha = 1, y_offset = 0) {
  pingmarker = newhudelem();
  pingmarker.alpha = alpha;
  pingmarker setshader(shader, 128, 128);
  pingmarker setwaypoint(1, 1, 0, 0);
  pingmarker linkwaypointtotargetwithoffset(entity, (0, 0, y_offset));
  entity.pingmarker = pingmarker;
  return pingmarker;
}

function function_b3d358f2f43b564c(agent, value) {
  agent.magicbulletshield = value;
}

function function_d42a29e61dd9e610(agent, player, damage_amount) {
  level endon(#"hash_ab82ae52a4052a44");
  agent endon(#"death");
  player endon(#"death");

  if(!agent tagexists("tag_flash")) {
    return;
  }

  function_bc2d17578622fd93(agent, player, 0);
  wait 0.2;
  player dodamage(damage_amount, player.origin, agent, undefined, "MOD_RIFLE_BULLET", agent.primaryweapon);
}

function function_bc2d17578622fd93(agent, player, var_c970e33ca7a31862) {
  start = agent gettagorigin("tag_flash");
  end = player getEye();
  var_47da99db0bfbb09c = agent gettagangles("tag_flash");
  playFX(utility::getfx("vfx_muzzle_flash"), start, anglesToForward(var_47da99db0bfbb09c), anglestoup(var_47da99db0bfbb09c));
  agent shoot(0, player, 1, 0, 1);

  if(var_c970e33ca7a31862) {
    magicbullet(agent.primaryweapon, start, player.origin + (0, 0, 15), agent);
  }
}

function private function_2d459ce49ce8b45e(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon, var_6e998899533df3cf) {
  if(!utility::isbulletdamage(smeansofdeath)) {
    return 0;
  }

  if(self.magicbulletshield) {
    return 0;
  }

  if(isDefined(eattacker) && !isalive(eattacker)) {
    return 0;
  }

  return idamage;
}

function private function_2e48a30dec1b5d77(player, agent, success, var_e4f35e32dab36d71, var_bf38bee2faed52a, success_damage, fail_damage, var_526b354c2ff59e1, var_54aa554c327b5cf) {
  level endon(#"hash_ab82ae52a4052a44");
  agent endon(#"death");
  wait success ? var_e4f35e32dab36d71 : var_bf38bee2faed52a;

  while(true) {
    trace = trace::ray_trace(agent getEye(), player getEye(), agent, undefined);

    if(trace["entity"] === player) {
      var_65c55325765f1984 = success ? success_damage : fail_damage;
      level thread function_d42a29e61dd9e610(agent, player, var_65c55325765f1984);

      if(isalive(player)) {
        wait randomfloatrange(var_526b354c2ff59e1, var_54aa554c327b5cf);
      }
    }

    waitframe();
  }
}

function function_5310120afb8b29a0(player, var_1eb21c6c806c259c, var_3c25ca2a247a6dee = undefined, amount_time = undefined, var_9525fa9f700d8874 = 1) {
  timer = 0;

  while(true) {
    if([[var_1eb21c6c806c259c]](player)) {
      if(!isDefined(var_3c25ca2a247a6dee) || [[var_3c25ca2a247a6dee]](player)) {
        timer += level.framedurationseconds;

        if(!isDefined(amount_time) || timer > amount_time) {
          break;
        }
      }
    } else {
      timer = 0;
    }

    waitframe();
  }

  if(var_9525fa9f700d8874) {
    player playSound("uin_t10_training_course_objective_success");
  }
}

function issprinting(player) {
  return player issprinting();
}

function function_ea0c6158d187ce84(player) {
  return player issprintsliding() || player isdiving();
}

function function_cd38eb9937fdb136(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglestoright(player getplayerangles()));
  return vectordot(velocity, direction_vector) >= 0.8;
}

function function_e7096335df6c927d(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglestoleft(player getplayerangles()));
  return vectordot(velocity, direction_vector) >= 0.8;
}

function function_a6e3df72999a3b25(player) {
  velocity = vectorNormalize(player getvelocity());
  direction_vector = vectorNormalize(anglesToForward(player getplayerangles()));
  return vectordot(velocity, direction_vector) <= -0.8;
}

function function_a2d8f930d2fa75a3(attacker, meansofdeath, weapon) {
  return function_ea0c6158d187ce84(attacker) && function_cd38eb9937fdb136(attacker);
}

function function_62aac7cf482ebf2e(attacker, meansofdeath, weapon) {
  return function_ea0c6158d187ce84(attacker) && function_e7096335df6c927d(attacker);
}

function function_c61be9781ccb0a1a(attacker, meansofdeath, weapon) {
  return function_ea0c6158d187ce84(attacker) && function_a6e3df72999a3b25(attacker);
}

function function_e25883e9414255b4(player) {
  return player getstance() == "crouch";
}

function function_d77cbbfc99789ed(attacker, meansofdeath, weapon) {
  return !attacker player::isplayerads() && utility::getdamagetype(meansofdeath) == "bullet";
}

function function_d492e313412afcee(attacker, meansofdeath, weapon) {
  return !function_d77cbbfc99789ed(attacker, meansofdeath, weapon);
}

function function_47a8618216dcc012(attacker, meansofdeath, weapon) {
  return attacker getstance() == "prone" && utility::getdamagetype(meansofdeath) == "bullet";
}

function function_128f3ba64ecfc3c8(attacker, meansofdeath, weapon) {
  return (attacker isdiving() || attacker issprintsliding()) && utility::getdamagetype(meansofdeath) == "bullet";
}

function function_ed052c528d719ee6(player) {
  level endon(#"hash_ab82ae52a4052a44");
  player.rcxd_vehicle waittill(#"death");
  wait 1;
  player notify(#"rcxd_death");
}

function function_9117e58608e7d98d(player) {
  level endon(#"hash_ab82ae52a4052a44");
  player endon(#"hash_d0ba02bf98694603");

  while(true) {
    player waittill(#"grenade_fire", grenade);
    wait 3.5;
    player equipment_mp::setequipmentslotammo("primary", 1);
  }
}

function function_9083a2f8cd56771e(attacker, meansofdeath, weapon) {
  return isDefined(weapon) && weapon.type == "grenade" && damage_effects::function_ae27c589e09c3181(meansofdeath);
}

function function_288b7a417884bf35(attacker, meansofdeath, weapon) {
  return false;
}

function function_ea91c864e6fa597b(attacker, meansofdeath, weapon) {
  return isDefined(weapon) && weapon.basename == "rcxd" && damage_effects::function_ae27c589e09c3181(meansofdeath);
}

function rcxd_begin(rcxd) {
  player = self;
  player.rcxd_vehicle = rcxd;
}

function rcxd_end(rcxd) {
  player = self;
  player.rcxd_vehicle = undefined;
}

function supportbox_used(player, grenade) {
  player.support_box = grenade;
}

function supportbox_deleted(player, grenade) {
  player.support_box = undefined;
}

function createboxtrigger(var_85df16c4c56e2ee9, origin, size, angles, var_cad029c2ab7a4f73 = undefined, var_42322f2afdbd8587 = undefined) {
  trigger = spawn("trigger_box", origin, 0, size * 0.5, size * 0.5);
  trigger.trigger_size = size;
  trigger.angles = angles;
  function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_cad029c2ab7a4f73, var_42322f2afdbd8587);
  return trigger;
}

function function_4c7f1d74ec378cc9(var_85df16c4c56e2ee9, origin, radius, var_cad029c2ab7a4f73 = undefined, var_42322f2afdbd8587 = undefined) {
  trigger = spawn("trigger_radius", origin, 0, radius, radius);
  trigger.radius = radius;
  function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_cad029c2ab7a4f73, var_42322f2afdbd8587);
  return trigger;
}

function function_2bc6e455359ea3f2(trigger, var_85df16c4c56e2ee9, var_79d0387098c2d96a, var_42322f2afdbd8587) {
  trigger.var_cad029c2ab7a4f73 = var_79d0387098c2d96a;
  trigger.var_42322f2afdbd8587 = var_42322f2afdbd8587;
  trigger.var_85df16c4c56e2ee9 = var_85df16c4c56e2ee9;
  trigger.debug_draw = 1;
  trigger.var_9fddedc4642cd31e = 0;
}

function function_a49fc858e731dcdb(tutorial, value) {
  trigger = tutorial.init_trigger;
  function_44278d13f2543f10(trigger, value);

  if(isDefined(trigger.chevrons)) {
    function_1ba47b7678db87c3(trigger.chevrons, value ? "contested" : "off");
  }

  if(isDefined(trigger.flag)) {
    if(value) {
      trigger.flag show();
      trigger.flag sethintinoperable(0);
      level thread function_78ed747911e430e7(trigger.flag, tutorial);
      return;
    }

    function_bfd317f43b3fe8e3(trigger.flag);
    trigger.flag sethintinoperable(1);
    trigger.flag hide();
  }
}

function function_44278d13f2543f10(trigger, value) {
  trigger.debug_draw = value;

  if(value) {
    trigger utility::trigger_on_proc();
    return;
  }

  trigger utility::trigger_off_proc();
}

function registertrigger(trigger) {
  if(!isDefined(level.registered_triggers)) {
    level.registered_triggers = [];
  }

  level.registered_triggers[level.registered_triggers.size] = trigger;
}

function deregistertrigger(var_b38cf8c992558287) {
  foreach(index, trigger in level.registered_triggers) {
    if(trigger == var_b38cf8c992558287) {
      trigger delete();
      trigger = undefined;
      level.registered_triggers[index] = undefined;

      if(isint(index)) {
        function_cdc669dbc8ea2101(level.registered_triggers);
      }

      break;
    }
  }
}

function function_5bda2610dad9e6e9(tutorial_name, origin, angles, size_min, size_max) {
  trigger = spawn("trigger_box", origin, 0, size_min, size_max);
  trigger.angles = angles;
  trigger.isdisabled = 1;

  if(!isDefined(level.var_c03063b5f4fc2dde[tutorial_name])) {
    level.var_c03063b5f4fc2dde[tutorial_name] = [];
  }

  var_2bcce8e2d46a51f0 = level.var_c03063b5f4fc2dde[tutorial_name].size;
  level.var_c03063b5f4fc2dde[tutorial_name][var_2bcce8e2d46a51f0] = trigger;
  level.outofboundstriggers[level.outofboundstriggers.size] = trigger;
}

function function_bb59f9b0bdf2d248(tutorial, value) {
  tutorial_name = function_399e310dabe4c2cc(tutorial);

  if(!isDefined(level.var_c03063b5f4fc2dde[tutorial_name])) {
    return;
  }

  foreach(trigger in level.var_c03063b5f4fc2dde[tutorial_name]) {
    trigger.isdisabled = !value;
  }

  if(isDefined(tutorial.oob_chevrons) && tutorial.oob_chevrons.size > 0) {
    function_1ba47b7678db87c3(tutorial.oob_chevrons, value ? "axis" : "off");
  }
}

function function_fb78e7c7ad8e2157(player) {
  self notify(#"hash_aad33b4d88be1d2c");
  self endon(#"hash_aad33b4d88be1d2c");
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"hash_64685795ee0a632b");

  if(isbot(player)) {
    player endon(#"hash_27620d5c2e30b764");
  }

  while(true) {
    waitframe();

    if(!player) {
      return;
    }

    if(!isDefined(level.registered_triggers)) {
      continue;
    }

    foreach(trigger in level.registered_triggers) {
      if(!isDefined(trigger) || trigger.trigger_off) {
        continue;
      }

      tutorial = trigger.var_85df16c4c56e2ee9;

      if(player istouching(trigger)) {
        if(!trigger.player_in_trigger) {
          if(isDefined(trigger.var_cad029c2ab7a4f73)) {
            if(trigger.var_9fddedc4642cd31e || function_d1d2cf69e63f6596(tutorial)) {
              level thread[[trigger.var_cad029c2ab7a4f73]](player, tutorial);
            }
          }
        }

        trigger.player_in_trigger = 1;
        continue;
      }

      if(trigger.player_in_trigger) {
        trigger.player_in_trigger = 0;

        if(isDefined(trigger.var_42322f2afdbd8587)) {
          if(trigger.var_9fddedc4642cd31e || function_d1d2cf69e63f6596(tutorial)) {
            level thread[[trigger.var_42322f2afdbd8587]](player, tutorial);
          }
        }
      }
    }
  }
}

function function_833acbbe64353915() {
  level endon(#"game_ended");

  while(true) {
    if(isDefined(level.registered_triggers)) {
      foreach(trigger in level.registered_triggers) {
        if(trigger.debug_draw) {
          if(getdvarint(@ "hash_c01ca8e4931f5a75", 0) == 1) {
            drawtrigger(trigger, (1, 0, 0), 0, 1, 0);
          }
        }
      }
    }

    waitframe();
  }
}

function function_893ed490f765fc47() {
  level endon(#"game_ended");

  while(true) {
    waitframe();

    if(getdvarint(@ "hash_f9119320cacb3f8c", 0) == 0) {
      continue;
    }

    if(!isDefined(level.var_c03063b5f4fc2dde)) {
      continue;
    }

    foreach(trigger_array in level.var_c03063b5f4fc2dde) {
      foreach(trigger in trigger_array) {
        if(!trigger.disabled) {
          drawtrigger(trigger, (1, 0, 0), 0, 1, 0);
        }
      }
    }
  }
}

function function_b2c44c2beeec92ac(var_fd216f46d4a33880) {
  if(!isDefined(level.var_6c97adc07a70b7fc)) {
    level.var_6c97adc07a70b7fc = [];
  }

  if(!isDefined(level.var_2e61ab2b37d9ba6f)) {
    level.var_2e61ab2b37d9ba6f = [];
  } else if(level.var_2e61ab2b37d9ba6f.size != 0) {
    return false;
  }

  foreach(target_array in var_fd216f46d4a33880) {
    var_95f80e24c6f710b0 = target_array[0];
    target_type = target_array[1];
    origin = target_array[2];
    angles = target_array[3];
    target = undefined;

    if(target_type == 1) {
      target = function_139b993fdeb62430(origin, angles);
    } else if(target_type == 2) {
      target = function_bc605a7bf950fe4(origin, angles, -40);
    }

    if(isDefined(target)) {
      function_374d87d39fc4b28f(target);

      foreach(group_name in var_95f80e24c6f710b0) {
        if(!isDefined(level.var_2e61ab2b37d9ba6f[group_name])) {
          level.var_2e61ab2b37d9ba6f[group_name] = [];
        }

        level.var_2e61ab2b37d9ba6f[group_name][level.var_2e61ab2b37d9ba6f[group_name].size] = target;
        level.var_6c97adc07a70b7fc[level.var_6c97adc07a70b7fc.size] = target;
      }
    }
  }

  return true;
}

function function_2125c1ceca157ae2() {
  foreach(target in level.var_6c97adc07a70b7fc) {
    function_ed7e4e390edfa669(target);
  }
}

function function_2d02218ae92b9b9a(var_90f374dcdee2f09e) {
  foreach(target in level.var_6c97adc07a70b7fc) {
    function_374d87d39fc4b28f(target);

    if(var_90f374dcdee2f09e) {
      function_dfda46466478db2a(target, undefined);
    }
  }
}

function function_1852fc4473135ca4(var_e63d313dfe4e5a40, var_9360681aa67fb3d9 = undefined) {
  targets = level.var_2e61ab2b37d9ba6f[var_e63d313dfe4e5a40];

  foreach(target in targets) {
    function_510b9e0a90270b53(target);
    target_enableoutline(target);
    target setCanDamage(1);
    function_dfda46466478db2a(target, var_9360681aa67fb3d9);
  }

  return targets;
}

function function_70bfc41268e6eb1d(var_e63d313dfe4e5a40) {
  targets = level.var_2e61ab2b37d9ba6f[var_e63d313dfe4e5a40];

  foreach(target in targets) {
    function_42c5592ce8a29c26(target);
    target_disableoutline(target);
    target setCanDamage(0);
    function_dfda46466478db2a(target, undefined);
  }

  return targets;
}

function function_dd238173cc767f87(var_e63d313dfe4e5a40, amount = undefined) {
  level endon(#"game_ended");
  level endon(#"hash_ab82ae52a4052a44");
  targets = level.var_2e61ab2b37d9ba6f[var_e63d313dfe4e5a40];
  var_d998843bd69bb6ff = [];

  for(i = 0; i < targets.size; i++) {
    if(!targets[i] getcandamage()) {
      var_d998843bd69bb6ff[i] = 1;
    }
  }

  if(var_d998843bd69bb6ff.size == targets.size) {
    self notify(#"targets_dead");
    return;
  }

  while(true) {
    targets_dead = 0;

    for(i = 0; i < targets.size; i++) {
      if(!var_d998843bd69bb6ff[i] && !targets[i] getcandamage()) {
        targets_dead++;
      }
    }

    if(targets_dead == targets.size - var_d998843bd69bb6ff.size || targets_dead >= amount) {
      self notify(#"targets_dead");
      break;
    }

    waitframe();
  }
}

function function_139b993fdeb62430(origin, angles, health = 300) {
  var_c9d386cb6d4f8f03 = 32;
  target = spawn("script_model", origin);
  target function_b398682b38f521f5(1);
  target.angles = angles;
  target setModel("t10_machinery_shooting_target");
  target.health = health;
  target.maxhealth = health;
  target.type = 1;
  target.var_7972880ea8fb5b4c = 1;
  target.attached_models = [];
  target.standing_state = -1;

  if("" != "") {
    arm = spawn("script_model", origin);
    arm notsolid();
    target function_b398682b38f521f5(1);
    arm.angles = angles;
    arm setModel("");
    arm linkTo(target);
    target.attached_models[target.attached_models.size] = arm;
  }

  forward = vectorNormalize(anglesToForward(angles + (0, 90, 0)));
  rail_x = origin[0] + var_c9d386cb6d4f8f03 * forward[0];
  rail_y = origin[1] + var_c9d386cb6d4f8f03 * forward[1];
  rail_z = origin[2] + 1;
  rail = spawn("script_model", (rail_x, rail_y, rail_z));
  rail notsolid();
  target function_b398682b38f521f5(1);
  rail.angles = angles;
  rail setModel("ee_military_shooting_range_rail");
  target.attached_models[target.attached_models.size] = rail;
  function_510b9e0a90270b53(target);
  return target;
}

function function_bc605a7bf950fe4(origin, angles, z_offset = 0, health = 300) {
  origin = (origin[0], origin[1], origin[2] + z_offset);
  target = spawn("script_model", origin);
  target.angles = angles;
  target setModel("ee_military_shooting_range_target_clay_circle");
  target.health = health;
  target.maxhealth = health;
  target.type = 2;
  target.var_7972880ea8fb5b4c = 1;
  return target;
}

function target_delete(target) {
  foreach(model in target.attached_models) {
    model delete();
  }

  target.attached_models = [];
  target delete();
}

function function_42c5592ce8a29c26(target, backwards = 1) {
  if(isDefined(target.pingmarker)) {
    target.pingmarker.alpha = 0;
  }

  if(target.type == 2) {
    return 0;
  }

  anim_time = 0;

  if(target.standing_state === 1) {
    anim_time = 0.2;
    pitch = backwards ? -90 : 90;
    target rotateTo(target.angles + (pitch, 0, 0), anim_time);
    playsoundatpos(target.origin + (0, 0, 10), "amb_emt_t10_training_course_target_down");
    target.var_92b6753a51da8f7 = pitch;
  }

  target disableaimassist();
  target.standing_state = 2;
  return anim_time;
}

function function_510b9e0a90270b53(target) {
  if(isDefined(target.pingmarker)) {
    target.pingmarker.alpha = 1;
  }

  if(target.type == 2) {
    return 0;
  }

  anim_time = 0;

  if(target.standing_state === 2) {
    anim_time = 0.3;
    target rotateTo(target.angles + (target.var_92b6753a51da8f7 * -1, 0, 0), anim_time);
    playsoundatpos(target.origin + (0, 0, 10), "amb_emt_t10_training_course_target_up");
  }

  target enableaimassist();
  target.standing_state = 1;
  return anim_time;
}

function target_enableoutline(target) {
  if(!isDefined(target.outline_id)) {
    target.outline_id = outline::outlineenableforall(target, "outline_nodepth_red", "level_script");
  }
}

function target_disableoutline(target) {
  if(isDefined(target.outline_id)) {
    outline::outlinedisable(target.outline_id, target);
    target.outline_id = undefined;
  }
}

function function_dfda46466478db2a(target, var_78a357bb27545fd4) {
  target.ondamagevalidation = var_78a357bb27545fd4;
}

function function_374d87d39fc4b28f(target) {
  target notify(#"hash_4f194e6fc0613101");
  function_510b9e0a90270b53(target);
  target_disableoutline(target);
  target setCanDamage(1);
  target.health = target.maxhealth;
  level thread function_71a7c54086f9cd2c(target);
}

function function_ed7e4e390edfa669(target, var_79a79be0f58aae7f = 1) {
  target notify(#"hash_e10ad0cc75ee9a0a");
  target setCanDamage(0);
  function_42c5592ce8a29c26(target, 0);
  target_disableoutline(target);
  target.var_79a79be0f58aae7f = var_79a79be0f58aae7f;
  target.var_6615e137ca2bc970 = 0;
  level thread function_1980abc5d9a71f67(target);
}

function function_71a7c54086f9cd2c(target) {
  level endon(#"game_ended");
  target endon(#"delete");
  target endon(#"hash_e10ad0cc75ee9a0a");

  while(true) {
    target waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath);
    var_cb531b3fd6432802 = function_7cef94a8490b6371(attacker.angles, target.angles);

    if(!target.var_7972880ea8fb5b4c && var_cb531b3fd6432802 && utility::getdamagetype(meansofdeath) == "bullet") {
      continue;
    }

    target.health -= damage;
    is_dead = target.health <= 0;
    showhitmarker(attacker, target, is_dead);

    if(is_dead) {
      target notify(#"death");
      target setCanDamage(0);
      function_42c5592ce8a29c26(target, !var_cb531b3fd6432802);
      wait 1.5;
      anim_time = function_510b9e0a90270b53(target);
      wait anim_time;
      target setCanDamage(1);
      target.health = target.maxhealth;
    }
  }
}

function function_1980abc5d9a71f67(target) {
  level endon(#"game_ended");
  target endon(#"delete");
  target endon(#"hash_4f194e6fc0613101");

  while(true) {
    target waittill(#"damage", damage, attacker, direction_vec, point, meansofdeath, modelname, tagname, partname, idflags, weapon, origin, angles, normal, var_7edd83e15d43a9b0);

    if(damage_effects::function_1e948faff668cf2(meansofdeath)) {
      continue;
    }

    if(isDefined(target.ondamagevalidation) && ![[target.ondamagevalidation]](attacker, meansofdeath, weapon)) {
      target playSound("uin_t10_training_course_target_fail");
      continue;
    }

    var_cb531b3fd6432802 = function_7cef94a8490b6371(attacker.angles, target.angles);

    if(!target.var_7972880ea8fb5b4c && var_cb531b3fd6432802 && utility::getdamagetype(meansofdeath) == "bullet") {
      continue;
    }

    target.var_6615e137ca2bc970++;
    is_dead = target.var_6615e137ca2bc970 >= target.var_79a79be0f58aae7f;
    showhitmarker(attacker, target, is_dead);

    if(is_dead) {
      target notify(#"death");
      target setCanDamage(0);
      function_42c5592ce8a29c26(target, !var_cb531b3fd6432802);
      target_disableoutline(target);
      target playSound("uin_t10_training_course_target_success");
      target.var_6615e137ca2bc970 = 0;
    }
  }
}

function function_7cef94a8490b6371(attacker_angles, target_angles) {
  attacker_forward = vectorNormalize(anglesToForward(attacker_angles));
  target_forward = vectorNormalize(anglesToForward(target_angles));
  var_9d592b3c8ebdee3b = vectordot(attacker_forward, target_forward);
  var_6b36a7cb674fe419 = var_9d592b3c8ebdee3b >= 0;
  return var_6b36a7cb674fe419;
}

function showhitmarker(attacker, victim, is_dead) {
  attacker damagefeedback::updatehitmarker("standard", is_dead, 0, 0, undefined, undefined, undefined, undefined, 1, undefined, 1);
  attacker utility::callsharedfunc(#"hud", #"hash_84d4f784de00c6af", is_dead ? 1 : 0, {
    #victimentity: victim
  });
}

function function_c2bdaa68bf39d803(chevron_type, var_fb035a7b0ad53750, var_20f63b64776fe00d, var_7e40d40f67122c1b = 1, var_73d12631951e4c7b = 0) {
  if(var_20f63b64776fe00d.size < 3) {
    assertmsg("<dev string:x14a>");
    return [];
  }

  var_4e9a83426abf49ec = function_bfd4538e73b78d19(var_20f63b64776fe00d, 1);
  chevrons = [];

  for(i = 0; i < var_20f63b64776fe00d.size; i++) {
    if(!var_7e40d40f67122c1b && i == var_20f63b64776fe00d.size - 1) {
      break;
    }

    middle_vector = (var_4e9a83426abf49ec[i] + var_4e9a83426abf49ec[(i + 1) % var_4e9a83426abf49ec.size]) * 0.5;
    var_200af70048253636 = (0, vectortoangles(middle_vector)[1], 0);
    var_9dfd5783fe0e619b = !var_7e40d40f67122c1b && i == 0 ? 0 : 1;
    chevron_line = function_81f25287b76e02b2(chevron_type, var_fb035a7b0ad53750, var_20f63b64776fe00d[i], var_20f63b64776fe00d[(i + 1) % var_20f63b64776fe00d.size], vectortoangles(var_4e9a83426abf49ec[i]), var_200af70048253636, var_73d12631951e4c7b, var_9dfd5783fe0e619b);
    chevrons = arraycombine(chevrons, chevron_line);
  }

  if(getdvarint(@ "hash_116be81c99e1c527", 0) == 1) {
    level thread function_5510c4ea1694380d(var_20f63b64776fe00d, var_4e9a83426abf49ec);
  }

  return chevrons;
}

function function_a017d1ec37595fa(chevron_type, circle_origin, radius, step_size, var_ef43d1064d479fdd = 0) {
  var_d8eed65f30793a64 = plotcircle(circle_origin, radius, step_size);
  chevrons = [];

  for(i = 0; i < var_d8eed65f30793a64.size; i++) {
    direction = undefined;

    if(var_ef43d1064d479fdd) {
      direction = circle_origin - var_d8eed65f30793a64[i];
    } else {
      direction = var_d8eed65f30793a64[i] - circle_origin;
    }

    angles = vectortoangles(direction);
    chevron = spawnscriptable(chevron_type, var_d8eed65f30793a64[i], angles);
    chevron setscriptablepartstate("chevron_0", "contested");
    chevrons[chevrons.size] = chevron;
  }

  return chevrons;
}

function function_81f25287b76e02b2(chevron_type, var_fb035a7b0ad53750, start_origin, end_origin, angles, var_9d537a9ea9d659bf = undefined, var_d6477706cd8ee495 = 0, var_9dfd5783fe0e619b = 0) {
  if(!isDefined(var_9d537a9ea9d659bf)) {
    var_9d537a9ea9d659bf = angles;
  }

  direction = vectorNormalize(end_origin - start_origin);
  point_distance = distance(end_origin, start_origin);
  var_599cbf71370a2947 = int(ceil(point_distance / var_fb035a7b0ad53750));
  var_c413de20b2897373 = point_distance / var_599cbf71370a2947;
  chevrons = [];

  for(i = var_9dfd5783fe0e619b ? 1 : 0; i < var_599cbf71370a2947 + 1; i++) {
    x = start_origin[0] + var_c413de20b2897373 * i * direction[0];
    y = start_origin[1] + var_c413de20b2897373 * i * direction[1];
    z = start_origin[2];
    origin = getgroundposition((x, y, z), 5);
    origin = (origin[0], origin[1], origin[2] + var_d6477706cd8ee495);
    chevron = spawnscriptable(chevron_type, origin, i == var_599cbf71370a2947 ? var_9d537a9ea9d659bf : angles);
    chevron setscriptablepartstate("chevron_0", "idle");
    chevrons[chevrons.size] = chevron;
  }

  return chevrons;
}

function function_871cc06a4aaadaf5(tutorial, var_fb035a7b0ad53750, var_d6eb117130db9dd4, angles = (0, 0, 0), var_7e40d40f67122c1b = 0) {
  if(var_d6eb117130db9dd4.size < 2) {
    assertmsg("<dev string:x184>");
    return;
  }

  chevrons = undefined;

  if(var_d6eb117130db9dd4.size == 2) {
    chevrons = function_81f25287b76e02b2("cer_gamemode_chevron", var_fb035a7b0ad53750, var_d6eb117130db9dd4[0], var_d6eb117130db9dd4[1], angles);
  } else {
    chevrons = function_c2bdaa68bf39d803("cer_gamemode_chevron", var_fb035a7b0ad53750, var_d6eb117130db9dd4, var_7e40d40f67122c1b);
  }

  function_1ba47b7678db87c3(chevrons, "off");

  if(!isDefined(tutorial.oob_chevrons)) {
    tutorial.oob_chevrons = [];
  }

  tutorial.oob_chevrons = arraycombine(tutorial.oob_chevrons, chevrons);
}

function function_5c032763e371ab3d(chevron_array) {
  foreach(chevron in chevron_array) {
    chevron freescriptable();
  }

  chevron_array = [];
  return chevron_array;
}

function function_1ba47b7678db87c3(chevron_array, state) {
  if(!isDefined(chevron_array)) {
    return;
  }

  if(chevron_array.size > 0 && chevron_array[0] getscriptablepartstate("chevron_0") == state) {
    return;
  }

  foreach(chevron in chevron_array) {
    chevron setscriptablepartstate("chevron_0", state);
  }
}

function private function_bfd4538e73b78d19(vertices, var_5dbb6ff207c17611) {
  normals = [];
  centroid = (0, 0, 0);

  foreach(vertex in vertices) {
    centroid += vertex;
  }

  centroid /= vertices.size;

  for(i = 0; i < vertices.size; i++) {
    edgevector = vertices[(i + 1) % vertices.size] - vertices[i];
    normal = (edgevector[1] * -1, edgevector[0], 0);
    toedge = vertices[i] - centroid;

    if(var_5dbb6ff207c17611 && vectordot(toedge, normal) > 0) {
      normal *= -1;
    }

    normal = vectornormalize2(normal);
    normals[normals.size] = normal;
  }

  return normals;
}

function private plotcircle(center_origin, radius, step_size) {
  pi = 3.14159;
  centerx = center_origin[0];
  centery = center_origin[1];
  var_d8eed65f30793a64 = [];
  theta = 0;

  while(theta <= 2 * pi) {
    radians = theta * 180 / pi;
    x = round(centerx + radius * cos(radians));
    y = round(centery + radius * sin(radians));
    z = center_origin[2];
    origin = getgroundposition((x, y, z), 5);
    var_d8eed65f30793a64[var_d8eed65f30793a64.size] = origin;
    theta += step_size;
  }

  return var_d8eed65f30793a64;
}

function private function_5510c4ea1694380d(var_20f63b64776fe00d, normals) {
  while(true) {
    for(i = 0; i < var_20f63b64776fe00d.size; i++) {
      sphere(var_20f63b64776fe00d[i], 5, (0, 1, 0), 0, 1);
      print3d(var_20f63b64776fe00d[i], string(i), (1, 0, 0), 1, 1, 1, 1);

      if(i < var_20f63b64776fe00d.size - 1) {
        line(var_20f63b64776fe00d[i], var_20f63b64776fe00d[i + 1], (1, 0, 0), 1, 0, 1);
      }
    }

    if(var_20f63b64776fe00d.size > 1) {
      line(var_20f63b64776fe00d[var_20f63b64776fe00d.size - 1], var_20f63b64776fe00d[0], (1, 0, 0), 1, 0, 1);
    }

    for(i = 0; i < normals.size; i++) {
      normal = normals[i];
      utility::draw_arrow(var_20f63b64776fe00d[i], var_20f63b64776fe00d[i] + normal * 50, (0, 1, 0));
    }

    waitframe();
  }
}

function private function_347c90461fb33c06(player) {
  level thread namespace_a4e869218d89862b::function_18eb5a324873d647(player, 0);
  level thread namespace_6826532b84b72321::function_eccd82ae06166efe(player, 1);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x1c4>", "<dev string:x1d0>", &maprestart, ["<dev string:x1e6>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x1e9>", "<dev string:x1d0>", &namespace_ea83ef75335221dd::function_6f4cc32a47b35564, ["<dev string:x1f7>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x1f9>", "<dev string:x1d0>", &namespace_ea83ef75335221dd::function_6d90b52e7f66709a, ["<dev string:x214>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x21b>", "<dev string:x1d0>", &namespace_ea83ef75335221dd::function_6cf247353c5bcf3, ["<dev string:x23b>"]);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x241>", "<dev string:x1d0>", &namespace_ea83ef75335221dd::function_a7dd34380de169ca);
  namespace_ea83ef75335221dd::function_58455b481846aefc("<dev string:x255>", "<dev string:x1d0>", &namespace_ea83ef75335221dd::function_6d778e3befe26811);
  namespace_ea83ef75335221dd::function_abeeb86ec4c08184(player);
}

function private initdevgui(tutorial_dictionary) {
  devgui::function_9082edeb5db93280("<dev string:x265>");

  foreach(tutorial in tutorial_dictionary) {
    tutorial_name = function_399e310dabe4c2cc(tutorial);
    devgui::function_cd4e263c1f3018ae("<dev string:x27e>" + tutorial_name, "<dev string:x28b>" + tutorial_name, &function_97c3481032bc4794);
  }

  devgui::function_502a7d5e4d9dfa5b("<dev string:x295>", "<dev string:x2ae>", &function_cb340780657742e0);
  devgui::function_77df7fe7dd273e10();
}

function private function_97c3481032bc4794(params) {
  if(!isDefined(level.player)) {
    return;
  }

  tutorial_name = string(params[0]);
  tutorial = level.tutorial_dictionary[tutorial_name];

  if(isDefined(tutorial)) {
    level.player setOrigin(tutorial.respawn_position);
    level.player setplayerangles(tutorial.respawn_angles);
  }
}

function private function_cb340780657742e0() {
  if(isDefined(level.current_tutorial) && isDefined(level.player)) {
    level thread completetutorial(level.player, level.current_tutorial);
  }
}

function private maprestart() {
  adddebugcommand("<dev string:x2c7>");
}

function private function_7464143c7de6c610(var_f79acce8d463b5d0) {
  level endon(#"game_ended");

  while(true) {
    foreach(index, target_info in var_f79acce8d463b5d0) {
      origin = target_info[2];
      print3d(origin, "<dev string:x2d4>" + index + 1, (0, 1, 0), 1, 1, 1, 1);
    }

    waitframe();
  }
}

function private function_be20958a92a77c5c(lines, var_cd7d60ade8b84f2c, var_e1491a27593d8f5a) {
  for(i = 0; i < lines.size; i++) {
    if(var_cd7d60ade8b84f2c) {
      debug::print3d(var_e1491a27593d8f5a, lines[i], (0, 1, 0), 5, undefined, undefined, 1, 0.6, 75);
      wait 5;
      continue;
    }

    debug::function_16b0d1fbf9c99e98(500, 200, lines[i], 5, (0, 0, 0), 2.5);
  }
}

function function_10cc2b82142318c3() {
  tutorials = [];

  foreach(tutorial in level.tutorial_dictionary) {
    if(isDefined(tutorial.var_fe1e173811f47789)) {
      tutorials[tutorials.size] = tutorial;
    }
  }

  return tutorials;
}

function function_bf3e729263fcc10(bot, agent, var_51148b3a280f33e6) {
  level endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death");
  agent endon(#"death");
  wait var_51148b3a280f33e6;
  fire_time = weaponfiretime(bot getcurrentweapon());

  while(true) {
    bot botpressbutton("attack");
    wait fire_time;
  }
}

function function_e746921138a76a2a(bot, agent) {
  level endon(#"hash_ab82ae52a4052a44");
  bot endon(#"death_or_disconnect");
  agent endon(#"death");

  while(true) {
    bot botlookatpoint(agent.origin + (0, 0, 50), 0.1, "script_forced");
    trace = trace::ray_trace(bot getEye(), agent getEye(), bot, undefined);

    if(trace["entity"] === agent) {
      bot notify(#"hash_9e0005d105558388");
    }

    wait 0.1;
  }
}

function function_729244fb63340d85() {
  return level.var_18989a0b903e5305;
}

function private function_c8702ddd4540ea28() {
  foreach(bot in level.var_5905435b6e06af6a) {
    if(isalive(bot)) {
      return bot;
    }
  }
}

function spawnbot(origin, angles, team = "allies") {
  fixedspawndata = spawnStruct();
  fixedspawndata.origin = origin;
  fixedspawndata.angles = angles;
  level thread[[level.bot_funcs["bots_spawn"]]](1, team, undefined, undefined, undefined, undefined, fixedspawndata);

  do {
    level waittill(#"player_spawned", newai);
  }
  while(!isbot(newai));

  newai setOrigin(origin);
  newai setplayerangles(angles);
  return newai;
}

function function_f84dc38c3e66bb65(bot) {
  bot sethidenameplate(1);
  bot botsetpathingstyle("scripted");
  bot botsetawareness(0);
  bot botsetstance("stand");
  bot botsetflag("force_sprint", 1);
  bot.personality_update_function = &utility::empty_init_func;
  bot.sessionstate = "playing";
  bot.skipspawncamera = 1;
  bot.ignoreall = 1;
  bot botsetflag("disable_movement", 1);
  bot botsetflag("disable_rotation", 1);
  bot botsetflag("dont_path_to_enemy", 1);
  bot botsetflag("disable_random_goal", 1);
  bot botsetflag("no_enemy_search", 1);
  bot botsetscriptmove(0, 0, 1);
  bot botlookatpoint(undefined);
}

function function_1acdd48d868bc909(bot) {
  return istrue(bot.var_8fb8f45c364f280b);
}

function function_71f1e02bbc6761a2(var_92e92ae4a06e5cd8) {
  marker = gameobjects::createobjidobject((0, 0, 0), "neutral", (0, 0, 0), undefined, "any", 1, "icon_medium");
  objidpoolmanager::update_objective_icon(marker.objidnum, var_92e92ae4a06e5cd8 ?? "icon_waypoint_sp_generic");
  objidpoolmanager::update_objective_setbackground(marker.objidnum, 0);
  objidpoolmanager::function_373aaf492aabde6f(marker.objidnum, 0, 0, 0, 1);
  objidpoolmanager::function_de3fb937d4f45f38(marker.objidnum, 150, 75);
  objidpoolmanager::objective_set_play_intro(marker.objidnum, 0);
  objidpoolmanager::objective_set_play_outro(marker.objidnum, 0);
  function_1e7bef24ea2f4123(marker);
  return marker;
}

function function_8becb86703380fc7(tutorial, var_bc057f2eb5601c58, var_3d8b9a40a0d8353b) {
  trigger = tutorial.init_trigger;

  if(isDefined(trigger.objective_marker)) {
    if(var_bc057f2eb5601c58) {
      objidpoolmanager::objective_playermask_showtoall(trigger.objective_marker.objidnum);
      objective_state(trigger.objective_marker.objidnum, var_3d8b9a40a0d8353b ? "current" : "invisible");
      return;
    }

    if(!var_3d8b9a40a0d8353b) {
      objidpoolmanager::objective_playermask_hidefromall(trigger.objective_marker.objidnum);
      return;
    }

    objidpoolmanager::objective_playermask_showtoall(trigger.objective_marker.objidnum);
    objective_state(trigger.objective_marker.objidnum, "active");
  }
}

function function_a6e8c085165e0898(player, var_76087e430ea48b62, objective_type) {
  if(isDefined(player)) {
    player setclientomnvar("training_course_current_objective_string_index", getlocstringindex(var_76087e430ea48b62));
    player setclientomnvar("training_course_current_objective_type", objective_type);
  }
}

function function_5e3e773127f754db(player) {
  if(isDefined(player)) {
    player setclientomnvar("training_course_current_objective_string_index", -1);
    player setclientomnvar("training_course_current_objective_type", -1);
  }
}

function function_1c1639bf73457e80(player) {
  return player getclientomnvar("training_course_current_objective_string_index") != -1;
}

function function_a2366cbc680198d4(player, objective_marker, origin) {
  if(!isDefined(origin)) {
    assertmsg("<dev string:x2de>");
    return;
  }

  objidpoolmanager::update_objective_position(objective_marker.objidnum, origin);
  objidpoolmanager::objective_playermask_showtoall(objective_marker.objidnum);
  objective_marker.origin = origin;
  level thread function_9099e762beedc948(player, objective_marker);
}

function function_1e7bef24ea2f4123(objective_marker) {
  objidpoolmanager::objective_playermask_hidefromall(objective_marker.objidnum);
  objective_marker notify(#"hidden");
}

function function_6cc6415c4c311662() {
  return level.var_f19b28380e4692c4;
}

function function_7107038b2232bbb2(player, objective_marker, waypoint_position, var_2194257a90af9f5c = undefined) {
  if(function_124de228f3c03556(player, waypoint_position)) {
    return;
  }

  function_a6e8c085165e0898(player, var_2194257a90af9f5c ?? &"t10_training_course/next_objective", 3);
  function_a2366cbc680198d4(player, objective_marker, waypoint_position);
  objective_marker waittill(#"hash_fc0d26dcd2b34574");
  function_1e7bef24ea2f4123(objective_marker);
  function_5e3e773127f754db(player);
  player playSound("uin_t10_training_course_objective_success");
}

function function_9099e762beedc948(player, objective_marker, var_e620d5604e2870d = 150) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  objective_marker endon(#"hidden");
  objective_marker notify(#"end");
  objective_marker endon(#"end");

  while(true) {
    if(!isDefined(player)) {
      return;
    }

    if(function_124de228f3c03556(player, objective_marker.origin, var_e620d5604e2870d)) {
      objective_marker notify(#"hash_fc0d26dcd2b34574");
    }

    waitframe();
  }
}

function function_124de228f3c03556(player, marker_position, var_e620d5604e2870d = 150) {
  return distance(player.origin, marker_position) <= var_e620d5604e2870d;
}

function monitormatchstart(player) {
  level endon(#"game_ended");
  utility::flag_wait("match_start");
}

function private waitforplayerspawned(player) {
  level endon(#"game_ended");

  do {
    level waittill(#"player_spawned", spawned_player);
  }
  while(player != spawned_player);
}

function private function_b26daaaa9debed6e(player, tutorial) {
  level endon(#"hash_ab82ae52a4052a44");
  player notifyonplayercommand("exit_tutorial_preview", "+gostand");
  player waittill(#"exit_tutorial_preview");
  level thread restarttutorial(player, tutorial, 0, 0, 0, undefined);
}

function luinotifylistener(player) {
  player endon(#"disconnect");

  while(true) {
    player waittill(#"luinotifyserver", msg, arg);
    tutorial = level.current_tutorial;

    if(!isDefined(tutorial)) {
      continue;
    }

    if(msg == "exit_current_training_course_station" && (function_d1d2cf69e63f6596(tutorial) || function_cbcead310c3cf8bd(tutorial) || function_faa438d8de9a4dc9(player))) {
      if(function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 1;
      } else {
        level thread exittutorial(player, tutorial, 1);
      }

      continue;
    }

    if(msg == "triptychs_training_course_station_start") {
      tutorial notify(#"triptychs_training_course_station_start");
      continue;
    }

    if(msg == "tutorial_station_instructions_training_course" && (function_d1d2cf69e63f6596(tutorial) || function_cbcead310c3cf8bd(tutorial))) {
      if(function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 2;
      } else {
        level thread restarttutorial(player, tutorial, 0, 1, 0, undefined);
      }

      continue;
    }

    if(getdvarint(@ "hash_5bb18d4eb7794e87") && msg == "training_course_preview_station") {
      if(function_faa438d8de9a4dc9(player)) {
        function_dfb331efe033ac6c(player, tutorial, 0);
      }

      if(function_cbcead310c3cf8bd(tutorial)) {
        tutorial.fail_state = 0;
        continue;
      }

      level thread starttutorial(player, tutorial, 0, 1, 1, 0, undefined);
    }
  }
}

function function_dfb331efe033ac6c(player, tutorial, should_show) {
  if(!isDefined(player)) {
    return;
  }

  packed_index = function_8b878dec24bedc0e(tutorial) << 8 | tutorial.order_number;
  player setclientomnvar("show_training_course_triptychs", should_show ? packed_index : -1);

  if(should_show) {
    player playSound("uin_t10_training_course_triptych_screen");
  }
}

function function_faa438d8de9a4dc9(player) {
  if(isDefined(player)) {
    return (player getclientomnvar("show_training_course_triptychs") != -1);
  }

  return false;
}

function function_3a0aec7f1e9988a3(player, tutorial) {
  player hud_message::function_c7ef9b0007b5092d();
  player hud_message::clearsplashqueue();

  if(level.var_bb4f4ac000751f63 == tutorial.order_number) {
    function_8becb86703380fc7(tutorial, 0, 1);
  }

  player setclientomnvar("training_course_in_station_range", function_8b878dec24bedc0e(tutorial) << 8 | tutorial.order_number);
}

function private function_5c1689103ca32d82(player, tutorial) {
  if(player getclientomnvar("training_course_in_station_range") != -1) {
    player setclientomnvar("training_course_in_station_range", -1);

    if(level.var_bb4f4ac000751f63 == tutorial.order_number) {
      function_8becb86703380fc7(tutorial, 1, 1);
    }
  }
}

function private function_aca5b13d0a9a8b5e(player, tutorial) {
  self notify(#"hash_273cfd2894a59042");
  self endon(#"hash_273cfd2894a59042");
  level endon(#"game_ended");

  if(!function_32d334aad6bf0ad3(tutorial)) {
    return;
  }

  player setclientomnvar("training_course_fail_hint_string_index", function_d654ebca885f4644(tutorial));
  function_6c0ff087784b7b0(tutorial, undefined);
  wait 5;
  function_df581661be9ca5c5(player);
}

function private function_df581661be9ca5c5(player) {
  if(player getclientomnvar("training_course_fail_hint_string_index") != -1) {
    player setclientomnvar("training_course_fail_hint_string_index", -1);
  }
}

function private function_6c0ff087784b7b0(tutorial, string_reference) {
  if(isDefined(string_reference)) {
    tutorial.var_a9ecb0261b0cf3cf = getlocstringindex(string_reference);
    return;
  }

  tutorial.var_a9ecb0261b0cf3cf = undefined;
}

function private function_d654ebca885f4644(tutorial) {
  return tutorial.var_a9ecb0261b0cf3cf;
}

function private function_32d334aad6bf0ad3(tutorial) {
  return isDefined(function_d654ebca885f4644(tutorial));
}

function function_ac53a17fd5b74658(player, var_76087e430ea48b62) {
  if(isDefined(player)) {
    player setclientomnvar("training_course_current_hint_string_index", getlocstringindex(var_76087e430ea48b62));
  }
}

function function_55099ffa73b4eff1(player) {
  if(isDefined(player)) {
    player setclientomnvar("training_course_current_hint_string_index", -1);
  }
}

function function_33427acbfd53222(player) {
  return player getclientomnvar("training_course_current_hint_string_index") != -1;
}

function private function_3f5c1e59764b640d(var_2c240cccdbc45e6f) {
  return {
    #var_49411d93b2ea3681: [], #var_b6b6603ac7a33cd1: var_2c240cccdbc45e6f
  };
}

function private function_402d34de715b6a70(var_37fbd8ffcf5239db) {
  if(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size == 0) {
    var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1 = var_37fbd8ffcf5239db.var_49411d93b2ea3681;
    var_37fbd8ffcf5239db.var_49411d93b2ea3681 = [];
  }

  var_e0582ca146e9dcc1 = randomintrange(0, var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size);
  random_element = var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_e0582ca146e9dcc1];

  if(isDefined(var_37fbd8ffcf5239db.var_9987219c72fa8017)) {
    var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size] = var_37fbd8ffcf5239db.var_9987219c72fa8017;
    var_37fbd8ffcf5239db.var_9987219c72fa8017 = undefined;
  }

  if(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1.size - 1 == 0 && var_37fbd8ffcf5239db.var_49411d93b2ea3681.size > 0) {
    var_37fbd8ffcf5239db.var_9987219c72fa8017 = random_element;
  } else {
    var_37fbd8ffcf5239db.var_49411d93b2ea3681[var_37fbd8ffcf5239db.var_49411d93b2ea3681.size] = random_element;
  }

  var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1[var_e0582ca146e9dcc1] = undefined;

  if(isint(var_e0582ca146e9dcc1)) {
    function_cdc669dbc8ea2101(var_37fbd8ffcf5239db.var_b6b6603ac7a33cd1);
  }

  return random_element;
}

function function_98702f770499bea1(player, var_4161185f7913769c, var_3e798f5e5d58dd8d) {
  if(isDefined(player)) {
    function_baee265bb13dd11e(player, var_4161185f7913769c, var_3e798f5e5d58dd8d);
    player setclientomnvar("training_course_show_target_counter", 1);
  }
}

function function_c58312077098c9c8(player, delay = 0) {
  if(delay > 0) {
    wait delay;
  }

  if(isDefined(player)) {
    player setclientomnvar("training_course_show_target_counter", 0);
  }
}

function function_baee265bb13dd11e(player, var_4161185f7913769c, var_3e798f5e5d58dd8d) {
  packed_index = var_4161185f7913769c << 8 | var_3e798f5e5d58dd8d;
  player setclientomnvar("training_course_current_targets_hit", packed_index);
}

function function_ce08700870078f55(player) {
  return player getclientomnvar("training_course_show_target_counter");
}

function function_21095a8908de4687() {
  self.station_number = self.current_tutorial.order_number + 1;
  self.start_time = gettime();
  self.failed_attempts = 0;
}

function function_ae1b81443a485a25(was_completed = 0, var_eabad01659bc4f2e = 0) {
  if(!isDefined(self.station_number) || self.station_number == -1) {
    return;
  }

  var_782d4c83be36216c = "dlog_event_mp_player_training_course_station_data";
  ending_reason = was_completed ? "completed" : "quit";
  self dlog_recordplayerevent(var_782d4c83be36216c, ["station_number", self.station_number, "time_spent", gettime() - self.start_time, "failed_attempts", self.failed_attempts, "ending_reason", ending_reason, "disconnected", var_eabad01659bc4f2e]);
  function_4ea1ebb34b0e0d13();
}

function private function_4ea1ebb34b0e0d13() {
  self.station_number = -1;
  self.time_spent = 0;
  self.failed_attempts = 0;
}