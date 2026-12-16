/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26bf705f44166c60.gsc
**********************************************/

#using script_6dfd03280678b65d;
#using scripts\common\callbacks;

#namespace namespace_cea28acaed2cadc3;

function function_fe0238d0c9188fdb() {
  callback::get_template(self.animsetname) callback::add("on_is_crawling_changed", &function_d0ef421a81742978);
}

function function_4e89ce88f65464e3() {
  self.var_6528526395085bc = [];
  self.var_6528526395085bc["is_crawling"] = namespace_b76ff2659823e89d::is_crawling();
}

function private function_d0ef421a81742978(params) {
  self.var_6528526395085bc["is_crawling"] = int(namespace_b76ff2659823e89d::is_crawling());
}