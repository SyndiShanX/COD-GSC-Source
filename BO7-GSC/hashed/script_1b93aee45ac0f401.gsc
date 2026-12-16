/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b93aee45ac0f401.gsc
**********************************************/

#using script_169d47bdecd29782;
#using script_2fe74ee229c972c3;
#using script_46770d2f87eb2745;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\laststand;

#namespace namespace_796a67b798686005;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"bubble_shield_upgrade", &init);
}

function init() {
  utility::registersharedfunc(#"bubble_shield_upgrade", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"bubble_shield_upgrade", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  laststand::function_b734119dc28cca1a("last_stand_revived_bubble_shield");
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  self.var_2373875a7731acb7 = {
    #bundle: var_337abaf6a67108d0
  };

  if(var_337abaf6a67108d0.var_48d985c6c720af4b && var_337abaf6a67108d0.var_a4a61889962d4003) {
    assert(!callback::exists(#"hash_595d203e0287916d", &function_4f4873403a781676));
    callback::add(#"hash_595d203e0287916d", &function_4f4873403a781676);
  }

  if(var_337abaf6a67108d0.var_cb46f0f58343bb8d) {
    thread function_6a70b1970dd7c01c();
  }

  return true;
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_48d985c6c720af4b && var_337abaf6a67108d0.var_a4a61889962d4003) {
    assert(callback::exists(#"hash_595d203e0287916d", &function_4f4873403a781676));
    callback::remove(#"hash_595d203e0287916d", &function_4f4873403a781676);
  }

  self.var_2373875a7731acb7 = undefined;
  self notify(#"hash_fff514b83f9aa71b");
}

function private function_6a70b1970dd7c01c() {
  self endon(#"death_or_disconnect", #"hash_fff514b83f9aa71b");

  while(true) {
    self waittill(#"hash_7d3ff51786c6bca0", bubble_shield);
    bubble_shield.var_4b7e6cd4ce4da628 = [];
    bubble_shield callback::add(#"hash_4dad37a52569e8b0", &function_6151ce8ab1a51ec7);
    bubble_shield callback::add(#"player_exit_bubble_shield", &player_exit_bubble_shield);
  }
}

function private function_6151ce8ab1a51ec7(params) {
  player = params.player;
  var_8f2a128deefc41b0 = self.connectedplayer;

  if(player.sessionsquadid == var_8f2a128deefc41b0.sessionsquadid && !arraycontains(self.var_4b7e6cd4ce4da628, player)) {
    if(player.inlaststand) {
      player function_8b33d27919598d67(self);
      return;
    }

    assert(!player callback::exists(#"player_laststand", &function_d304b6beab311c66, self));
    player callback::add(#"player_laststand", &function_d304b6beab311c66, self);
  }
}

function private function_d304b6beab311c66(params, bubble_shield) {
  function_8b33d27919598d67(bubble_shield);
  callback::remove(#"player_laststand", &function_d304b6beab311c66, bubble_shield);
}

function private function_8b33d27919598d67(bubble_shield) {
  laststand::function_75e6bc3d39e1f2bb(bubble_shield.connectedplayer, "last_stand_revived_bubble_shield");
  bubble_shield.var_4b7e6cd4ce4da628[bubble_shield.var_4b7e6cd4ce4da628.size] = self;
}

function private player_exit_bubble_shield(params) {
  if(params.player callback::exists(#"player_laststand", &function_d304b6beab311c66, self)) {
    params.player callback::remove(#"player_laststand", &function_d304b6beab311c66, self);
  }
}

function private function_4f4873403a781676(params) {
  bundle = self.var_2373875a7731acb7.bundle;
  assert(bundle.var_48d985c6c720af4b && bundle.var_a4a61889962d4003);
  assert(params.attacker && params.smeansofdeath);

  if(params.smeansofdeath != "MOD_MELEE") {
    return;
  }

  if(!isagent(params.attacker)) {
    return;
  }

  if(params.attacker.var_5db68ac344008297) {
    return;
  }

  if(bundle.var_feb4d70d7c3ca8a1) {
    var_fc2507aca41973ca = params.attacker namespace_56c17948148b183f::function_93ea8042dfa88681();
    assert(var_fc2507aca41973ca, "<dev string:x24>");

    if(var_fc2507aca41973ca > bundle.var_feb4d70d7c3ca8a1) {
      return;
    }
  }

  if(bundle.var_48d985c6c720af4b > randomfloat(1)) {
    params.attacker namespace_756f197ace00fa07::function_b9db4da0435f78c6(self, bundle.var_a4a61889962d4003);
    params.attacker thread namespace_756f197ace00fa07::shock_fx(self, bundle.var_a4a61889962d4003);

    if(bundle.var_12feeb035189719e) {
      params.attacker thread function_cb3179e3cb35275f(bundle.var_a4a61889962d4003 + bundle.var_12feeb035189719e);
    }
  }
}

function private function_cb3179e3cb35275f(time) {
  self endon(#"death_or_disconnect");
  self.var_5db68ac344008297 = 1;
  wait time;
  self.var_5db68ac344008297 = undefined;
}