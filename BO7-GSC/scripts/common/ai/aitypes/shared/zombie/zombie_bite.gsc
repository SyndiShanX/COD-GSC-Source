/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\shared\zombie\zombie_bite.gsc
*******************************************************************/

#using script_5490321f01c7322e;
#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using scripts\common\callbacks;

#namespace namespace_cde225e945a8509f;

function function_c093d4af4c90553c() {
  callback::get_template(self.animsetname) callback::add("on_move_speed_changed", &function_1801079a8006a658);
}

function function_69bddea907073f42() {
  thread function_7dd4da0f8d263515();
  self.var_93255cd6b1efde94 = &function_93255cd6b1efde94;
}

function function_6d6b09218970394e(damage_amount, range) {
  self.var_6c41e8e873b7594e = damage_amount ?? 30;
  self.melee_range = range;
  self._blackboard.var_5692974bb0dd3579 = int(self.melee_range);
  self._blackboard.var_cedd501bdb70cc3f = 64;
  self._blackboard.var_f98a47aa5cd0dadf = 64;
  self._blackboard.var_1bd0bf55c51aed3d = 65;
  zombie_utils::function_7ae8d980fd719e78("melee_range", self.melee_range);
}

function function_315c60e1577b91fb(movetype, var_b789ce8f4921d298) {
  if(!isDefined(self.var_dffa63487147355d)) {
    self.var_dffa63487147355d = [];
  }

  self.var_dffa63487147355d[movetype] = var_b789ce8f4921d298;
}

function function_1801079a8006a658(params) {
  if(isDefined(self._blackboard.movetype) && isDefined(self.var_dffa63487147355d[self._blackboard.movetype])) {
    self._blackboard.var_cedd501bdb70cc3f = self.var_dffa63487147355d[self._blackboard.movetype];
  }
}

function function_8381b313b5dc8112(target_ent) {
  self.var_b8aa448716dd6230 = target_ent;
  callback::callback("on_is_bite_started");
  namespace_d7e0f3477e1b80d7::function_19af1b9d276b9860();
}

function private function_93255cd6b1efde94() {
  assert(isDefined(self.melee_range) && isDefined(self.var_6c41e8e873b7594e));
  var_90ec0886f9ccf215 = self melee(undefined, self.var_6c41e8e873b7594e, self.melee_range, 16, 16);
  params = spawnStruct();
  params.damage = self.var_6c41e8e873b7594e;
  params.origin = self.origin + anglesToForward(self.angles) * self.melee_range + (0, 0, 1) * self.height * 0.5;
  params.meansofdeath = "MOD_MELEE";

  recordsphere(params.origin, 5, (1, 0, 0));

  callback::callback("damage_point", params);
}

function private function_7dd4da0f8d263515() {
  self endon(#"death");

  while(true) {
    self waittill(#"bmeleestarted");
    function_8381b313b5dc8112(self.enemy);
    thread function_9aa00dbf27fb48c7();
    self waittill(#"bmeleeended");
    self.var_665ee6dc9b56bc2d = 0;
    self.in_melee = 0;
  }
}

function private function_9aa00dbf27fb48c7() {
  self endon(#"death");
  self endon(#"bmeleeended");
  self waittill(#"hit_melee");

  if(isDefined(self.var_93255cd6b1efde94)) {
    [[self.var_93255cd6b1efde94]]();
  }
}