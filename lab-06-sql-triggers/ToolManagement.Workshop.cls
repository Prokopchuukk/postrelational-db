/// Виробничий цех
Class ToolManagement.Workshop Extends %Persistent
{

Property Code As %String [ Required ];

Index CodeIdx On Code [ IdKey, Unique ];

Property Title As %String [ Required ];

Relationship Tools As ToolManagement.Tool [ Cardinality = many, Inverse = Workshop ];

Query GetAllWorkshops() As %SQLQuery(CONTAINID = 1)
{
    SELECT %ID, Code, Title FROM ToolManagement.Workshop ORDER BY Code
}

}