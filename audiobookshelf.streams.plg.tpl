<?xml version='1.0' standalone='yes'?>

<!DOCTYPE PLUGIN [
<!ENTITY name      "audiobookshelf.streams">
<!ENTITY author    "Hunter Clipper">
<!ENTITY version   "2026.12.04b">
<!ENTITY pluginURL "https://raw.githubusercontent.com/Hunter-Clipper/audiobookshelf-streams/main/audiobookshelf.streams.plg">
]>

<PLUGIN name="&name;" author="&author;" version="&version;" pluginURL="&pluginURL;" support="https://forums.unraid.net/topic/201341-audiobookshelf-streams-see-who-is-listening-from-the-unraid-dashboard/" icon="headphones" min="6.12.0">

<CHANGES>
<![CDATA[
###2026.12.04b
- The Support Thread link on the Plugins page now points to the Unraid
  forum support thread.

###2026.12.04a
- Hardening from the Community Applications review: the user-name cache
  now lives in a root-only directory (no more fixed, predictable file in
  /tmp that a symlink could redirect); the cover proxy only passes through
  raster images (no SVG) with nosniff; and the saved API token is no longer
  sent to a different server URL - changing the URL requires entering the
  token again, both when testing and when saving.
- Fixed updates not replacing the plugin's files. Unraid's installer only
  overwrites an existing file when it finds a <SHA256> child element for it;
  this plugin emitted the hash as an attribute, which the installer ignores,
  so an update changed the version number but kept the old files. Verified by
  running Unraid's own installer script: upgrading now replaces every file.
- Removes the old world-writable user-name cache file left in /tmp.

###2026.11.19c
- Removed the stop-session button. It called an Audiobookshelf endpoint
  that closes the session on the server but cannot stop the player, and
  Audiobookshelf can exit if that call errors while a client is still
  syncing. The plugin is now read-only.

###2026.11.19b
- Corrected the name capitalization to "Audiobookshelf Streams".

###2026.11.19a
- Plugin now shows as "Audiobookshelf Streams" with a description on the
  Plugins page.

###2026.11.19
- Initial release. Dashboard tile showing which Audiobookshelf users are
  Listening, Paused or Connected, with cover, title/author, progress bar,
  device, a stop-session button and auto-refresh. Settings under
  Settings > Utilities > Audiobookshelf Streams (server URL, admin API token,
  refresh interval, paused threshold, self-signed TLS option, Test connection).
]]>
</CHANGES>

<!--
Copyright 2026, Hunter Clipper
Audiobookshelf Streams - see who is listening on Audiobookshelf from the
Unraid Dashboard.
-->

{{FILES}}

<!-- POST-INSTALL SCRIPT -->
<FILE Run="/bin/bash">
<INLINE>
<![CDATA[
rm -f /tmp/audiobookshelf.streams.users.json
echo ""
echo "-----------------------------------------------------------"
echo " audiobookshelf.streams has been installed."
echo " Version: 2026.12.04b"
echo ""
echo " Add your server URL and admin API token under"
echo " Settings > Utilities > Audiobookshelf Streams."
echo "-----------------------------------------------------------"
echo ""
]]>
</INLINE>
</FILE>

<!-- REMOVE SCRIPT -->
<FILE Run="/bin/bash" Method="remove">
<INLINE>
<![CDATA[
rm -rf /usr/local/emhttp/plugins/audiobookshelf.streams
rm -rf /boot/config/plugins/audiobookshelf.streams
rm -rf /tmp/audiobookshelf.streams
]]>
</INLINE>
</FILE>

</PLUGIN>
