/// Електроінструмент із COS-запитом (Execute / Fetch / Close)
Class ToolManagement.PowerTool Extends ToolManagement.Tool
{

Property PowerWatts As %Integer(MINVAL = 1) [ Required ];

Property Voltage As %Integer [ InitialExpression = 220, Required ];

/// Запит на основі ObjectScript (COS-based Query)
Query HighPowerTools(minWatts As %Integer = 700) As %Query(ROWSPEC = "InvNum:%String:Інв. номер,ToolName:%String:Назва,Watts:%Integer:Потужність (Вт),WorkshopName:%String:Цех")
{
}

ClassMethod HighPowerToolsExecute(ByRef qHandle As %Binary, minWatts As %Integer = 700) As %Status
{
    Set sql = "SELECT InventoryNumber, Name, PowerWatts, Workshop->Title AS WsTitle FROM ToolManagement.PowerTool WHERE PowerWatts >= ? ORDER BY PowerWatts DESC"
    Set stmt = ##class(%SQL.Statement).%New()
    Set sc = stmt.%Prepare(sql)
    Quit:$$$ISERR(sc) sc

    Set rset = stmt.%Execute(minWatts)
    Set idx = 0
    While rset.%Next() {
        Set idx = idx + 1
        Set qHandle(idx) = $ListBuild(rset.%Get("InventoryNumber"), rset.%Get("Name"), rset.%Get("PowerWatts"), rset.%Get("WsTitle"))
    }
    Set qHandle("cursor") = 1
    Quit $$$OK
}

ClassMethod HighPowerToolsFetch(ByRef qHandle As %Binary, ByRef Row As %List, ByRef AtEnd As %Integer = 0) As %Status [ PlaceAfter = HighPowerToolsExecute ]
{
    Set pos = $Get(qHandle("cursor"), 1)
    If $Data(qHandle(pos)) {
        Set Row = qHandle(pos)
        Set qHandle("cursor") = pos + 1
    } Else {
        Set Row = ""
        Set AtEnd = 1
    }
    Quit $$$OK
}

ClassMethod HighPowerToolsClose(ByRef qHandle As %Binary) As %Status [ PlaceAfter = HighPowerToolsExecute ]
{
    Kill qHandle
    Quit $$$OK
}

}