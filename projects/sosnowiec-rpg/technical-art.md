# Technical art and content integration

[Engineering notes](README.md) · [Technical art services](../../services/technical-art.md)

The companion catalog contains 23 DFF models, 23 collision files, two texture libraries and 14 declared scenes across two manifests. The layouts include garage, office and workshop examples and a separate urban catalog. Shapes, collision and textures are separate dependencies that can be validated before a scene is activated.

The source validates catalog structure and references, resolves logical asset IDs to allocated engine model slots, imports textures and collisions, replaces meshes and frees owned resources. Scene JSON can reuse catalog entries without embedding their binary data in every scene. The private audit checked both manifests and references but did not render or test collisions in MTA.

The supplied interior manifest labels its generated contents CC0; the city manifest describes generated geometry, textures and fictional signage. This does not establish that the wider gamemode, GTA or third-party assets are owned by WIZZARD Interactive. Portfolio evidence here is the integration and scene workflow; no models, textures or new license are published.
