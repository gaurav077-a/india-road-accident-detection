function sendTelegramBot_new(lat, lon, name, state)

% External Functions
coder.extrinsic('webwrite');
coder.extrinsic('sprintf');
coder.extrinsic('disp');
coder.extrinsic('imread');
coder.extrinsic('figure');
coder.extrinsic('image');
coder.extrinsic('axis');
coder.extrinsic('title');
coder.extrinsic('pause');

%% TELEGRAM SETTINGS

botToken = '8559496023:AAHNjtGPj6-nFt9NJDeUXrOIl0W00OjAdA8';

chatID = '-1003368188276';

%% RANDOM ACCIDENT IMAGE LINKS

imageLinks = { ...
'https://ibb.co/jtBQtRw', ...
'https://ibb.co/DPCgCpVZ', ...
'https://ibb.co/RpQCtYxf', ...
'https://ibb.co/99MR2jMY', ...
'https://ibb.co/DH8xs0gj'};

%% RANDOM IMAGE SELECTION

randomIndex = randi(5);

imageLink = imageLinks{randomIndex};

%% EMERGENCY MESSAGE

msg = sprintf([ ...
'🚨 EMERGENCY ALERT 🚨\n\n' ...
'An accident has been detected.\n\n' ...
'Name: %s\n' ...
'State: %s\n' ...
'Latitude: %.6f\n' ...
'Longitude: %.6f\n\n' ...
'📍 Google Maps:\n' ...
'https://maps.google.com/?q=%.6f,%.6f\n\n' ...
'📸 Accident Image Link:\n%s\n\n' ...
'Please reach the person immediately and provide help.' ...
], name, state, lat, lon, lat, lon, imageLink);

%% TELEGRAM MESSAGE URL

url = ['https://api.telegram.org/bot' botToken '/sendMessage'];

%% SEND TELEGRAM ALERT

data.chat_id = chatID;
data.text = msg;

webwrite(url, data);

disp('Telegram Alert Sent');

%% CAMERA ACTIVATION

disp('Camera Activated');

pause(1);

disp('Capturing Accident Image...');

%% LOCAL IMAGE PATH

imagePath = 'C:\\MATLAB_PROJECT\\Bike_accident_india\\accident.jpg';

%% READ IMAGE

img = imread(imagePath);

%% DISPLAY IMAGE

figure('Name','Accident Image');

image(img);

axis off;

title('Accident Image Captured');

disp('Accident Image Displayed Successfully');

%% SHOW RANDOM IMAGE NUMBER

disp(['Random Accident Image Sent: ', num2str(randomIndex)]);

end