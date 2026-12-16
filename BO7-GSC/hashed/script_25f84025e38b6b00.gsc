/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_25f84025e38b6b00.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_5adc0ee463b8a974;
#using scripts\common\callbacks;
#using scripts\mp\equipment;
#using scripts\mp\flags;

#namespace specialty_recharge_equipment;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_3684e778e70b61e0);
}

function function_3684e778e70b61e0(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_recharge_equipment", &setrechargeequipment, &unsetrechargeequipment, []);
  }

  level.var_da3017a94abb375a = ["secondary": "ui_tactical_recharge_progress", "primary": "ui_lethal_recharge_progress"];
}

function setrechargeequipment() {
  bundle = self.var_9842326056fd7207;
  self.var_c06cf1623ae724a1 = bundle.var_646afa4cf4b10c27 ?? 0;

  if(!isDefined(self.var_a9612a64bc77e7b8)) {
    self.var_a9612a64bc77e7b8 = ["secondary": bundle.var_68519be84af60f28 ?? 25, "primary": bundle.var_e8920d9a063ece14 ?? 25];
  }

  self.var_1669c8a5000552b2 = [];
  function_2d4f86ad22f7f0ff("primary");
  function_2d4f86ad22f7f0ff("secondary");

  if(isDefined(bundle.var_bcf57c0388ddf308)) {
    self.var_4966ac91e830beb3 = [];

    foreach(entry in bundle.var_bcf57c0388ddf308) {
      self.var_4966ac91e830beb3[self.var_4966ac91e830beb3.size] = entry.ref;
    }
  }

  flags::function_2f3408423ccc9b2e("prematch_done");
  thread function_ee584be788fa1a0d("primary");
  thread function_ee584be788fa1a0d("secondary");
  var_62d0c6995bb99aa8 = bundle.var_3035c888d8eb5f0e ?? 1;
  var_a057a273b9196da3 = bundle.var_c6f0f71446fe3b09 ?? 1;

  if(var_62d0c6995bb99aa8 > 1 && isDefined(self.var_1669c8a5000552b2["primary"])) {
    self.var_1669c8a5000552b2["primary"].var_1c4417344bcab061 = var_62d0c6995bb99aa8;
  }

  if(var_a057a273b9196da3 > 1 && isDefined(self.var_1669c8a5000552b2["secondary"])) {
    self.var_1669c8a5000552b2["secondary"].var_1c4417344bcab061 = var_a057a273b9196da3;
  }
}

function function_2d4f86ad22f7f0ff(slot) {
  self.var_1669c8a5000552b2[slot] = {
    #var_96b9c82cb7551a7e: 0, #recharged: 1, #progress: 1, #var_59997668c23a71bd: gettime()
  };
}

function unsetrechargeequipment() {
  self.var_a9612a64bc77e7b8 = undefined;
  self.var_1669c8a5000552b2 = undefined;
  self setclientomnvar(level.var_da3017a94abb375a["primary"], 0);
  self setclientomnvar(level.var_da3017a94abb375a["secondary"], 0);
  self notify(#"hash_7d10939ae27fe05d");
}

function function_ee584be788fa1a0d(slot) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_7d10939ae27fe05d");

  while(isDefined(self.var_a9612a64bc77e7b8)) {
    equipment = equipment_mp::getcurrentequipment(slot);

    if(!isDefined(equipment) || isDefined(self.var_4966ac91e830beb3) && arraycontains(self.var_4966ac91e830beb3, equipment)) {
      wait 0.5;
      continue;
    }

    equipbundle = equipment_mp::function_c90a9aa89b223dd7(equipment);

    if(isDefined(equipbundle) && isDefined(equipbundle.var_16f36ee7235858b7) && equipbundle.var_16f36ee7235858b7 || namespace_c4f25451211c72de::function_2c1d142864561f9a(equipment)) {
      wait 0.5;
      continue;
    }

    ammo = equipment_mp::getequipmentammo(equipment);
    ammomax = equipment_mp::getequipmentmaxammo(equipment);
    startammo = equipment_mp::getequipmentstartammo(equipment);

    if(ammo >= ammomax) {
      self.var_1669c8a5000552b2[slot].recharged = 1;

      if(self.var_c06cf1623ae724a1) {
        self.var_1669c8a5000552b2[slot].progress = 0;
        self setclientomnvar(level.var_da3017a94abb375a[slot], self.var_1669c8a5000552b2[slot].progress);
      }

      wait 0.5;
      continue;
    }

    if(self.var_1669c8a5000552b2[slot].recharged && ammo < ammomax) {
      self.var_1669c8a5000552b2[slot].var_59997668c23a71bd = gettime();
    }

    self.var_1669c8a5000552b2[slot].recharged = 0;

    while(!self.var_1669c8a5000552b2[slot].recharged) {
      var_5a6445a7ac8618ea = equipment_mp::getcurrentequipment(slot);

      if(isDefined(self.var_4966ac91e830beb3) && arraycontains(self.var_4966ac91e830beb3, var_5a6445a7ac8618ea)) {
        self.var_1669c8a5000552b2[slot].paused = 1;
        self setclientomnvar(level.var_da3017a94abb375a[slot], 0);
        break;
      } else {
        self.var_1669c8a5000552b2[slot].paused = 0;
      }

      if(!self.var_1669c8a5000552b2[slot].paused) {
        rechargetime = gettime() - self.var_1669c8a5000552b2[slot].var_59997668c23a71bd;
        var_daefa8aa7dba1af2 = isDefined(self.var_1669c8a5000552b2[slot].var_1c4417344bcab061) && ammo == startammo && !self.var_1669c8a5000552b2[slot].var_96b9c82cb7551a7e;

        if(var_daefa8aa7dba1af2) {
          rechargetime *= self.var_1669c8a5000552b2[slot].var_1c4417344bcab061;
        }

        timepercent = rechargetime / self.var_a9612a64bc77e7b8[slot] * 1000;
        self.var_1669c8a5000552b2[slot].progress = min(timepercent, 1);
        self setclientomnvar(level.var_da3017a94abb375a[slot], self.var_1669c8a5000552b2[slot].progress);
        self setpowerprogress(slot, self.var_1669c8a5000552b2[slot].progress);

        if(self.var_1669c8a5000552b2[slot].progress >= 1) {
          if(isDefined(self.perks["specialty_quartermaster"])) {
            namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_quartermaster");
          }

          equipment_mp::incrementequipmentslotammo(slot, 1);
          self.var_1669c8a5000552b2[slot].var_59997668c23a71bd = gettime();
          ammo = equipment_mp::getequipmentammo(equipment);
          self.var_1669c8a5000552b2[slot].recharged = ammo >= ammomax;
          self.var_1669c8a5000552b2[slot].var_96b9c82cb7551a7e = 1;
        } else {
          current_ammo = equipment_mp::getequipmentammo(equipment);
          max_ammo = equipment_mp::getequipmentmaxammo(equipment);

          if(current_ammo >= max_ammo) {
            if(isDefined(self.var_1669c8a5000552b2[slot])) {
              self.var_1669c8a5000552b2[slot].recharged = 1;

              if(self.var_c06cf1623ae724a1) {
                self.var_1669c8a5000552b2[slot].progress = 0;
                self setclientomnvar(level.var_da3017a94abb375a[slot], self.var_1669c8a5000552b2[slot].progress);
              }
            }
          }
        }
      }

      if(!self.var_1669c8a5000552b2[slot].recharged) {
        waitframe();
      }
    }
  }
}