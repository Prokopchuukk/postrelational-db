/// Працівник підприємства
Class ToolManagement.Employee Extends %Persistent
{

Property BadgeId As %Integer [ Required ];

Index BadgeIdx On BadgeId [ Unique ];

Property FullName As %String [ Required ];

Property Position As %String [ Required ];

Property Photo As %Stream.GlobalBinary;

}