/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28efb67ed55070ae.gsc
**********************************************/

#using scripts\common\weapon;

#namespace namespace_285f2d8d2827221c;

function get_default_weapon(isprimary) {
  gamemodebundle = getgamemodescriptbundle();

  if(isDefined(gamemodebundle) && isDefined(gamemodebundle.weaponlist)) {
    weaponlistbundle = getscriptbundle(gamemodebundle.weaponlist);

    if(isprimary) {
      return weaponlistbundle.defaultprimaryweapon;
    }

    return weaponlistbundle.defaultsecondaryweapon;
  }
}

function update_player_weapon() {
  loadoutdata = self function_cb8df376b3e57420();
  var_cc1b7f4c7438f7d7 = loadoutdata.primaryweaponentityindex;
  var_9c610576e6f20eb3 = loadoutdata.secondaryweaponentityindex;
  var_239024bd710e6fb4 = isDefined(self.primaryweaponobj) && isDefined(var_cc1b7f4c7438f7d7);
  var_a37b674954de2308 = isDefined(self.secondaryweaponobj) && isDefined(var_9c610576e6f20eb3);

  if(var_239024bd710e6fb4 && var_a37b674954de2308) {
    var_b86aab6d2b0e3017 = self.primaryweaponobj == var_cc1b7f4c7438f7d7 && self.secondaryweaponobj == var_9c610576e6f20eb3;
    var_e2889866b794b2ca = self.primaryweaponobj == var_9c610576e6f20eb3 && self.secondaryweaponobj == var_cc1b7f4c7438f7d7;

    if(var_b86aab6d2b0e3017 || var_e2889866b794b2ca) {
      return;
    }
  }

  if(self.primaryweaponobj) {
    self takeweapon(self.primaryweaponobj);
  }

  if(self.secondaryweaponobj) {
    self takeweapon(self.secondaryweaponobj);
  }

  self.primaryweaponobj = undefined;
  self.secondaryweaponobj = undefined;
  self.primaryweaponobj = loadoutdata.primaryweaponentityindex;

  if(!isDefined(self.primaryweaponobj) || self.primaryweaponobj.basename == "none") {
    primaryweapon = get_default_weapon(1);
    self.primaryweaponobj = weapon::buildweapon(primaryweapon, [], "camo_none", "none", 0, [], "none", [], 0, []);
  }

  self giveweapon(self.primaryweaponobj);
  self setweaponammoclip(self.primaryweaponobj, weaponclipsize(self.primaryweaponobj));
  self setweaponammostock(self.primaryweaponobj, weaponmaxammo(self.primaryweaponobj));
  self setactionslot(3, "altmode");
  self.secondaryweaponobj = loadoutdata.secondaryweaponentityindex;

  if(!isDefined(self.secondaryweaponobj) || self.secondaryweaponobj.basename == "none") {
    secondaryweapon = get_default_weapon();
    self.secondaryweaponobj = weapon::buildweapon(secondaryweapon, [], "camo_none", "none", 0, [], "none", [], 0, []);
  }

  self giveweapon(self.secondaryweaponobj);
  self setweaponammoclip(self.secondaryweaponobj, weaponclipsize(self.secondaryweaponobj));
  self setweaponammostock(self.secondaryweaponobj, weaponmaxammo(self.secondaryweaponobj));
  self switchtoweaponimmediate(self.primaryweaponobj);
}