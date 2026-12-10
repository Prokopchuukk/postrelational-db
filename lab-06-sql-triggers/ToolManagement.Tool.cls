/// Базовий абстрактний клас інструменту з IdKey, SQL-запитом і тригером
Class ToolManagement.Tool Extends %Persistent [ Abstract ]
{

Parameter MAXRESOURCE = 100;

Property InventoryNumber As %String [ Required ];

Index InvNumIdx On InventoryNumber [ IdKey, Unique ];

Property Name As %String(MAXLEN = 100, MINLEN = 2) [ Required ];

Property WearLevel As %Integer(MAXVAL = 100, MINVAL = 0) [ InitialExpression = 0, Required ];

Property RemainingResource As %Integer [ Calculated, SqlComputeCode = { Set {RemainingResource} = ##class(ToolManagement.Tool).CalcRemainingResource({WearLevel}) }, SqlComputed ];

Property Status As %String(VALUELIST = ",Available,InUse,Maintenance,WrittenOff") [ InitialExpression = "Available", Required ];

Property Passport As ToolManagement.TechnicalPassport;

Property Specs As array Of %String;

Property Manual As %Stream.GlobalCharacter;

Property AssignedWorker As ToolManagement.Employee;

Relationship Workshop As ToolManagement.Workshop [ Cardinality = one, Inverse = Tools ];

Index WorkshopIdx On Workshop;

Relationship MaintenanceLogs As ToolManagement.MaintenanceRecord [ Cardinality = children, Inverse = Tool ];

ClassMethod CalcRemainingResource(wear As %Integer = 0) As %Integer
{
    Set res = ..#MAXRESOURCE - +wear
    Quit $Select(res < 0: 0, res > ..#MAXRESOURCE: ..#MAXRESOURCE, 1: res)
}

Method RemainingResourceGet() As %Integer [ CodeMode = expression, ServerOnly = 1 ]
{
##class(ToolManagement.Tool).CalcRemainingResource(..WearLevel)
}

/// Запит із параметрами та неявним з'єднанням (->) до Workshop та Employee
Query ByWorkshopAndWear(wsCode As %String = "WS-01", maxWear As %Integer = 50) As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID,
           InventoryNumber,
           Name,
           WearLevel,
           RemainingResource,
           Workshop->Title AS WorkshopTitle,
           AssignedWorker->FullName AS WorkerName
    FROM ToolManagement.Tool
    WHERE Workshop->Code = :wsCode AND WearLevel <= :maxWear
    ORDER BY WearLevel DESC
}

/// Тригер аудиту всіх змін (INSERT / UPDATE / DELETE) у глобал ^ToolAuditLog
Trigger AuditToolChanges [ Event = INSERT/UPDATE/DELETE, Foreach = row/object, Time = AFTER ]
{
    New seq
    Set seq = $Increment(^ToolAuditLog)
    Set ^ToolAuditLog(seq) = $ListBuild($ZDateTime($Horolog, 3), {%%OPERATION}, {%%ID}, {Name}, {WearLevel})
}

}