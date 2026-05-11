function sendStatusToBlynk(accident, lat, lon, safe, warning, danger)
%#codegen
coder.extrinsic('webread','sprintf');

token = 'rahUQsF6ZYpRNnFVqT9NoXzh_ulCdQz2';

% Convert all to uint8
accident = uint8(accident);
safe     = uint8(safe);
warning  = uint8(warning);
danger   = uint8(danger);

%% Existing Signals (UNCHANGED)

% LED (V0)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V0=%d', ...
    token, accident));

% Latitude (V1)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V1=%.6f', ...
    token, lat));

% Longitude (V2)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V2=%.6f', ...
    token, lon));

%% New Risk Level Signals

% Safe (V4)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V4=%d', ...
    token, safe));

% Warning (V5)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V5=%d', ...
    token, warning));

% Danger (V6)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V6=%d', ...
    token, danger));

%% Status Label (Updated but compatible)

if accident == 1
    status = 'ACCIDENT DETECTED';
elseif danger == 1
    status = 'DANGER';
elseif warning == 1
    status = 'WARNING';
else
    status = 'SAFE';
end

% Status Label (V3)
webread(sprintf( ...
    'https://blynk.cloud/external/api/update?token=%s&V3=%s', ...
    token, status));

end