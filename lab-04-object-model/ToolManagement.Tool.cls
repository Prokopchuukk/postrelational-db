/// Базовий абстрактний клас інструменту
Class ToolManagement.Tool Extends %Persistent [ Abstract ]
{

Property InventoryNumber As %String [ Required ];

Index InvNumIdx On InventoryNumber [ Unique ];

Property Name As %String(MAXLEN = 100, MINLEN = 2) [ Required ];

Property WearLevel As %Integer(MAXVAL = 100, MINVAL = 0) [ InitialExpression = 0, Required ];

Property Status As %String(VALUELIST = ",Available,InUse,Maintenance,WrittenOff") [ InitialExpression = "Available", Required ];

Property Passport As ToolManagement.TechnicalPassport;

Property Specs As array Of %String;

Property Manual As %Stream.GlobalCharacter;

Property AssignedWorker As ToolManagement.Employee;

Relationship Workshop As ToolManagement.Workshop [ Cardinality = one, Inverse = Tools ];

Index WorkshopIdx On Workshop;

Relationship MaintenanceLogs As ToolManagement.MaintenanceRecord [ Cardinality = children, Inverse = Tool ];

}