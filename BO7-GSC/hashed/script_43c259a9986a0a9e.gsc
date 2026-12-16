/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43c259a9986a0a9e.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\interaction.gsc;
#using scripts\mp\currency.gsc;
#using script_54d7585f0a1791e6;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;

#namespace namespace_9154afce9aa785d8;

function private function_557ae5b6c6f6d6e5() {
  level.var_44e9a10b5c6746fc = istrue(utility::callsharedfunc(#"game", #"getmatchrulesdata", "commonOption", "vehicleEngineHealEnabled"));
}

function private function_85571d0c8e940a73(interact, player) {
  if(isDefined(player) && player.interactions_disabled) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(interact.b_in_use) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  veh = interact getlinkedparent();

  if(isDefined(level.var_8672fa96c3fb69e0)) {
    cost = 0;
  } else {
    cost = function_7ad65cdd5ea7fd48(veh);
  }

  hintstring_obj = {
    #var_d3e5c3e8160e26e1: cost, #var_776a268784e089af: &"shared_hintstrings/cost_salvage", #icon: "ui_icon_crafting_wrench", #buttoncallout: &"zm_sat_firefly/pluto_r_btn_callout", #description: &"zm_sat_firefly/pluto_r_desc", #title: &"zm_sat_firefly/pluto_r_title", #type: "HINT_BUTTON"};

  if(!player currency::function_a1686337d9f29f1f(#"salvage", cost)) {
    hintstring_obj.aux_text = &"shared_hintstrings/not_enough_salvage";
    hintstring_obj.var_776a268784e089af = &"shared_hintstrings/cost_salvage_not_enough";
    hintstring_obj.interactable = 0;
  }

  if(veh utility::ent_flag("repair_recalibrating")) {
    hintstring_obj.aux_text = &"zm_sat_firefly/pluto_r_cooldown";
    hintstring_obj.var_776a268784e089af = &"shared_hintstrings/icon_text_cooldown_seconds";
    hintstring_obj.var_d3e5c3e8160e26e1 = veh.var_438dff673ff312b4;
    hintstring_obj.interactable = 0;
  }

  return hintstring_obj;
}

function private function_340a88abd3667afa(player) {
  level endon(#"game_ended");

  foreach(other_player in level.players) {
    if(other_player == player) {
      continue;
    }

    self disableplayeruse(other_player);
  }

  if(self.b_in_use) {
    return;
  }

  if(isDefined(player) && player.interactions_disabled) {
    return;
  }

  vehicle = self getlinkedparent();

  if(vehicle utility::ent_flag("repair_recalibrating")) {
    return;
  }

  if(isDefined(level.var_8672fa96c3fb69e0)) {
    cost = 0;
  } else {
    cost = function_7ad65cdd5ea7fd48(vehicle);
  }

  if(!player currency::function_a1686337d9f29f1f(#"salvage", cost)) {
    return;
  }

  self.b_in_use = 1;
  level utility::flag_set("salvage_repair_pluto");

  if(!isDefined(vehicle.var_16f0491f9a5695ff)) {
    vehicle.var_24544fc71ca1e2d5 = gettime();
  } else if(vehicle.var_e2c27eded7998a2c + 5000 < gettime()) {
    vehicle.var_24544fc71ca1e2d5 = gettime();
  }

  player function_828b6aa15ecfe6f4();

  if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_854918a7b5761a6a")) {
    data = vehicle::get_data(%"hash_62a07b56f29782f5");
    var_42c61da45a10aaa1 = getdvarint(@ "hash_cb72f007a326743a");

    if(!var_42c61da45a10aaa1) {
      var_42c61da45a10aaa1 = data.wondervehicle.var_db027470182f1e1f;
    }

    if(player zombie_perks::has_perk("specialty_speedcola")) {
      var_42c61da45a10aaa1 = getdvarint(@ "hash_29812b097ceae62");

      if(!var_42c61da45a10aaa1) {
        var_42c61da45a10aaa1 = 4;
      }
    }

    result = level utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_854918a7b5761a6a", player, &"zm_sat_firefly/pluto_r_caption", undefined, self, var_42c61da45a10aaa1);
  } else {
    assertmsg("<dev string:x24>");
  }

  level utility::flag_clear("salvage_repair_pluto");
  vehicle.var_e2c27eded7998a2c = gettime();

  if(player) {
    player val::reset_all("repairing_pluto");
  }

  if(result) {
    if(player) {
      player currency::attempt_purchase(#"salvage", cost, 0);
    }

    vehicle thread utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_df3c234ed94054f7", #"hash_b36e6bbfc02771b7");
    level function_270cc051f221c8c2(vehicle);
    vehicle.var_7c4f9d84d82ba65a = vehicle.origin;
    vehicle.var_861deff9d09b7d98 = 1;
  }

  wait 0.25;
  self.b_in_use = 0;
  self enableplayeruseforallplayers();
}

function private function_7ad65cdd5ea7fd48(vehicle) {
  data = vehicle::get_data(%"hash_62a07b56f29782f5");

  switch (vehicle.var_7493baa2cd62443) {
    case 2:
      cost = data.wondervehicle.var_ef1da589fb4012eb;
      break;
    case 3:
      cost = data.wondervehicle.var_ef1da489fb4010b8;
      break;
    case 4:
      cost = data.wondervehicle.var_ef1dab89fb40201d;
      break;
    default:
      cost = data.wondervehicle.var_ef1da689fb40151e;
      break;
  }

  return cost;
}

function function_270cc051f221c8c2(vehicle, b_play_fx = 1) {
  vehicle endon(#"death");
  level endon(#"game_ended");
  vehicle utility::ent_flag_wait("pluto_repair_init");
  vehicle vehicle_damage::set_health(vehicle.maxhealth);

  if(b_play_fx) {
    vehicle utility::function_7c10ea82c1e305b8("upgrades", "healthrestore");
  }

  if(vehicle.var_7493baa2cd62443 >= 1) {
    function_43afee96b40257ac(vehicle, 1, 1);
  }

  vehicle.var_2ae8458d5ac54bbd setusableenabled(0);
  setDvar(@ "hash_3f6fde2648ee4a4e", 0);
  vehicle.var_f9f14016a8fd3e1d = gettime();
}

function private function_828b6aa15ecfe6f4() {
  val::set("repairing_pluto", "killstreaks", 0);
}

function private function_c9702dbf624da16() {
  vehicle = self;
  vehicle endon(#"death");
  vehicle.var_8789c2b2203e37fb = getdvarint(@ "hash_6a2220e497e2e651", 175);
  vehicle.var_2ae8458d5ac54bbd = interaction::register_interact(vehicle.origin, vehicle.var_8789c2b2203e37fb, &function_340a88abd3667afa, &function_85571d0c8e940a73);
  vehicle.var_2ae8458d5ac54bbd linkTo(self);
  vehicle utility::ent_flag_set("pluto_repair_init");

  while(true) {
    waitframe();

    if(!vehicle function_d5ded137742206c3()) {
      self.var_40eed1312db06ecd = 0;

      if(vehicle.var_2ae8458d5ac54bbd function_45c212dce7227aa7()) {
        vehicle.var_2ae8458d5ac54bbd setusableenabled(0);
        vehicle.var_a127b52bcd39f5cf = 0;
      }

      continue;
    }

    if(!vehicle.var_2ae8458d5ac54bbd function_45c212dce7227aa7()) {
      vehicle.var_2ae8458d5ac54bbd setusableenabled(1);
      vehicle.var_2ae8458d5ac54bbd sethintonobstruction("show");
      vehicle.var_2ae8458d5ac54bbd enableplayeruseforallplayers();
      vehicle thread function_20c8cb5a4005ed64();
      continue;
    }

    if(getdvarint(@ "hash_3f6fde2648ee4a4e") == 1) {
      level function_270cc051f221c8c2(vehicle);
    }
  }
}

function private function_20c8cb5a4005ed64() {
  if(level utility::flag("disable_pluto_repair_delay")) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death");

  if(!self.var_2222717d5be53acb) {
    self.var_2222717d5be53acb = 0;
  }

  prev_time = self.var_2222717d5be53acb;
  curr_time = gettime();

  if(!self.var_6eda166c2a14951a) {
    self.var_6eda166c2a14951a = 0;
  }

  reset_time = getdvarint(@ "hash_35ce93feb5b3e8d2");

  if(!reset_time) {
    reset_time = 60;
  }

  if(level utility::flag("disable_pluto_repair_delay")) {
    var_2d70541dcb1fd1ca = 0;
  } else {
    var_2d70541dcb1fd1ca = getdvarint(@ "hash_297bc858a9f54d76");

    if(!var_2d70541dcb1fd1ca) {
      var_2d70541dcb1fd1ca = 3;
    }
  }

  if(curr_time - prev_time < utility::function_4b74c15943231980(reset_time)) {
    self.var_6eda166c2a14951a++;
    var_2535fd9eb6f81d9b = self.var_6eda166c2a14951a * var_2d70541dcb1fd1ca;
    var_2535fd9eb6f81d9b = min(var_2535fd9eb6f81d9b, 30);
  } else {
    self.var_6eda166c2a14951a = 1;
    var_2535fd9eb6f81d9b = var_2d70541dcb1fd1ca;
  }

  self.var_2222717d5be53acb = curr_time;
  utility::ent_flag_set("repair_recalibrating");
  self setscriptablepartstate("recalibration_vfx", "on");
  function_8c8992d5068c36b5(var_2535fd9eb6f81d9b);
  self setscriptablepartstate("recalibration_vfx", "off");
  utility::ent_flag_clear("repair_recalibrating");
}

function private function_8c8992d5068c36b5(var_2535fd9eb6f81d9b) {
  level endon(#"game_ended");
  self endon(#"death");

  for(time_left = var_2535fd9eb6f81d9b; true; time_left--) {
    if(time_left <= 0) {
      return;
    }

    self.var_438dff673ff312b4 = time_left;
    wait 1;
  }
}