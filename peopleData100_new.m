function [name, state, lat, lon] = peopleData100_new(idx)

name = peopleNames100_new(idx);
[lat, lon, state] = indiaRoadCoordinates100_new(idx);

end
