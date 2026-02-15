void mount(int in_slot, item in_item) {
	visit_url("inventory.php?action=docodpiece&pwd=" + my_hash());
	visit_url("choice.php?whichchoice=1588&which="+in_slot+"&option=1&iid="+to_int(in_item)+"&pwd=" + my_hash(), true);
}
void main(string args) {
	string regex = "([1-5]) (.*)";
	matcher m = create_matcher(regex, args);
	if(!m.find() || m.group(1) == "" || m.group(2) == "") {
		print("must provide slot and item", "red");
		return;
	}
	
	int in_slot = to_int(m.group(1));
	item in_item = to_item(m.group(2));
	
	if(in_slot > 5 || in_slot < 1) {
		print("slot must be 1-5", "red");
		return;
	}
	if(item_amount(in_item) < 1) {
		print("don't have that item", "red");
		return;
	}
	
	mount(in_slot, in_item);
}