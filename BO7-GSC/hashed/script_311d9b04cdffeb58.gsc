/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_311d9b04cdffeb58.gsc
**********************************************/

#using scripts\common\ai\aitypes\zombie_karkinos\zombie_karkinos;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_1dae79e17ca61fd8;

function function_74083a13eaa941a1() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_9a3d098ed2ca3931);
  callback::get_template(self.animsetname) callback::add("on_is_moving_melee_changed", &function_e0d499c13803af86);
  callback::get_template(self.animsetname) callback::add("on_is_melee_started", &function_18f7e92cf25bc756);
}

function function_3b3d31d75ef84a1d() {
  self.var_acb8d8861a8e5fde = ["ai_sat_zm_karkinos_claw_add_melee_01", "ai_sat_zm_karkinos_claw_add_melee_02", "ai_sat_zm_karkinos_trident_add_melee_01", "ai_sat_zm_karkinos_trident_add_melee_02"];
}

function function_4c4c0ef5ad3027ad() {
  if(!self.allowstrafe) {
    self function_68f2f6fd8a4ffcae(1, 5);
  }

  return self.allowstrafe;
}

function function_36f521f25f8bf07c() {
  anim_index = function_1a3513c397565091() ? randomintrange(0, 2) : randomintrange(2, 4);
  anim_name = self.var_acb8d8861a8e5fde[anim_index];
  xanim = function_b9b2c118602e27a6(anim_name, self);
  function_8350caf521f6d070(xanim);
  self.var_c8cf90daee0f67a3 = self.var_b91c2f2b850e8d5a;
  self function_68f2f6fd8a4ffcae(0, 4);
  self function_68f2f6fd8a4ffcae(1, anim_index + 1);
  thread function_21f297f069b39a61();
}

function function_8350caf521f6d070(xanim) {
  var_e5bb459945cb4cfd = getnotetracktimes(xanim, "hit");
  var_fc07bafe7619b451 = getnotetracktimes(xanim, "end");
  anim_length = getanimlength(xanim);
  assert(var_e5bb459945cb4cfd.size > 0, "<dev string:x24>");
  assert(var_fc07bafe7619b451.size > 0, "<dev string:x5a>");
  var_47f2af791ff7864 = var_e5bb459945cb4cfd[0] * anim_length;
  var_65aae96b188137f8 = var_fc07bafe7619b451[0] * anim_length;
  assert(var_47f2af791ff7864 > -1, "<dev string:x24>");
  assert(var_65aae96b188137f8 > -1, "<dev string:x5a>");
  thread utility::delay_notify(var_47f2af791ff7864, "hit_melee", "death");
  thread utility::delay_notify(var_65aae96b188137f8, "bmeleeended", "death");
}

function function_21f297f069b39a61() {
  self endon(#"death");
  self waittill(#"bmeleeended");
  self function_68f2f6fd8a4ffcae(1, 5);
  zombie_karkinos::function_264ec315793f2e97();
  self.var_c8cf90daee0f67a3 = self.var_ddacc0ca93a16eb6;
}

function private function_9a3d098ed2ca3931(params) {
  function_1a57e936d77691d2();
}

function private function_e0d499c13803af86(params) {
  function_1a57e936d77691d2();
}

function private function_18f7e92cf25bc756(params) {
  function_1a57e936d77691d2();

  if(getdvarint(@ "hash_57a5417ddcf8537f", 0) == 1) {
    zombie_karkinos::function_71f2ed7dd8e85bc8(0, "melee_attack");
    thread function_be9b1aa7d547123a();
  }
}

function private function_be9b1aa7d547123a() {
  self notify(#"hash_fb4d5c49165c2d73");
  self endon(#"hash_fb4d5c49165c2d73");
  self endon(#"death");
  self waittill(#"bmeleeended");
  zombie_karkinos::function_5d9dd6b1a00c39bd("melee_attack");
}

function private function_1a57e936d77691d2() {
  animset = self.animsetname;

  if(!isDefined(level.var_f03703868f9e8a4d[self.animsetname])) {
    animset = self findoverridearchetype("default");
  }

  featurearray = [];
  featurearray["movetype"] = self._blackboard.movetype;
  featurearray["is_moving_melee"] = self.is_moving_melee;
  close = function_1a3513c397565091();
  featurearray["is_close_range"] = close;
  alias = self function_805ca5e408d630c0(animset, "melee", featurearray, 0);
  assert(isDefined(alias), "<dev string:x90>" + self._blackboard.movetype);

  if(isDefined(alias)) {
    self function_695b8e1b655c2796("melee", alias);
  }

  if(getdvarint(@ "hash_59958a0aeb2c19ac", 0) == 1) {
    if(!issubstr(alias, "<dev string:xbe>")) {
      sphere(self.origin, 50, (0, 0, 1), 0, 60);
    }
  }

  return alias;
}

function function_1a3513c397565091() {
  if(!self.enemy || !isalive(self.enemy)) {
    return;
  }

  return distancesquared(self.origin, self.enemy.origin) <= squared(self.var_a585a8142251d3d0);
}