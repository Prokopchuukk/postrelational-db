Class ToolManagement.DocumentStorage
{

ClassMethod Run()
{
    Set dbWorkshops = ..RecreateCollection("ToolWorkshops")
    Set dbEmployees = ..RecreateCollection("ToolEmployees")
    Set dbTools     = ..RecreateCollection("ToolInventory")

    Do dbWorkshops.%CreateProperty("code", "%String", "$.code", 1)
    Do dbEmployees.%CreateProperty("badgeId", "%Integer", "$.badgeId", 1)
    Do dbTools.%CreateProperty("inventoryNumber", "%String", "$.inventoryNumber", 1)
    Do dbTools.%CreateProperty("workshopCode", "%String", "$.workshopCode", 0)

    Do ..PopulateWorkshops(dbWorkshops)
    Do ..PopulateEmployees(dbEmployees)
    Do ..PopulateTools(dbTools)

    Do ..PrintCollection(dbWorkshops, "ToolWorkshops")
    Do ..PrintCollection(dbEmployees, "ToolEmployees")
    Do ..PrintCollection(dbTools, "ToolInventory")
}

ClassMethod RecreateCollection(dbName As %String) As %DocDB.Database
{
    Do ##class(%DocDB.Database).%DropDatabase(dbName)
    Quit ##class(%DocDB.Database).%CreateDatabase(dbName)
}

ClassMethod PopulateWorkshops(db As %DocDB.Database)
{
    Set list = [
        {"code": "WS-01", "title": "Механоскладальний цех №1"},
        {"code": "WS-02", "title": "Метрологічна дільниця"},
        {"code": "WS-03", "title": "Цех верстатів з ЧПК"},
        {"code": "WS-04", "title": "Ремонтно-механічний цех"}
    ]
    Set iter = list.%GetIterator()
    While iter.%GetNext(.k, .doc) { Do db.%SaveDocument(doc) }
}

ClassMethod PopulateEmployees(db As %DocDB.Database)
{
    Set list = [
        {"badgeId": 101, "fullName": "Іван Коваленко", "position": "Слюсар-інструментальник"},
        {"badgeId": 205, "fullName": "Олена Мельник", "position": "Інженер з метрології"},
        {"badgeId": 312, "fullName": "Тарас Бондаренко", "position": "Оператор ЧПК"},
        {"badgeId": 408, "fullName": "Наталія Савченко", "position": "Технік з обслуговування"}
    ]
    Set iter = list.%GetIterator()
    While iter.%GetNext(.k, .doc) { Do db.%SaveDocument(doc) }
}

ClassMethod PopulateTools(db As %DocDB.Database)
{
    Set docs = [
        {
            "inventoryNumber": "INV-1001", "toolType": "PowerTool", "name": "Перфоратор Bosch GBH 2-26",
            "wearLevel": 15, "powerWatts": 800, "workshopCode": "WS-01", "assignedWorkerId": 101,
            "passport": {"serialNumber": "BSH-99812", "manufacturer": "Bosch", "year": 2025},
            "maintenanceLogs": [{"date": "2026-12-08", "work": "Заміна щіток", "technicianId": 408}]
        },
        {
            "inventoryNumber": "INV-1002", "toolType": "PowerTool", "name": "Шліфмашина Makita GA5030",
            "wearLevel": 8, "powerWatts": 720, "workshopCode": "WS-03", "assignedWorkerId": 312,
            "passport": {"serialNumber": "MKT-44109", "manufacturer": "Makita", "year": 2026},
            "maintenanceLogs": [{"date": "2026-12-01", "work": "Перевірка редуктора", "technicianId": 408}]
        },
        {
            "inventoryNumber": "INV-2001", "toolType": "MeasuringTool", "name": "Штангенциркуль Mitutoyo 500",
            "wearLevel": 5, "accuracyMm": 0.01, "workshopCode": "WS-02", "assignedWorkerId": 205,
            "passport": {"serialNumber": "MIT-7731", "manufacturer": "Mitutoyo", "year": 2026},
            "maintenanceLogs": [{"date": "2026-12-10", "work": "Метрологічна повірка", "technicianId": 205}]
        },
        {
            "inventoryNumber": "INV-2002", "toolType": "MeasuringTool", "name": "Мікрометр МК-25",
            "wearLevel": 2, "accuracyMm": 0.004, "workshopCode": "WS-04", "assignedWorkerId": 101,
            "passport": {"serialNumber": "MKM-8820", "manufacturer": "Мікротех", "year": 2025},
            "maintenanceLogs": [{"date": "2026-11-28", "work": "Калібрування", "technicianId": 205}]
        }
    ]
    Set iter = docs.%GetIterator()
    While iter.%GetNext(.k, .doc) { Do db.%SaveDocument(doc) }
}

ClassMethod PrintCollection(db As %DocDB.Database, title As %String)
{
    Write !, "=== ", title, " (", db.%Size(), ") ===", !
    Set iter = db.%FindDocuments().content.%GetIterator()
    While iter.%GetNext(.k, .doc) {
        Write doc.%ToJSON(), !
    }
}

}