/// Технічний паспорт інструменту (вбудований об'єкт)
Class ToolManagement.TechnicalPassport Extends %SerialObject
{

Property SerialNumber As ToolManagement.SerialCode [ Required ];

Property Manufacturer As %String [ Required ];

Property Model As %String [ Required ];

Property ManufactureYear As %Integer(MAXVAL = 2030, MINVAL = 1990) [ Required ];

}