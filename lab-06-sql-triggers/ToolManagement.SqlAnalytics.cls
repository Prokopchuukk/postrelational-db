/// Клас із методами Embedded SQL, Dynamic SQL та перевіркою тригера
Class ToolManagement.SqlAnalytics
{

/// 1. Простий Embedded SQL (&sql) з неявним з'єднанням (->)
ClassMethod PrintWorkshopStats(wsCode As %String)
{
    New SQLCODE, cnt, avgWear, wsTitle
    Set (cnt, avgWear) = 0
    Set wsTitle = ""

    &sql(SELECT Workshop->Title, COUNT(*), AVG(WearLevel)
         INTO :wsTitle, :cnt, :avgWear
         FROM ToolManagement.Tool
         WHERE Workshop->Code = :wsCode)

    Write "--- [Embedded SQL Simple] Статистика цеху ", wsCode, " ---", !
    If SQLCODE = 0 {
        Write "Цех: ", wsTitle, " | Кількість інструментів: ", cnt, " | Середній знос: ", $Normalize(avgWear, 1), "%", !
    } ElseIf SQLCODE = 100 {
        Write "Дані для цеху ", wsCode, " відсутні (SQLCODE=100).", !
    } Else {
        Write "Помилка SQL: ", SQLCODE, !
    }
}

/// 2. Embedded SQL з курсором та неявним з'єднанням (->)
ClassMethod PrintMaintenanceCursor()
{
    New SQLCODE, inv, tName, wType, techName, sDate
    Write !, "--- [Embedded SQL Cursor] Журнал ТО з неявним з'єднанням (->) ---", !

    &sql(DECLARE MaintCursor CURSOR FOR
         SELECT Tool->InventoryNumber, Tool->Name, WorkType, Technician->FullName, ServiceDate
         INTO :inv, :tName, :wType, :techName, :sDate
         FROM ToolManagement.MaintenanceRecord
         ORDER BY ServiceDate DESC)

    &sql(OPEN MaintCursor)
    If SQLCODE '= 0 {
        Write "Не вдалося відкрити курсор, SQLCODE=", SQLCODE, !
        Quit
    }

    For {
        &sql(FETCH MaintCursor)
        Quit:SQLCODE'=0
        Write " * [", $ZDate(sDate, 3), "] ", inv, " (", tName, ") -> ", wType, " | Технік: ", techName, !
    }
    &sql(CLOSE MaintCursor)
}

/// 3. Dynamic SQL (%SQL.Statement) + виклик COS-based Query (HighPowerTools)
ClassMethod RunDynamicAndClassQueries()
{
    Write !, "--- [Dynamic SQL] Пошук інструментів за виробником у серіалізованому паспорті ---", !
    Set sql = "SELECT InventoryNumber, Name, Passport_Manufacturer AS Brand, Passport_SerialNumber AS SN, Workshop->Title AS Ws FROM ToolManagement.Tool WHERE Passport_Manufacturer = ?"
    Set stmt = ##class(%SQL.Statement).%New()
    Set sc = stmt.%Prepare(sql)
    If $$$ISOK(sc) {
        Set rset = stmt.%Execute("Bosch")
        While rset.%Next() {
            Write " * ", rset.%Get("InventoryNumber"), " | ", rset.%Get("Name"), " | S/N: ", rset.%Get("SN"), " | Цех: ", rset.%Get("Ws"), !
        }
    }

    Write !, "--- [COS-based Query] Електроінструменти потужністю >= 750 Вт ---", !
    Set rs = ##class(%ResultSet).%New("ToolManagement.PowerTool:HighPowerTools")
    Do rs.Execute(750)
    While rs.Next() {
        Write " * ", rs.Data("InvNum"), " | ", rs.Data("ToolName"), " | ", rs.Data("Watts"), " Вт | ", rs.Data("WorkshopName"), !
    }
}

/// 4. Код для спрацювання тригера AuditToolChanges
ClassMethod TestTrigger()
{
    Kill ^ToolAuditLog
    Write !, "--- [Trigger Demo] Перевірка спрацювання тригера AuditToolChanges ---", !

    // INSERT -> спрацює тригер
    Set t = ##class(ToolManagement.PowerTool).%New()
    Set t.InventoryNumber = "INV-TRIG-99"
    Set t.Name = "Дриль ударний тестовий"
    Set t.WearLevel = 10
    Set t.PowerWatts = 650
    Set t.Passport.SerialNumber = "TRG-1001"
    Set t.Passport.Manufacturer = "DeWalt"
    Set t.Passport.Model = "DWD024"
    Set t.Passport.ManufactureYear = 2026
    Do t.%Save()

    // UPDATE -> спрацює тригер
    Set t.WearLevel = 25
    Do t.%Save()

    // DELETE -> спрацює тригер
    Do ##class(ToolManagement.Tool).%DeleteId("INV-TRIG-99")

    Write "Записів у глобалі аудиту ^ToolAuditLog: ", $Get(^ToolAuditLog, 0), !
    For i=1:1:$Get(^ToolAuditLog, 0) {
        Set entry = ^ToolAuditLog(i)
        Write "  #", i, " [", $List(entry, 1), "] Операція=", $List(entry, 2), " | ID=", $List(entry, 3), " | Назва=", $List(entry, 4), " | Знос=", $List(entry, 5), "%", !
    }
}

}