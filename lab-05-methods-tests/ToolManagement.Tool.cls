/// Базовий абстрактний клас інструменту
Class ToolManagement.Tool Extends (%Persistent, %Library.Populate) [ Abstract ]
{

Parameter MAXRESOURCE = 100;

Property InventoryNumber As %String(POPSPEC = "##class(ToolManagement.PopUtils).InvNumber()") [ Required ];

Index InvNumIdx On InventoryNumber [ Unique ];

Property Name As %String(MAXLEN = 100, MINLEN = 2, POPSPEC = "##class(ToolManagement.PopUtils).ToolName()") [ Required ];

Property WearLevel As %Integer(MAXVAL = 100, MINVAL = 0) [ InitialExpression = 0, Required ];

/// Завжди обчислювана властивість (залишковий ресурс у %)
Property RemainingResource As %Integer [ Calculated, SqlComputeCode = { Set {RemainingResource} = ##class(ToolManagement.Tool).CalcRemainingResource({WearLevel}) }, SqlComputed ];

Property Status As %String(VALUELIST = ",Available,InUse,Maintenance,WrittenOff") [ InitialExpression = "Available", Required ];

Property Passport As ToolManagement.TechnicalPassport;

Property Specs As array Of %String(POPSPEC = "##class(ToolManagement.PopUtils).SpecValue():3");

Property Manual As %Stream.GlobalCharacter;

Property AssignedWorker As ToolManagement.Employee;

Relationship Workshop As ToolManagement.Workshop [ Cardinality = one, Inverse = Tools ];

Index WorkshopIdx On Workshop;

Relationship MaintenanceLogs As ToolManagement.MaintenanceRecord [ Cardinality = children, Inverse = Tool ];

/// Метод класу для розрахунку залишкового ресурсу
ClassMethod CalcRemainingResource(wear As %Integer = 0) As %Integer
{
    Set res = ..#MAXRESOURCE - +wear
    Quit $Select(res < 0: 0, res > ..#MAXRESOURCE: ..#MAXRESOURCE, 1: res)
}

/// Метод-вираз гетера для обчислюваної властивості RemainingResource
Method RemainingResourceGet() As %Integer [ CodeMode = expression, ServerOnly = 1 ]
{
##class(ToolManagement.Tool).CalcRemainingResource(..WearLevel)
}

/// Автоматичне заповнення символьного потоку Manual при виклику Populate()
Method OnPopulate() As %Status
{
    Do ..Manual.WriteLine("1. Автоматично згенерована інструкція для " _ ..Name _ ".")
    Do ..Manual.WriteLine("2. Поточний залишковий ресурс: " _ ..RemainingResource _ "%.")
    Quit $$$OK
}

}