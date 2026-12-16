/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_778531fe28c80026.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_31ee2a173f3499b7;
#using script_380ce71bf263d28b;
#using script_5151aa1c43d055dc;
#using script_5441a11286579ddc;
#using script_54a05cbb2455bc6f;
#using script_75994df35243cb2a;
#using script_764cab28b23ab290;
#using script_76f5f1eaf33e3f1b;
#using scripts\common\utility;
#using scripts\mp\gamescore;
#using scripts\mp\playerlogic;
#using scripts\mp\rank;

#namespace namespace_bb872699c4855b6e;

function init() {
  level thread function_151e6e47b881e9e4();
  level thread function_480fd50de0dfa367();
  level.ztron.var_42cf8c9378ff8c39 = [0, 0, 22, 40, 80, 160, 350, 850, 1500, 2800, 4800];
  level.ztron.var_523dd351d9646494 = 0;

  foreach(item in level.ztron.var_42cf8c9378ff8c39) {
    level.ztron.var_523dd351d9646494 += item;
  }

  level.ztron.var_e87c5db08e6ca300 = [0];
  total = 0;

  for(i = 1; i <= 9; i++) {
    next = level.ztron.var_42cf8c9378ff8c39[i + 1];
    level.ztron.var_e87c5db08e6ca300[level.ztron.var_e87c5db08e6ca300.size] = total + next;
    total += next;
  }
}

function initplayer() {
  self.ztron.score = spawnStruct();
  function_7d21d2a60a97ae98();
}

