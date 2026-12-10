/// Набір модульних тестів для моделі ToolManagement
Class ToolManagement.Tests Extends %UnitTest.TestCase
{

Method OnBeforeAllTests() As %Status
{
    Do ##class(ToolManagement.Tool).%KillExtent()
    Do ##class(ToolManagement.Workshop).%KillExtent()
    Do ##class(ToolManagement.Employee).%KillExtent()
    Quit $$$OK
}

Method OnAfterAllTests() As %Status
{
    Do ##class(ToolManagement.Tool).%KillExtent()
    Do ##class(ToolManagement.Workshop).%KillExtent()
    Do ##class(ToolManagement.Employee).%KillExtent()
    Quit $$$OK
}

/// 1. Тест створення об'єкта, вбудованих полів, колекцій та обчислюваної властивості
Method TestObjectCreationAndCalculatedProperty()
{
    Set ws = ##class(ToolManagement.Workshop).%New()
    Set ws.Code = "UT-WS-01"
    Set ws.Title = "Тестовий цех №1"
    Do $$$AssertStatusOK(ws.%Save(), "Збереження Workshop")

    Set emp = ##class(ToolManagement.Employee).%New()
    Set emp.BadgeId = 9001
    Set emp.FullName = "Тестовий Працівник"
    Set emp.Position = "Інженер"
    Do $$$AssertStatusOK(emp.%Save(), "Збереження Employee")

    Set tool = ##class(ToolManagement.PowerTool).%New()
    Do $$$AssertTrue($IsObject(tool), "Створено екземпляр PowerTool у пам'яті")

    Set tool.InventoryNumber = "UT-INV-01"
    Set tool.Name = "Перфоратор тестовий"
    Set tool.WearLevel = 35
    Set tool.PowerWatts = 950
    Set tool.Passport.SerialNumber = "TST-12345"
    Set tool.Passport.Manufacturer = "Bosch"
    Set tool.Passport.Model = "GBH-Test"
    Set tool.Passport.ManufactureYear = 2026
    Set tool.AssignedWorker = emp
    Set tool.Workshop = ws

    // Перевірка обчислюваної властивості RemainingResource (100 - 35 = 65)
    Do $$$AssertEquals(tool.RemainingResource, 65, "Обчислювана властивість RemainingResource = 65%")

    Set sc = tool.%Save()
    Do $$$AssertStatusOK(sc, "Успішне збереження PowerTool у БД")
}

/// 2. Тест обмежень Required, Unique, MINVAL/MAXVAL та MINLEN
Method TestPropertyConstraints()
{
    // Перевірка Required (порожній об'єкт не повинен зберегтися)
    Set emptyTool = ##class(ToolManagement.PowerTool).%New()
    Do $$$AssertStatusNotOK(emptyTool.%Save(), "Required: заборона збереження без обов'язкових полів")

    // Перевірка Unique (дублювання InventoryNumber = UT-INV-01)
    Set dupTool = ##class(ToolManagement.PowerTool).%New()
    Set dupTool.InventoryNumber = "UT-INV-01"
    Set dupTool.Name = "Дублікат інструменту"
    Set dupTool.PowerWatts = 500
    Set dupTool.Passport.SerialNumber = "DUP-9999"
    Set dupTool.Passport.Manufacturer = "Makita"
    Set dupTool.Passport.Model = "M-1"
    Set dupTool.Passport.ManufactureYear = 2025
    Do $$$AssertStatusNotOK(dupTool.%Save(), "Unique: заборона дублювання InventoryNumber")

    // Перевірка MAXVAL = 100 для WearLevel
    Set badWear = ##class(ToolManagement.PowerTool).%New()
    Set badWear.InventoryNumber = "UT-INV-02"
    Set badWear.Name = "Інструмент із некоректним зносом"
    Set badWear.WearLevel = 150
    Set badWear.PowerWatts = 600
    Set badWear.Passport.SerialNumber = "WR-5555"
    Set badWear.Passport.Manufacturer = "Bosch"
    Set badWear.Passport.Model = "B-2"
    Set badWear.Passport.ManufactureYear = 2025
    Do $$$AssertStatusNotOK(badWear.%Save(), "MAXVAL: заборона WearLevel > 100")

    // Перевірка MINLEN = 2 для Name
    Set shortName = ##class(ToolManagement.PowerTool).%New()
    Set shortName.InventoryNumber = "UT-INV-03"
    Set shortName.Name = "А"
    Set shortName.PowerWatts = 600
    Set shortName.Passport.SerialNumber = "SN-4444"
    Set shortName.Passport.Manufacturer = "Bosch"
    Set shortName.Passport.Model = "B-3"
    Set shortName.Passport.ManufactureYear = 2025
    Do $$$AssertStatusNotOK(shortName.%Save(), "MINLEN: заборона Name коротше 2 символів")
}

/// 3. Тест поведінки при видаленні об'єктів зі зв'язками one-many та parent-children
Method TestRelationshipsDeletionBehavior()
{
    Set ws = ##class(ToolManagement.Workshop).%New()
    Set ws.Code = "UT-WS-REL"
    Set ws.Title = "Цех перевірки зв'язків"
    Do $$$AssertStatusOK(ws.%Save(), "Створено Workshop для тесту зв'язків")

    Set tech = ##class(ToolManagement.Employee).%New()
    Set tech.BadgeId = 9002
    Set tech.FullName = "Технік Тестовий"
    Set tech.Position = "Метролог"
    Do $$$AssertStatusOK(tech.%Save(), "Створено Employee для тесту зв'язків")

    Set mt = ##class(ToolManagement.MeasuringTool).%New()
    Set mt.InventoryNumber = "UT-MT-01"
    Set mt.Name = "Штангенциркуль тестовий"
    Set mt.AccuracyMm = 0.01
    Set mt.Passport.SerialNumber = "MT-7777"
    Set mt.Passport.Manufacturer = "Mitutoyo"
    Set mt.Passport.Model = "500-196"
    Set mt.Passport.ManufactureYear = 2026
    Set mt.Workshop = ws
    Do $$$AssertStatusOK(mt.%Save(), "Створено MeasuringTool у цеху")

    // Додаємо дочірній запис MaintenanceRecord (parent-children)
    Set log = ##class(ToolManagement.MaintenanceRecord).%New()
    Set log.WorkType = "Повірка"
    Set log.Notes = "Тестовий запис ТО"
    Set log.Technician = tech
    Set log.Tool = mt
    Do $$$AssertStatusOK(log.%Save(), "Створено дочірній запис MaintenanceRecord")
    Set logId = log.%Id()

    // Перевірка ONE-MANY: видалення Workshop при наявному Tool має бути заблоковане
    Set scDelWs = ##class(ToolManagement.Workshop).%DeleteId(ws.%Id())
    Do $$$AssertStatusNotOK(scDelWs, "ONE-MANY: заборона видалення Workshop, поки є прив'язані інструменти")

    // Перевірка PARENT-CHILDREN: при видаленні Tool каскадно видаляється MaintenanceRecord
    Set scDelTool = ##class(ToolManagement.Tool).%DeleteId(mt.%Id())
    Do $$$AssertStatusOK(scDelTool, "PARENT-CHILDREN: успішне видалення батьківського MeasuringTool")
    Do $$$AssertEquals(##class(ToolManagement.MaintenanceRecord).%ExistsId(logId), 0, "PARENT-CHILDREN: дочірній MaintenanceRecord видалено каскадно")
}

/// 4. Тест штатного видалення об'єкта з БД
Method TestObjectDeletion()
{
    Set emp = ##class(ToolManagement.Employee).%New()
    Set emp.BadgeId = 9099
    Set emp.FullName = "Працівник на видалення"
    Set emp.Position = "Стажер"
    Do $$$AssertStatusOK(emp.%Save(), "Збережено тимчасовий Employee")
    Set empId = emp.%Id()

    Set scDel = ##class(ToolManagement.Employee).%DeleteId(empId)
    Do $$$AssertStatusOK(scDel, "Успішне видалення Employee за ID")
    Do $$$AssertEquals(##class(ToolManagement.Employee).%ExistsId(empId), 0, "Перевірка, що об'єкт більше не існує в БД")
}

}