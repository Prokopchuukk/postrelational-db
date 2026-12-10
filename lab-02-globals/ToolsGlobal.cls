Class Lab2.ToolsGlobal
{

ClassMethod Run()
{
    Write "=== Система обліку інструментів у глобалі ^Tools ===", !
    For {
        Write !, "1 - Додати запис про інструмент та ТО (ввід з клавіатури)", !
        Write "2 - Переглянути всі вузли глобалу ($QUERY, $QLENGTH, $QSUBSCRIPT)", !
        Write "3 - Пошук інструменту за категорією та ID ($DATA, $GET)", !
        Write "4 - Список інвентарних номерів у категорії ($ORDER)", !
        Write "5 - Очистити глобал ^Tools (KILL)", !
        Write "0 - Вихід", !
        Read "Оберіть дію: ", choice, !

        If choice = "1" {
            Do ..AddRecordFromInput()
        } ElseIf choice = "2" {
            Do ..PrintAllNodes()
        } ElseIf choice = "3" {
            Do ..CheckTool()
        } ElseIf choice = "4" {
            Do ..ListCategoryIds()
        } ElseIf choice = "5" {
            Kill ^Tools
            Write "Глобал ^Tools повністю видалено з БД.", !
        } ElseIf choice = "0" {
            Quit
        } Else {
            Write "Невідома команда.", !
        }
    }
}

ClassMethod AddRecordFromInput()
{
    Write !, "--- Введення даних про інструмент ---", !
    Read "Категорія (PowerTool / MeasuringTool): ", category, !
    Read "Інвентарний номер (число): ", invId, !
    Set invId = +invId

    Read "Назва інструменту: ", name, !
    Read "Серійний номер: ", serial, !
    Read "Специфікація (напр. 800 Вт або 0.01 мм): ", spec, !
    Read "Рівень зносу (%): ", wear, !
    Set wear = +wear

    // Формуємо строковий список з розділителем "^" для вузла 2-го рівня
    Set strListInfo = name _ "^" _ serial _ "^" _ spec _ "^" _ wear _ "%"
    Set ^Tools(category, invId) = strListInfo

    Write !, "--- Введення даних про закріплення та ТО ---", !
    Read "Дата операції (РРРР-ММ-ДД): ", dateStr, !
    // Перетворюємо рядок дати у внутрішній числовий формат IRIS ($HOROLOG)
    Set internalDate = $ZDATEH(dateStr, 3)

    Read "ID працівника (число): ", empId, !
    Read "ПІБ працівника: ", empName, !
    // 4-й індекс є системним списком ($LISTBUILD)
    Set workerSubscript = $ListBuild(+empId, empName)

    Read "Тип операції (Видача / Калібрування / Заміна щіток): ", opType, !
    Read "Примітка техніка: ", note, !

    // Значення вузла 4-го рівня — системний список ($LISTBUILD)
    Set sysListLog = $ListBuild(opType, note, wear)
    Set ^Tools(category, invId, internalDate, workerSubscript) = sysListLog

    Write !, "Запис успішно збережено у ^Tools!", !
}

ClassMethod PrintAllNodes()
{
    Write !, "=== Повний обхід дерева глобалу ^Tools ===", !
    If $Data(^Tools) = 0 {
        Write "Глобал порожній.", !
        Quit
    }

    Set node = "^Tools"
    For {
        Set node = $Query(@node)
        Quit:node=""

        Set depth = $QLength(node)
        Set val = @node
        Write !, "Вузол: ", node, " (рівнів індексів: ", depth, ")", !

        // Розбираємо індекси різних типів через $QSubscript
        Set cat = $QSubscript(node, 1)
        Set id = $QSubscript(node, 2)
        Write "  -> Категорія (String): ", cat, " | ID (Number): ", id, !

        If depth = 2 {
            // Розбір строкового списку через $PIECE та $LENGTH
            Write "  -> Дані інструменту (строковий список, елементів: ", $Length(val, "^"), "): ", !
            Write "     Назва: ", $Piece(val, "^", 1), ", S/N: ", $Piece(val, "^", 2), ", Параметри: ", $Piece(val, "^", 3), ", Знос: ", $Piece(val, "^", 4), !
        } ElseIf depth = 4 {
            Set dt = $QSubscript(node, 3)
            Set wList = $QSubscript(node, 4)
            Write "  -> Дата (Date): ", $ZDate(dt, 3), " (внутр. код: ", dt, ")", !
            Write "  -> Працівник (List subscript): ID=", $ListGet(wList, 1), ", ПІБ=", $ListGet(wList, 2), !
            // Розбір системного списку значення через $LISTGET та $LISTLENGTH
            Write "  -> Журнал ТО (системний список, елементів: ", $ListLength(val), "): ", !
            Write "     Операція: ", $ListGet(val, 1), " | Примітка: ", $ListGet(val, 2), " | Знос: ", $ListGet(val, 3), "%", !
        }
    }
}

ClassMethod CheckTool()
{
    Write !, "--- Пошук інструменту ---", !
    Read "Введіть категорію: ", category, !
    Read "Введіть інвентарний номер: ", invId, !
    Set invId = +invId

    Set status = $Data(^Tools(category, invId))
    Write "Результат $DATA(^Tools(""", category, """, ", invId, ")) = ", status, !

    If status = 0 {
        Write "Інструмент не знайдено.", !
    } Else {
        Set info = $Get(^Tools(category, invId), "Дані відсутні")
        Write "Загальна інформація: ", $ListToString($ListFromString(info, "^"), " | "), !
        If status = 11 {
            Write "Для цього інструменту є записи в журналі ТО.", !
        }
    }
}

ClassMethod ListCategoryIds()
{
    Write !, "--- Перелік ID у категорії ($ORDER) ---", !
    Read "Введіть категорію: ", category, !

    If $Data(^Tools(category)) = 0 {
        Write "Категорія порожня або не існує.", !
        Quit
    }

    Set id = ""
    For {
        Set id = $Order(^Tools(category, id))
        Quit:id=""
        Write "Знайдено інвентарний номер: ", id, " -> ", $Piece($Get(^Tools(category, id)), "^", 1), !
    }
}

}