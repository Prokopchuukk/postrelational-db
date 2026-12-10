/// Електроінструмент
Class ToolManagement.PowerTool Extends ToolManagement.Tool
{

Property PowerWatts As %Integer(MAXVAL = 3500, MINVAL = 100) [ Required ];

Property Voltage As %Integer(VALUELIST = ",12,18,220,380") [ InitialExpression = 220, Required ];

}