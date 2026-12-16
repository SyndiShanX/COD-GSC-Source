/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_359b0b3edb7487ee.gsc
**********************************************/

#using scripts\asm\asm;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_f9f4f8315bc0e2b7;

function function_c33a4b1dad2799ef() {
  if(!self.var_d6894f01a36b4ff3.var_61f7cb9d1effbf0a) {
    return;
  }

  assert(isDefined(self.grenadeweapon), "<dev string:x24>");
  self.var_4c0b965a47d25555 = self._blackboard.var_d075c035f7081d2a;
  self.var_6e920da0374faba7 = 0;
}

function function_8b1372bc3a2d158e(target_ent) {
  assert(isDefined(self.grenadeweapon), "<dev string:x24>");
  self.var_acf8b972ccf4d256 = target_ent;

  if(isPlayer(target_ent)) {
    if(target_ent function_ea1c30d42bd9c659() > self._blackboard.var_d751dec818290f98) {
      self._blackboard.zombieunreachableisattacking = 0;
      return;
    }
  }

  if(self.ranged_attack_cooldown > gettime()) {
    self._blackboard.zombieunreachableisattacking = 0;
    return;
  }

  if(self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a > 0) {
    self.ranged_attack_cooldown = gettime() + self.var_d6894f01a36b4ff3.var_7502a7ba1077f41a * 1000;
  }

  asm::function_7256f5ba459c840b("ranged_attack_in");
  thread function_f45ec09b7ed032dd();
}

