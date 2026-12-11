# Install and operate the standalone lab

Use a separate FiveM development server with [OneSync](https://docs.fivem.net/docs/scripting-reference/onesync/), an [official FXServer artifact](https://docs.fivem.net/docs/server-manual/setting-up-a-server-vanilla/), a valid local Cfx Portal registration key and a compatible GTA V/FiveM client. Initial calibration targets GTA V Legacy. No server, clients, license key, framework or asset binaries are shipped.

## Existing isolated development server

1. Stop the intended **test instance**. Copy the complete folder resources/wizzard_interaction into that instance's resources directory. Do not copy over an existing production resource.
2. Enable OneSync and add **ensure wizzard_interaction** to its isolated server config. Keep your local registration key and any player identifiers out of the project and evidence.
3. Join the test instance and travel to LSIA apron. Storage marker: **X -1287.00, Y -3382.00, Z 13.95**. The ground case and powered cargo cart spawn nearby. The resource does not change player spawns.
4. To remove: stop wizzard_interaction from the test console, remove its ensure line, then remove only its resource directory. Controlled stop cleans tracked entities; a hard server crash is not a transactional save.

## Optional new Windows lab

The script copies only this sample and the selected local stock spawn and session resources into a new directory. It does not install FXServer, download dependencies, change firewall rules or overwrite an existing profile.

~~~powershell
powershell -NoProfile -File .\scripts\Install-Isolated-Lab.ps1 -VanillaResources 'C:\Dev\cfx-server-data\resources'
~~~

If PowerShell policy requires it, use a per-process policy for this known file according to your local security rules; do not change the system policy. Add your registration key in the generated **server.local.cfg** on your own PC, never in the sample ZIP or chat:

~~~cfg
sv_licenseKey "YOUR_LOCAL_CFX_KEY"
~~~

From the generated lab folder:

~~~powershell
powershell -NoProfile -File .\Start-Isolated-Lab.ps1 -FxServerExe 'C:\Dev\FXServer\FXServer.exe'
~~~

In the FiveM F8 console use **connect 127.0.0.1:30272**. The optional helper spawns at the apron using the stock spawnmanager. For two **independent** clients on separate machines, create a second isolated profile with **-Lan** if needed, restrict inbound access to the trusted LAN and connect the second machine to the test host’s private address/port. Do not make the lab internet-accessible or port-forward it. Server-browser connect is disabled in this template; Cfx heartbeat registration cannot be treated as disabled. No firewall configuration is changed by the script.

## Controls and diagnostics

Use the in-world prompts near the case, storage marker, nearby recipient and the cart. **E** pick up/retrieve/place, **G** offer/accept transfer, **H** place on ground, **X** cancel. Use normal GTA vehicle controls to enter and drive. In client F8, **wpi_client** shows the local replica and **wpi_sync** requests a fresh snapshot. Move with normal controls and enter/drive the cart as a normal GTA vehicle. Loading, unloading and transfer are contextual; stop the cart while handling the case. Manually check the stock model offsets on the actual artifact before showing the lab publicly.

Server console commands: **wpi_inspect**, **wpi_reservations**, **wpi_revisions**, **wpi_recovery**, **wpi_reset confirm**. Remote callers need **wpi.inspect** or **wpi.reset** as appropriate. Reset intentionally ends the current epoch and tears down its tracked entities; it is not the normal pickup or transfer path. The default development config does not grant remote admin ACEs. The optional **wpi.use** ACL can limit gameplay requests. Record the FXServer build, FiveM client build, checked IDs and outcomes if running the two-client acceptance.
