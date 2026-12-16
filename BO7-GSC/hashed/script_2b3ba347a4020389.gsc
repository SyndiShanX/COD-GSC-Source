/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2b3ba347a4020389.gsc
**********************************************/

#using scripts\mp\chaff_debuff.gsc;
#using script_194f8050b4a6d3a1;
#using script_3c8ea7f78632414c;
#using script_40ba88e19d658263;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\common\equipment\haywire.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\entityheadicons;
#using scripts\mp\equipment;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;
#using scripts\mp\weapons;

#namespace namespace_d396195772576668;

function autoexec function_e82ff6d76bfb3968() {
  utility::flag_wait("equipment_initialized");
  weapons::registerusedcallback("equip_sensor_dart", &function_74a59cf1970322a3);
  weapons::function_345fed126ca0b41d("equip_sensor_dart", &function_c634b263a4576efd);
  level callback::add(#"player_laststand", &function_def1e1d24ede9b70);
}

function function_74a59cf1970322a3(grenade) {
  grenade endon(#"death");
  self endon(#"disconnect");
  level endon(#"game_ended");
  grenade ent_manager::registerspawn(1, &function_f6cbad9d3054830c);
  grenade waittill(#"missile_stuck", stuckto);
  ref = equipment_mp::function_fdc4a655fbde0dec(grenade.weapon_name);
  tableinfo = weapon::getequipmenttableinfo(ref);
  grenade.bundle = tableinfo.bundle;

  if(isPlayer(stuckto)) {
    grenade.owner weapons::grenadestuckto(grenade, stuckto);
    grenade thread function_91f51d8b9b1ad314(stuckto);
  }

  if(isent(stuckto) && stuckto ismovingplatform()) {
    grenade linkTo(stuckto);
  }

  grenade.owner = self;
  grenade setentityowner(self);
  grenade setotherent(self);
  grenade setnodeploy(1);

  if(!isDefined(self.var_f10bd2952829bace)) {
    self.var_f10bd2952829bace = [];
  }

  self.var_f10bd2952829bace[self.var_f10bd2952829bace.size] = grenade;
  grenade setscriptablepartstate(#"plant", #"active", 0);
  weapons::onequipmentplanted(grenade, "equip_sensor_dart", &function_f6cbad9d3054830c, grenade.bundle.var_92de6d54d7cc5d46);
  level thread weapons::monitordisownedequipment(self, grenade);
  grenade sentientpoolmanager::registersentient("Tactical_Static", self);
  grenade function_23931feaa58120cf();
  maxhealth = function_26a776efa38ab276(self);
  grenade thread damage::monitordamage(maxhealth, "hitequip", &function_85c846032ccd4d33, &function_935b0a786f3107fd, 0);
  var_32745f1dee3c9ef3 = 0;

  if(isDefined(self.perks["specialty_uav_buff"])) {
    var_32745f1dee3c9ef3 = 1;
  }

  grenade thread function_6c7246fbad444eea(var_32745f1dee3c9ef3);
  grenade thread function_c10485336f303b24(var_32745f1dee3c9ef3);

  if(grenade.bundle.var_7c4fec31c99e999c) {
    grenade.headicon = entityheadicons::setheadicon_equipment(grenade);
    grenade game_utility::questcircle_create("radarCircleNeutralWhite", grenade.origin, grenade.bundle.var_5984067d11526920);
    grenade.minimapicon = grenade objidpoolmanager::createobjective_hidden("saw_ui_icon_map_sensor_dart", 1, 0);
    objidpoolmanager::function_373aaf492aabde6f(grenade.minimapicon, 255, 255, 255, 1);
    squad = teams::function_72b89edf6b47c40a(self);

    foreach(player in squad.players) {
      grenade game_utility::questcircle_showtoplayer(player);
      objidpoolmanager::objective_playermask_addshowplayer(grenade.minimapicon, player);
    }
  }

  grenade function_74c2d83bcbc5f6d1();
}

function function_91f51d8b9b1ad314(player) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  player waittill(#"death_or_disconnect");
  self unlink();
}

function function_74c2d83bcbc5f6d1() {
  if(isDefined(self.owner) && level.tier1modeenabled) {
    self.owner player::showminimap();
  }

  self setscriptablepartstate("pulse", "active", 0);
  self notify(#"hash_46a96c1f1fcf30d5");
}

function function_7a37db2d5cb4875a() {
  if(isDefined(self.owner) && level.tier1modeenabled) {
    self.owner player::hideminimap();
  }

  self setscriptablepartstate("pulse", "neutral", 0);
  self notify(#"hash_2893a2c323e0beb0");
}

function function_6c7246fbad444eea(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"hash_46a96c1f1fcf30d5");
    thread function_c07ea3b80066d078(var_32745f1dee3c9ef3);
  }
}

function function_c07ea3b80066d078(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  self endon(#"hash_2893a2c323e0beb0");
  level endon(#"game_ended");
  wait 0.5;
  sweepinterval = self.bundle.var_60b87640f2d09ccb ?? 2;
  radarradius = self.bundle.var_5984067d11526920 ?? 650;
  var_9e9471f9b493b3b7 = self.bundle.var_fc0e1e2512a9b787 ?? 1;
  var_ee045b40336757c7 = int(var_9e9471f9b493b3b7 * 1000);
  radarradius = int(radarradius * (level.var_2ab3ff8456131beb ?? 1));
  self.radarradius = radarradius;

  while(true) {
    if(self.chaffstunned || self.var_d3130663423ace4b) {
      wait sweepinterval;
      continue;
    }

    if(isbrgamemode()) {
      uav_bigmap::function_c0b3b2a1f1e2ac5e(self.owner.team, self.origin, radarradius, sweepinterval + 0.05);
    }

    if(level.teambased) {
      players = teams::getteamdata(self.owner.team, "players");

      foreach(player in players) {
        player.var_89d5b25e223871b1 = gettime();
        player.var_941af7a9a019e6f6 = gettime() + var_ee045b40336757c7;
        player.var_6b4d649a95f249ce = radarradius;
        player.var_c6cfbc6158d5d71a = self.origin;
      }

      triggerportableradarpingteam(self.origin, self.owner.team, radarradius, var_ee045b40336757c7);
      level notify(#"hash_a933076aaaf7d216", self.origin, self.owner.team, radarradius, var_ee045b40336757c7);
    } else {
      self.owner.var_89d5b25e223871b1 = gettime();
      self.owner.var_941af7a9a019e6f6 = gettime() + var_ee045b40336757c7;
      self.owner.var_6b4d649a95f249ce = radarradius;
      self.owner.var_c6cfbc6158d5d71a = self.origin;
      triggerportableradarping(self.origin, self.owner, radarradius, var_ee045b40336757c7);
      level notify(#"hash_bee82b6419665d82", self.origin, self.owner, radarradius, var_ee045b40336757c7);
    }

    wait sweepinterval;
  }
}

function function_c10485336f303b24(var_32745f1dee3c9ef3) {
  self endon(#"death");
  self endon(#"destroyed");
  level endon(#"game_ended");
  waittime = self.bundle.var_32c5e41662bd4cb5 ?? 20;

  if(var_32745f1dee3c9ef3) {
    waittime *= level.var_1099f076e66a8a09 ?? 1;
  }

  wait waittime;
  function_f6cbad9d3054830c();
}

function function_f6cbad9d3054830c(data) {
  hasattacker = 0;

  if(isDefined(data) && isDefined(data.attacker)) {
    hasattacker = 1;
    function_e0f643eb4081243(data.attacker);
  }

  if(self.headicon) {
    entityheadicons::setheadicon_deleteicon(self.headicon);
    self.headicon = undefined;
  }

  if(self.minimapicon) {
    utility::callsharedfunc(#"game", #"returnobjectiveid", self.minimapicon);
    self.minimapicon = undefined;
  }

  game_utility::questcircle_delete();
  thread function_c634b263a4576efd(hasattacker);
  self setscriptablepartstate("destroy", "active", 0);
  self notify(#"destroyed");
}

function function_c634b263a4576efd(wasdestroyed) {
  self endon(#"death");
  utility::callsharedfunc(#"jamming_system", #"hash_216d35a250cd860", self);
  self.exploding = 1;
  function_7a37db2d5cb4875a();

  if(isDefined(self.owner)) {
    self.owner weapons::removeequip(self);
  }

  wait self.bundle.var_80c1b3e85d780034 ?? 2;
  ent_manager::deregisterspawn();

  if(isDefined(self)) {
    self delete();
  }
}

function function_935b0a786f3107fd(data) {
  attacker = data.attacker;
  objweapon = data.objweapon;
  type = data.meansofdeath;
  damage = data.damage;
  modifieddamage = damage;
  modifieddamage = utility::handlemeleedamage(objweapon, type, modifieddamage);
  modifieddamage = damage::handleapdamage(objweapon, type, modifieddamage, attacker);
  weapons::equipmenthit(self.owner, attacker, objweapon, type);
  return modifieddamage;
}

function function_85c846032ccd4d33(data) {
  attacker = data.attacker;

  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }

  function_f6cbad9d3054830c(data);
}

function function_e0f643eb4081243(attacker) {
  if(player_utility::playersareenemies(self.owner, attacker)) {
    attacker thread points::doscoreevent(#"destroyed_equipment");
  }
}

function function_26a776efa38ab276(bundle, player) {
  maxhealth = bundle.var_df3c41513621e968 ?? 75;
  var_780303e63ea9cec8 = isDefined(self.perks["specialty_rugged_eqp"]);
  var_8f58714f0a43f5f4 = isDefined(self.perks["specialty_mod_health_max"]);

  if(var_780303e63ea9cec8 || var_8f58714f0a43f5f4) {
    maxhealth = bundle.var_2f1c5a868351ca93 ?? 150;
  }

  return maxhealth;
}

function function_23931feaa58120cf() {
  emp_debuff::set_apply_emp_callback(&function_9192c9ace310dd5b);
  haywire::function_7f69a1eb3d590f76(&function_972d632fa3af3b2a);
  haywire::function_d7496c23fe4085d4(&function_56490af86230b5d9);

  if(level.killstreak_emp_initialized) {
    self.ksempapplycallback = &function_a62c2f2634f6ee80;
  }

  if(level.killstreak_emp_initialized) {
    self.ksempclearcallback = &function_c25bb499a2a2444f;
  }

  chaff_debuff::function_3860212a5ec36b56(&function_41714d4b363562cf);
  chaff_debuff::function_324dd42a2703bc25(&function_e22cfedc39ad8fe4);
  utility::callsharedfunc(#"jamming_system", #"hash_b99e77a93a09b9d5", self, &function_497e0d525a03652a, &function_bcbef45dbcb09bdc);
}

function function_a62c2f2634f6ee80(data) {
  data.victim setscriptablepartstate("empd", "active", 0);
  data.victim function_7a37db2d5cb4875a();
}

function function_c25bb499a2a2444f(data) {
  data.victim setscriptablepartstate("empd", "neutral", 0);
  data.victim function_74c2d83bcbc5f6d1();
}

function function_9192c9ace310dd5b(data) {
  data.victim endon(#"destroyed");
  function_a62c2f2634f6ee80(data);
  wait self.bundle.var_3c728d9437c00f65 ?? 6;
  function_c25bb499a2a2444f(data);
}

function function_972d632fa3af3b2a(data) {
  function_a62c2f2634f6ee80(data);

  if(!data.victim.ishaywire) {
    data.victim.ishaywire = 1;
  }
}

function function_56490af86230b5d9(data) {
  function_c25bb499a2a2444f(data);

  if(data.victim.ishaywire) {
    data.victim.ishaywire = undefined;
  }
}

function function_41714d4b363562cf() {
  self setscriptablepartstate("empd", "active", 0);
  self.chaffstunned = 1;
}

function function_e22cfedc39ad8fe4() {
  self setscriptablepartstate("empd", "neutral", 0);
  self.chaffstunned = 0;
}

function function_497e0d525a03652a(grenade) {
  grenade setscriptablepartstate("empd", "active", 0);
  grenade.var_d3130663423ace4b = 1;
}

function function_bcbef45dbcb09bdc(grenade) {
  grenade setscriptablepartstate("empd", "neutral", 0);
  grenade.var_d3130663423ace4b = undefined;
}

function private function_def1e1d24ede9b70(params) {
  attacker = params.attacker;
  victim = params.victim;

  if(!isPlayer(attacker)) {
    return;
  }

  if(!player_utility::playersareenemies(attacker, victim)) {
    return;
  }

  if(!attacker.var_f10bd2952829bace) {
    return;
  }

  attacker.var_f10bd2952829bace = function_5713d46873b29625(attacker.var_f10bd2952829bace);

  foreach(SensorDart in attacker.var_f10bd2952829bace) {
    if(SensorDart.chaffstunned || SensorDart.var_d3130663423ace4b) {
      continue;
    }

    if(utility::ispointinsidecircle(victim.origin, SensorDart.origin, SensorDart.radarradius)) {
      attacker.var_47f09ec55dfe6150 = 1;
      break;
    }
  }
}