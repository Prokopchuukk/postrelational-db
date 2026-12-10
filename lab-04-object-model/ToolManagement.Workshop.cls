/// Виробничий цех
Class ToolManagement.Workshop Extends %Persistent
{

Property Code As %String [ Required ];

Index CodeIdx On Code [ Unique ];

Property Title As %String [ Required ];

Relationship Tools As ToolManagement.Tool [ Cardinality = many, Inverse = Workshop ];

}