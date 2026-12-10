Class ToolManagement.RestClient
{

ClassMethod RunDemo()
{
    Set req = ##class(%Net.HttpRequest).%New()
    Set req.Server = "localhost"
    Set req.Port = 52773
    Set req.Username = "_SYSTEM"
    Set req.Password = "SYS"

    // 1. POST (Create)
    Set title1 = $ZCONVERT($ZCONVERT("Цех створений через REST", "O", "UTF8"), "O", "URL")
    Do req.Post("/api/workshops/workshop?Code=WS-REST&Title=" _ title1)
    Set resp = {}.%FromJSON($ZCONVERT(req.HttpResponse.Data.Read(), "I", "UTF8"))
    Set newId = resp.id
    Write "[REST POST] Створено ID=", newId, ": ", resp.%ToJSON(), !

    // 2. PUT (Update)
    Set title2 = $ZCONVERT($ZCONVERT("Цех оновлений через REST", "O", "UTF8"), "O", "URL")
    Do req.Put("/api/workshops/workshop/" _ newId _ "?Code=WS-REST&Title=" _ title2)
    Write "[REST PUT] Оновлено: ", $ZCONVERT(req.HttpResponse.Data.Read(), "I", "UTF8"), !

    // 3. GET (Read all)
    Do req.Get("/api/workshops/workshops")
    Write "[REST GET] Список: ", $ZCONVERT(req.HttpResponse.Data.Read(), "I", "UTF8"), !

    // 4. DELETE
    Do req.Delete("/api/workshops/workshop/" _ newId)
    Write "[REST DELETE] Видалено: ", $ZCONVERT(req.HttpResponse.Data.Read(), "I", "UTF8"), !
}

}