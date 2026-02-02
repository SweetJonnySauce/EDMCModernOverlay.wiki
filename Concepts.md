Current status: WIP

In this wiki, we will cover some Overlay concepts to help you build your mental model of how the overlay works. Capitalized terms are defined below in the Terms section of this doc.


## What is EDMCModernOverlay
At a high level, EDMCModernOverlay is a plugin for EDMC. By itself, EDMCModernOverlay doesn't do anything to enrich the game experience. It does however act as a conduit for other Plugins to display on-screen messages (called Payloads). Without EDMCModernOverlay (or a legacy overlay), Plugins would need to handle any sort of on-screen display directly in their respective codebases.

## How are Payloads configured
Payloads are configured by the sending Plugin. Typically the Plugin developer will define at least X/Y placement, color, size, Time To Live (TTL), and information to display. 



# Terms

## EDMC
The acronym for EDMarketConnector.

## Overlay
An EDMC plugin that handles the undifferentiated heavy lifting of displaying Payloads on-screen. EDMCModernOverlay, edmcoverlay, and edmcoverlay2 are examples of Overlay plugins.

## Payloads
An atomic message or shape that is sent to an Overlay to be displayed on screen. As of the writing of this wiki the types of Payloads available are text messages (`send_message`), rectangular shapes (`send_shape`), and vector images (`send_raw`)

## Plugins
Any plugin other than the Overlay that sends Payloads to be displayed on-screen.