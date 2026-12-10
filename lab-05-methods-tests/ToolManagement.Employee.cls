/// Працівник підприємства
Class ToolManagement.Employee Extends (%Persistent, %Library.Populate)
{

Property BadgeId As %Integer(MAXVAL = 99999, MINVAL = 100) [ Required ];

Index BadgeIdx On BadgeId [ Unique ];

Property FullName As %String(POPSPEC = "Name()") [ Required ];

Property Position As %String(POPSPEC = "##class(ToolManagement.PopUtils).PositionName()") [ Required ];

Property Photo As %Stream.GlobalBinary;

/// Системний callback методу Populate для автоматичного заповнення бінарного потоку
Method OnPopulate() As %Status
{
    Do ..Photo.Write("FFD8FFE0_AUTO_PHOTO_BADGE_" _ ..BadgeId)
    Quit $$$OK
}

}