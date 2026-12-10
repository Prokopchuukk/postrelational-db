/// Вимірювальний інструмент
Class ToolManagement.MeasuringTool Extends ToolManagement.Tool
{

Property AccuracyMm As %Float(MINVAL = 0.0001) [ Required ];

Property Certifications As list Of %String;

Query ByAccuracy(maxAccuracy As %Float = 0.05) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, InventoryNumber, Name, AccuracyMm, Passport_SerialNumber AS SerialNum
    FROM ToolManagement.MeasuringTool
    WHERE AccuracyMm <= :maxAccuracy
    ORDER BY AccuracyMm ASC
}

}