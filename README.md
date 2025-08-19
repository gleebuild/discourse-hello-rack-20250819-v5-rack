# discourse-hello-rack-20250819-v5-rack

Safest possible implementation:
- Adds `/hello` using a pure Rack endpoint (no controller, no engine)
- Adds a header button (front-end pages only)

Install:
```bash
cd /var/discourse/plugins
unzip discourse-hello-rack-20250819-v5-rack.zip
cd /var/discourse && sudo ./launcher rebuild app
```
