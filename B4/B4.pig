crop_data = LOAD 'B4.input' USING PigStorage(',') AS (State_Name:chararray, District_Name:chararray, Crop_Year:int, Season:chararray, Crop:chararray, Area:double, Production:double);
crop_prod = FILTER crop_data BY State_Name != 'State_Name';

by_crop = GROUP crop_prod BY Crop;
total_production = FOREACH by_crop GENERATE group AS Crop, SUM(crop_prod.Production) AS Total_Production;
DUMP total_production;

by_crop_year = GROUP crop_prod BY (Crop, Crop_Year);
average_production = FOREACH by_crop_year GENERATE group.Crop AS Crop, group.Crop_Year AS Crop_Year, AVG(crop_prod.Production) AS Avg_Production;
DUMP average_production;

karnataka_crops = FILTER crop_prod BY State_Name == 'Karnataka';
DUMP karnataka_crops;

after_2010 = FILTER crop_prod BY Crop_Year > 2010;
area_by_crop = GROUP after_2010 BY Crop;
total_area = FOREACH area_by_crop GENERATE group AS Crop, SUM(after_2010.Area) AS Total_Area;
DUMP total_area;
