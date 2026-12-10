/// Технічний паспорт інструменту (вбудований об'єкт з автогенерацією)
Class ToolManagement.TechnicalPassport Extends (%SerialObject, %Library.Populate)
{

Property SerialNumber As ToolManagement.SerialCode(POPSPEC = "##class(ToolManagement.PopUtils).SerialGen()") [ Required ];

Property Manufacturer As %String(POPSPEC = "Company()") [ Required ];

Property Model As %String(POPSPEC = "String(6)") [ Required ];

Property ManufactureYear As %Integer(MAXVAL = 2030, MINVAL = 2015) [ Required ];

}