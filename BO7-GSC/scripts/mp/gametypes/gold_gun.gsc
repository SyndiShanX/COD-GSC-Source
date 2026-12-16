/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\gold_gun.gsc
*********************************************/

#using script_2bf5529af94c9a0;
#using script_2ca476d6cde2b048;
#using scripts\common\utility;
#using scripts\mp\bots\bots_loadout;
#using scripts\mp\class;
#using scripts\mp\flags;
#using scripts\mp\hud_message;

#namespace gold_gun;

function private autoexec init() {
  level.var_2d26813259dde738 = &gold_gun_main;
  level.var_dba053ed1cfdefa0 = &gold_gun_init;
}

function private gold_gun_main() {
  level.allowclasschoicefunc = &function_a14acb9a81ff297e;
  level.bypassclasschoicefunc = &function_4a4e2cac4cf424b6;
  level.onplayerkilled = &function_245a1e76a60544c6;
  function_13a5a7a33ae8cd01();
}

function gold_gun_init() {
  level thread uav::function_bb7953c7f773188e(5);
  flags::gameflagwait("prematch_done");
  function_6cfaf61b3168f20d();
}

function function_6cfaf61b3168f20d() {
  player = utility::array_random(level.players);

  if(class::isvalidclass(player.class)) {
    player function_6f00b5b875d63966();
  }

  player function_78ae7b8f54bc38ee();
}

function function_78ae7b8f54bc38ee() {
  player = self;
  player.raygun = 1;

  if(class::isvalidclass(player.class)) {
    player function_6f00b5b875d63966();
  }

  player class::function_e84a99f0f4904c66();
  player.pers["gamemodeLoadout"] = level.aon_loadouts["allies"];
  player class::giveloadout(player.pers["team"], "gamemode", 0, 1);
  player inventory_utility::_takeweapon("iw9_me_fists_mp");

  player hudoutlineenable("<dev string:x24>");

  player setclientomnvar("ui_gold_gun_show_perk_hud", 1);
  player hud_message::showsplash("mp_terminus_gun");
}

function function_f3b2f91ac560967c() {
  player = self;
  player.raygun = 0;
  player function_9d4229836b073f27();
  player setclientomnvar("ui_gold_gun_show_perk_hud", 0);
}

function function_4a4e2cac4cf424b6() {
  if(self.raygun) {
    return "gamemode";
  }

  return "class0";
}

function function_6f00b5b875d63966() {
  self.pers["prev_class"] = self.class;
  self.pers["prev_classCache"] = self.classstruct;
  class::addclassstructtocache(self.classstruct, self.class);
}

function function_9d4229836b073f27() {
  if(isDefined(self.pers["prev_class"])) {
    if(isDefined(self.pers["prev_classCache"])) {
      function_40268b06d542bdb6(self.pers["prev_class"]);
      class::loadout_updateclass(self.pers["prev_classCache"], self.pers["prev_class"]);
      class::preloadandqueueclass(self.pers["prev_class"], 1);
      class::giveloadout(self.team, self.pers["prev_class"], 0, 1);
    } else {
      assert(isDefined(self.pers["<dev string:x38>"]), "<dev string:x48>");
    }

    return;
  }

  assert(isDefined(self.pers["<dev string:x85>"]), "<dev string:x90>");
}

function function_40268b06d542bdb6(class) {
  self setclientomnvar("ui_skip_loadout", 1);
  self.pers["class"] = class;
  self.pers["lastClass"] = "";
  self.class = self.pers["class"];
  self.lastclass = self.pers["lastClass"];

  if(isbot(self)) {
    self.classcallback = &bots_loadout::function_c39c5c8073b9c407;
  }
}

function function_a14acb9a81ff297e() {
  return !self.raygun;
}

function function_245a1e76a60544c6(einflictor, attacker, idamage, smeansofdeath, objweapon, vdir, shitloc, psoffsettime, deathanimduration, killid) {
  if(self.raygun) {
    if(isPlayer(attacker) && !attacker.raygun) {
      attacker function_78ae7b8f54bc38ee();
      function_f3b2f91ac560967c();
    }
  }
}

function function_13a5a7a33ae8cd01() {
  level.aon_loadouts["allies"]["loadoutPrimary"] = "jup_pi_goldengun_mp";
  level.aon_loadouts["allies"]["loadoutPrimaryAttachment"] = "none";
  level.aon_loadouts["allies"]["loadoutPrimaryAttachment2"] = "none";
  level.aon_loadouts["allies"]["loadoutPrimaryCamo"] = "none";
  level.aon_loadouts["allies"]["loadoutPrimaryReticle"] = "none";
  level.aon_loadouts["allies"]["loadoutPrimaryVariantID"] = -1;
  level.aon_loadouts["allies"]["loadoutSecondary"] = "none";
  level.aon_loadouts["allies"]["loadoutSecondaryAttachment"] = "none";
  level.aon_loadouts["allies"]["loadoutSecondaryAttachment2"] = "none";
  level.aon_loadouts["allies"]["loadoutSecondaryCamo"] = "none";
  level.aon_loadouts["allies"]["loadoutSecondaryReticle"] = "none";
  level.aon_loadouts["allies"]["loadoutSecondaryVariantID"] = -1;
  level.aon_loadouts["allies"]["loadoutEquipmentPrimary"] = "none";
  level.aon_loadouts["allies"]["loadoutEquipmentSecondary"] = "none";
  level.aon_loadouts["allies"]["loadoutSuper"] = "none";
  level.aon_loadouts["allies"]["loadoutStreakType"] = "assault";
  level.aon_loadouts["allies"]["loadoutKillstreak1"] = "none";
  level.aon_loadouts["allies"]["loadoutKillstreak2"] = "none";
  level.aon_loadouts["allies"]["loadoutKillstreak3"] = "none";
  level.aon_loadouts["allies"]["loadoutUsingSpecialist"] = 1;
  level.aon_loadouts["allies"]["loadoutPerks"] = ["specialty_hustle", "specialty_hardline"];
  level.aon_loadouts["allies"]["loadoutExtraPerks"] = ["specialty_scavenger", "specialty_huntmaster", "specialty_surveillance"];
  level.aon_loadouts["allies"]["loadoutGesture"] = "playerData";
  level.aon_loadouts["allies"]["loadoutFieldUpgrade1"] = "super_deadsilence";
  level.aon_loadouts["allies"]["loadoutFieldUpgrade2"] = "none";
  level.aon_loadouts["axis"] = level.aon_loadouts["allies"];
}