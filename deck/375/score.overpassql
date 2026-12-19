// Syntax42 OpenStreetMap OverpassQL Query
[out:json][timeout:25];

area["name"="Cambridge"]["boundary"="administrative"]->.searchArea;

(
  node["amenity"="library"](area.searchArea);
  way["building"]["building:levels"](if:number(t["building:levels"]) * 6 >= 42)(area.searchArea);
  relation["route"="bicycle"]["network"](area.searchArea);
);

out body;
>;
out skel qt;
