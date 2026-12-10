/// Електроінструмент
Class ToolManagement.PowerTool Extends ToolManagement.Tool
{

Property PowerWatts As %Integer(MINVAL = 1) [ Required ];

Property Voltage As %Integer [ InitialExpression = 220, Required ];

}