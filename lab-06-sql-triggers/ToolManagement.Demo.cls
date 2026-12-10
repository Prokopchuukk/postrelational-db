/// Демонстрація створення та збереження об'єктів моделі ToolManagement
Class ToolManagement.Demo
{

ClassMethod Run()
{
    Do ..ClearAll()
    Write "=== Практикум №4: Створення та збереження об'єктів ToolManagement ===", !

    // 1. Створення 2 об'єктів класу Workshop (сторона ONE)
    Set ws1 = ##class(ToolManagement.Workshop).%New()
    Set ws1.Code = "WS-01"
    Set ws1.Title = "Механоскладальний цех №1"
    Do ..CheckSave(ws1, "Workshop 1")

    Set ws2 = ##class(ToolManagement.Workshop).%New()
    Set ws2.Code = "WS-02"
    Set ws2.Title = "Інструментально-метрологічна дільниця"
    Do ..CheckSave(ws2, "Workshop 2")

    // 2. Створення 2 об'єктів класу Employee (із заповненням бінарного потоку Photo)
    Set emp1 = ##class(ToolManagement.Employee).%New()
    Set emp1.BadgeId = 101
    Set emp1.FullName = "Іван Коваленко"
    Set emp1.Position = "Слюсар-інструментальник 5 розряду"
    Do emp1.Photo.Write("FFD8FFE0_BINARY_PHOTO_EMP_101")
    Do ..CheckSave(emp1, "Employee 1")

    Set emp2 = ##class(ToolManagement.Employee).%New()
    Set emp2.BadgeId = 205
    Set emp2.FullName = "Олена Мельник"
    Set emp2.Position = "Провідний інженер з метрології"
    Do emp2.Photo.Write("FFD8FFE0_BINARY_PHOTO_EMP_205")
    Do ..CheckSave(emp2, "Employee 2")

    // 3. Створення 2 об'єктів класу PowerTool (із заповненням Passport, Specs, Manual)
    Set pt1 = ##class(ToolManagement.PowerTool).%New()
    Set pt1.InventoryNumber = "INV-1001"
    Set pt1.Name = "Перфоратор Bosch GBH 2-26 DFR"
    Set pt1.WearLevel = 15
    Set pt1.Status = "InUse"
    Set pt1.PowerWatts = 800
    Set pt1.Voltage = 220
    Set pt1.Passport.SerialNumber = "BSH-99812"
    Set pt1.Passport.Manufacturer = "Bosch"
    Set pt1.Passport.Model = "GBH 2-26 DFR"
    Set pt1.Passport.ManufactureYear = 2025
    Do pt1.Specs.SetAt("800 Вт", "Потужність")
    Do pt1.Specs.SetAt("2.7 Дж", "Енергія удару")
    Do pt1.Specs.SetAt("SDS-Plus", "Тип патрона")
    Do pt1.Manual.WriteLine("1. Перевірити цілісність кабелю живлення перед увімкненням.")
    Do pt1.Manual.WriteLine("2. Змащувати хвостовик бура кожні 4 години роботи.")
    Set pt1.AssignedWorker = emp1
    Set pt1.Workshop = ws1
    Do ..CheckSave(pt1, "PowerTool 1")

    Set pt2 = ##class(ToolManagement.PowerTool).%New()
    Set pt2.InventoryNumber = "INV-1002"
    Set pt2.Name = "Кутова шліфувальна машина Makita GA5030"
    Set pt2.WearLevel = 8
    Set pt2.Status = "Available"
    Set pt2.PowerWatts = 720
    Set pt2.Voltage = 220
    Set pt2.Passport.SerialNumber = "MKT-44109"
    Set pt2.Passport.Manufacturer = "Makita"
    Set pt2.Passport.Model = "GA5030"
    Set pt2.Passport.ManufactureYear = 2026
    Do pt2.Specs.SetAt("720 Вт", "Потужність")
    Do pt2.Specs.SetAt("125 мм", "Діаметр диска")
    Do pt2.Specs.SetAt("11000 об/хв", "Оберти")
    Do pt2.Manual.WriteLine("1. Обов'язково використовувати захисний кожух та окуляри.")
    Do pt2.Manual.WriteLine("2. Не перевищувати допустимі оберти відрізного круга.")
    Set pt2.AssignedWorker = emp1
    Set pt2.Workshop = ws1
    Do ..CheckSave(pt2, "PowerTool 2")

    // 4. Створення 2 об'єктів класу MeasuringTool (із заповненням Passport, Specs, Manual, Certifications)
    Set mt1 = ##class(ToolManagement.MeasuringTool).%New()
    Set mt1.InventoryNumber = "INV-2001"
    Set mt1.Name = "Штангенциркуль цифровий Mitutoyo 500-196-30"
    Set mt1.WearLevel = 5
    Set mt1.Status = "InUse"
    Set mt1.AccuracyMm = 0.01
    Set mt1.Passport.SerialNumber = "MIT-7731"
    Set mt1.Passport.Manufacturer = "Mitutoyo"
    Set mt1.Passport.Model = "500-196-30"
    Set mt1.Passport.ManufactureYear = 2026
    Do mt1.Specs.SetAt("0-150 мм", "Діапазон вимірювань")
    Do mt1.Specs.SetAt("IP67", "Клас захисту")
    Do mt1.Manual.WriteLine("1. Протерти вимірювальні губки безворсовою серветкою перед обнуленням.")
    Do mt1.Certifications.Insert("ISO-9001:2015")
    Do mt1.Certifications.Insert("ДСТУ EN ISO 13385-1")
    Set mt1.AssignedWorker = emp2
    Set mt1.Workshop = ws2
    Do ..CheckSave(mt1, "MeasuringTool 1")

    Set mt2 = ##class(ToolManagement.MeasuringTool).%New()
    Set mt2.InventoryNumber = "INV-2002"
    Set mt2.Name = "Мікрометр гладкий МК-25"
    Set mt2.WearLevel = 2
    Set mt2.Status = "Available"
    Set mt2.AccuracyMm = 0.004
    Set mt2.Passport.SerialNumber = "MKM-8820"
    Set mt2.Passport.Manufacturer = "Мікротех"
    Set mt2.Passport.Model = "МК-25-0.01"
    Set mt2.Passport.ManufactureYear = 2025
    Do mt2.Specs.SetAt("0-25 мм", "Діапазон вимірювань")
    Do mt2.Specs.SetAt("Твердосплавні п'ятки", "Матеріал")
    Do mt2.Manual.WriteLine("1. Доводити мікрогвинт виключно за допомогою тріскачки.")
    Do mt2.Certifications.Insert("ДСТУ ГОСТ 6507:2008")
    Do mt2.Certifications.Insert("Свідоцтво повірки №412/26")
    Set mt2.AssignedWorker = emp2
    Set mt2.Workshop = ws2
    Do ..CheckSave(mt2, "MeasuringTool 2")

    // 5. Створення 2 об'єктів класу MaintenanceRecord (відношення parent-children)
    Set log1 = ##class(ToolManagement.MaintenanceRecord).%New()
    Set log1.ServiceDate = $ZDateH("2026-12-08", 3)
    Set log1.WorkType = "Заміна вугільних щіток та змащення редуктора"
    Set log1.Notes = "Планове ТО виконано в повному обсязі, іскріння відсутнє"
    Set log1.Technician = emp2
    Set log1.Tool = pt1
    Do ..CheckSave(log1, "MaintenanceRecord 1")

    Set log2 = ##class(ToolManagement.MaintenanceRecord).%New()
    Set log2.ServiceDate = $ZDateH("2026-12-10", 3)
    Set log2.WorkType = "Метрологічна повірка за кінцевими мірами довжини"
    Set log2.Notes = "Похибка в межах норми (0.01 мм), допущено до експлуатації"
    Set log2.Technician = emp2
    Set log2.Tool = mt1
    Do ..CheckSave(log2, "MaintenanceRecord 2")

    Write !, "=== Перевірка збережених даних у БД ===", !
    Write !
    Do ##class(ToolManagement.SqlAnalytics).PrintWorkshopStats("WS-01")
    Do ##class(ToolManagement.SqlAnalytics).PrintMaintenanceCursor()
    Do ##class(ToolManagement.SqlAnalytics).RunDynamicAndClassQueries()
    Do ##class(ToolManagement.SqlAnalytics).TestTrigger()
}

ClassMethod CheckSave(obj As %Persistent, label As %String)
{
    Set sc = obj.%Save()
    If $$$ISERR(sc) {
        Write "[ПОМИЛКА] ", label, ": ", $System.Status.GetErrorText(sc), !
    } Else {
        Write "[OK] ", label, " збережено з ID = ", obj.%Id(), !
    }
}

ClassMethod PrintDatabaseReport()
{
    Set wsKey = ""
    Set rs = ##class(%SQL.Statement).%ExecDirect(, "SELECT ID FROM ToolManagement.Workshop")
    While rs.%Next() {
        Set ws = ##class(ToolManagement.Workshop).%OpenId(rs.%Get("ID"))
        Write !, "Цех [", ws.Code, "] ", ws.Title, ":", !
        Set k = ""
        For {
            Set tool = ws.Tools.GetNext(.k)
            Quit:k=""
            Write "  -> ", tool.%ClassName(1), " | Інв.№: ", tool.InventoryNumber, " | ", tool.Name
            Write " | S/N: ", tool.Passport.SerialNumber, " (", tool.Passport.Manufacturer, ", ", tool.Passport.ManufactureYear, ")"
            Write " | Відповідальний: ", tool.AssignedWorker.FullName, !

            // Виведення масиву Specs
            Set sKey = ""
            Write "     Характеристики (array): "
            For {
                Set sVal = tool.Specs.GetNext(.sKey)
                Quit:sKey=""
                Write sKey, "=", sVal, "; "
            }
            Write !

            // Виведення потоку Manual
            Do tool.Manual.Rewind()
            Write "     Інструкція (stream): ", tool.Manual.ReadLine(), !

            // Якщо вимірювальний інструмент — вивести список сертифікатів
            If tool.%IsA("ToolManagement.MeasuringTool") {
                Write "     Сертифікати (list): "
                For i=1:1:tool.Certifications.Count() {
                    Write tool.Certifications.GetAt(i), $Select(i<tool.Certifications.Count():", ", 1:"")
                }
                Write !
            }

            // Виведення дочірніх записів ТО (parent-children)
            Set mKey = ""
            For {
                Set rec = tool.MaintenanceLogs.GetNext(.mKey)
                Quit:mKey=""
                Write "     [ТО ", $ZDate(rec.ServiceDate, 3), "] ", rec.WorkType, " (Технік: ", rec.Technician.FullName, ")", !
            }
        }
    }
}

ClassMethod ClearAll()
{
    Do ##class(ToolManagement.Tool).%KillExtent()
    Do ##class(ToolManagement.Workshop).%KillExtent()
    Do ##class(ToolManagement.Employee).%KillExtent()
    Kill ^ToolAuditLog
}

}