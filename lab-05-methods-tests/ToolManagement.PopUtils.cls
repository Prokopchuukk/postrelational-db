/// Генератори тестових даних для пакета ToolManagement
Class ToolManagement.PopUtils
{

ClassMethod SerialGen() As %String
{
    Set prefixes = $ListBuild("BSH", "MKT", "MIT", "DW", "MKM", "HILT")
    Set pref = $List(prefixes, $Random($ListLength(prefixes)) + 1)
    Quit pref _ "-" _ ($Random(89999) + 10000)
}

ClassMethod WorkshopCode() As %String
{
    Quit "WS-" _ ($Random(899) + 100)
}

ClassMethod WorkshopTitle() As %String
{
    Set titles = $ListBuild("Механоскладальний цех", "Інструментальна дільниця", "Цех металообробки", "Метрологічна лабораторія", "Ремонтно-механічний цех")
    Quit $List(titles, $Random($ListLength(titles)) + 1) _ " №" _ ($Random(9) + 1)
}

ClassMethod PositionName() As %String
{
    Set pos = $ListBuild("Слюсар-інструментальник", "Інженер з метрології", "Майстер дільниці", "Технік з обслуговування", "Оператор верстатів з ЧПК")
    Quit $List(pos, $Random($ListLength(pos)) + 1)
}

ClassMethod InvNumber() As %String
{
    Quit "INV-" _ ($Random(899999) + 100000)
}

ClassMethod ToolName() As %String
{
    Set names = $ListBuild("Перфоратор Bosch GBH 2-26", "Кутова шліфмашина Makita GA5030", "Штангенциркуль Mitutoyo 500", "Мікрометр гладкий МК-25", "Дриль ударний DeWalt DWD024", "Нутромір індикаторний НІ-18")
    Quit $List(names, $Random($ListLength(names)) + 1)
}

ClassMethod SpecValue() As %String
{
    Set vals = $ListBuild("800 Вт", "220 В", "0.01 мм", "11000 об/хв", "SDS-Plus", "IP67")
    Quit $List(vals, $Random($ListLength(vals)) + 1)
}

ClassMethod CertName() As %String
{
    Set certs = $ListBuild("ISO-9001:2015", "ДСТУ EN ISO 13385-1", "ДСТУ ГОСТ 6507:2008", "Свідоцтво повірки №" _ ($Random(899) + 100))
    Quit $List(certs, $Random($ListLength(certs)) + 1)
}

ClassMethod WorkTypeGen() As %String
{
    Set works = $ListBuild("Планове ТО", "Заміна вугільних щіток", "Метрологічна повірка", "Змащення редуктора", "Калібрування шкали")
    Quit $List(works, $Random($ListLength(works)) + 1)
}

}