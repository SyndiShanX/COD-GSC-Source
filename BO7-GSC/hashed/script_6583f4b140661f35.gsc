/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6583f4b140661f35.gsc
**********************************************/

#using script_713ccfa3a01d4d19;
#using scripts\mp\gametypes\br_armory_kiosk;
#using scripts\mp\gametypes\br_dev;
#using scripts\mp\gametypes\br_secondary_victory;

#namespace namespace_750cbbebd1081e7f;

function autoexec main() {
  iprintln("<dev string:x24>" + "<dev string:x38>" + "<dev string:x3d>");

  namespace_7a0f138769080be7::registermission("cash", &init, &getplayercash);

  br_dev::registerhandlecommand(&function_84b8f67097b27e23);
}

function private init(scriptbundle, maxcash, xpbonus) {
  assert(scriptbundle.scriptid == "<dev string:x38>");

  iprintln("<dev string:x50>" + maxcash + "<dev string:x84>" + xpbonus + "<dev string:x8a>");

  level.secondaryvictory.var_64e27faf32a25d5d = &function_64e27faf32a25d5d;
  level.secondaryvictory.var_8d3bef423cae23c0 = &function_8d3bef423cae23c0;
  level.secondaryvictory.onkioskpurchase = &onkioskpurchase;
  function_8246bf93975603ae(level.secondaryvictory.var_5e26a5b46b569251);
  namespace_7a0f138769080be7::function_12aa07de3f40e3c6(1);
  namespace_7a0f138769080be7::function_12a6b5a1caae1219(1);
  function_3c781a3c5e547340(maxcash);
  level thread function_29b9e16f339abeb4();
}

function private function_29b9e16f339abeb4() {
  level endon(#"game_ended");
  level waittill(#"gulag_closed");
  namespace_7a0f138769080be7::function_12a6b5a1caae1219(0);
}

function private function_64e27faf32a25d5d() {
  namespace_7a0f138769080be7::function_365c973b739b5a8c("cash", self.team);
}

function private getplayercash() {
  var_7237854e3be197ca = self.plundercount;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return 0;
}

function private function_8246bf93975603ae(count) {
  assert(count > 0);
  level.secondaryvictory.inventorycount = count;
  namespace_7a0f138769080be7::function_d7a05a475a10368f(level.secondaryvictory.inventorycount);
}

function private function_8a0436106a06e639() {
  assert(level.secondaryvictory.inventorycount > 0);
  level.secondaryvictory.inventorycount--;
  namespace_7a0f138769080be7::function_d7a05a475a10368f(level.secondaryvictory.inventorycount);
}

function private function_8d3bef423cae23c0() {
  response = namespace_18885f875b71206e::function_2aeac7abf32f6563();

  if(isDefined(level.gulag) && level.gulag.shutdown) {
    iprintln("<dev string:x8e>" + self.name + "<dev string:xa9>");

    response = 0;
  }

  if(response != 2) {
    namespace_7a0f138769080be7::function_5e0cd9df5676b7e8(response, self.origin);
  }

  return response;
}

function private onkioskpurchase(cost) {
  player = self;
  br_armory_kiosk::function_759b296c1e3322a5("br_sv_exfil", 1);
  player namespace_7a0f138769080be7::function_34db2671554188b1(cost, level.secondaryvictory.inventorycount);
  function_8a0436106a06e639();
  player namespace_18885f875b71206e::function_c7e28ddd986fbc81();
}

function private function_3c781a3c5e547340(cost) {
  namespace_7a0f138769080be7::function_99c1eb39be1129bb(cost);
  br_armory_kiosk::function_bcf4f6771edcb548("br_sv_exfil", cost);
}

function function_84b8f67097b27e23(command, args) {
  switch (command) {
    case #"hash_a9ea817c60179bbf":
      namespace_7a0f138769080be7::function_12aa07de3f40e3c6(int(args[0]));
      break;
    case #"hash_22f1a0a6299aa80":
      namespace_7a0f138769080be7::function_12a6b5a1caae1219(int(args[0]));
      break;
    case #"hash_b3134eabc9b4c82":
      function_3c781a3c5e547340(int(args[0]));
      break;
    case #"hash_d14dd86d102e2aa":
      function_8246bf93975603ae(int(args[0]));
      break;
  }
}

# /