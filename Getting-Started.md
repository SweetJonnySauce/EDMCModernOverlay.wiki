Short quickstart for EDMC plugin authors who want to draw overlays using EDMCModernOverlay

Overlays consist of text or simple graphical objects called payloads. Payloads are drawn on a canonical 1280 x 960 window. EDMCModernOverlay handles all the scaling for different monitor and window sizes.

# Send your first text payload
EDMCModernOverlay keeps the legacy `edmcoverlay` interface so existing plugins keep working. 

```python
import edmcoverlay

overlay = edmcoverlay.Overlay()
overlay.send_message(
    msgid="myplugin-hello",
    text="Hello, overlay!",
    color="white",
    x=20,
    y=20,
    ttl=5,
    size="normal",
)
```

| Parameter | Type | Description |
| --- | --- | --- |
| `msgid` | str | Unique payload ID (used to update/replace the same item). |
| `text` | str | Message text to render. |
| `color` | str | Text color name or hex string. |
| `x` | int | X position in the canonical 1280×960 window. |
| `y` | int | Y position in the canonical 1280×960 window. |
| `ttl` | int | Seconds before auto-clear; default is `4`. |
| `size` | str | Font preset name: `small`, `normal`, `large`, or `huge` (case-insensitive); default is `normal`. |


# Clear a message
Send a clear for the same `msgid` when the overlay should remove it.

```python
overlay.send_raw({"id": "myplugin-hello"})
```
Or send a empty text string or ttl=0 (expire now)
```
overlay.send_message(
    msgid="myplugin-hello",
    text="",
    color="white",
    x=0,
    y=0,
    ttl=0,
    size="normal",
)
```
# Send a rectangle shape
```
overlay.send_shape(
    shapeid="myplugin-box",
    shape="rect",
    color="white",
    fill="#4000ff00",  # or "none" for no fill
    x=100,
    y=100,
    w=200,
    h=80,
    ttl=5,
)
```
# Send a vector image
```python
overlay.send_raw({
    "id": "myplugin-arrow",
    "shape": "vect",
    "color": "#00ffff",
    "ttl": 5,
    "vector": [
        {"x": 100, "y": 100, "color": "#00ffff", "marker": "circle", "text": "Start"},
        {"x": 200, "y": 140, "color": "#00ffff"},
    ],
})
```
In send_raw for shape="vect", the top‑level color becomes the vector’s base_color. It’s used for all line segments and as the fallback for markers/text. Per‑point vector[i]["color"] only affects that point’s marker and label text. It does not change the line segment colors.
Colors are parsed by Qt (QColor): named colors or hex (#RRGGBB / #AARRGGBB). Invalid strings fall back to white.

# FAQs

## What should I use for `msgid`?
Use a stable, lowercase prefix for your plugin, then a semantic suffix for the widget or slot, and finally any sort of unique identifier you may need  e.g. `myplugin-status-01`, `myplugin-alert-1`, `myplugin-dockhint-msg`. Keep it stable across updates so you can replace/clear the same item reliably. Using this naming structure is important for defining plugin groups.

## How do I handle multiple lines of text?
You can add `\n` to your message to get a newline. However, many plugin developers manage multiple lines by handling each line individually. The latter is the preferred approach.

## What is a plugin group and why do I want to define it?
EDMCModernOverlay allows for the grouping of payloads to facilitate placement in the game window and other features such as text justification and background colors. These groupings are defined by the `msgid` prefixes. 

Plugin groups only need to be defined once per plugin and in fact, EDMCModernOverlay ships with several pre-built plugin groups. The recommended good practice is to set your groups via `define_plugin_group` when the plugin starts.

>⚠️ `define_plugin_group` is not compatible with other overlays (EDMCOverlay, edmcoverlay2, etc). If you implement this, make sure to wrap it in a try/catch block and handle the error.

For graphics (typically built using vectors), plugin groups are also needed to make sure the image is scaled uniformly. Without groups, you'll get some pretty interesting results. Here's LandingPad without a defined Plugin Group...
<img width="357" height="307" alt="image" src="https://github.com/user-attachments/assets/3776499b-58ee-4395-a0ff-98943082f6d5" />

## Where is the X/Y relative to my text string?
The X/Y position is the upper left point of the text string.

## Are any other shapes aside from rectangles supported?
No. If you want to do more complex objects, use send_raw and vect images.

## How do I add emojis to my text?
Just include the actual Unicode emoji in the text you send; Modern Overlay is Unicode‑safe end‑to‑end (i.e. `text="Mission logged 📝"`). If you prefer escape names in Python, use N{...} in a normal string (not a raw string). 

