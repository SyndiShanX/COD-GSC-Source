/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38390664ae794177.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_attractor_manager.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_knockdown.gsc;
#using script_24044d228e735dc0;
#using script_2b3f8b011222f912;
#using script_318bf1750f5608d0;
#using script_451a85c4240fcc59;
#using script_456cc4da5869140b;
#using script_4ce55cfc81c444ad;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4f6b9f859d8abc98;

function init() {
  level.ztron.var_d413a701800b94d2 = [];
  level.ztron.var_dd451b5b7fad08ef = [];
  namespace_652a29c8f9370278::function_6126d573e5775143("ztron_papaback", "papaback", &function_811296747d3fdae3, &function_45a5c0855d20494b, &function_28cbbfb289c62008, -1, 0);
}

function function_811296747d3fdae3() {
  namespace_716664f8e46a5c3f::function_3ae4286f85e2ef9e();
  namespace_716664f8e46a5c3f::function_40fd300070feec7c(5000, 0);

  if(level.ztron.var_821569a51a0437ae) {
    var_239b1dc736e68e14 = int((getdvarint(@ "hash_91b7986477f2d804", 50000) + int(getdvarint(@ "hash_8c7f984141f02213", 90000) * namespace_52aba2f352ef9408::function_8a7307d20b12f13f())) * 55 / 100);
  } else if(level.ztron.var_371903e5801e0e08) {
    var_239b1dc736e68e14 = getdvarint(@ "hash_91b7986477f2d804", 50000) + int(getdvarint(@ "hash_8c7f984141f02213", 90000) * namespace_52aba2f352ef9408::function_8a7307d20b12f13f());
  } else {
    var_239b1dc736e68e14 = getdvarint(@ "hash_1834fc040994bf52", 120000) + level.ztron.var_34443329fc6f108f * getdvarint(@ "hash_bea65687d6e1892f", 500000) + int(getdvarint(@ "hash_9334f9a4352d39cd", 150000) * namespace_52aba2f352ef9408::function_8a7307d20b12f13f());
  }

  namespace_d2cc61af78deef4d::function_c2855d9e890d2005(var_239b1dc736e68e14);

  var_6885a5f184bf84fb = getdvarint(@ "hash_ad45b102cb41c149", 0);

  if(var_6885a5f184bf84fb > 0) {
    self.health = var_6885a5f184bf84fb;
  }

  function_5a70e63c896351a1();

  self.var_d55c1ff8b9d0c2a5 = 1;
  self.ztron.BERSERK = 0;
  self.ztron.var_8dca9ef6f5f61511 = 0;
  self.var_361a087ab08adc1c = "walk";
  self.var_b08bd953529081c8 = 0;
  self.var_9f4fae59ff4e962a = 0;
  self.var_efb5487ff27de9aa = 0;
  self.var_412a06d1704a8cd5 = 0;
  self.var_bd41719172c8ad13 = 0;
  self.var_a4d2e235ef544e1e = 0;
  self.var_88ae5f3724191df9 = 0;
  self.var_911bf8491a240885 = "ztron_papaback_shield";
  self.var_f36a2077f98605af = "ztron_papaback_boost_trail";
  self.var_432560390d1610f8 = getdvarint(@ "hash_13d8e5aea5297f75", 3000);
  self.var_ef738a1b9d2df5ec = getdvarint(@ "hash_44a94bf7e6b859e1", 14000);
  self.var_41faafa177988527 = getdvarint(@ "hash_6ff1f6f85be41c18", 12000);
  self.var_4a67ce1a0cfcf16b = getdvarint(@ "hash_2710669c0d6ecdfe", 14000);
  self.var_2f91579ea953823f = getdvarint(@ "hash_9763fa45892470c0", 12000);
  self.var_92e1101ef3a515a8 = getdvarint(@ "hash_4abdc0b62158e819", 6000);
  self.var_1b248d4046f47fc3 = getdvarint(@ "hash_e2c4c387595f32c7", 30000);
  self.var_82aec136c1f15915 = 18;
  self.var_421016727bb9d576 = 18;
  self.var_7ab9bf674d09ca62 = 14;
  self.var_d1adaf357e2de3fe = 16;
  self.var_b6a628b8647c0e79 = 55;
  self.var_5821ced9648af815 = utility::spawn_model("tag_origin", self.origin, self.angles);
  self.var_5821ced9648af815.owner = self;
  self.trigger = spawn("trigger_radius", self.origin, 0, 50, 50);
  self.trigger.owner = self;
  self.trigger thread function_42ead1d2f7b47a40();
  self.trigger enablelinkTo();
  self.trigger linkTo(self);
  self.trigger triggerdisable();
  var_81c4a2c9c3bbb902 = utility::spawn_model("tag_origin", self.origin, self.angles);
  var_81c4a2c9c3bbb902 linkTo(self);
  self.var_7b26214d245e5d29 = var_81c4a2c9c3bbb902;
  self.maxhealth = self.health;
  self.goalradius = 40;
  self.var_e3d03f74848be72d = self.weapon;
  self.weapon = nullweapon();
  callback::add(#"on_ai_killed", &function_e497ff45d5cb0af9);
  playFXOnTag(utility::getfx("ztron_player_trail_red"), self.var_7b26214d245e5d29, "tag_origin");
  ztron_papaback::function_d83365fc911d2d8e();
  thread function_d91f068c7810a77e();
  function_9d542f9559cdcdc2();
  level.ztron.var_d413a701800b94d2[level.ztron.var_d413a701800b94d2.size] = self;
}

function function_45a5c0855d20494b() {
  self endon(#"death", #"kill_think");
  namespace_716664f8e46a5c3f::function_9a34c1b86e0eec7c();
}

function function_28cbbfb289c62008(chance) {
  return false;
}

function function_d91f068c7810a77e() {
  self endon(#"death");

  while(!self.var_882b25d39d0b41b4) {
    if(self.health < self.maxhealth * 0.9) {
      self.var_882b25d39d0b41b4 = 1;
      self.var_421016727bb9d576 = 50;
      self.var_41faafa177988527 = 6000;
      break;
    }

    wait 0.5;
  }

  self waittill(#"hash_99ea6cbcbe16f61d");
  self.ztron.BERSERK = 1;
  self.ztron.var_8dca9ef6f5f61511 = 1;
  self.var_882b25d39d0b41b4 = undefined;

  self.var_28ab931e2c6aab98 = undefined;

  self.var_421016727bb9d576 = 18;
  self.var_ef738a1b9d2df5ec = 7000;
  self.var_41faafa177988527 = 7000;
  self.var_1b248d4046f47fc3 = 15000;
  ztron_papaback::function_d83365fc911d2d8e("sprint");
  namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("papaback_berserk"));
  playFXOnTag(utility::getfx("ztron_papaback_berserk_eye_le"), self, "J_EyeBall_LE");
  playFXOnTag(utility::getfx("ztron_papaback_berserk_eye_ri"), self, "J_EyeBall_RI");
}

function function_7dc28713cb0d8d40(on = 1, immune = on) {
  if(on) {
    playFXOnTag(utility::getfx(self.var_911bf8491a240885), self.var_7b26214d245e5d29, "tag_origin");

    if(self getcandamage() && immune) {
      self setCanDamage(0);
    }

    self.trigger triggerenable();
    return;
  }

  stopFXOnTag(utility::getfx(self.var_911bf8491a240885), self.var_7b26214d245e5d29, "tag_origin");

  if(!self getcandamage()) {
    self setCanDamage(1);
  }

  self.trigger triggerdisable();
}

function function_42ead1d2f7b47a40() {
  self endon(#"death", #"kill_think");

  while(true) {
    self waittill(#"trigger", ent);

    if(isPlayer(ent) || ent namespace_716664f8e46a5c3f::iszombie() && ent.var_cb7d26c0b717bb94) {
      ent dodamage(ent.health, self.origin, self.owner, self.owner);
      continue;
    }

    if(ent namespace_716664f8e46a5c3f::iszombie() && ent.aicategory == "normal" && !ent.ztron.boss && !ent zombie_knockdown::function_19d6107cb6bdff5c()) {
      ent zombie_knockdown::function_6fc167d4a3590991(self.origin);
    }
  }
}

function function_9d542f9559cdcdc2() {
  objectiveindex = objidpoolmanager::requestobjectiveid();

  if(objectiveindex != -1) {
    var_37871f69fcddf182 = (0, 0, 80);
    objidpoolmanager::objective_add_objective(objectiveindex, "active", self.origin + var_37871f69fcddf182, "ui_icon_zm_ping_enemy_elite");
    objidpoolmanager::function_a9c7f671147b1e21(objectiveindex, "icon_small");
    objidpoolmanager::update_objective_onentity(objectiveindex, self);
  }

  self.objectiveindex = objectiveindex;
}

function function_13ba7fd249fe8069() {
  self notify(#"hash_f236c30b004a7d5a");
  self endon(#"hash_f236c30b004a7d5a");
  level endon(#"ztron_exit_taken", #"ztron_teleporter_taken", #"kill_think");
  spot = namespace_e8cf454f51a4286b::function_c5ca214b01ea2754();
  papaback = namespace_652a29c8f9370278::function_acee91c445fafd29(namespace_652a29c8f9370278::function_96eea0d09d5640d1("papaback"), spot.origin, undefined, undefined, 1, 1);
  papaback.ztron.var_409dbcca0b46e13d = 1;
  papaback thread namespace_52aba2f352ef9408::function_36239518d8da65f0(level, "noPapaBack");

  if(isDefined(papaback)) {
    papaback endon(#"death");
    papaback thread function_8534dc95c46f26aa();
    papaback function_7dc28713cb0d8d40(1);
    papaback.var_9f4fae59ff4e962a = 1;
    papaback ztron_papaback::function_d83365fc911d2d8e("walk");
    papaback ztron_papaback::function_c2dcc40c67205012(level.ztron.var_9b6f9b0f3846ad94.center.origin);
    wait 10;
    papaback setbtgoalstationary(1);
    papaback namespace_2dd658552b1714b4::function_7e3f6329d9afcdc1(getxhash("textbubble_papaback_2"));
    namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Mamaback_Chasing"]);
    wait 2;
    papaback clearbtgoal(1);
    papaback.var_89bf4bbee44968ef = 1;
    papaback.goalradius = 32;
    wait 0.1;
    papaback ztron_papaback::function_d83365fc911d2d8e("run");
    level.ztron.var_8903038a140bdc6d[level.ztron.var_8903038a140bdc6d.size] = papaback;
    papaback thread function_c7987c262dfd0b41(squared(28));
    result = utility::waittill_any_ents_return(papaback, "damage", level, "gather_completed");
    papaback notify(#"near_goal_done");
    level.ztron.var_8903038a140bdc6d = arrayremove(level.ztron.var_8903038a140bdc6d, papaback);
    papaback.var_89bf4bbee44968ef = undefined;
    papaback.var_e1fffd959391cd79 = undefined;

    if(isDefined(papaback.attractor)) {
      papaback zombie_attractor_manager::function_dcfb4c31f1d97cd2(papaback.attractor);
    }

    wait 2;
    papaback namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("bubble_message_papaback"));
    wait 2;
    papaback ztron_papaback::function_d83365fc911d2d8e("run");
    papaback namespace_716664f8e46a5c3f::function_29bbc6846013b71b();

    if(isDefined(papaback.favoriteenemy)) {
      papaback getenemyinfo(papaback.favoriteenemy);
    }

    while(true) {
      wait 10;
      papaback namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("bubble_message_papaback"));
    }
  }
}

function function_8534dc95c46f26aa() {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  level utility::waittill_any("ztron_exit_taken", "ztron_teleporter_taken", "noPapaBack", "kill_think");

  if(isDefined(self.var_5821ced9648af815)) {
    self.var_5821ced9648af815.angles = self.angles;
    self.var_5821ced9648af815.origin = self.origin;
    waitframe();
    self motionwarpcancel();
    self linkTo(self.var_5821ced9648af815);
    targetpos = level.ztron.var_9b6f9b0f3846ad94.center.origin + (0, 0, 500);
    self.var_5821ced9648af815 moveTo(targetpos, 0.5);
    self.var_5821ced9648af815 waittill(#"movedone");
  }

  namespace_52aba2f352ef9408::function_2dcb2513692d8ffa();
}

function function_c7987c262dfd0b41(distsq) {
  self endon(#"death", #"kill_think");
  self endon(#"near_goal_done");

  while(true) {
    if(isDefined(self.var_e1fffd959391cd79) && distancesquared(self.origin, self.var_e1fffd959391cd79) <= distsq) {
      self notify(#"near_goal");
    }

    wait 0.2;
  }
}

function function_e497ff45d5cb0af9(params) {
  stopFXOnTag(utility::getfx("ztron_papaback_berserk_eye_le"), self, "J_EyeBall_LE");
  stopFXOnTag(utility::getfx("ztron_papaback_berserk_eye_ri"), self, "J_EyeBall_RI");

  if(namespace_52aba2f352ef9408::function_5a0e1527359f13d7() && !level utility::flag("ztron_game_is_over")) {
    foreach(player in level.players) {
      if(telemetry_utils::is_valid_client(player)) {
        telemetry = player.pers["telemetry"];

        if(isDefined(telemetry)) {
          if(!isDefined(telemetry.var_23df320513d4fedf)) {
            telemetry.var_23df320513d4fedf = 0;
          }

          telemetry.var_23df320513d4fedf += 1;
        }
      }
    }
  }

  if(arraycontains(level.ztron.var_8903038a140bdc6d, self)) {
    level.ztron.var_8903038a140bdc6d = arrayremove(level.ztron.var_8903038a140bdc6d, self);
  }

  if(isDefined(self.var_7b26214d245e5d29)) {
    stopFXOnTag(utility::getfx(self.var_911bf8491a240885), self.var_7b26214d245e5d29, "tag_origin");
    stopFXOnTag(utility::getfx("ztron_player_trail_red"), self.var_7b26214d245e5d29, "tag_origin");
    stopFXOnTag(utility::getfx(self.var_f36a2077f98605af), self.var_7b26214d245e5d29, "tag_origin");
    self.var_7b26214d245e5d29 delete();
    self.var_7b26214d245e5d29 = undefined;
  }

  if(isDefined(self.trigger)) {
    self.trigger delete();
    self.trigger = undefined;
  }

  if(isDefined(self.var_132a6dac48ce006a)) {
    self.var_132a6dac48ce006a delete();
    self.var_132a6dac48ce006a = undefined;
  }

  if(isDefined(self.var_92e499f3236989f1)) {
    self.var_92e499f3236989f1 delete();
    self.var_92e499f3236989f1 = undefined;
  }

  if(isDefined(self.var_5821ced9648af815)) {
    self.var_5821ced9648af815 delete();
    self.var_5821ced9648af815 = undefined;
  }

  if(isDefined(self.objectiveindex)) {
    objidpoolmanager::returnobjectiveid(self.objectiveindex);
    self.objectiveindex = undefined;
  }

  if(isDefined(self.var_dc34cb8c846c8c4c)) {
    if(isDefined(self.var_dc34cb8c846c8c4c.var_7b26214d245e5d29)) {
      stopFXOnTag(utility::getfx(self.var_f36a2077f98605af), self.var_dc34cb8c846c8c4c.var_7b26214d245e5d29, "tag_origin");
      self.var_dc34cb8c846c8c4c.var_7b26214d245e5d29 delete();
    }

    self.var_dc34cb8c846c8c4c delete();
    self.var_dc34cb8c846c8c4c = undefined;
  }

  level.ztron.var_d413a701800b94d2 = arrayremove(level.ztron.var_d413a701800b94d2, self);
}

function private function_5a70e63c896351a1() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x30>", "<dev string:x55>", &function_3e3af87cf513fd4c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x78>", "<dev string:x8d>", &function_76728c3b8351ffa0);
  devgui::function_77df7fe7dd273e10();
}

function private function_3e3af87cf513fd4c() {
  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    papaback.var_882b25d39d0b41b4 = 1;
    papaback.var_28ab931e2c6aab98 = 1;
  }
}

function private function_76728c3b8351ffa0() {
  foreach(papaback in level.ztron.var_d413a701800b94d2) {
    papaback.var_882b25d39d0b41b4 = 1;
    wait 1;
    papaback notify(#"hash_99ea6cbcbe16f61d");
  }
}

# /