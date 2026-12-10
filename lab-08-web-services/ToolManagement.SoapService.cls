Class ToolManagement.SoapService Extends %SOAP.WebService
{

Parameter SERVICENAME = "WorkshopSoapService";

Parameter NAMESPACE = "http://toolmanagement.org/soap";

Parameter USECLASSNAMESPACES = 1;

Method CreateWorkshop(code As %String(REQUIRED=1), title As %String(REQUIRED=1)) As %String [ WebMethod ]
{
    Set ws = ##class(ToolManagement.Workshop).%New()
    Set ws.Code = code
    Set ws.Title = title
    Set sc = ws.%Save()
    Quit:$$$ISERR(sc) "ERROR: " _ $System.Status.GetErrorText(sc)
    Quit ws.%Id()
}

Method UpdateWorkshop(id As %String(REQUIRED=1), code As %String(REQUIRED=1), title As %String(REQUIRED=1)) As %String [ WebMethod ]
{
    Set ws = ##class(ToolManagement.Workshop).%OpenId(id)
    Quit:'$IsObject(ws) "ERROR: Not found"
    Set ws.Code = code
    Set ws.Title = title
    Set sc = ws.%Save()
    Quit:$$$ISERR(sc) "ERROR: " _ $System.Status.GetErrorText(sc)
    Quit "OK"
}

Method DeleteWorkshop(id As %String(REQUIRED=1)) As %String [ WebMethod ]
{
    Set sc = ##class(ToolManagement.Workshop).%DeleteId(id)
    Quit:$$$ISERR(sc) "ERROR: " _ $System.Status.GetErrorText(sc)
    Quit "OK"
}

}