## I'm seeing plugin groups in the Overlay Controller that are duplicate or don't make sense.
The Overlay Controller maintains a cache of plugin groups. It maintains this cache so it knows where the overlay is placed even if it isn't being currently displayed on the screen. There are situations where updates to plugins could cause duplicate or incorrect cache entries. If you see this happen you will want to reset the Overlay Controller cache.

## How do I reset the Overlay Controller cache?
1. Go to EDMC Settings (File > Settings)
1. Navigate to the EDMCModernOverlay tab
1. Hit the "Reset Cached Values" button
<img width="778" height="452" alt="image" src="https://github.com/user-attachments/assets/d6a021c6-79a6-409b-b5c2-abf8eb94a548" />

## How come I don't see the plugin I installed in the Overlay Controller drop down box?
That's expected under certain conditions. EDMCModernOverlay populates the cache when it first "sees" the overlay on screen. You will want to trigger the action in-game to see the overlay (i.e. Dock at a station so the LandingPad graphic is shown). Once you do that, you can then manipulate it in the Overlay Controller.

## I reset the Overlay Controller cache and now there's nothing in the Overlay Controller drop down box!
See the FAQ "How come I don't see the plugin I installed in the Overlay Controller drop down box?"