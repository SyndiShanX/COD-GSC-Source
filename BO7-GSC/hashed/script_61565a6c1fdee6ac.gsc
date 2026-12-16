/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_61565a6c1fdee6ac.gsc
**********************************************/

#namespace ftue_cash;

function function_c3cf26ea2570b7a4() {
  return self.plundercount;
}

function function_67b4deb4d61d4d90() {
  return getdvarint(@ "scr_br_plunder_start_amount", 0);
}

function function_e0f6f50293235438(callback, cashitem) {
  self endon(#"death_or_disconnect");

  if(isDefined(cashitem)) {
    level waittill("pickedupweapon_kill_callout_" + cashitem.type + cashitem.origin);
  } else {
    self waittill("self_pickedupitem_" + "plunder");
  }

  self[[callback]]();
}

function function_8fb1f467dcab16c9(cashitem) {
  if(!isDefined(cashitem)) {
    return false;
  }

  itemtype = cashitem.type;
  itemstate = cashitem getscriptablepartstate(itemtype);
  return itemstate != "hidden";
}

function function_11d35b17ca7c28ef(params) {
  assert(isDefined(params));
  assert(isDefined(params.amount));
  return function_70958f50260d2af8(params.amount);
}

function function_70958f50260d2af8(amount) {
  return self.plundercount * 10 >= amount;
}