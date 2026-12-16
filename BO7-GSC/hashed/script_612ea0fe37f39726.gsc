/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_612ea0fe37f39726.gsc
**********************************************/

#using script_459d37d348a75c7f;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\laststand;
#using scripts\mp\loot\common_item;
#using scripts\mp\utility\player;

#namespace namespace_56002793607806bb;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"permanent_self_revive", &init);
}

function init() {
  utility::registersharedfunc(#"permanent_self_revive", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"permanent_self_revive", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
}

function private function_9fa013dd9c4681cb(rarity) {
  var_337abaf6a67108d0 = level.var_5ff959d4abc65644[#"permanent_self_revive"][rarity];

  if(!self.var_e0b781470a1e9e1e) {
    self.var_e0b781470a1e9e1e = 0;
  }

  self.var_3c8cdaf84b22d698 = {
    #var_a86bc7f23125c802: var_337abaf6a67108d0.var_f9bd997663f4b027, #var_72a0e3164190bb28: var_337abaf6a67108d0.var_4e8f005955351cc3, #var_eacbf2fc79e9e24d: var_337abaf6a67108d0.var_68d6cc4b29d19d00, #var_ae1f201819126eb1: var_337abaf6a67108d0.var_eac72a1cd79e6d2e, #var_9f56495008d9ffc7: var_337abaf6a67108d0.var_aa024dc9bc7a8c5c, #var_585c34a6ae834662: var_337abaf6a67108d0.var_d8659bb63e25f952, #var_1d929650ea6640ac: var_337abaf6a67108d0.var_280eb79e76fb8b93
  };

  if(self.var_8ced936d5040c948 != rarity && self.var_3c8cdaf84b22d698.var_585c34a6ae834662) {
    self.var_8ced936d5040c948 = rarity;
    self.var_e0b781470a1e9e1e = 0;
  }

  if(!self.var_e0b781470a1e9e1e && self.var_3c8cdaf84b22d698.var_1d929650ea6640ac) {
    assert(!callback::exists(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb));
    callback::add(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb);
  }

  if(var_337abaf6a67108d0.var_ed58dc69d6b26cae > 0) {
    if(var_337abaf6a67108d0.var_70f9a519c46cbc6 && !player::isinlaststand()) {
      function_9dbbbac58e79c319(var_337abaf6a67108d0.var_ed58dc69d6b26cae, var_337abaf6a67108d0.var_4295b500f23653e5);
    }

    thread function_3539a4e23b7d01(var_337abaf6a67108d0);
  }

  return true;
}

function private function_c51f1692ecb73bfe() {
  self notify(#"hash_4cee24f5daf46f3d");
  self.var_3c8cdaf84b22d698 = undefined;

  if(callback::exists(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb)) {
    callback::remove(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb);
  }

  if(callback::exists(#"player_damaged", &function_b99b228c2297acc5)) {
    callback::remove(#"player_damaged", &function_b99b228c2297acc5);
  }
}

function private function_3539a4e23b7d01(var_337abaf6a67108d0) {
  self endon(#"hash_4cee24f5daf46f3d");
  self endon(#"disconnect");

  if(!var_337abaf6a67108d0.var_ed58dc69d6b26cae) {
    assertmsg("<dev string:x24>");
    return;
  }

  var_6a20c6eb922a4f7d = var_337abaf6a67108d0.var_ed58dc69d6b26cae;
  var_18b7ec9be247bc71 = var_337abaf6a67108d0.var_8e44c3778fab7363;
  var_2f43168b814290d2 = var_337abaf6a67108d0.var_4295b500f23653e5;
  childthread function_8137337548bbee5();

  while(true) {
    if(!laststand::hasselfrevivetoken()) {
      var_2f8d0f8b5f8e54d5 = gettime();
      var_3031a47e1bb17ee2 = var_18b7ec9be247bc71;

      while(var_3031a47e1bb17ee2 > 0) {
        msg = utility::waittill_any_in_array_or_timeout(["skill_pick_up_self_revive_kit", "last_stand_enter"], var_3031a47e1bb17ee2);

        switch (msg) {
          case #"hash_901cfdf0703dc8f0":
          case #"hash_d4dde12b38318c68":
            var_3031a47e1bb17ee2 = 0;
            break;
          case #"hash_ec32e45981a4acef":
            var_3031a47e1bb17ee2 -= (gettime() - var_2f8d0f8b5f8e54d5) * 0.001;
            self waittill(#"last_stand_exit");
            var_2f8d0f8b5f8e54d5 = gettime();
            break;
          default:
            assertmsg(0, "<dev string:x84>" + msg);
            break;
        }
      }

      function_9dbbbac58e79c319(var_6a20c6eb922a4f7d, var_2f43168b814290d2);
    }

    wait 0.5;
  }
}

function private function_9dbbbac58e79c319(var_6a20c6eb922a4f7d, var_2f43168b814290d2) {
  if(!laststand::hasselfrevivetoken()) {
    laststand::function_39844c1e879cc048(var_6a20c6eb922a4f7d);
    thread function_bdb79f977770a2b8(var_2f43168b814290d2, var_6a20c6eb922a4f7d);
  }
}

function private function_8137337548bbee5() {
  while(true) {
    if(laststand::hasselfrevivetoken()) {
      self notify(#"skill_pick_up_self_revive_kit");
    }

    waitframe();
  }
}

function private function_bdb79f977770a2b8(var_2f43168b814290d2, var_6a20c6eb922a4f7d) {
  var_3c62c451ce8767f8 = getscriptbundle(var_2f43168b814290d2);
  common_item::function_2e0436a8625e3515(var_3c62c451ce8767f8, var_6a20c6eb922a4f7d, undefined);
}

function private function_76e86b709b51b4eb(params) {
  if(self.health - params.idamage > 0) {
    return;
  }

  params.idamage = self.health - 1;
  assert(!callback::exists(#"player_damaged", &function_b99b228c2297acc5));
  callback::add(#"player_damaged", &function_b99b228c2297acc5);
  self.var_e0b781470a1e9e1e = 1;
  assert(callback::exists(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb));
  callback::remove(#"hash_652eb614ba902b3d", &function_76e86b709b51b4eb);
}

function private function_b99b228c2297acc5(params) {
  if(self.var_3c8cdaf84b22d698.var_ae1f201819126eb1 > 0) {
    var_217231e4e27f898a = {
      #duration: self.var_3c8cdaf84b22d698.var_ae1f201819126eb1, #var_15e4e2ed38ff71d1: self.var_3c8cdaf84b22d698.var_a86bc7f23125c802, #var_332214a1d7a1cdf5: self.var_3c8cdaf84b22d698.var_72a0e3164190bb28, #scriptable_part: self.var_3c8cdaf84b22d698.var_eacbf2fc79e9e24d, #id: "permanent_self_revive_invulnerability"};
    thread utility::callsharedfunc(#"skills", #"hash_f097fe7d59e53293", var_217231e4e27f898a);
  }

  if(self.var_3c8cdaf84b22d698.var_9f56495008d9ffc7 > 0) {
    self.health = int(self.maxhealth * self.var_3c8cdaf84b22d698.var_9f56495008d9ffc7);
  }

  assert(callback::exists(#"player_damaged", &function_b99b228c2297acc5));
  callback::remove(#"player_damaged", &function_b99b228c2297acc5);
}