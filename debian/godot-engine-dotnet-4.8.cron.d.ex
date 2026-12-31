#
# Regular cron jobs for the godot-engine-dotnet-4.8 package.
#
0 4	* * *	root	[ -x /usr/bin/godot-engine-dotnet-4.8_maintenance ] && /usr/bin/godot-engine-dotnet-4.8_maintenance
