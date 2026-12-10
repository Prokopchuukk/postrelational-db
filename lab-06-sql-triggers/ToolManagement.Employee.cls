/// Працівник підприємства (первинний ключ за полем BadgeId через IdKey)
Class ToolManagement.Employee Extends %Persistent
{

Property BadgeId As %Integer [ Required ];

Index BadgeIdx On BadgeId [ IdKey, Unique ];

Property FullName As %String [ Required ];

Property Position As %String [ Required ];

Property Photo As %Stream.GlobalBinary;

Query ByPosition(posFilter As %String = "") As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, BadgeId, FullName, Position
    FROM ToolManagement.Employee
    WHERE (:posFilter = '' OR Position %STARTSWITH :posFilter)
    ORDER BY FullName
}

}