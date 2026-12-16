/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ad67fd5a48925d.gsc
*********************************************/

#namespace backpack;

function attachbag(bagmodel) {
  assert(isPlayer(self), "<dev string:x24>");

  if(!level.gametypebundle.showbackpack) {
    return;
  }

  if(isDefined(self.attached_bag)) {
    detachbag();
  }

  self attach(bagmodel, "tag_stowed_back3", 1, 1);

  if(!isDefined(self.operatorcustomization.body)) {
    if(self tagexists("TAG_STOWED_BACKPACK_HIDE")) {
      self hidepart("TAG_STOWED_BACKPACK_HIDE");
    }
  }

  self.attached_bag = bagmodel;
  self notify(#"hash_3d0cee7f594f67ed");
}

function detachbag() {
  assert(isPlayer(self), "<dev string:x5f>");

  if(!level.gametypebundle.showbackpack || !isDefined(self.attached_bag)) {
    return;
  }

  self detach(self.attached_bag, "tag_stowed_back3");
  self.var_93f641b22a146494 = self.attached_bag;
  self.attached_bag = undefined;
  self notify(#"hash_bd51c09475b9c46b");
}