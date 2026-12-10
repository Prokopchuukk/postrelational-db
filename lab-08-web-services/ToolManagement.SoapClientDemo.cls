Class ToolManagement.SoapClientDemo
{

ClassMethod RunDemo()
{
    Set client = ##class(ToolManagement.SoapClient.WorkshopSoapServiceSoap).%New()
    Set client.Username = "_SYSTEM"
    Set client.Password = "SYS"

    Set id = client.CreateWorkshop("WS-SOAP", "Цех створений через SOAP")
    Write "[SOAP CREATE] ID = ", id, !

    Set upd = client.UpdateWorkshop(id, "WS-SOAP", "Цех оновлений через SOAP")
    Write "[SOAP UPDATE] Статус = ", upd, !

    Set del = client.DeleteWorkshop(id)
    Write "[SOAP DELETE] Статус = ", del, !
}

}