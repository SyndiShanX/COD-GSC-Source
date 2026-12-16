/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2257e7d3e6c39148.gsc
**********************************************/

#using script_7edf952f8921aa6b;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_7bf9c7d90634c36f;

function function_bb5e0c5b7f749444() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &function_4caf5b9134c00a31);

  function_2b11bbf24f99b96f();
}

function function_6e0aee664486fa7a() {
  var_20c7ccd6a76b2f81 = self.var_d6894f01a36b4ff3.var_d3de1a9faac42deb;
  assert(isDefined(var_20c7ccd6a76b2f81));
  self.charge_cooldown = int(utility::function_4b74c15943231980(var_20c7ccd6a76b2f81.chargecooldown));
  self.var_3d2fcde7cfa86beb = int(utility::function_4b74c15943231980(var_20c7ccd6a76b2f81.var_ce5152584869f893));
  self.var_a4eed5b37e76abec = var_20c7ccd6a76b2f81.var_aa48412a31040491;
  self.var_402f5c6e1ceea696 = var_20c7ccd6a76b2f81.var_ec207d4b070f393b;
  self.var_6f4ac70819d6c334 = var_20c7ccd6a76b2f81.var_12e5ca6397d16425;
  self.var_85b1f67a238d585 = var_20c7ccd6a76b2f81.chargedamageradius;
  self.var_ad41def0c5c03519 = var_20c7ccd6a76b2f81.var_f0bd662816abea04;
  self.var_52693a700154ae1a = var_20c7ccd6a76b2f81.var_437dbe96d5a276cb;
  self.var_bd3d3ade9537726 = var_20c7ccd6a76b2f81.chargeplayerdamage;
  self.var_b234910aee44c0ed = var_20c7ccd6a76b2f81.chargevehicledamage;
  self.var_58622d7471072785 = var_20c7ccd6a76b2f81.var_6c900283dcc6e98c;
  self.var_8d3ea37f47898ea = var_20c7ccd6a76b2f81.var_2c07fe59335d3bc8;
  self.var_b8e3c022a4ef5887 = var_20c7ccd6a76b2f81.var_7bdb05a82c39928e / 100;
  self function_786bb6aa1b76c7ee("charge_cooldown", self.charge_cooldown);
  self function_786bb6aa1b76c7ee("charge_max_dist", self.var_402f5c6e1ceea696);
  self function_786bb6aa1b76c7ee("charge_min_dist", self.var_a4eed5b37e76abec);
  thread function_a5d19d0c55bd96a6();
  thread function_7d9d1d41c87fcdd9();
}

function private function_4caf5b9134c00a31(params) {
  if(self getaiblackboarddynamic("in_charge") && isDefined(self.var_993460fb6e6525a0) && isDefined(self.health) && isDefined(self.maxhealth)) {
    damage_dealt = self.var_993460fb6e6525a0 - self.health;
    var_d648d1dbc51f0b0f = self.maxhealth * self.var_b8e3c022a4ef5887;

    if(damage_dealt + params.idamage >= var_d648d1dbc51f0b0f) {
      function_bbdae85880cdffbb();
    }
  }
}

function private function_a5d19d0c55bd96a6() {
  self endon(#"death");

  while(true) {
    self waittill(#"charge_start");

    if(isalive(self.enemy)) {
      function_db560c0a0b5c1923(self.enemy);
      continue;
    }

    function_bbdae85880cdffbb();
  }
}

function private function_7d9d1d41c87fcdd9() {
  self endon(#"death");

  while(true) {
    self waittill(#"charge_end");
    function_bbdae85880cdffbb();
  }
}

function private function_db560c0a0b5c1923(target) {
  self.var_d9fe9a0680f2a786 = target;
  self.var_5f1aab4cdd94944c = self.origin;
  self.var_993460fb6e6525a0 = self.health;
  val::set("charge", "push_player", 1);
}

function function_bbdae85880cdffbb() {
  self.var_d9fe9a0680f2a786 = undefined;
  self.var_5f1aab4cdd94944c = undefined;
  self.var_993460fb6e6525a0 = undefined;
  val::reset("charge", "push_player");
  self function_786bb6aa1b76c7ee("in_charge", 0);
}

function function_2b11bbf24f99b96f() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3e>", "<dev string:x54>", &function_4e0e59c71cceff6a);
  devgui::function_77df7fe7dd273e10();
}

function private function_4e0e59c71cceff6a() {
  var_708b855859e4538b = zombie_utils::function_ea00cf9d531b61bd(level.players[0].origin, undefined, "<dev string:x73>");

  if(isDefined(var_708b855859e4538b)) {
    self function_786bb6aa1b76c7ee("<dev string:x83>", 0);
  }
}

# /