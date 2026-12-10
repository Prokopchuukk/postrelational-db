/// Пакетна генерація тестових даних для всіх класів моделі
Class ToolManagement.PopulateDemo
{

ClassMethod Run(count As %Integer = 3)
{
    Do ##class(ToolManagement.Tool).%KillExtent()
    Do ##class(ToolManagement.Workshop).%KillExtent()
    Do ##class(ToolManagement.Employee).%KillExtent()

    Write "=== Автоматична генерація тестових даних (Populate) ===", !
    Write "1. Workshop створено: ", ##class(ToolManagement.Workshop).Populate(count, 0), !
    Write "2. Employee створено: ", ##class(ToolManagement.Employee).Populate(count, 0), !
    Write "3. PowerTool створено: ", ##class(ToolManagement.PowerTool).Populate(count, 0), !
    Write "4. MeasuringTool створено: ", ##class(ToolManagement.MeasuringTool).Populate(count, 0), !
    Write "5. MaintenanceRecord створено: ", ##class(ToolManagement.MaintenanceRecord).Populate(count * 2, 0), !

    Write !, "=== Перевірка згенерованих об'єктів та обчислюваної властивості ===", !
    Set rs = ##class(%SQL.Statement).%ExecDirect(, "SELECT ID, InventoryNumber, Name, WearLevel, RemainingResource FROM ToolManagement.Tool")
    While rs.%Next() {
        Write "ID=", rs.%Get("ID"), " | ", rs.%Get("InventoryNumber"), " | ", rs.%Get("Name")
        Write " | Знос=", rs.%Get("WearLevel"), "% | Залишок ресурсу (Calculated)=", rs.%Get("RemainingResource"), "%", !
    }
}

}