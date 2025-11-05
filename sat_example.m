clear;
%% Define mission and constellation parameters
mission.StartDate = datetime(2025, 01, 01, 12, 09, 36); %start time of observation
SampleTime=60*15;%15 minute sample time
tleFile = "telesat.tle"; %TLE for the constellation
scenario = satelliteScenario(mission.StartDate, mission.StartDate + days(1), SampleTime);
[SatID,CatNum,Epoch_time,Inclination,RAAN,Ecc,AOP,MA,MM,POR,Smajor,Sminor,TA]=readtle(tleFile);
sat = satellite(scenario,Smajor,Ecc,Inclination,RAAN,AOP,MA);
%% Define ground station locations
filename="GW_locations_Starlink.xlsx"; %read excel for gateway placement. The excel has <Lon;Lat;GS_Name> https://starlinkinsider.com/starlink-gateway-locations/
gs_count=20;%number of ground stations to-be-considered
GW=readtable(filename);
[scenario,gs] = GetGateways(GW,scenario,gs_count);%add ground stations to the scenario
%% Estimate satellite access intervals to ground stations/other satellites
[ground_access,sat_access,intervals] = GetAccessData(sat,gs);
%% Obtain the position and velocity of the satellite in the geographic frame for each time interval of 1 minute (returns the position as [lat; lon; altitude], where lat and lon are latitude and longitude in degrees and altitude is the height above the surface of the Earth in meters. The velocity returned is in the North-East-Down (NED) frame.)
[position,velocity] = states(sat,"CoordinateFrame","geographic");
%% Save workspace variables
% save('scenario');
%% View Satellite Scenario
viewer3D = satelliteScenarioViewer(scenario);
