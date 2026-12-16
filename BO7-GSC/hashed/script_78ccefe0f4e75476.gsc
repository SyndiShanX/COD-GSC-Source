/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78ccefe0f4e75476.gsc
**********************************************/

#using script_4ca4a30b15eb95bb;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using script_762e73cd6088bff;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;

#namespace namespace_d148c146d510ccd8;

function autoexec init() {
  if(common_item::items_isenabled()) {
    level.var_d290474db0c22fc4 = &function_7fbefcaff444fcce;
  }
}

function function_7fbefcaff444fcce() {
  common_item::function_4b30c091d3b04a25("perk");
  common_item::function_84174b793b5fe9a7("perk", #"use", &function_64940c9cf32e23d);
  common_item::function_84174b793b5fe9a7("perk", #"canautouse", &function_c2243f35e77648b2);
  common_item::function_84174b793b5fe9a7("perk", #"hash_9e49dfaa7c147654", &function_b61432f518934c0f);
  common_item::function_84174b793b5fe9a7("perk", #"hash_2d3b76ff260f2d68", &function_adfb1042da94470f);
  common_item::function_84174b793b5fe9a7("perk", #"hash_e2da6c78fc49f200", &function_5cf54d96a17a99ed);
}

function function_c2243f35e77648b2(itembundle, item, autouse, allowswap) {
  return false;
}

function function_64940c9cf32e23d(itembundle, item, autouse, var_981c264073bf1154) {
  thread function_55da154e92a930f3(itembundle);
  return false;
}

function private function_adfb1042da94470f(index, bundle, lootid, count, fromgroup) {
  additionaldata = common_inventory_groups::function_af51bdd9c1c5acd3(fromgroup, index);
  thread function_55da154e92a930f3(bundle, additionaldata.var_14173f781428be8b);
  return isDefined(count) ? count - 1 : 0;
}

function private function_5cf54d96a17a99ed(player, itembundle, item, groupindex, slot) {
  additionaldata = item.additionaldata ?? common_inventory_groups::function_af51bdd9c1c5acd3(groupindex, slot.index);
  additionaldata.var_14173f781428be8b = gettime();
  common_inventory_groups::function_228fbf34ff2066d7(groupindex, slot.index, additionaldata);
}

function function_55da154e92a930f3(itembundle, var_14173f781428be8b) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  perk = itembundle.ref;
  perkbundle = level.perkbundles[perk];
  var_939d17e9f88245bc = isDefined(var_14173f781428be8b) ? gettime() - var_14173f781428be8b : 0;
  br_analytics::function_9e4ae8c5b22fc08a(self.origin, perk, var_939d17e9f88245bc, perkbundle.duration);
  self notify("bongo_perk_used_" + perk);
  self endon("bongo_perk_used_" + perk);
  var_ab181f30bb7e1c4a = isDefined(self.perks[perk]) ? perk : undefined;

  if(!isDefined(self.perks[perk])) {
    perk::giveperk(perk);

    if(!isDefined(self.var_af6bc38331c414d)) {
      self.var_af6bc38331c414d = [];
    }

    self.var_af6bc38331c414d[self.var_af6bc38331c414d.size] = perk;
  }

  thread function_173a7a25c20d9891(var_ab181f30bb7e1c4a);
  self playsoundtoplayer(#"uin_saw_perk_equip", self);
  lootid = common_item::function_779887309ec71dfe(itembundle);
  challenges::function_37e945722d6497f3(self, "activate_perk", 1, undefined, lootid);
  utility::waittill_any_in_array_or_timeout(["death"], perkbundle.duration ?? getdvarint(@ "hash_90f571cb0e947922", 180));

  if(isDefined(self.perks[perk])) {
    function_e8f7de6823c055cc(perk);
    thread function_173a7a25c20d9891();
    self playsoundtoplayer(#"uin_saw_perk_depleted", self);
  }
}

function function_b61432f518934c0f(itembundle, item, autouse, allowswap) {
  return true;
}

function function_e8f7de6823c055cc(perk, var_c2b9c69e1af1dcf = 1) {
  if(isDefined(perk) && isDefined(self.var_af6bc38331c414d) && arraycontains(self.var_af6bc38331c414d, perk)) {
    self.var_af6bc38331c414d = arrayremove(self.var_af6bc38331c414d, perk);

    if(var_c2b9c69e1af1dcf && isDefined(self.perks[perk])) {
      perk::removeperk(perk);
    }

    return 1;
  }
}

function function_70a5afcd0e05c214() {
  if(self.var_af6bc38331c414d) {
    foreach(perk in self.var_af6bc38331c414d) {
      if(isDefined(self.perks[perk])) {
        perk::removeperk(perk);
      }
    }
  }

  self.var_af6bc38331c414d = undefined;
}

function onplayerdeath(data) {
  data.victim function_173a7a25c20d9891();
}

function function_7f245ad6b70c39c9() {
  var_9d16f7c3b9d75309 = isDefined(self.var_af6bc38331c414d) ? arraycopy(self.var_af6bc38331c414d) : [];

  foreach(perk in var_9d16f7c3b9d75309) {
    if(!isDefined(self.perks[perk])) {
      var_9d16f7c3b9d75309 = arrayremove(var_9d16f7c3b9d75309, perk);
    }
  }

  return var_9d16f7c3b9d75309;
}

function function_173a7a25c20d9891(var_b02bb740f1076fe1) {
  self endon(#"death_or_disconnect");
  var_2d17054e001732be = function_7f245ad6b70c39c9();

  if(var_b02bb740f1076fe1) {
    var_2d17054e001732be = arrayremove(var_2d17054e001732be, var_b02bb740f1076fe1);
  }

  packeddata = function_9d0b92ab2c1dac3c(var_2d17054e001732be);
  self setclientomnvar("ui_br_perks_looted", packeddata);

  if(var_b02bb740f1076fe1) {
    waitframe();
    function_173a7a25c20d9891();
  }
}

function private function_9d0b92ab2c1dac3c(perks) {
  packeddata = 0;

  if(isDefined(perks)) {
    foreach(perkref in perks) {
      perkid = perks::function_6a1d4ff37648a594(perkref);

      if(isDefined(perkid)) {
        packeddata |= 1 << perkid;
      }
    }
  }

  return packeddata;
}