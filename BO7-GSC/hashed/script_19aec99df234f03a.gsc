/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19aec99df234f03a.gsc
**********************************************/

#using script_2b51dca51198db31;
#using script_2ca476d6cde2b048;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_5ad24b30e5045cbe;
#using script_762e73cd6088bff;
#using scripts\common\callbacks;
#using scripts\common\values;
#using scripts\mp\equipment;
#using scripts\mp\gametypes\common;
#using scripts\mp\hostmigration;
#using scripts\mp\playerhealth;
#using scripts\mp\weapons;

#namespace namespace_69e3a436b5d8370e;

function autoexec init() {
  if(!isDefined(level.gametypebundle.awardtiers)) {
    return;
  }

  callback::add(#"player_death", &onplayerkilled);
  level callback::add(#"loadout_given", &function_b71e69052a2c558a);

  if(!level.gametypebundle.var_1f4f2f825cbf7b44) {
    callback::add(#"player_spawned", &function_56546ec688c7da7f);
  }

  if(level.gametypebundle.var_cf50e7dd871bfe66 || level.gametypebundle.var_1f4f2f825cbf7b44) {
    callback::add(#"player_spawned", &onplayerspawned);
  }
}

function function_65899efd82f98479(var_41485dae5daaf06f) {
  if(!isDefined(var_41485dae5daaf06f)) {
    return;
  }

  function_323d8c9159939a6d(function_f02c63b99c9614c9(level.gametypebundle.awardtiers, var_41485dae5daaf06f) + 1);

  foreach(tier in var_41485dae5daaf06f.var_9bc5fa0f0aa30f45) {
    switch (tier.awardtype) {
      case #"movespeed":
        if(weapons::function_1a21795a419517d7()) {
          common::function_a0f5c85d465c5f0a("awardTier_superSpeed", float(tier.award) - 1);
        } else {
          weapons::addextramovespeed("awardTier_superSpeed", float(tier.award) - 1);
        }

        weapons::updatemovespeedscale();
        break;
      case #"perk":
        if(!isDefined(self.perks[tier.award])) {
          if(!isDefined(self.var_1da6e93b56206c6b)) {
            self.var_1da6e93b56206c6b = [];
          }

          self.var_1da6e93b56206c6b[self.var_1da6e93b56206c6b.size] = tier.award;
          perk::giveperk(tier.award);
        }

        if(!isDefined(self.var_14069be3be1a38be)) {
          self.var_14069be3be1a38be = [];
        }

        self.var_14069be3be1a38be[self.var_14069be3be1a38be.size] = tier.award;
        break;
      case #"explosionupgrade":
        self.var_69961061b3c77c74 = 1;
        break;
      case #"hash_9dde49d9ed7c681a":
        self.var_1204652ea34834f5 = float(tier.award);

        if(!callback::exists(#"hash_2346898712859996", &function_9687aff95cd24bf8)) {
          callback::add(#"hash_2346898712859996", &function_9687aff95cd24bf8);
        }

        break;
      case #"headshotdamage":
        self.var_d222e580804b1a07 = float(tier.award);

        if(!callback::exists(#"hash_2346898712859996", &function_ac413576e0cc913e)) {
          callback::add(#"hash_2346898712859996", &function_ac413576e0cc913e);
        }

        break;
      case #"hash_2190015c8a8134fd":
        self.var_9344a898a306ef7e = int((getmatchrulesdata("commonOption", "maxHealth") ?? 100) * float(tier.award));
        function_3ff6d02d138102ed(self.var_9344a898a306ef7e, 0, 1);
        break;
      case #"bonus":
      case #"streak":
        switch (tier.award) {
          case #"hash_148304198d02afc0":
            self.var_f05cfcce888230bd = 1;
            thread function_e794e8af7dca7970();
            break;
          case #"hash_5f054fa72e77b8dd":
            function_c02cfe79326d8f08();
            break;
          case #"hash_c2c5f76f15752ab6":
            self.var_208c55191cf6f7ab = 1;
            break;
          case #"hash_c6cc2bcd30793645":
            self.point_scalar = 2;
            break;
          case #"hash_fa6f637d8391884":
            self.var_97fdb3fabafcbe7b = 1;
          default:
            break;
        }

        break;
      case #"scoremultiplier":
        self.point_scalar = float(tier.award);
        break;
      case #"hash_a916ca8427ae4624":
        self.var_4be23eb8a4efd9a = float(tier.award);
        break;
      case #"hash_8e03401d34e9afc3":
        assert(isDefined(self.perks["<dev string:x24>"]), "<dev string:x43>");
        val::set(#"hash_cc76deea07192667", "field_upgrade_recharge_mult", float(tier.award));
        break;
      default:
        break;
    }
  }

  if(var_41485dae5daaf06f.var_5379ee530d68241f) {
    thread points::doscoreevent(var_41485dae5daaf06f.var_5379ee530d68241f);
  }
}

function function_70ef60e541542fcb(var_41485dae5daaf06f, var_15e3c4703d170dba) {
  if(!isDefined(var_41485dae5daaf06f)) {
    return;
  }

  if(!var_15e3c4703d170dba) {
    function_323d8c9159939a6d(function_f02c63b99c9614c9(level.gametypebundle.awardtiers, var_41485dae5daaf06f) + 1, 1);
  }

  foreach(tier in var_41485dae5daaf06f.var_9bc5fa0f0aa30f45) {
    switch (tier.awardtype) {
      case #"movespeed":
        if(weapons::function_1a21795a419517d7()) {
          if(common::function_8ff835bf23198a0("awardTier_superSpeed")) {
            common::function_d85a92c557ea5a52("awardTier_superSpeed");
            weapons::updatemovespeedscale();
          }
        } else if(self.var_2d0e74f429afe5a0["awardTier_superSpeed"]) {
          weapons::removeextramovespeed("awardTier_superSpeed");
          weapons::updatemovespeedscale();
        }

        break;
      case #"perk":
        if(self.var_1da6e93b56206c6b && arraycontains(self.var_1da6e93b56206c6b, tier.award)) {
          perk::removeperk(tier.award);
          self.var_1da6e93b56206c6b = arrayremove(self.var_1da6e93b56206c6b, tier.award);
        }

        if(self.var_14069be3be1a38be && arraycontains(self.var_14069be3be1a38be, tier.award)) {
          self.var_14069be3be1a38be = arrayremove(self.var_14069be3be1a38be, tier.award);
        }

        break;
      case #"hash_8e03401d34e9afc3":
        val::reset(#"hash_cc76deea07192667", "field_upgrade_recharge_mult");
        break;
      case #"explosionupgrade":
        self.var_69961061b3c77c74 = 0;
        break;
      case #"hash_9dde49d9ed7c681a":
        self.var_1204652ea34834f5 = undefined;
        break;
      case #"headshotdamage":
        self.var_d222e580804b1a07 = undefined;
        break;
      case #"hash_2190015c8a8134fd":
        self.var_9344a898a306ef7e = undefined;
        function_3ff6d02d138102ed(int(getmatchrulesdata("commonOption", "maxHealth") ?? 100), 0, 1);
        break;
      case #"bonus":
      case #"streak":
        switch (tier.award) {
          case #"hash_148304198d02afc0":
            function_c028ded81ecb10ae();
            break;
          case #"hash_5f054fa72e77b8dd":
            function_95879cdb573e66aa();
            break;
          case #"hash_c2c5f76f15752ab6":
            self.var_208c55191cf6f7ab = undefined;
            break;
          case #"hash_c6cc2bcd30793645":
            self.point_scalar = undefined;
            break;
          case #"hash_fa6f637d8391884":
            self.var_97fdb3fabafcbe7b = undefined;
          default:
            break;
        }

        break;
      case #"scoremultiplier":
        self.point_scalar = undefined;
        break;
      case #"hash_a916ca8427ae4624":
        self.var_4be23eb8a4efd9a = undefined;
        break;
      default:
        break;
    }
  }
}

function function_8af42f15cd41334c() {
  return self.var_37de20ad419f177c ?? 0;
}

function function_5522ec1a2a1200a5(points, var_f67d3cf06e989539) {
  if(isPlayer(self)) {
    if(!isDefined(self.var_37de20ad419f177c)) {
      self.var_37de20ad419f177c = 0;
    }

    self.var_37de20ad419f177c += points;
    self.var_37de20ad419f177c = max(self.var_37de20ad419f177c, 0);

    if(!var_f67d3cf06e989539) {
      if(points > 0) {
        function_8546ae6d0ed43195();
        return;
      }

      if(points < 0) {
        function_5a505b4c7944bceb();
      }
    }
  }
}

function function_5f06be4b62682c68(points, var_f67d3cf06e989539) {
  if(isPlayer(self)) {
    var_b63729b3283e6448 = self.var_37de20ad419f177c;
    self.var_37de20ad419f177c = points;

    if(!var_f67d3cf06e989539) {
      if(points > var_b63729b3283e6448) {
        function_8546ae6d0ed43195();
        return;
      }

      if(points < var_b63729b3283e6448) {
        function_5a505b4c7944bceb();
      }
    }
  }
}

function function_8546ae6d0ed43195() {
  if(!isDefined(self.var_9cd43ec0c071ae60)) {
    self.var_9cd43ec0c071ae60 = -1;
  }

  var_6fc2ce0f19ab75c = self.var_9cd43ec0c071ae60;

  if(level.gametypebundle.var_d9fd1646a89656d1) {
    awardtiers = level.gametypebundle.awardtiers;

    for(i = var_6fc2ce0f19ab75c + 1; i < awardtiers.size; i++) {
      var_41485dae5daaf06f = awardtiers[i];

      if(self.var_37de20ad419f177c >= var_41485dae5daaf06f.var_6def204eaad76713) {
        function_65899efd82f98479(var_41485dae5daaf06f);
        self.var_9cd43ec0c071ae60 = i;
        continue;
      }

      break;
    }
  } else {
    newscore = int(self.var_37de20ad419f177c) - 1;

    for(i = var_6fc2ce0f19ab75c + 1; i <= newscore; i++) {
      if(i >= 0 && i < level.gametypebundle.awardtiers.size) {
        var_41485dae5daaf06f = level.gametypebundle.awardtiers[i];
        function_65899efd82f98479(var_41485dae5daaf06f);
      }
    }

    self.var_9cd43ec0c071ae60 = newscore;
  }

  if(var_6fc2ce0f19ab75c < self.var_9cd43ec0c071ae60) {
    function_b2bd3b81e915886d(level.gametypebundle.awardtiers[self.var_9cd43ec0c071ae60]);
  }
}

function function_5a505b4c7944bceb() {
  if(!isDefined(self.var_9cd43ec0c071ae60)) {
    self.var_9cd43ec0c071ae60 = -1;
  }

  if(level.gametypebundle.var_d9fd1646a89656d1) {
    awardtiers = level.gametypebundle.awardtiers;

    for(i = self.var_9cd43ec0c071ae60; i >= 0; i--) {
      var_41485dae5daaf06f = awardtiers[i];

      if(self.var_37de20ad419f177c < var_41485dae5daaf06f.var_6def204eaad76713) {
        function_70ef60e541542fcb(var_41485dae5daaf06f);
        self.var_9cd43ec0c071ae60 = i - 1;
        continue;
      }

      break;
    }

    return;
  }

  newscore = int(self.var_37de20ad419f177c) - 1;

  for(i = self.var_9cd43ec0c071ae60; i > newscore; i--) {
    if(i >= 0 && i < level.gametypebundle.awardtiers.size) {
      var_41485dae5daaf06f = level.gametypebundle.awardtiers[i];
      function_70ef60e541542fcb(var_41485dae5daaf06f);
    }
  }

  self.var_9cd43ec0c071ae60 = newscore;
}

function function_c6facc0238baaa44() {
  return self.var_9cd43ec0c071ae60 ?? -1;
}

function function_56546ec688c7da7f(params) {
  function_66186e21ab56457c();
}

function onplayerspawned(params) {
  player = params.player;

  if(level.gametypebundle.var_cf50e7dd871bfe66 && !level.gametypebundle.var_1f4f2f825cbf7b44) {
    player.var_37de20ad419f177c = 0;
  }

  if(level.gametypebundle.var_1f4f2f825cbf7b44) {
    if(isDefined(player.var_9344a898a306ef7e)) {
      player function_72188f419f5936d7(params);
    }

    foreach(perk in player.var_14069be3be1a38be) {
      if(!isDefined(player.perks[perk])) {
        if(!isDefined(player.var_1da6e93b56206c6b)) {
          player.var_1da6e93b56206c6b = [];
        }

        player.var_1da6e93b56206c6b[player.var_1da6e93b56206c6b.size] = perk;
        player perk::giveperk(perk);
      }
    }
  }
}

function onplayerkilled(params) {
  victim = params.victim;
  attacker = params.attacker;
  victim.var_1da6e93b56206c6b = undefined;

  if(attacker.var_97fdb3fabafcbe7b) {
    primaryequipment = attacker equipment_mp::getcurrentequipment("primary");
    secondaryequipment = attacker equipment_mp::getcurrentequipment("secondary");
    var_64475d2b78c272c3 = function_5713d46873b29625([primaryequipment, secondaryequipment]);

    foreach(equipment in var_64475d2b78c272c3) {
      var_f0a78fa090433bda = attacker equipment_mp::getequipmentmaxammo(equipment);
      attacker equipment_mp::incrementequipmentammo(equipment, var_f0a78fa090433bda);
    }
  }

  if(!level.gametypebundle.var_1f4f2f825cbf7b44) {
    victim.var_37de20ad419f177c = 0;
    victim function_5a505b4c7944bceb();
    victim.var_14069be3be1a38be = undefined;

    if(victim.var_9344a898a306ef7e) {
      function_458430b2b3789346();
    }

    if(callback::exists(#"hash_2346898712859996", &function_9687aff95cd24bf8, undefined, 1)) {
      callback::remove(#"hash_2346898712859996", &function_9687aff95cd24bf8);
    }

    if(callback::exists(#"hash_2346898712859996", &function_ac413576e0cc913e, undefined, 1)) {
      callback::remove(#"hash_2346898712859996", &function_ac413576e0cc913e);
    }
  }

  if(level.gametypebundle.var_cf50e7dd871bfe66) {
    function_8a76ec330862ccd3(attacker, victim);
  }
}

function private function_b71e69052a2c558a(params) {
  if(self.var_1da6e93b56206c6b) {
    foreach(perk in self.loadoutperks) {
      if(arraycontains(self.var_1da6e93b56206c6b, perk)) {
        self.var_1da6e93b56206c6b = arrayremove(self.var_1da6e93b56206c6b, perk);
      }
    }
  }

  foreach(perk in self.var_14069be3be1a38be) {
    if(!isDefined(self.perks[perk])) {
      if(!isDefined(self.var_1da6e93b56206c6b)) {
        self.var_1da6e93b56206c6b = [];
      }

      self.var_1da6e93b56206c6b[self.var_1da6e93b56206c6b.size] = perk;
      perk::giveperk(perk);
    }
  }
}

function function_8a76ec330862ccd3(attacker, victim) {
  if(player::isreallyalive(attacker)) {
    attacker function_5522ec1a2a1200a5(1);
  }

  if(isDefined(victim) && isDefined(victim.attackers) && !isDefined(level.assists_disabled) && level.gamemodebundle.var_2fc669d4ccb1f63e) {
    foreach(player in victim.attackers) {
      if(!isDefined(damage::_validateattacker(player))) {
        continue;
      }

      if(player == attacker) {
        continue;
      }

      if(victim == player) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      player function_5522ec1a2a1200a5(1);
    }
  }
}

function function_c02cfe79326d8f08() {
  setDvar(@ "hash_b9e0a0a687cd9e51", 1);
  self allowdoublejump(1);
  thread function_d36a166cc0a75141();
}

function function_d36a166cc0a75141() {
  self notify(#"hash_aed26a100812ec7b");
  self endon(#"hash_aed26a100812ec7b");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b48324e17e8e3395");
  var_556ab02d13f6aa82 = level.gametypebundle.var_a13ed56b1453e9db;

  if(!var_556ab02d13f6aa82 || !var_556ab02d13f6aa82.part || !var_556ab02d13f6aa82.state || !self getscriptablehaspart(var_556ab02d13f6aa82.part)) {
    return;
  }

  while(true) {
    self waittill(#"doubleJumpBegin");
    self setscriptablepartstate(var_556ab02d13f6aa82.part, var_556ab02d13f6aa82.state, 0);
  }
}

function function_95879cdb573e66aa() {
  self notify(#"hash_b48324e17e8e3395");
  self allowdoublejump(0);
}

function function_e794e8af7dca7970() {
  self notify(#"hash_27838d3926885278");
  self endon(#"hash_27838d3926885278");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_6b336a8fda716b6d");

  while(true) {
    uav::function_2701d7fa650db090();
    level waittill(#"uav_update");
  }
}

function function_d7ebd1a661a4248f(waittime) {
  self notify(#"hash_6c02cd2c865673d7");
  self endon(#"hash_6c02cd2c865673d7");
  level endon(#"game_ended");
  self endon(#"hash_a3af958e5be0c03c");
  self endon(#"death_or_disconnect");

  while(waittime > 0) {
    hostmigration::waitlongdurationwithgameendtimeupdate(1);
    waittime--;
  }

  self notify(#"hash_6b336a8fda716b6d");
  self.skipuavupdate = undefined;
  level notify(#"uav_update");
}

function function_9687aff95cd24bf8(params) {
  attacker = params.eattacker;
  victim = params.victim;
  meansofdeath = params.smeansofdeath;
  damage = params.idamage;

  if(!isDefined(attacker) || !isDefined(victim) || !isDefined(meansofdeath) || !isDefined(attacker.var_1204652ea34834f5)) {
    return;
  }

  if(attacker == victim || level.teambased && attacker.team == victim.team) {
    return;
  }

  if(meansofdeath == "MOD_MELEE") {
    damage *= attacker.var_1204652ea34834f5;
  }

  params.idamage = damage;
}

function function_ac413576e0cc913e(params) {
  attacker = params.eattacker;
  victim = params.victim;
  meansofdeath = params.smeansofdeath;
  damage = params.idamage;
  hitlocation = params.shitloc;

  if(!isDefined(attacker) || !isDefined(victim) || !isDefined(meansofdeath) || !isDefined(attacker.var_d222e580804b1a07)) {
    return;
  }

  if(attacker == victim || level.teambased && attacker.team == victim.team) {
    return;
  }

  if(meansofdeath == "MOD_HEAD_SHOT" || damage_utility::isheadshot(hitlocation, meansofdeath, attacker)) {
    damage *= attacker.var_d222e580804b1a07;
  }

  params.idamage = damage;
}

function function_72188f419f5936d7(spawndata) {
  function_3ff6d02d138102ed(self.var_9344a898a306ef7e, 1, 0);
}

function function_3ff6d02d138102ed(newmaxhealth, var_8d6017cd69685ec9, var_70c62121e2602256) {
  if(self.health >= newmaxhealth) {
    self.health = newmaxhealth;
  }

  self.maxhealth = newmaxhealth;

  if(var_8d6017cd69685ec9) {
    self.health = newmaxhealth;
    return;
  }

  if(var_70c62121e2602256) {
    playerhealth::forcehealthregen(self, 0);
  }
}

function function_458430b2b3789346() {
  function_3ff6d02d138102ed(int(getmatchrulesdata("commonOption", "maxHealth") ?? 100), 0, 0);
}

function private function_9bddf3ff7af12647(a, b) {
  if(!a.var_b24ae3b77ec195fa && !b.var_b24ae3b77ec195fa) {
    return (a.tier < b.tier);
  } else if(a.var_b24ae3b77ec195fa && b.var_b24ae3b77ec195fa) {
    return (a.tier > b.tier);
  }

  return !a.var_b24ae3b77ec195fa;
}

function private function_9668fefaa401cadd(a, b) {
  if(!a.var_b24ae3b77ec195fa && !b.var_b24ae3b77ec195fa) {
    return (a.index < b.index);
  } else if(a.var_b24ae3b77ec195fa && b.var_b24ae3b77ec195fa) {
    return (a.index > b.index);
  }

  return !a.var_b24ae3b77ec195fa;
}

function function_323d8c9159939a6d(tier, var_b24ae3b77ec195fa) {
  var_5f0c4930a4909a71 = spawnStruct();
  var_5f0c4930a4909a71.tier = tier;
  var_5f0c4930a4909a71.var_b24ae3b77ec195fa = var_b24ae3b77ec195fa ?? 0;
  var_5f0c4930a4909a71.index = self.var_eef81eac982815ac.size;

  if(!isDefined(self.var_eef81eac982815ac)) {
    self.var_eef81eac982815ac = [];
  }

  self.var_eef81eac982815ac[self.var_eef81eac982815ac.size] = var_5f0c4930a4909a71;

  if(!self.var_3395a74e71f61c87) {
    thread function_78cd11baa5e4d679();
  }
}

function private function_78cd11baa5e4d679() {
  self notify(#"hash_7152a792a91725d0");
  self endon(#"hash_7152a792a91725d0");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_3c140b2edf2fd110");
  self.var_3395a74e71f61c87 = 1;
  wait 0.5;
  function_7a8797a6f7231f23();

  while(self.var_eef81eac982815ac.size > 0) {
    self setclientomnvar(self.var_eef81eac982815ac[0].var_b24ae3b77ec195fa ? "ui_bonus_remove_tier" : "ui_bonus_tier", self.var_eef81eac982815ac[0].tier);
    self.var_eef81eac982815ac[0] = undefined;
    function_cdc669dbc8ea2101(self.var_eef81eac982815ac);
    wait 0.5;
    function_7a8797a6f7231f23();
  }

  self.var_3395a74e71f61c87 = 0;
}

function function_66186e21ab56457c() {
  self notify(#"hash_3c140b2edf2fd110");
  self.var_3395a74e71f61c87 = 0;
  self setclientomnvar("ui_bonus_tier", 0);
}

function private function_7a8797a6f7231f23() {
  self setclientomnvar("ui_bonus_tier", -1);
  self setclientomnvar("ui_bonus_remove_tier", -1);
}

function private function_c028ded81ecb10ae() {
  self.var_f05cfcce888230bd = 0;
  self.skipuavupdate = undefined;
  self notify(#"hash_6b336a8fda716b6d");
}

function function_b2bd3b81e915886d(var_41485dae5daaf06f) {
  alias = var_41485dae5daaf06f.var_8892001be2e1b678;

  if(alias) {
    self playlocalsound(alias);
  }
}