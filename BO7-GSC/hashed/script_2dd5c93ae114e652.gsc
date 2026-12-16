/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2dd5c93ae114e652.gsc
**********************************************/

#using script_43c259a9986a0a9e;
#using script_4880fce3c83f33ef;
#using script_54d7585f0a1791e6;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_9154afce9aa785d8;

function private function_1b5dcffbcf193d44() {
  vehicle = self;
  vehicle endon(#"death");

  while(true) {
    if(vehicle.var_e1230b4b12571ca0 != -1) {
      vehicle function_110d8c23aa7f6c38(self.var_e1230b4b12571ca0);
      vehicle.var_e1230b4b12571ca0 = -1;
    } else if(vehicle.var_e36cfae7a208562c > vehicle.var_7493baa2cd62443 && vehicle.var_e36cfae7a208562c != -1) {
      vehicle.var_e1230b4b12571ca0 = vehicle.var_e36cfae7a208562c;
      vehicle.var_e36cfae7a208562c = -1;
    } else if(getdvarint(@ "hash_50d8a282925f2efc", 1) == 1 && vehicle.var_e36cfae7a208562c != -1) {
      vehicle.var_e1230b4b12571ca0 = vehicle.var_e36cfae7a208562c;
      vehicle.var_e36cfae7a208562c = -1;
    }

    waitframe();
  }
}

function function_ff56134103ad2ee7() {
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    if(self.owner) {
      self.owner setclientomnvar("ui_killstreak_boost_recharge_percentage", self function_8219169c22f3c66d());
      self.owner setclientomnvar("ui_killstreak_boost_active", self isboosting());
    }

    waitframe();
  }
}

function private function_9e2ea618e6bac38c() {
  self setscriptablepartstate("boost_fx", "idle");

  if(isDefined(self.var_ca6180304500d7cb)) {
    return;
  }

  self.var_ca6180304500d7cb = spawnscriptable(%"veh_sat_firefly_pluto_pap_part_invisible", self gettagorigin("tag_ai_linkto_rear_center"), self gettagangles("tag_ai_linkto_rear_center"));
  self.var_ca6180304500d7cb utility::scriptable_setparententity(self, (-134, 0, 26), (0, 180, 0));
  thread function_ff56134103ad2ee7();
  setomnvar("ui_pluto_show_speed_boost", 1);
}

function private function_844dae88741f99de() {
  self.tedd = utility::spawn_model(%"c_sat_zmb_silver_head_fxanim", self.origin);
  self.tedd setmoverantilagged(1);
  self.tedd linkTo(self, "tag_tedd_head", (0, 0, 0), (0, 0, 0));
  self.tedd playSound("evt_quest_pap_head_place");

  if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_a28bedf5e4f6b327")) {
    utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_a28bedf5e4f6b327");
  }
}

function private function_3db75fcba875bf7e() {
  if(self.isplayinganim) {
    self setscriptablepartstate("abom_fxanim", "alsoidle");
    self.isplayinganim = 0;
  } else {
    self setscriptablepartstate("abom_fxanim", "idle");
    self.isplayinganim = 1;
  }

  setomnvar("ui_pluto_show_beam_attack", 1);
}

function private function_14d5c338e6a7af8d(var_72e12be3c5b8b8ab) {
  self function_c8661270973a8e60(var_72e12be3c5b8b8ab);
  namespace_258c393149f2e837::function_6f973aa5086dcf35();
}

function private function_110d8c23aa7f6c38(var_a25e386bdb2778a) {
  if(var_a25e386bdb2778a <= self.var_7493baa2cd62443) {
    if(getdvarint(@ "hash_50d8a282925f2efc", 1) == 0) {
      return;
    } else if(self.var_7493baa2cd62443 == 4) {
      self.occupantsreserving["gunner"] = undefined;
    }
  }

  if(var_a25e386bdb2778a != 83) {
    if(self.var_7493baa2cd62443 == 0) {
      function_43afee96b40257ac(self, 1);
      function_844dae88741f99de();
    }

    if(var_a25e386bdb2778a >= 2) {
      function_9e2ea618e6bac38c();
    }

    if(var_a25e386bdb2778a >= 3) {
      function_3db75fcba875bf7e();
    }

    if(var_a25e386bdb2778a >= 4) {
      level.var_e445b76f87f11639 = 0;
    }
  } else {
    function_9e2ea618e6bac38c();
  }

  self setscriptablepartstate("turret_fx", "turret_fx_off");
  self.occupantsreserving["gunner"] = self;
  self.var_7493baa2cd62443 = var_a25e386bdb2778a;
  setomnvar("ui_pluto_upgrade_stage", clampint(var_a25e386bdb2778a, 0, 5));
  level utility::flag_set("upgraded_pluto_to_stage_" + var_a25e386bdb2778a);
  function_270cc051f221c8c2(self, 0);
  setDvar(@ "hash_e2b3bb9dd12dab83", self.var_7493baa2cd62443);
  println("<dev string:x24>" + var_a25e386bdb2778a);
  params = {
    #var_a25e386bdb2778a: var_a25e386bdb2778a, #event: #"hash_8202d0016fc358bc"};
  level callback::callback(#"hash_6c71d319dc089c27", params);

  switch (self.var_7493baa2cd62443) {
    case 0:
      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_655975bf60d149e1")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_655975bf60d149e1");
      }

      break;
    case 1:
      function_14d5c338e6a7af8d(getxhashasset("vehbp_sat_firefly_pluto_tedd"));

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_655975bf60d149e1")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_655975bf60d149e1");
      }

      self setscriptablepartstate("upgrades", "stagechange_tedd");
      break;
    case 2:
    case 83:
      function_14d5c338e6a7af8d(getxhashasset("vehbp_sat_firefly_pluto_pap"));

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890");
      }

      self setscriptablepartstate("upgrades", "stagechange_pap");
      break;
    case 3:
      function_14d5c338e6a7af8d(getxhashasset("vehbp_sat_firefly_pluto_abom"));

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890");
      }

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_c178a73f5131c339")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_c178a73f5131c339");
      }

      self setscriptablepartstate("upgrades", "stagechange_abom");
      break;
    case 4:
    case 5:
      function_14d5c338e6a7af8d(getxhashasset("vehbp_sat_firefly_pluto_mg"));

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_8319538f82a49890");
      }

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_171c9939fdff57dc")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_171c9939fdff57dc");
      }

      if(utility::issharedfuncdefined(#"hash_bd4be070b3c32991", #"hash_c178a73f5131c339")) {
        utility::callsharedfunc(#"hash_bd4be070b3c32991", #"hash_c178a73f5131c339");
      }

      self setscriptablepartstate("upgrades", "stagechange_turret");
      self.occupantsreserving["gunner"] = undefined;
      break;
  }
}