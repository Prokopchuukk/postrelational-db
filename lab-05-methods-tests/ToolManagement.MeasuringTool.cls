/// Вимірювальний інструмент
Class ToolManagement.MeasuringTool Extends ToolManagement.Tool
{

Property AccuracyMm As %Float(MAXVAL = 1.0, MINVAL = 0.001) [ Required ];

Property Certifications As list Of %String(POPSPEC = "##class(ToolManagement.PopUtils).CertName():2");

}