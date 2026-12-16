/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3a5f079804604bc4.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\loot\common_inventory.gsc;
#using script_194f8050b4a6d3a1;
#using script_3ceee332bf1eaf4b;
#using scripts\mp\br\gametypes\br_utility.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\common\utility;
#using scripts\mp\loot;

#namespace namespace_3d7a3a075e03c757;

function function_68530aaf19ab95f3(player, contents, containertype, deadplayerindex, weaponslotcontents, weaponslotobj, weaponslotclip, var_655fababc6344d9f, var_d80f548b9b26d1fb, hasweaponcase, loadoutcontents, var_38135a805694e23b, var_9185433e2ad9ec33, var_ba26f716717f0caf, var_280e5815dca53303, var_d770d062d2277817, var_ee5ceae7ad99228) {
  corpse = spawnscriptable("cyber_revive_pillage", player.origin + (0, 0, 30));
  corpse utility::scriptable_setparententity(player, (0, 0, 30));
  pickups::registerscriptableinstance(corpse);
  corpse.contents = contents;
  corpse.containertype = containertype;
  corpse.deadplayerindex = deadplayerindex;
  corpse.owner = player;
  corpse.weaponslotcontents = weaponslotcontents;
  corpse.weaponslotobj = weaponslotobj;
  corpse.weaponslotclip = weaponslotclip;
  corpse.var_d80f548b9b26d1fb = var_d80f548b9b26d1fb;
  corpse.metadata = var_ba26f716717f0caf;
  corpse.var_655fababc6344d9f = var_655fababc6344d9f;
  corpse.var_ee5ceae7ad99228 = var_ee5ceae7ad99228;
  corpse.backpacksize = player common_inventory::function_9cd65c8312048802();
  corpse.loadoutcontents = loadoutcontents;

  if(isDefined(var_38135a805694e23b) && isDefined(var_9185433e2ad9ec33)) {
    corpse.var_64df982caf48609c = var_38135a805694e23b;
    corpse.var_9185433e2ad9ec33 = var_9185433e2ad9ec33;
    corpse.var_962180b9fb127fd7 = var_280e5815dca53303;
    corpse.var_d770d062d2277817 = var_d770d062d2277817;
  }

  if(level.var_a629e0989043efd8) {
    corpse.criticalitem = 1;
  }

  foreach(item in corpse.contents) {
    utility::callsharedfunc(item["lootID"], #"hash_9f56ee5ad640666b", corpse, player);
  }

  foreach(teammember in teams::getteamdata(player.team, "players")) {
    corpse disablescriptableplayeruse(teammember);
  }

  player.var_a883ec236391a6bf = corpse;
  player.var_a883ec236391a6bf.hidefromteam = 1;
  level thread function_c54bb62e5b6ed9c2(player, player.attached_bag, corpse);
}

function private function_c54bb62e5b6ed9c2(deadplayer, model, corpse) {
  deadplayer endon(#"spawned");
  corpse endon(#"death");

  if(level.teamrevivetimeout > 0) {
    deadplayer utility::waittill_any("disconnect", "trigger_removed");

    if(isDefined(deadplayer) && !deadplayer.isdisconnecting && deadplayer.timelefttospawnaction > 0) {
      return;
    }
  } else {
    deadplayer waittill(#"disconnect");
  }

  if(!isDefined(corpse)) {
    return;
  }

  neworigin = utility::drop_to_ground(corpse.origin) + (0, 0, 2);
  scriptablename = common_inventory::function_c54ad5b34ff0a17a(model ?? "parts_backpack_inventory_small");
  spawnoptions = namespace_9d8e359c3b1041e5::function_39104c6ed6c82786(neworigin, corpse.angles);
  spawnedbackpack = namespace_9d8e359c3b1041e5::spawnitemfromscriptablesharedfunc(scriptablename, 1, spawnoptions);
  function_a718c52149646435(corpse, spawnedbackpack);

  if(isDefined(corpse.opener)) {
    spawnedbackpack setscriptablepartstate("body", "partially_opening_unusable");

    if(isDefined(corpse.opener.var_75f60e367c30d7ac) && isDefined(corpse.opener.origin)) {
      corpse.opener.var_75f60e367c30d7ac = corpse.opener.origin;
    }

    loot_mp::openlootablecontainer(corpse.opener, spawnedbackpack);
  } else {
    spawnedbackpack setscriptablepartstate("body", "closed_usable");
  }

  pickups::loothide(corpse, "body");

  if(function_9258a83f711ba45c(deadplayer)) {
    [[utility::getsharedfunc(#"hash_97265276bf6710bd", #"hash_b4143a46270d3ce5")]](deadplayer);
  }
}

function private function_9258a83f711ba45c(player) {
  return br_gametypes::isfeatureenabled(#"hash_97265276bf6710bd") && [[utility::getsharedfunc(#"hash_97265276bf6710bd", #"ispleading")]](player);
}

function private function_a718c52149646435(corpse, backpack) {
  backpack.contents = corpse.contents;
  backpack.containertype = corpse.containertype;
  backpack.deadplayerindex = corpse.deadplayerindex;
  backpack.owner = corpse.player;
  backpack.weaponslotcontents = corpse.weaponslotcontents;
  backpack.weaponslotobj = corpse.weaponslotobj;
  backpack.weaponslotclip = corpse.weaponslotclip;
  backpack.var_cfb3dd2c26cb2d78 = corpse.var_cfb3dd2c26cb2d78;
  backpack.var_d80f548b9b26d1fb = corpse.var_d80f548b9b26d1fb;
  backpack.metadata = corpse.var_ba26f716717f0caf;
  backpack.var_655fababc6344d9f = corpse.var_655fababc6344d9f;
  backpack.backpacksize = corpse.backpacksize;
  backpack.loadoutcontents = corpse.loadoutcontents;

  if(isDefined(corpse.var_64df982caf48609c) && isDefined(corpse.var_9185433e2ad9ec33)) {
    backpack.var_64df982caf48609c = corpse.var_64df982caf48609c;
    backpack.var_9185433e2ad9ec33 = corpse.var_9185433e2ad9ec33;
    backpack.var_962180b9fb127fd7 = corpse.var_962180b9fb127fd7;
    backpack.var_d770d062d2277817 = corpse.var_d770d062d2277817;
  }

  if(level.var_a629e0989043efd8) {
    backpack.criticalitem = 1;
  }

  foreach(item in backpack.contents) {
    utility::callsharedfunc(item["lootID"], #"hash_9f56ee5ad640666b", backpack);
  }
}

function function_a6b67e78e636b7d4(corpse) {
  return isDefined(corpse) && corpse.type == "cyber_revive_pillage";
}

function function_b62c1443b3c06bd6(params) {
  br_utility::unmarkplayeraseliminated(self);
}

function function_22a3e3e6a751194b() {
  var_c213b9b1e9133646 = isDefined(level.pleaforhelp) && !level.pleaforhelp.var_9be8313ce4a418cc;
  return !(var_c213b9b1e9133646 && function_9258a83f711ba45c(self));
}