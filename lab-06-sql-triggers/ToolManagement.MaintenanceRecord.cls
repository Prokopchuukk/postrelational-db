/// Запис журналу технічного обслуговування
Class ToolManagement.MaintenanceRecord Extends %Persistent
{

Property ServiceDate As %Date [ InitialExpression = {+$Horolog}, Required ];

Property WorkType As %String [ Required ];

Property Notes As %String(MAXLEN = 250) [ Required ];

Relationship Tool As ToolManagement.Tool [ Cardinality = parent, Inverse = MaintenanceLogs ];

Property Technician As ToolManagement.Employee [ Required ];

Query GetServiceHistory() As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID,
           Tool->InventoryNumber AS InvNum,
           Tool->Name AS ToolName,
           ServiceDate,
           WorkType,
           Technician->FullName AS TechName
    FROM ToolManagement.MaintenanceRecord
    ORDER BY ServiceDate DESC
}

}