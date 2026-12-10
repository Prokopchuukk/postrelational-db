/// Виробничий цех
Class ToolManagement.Workshop Extends (%Persistent, %Library.Populate)
{

Property Code As %String(POPSPEC = "##class(ToolManagement.PopUtils).WorkshopCode()") [ Required ];

Index CodeIdx On Code [ Unique ];

Property Title As %String(POPSPEC = "##class(ToolManagement.PopUtils).WorkshopTitle()") [ Required ];

Relationship Tools As ToolManagement.Tool [ Cardinality = many, Inverse = Workshop ];

}