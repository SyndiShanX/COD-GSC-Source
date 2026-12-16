/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_43a07608f1c7101a.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace stance;

function init() {
  if(!function_72cfcbf93b6aea0f()) {
    return;
  }

  setdevdvarifuninitialized(@ "hash_88fa3ac76739519f", 0);
  setdevdvarifuninitialized(@ "hash_47a33f522bdc0a5b", 0);
  setdevdvarifuninitialized(@ "hash_d2bbbc5e38f6bd74", 0);

  utility::registersharedfunc(#"hash_46c2e75432389c82", #"hash_cde5178393ac7618", &function_5f3bcd004f32a76f);
  utility::registersharedfunc(#"hash_46c2e75432389c82", #"hash_a3e103d57872e771", &function_88652e274ca190e1);
  callback::add(#"player_spawned", &onspawnplayer);
}

function function_d8138034d2e7fe59() {
  if(!isDefined(self.stance)) {
    return;
  }

  self.stance.var_7e03ae452c7344a0 = 1;

  if(self.stance.var_de54801bc657ab2c) {
    function_88652e274ca190e1();
    thread function_5f3bcd004f32a76f();
  }
}

function private function_72cfcbf93b6aea0f() {
  if(level.gamemodebundle.var_72cfcbf93b6aea0f && function_4042d2fbe6237835(#"stance")) {
    level.gamemodebundle.var_72cfcbf93b6aea0f = 0;
  }

  if(getdvarint(@ "hash_c3ffbe42914e25db", 0)) {
    return 0;
  }

  return level.gamemodebundle.var_72cfcbf93b6aea0f;
}

function private onspawnplayer(spawndata) {
  function_d8138034d2e7fe59();
}

function private initplayer() {
  if(!isDefined(self.stance)) {
    self.stance = function_c594fdb1aac11f18();
    self.stance.Relaxed = 0;
    self.stance.safe = 0;
    self.stance.var_ce60fccff8a85a18 = -999999;
    self.stance.var_e9cb6d571d863afa = -999999;
    self.stance.var_c0d957e78b320400 = -999999;
    self.stance.var_fa81bc72c82e1507 = -999999;
    self.stance.lastreloadtime = -999999;
    self.stance.var_9bdce06f344d199e = -999999;
    self.stance.var_cb64d8903dfd713 = -999999;
    self.stance.var_2e59c5f57800325b = -999999;
    self.stance.var_118d59134b5c9f00 = -999999;
    self.stance.var_636b9bcb7c5d5f26 = -999999;
    self.stance.var_efaba29586d99130 = 0;
    self.stance.incombat = 0;
    self.stance.EnemyInSight = undefined;
    self.stance.var_7930fb8bcb024670 = undefined;
    self.stance.var_d393093835812be = 0;
    self.stance.var_9e797b56362749b7 = function_faa5d330c1d09e50(2000, 750);
    self.stance.var_de54801bc657ab2c = 0;
    self.stance.var_7e03ae452c7344a0 = 1;
  }

  function_23b916a22bc0b8ac();
  function_906cf72d5524dd2f();
}

function private function_c594fdb1aac11f18() {
  struct = spawnStruct();
  return struct;
}

function private function_38d38926beba7a0c() {
  self.stance.lastcombattime = gettime();
  self.stance.var_9e797b56362749b7 = function_faa5d330c1d09e50(2000, 750);
}

function private function_5f3bcd004f32a76f() {
  self notify(#"hash_b20e19d93774be44");
  self endon(#"hash_b20e19d93774be44");
  self notify(#"hash_657f40a6d8c9beab");
  self endon(#"hash_657f40a6d8c9beab");
  self endon(#"death_or_disconnect");

  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  if(function_8eeaf0fbf4279762()) {
    return;
  }

  if(getdvarint(@ "hash_774f3e4557c4c0c3", 1)) {
    while(true) {
      var_5bb1c7c47561cbeb = 0;

      foreach(player in level.players) {
        if(isDefined(player) && !isbot(player) && player != self) {
          var_5bb1c7c47561cbeb = 1;
        }
      }

      if(var_5bb1c7c47561cbeb) {
        break;
      }

      waitframe();
    }
  }

  initplayer();
  self.stance.var_de54801bc657ab2c = 1;

  if(false) {
    var_632a61da790bc612 = function_faa5d330c1d09e50(3000, 2000);
    var_c3ed574f7a362f10 = function_faa5d330c1d09e50(0, 400);
    var_6e2213b544e0abbf = 0;
    var_d0037789a99d8ef6 = function_faa5d330c1d09e50(750, 750);
    var_d55f9d8725445514 = 0;
    var_2eef15fad1923a4b = function_faa5d330c1d09e50(1300, 500);
    var_733b75acac3e95b5 = 0;
    var_44fece7a031bf67a = function_faa5d330c1d09e50(1700, 1500);
    var_9cf8d6bd60790f8 = 0;
    var_afc7da14903402b0 = function_faa5d330c1d09e50(3000, 2000);
    var_e4bbfe9f9f93c56a = 0;
    var_491b39f46cbaf08b = function_faa5d330c1d09e50(3000, 2000);
    var_1b8c5d193b9950e0 = 0;
    var_5abc5ba132c8a56b = 0;
    var_acd4ab84ad481d99 = 0;
    var_46bde003bc4b90c0 = 0;
    var_709dd50b36093e74 = 0;
    var_1dc445f10cbe02b5 = 0;
    var_3416c3fc7cb16432 = 0;
  }

  var_70e50fd1ef0a1818 = function_faa5d330c1d09e50(100, 400);
  var_981ada68c2647ce3 = 0;
  var_fe58cd4190c9cbe4 = function_faa5d330c1d09e50(200, 500);
  var_c9cdc26579a3ae4b = 0;
  var_c8a5b74f1eed30ca = function_faa5d330c1d09e50(3000, 1500);
  var_a1e301a8ee7b399 = 0;
  var_9a0cb228e279087b = function_faa5d330c1d09e50(200, 500);
  var_cdb4acebf8b56684 = 0;
  var_120d1408d691bec4 = function_faa5d330c1d09e50(200, 500);
  var_31698ec478407b81 = 0;
  var_99d609111313d423 = function_faa5d330c1d09e50(500, 500);
  var_ea1076a78c973c7e = 0;
  var_e086986bac1cc7ed = 0;
  var_ef6279f81ab883c2 = 0;
  var_5456fd57a4bb120e = (0, 0, 0);
  childthread function_3e55eaae9b83ff38();
  var_e912dfbd039001a0 = 0;
  tracecontent = trace::create_default_contents(1);
  var_d2d4687b57325df = 0;
  var_ab3b0236a8772906 = 0;

  if(self.stance.var_7e03ae452c7344a0) {
    self.stance.var_7e03ae452c7344a0 = undefined;
    wait 2;
  }

  while(true) {
    if(function_9ff36c5243613e6b()) {
      printtoscreen2d(40, 405, "<dev string:x24>", (1, 1, 1), 1);
      printtoscreen2d(40, 420, "<dev string:x36>", (1, 1, 1), 1);
    }

    if(false) {
      var_cca4605f22a362ba = [];
      var_1858a9085deababa = [];
      var_b517567e537c612c = [];
    }

    var_1719eabd8f7b73fe = [];
    var_d499021a6f173bfe = [];
    var_3ddfc3ed21d1c6e8 = [];
    stance = self getstance();
    currenttime = gettime();
    var_4afaff7eba049a9b = self getvelocity();
    current_yaw = self getyawmove();
    acceleration = var_4afaff7eba049a9b - var_5456fd57a4bb120e;
    var_5456fd57a4bb120e = var_4afaff7eba049a9b;
    BehindCover = function_175376deb791b3b1(tracecontent);
    var_b2b93e9ae2daf3d7 = function_5e20f3810ef7e7aa(tracecontent);
    var_699053be4464c48e = function_a874e8fff4b8dfed(currenttime);
    function_d7beab22a3f546a7(currenttime);

    if(false) {
      if(self.stance.var_d393093835812be) {
        self.stance.var_662e520d287e44f8 = currenttime;
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "enemyInView";
        var_6e2213b544e0abbf = 1;
      } else if(var_6e2213b544e0abbf) {
        var_c3ed574f7a362f10 = function_faa5d330c1d09e50(0, 400);
        var_6e2213b544e0abbf = 0;
      }

      var_1858a9085deababa = function_243649e1aae422fa("enemyInFov", self.stance.var_662e520d287e44f8, var_c3ed574f7a362f10, currenttime, var_1858a9085deababa);
      var_1858a9085deababa = function_243649e1aae422fa("RecentCombat", self.stance.lastcombattime, self.stance.var_9e797b56362749b7, currenttime, var_1858a9085deababa);

      if(!var_709dd50b36093e74) {
        var_1858a9085deababa = function_243649e1aae422fa("recentSafeState", self.stance.var_49438468f712f23e, 500, currenttime, var_1858a9085deababa);
      }
    }

    if(stance != "stand") {
      var_5456fd57a4bb120e = (0, 0, 0);
      acceleration = (0, 0, 0);
    }

    if(false) {
      if(stance == "crouch" && !BehindCover) {
        if(!var_709dd50b36093e74) {
          var_1858a9085deababa[var_1858a9085deababa.size] = "crouchedNotIncover";
        }
      }
    }

    if(var_699053be4464c48e) {
      if(var_e912dfbd039001a0) {
        var_3ddfc3ed21d1c6e8[var_3ddfc3ed21d1c6e8.size] = "firingWhileRelaxed";
      } else {
        var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "firingWeapon";
      }
    }

    if(self isreloading()) {
      self.stance.lastreloadtime = currenttime;

      if(var_a1e301a8ee7b399) {
        var_c8a5b74f1eed30ca = function_faa5d330c1d09e50(3000, 1500);
        var_a1e301a8ee7b399 = 0;
      }
    }

    if(false) {
      var_1858a9085deababa = function_243649e1aae422fa("reload", self.stance.lastreloadtime, var_c8a5b74f1eed30ca, currenttime, var_1858a9085deababa);
    }

    if(abs(current_yaw) > 0.6) {
      self.stance.var_cb64d8903dfd713 = currenttime;
    }

    if(false) {
      if(!var_709dd50b36093e74) {
        var_1858a9085deababa = function_243649e1aae422fa("turningFastWhileNotSafe", self.stance.var_cb64d8903dfd713, 150, currenttime, var_1858a9085deababa);
      }
    }

    if(!var_e912dfbd039001a0) {
      var_d499021a6f173bfe = function_243649e1aae422fa("turningFastWhileNotSafe", self.stance.var_cb64d8903dfd713, 150, currenttime, var_d499021a6f173bfe);
    }

    if(self playerads() > 0) {
      self.stance.var_d89ca748403b4fad = currenttime;
      var_981ada68c2647ce3 = 1;
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "playerADS";

      if(false) {
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "playerADS";
      }
    } else {
      if(var_981ada68c2647ce3) {
        if(false) {
          var_632a61da790bc612 = function_faa5d330c1d09e50(3000, 2000);
        }

        var_70e50fd1ef0a1818 = function_faa5d330c1d09e50(100, 400);
        var_981ada68c2647ce3 = 0;
      }

      if(false) {
        var_1858a9085deababa = function_243649e1aae422fa("ADSCooldown", self.stance.var_d89ca748403b4fad, var_632a61da790bc612, currenttime, var_1858a9085deababa);
      }

      var_d499021a6f173bfe = function_243649e1aae422fa("ADSCooldown", self.stance.var_d89ca748403b4fad, var_70e50fd1ef0a1818, currenttime, var_d499021a6f173bfe);
    }

    if(false) {
      if(var_709dd50b36093e74) {
        var_8f5441bf28423d4d = 0.45;
      } else {
        var_8f5441bf28423d4d = 0;
      }

      if(abs(self function_6549f6483c9b151f()) > var_8f5441bf28423d4d) {
        self.stance.var_f40cc73c1676702a = currenttime;
        var_1b8c5d193b9950e0 = 1;
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "cornerSlice";
      } else {
        if(var_1b8c5d193b9950e0) {
          if(false) {
            var_491b39f46cbaf08b = function_faa5d330c1d09e50(3000, 2000);
          }

          var_1b8c5d193b9950e0 = 0;
        }

        var_1858a9085deababa = function_243649e1aae422fa("cornerSlice", self.stance.var_f40cc73c1676702a, var_491b39f46cbaf08b, currenttime, var_1858a9085deababa);
      }
    }

    if(self issprintsliding() || self isdiving()) {
      self.stance.var_df5a4b89237ab796 = currenttime;
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "sliding";

      if(false) {
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "sliding";
      }

      var_cdb4acebf8b56684 = 1;
    } else {
      if(var_cdb4acebf8b56684) {
        var_9a0cb228e279087b = function_faa5d330c1d09e50(200, 500);
        var_cdb4acebf8b56684 = 0;
      }

      var_d499021a6f173bfe = function_243649e1aae422fa("SlideCooldown", self.stance.var_df5a4b89237ab796, var_9a0cb228e279087b, currenttime, var_d499021a6f173bfe);
    }

    if(self isswimming()) {
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "swimming";
    }

    if(self issprinting()) {
      if(!var_e086986bac1cc7ed) {
        sprintCoinFlip = utility::cointoss();
        var_e086986bac1cc7ed = 1;
      }

      self.stance.var_70e9aa73bfe0e973 = currenttime;
      var_31698ec478407b81 = 1;

      if(sprintCoinFlip) {
        var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "sprintCoinFlip";
      }

      if(false) {
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "sprint";
        var_9cf8d6bd60790f8 = 1;
      }
    } else {
      if(var_e086986bac1cc7ed) {
        var_e086986bac1cc7ed = 0;
      }

      if(var_31698ec478407b81) {
        var_120d1408d691bec4 = function_faa5d330c1d09e50(200, 500);
        var_31698ec478407b81 = 0;
      }

      if(sprintCoinFlip) {
        var_d499021a6f173bfe = function_243649e1aae422fa("SprintCooldown", self.stance.var_70e9aa73bfe0e973, var_120d1408d691bec4, currenttime, var_d499021a6f173bfe);
      }

      if(false) {
        if(var_9cf8d6bd60790f8) {
          var_44fece7a031bf67a = function_faa5d330c1d09e50(1700, 1500);
          var_9cf8d6bd60790f8 = 0;
        }

        var_1858a9085deababa = function_243649e1aae422fa("sprint", self.stance.var_70e9aa73bfe0e973, var_44fece7a031bf67a, currenttime, var_1858a9085deababa);
      }
    }

    if(self ismantling()) {
      self.stance.var_118d59134b5c9f00 = currenttime;
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "mantle";
      var_ea1076a78c973c7e = 1;
    } else {
      if(var_ea1076a78c973c7e) {
        var_99d609111313d423 = function_faa5d330c1d09e50(500, 500);
        var_ea1076a78c973c7e = 0;
      }

      var_d499021a6f173bfe = function_243649e1aae422fa("mantleCooldown", self.stance.var_118d59134b5c9f00, var_99d609111313d423, currenttime, var_d499021a6f173bfe);
    }

    if(false) {
      if(self ismeleeing()) {
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "melee";
        var_e4bbfe9f9f93c56a = 1;
        self.stance.var_2e59c5f57800325b = currenttime;
      } else {
        if(var_e4bbfe9f9f93c56a) {
          var_afc7da14903402b0 = function_faa5d330c1d09e50(3000, 2000);
          var_e4bbfe9f9f93c56a = 0;
        }

        var_1858a9085deababa = function_243649e1aae422fa("melee", self.stance.var_2e59c5f57800325b, var_afc7da14903402b0, currenttime, var_1858a9085deababa);
      }
    }

    if(stance == "prone") {
      self.stance.var_9e9bab6b602e9f59 = currenttime;
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "prone";

      if(false) {
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "prone";
      }

      var_c9cdc26579a3ae4b = 1;
    } else {
      if(var_c9cdc26579a3ae4b) {
        var_fe58cd4190c9cbe4 = function_faa5d330c1d09e50(200, 500);
        var_c9cdc26579a3ae4b = 0;
      }

      var_d499021a6f173bfe = function_243649e1aae422fa("ProneCooldown", self.stance.var_9e9bab6b602e9f59, var_fe58cd4190c9cbe4, currenttime, var_d499021a6f173bfe);
    }

    if(stance == "crouch" && function_e80b1adbd73f0f2()) {
      var_1719eabd8f7b73fe[var_1719eabd8f7b73fe.size] = "crouchedWithPistol";
    }

    if(false) {
      if(self isswitchingweapon()) {
        self.stance.var_636b9bcb7c5d5f26 = currenttime;
        var_cca4605f22a362ba[var_cca4605f22a362ba.size] = "weapSwitch";
        var_733b75acac3e95b5 = 1;
      } else {
        if(var_733b75acac3e95b5) {
          var_2eef15fad1923a4b = function_faa5d330c1d09e50(1300, 500);
          var_733b75acac3e95b5 = 0;
        }

        var_1858a9085deababa = function_243649e1aae422fa("weapSwitchCoolDown", self.stance.var_636b9bcb7c5d5f26, var_2eef15fad1923a4b, currenttime, var_1858a9085deababa);
      }
    }

    if(length(acceleration) > 18) {
      self.stance.var_ac0d19ab066336a = currenttime;

      function_389f8477d6bd6488(acceleration, (0, 1, 0));
    } else {
      if(!var_e912dfbd039001a0) {
        var_d499021a6f173bfe[var_d499021a6f173bfe.size] = "waitingForMovement";
      }

      function_389f8477d6bd6488(acceleration, (1, 0, 0));
    }

    if(BehindCover) {
      self.stance.var_fb08b8b57d6c66d8 = currenttime;
      var_3ddfc3ed21d1c6e8[var_3ddfc3ed21d1c6e8.size] = "BehindCover";
      var_ef6279f81ab883c2 = currenttime - self.stance.var_9bdce06f344d199e;
    }

    function_1dfae8dd7bf79510(BehindCover, var_b2b93e9ae2daf3d7, var_ef6279f81ab883c2);

    if(isDefined(self.stance.EnemyInSight) && self.stance.EnemyInSight.var_244f12323f818519 > 0.98) {
      dist = distance(self.origin, self.stance.EnemyInSight.origin);

      if(dist < 400 && currenttime - self.stance.var_c0d957e78b320400 > 2000) {
        var_3ddfc3ed21d1c6e8[var_3ddfc3ed21d1c6e8.size] = "AIdirectlyInfront";
        self.stance.var_7930fb8bcb024670 = undefined;
      } else if(dist > 500 && currenttime - self.stance.var_e9cb6d571d863afa > 2000 && !var_b2b93e9ae2daf3d7 && !BehindCover) {
        self.stance.var_7930fb8bcb024670 = self.stance.EnemyInSight;
      }
    } else {
      if(!var_e912dfbd039001a0) {
        var_d499021a6f173bfe[var_d499021a6f173bfe.size] = "NoAiInView";
      }

      self.stance.var_7930fb8bcb024670 = undefined;
    }

    if(self.stance.var_7930fb8bcb024670 == self.stance.EnemyInSight && !var_b2b93e9ae2daf3d7 && !BehindCover) {
      var_d499021a6f173bfe[var_d499021a6f173bfe.size] = "AIFarInView";
      self.stance.var_9a01d4a7da4906c9 = gettime();
    }

    var_d499021a6f173bfe = function_243649e1aae422fa("LongrangeTarget", self.stance.var_9a01d4a7da4906c9, 1000, currenttime, var_d499021a6f173bfe);

    if(false) {
      if(self.stance.var_efaba29586d99130) {
        var_b517567e537c612c[var_b517567e537c612c.size] = "ScriptedSafe";
      }

      var_3416c3fc7cb16432 = function_c63400edc3c0cb2a();
      var_1dc445f10cbe02b5 = function_66edeb0006ee7f7d();

      var_709dd50b36093e74 = function_65a304fd3eda2ac9(var_cca4605f22a362ba, var_b517567e537c612c, var_1858a9085deababa, &function_906cf72d5524dd2f, 420, var_3416c3fc7cb16432, var_1dc445f10cbe02b5);

      if(var_b517567e537c612c.size > 0) {
        var_3ddfc3ed21d1c6e8 = [];
      }

      if(var_3ddfc3ed21d1c6e8.size > 0) {
        var_1858a9085deababa[var_1858a9085deababa.size] = "relaxedForece";
      }

      if(var_709dd50b36093e74) {
        var_d499021a6f173bfe = function_243649e1aae422fa("safeCooldown", self.stance.var_49438468f712f23e, 3000, currenttime, var_d499021a6f173bfe);
      }
    }

    var_ab3b0236a8772906 = function_7fb9693753e8aeae();
    var_d2d4687b57325df = function_15fc976f002adef7();

    var_e912dfbd039001a0 = function_65a304fd3eda2ac9(var_1719eabd8f7b73fe, var_3ddfc3ed21d1c6e8, var_d499021a6f173bfe, &function_23b916a22bc0b8ac, 405, var_ab3b0236a8772906, var_d2d4687b57325df);

    if(false) {
      function_21050f6c6ed2b9f7(var_709dd50b36093e74);
    }

    function_af3a4f07709ab6b9(var_e912dfbd039001a0);
    waitframe();
  }
}

function private function_c63400edc3c0cb2a() {
  return getdvarint(@ "hash_d2bbbc5e38f6bd74", 0) || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 1;
}

function private function_66edeb0006ee7f7d() {
  return getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 2 || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 3;
}

function private function_7fb9693753e8aeae() {
  return getdvarint(@ "hash_d2bbbc5e38f6bd74", 0) || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 2;
}

function private function_15fc976f002adef7() {
  return getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 1 || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 3;
}

function private function_e80b1adbd73f0f2() {
  return isDefined(self.currentweapon) && isDefined(self.currentweapon.classname) && self.currentweapon.classname == "pistol";
}

function private function_8eeaf0fbf4279762() {
  return isDefined(self.currentweapon) && weapon::isakimbo(self.currentweapon);
}

function private function_88652e274ca190e1() {
  self notify(#"hash_657f40a6d8c9beab");

  if(isDefined(self.stance)) {
    self.stance.var_de54801bc657ab2c = 0;
  }

  function_af3a4f07709ab6b9(0);
  function_21050f6c6ed2b9f7(0);
}

function private function_243649e1aae422fa(msg, var_aebf958acaa165ea, cooldown, currenttime, statearray) {
  if(currenttime - var_aebf958acaa165ea < cooldown) {
    msg = function_5ddc9280edd3da31(msg, currenttime - var_aebf958acaa165ea, cooldown);

    statearray[statearray.size] = msg;
  }

  return statearray;
}

function private function_65a304fd3eda2ac9(blockers, var_838c09ad7324dcb6, var_17353aa670832224, var_5135891156fddd74, var_20131ddd3836cae0, var_6b4becab33b775c9, var_c28f6bf3fbd46d24) {
  if(var_6b4becab33b775c9) {
    function_b1c39d3b4c320bdf(var_20131ddd3836cae0);
    return 0;
  } else if(var_c28f6bf3fbd46d24) {
    function_677ff8dcc0d8975a(var_20131ddd3836cae0);
    return 1;
  }

  if(blockers.size != 0) {
    function_15b0b84888418a97(blockers, var_20131ddd3836cae0);

    return 0;
  }

  if(var_838c09ad7324dcb6.size != 0) {
    [[var_5135891156fddd74]]();

    function_60f2be075f4bf964(var_838c09ad7324dcb6, var_20131ddd3836cae0);

    return 1;
  }

  if(var_17353aa670832224.size != 0) {
    function_11c1225e49f925bc(var_17353aa670832224, var_20131ddd3836cae0);

    return 0;
  }

  function_a1410bf4fe77eeeb(var_20131ddd3836cae0);

  return 1;
}

function private function_9ff36c5243613e6b() {
  return getdvarint(@ "hash_88fa3ac76739519f", 0) || getdvarint(@ "hash_47a33f522bdc0a5b", 0) > 0 || getdvarint(@ "hash_d2bbbc5e38f6bd74", 0);
}

function private function_dec2c730208d67db() {
  return getdvarint(@ "hash_88fa3ac76739519f", 0) && getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 0 && !getdvarint(@ "hash_d2bbbc5e38f6bd74", 0);
}

function private function_b1c39d3b4c320bdf(yoffset) {
  var_b27de506bf87afa4 = "<dev string:x48>";
  color = (1, 0, 0);
  printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
}

function private function_677ff8dcc0d8975a(yoffset) {
  var_b27de506bf87afa4 = "<dev string:x5b>";
  color = (0, 1, 0);
  printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
}

function private function_15b0b84888418a97(blockers, yoffset) {
  if(function_dec2c730208d67db()) {
    var_b27de506bf87afa4 = "<dev string:x6c>";
    color = (1, 0, 0);

    foreach(msg in blockers) {
      var_b27de506bf87afa4 = var_b27de506bf87afa4 + "<dev string:x78>" + msg;
    }

    printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
  }
}

function private function_a1410bf4fe77eeeb(yoffset) {
  if(function_dec2c730208d67db()) {
    var_b27de506bf87afa4 = "<dev string:x7a>";
    color = (0, 1, 0);
    printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
  }
}

function private function_60f2be075f4bf964(var_4c22c931a6b7eadf, yoffset) {
  if(function_dec2c730208d67db()) {
    var_b27de506bf87afa4 = "<dev string:x81>";
    color = (0, 1, 0);

    foreach(msg in var_4c22c931a6b7eadf) {
      var_b27de506bf87afa4 = var_b27de506bf87afa4 + "<dev string:x78>" + msg;
    }

    printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
  }
}

function private function_11c1225e49f925bc(cooldowns, yoffset) {
  if(function_dec2c730208d67db()) {
    var_b27de506bf87afa4 = "<dev string:x95>";
    color = (1, 1, 0);

    foreach(msg in cooldowns) {
      var_b27de506bf87afa4 = var_b27de506bf87afa4 + "<dev string:x78>" + msg;
    }

    printtoscreen2d(172, yoffset, var_b27de506bf87afa4, color, 1);
  }
}

function private function_389f8477d6bd6488(acceleration, color) {
  if(function_dec2c730208d67db()) {
    acceleration = int(length(acceleration));
    printtoscreen2d(40, 435, "<dev string:xab>" + acceleration + "<dev string:xc2>" + 18, color, 1);
  }
}

function private function_1dfae8dd7bf79510(BehindCover, var_b2b93e9ae2daf3d7, time) {
  if(function_dec2c730208d67db()) {
    if(BehindCover) {
      if(time > 500) {
        color = (0, 1, 0);
      } else {
        color = (1, 0.5, 0);
      }

      msg = "<dev string:xc4>";
    } else if(var_b2b93e9ae2daf3d7) {
      color = (1, 1, 0);
      msg = "<dev string:xdd>";
    } else {
      color = (1, 0, 0);
      msg = "<dev string:xf8>";
    }

    printtoscreen2d(40, 450, msg + time, color, 1);
  }
}

function private function_5ddc9280edd3da31(msg, timedelta, cooldown) {
  if(timedelta < cooldown) {
    timer = cooldown - timedelta;
  } else {
    timer = 0;
  }

  return msg + "<dev string:x115>" + timer;
}

function private function_3e55eaae9b83ff38() {
  while(true) {
    utility::waittill_any("weapon_fired");
    function_38d38926beba7a0c();
  }
}

function private function_d7beab22a3f546a7(currenttime) {
  myteam = teams::getfriendlyplayers(self.team, 0);
  enemyteams = getplayersinradius(self.origin, 2000, 2000, 1, myteam);
  var_adababb6f193c007 = [];
  var_e96b7c265edceadd = [];
  playereye = self getEye();
  playerf = anglesToForward(self getplayerangles());
  contentsoverride = trace::create_contents(1, 1, 0, 0, 0, 1, 0, 0, 1);

  foreach(enemy in enemyteams) {
    enemyeye = enemy getEye();
    dirtoenemy = vectorNormalize(enemyeye - playereye);
    dot = vectordot(dirtoenemy, playerf);
    enemy.var_244f12323f818519 = dot;

    if(dot > 0.86) {
      var_adababb6f193c007[var_adababb6f193c007.size] = enemy;
    }
  }

  if(var_adababb6f193c007.size < 1 && isDefined(self.stance.EnemyInSight)) {
    if(self.stance.EnemyInSight.var_244f12323f818519 > 0.4) {
      var_adababb6f193c007[var_adababb6f193c007.size] = self.stance.EnemyInSight;
    }
  }

  self.stance.var_d393093835812be = 0;

  foreach(enemy in var_adababb6f193c007) {
    if(isDefined(enemy.var_a59695740b58a4e0) && currenttime - enemy.var_a59695740b58a4e0 < 1100) {
      self.stance.var_d393093835812be = 1;
      break;
    }
  }

  var_75c394e2f7c83f80 = self getsightedplayers();
  var_617950ddde346ff6 = [];

  foreach(player in var_75c394e2f7c83f80) {
    var_617950ddde346ff6[player getentitynumber()] = 1;
  }

  foreach(enemy in var_adababb6f193c007) {
    if(isPlayer(enemy) || isbot(enemy)) {
      if(isDefined(var_617950ddde346ff6[enemy getentitynumber()])) {
        enemy.var_a59695740b58a4e0 = currenttime;
        var_e96b7c265edceadd[var_e96b7c265edceadd.size] = enemy;
      }

      continue;
    }

    enemyeye = enemy getEye();
    trace = trace::ray_trace(playereye, enemyeye, self, contentsoverride);

    if(trace["entity"] == enemy) {
      enemy.var_a59695740b58a4e0 = currenttime;
      var_e96b7c265edceadd[var_e96b7c265edceadd.size] = enemy;
    }
  }

  var_55ee90b059ffa371 = undefined;

  foreach(enemy in var_e96b7c265edceadd) {
    if(isDefined(var_55ee90b059ffa371)) {
      if(enemy.var_244f12323f818519 > var_55ee90b059ffa371.var_244f12323f818519) {
        var_55ee90b059ffa371 = enemy;
      }

      continue;
    }

    var_55ee90b059ffa371 = enemy;
  }

  if(function_dec2c730208d67db()) {
    foreach(enemy in var_adababb6f193c007) {
      if(enemy == var_55ee90b059ffa371) {
        color = (0, 1, 0);
      } else if(arraycontains(var_e96b7c265edceadd, enemy)) {
        color = (0, 0, 1);
      } else if(isDefined(enemy.var_a59695740b58a4e0) && currenttime - enemy.var_a59695740b58a4e0 < 1100) {
        color = (1, 0, 1);
      } else {
        color = (1, 0, 0);
      }

      var_64ff7700144589b8 = int(enemy.var_244f12323f818519 * 100);
      var_fb5826a88fbdbc65 = int(distance(self.origin, enemy.origin));
      scale = 0.4;
      box(enemy.origin, 0, color, 0, 1);
      print3d(enemy.origin + (0, 0, 74), "<dev string:x117>" + var_64ff7700144589b8, color, 1, scale, 1, 1);
      print3d(enemy.origin + (0, 0, 70), "<dev string:x11f>" + var_fb5826a88fbdbc65, color, 1, scale, 1, 1);
    }
  }

  self.stance.EnemyInSight = var_55ee90b059ffa371;
}

function private function_23b916a22bc0b8ac() {
  self.stance.var_ac0d19ab066336a = -999999;
  self.stance.var_df5a4b89237ab796 = -999999;
  self.stance.var_70e9aa73bfe0e973 = -999999;
  self.stance.var_d89ca748403b4fad = -999999;
  self.stance.var_9e9bab6b602e9f59 = -999999;
  self.stance.var_9a01d4a7da4906c9 = -999999;
}

function private function_906cf72d5524dd2f() {
  self.stance.lastcombattime = -999999;
  self.stance.var_662e520d287e44f8 = -999999;
  self.stance.var_fb08b8b57d6c66d8 = -999999;
  self.stance.var_49438468f712f23e = -999999;
  self.stance.var_f40cc73c1676702a = -999999;
}

function private function_175376deb791b3b1(tracecontent) {
  return function_f5ba7e45c77baa9f(3, tracecontent);
}

function private function_5e20f3810ef7e7aa(tracecontent) {
  return function_96750173c2a3ac40(1, tracecontent) || function_96750173c2a3ac40(-1, tracecontent);
}

function private function_a874e8fff4b8dfed(currenttime) {
  if(isDefined(self.lastshotfiredtime)) {
    if(currenttime - self.lastshotfiredtime < 160) {
      return true;
    }
  }

  return false;
}

function private function_f5ba7e45c77baa9f(radius, tracecontent) {
  f = anglesToForward(self getplayerangles());
  startpos = self getEye();
  endpos = startpos + f * 40;
  trace = trace::sphere_trace(startpos, endpos, radius, undefined, tracecontent);

  if(trace["fraction"] < 1) {
    blocked = 1;
  } else {
    blocked = 0;
  }

  return blocked;
}

function private function_96750173c2a3ac40(dir, tracecontent) {
  playerang = self getplayerangles(1);
  foffset = anglesToForward(playerang) * 40;
  var_2754b86b7049bb0b = anglestoright(playerang) * dir;
  startpos = self getEye() + var_2754b86b7049bb0b;
  endpos = startpos + foffset + var_2754b86b7049bb0b * 40 * 0.5;
  trace = trace::ray_trace(startpos, endpos, undefined, tracecontent);

  if(trace["fraction"] < 1) {
    blocked = 1;
    color = (0, 1, 0);
  } else {
    blocked = 0;
    color = (1, 0, 0);
  }

  if(function_dec2c730208d67db()) {
    offset = 0.2;
    line(startpos + (0, 0, offset), trace["<dev string:x127>"] + (0, 0, offset), color, 1, 0, 1);
    offset *= -1;
    line(startpos + (0, 0, offset), trace["<dev string:x127>"] + (0, 0, offset), color, 1, 0, 1);
  }

  return blocked;
}

function private function_faa5d330c1d09e50(basetime, variance) {
  return basetime + randomint(variance);
}

function private function_af3a4f07709ab6b9(bool) {
  if(getdvarint(@ "hash_d2bbbc5e38f6bd74", 0) || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 2) {
    bool = 0;
  } else if(getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 1 || getdvarint(@ "hash_47a33f522bdc0a5b", 0) == 3) {
    bool = 1;
  }

  if(bool && !self.stance.Relaxed) {
    currenttime = gettime();
    self notify(#"hash_f0cb2f4872e2e843");
    self function_ca73eb5e48bdab1(bool);
    self.stance.Relaxed = 1;
    self.stance.var_ce60fccff8a85a18 = currenttime;
    self.stance.var_e9cb6d571d863afa = currenttime;
    self.stance.var_fa81bc72c82e1507 = currenttime;
    return true;
  } else if(!bool && self.stance.Relaxed) {
    currenttime = gettime();
    self notify(#"hash_df474e43419cc6f1");
    self function_ca73eb5e48bdab1(bool);
    self.stance.Relaxed = 0;
    self.stance.var_ce60fccff8a85a18 = currenttime;
    self.stance.var_c0d957e78b320400 = currenttime;
    self.stance.var_fa81bc72c82e1507 = currenttime;
    return true;
  }

  return false;
}

function private function_21050f6c6ed2b9f7(bool) {
  if(bool && !self.stance.safe) {
    self notify(#"hash_9745208da02cff17");
    self function_72d3c98481c7036f(bool);
    self.stance.safe = 1;
    self.stance.var_49438468f712f23e = gettime();
    self.stance.var_fa81bc72c82e1507 = gettime();
    return true;
  } else if(!bool && self.stance.safe) {
    self notify(#"hash_7b27bab4ff20769d");
    self function_72d3c98481c7036f(bool);
    self.stance.safe = 0;
    self.stance.var_49438468f712f23e = gettime();
    self.stance.var_fa81bc72c82e1507 = gettime();
    return true;
  }

  return false;
}