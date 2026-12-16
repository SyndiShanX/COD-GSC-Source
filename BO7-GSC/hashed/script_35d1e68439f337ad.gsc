/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_35d1e68439f337ad.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\damagefeedback;
#using scripts\mp\perks\perks;
#using scripts\mp\utility\perk;

#namespace specialty_flak_jacket;

function autoexec preinit() {
  level callback::add(#"register_perk", &function_94bce66f9189e7f);
}

function function_94bce66f9189e7f(params) {
  bundle = level.perkbundles["specialty_flak_jacket"];

  if(!isDefined(bundle)) {
    return;
  }

  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_flak_jacket", &setflakjacket, &unsetflakjacket, ["specialty_shrapnel_resist", "specialty_reduce_explosion_damage"], &initflakjacket);
  }
}

function initflakjacket() {
  damagefeedback::function_df1b63a8a4a2a089("hitFlakJacket", 20);
}

function setflakjacket() {
  bundle = level.perkbundles["specialty_flak_jacket"];

  if(!isDefined(bundle) && isDefined(self.perks["specialty_flak_jacket"])) {
    perks::_unsetperk("specialty_flak_jacket");
    return;
  }

  if(isDefined(self.var_11734fe9e9882f0c)) {
    return;
  }

  self.var_a81cc8dd26229958 = bundle.var_a81cc8dd26229958 ?? 50;
  self.var_11734fe9e9882f0c = bundle.var_9ea3018ebd570e91 ?? 0;
  self.var_94867890f56871bb = bundle.var_22e12c7111e42b0c ?? 0;
  self.var_fd5a6b40b5a293da = &breakflakjacket;

  if(isDefined(bundle.var_a7ab801febea2222)) {
    self.flakjackethealth = 0;
    function_b8ace260302a9ccd(bundle.var_a7ab801febea2222);
    return;
  }

  function_24d1c4f939a397d0();
}

function unsetflakjacket() {
  infinitehealth = !isDefined(self.flakjackethealth);

  if(infinitehealth || self.flakjackethealth > 0) {
    function_bdb6e0582074f24f();
  }

  self.flakjackethealth = undefined;
  self.var_a81cc8dd26229958 = undefined;
  self.var_11734fe9e9882f0c = undefined;
  self.var_94867890f56871bb = undefined;
  self.var_fd5a6b40b5a293da = undefined;

  if(!infinitehealth) {
    function_6fa4fd5924a93578();
  }
}

function function_b8ace260302a9ccd(amount) {
  if(!isDefined(self.flakjackethealth)) {
    return;
  }

  startinghealth = self.flakjackethealth;
  self.flakjackethealth += amount;

  if(startinghealth <= 0 && self.flakjackethealth > 0) {
    function_24d1c4f939a397d0();
    function_c488d70cd8b4b403();
  }
}

function function_c488d70cd8b4b403() {
  self notify(#"hash_45999a07dad7e33f");
  self endon(#"hash_45999a07dad7e33f");
  self setclientomnvar("ui_flakJacket", 1);
  thread function_1a21baf5c314f2d4();
  self notify(#"hash_4fd9230fcb798d3f", self.flakjackethealth);
}

function function_6fa4fd5924a93578() {
  self setclientomnvar("ui_flakJacket", 0);
  self notify(#"hash_af43a14e80b48994");
}

function function_1a21baf5c314f2d4() {
  self endon(#"death_or_disconnect");
  self endon(#"hash_af43a14e80b48994");

  while(true) {
    self waittill(#"hash_4fd9230fcb798d3f", remaining);
    self setclientomnvar("ui_flakJacket_health", int(max(remaining, 0)));
  }
}

function breakflakjacket() {
  function_bdb6e0582074f24f();
  function_6fa4fd5924a93578();
}

function function_24d1c4f939a397d0() {
  perk::giveperk("specialty_blastshield", "specialty_flak_jacket");
  perk::giveperk("specialty_fire_resistance", "specialty_flak_jacket");
}

function function_bdb6e0582074f24f() {
  perk::removeperk("specialty_blastshield");
  perk::removeperk("specialty_fire_resistance");
}