function function_7d21d2a60a97ae98() {
  self.ztron.score.points = 0;
  self.ztron.score.var_256625ef0a71943a = 0;
  self.ztron.score.kills = 0;
  self.ztron.score.var_8f179ea29aa3cb71 = 1;
  self.ztron.score.var_3096d362994f4f2c = 0;
  self.ztron.score.gems = 0;
  self.ztron.score.var_64cdfcc4084f4731 = 0;
  self.ztron.score.var_6bd9111995d9edaf = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71);
  self.ztron.score.var_e294e535d5856517 = self.ztron.score.var_6bd9111995d9edaf * 0.1;
  self.ztron.score.var_98a20ed1eae124f6 = 0;
  var_ac7a7a977d2db7b = 1;
  var_fd3aa71fd8d3a776 = namespace_4f98d1d7dc3196d::function_996793ae2b9b6a3c(self, "armory");
  var_ac7a7a977d2db7b += int(var_fd3aa71fd8d3a776 / 2);
  namespace_a6a7fe92789f4ad9::function_8cab6adef8e1bef2(var_ac7a7a977d2db7b);
  var_ac039ad88b2ce722 = 2;
  var_ac039ad88b2ce722 += int((var_fd3aa71fd8d3a776 + 1) / 2);
  namespace_33e886a9a5b55137::function_992dffefa33a9534(var_ac039ad88b2ce722);
  function_928d324dea557052(getdvarint(@ "hash_ecf2c670b066f427", 3));
  self.currency = [];
  self.currency[#"plunder"] = 0;
  self.currency[#"essence"] = 0;
  self.ztron.score.var_9a4ccefbf8a9e0b1 = 200000;

  if(self.pers) {
    self.pers["deaths"] = undefined;
    self.pers["score"] = undefined;
    self.pers["kills"] = undefined;
    playerlogic::initleanplayerstats();
    stats::setextrascore3(0);
    stats::setextrascore4(0);
    stats::function_fe615555f60e88b9(0);
  }

  function_eeef9f859a7ebd1();
  function_4ea454cb6435a318();
}

function function_27628918827d36a0() {
  if(!isDefined(self.ztron) || !isDefined(self.ztron.score)) {
    return;
  }

  var_cc532c88c257f342 = self.ztron.score.gems - self.ztron.score.var_98a20ed1eae124f6;
  var_ef605170d86d4090 = self.ztron.score.var_6bd9111995d9edaf - self.ztron.score.var_98a20ed1eae124f6;
  var_9c259d56bebd12bc = self.ztron.score.var_3096d362994f4f2c;

  if(var_ef605170d86d4090 > 0.1) {
    self.ztron.score.var_3096d362994f4f2c = int(min(100, var_cc532c88c257f342 * 100 / var_ef605170d86d4090));
  } else {
    self.ztron.score.var_3096d362994f4f2c = 100;
  }

  if(var_9c259d56bebd12bc != self.ztron.score.var_3096d362994f4f2c) {
    function_33efcadca04bd395();
  }
}

function function_2fd5f74d7a2aaa60() {
  if(!isDefined(self.ztron) || !isDefined(self.ztron.score)) {
    return;
  }

  if(self.ztron.score.points < self.ztron.score.var_256625ef0a71943a) {
    delta = self.ztron.score.var_256625ef0a71943a - self.ztron.score.points;
    frac = int(0.025 * delta);
    frac = int(frac / 25) * 25;

    if(frac < 25) {
      frac = 25;
    }

    frac = function_edc4fe38f933ff8f(self.ztron.score.points, frac);
    self.ztron.score.points += frac;

    if(self.ztron.score.points > self.ztron.score.var_256625ef0a71943a) {
      self.ztron.score.points = self.ztron.score.var_256625ef0a71943a;
    }

    function_eeef9f859a7ebd1();

    if(self.ztron.score.points > self.ztron.score.var_9a4ccefbf8a9e0b1) {
      if(function_4f2852a8848fa4ce() < function_405ab62430552c9f()) {
        namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_extra_life");
      } else {
        roll = randomint(100);

        if(roll < 30) {
          namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_sprinkler");
        } else if(roll < 60) {
          namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_boxing_glove");
        } else {
          namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_coat_of_arms");
        }
      }

      if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
        self.ztron.score.var_9a4ccefbf8a9e0b1 += 150000;
      } else {
        self.ztron.score.var_9a4ccefbf8a9e0b1 += 200000;
      }
    }
  }

  if(!self.ztron.var_c3c0d348fe8b0280 && self.ztron.score.gems < self.ztron.score.var_64cdfcc4084f4731) {
    increment = 0.05;
    delta = self.ztron.score.var_64cdfcc4084f4731 - self.ztron.score.gems;

    if(delta > self.ztron.score.var_e294e535d5856517) {
      increment = self.ztron.score.var_e294e535d5856517;
    }

    self.ztron.score.gems += increment;

    if(self.ztron.score.gems > self.ztron.score.var_6bd9111995d9edaf) {
      if(self.ztron.score.var_8f179ea29aa3cb71 <= 9) {
        self.ztron.score.var_98a20ed1eae124f6 = self.ztron.score.var_6bd9111995d9edaf;
        self.ztron.score.var_6bd9111995d9edaf = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71 + 1);
        self.ztron.score.var_e294e535d5856517 = self.ztron.score.var_6bd9111995d9edaf * 0.1;
      }

      self.ztron.score.var_8f179ea29aa3cb71++;

      if(self.ztron.score.var_8f179ea29aa3cb71 >= 9) {
        self.ztron.score.var_8f179ea29aa3cb71 = 9;
      }

      function_4ea454cb6435a318();
    }
  }

  function_27628918827d36a0();
}

function function_5c25e66ab18c5162() {
  if(level.var_5ac542875a6578d7) {
    return;
  }

  thread function_f36c799291e1a881(self.ztron.var_ee12821b601e753a);
}

