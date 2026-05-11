function [latitude, longitude] = Telegram_Alert(accident)
%#codegen

coder.extrinsic('sendTelegramBot_new');
coder.extrinsic('peopleData100_new');
coder.extrinsic('randi');

persistent sent lat lon
if isempty(sent)
    sent = false;
    lat = 0;
    lon = 0;
end

if accident && ~sent
    idx = randi(60);   % must match coordinate count

    [name, state, lat, lon] = peopleData100_new(idx);
    sendTelegramBot_new(lat, lon, name, state);

    sent = true;
end

if ~accident
    sent = false;
end

% Output SAME values that were sent to Telegram
latitude  = lat;
longitude = lon;

end
