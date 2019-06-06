while (<>) {
    if (/NS_AVAILABLE\(/){
	($mac, $ios) = /NS_AVAILABLE\(([0-9_]+), ?([0-9_]+)\)/;
	$mac =~ s/_/\./;
	$ios =~ s/_/\./;
	$mac = "macos($mac)";
	$ios = "ios($ios)";
	$_ =~ s/NS_AVAILABLE\(([0-9_]+), ?([0-9_]+)\)/API_AVAILABLE($mac, $ios)/;
    }
    if (/NS_ENUM_AVAILABLE\(/){
	($mac, $ios) = /NS_ENUM_AVAILABLE\(([0-9_]+), ?([0-9_]+)\)/;
	$mac =~ s/_/\./;
	$ios =~ s/_/\./;
	$mac = "macos($mac)";
	$ios = "ios($ios)";
	$_ =~ s/NS_ENUM_AVAILABLE\(([0-9_]+), ?([0-9_]+)\)/API_AVAILABLE($mac, $ios)/;
    }
    if (/NS_AVAILABLE_IOS\(/){
	($mac, $ios) = /NS_AVAILABLE_IOS\(([0-9_]+)\)/;
	$ios =~ s/_/\./;
	$ios = "ios($mac)";
	$_ =~ s/API_AVAILABLE\(([0-9_]+)\)/API_AVAILABLE($ios)/;
    }
    print $_;

}