function function_f36c799291e1a881(var_ea67a05caaf62a1e = 0) {
  self notify(#"hash_3b191b38441c8d1b");
  self endon(#"hash_3b191b38441c8d1b");
  self endon(#"disconnect");
  self.ztron.var_ee12821b601e753a = undefined;
  self.ztron.var_c3c0d348fe8b0280 = 1;
  var_22d19e518801c38 = int(self.ztron.score.gems / 4);
  var_a9aba4552b1ad9f4 = 1;

  if(var_22d19e518801c38 > 30) {
    var_a9aba4552b1ad9f4 = clamp(var_22d19e518801c38 / 30, 1, 10);
  }

  var_a77c0695839877e2 = clamp(var_22d19e518801c38, 0, 30);

  if(var_a77c0695839877e2 > 0) {
    var_9c71742b38fdf519 = int(self.ztron.score.gems / var_a77c0695839877e2);
    var_df4c126a3a2f472d = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71 - 1);
    var_8d91af80c32b2541 = var_9c71742b38fdf519;

    while(self.ztron.score.gems > 0 && self.inlaststand) {
      decrement = int(self.ztron.score.var_8f179ea29aa3cb71 * self.ztron.score.var_8f179ea29aa3cb71 * self.ztron.score.var_8f179ea29aa3cb71 / 9) + self.ztron.score.var_8f179ea29aa3cb71;
      self.ztron.score.gems -= decrement;

      if(self.ztron.score.gems < 0) {
        self.ztron.score.gems = 0;
      }

      var_8d91af80c32b2541 -= decrement;

      if(var_8d91af80c32b2541 <= 0) {
        var_8d91af80c32b2541 = var_9c71742b38fdf519;
        params = spawnStruct();
        params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 400);
        params.scale = 1;
        params.var_94a6561aeb9877de = var_a9aba4552b1ad9f4;
        namespace_bf36a39c10a995db::function_d0a061baefd87906(self.origin + (0, 0, 100), 1, 20, undefined, params);
      }

      if(self.ztron.score.gems <= var_df4c126a3a2f472d) {
        self.ztron.score.var_8f179ea29aa3cb71--;

        if(self.ztron.score.var_8f179ea29aa3cb71 < 1) {
          self.ztron.score.var_8f179ea29aa3cb71 = 1;
        }

        if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(2) && self.ztron.score.var_8f179ea29aa3cb71 < 2) {
          self.ztron.score.var_8f179ea29aa3cb71 = 2;
          self.ztron.score.gems = function_9fa8b6a9b8f84ba2(1);
          function_4ea454cb6435a318();
          break;
        }

        self.ztron.score.var_6bd9111995d9edaf = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71);
        var_df4c126a3a2f472d = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71 - 1);
        self.ztron.score.var_98a20ed1eae124f6 = var_df4c126a3a2f472d;
        self.ztron.score.var_e294e535d5856517 = self.ztron.score.var_6bd9111995d9edaf * 0.1;
        function_4ea454cb6435a318();

        if(var_ea67a05caaf62a1e) {
          break;
        }
      }

      waitframe();
    }
  }

  if(self.ztron.score.gems <= 0) {
    self.ztron.score.gems = 0;
    self.ztron.score.var_8f179ea29aa3cb71 = namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(2) ? 2 : 1;
    self.ztron.score.var_98a20ed1eae124f6 = 0;
    function_4ea454cb6435a318();
  }

  self.ztron.score.var_64cdfcc4084f4731 = self.ztron.score.gems;
  self.ztron.score.var_6bd9111995d9edaf = function_9fa8b6a9b8f84ba2(self.ztron.score.var_8f179ea29aa3cb71);
  self.ztron.score.var_e294e535d5856517 = self.ztron.score.var_6bd9111995d9edaf * 0.1;

  if(self.ztron.score.var_98a20ed1eae124f6 == self.ztron.score.var_6bd9111995d9edaf) {
    self.ztron.score.var_98a20ed1eae124f6 = self.ztron.score.var_6bd9111995d9edaf - 1;
  }

  self.ztron.var_c3c0d348fe8b0280 = undefined;
}

