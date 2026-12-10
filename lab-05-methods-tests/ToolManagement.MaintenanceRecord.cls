/// Запис журналу технічного обслуговування
Class ToolManagement.MaintenanceRecord Extends (%Persistent, %Library.Populate)
{

Property ServiceDate As %Date [ InitialExpression = {+$Horolog}, Required ];

Property WorkType As %String(POPSPEC = "##class(ToolManagement.PopUtils).WorkTypeGen()") [ Required ];

Property Notes As %String(MAXLEN = 250, POPSPEC = "Mission()") [ Required ];

Relationship Tool As ToolManagement.Tool [ Cardinality = parent, Inverse = MaintenanceLogs ];

Property Technician As ToolManagement.Employee [ Required ];

}