# In-game phone and social systems

[Engineering notes](README.md) · [CEF integration](ui-and-cef-integration.md)

The phone frontend sends actions to gameplay services through Lua. Contacts, message threads and read state persist through server handlers. Call state can route through MTA’s native voice conditionally; this is an in-game feature, not telecommunication infrastructure or a tested voice-privacy guarantee.

The source also contains camera/gallery handling and integration with banking, vehicles, map waypoints and other gameplay apps. RejonBook connects profiles, groups, posts and comments to scoped feeds and listings. The backend is separate from presentation of media or messages; no private player content is reproduced.

The owner’s 05.5.6.18 report noted the usual phone entry point failed. Source paths and recovery UI do not establish end-to-end availability of the phone, voice, social or marketplace flows.