function function_7febfbfc901efb42(score = 100, victim) {
  if(!isDefined(self.ztron.score)) {
    return;
  }

  if(isDefined(self.ztron.var_18952cd0c4349dba)) {
    roll = randomint(100);

    if(roll < self.ztron.var_18952cd0c4349dba) {
      params = spawnStruct();
      params.launchforce = (randomintrange(-10, 10), randomintrange(-10, 10), 400);
      namespace_bf36a39c10a995db::function_d0a061baefd87906(victim.origin + (0, 0, 100), 1, 20, undefined, params);
    }
  }

  var_8f179ea29aa3cb71 = function_a266f7130e789994();
  self.ztron.score.kills++;
  function_785f67d24e19bb27(score * var_8f179ea29aa3cb71, #"hash_fc1df321f42d397", victim);
}

function function_150981da65fbf8d0(score, gems, itemtype) {
  if(!isDefined(self.ztron.score)) {
    return;
  }

  var_8f179ea29aa3cb71 = function_a266f7130e789994();

  if(self.ztron.upgradeMask & 4294967296) {
    score += 25;
    gems *= 1.15;
  }

  if(itemtype == #"gem") {
    if(self.ztron.upgradeMask & 262144) {
      score += 50;
      gems *= 1.15;
    }
  }

  function_11408ef3c67aca20(itemtype);

  if(score > 0) {
    function_785f67d24e19bb27(score * var_8f179ea29aa3cb71, #"hash_fc1df321f42d397");
  }

  if(gems > 0) {
    self.ztron.score.var_64cdfcc4084f4731 += gems;
  }
}

function function_405ab62430552c9f() {
  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(6)) {
    return 10;
  }

  return 9;
}

function function_b986c55261cc358e() {
  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(5)) {
    return 10;
  }

  return 9;
}

function function_5bde26bff303d7bc() {
  if(namespace_8ab6993a2b4bab2::function_6fcf7828e56ddf78(4)) {
    return 10;
  }

  return 9;
}

function function_4f2852a8848fa4ce() {
  if(!isDefined(self.ztron.score)) {
    return 0;
  }

  return self.ztron.score.lives;
}

function function_4c3f7434cb35b077() {
  if(!isDefined(self.ztron.score)) {
    return 0;
  }

  return self.ztron.score.bombs;
}

function function_1612411349eb9a97() {
  if(!isDefined(self.ztron.score)) {
    return 0;
  }

  return self.ztron.score.var_59f1f1595961cbe;
}

function function_928d324dea557052(value, forced = 0) {
  if(value < 0) {
    value = 0;
  }

  if(value > function_405ab62430552c9f() && !forced) {
    value = function_405ab62430552c9f();
  }

  self.ztron.score.lives = value;
  function_9b1b2c15e3768d1f();
}

function function_936ed7d973a515bc() {
  var_71476f5d30adac56 = function_b986c55261cc358e();
  var_88d533527d6d836e = function_4c3f7434cb35b077();

  if(var_88d533527d6d836e < var_71476f5d30adac56) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_nuke");
    return;
  }

  var_d847365821279fd4 = function_5bde26bff303d7bc();
  var_99fbf19246dc51c = function_1612411349eb9a97();

  if(var_99fbf19246dc51c < var_d847365821279fd4) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd("ztron_boost");
    return;
  }

  if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && !isDefined(level.ztron.var_8a9067aa4cd65369)) {
    namespace_bf36a39c10a995db::function_d2dd7af394ebdbdd(randomint(100) > 50 ? "ztron_tank" : "ztron_helicopter");
    return;
  }

  namespace_5dacfe5e65973b06::function_8e1155bcebb3b7b3(750);
}

function function_1d7ca8001b3b1282(num = 1) {
  var_fa824244bf4477f = function_4f2852a8848fa4ce();
  maxlives = function_405ab62430552c9f();

  if(var_fa824244bf4477f == maxlives && num > 0) {
    function_936ed7d973a515bc();
    return;
  }

  function_928d324dea557052(var_fa824244bf4477f + num);
}

function function_9fa8b6a9b8f84ba2(var_8aca1c253147b53c) {
  assert(var_8aca1c253147b53c < level.ztron.var_e87c5db08e6ca300.size);
  return level.ztron.var_e87c5db08e6ca300[var_8aca1c253147b53c];
}

function function_eeef9f859a7ebd1() {
  params = {
    #count: self.ztron.score.points, #squadmemberindex: self.sessionuimemberindex
  };
  namespace_a9612201fa22447e::function_ee51f6fb7a9e1e40(params);
}

function function_4ea454cb6435a318() {
  params = {
    #count: function_a266f7130e789994(), #squadmemberindex: self.sessionuimemberindex
  };
  namespace_a9612201fa22447e::function_a412ceb9a2302a81(params);
}