function private function_f45ec09b7ed032dd() {
  self endon(#"death");
  self notify(#"terminate_ranged_attack");
  self endon(#"terminate_ranged_attack");
  thread function_30a6d2141f3a1af1();
  self waittill(#"gutgrab");

  if(self._blackboard.var_99f794dc99944d15) {
    self.var_2d05cec9d090a0b0 = self._blackboard.var_7ba1c73f07fdd7ae == 0 ? self.var_d6894f01a36b4ff3.projectileattachtagleft : self.var_d6894f01a36b4ff3.projectileattachtagright;
  } else {
    self.var_2d05cec9d090a0b0 = self.var_d6894f01a36b4ff3.projectileattachtag;
  }

  if(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6.size > 0) {
    self.var_d75eaefe66066143 = utility::array_random(self.var_d6894f01a36b4ff3.var_4d1ea9cb46a12ea6).modelname;
    self attach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
  }

  self waittill(#"gutgo");
  target = isent(self.var_acf8b972ccf4d256) ? self.var_acf8b972ccf4d256 : undefined;
  var_752221f0b48fc623 = self gettagorigin(self.var_2d05cec9d090a0b0);
  var_18dc98677ad86903 = coordtransformtranspose(var_752221f0b48fc623, self.origin, self.angles);

  if(!isDefined(self.grenadeweapon) || self.grenadeweapon == level.weaponnone) {
    return;
  }

  var_267d01d2be2d145 = self function_d5e40e88a4ac1386(self.grenadeweapon, target, 1, self._blackboard.var_7ba1c73f07fdd7ae, self.var_d6894f01a36b4ff3.var_119fef101c0ce9fd, self.var_d6894f01a36b4ff3.var_aa57d9825605b34b, self.var_d6894f01a36b4ff3.var_5e7bfcf78c63144b, var_18dc98677ad86903);

  if(!isDefined(var_267d01d2be2d145)) {
    var_267d01d2be2d145 = self._blackboard.var_c894b0896ac6f7d;
  }

  function_bf22d281c4651259(var_267d01d2be2d145, var_752221f0b48fc623);
}

function private function_bf22d281c4651259(var_267d01d2be2d145, var_752221f0b48fc623) {
  var_d75eaefe66066143 = self.var_d75eaefe66066143;

  if(isDefined(self.var_d75eaefe66066143)) {
    self detach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
    self.var_d75eaefe66066143 = undefined;
  }

  if(!isDefined(var_267d01d2be2d145)) {
    return;
  }

  if(!isDefined(self.grenadeweapon) || self.grenadeweapon == level.weaponnone) {
    return;
  }

  grenade = magicgrenademanual(self.grenadeweapon, var_752221f0b48fc623, var_267d01d2be2d145, self.var_d6894f01a36b4ff3.var_f3ce124063bf11bf, self);
  grenade.angles = self gettagangles(self.var_2d05cec9d090a0b0);
  grenade.owner = self;

  if(isDefined(var_d75eaefe66066143)) {
    grenade setModel(var_d75eaefe66066143);
  }

  callback::callback("on_zombie_gutthrow", {
    #target_pos: var_752221f0b48fc623, #projectile: grenade
  });
  thread function_75fe720ef56ffd31(grenade);
}

function private function_3204dc1d4b756d6b(ai) {
  self endon(#"projectile_impact_player");
  ai endon(#"death");
  ai waittill(#"projectile_impact", weapon, position);
  impact_radius = ai.var_d6894f01a36b4ff3.var_2e336f378c709a8c;
  impact_damage = ai.var_d6894f01a36b4ff3.var_597b49917a1fdb2b;
  nearby_players = getplayersinradius(position, impact_radius, impact_radius, 1);

  foreach(player in nearby_players) {
    if(isalive(player) && player.team != ai.team && !player.var_b6f2224be9ed1a1b) {
      player dodamage(impact_damage, position, ai, self, "MOD_IMPACT", weapon);

      if(function_24c59fefeaa24e16()) {
        sphere(self.origin, impact_radius, (1, 0, 0), 0, 100);
        print3d(self.origin, "<dev string:x4d>" + distance(player.origin, self.origin), (1, 0, 0), 1, 1, 100);
        line(self.origin, player.origin, (1, 0, 0), 1, 0, 100);
      }
    }
  }
}

function private function_75fe720ef56ffd31(grenade) {
  self endon(#"death");

  if(self.var_d6894f01a36b4ff3.var_18fc8730079bfe71) {
    grenade thread function_3204dc1d4b756d6b(self);
  }

  grenade thread function_5919705635a6b51(self);
  grenade waittill(#"hash_f9b16b9a03ce09cd");
  self.var_6e920da0374faba7++;

  if(self.var_6e920da0374faba7 > self.var_d6894f01a36b4ff3.var_cb36afac3d355fed) {
    self.var_6e920da0374faba7 = 0;
    self._blackboard.var_d075c035f7081d2a = 0;
    wait self.var_d6894f01a36b4ff3.var_dcc0228b6f066100;
    self._blackboard.var_d075c035f7081d2a = self.var_4c0b965a47d25555;
  }
}

function private function_5919705635a6b51(ai) {
  self endon(#"hash_f9b16b9a03ce09cd");
  ai endon(#"death");
  childthread delay_endon("death");
  self waittill(#"projectile_impact_player");
  ai.var_6e920da0374faba7 = -1;
}

function private delay_endon(string) {
  self waittill(string);
  waitframe();
  self notify("delay_" + string);
}

function private function_30a6d2141f3a1af1() {
  var_e1b150b361aa0993 = self.var_acf8b972ccf4d256;

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_884711fc94b10261();
  }

  utility::waittill_any("terminate_ranged_attack", "death");

  if(isDefined(self)) {
    if(isDefined(self.var_d75eaefe66066143)) {
      self detach(self.var_d75eaefe66066143, self.var_2d05cec9d090a0b0);
    } else if(!isalive(self)) {
      self detachall();
    }

    self.var_d75eaefe66066143 = undefined;
    self.var_2d05cec9d090a0b0 = undefined;
  }

  if(isPlayer(var_e1b150b361aa0993)) {
    var_e1b150b361aa0993 function_88a6736ac53d2a25();
  }
}

function private function_24c59fefeaa24e16() {
  if(getdvarint(@ "hash_4e1809261f3cdee7", 0) > 0) {
    return 1;
  }

  return 0;
}

# /