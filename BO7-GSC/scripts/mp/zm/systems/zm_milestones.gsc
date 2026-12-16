/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_milestones.gsc
***************************************************/

#using scripts\mp\currency.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;

#namespace namespace_959ce9e1202b2f83;

function function_5b060a8b1988fdfa() {
  if(!level.gametypebundle.var_31ddb3c45c4638c7) {
    return;
  }

  level callback::add("on_round_end", &function_ad7ad35d507f260);
  level callback::add("on_item_cleanup", &function_5f8f3b4f553fdb68);
}

function function_ad7ad35d507f260(params) {
  var_8d885b4aed0bef01 = zm_utility::get_round_number();

  if(var_8d885b4aed0bef01 % 5 == 0 && var_8d885b4aed0bef01 > 5) {
    foreach(player in level.players) {
      player function_8bfc4687f3c5dc11(var_8d885b4aed0bef01);
    }
  }

  if(var_8d885b4aed0bef01 % 10 == 0 && var_8d885b4aed0bef01 >= 10) {
    foreach(player in level.players) {
      player function_3c8aad3c873b7c61();
    }
  }
}

function function_8bfc4687f3c5dc11(var_8d885b4aed0bef01) {
  var_96f211c4c670ed6c = function_856a48c85487dd64(var_8d885b4aed0bef01);
  var_4819cb2bfbc9d2e4 = var_96f211c4c670ed6c * 100;
  var_4819cb2bfbc9d2e4 = clamp(var_4819cb2bfbc9d2e4, 0, 500);
  currency::add_currency_amount(#"salvage", var_4819cb2bfbc9d2e4);
}

function function_3c8aad3c873b7c61() {
  var_8c5174fd0f8f0f4f = 50 * self.var_de7f96341fb651b * 0.5;
  currency::add_currency_amount(#"salvage", var_8c5174fd0f8f0f4f);
  self.var_de7f96341fb651b = 0;
}

function function_856a48c85487dd64(var_8d885b4aed0bef01) {
  var_96f211c4c670ed6c = 1;

  switch (var_8d885b4aed0bef01) {
    case 10:
      var_96f211c4c670ed6c = 1;
      break;
    case 15:
      var_96f211c4c670ed6c = 2;
      break;
    case 20:
      var_96f211c4c670ed6c = 3;
      break;
    case 25:
      var_96f211c4c670ed6c = 4;
      break;
    default:
      var_96f211c4c670ed6c = 5;
      break;
  }

  return var_96f211c4c670ed6c;
}

function function_119537b4e13c53d7(var_8d885b4aed0bef01) {
  var_f9a27181ae672a4f = 1;

  switch (var_8d885b4aed0bef01) {
    case 10:
      var_f9a27181ae672a4f = 2;
      break;
    case 15:
      var_f9a27181ae672a4f = 3;
      break;
    case 20:
      var_f9a27181ae672a4f = 4;
      break;
    default:
      var_f9a27181ae672a4f = 5;
      break;
  }

  return var_f9a27181ae672a4f;
}

function function_5f8f3b4f553fdb68(params) {
  if(params.item.type === "zmloot_salvage_perplayer" && isDefined(params.item.owningplayer) && params.var_2e80bd8758e422d9) {
    params.item.owningplayer.var_de7f96341fb651b++;
  }
}