function function_a266f7130e789994() {
  profilestart();
  var_8f179ea29aa3cb71 = self.ztron.score.var_8f179ea29aa3cb71;

  if(self.ztron.var_c516f6d55a2165b4) {
    profilestop();
    return var_8f179ea29aa3cb71;
  }

  if(isDefined(self.ztron.var_2ef5d1deee23fc89)) {
    profilestop();
    return var_8f179ea29aa3cb71;
  }

  if(self.ztron.vehicle) {
    profilestop();
    return var_8f179ea29aa3cb71;
  }

  if(self.ztron.var_a4c2f70bbc713f98 && namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && !level.ztron.var_74a3707334cfe144) {
    if(var_8f179ea29aa3cb71 < 4) {
      var_8f179ea29aa3cb71 = 4;
    }

    if(self.ztron.upgradeMask & 1048576) {
      if(var_8f179ea29aa3cb71 < 5) {
        var_8f179ea29aa3cb71 = 5;
      }
    }
  }

  profilestop();
  return var_8f179ea29aa3cb71;
}

function function_9b1b2c15e3768d1f() {
  params = {
    #count: self.ztron.score.lives, #squadmemberindex: self.sessionuimemberindex
  };
  namespace_a9612201fa22447e::function_cd73203f57d03da0(params);
}

function function_33efcadca04bd395() {
  params = {
    #count: self.ztron.score.var_3096d362994f4f2c, #squadmemberindex: self.sessionuimemberindex
  };
  namespace_a9612201fa22447e::function_62fb0213ded4c790(params);
}

function private function_edc4fe38f933ff8f(base, inc) {
  return minint(4294967295, base + inc) - base;
}

function function_785f67d24e19bb27(var_37b1d011a295d88, var_d63660df939aa45c, victim = undefined) {
  inc = function_edc4fe38f933ff8f(self.ztron.score.var_256625ef0a71943a, var_37b1d011a295d88);
  self.ztron.score.var_256625ef0a71943a += inc;
  gamescore::giveplayerscore(var_d63660df939aa45c, inc, victim);

  if(!level.ztron.var_ae731d68b2dededc && self.ztron.score.var_256625ef0a71943a > (self.ztron.highestscore ?? 0)) {
    if(!self isconnected()) {
      return;
    }

    self setclientomnvar("ui_ztron_is_highest_score", 1);
  }
}

function private function_11408ef3c67aca20(itemtype) {
  if(itemtype != #"gem") {
    return;
  }

  counter = self.pers["extrascore4"];
  counter++;
  stats::setextrascore4(counter);

  if(isDefined(level.ztron.var_ccad830a7a66e349)) {
    self[[level.ztron.var_ccad830a7a66e349]]();
  }
}

