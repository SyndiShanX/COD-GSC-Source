/*****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\aitypes\zombie_base\zombie_base_knockdown.gsc
*****************************************************************/

#using script_3b78d23dad7ec5be;
#using scripts\aitypes\zombie_base\zombie_base_dismemberment;
#using scripts\common\callbacks;
#using scripts\common\values;

#namespace zombie_base_knockdown;

function function_985eec90f99a687b() {
  callback::get_template(self.animsetname) callback::add("on_zombie_ai_damaged", &on_damaged);
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &on_is_crawling_changed);
}

function function_578cd83f268c0cc3() {
  self.var_fdef03e624fbbbda = self.health * 0.01;
}

function private on_damaged(params) {
  if(isexplosivedamagemod(params.smeansofdeath) && (!isDefined(params.einflictor) || !params.einflictor.prevent_knockdown) && !function_49dc4fbcd837f760(params.sweapon)) {
    var_834d2fe4fbff807 = params.einflictor.var_834d2fe4fbff807;

    if(var_834d2fe4fbff807) {
      if(randomint(100) > var_834d2fe4fbff807) {
        return params.idamage;
      }
    }

    if(params.idamage > self.var_fdef03e624fbbbda) {
      if(!self.var_d6894f01a36b4ff3.var_f001a67fabfe81b9) {
        zombie_knockdown::function_a113e6ee43535d37(params.vpoint, params.idamage);
      }
    }
  }

  return params.idamage;
}

function private on_is_crawling_changed(params) {
  val::set("is_crawling", "disallow_knockdown", zombie_base_dismemberment::is_crawling());
}

function private function_49dc4fbcd837f760(weapon_object) {
  if(isDefined(weapon_object) && isDefined(weapon_object.basename) && isDefined(level.var_ef6fc50ff40f47a8)) {
    if(arraycontains(level.var_ef6fc50ff40f47a8, weapon_object.basename) || arraycontains(level.var_ef6fc50ff40f47a8, getweaponrootstring(weapon_object))) {
      return true;
    }
  }

  return false;
}