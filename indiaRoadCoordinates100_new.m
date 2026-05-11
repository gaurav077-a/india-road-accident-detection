function [lat, lon, state] = indiaRoadCoordinates100_new(idx)
%#codegen

% ---- ROAD COORDINATES (60 entries) ----
coords = [ ...
25.9546 86.7944;
26.1000 86.9000;
25.8500 86.7500;
26.2000 87.0000;
28.7041 77.1025;
19.0760 72.8777;
13.0827 80.2707;
22.5726 88.3639;
12.9716 77.5946;
17.3850 78.4867;
23.2599 77.4126;
21.1702 72.8311;
26.9124 75.7873;
30.7333 76.7794;
31.1048 77.1734;
32.7266 74.8570;
24.5854 73.7125;
20.2961 85.8245;
15.2993 74.1240;
9.9312 76.2673;
8.5241 76.9366;
11.0168 76.9558;
18.5204 73.8567;
16.5062 80.6480;
27.1767 78.0081;
29.9457 78.1642;
34.0837 74.7973;
25.3176 82.9739;
23.0225 72.5714;
21.2514 81.6296;
26.8467 80.9462;
24.7914 85.0002;
27.3314 88.6138;
23.6102 85.2799;
10.8505 76.2711;
22.7196 75.8577;
20.9517 85.0985;
28.6139 77.2090;
25.9546 86.7944;
26.0500 86.8200;
25.9800 86.7600;
26.1200 86.9100;
25.8700 86.7400;
26.1800 86.9900;
25.9600 86.8000;
26.0900 86.8800;
25.9200 86.7200;
26.1500 86.9500;
25.9900 86.8100;
26.0700 86.8600;
25.9400 86.7800;
26.1100 86.9200;
25.9000 86.7000;
26.2000 87.0500;
25.9700 86.8300;
26.0300 86.7900;
25.9100 86.7100;
26.1600 86.9600 ];

states = { ...
'Bihar','Bihar','Bihar','Bihar','Delhi','Maharashtra','Tamil Nadu','West Bengal', ...
'Karnataka','Telangana','Madhya Pradesh','Gujarat','Rajasthan','Punjab','Himachal Pradesh','Jammu & Kashmir', ...
'Rajasthan','Odisha','Goa','Kerala','Kerala','Tamil Nadu','Maharashtra','Andhra Pradesh', ...
'Uttar Pradesh','Uttarakhand','Jammu & Kashmir','Uttar Pradesh','Gujarat','Chhattisgarh', ...
'Uttar Pradesh','Bihar','Sikkim','Jharkhand','Kerala','Madhya Pradesh','Odisha','Delhi', ...
'Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar', ...
'Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar','Bihar' };

% ---- SAFE INDEXING ----
maxN = size(coords,1);
idx = min(idx, maxN);

lat   = coords(idx,1);
lon   = coords(idx,2);
state = states{idx};

end
