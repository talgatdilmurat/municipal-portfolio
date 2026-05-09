# Project 3 — Municipal Service Request GIS Dashboard

**Stack:** ArcGIS Online · Leaflet.js · HTML · JavaScript · CSV

**Outcome:** Raw CSV turned into a live, publicly accessible spatial layer — viewable by anyone with a browser, no desktop GIS required.

**Live links:**
- 🗺 [ArcGIS Map Viewer](https://talgat.maps.arcgis.com/apps/mapviewer/index.html?webmap=f8924e3a2b9140aeb9e65f0b9888b2aa)
- 📊 [ArcGIS Operations Dashboard](https://talgat.maps.arcgis.com/apps/dashboards/152147e339b24fb2ae2f9cb491468849)

An interactive GIS map and operational dashboard of 50 municipal service requests across London, Ontario — published as an ArcGIS Online hosted feature layer, styled by issue type, with a full operations dashboard showing priority breakdown, issue distribution, and a live request list.

## Files

| File | Description |
|------|-------------|
| `index.html` | Interactive Leaflet.js dashboard (open in browser) |
| `london_on_service_requests.csv` | 50-record dataset for ArcGIS Online upload |

## Open the Dashboard

Just open `index.html` in any browser — no server needed.

## Features

- **50 mapped requests** across London, ON wards
- **Colour-coded markers** by issue type (10 types)
- **Ring colour** indicates priority level (Critical/High/Medium/Low)
- **Opacity** reflects status (Resolved requests fade out)
- **Filters**: by issue type, priority, status, and ward
- **Live KPI cards**: total, open, in-progress, resolved counts
- **Bar chart**: request volume by type
- **Click list item** → jumps to map pin + opens popup

## ArcGIS Online Instructions

To replicate this in ArcGIS Online:

1. Open ArcGIS Online → **Content** → **Add Item** → **From your device**
2. Upload `london_on_service_requests.csv`
3. Set **Latitude** = `latitude`, **Longitude** = `longitude`
4. **Style by**: `issue_type` field → Unique values
5. Add second style by `priority` → Size
6. Save to **Map Viewer** → Share to your portfolio
7. Optional: Create an **ArcGIS Dashboard** with KPI widgets and charts

## Issue Types & Colours

| Type | Colour |
|------|--------|
| Pothole | Red |
| Streetlight | Yellow |
| Sidewalk | Orange |
| Parks Maintenance | Green |
| Garbage | Teal |
| Graffiti | Purple |
| Drainage | Blue |
| Abandoned Vehicle | Pink |
| Noise Complaint | Deep Orange |
| Other | Grey |