function private function_151e6e47b881e9e4() {
  self notify(#"hash_ce23c20d48fdbcc5");
  self endon(#"hash_ce23c20d48fdbcc5");
  level utility::flag_wait("StartGameTypeCallbackFinished");
  level.modifyunifiedpointscallback = &function_411cf7b68bf9d1c4;
}

function private function_411cf7b68bf9d1c4(points, event, player, objweapon, eventinfo) {
  return false;
}

function private function_480fd50de0dfa367() {
  self notify(#"hash_85edb1ebc60c4f4");
  self endon(#"hash_85edb1ebc60c4f4");
  level utility::flag_wait("StartGameTypeCallbackFinished");
  level.var_f49310927ee806e5 = &function_49f9bf4a58b06a39;
  level thread function_f7ec7e5871ecf000();
}

function private function_49f9bf4a58b06a39(player, type, xp) {
  return false;
}

function function_1274c7ff344280d8() {
  profilestart();

  if(self == level) {
    foreach(player in level.players) {
      player.ztron.var_a29b078042e8cf95 = 0;
      player.ztron.var_ac97b95694bb8caa = 0;
    }
  } else if(self.ztron) {
    self.ztron.var_a29b078042e8cf95 = 0;
    self.ztron.var_ac97b95694bb8caa = 0;
  }

  profilestop();
}

function function_e8dd6e3f448b65a() {
  profilestart();

  switch (level.players.size) {
    case 1:
      profilestop();
      return getdvarfloat(@ "hash_181cb687d97298b8", 1.9);
    case 2:
      profilestop();
      return getdvarfloat(@ "hash_dd8e1cbdeef7d14d", 1.9);
    case 3:
      profilestop();
      return getdvarfloat(@ "hash_b7e7a25e9db0ccdf", 1.9);
    case 4:
      profilestop();
      return getdvarfloat(@ "hash_db0b2116c2d2ecd8", 1.9);
    default:
      profilestop();
      return 0;
  }

  profilestop();
}

function function_9c413f7b3e5eebb8() {
  profilestart();
  xp = spawnStruct();
  xp.timexp = 0;
  xp.var_109a360d3070a93a = 0;

  if(self.ztron.var_a29b078042e8cf95 > 0) {
    xp.timexp = namespace_52aba2f352ef9408::function_48adcba773dadf31(self.ztron.var_a29b078042e8cf95);
  }

  if(self.ztron.var_ac97b95694bb8caa > 0) {
    xp.var_109a360d3070a93a = int(self.ztron.var_ac97b95694bb8caa + 0.5);
  }

  xp.scalar = function_e8dd6e3f448b65a();
  xp.timexp = int(xp.timexp * xp.scalar);
  xp.var_109a360d3070a93a = int(xp.var_109a360d3070a93a * xp.scalar);
  xp.var_8b4ad31227c8bfdf = xp.timexp + xp.var_109a360d3070a93a;
  profilestop();
  return xp;
}

function function_2b7590cd3349fd84() {
  return level.ztron.roundnumber >= 5;
}

function function_8b4ad31227c8bfdf(player) {
  profilestart();

  if(level.ztron.var_f771214e277c6775) {
    profilestop();
    return 0;
  }

  if(!isDefined(player) || !isDefined(player.ztron)) {
    profilestop();
    return 0;
  }

  if(isbot(player)) {
    profilestop();
    return 0;
  }

  if(!function_2b7590cd3349fd84()) {
    profilestop();
    return 0;
  }

  xp = player function_9c413f7b3e5eebb8();

  if(xp.var_8b4ad31227c8bfdf > 0) {
    namespace_9b1aa3bb57fcf203::debugmsg("XP Awarded To Player:" + player.name, 1);
    namespace_9b1aa3bb57fcf203::debugmsg("\t\tXP SCALAR:" + xp.scalar, 1);
    namespace_9b1aa3bb57fcf203::debugmsg("\t\tTimeXP Award:" + xp.timexp, 1);
    namespace_9b1aa3bb57fcf203::debugmsg("\t\tKillXP Award:" + xp.var_109a360d3070a93a, 1);
    namespace_9b1aa3bb57fcf203::debugmsg("\t\tTOTAL AWARD:" + xp.var_8b4ad31227c8bfdf, 1);
    player rank::giverankxp(#"hash_11ffbbd4edd61d45", xp.var_8b4ad31227c8bfdf, undefined, 0, 1, 1, undefined);
    logstring("XP Awarded To Player:" + player.name + " ztron_xp_award:" + xp.var_8b4ad31227c8bfdf);
  }

  if(player.ztron.var_a29b078042e8cf95 > 0) {
    namespace_9b1aa3bb57fcf203::debugmsg("Gum XP Awarded To Player:" + player.name + " Time Credit: " + player.ztron.var_a29b078042e8cf95, 1);
    namespace_5dacfe5e65973b06::function_9137f806254e5d71(player, player.ztron.var_a29b078042e8cf95);
    logstring("GobbleGum accumulator:" + player.name + " gg_time_award:" + player.ztron.var_a29b078042e8cf95);
  }

  player function_1274c7ff344280d8();
  player notify(#"hash_a6d43eb88e1be99b", {
    #xp: xp.var_8b4ad31227c8bfdf
  });
  profilestop();
  return xp.var_8b4ad31227c8bfdf;
}

function function_7cefb98972a39f08() {
  self notify(#"hash_db61d26ae892bdb8");
  self endon(#"hash_db61d26ae892bdb8");

  self endon(#"disconnect");
  level endon(#"ztron_game_is_over");
  idx = 0;
  self.ztron.var_166b1f233a929b39 = [];
  var_54b4ace97a719b19 = 0;
  var_8d3e44e9b43d06f1 = 0;

  for(i = 0; i < 60; i++) {
    self.ztron.var_166b1f233a929b39[i] = 0;
  }

  var_c51645f7da066786 = undefined;

  while(true) {
    result = utility::function_61754ffd8e0a4959(1, "<dev string:x24>");

    if(result["<dev string:x2d>"] == "<dev string:x24>") {
      if(isDefined(var_c51645f7da066786)) {
        assert(gettime() - var_c51645f7da066786 >= 1000, "<dev string:x35>");
      }

      self.ztron.var_166b1f233a929b39[var_54b4ace97a719b19] = result[0].xp;
      var_c51645f7da066786 = gettime();
      continue;
    }

    var_8d3e44e9b43d06f1++;

    if(var_8d3e44e9b43d06f1 >= 60) {
      var_8d3e44e9b43d06f1 = 0;
      var_54b4ace97a719b19 = (var_54b4ace97a719b19 + 1) % 60;
      self.ztron.var_166b1f233a929b39[var_54b4ace97a719b19] = 0;
    }
  }

}

function function_ec39c4ec5e5ffdca() {
  profilestart();

  if(!isDefined(self.ztron.var_166b1f233a929b39)) {
    profilestop();
    return 0;
  }

  total = 0;

  for(i = 0; i < 60; i++) {
    total += self.ztron.var_166b1f233a929b39[i];
  }

  profilestop();
  return total;

  profilestop();
  return 0;
}

function function_f7ec7e5871ecf000() {
  self notify(#"hash_3ad102b2892bd118");
  self endon(#"hash_3ad102b2892bd118");
  level endon(#"ztron_game_is_over");
  level function_1274c7ff344280d8();
  level.ztron.dev.var_c9eec3bd4fb84fe3 = 0;

  while(true) {
    wait 1;

    foreach(player in level.players) {
      if(!player.ztron) {
        continue;
      }

      player.ztron.var_6b50a3bcc20da07 = 0;
    }

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 1 && level utility::flag("ztron_round_spawning")) {
      if(utility::flag("ztron_round_paused") || level.hostmigrationtimer) {
        continue;
      }

      level.ztron.dev.var_c9eec3bd4fb84fe3++;

      foreach(player in level.players) {
        if(!player.ztron) {
          continue;
        }

        if(isalive(player) && !player.inlaststand && player.ztron.var_d0fa1c02675f0d94 < 10) {
          player.ztron.var_a29b078042e8cf95 += 1;

          player.ztron.var_6b50a3bcc20da07 = 1;
        }
      }

      continue;
    }

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 5 && level utility::flag("ztron_slayer_waves_spawning")) {
      level.ztron.dev.var_c9eec3bd4fb84fe3++;

      foreach(player in level.players) {
        if(!player.ztron) {
          continue;
        }

        if(isalive(player) && !player.inlaststand && player.ztron.var_d0fa1c02675f0d94 < 10) {
          player.ztron.var_a29b078042e8cf95 += 1;

          player.ztron.var_6b50a3bcc20da07 = 1;
        }
      }

      continue;
    }

    if(namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c() == 3 && level.ztron.var_8a9067aa4cd65369.var_c2e91bb8ce2d6df0) {
      level.ztron.dev.var_c9eec3bd4fb84fe3++;

      foreach(player in level.players) {
        if(!player.ztron) {
          continue;
        }

        if(isalive(player) && !player.inlaststand && player.ztron.var_d0fa1c02675f0d94 < 10) {
          player.ztron.var_a29b078042e8cf95 += 1;

          player.ztron.var_6b50a3bcc20da07 = 1;
        }
      }
    }
  }
}