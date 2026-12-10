Class ToolManagement.RestService Extends %CSP.REST
{

Parameter HandleCorsRequest = 1;

XData UrlMap [ XMLNamespace = "http://www.intersystems.com/urlmap" ]
{
<Routes>
    <Route Url="/workshops" Method="GET" Call="GetAllWorkshops"/>
    <Route Url="/workshop/:id" Method="GET" Call="GetWorkshop"/>
    <Route Url="/workshop" Method="POST" Call="CreateWorkshop"/>
    <Route Url="/workshop/:id" Method="PUT" Call="UpdateWorkshop"/>
    <Route Url="/workshop/:id" Method="DELETE" Call="DeleteWorkshop"/>
</Routes>
}

ClassMethod GetAllWorkshops() As %Status
{
    Set %response.ContentType = "application/json; charset=utf-8"
    Set arr = []
    Set rs = ##class(%SQL.Statement).%ExecDirect(, "SELECT ID, Code, Title FROM ToolManagement.Workshop ORDER BY ID")
    While rs.%Next() {
        Do arr.%Push({"id": (rs.%Get("ID")), "code": (rs.%Get("Code")), "title": (rs.%Get("Title"))})
    }
    Write $ZCONVERT(arr.%ToJSON(), "O", "UTF8")
    Quit $$$OK
}

ClassMethod GetWorkshop(id As %String) As %Status
{
    Set %response.ContentType = "application/json; charset=utf-8"
    Set ws = ##class(ToolManagement.Workshop).%OpenId(id)
    If '$IsObject(ws) {
        Set %response.Status = ..#HTTP404NOTFOUND
        Write {"error": "Workshop not found"}.%ToJSON()
        Quit $$$OK
    }
    Write $ZCONVERT({"id": (ws.%Id()), "Code": (ws.Code), "Title": (ws.Title)}.%ToJSON(), "O", "UTF8")
    Quit $$$OK
}

ClassMethod CreateWorkshop() As %Status
{
    Set %response.ContentType = "application/json; charset=utf-8"
    Set ws = ##class(ToolManagement.Workshop).%New()
    Set ws.Code = %request.Get("Code")
    Set ws.Title = %request.Get("Title")
    Set sc = ws.%Save()
    If $$$ISERR(sc) {
        Set %response.Status = ..#HTTP400BADREQUEST
        Write $ZCONVERT({"error": ($System.Status.GetErrorText(sc))}.%ToJSON(), "O", "UTF8")
        Quit $$$OK
    }
    Set %response.Status = ..#HTTP201CREATED
    Write $ZCONVERT({"id": (ws.%Id()), "Code": (ws.Code), "Title": (ws.Title)}.%ToJSON(), "O", "UTF8")
    Quit $$$OK
}

ClassMethod UpdateWorkshop(id As %String) As %Status
{
    Set %response.ContentType = "application/json; charset=utf-8"
    Set ws = ##class(ToolManagement.Workshop).%OpenId(id)
    If '$IsObject(ws) {
        Set %response.Status = ..#HTTP404NOTFOUND
        Write {"error": "Workshop not found"}.%ToJSON()
        Quit $$$OK
    }
    Set ws.Code = %request.Get("Code")
    Set ws.Title = %request.Get("Title")
    Set sc = ws.%Save()
    If $$$ISERR(sc) {
        Set %response.Status = ..#HTTP400BADREQUEST
        Write $ZCONVERT({"error": ($System.Status.GetErrorText(sc))}.%ToJSON(), "O", "UTF8")
        Quit $$$OK
    }
    Write $ZCONVERT({"id": (ws.%Id()), "Code": (ws.Code), "Title": (ws.Title)}.%ToJSON(), "O", "UTF8")
    Quit $$$OK
}

ClassMethod DeleteWorkshop(id As %String) As %Status
{
    Set %response.ContentType = "application/json; charset=utf-8"
    Set sc = ##class(ToolManagement.Workshop).%DeleteId(id)
    If $$$ISERR(sc) {
        Set %response.Status = ..#HTTP400BADREQUEST
        Write $ZCONVERT({"error": ($System.Status.GetErrorText(sc))}.%ToJSON(), "O", "UTF8")
        Quit $$$OK
    }
    Write {"deleted": (id)}.%ToJSON()
    Quit $$$OK
}

}