/// Вимірювальний інструмент
Class ToolManagement.MeasuringTool Extends ToolManagement.Tool
{

Property AccuracyMm As %Float(MINVAL = 0.0001) [ Required ];

Property Certifications As list Of %String;

}