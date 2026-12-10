from abc import ABC, abstractmethod
from functools import singledispatchmethod


class Worker:
    def __init__(self, employee_id: int, full_name: str, position: str):
        self.employee_id = employee_id
        self.full_name = full_name
        self.position = position

    def __str__(self) -> str:
        return f"{self.full_name} ({self.position}, ID: {self.employee_id})"


class Tool(ABC):
    """Абстрактний базовий клас виробничого інструменту."""

    def __init__(self, inventory_id: int, name: str, serial_number: str):
        self.inventory_id = inventory_id
        self.name = name
        self.is_in_use = False
        self.maintenance_history: list[str] = []
        self.assigned_worker: Worker | None = None

        self.__serial_number = serial_number
        self.__wear_level = 0.0

    @property
    def serial_number(self) -> str:
        return self.__serial_number

    @property
    def wear_level(self) -> float:
        return self.__wear_level

    @wear_level.setter
    def wear_level(self, value: float):
        if self.__validate_wear(value):
            self.__wear_level = round(value, 2)
        else:
            raise ValueError("Рівень зносу має бути в межах від 0 до 100%.")

    def __validate_wear(self, value: float) -> bool:
        return 0.0 <= value <= 100.0

    def assign_to(self, worker: Worker):
        self.assigned_worker = worker
        self.is_in_use = True

    def release(self):
        self.assigned_worker = None
        self.is_in_use = False

    # Перевантаження методу використання: число (години) або рядок (режим зміни)
    @singledispatchmethod
    def use(self, workload, load_factor: float = 1.0):
        raise TypeError("Вкажіть час роботи (число) або режим навантаження ('light', 'standard', 'heavy').")

    @use.register(int)
    @use.register(float)
    def _(self, workload: int | float, load_factor: float = 1.0):
        if not self.is_in_use:
            print(f"[Попередження] Інструмент '{self.name}' не закріплений за працівником.")
            return

        added_wear = workload * 1.5 * load_factor
        self.wear_level = min(100.0, self.__wear_level + added_wear)
        print(f"Інструмент '{self.name}' відпрацював {workload} год. Поточний знос: {self.wear_level}%")

    @use.register(str)
    def _(self, workload: str, load_factor: float = 1.0):
        modes = {"light": 2.0, "standard": 5.0, "heavy": 12.0}
        if workload not in modes:
            raise ValueError(f"Невідомий режим. Доступні: {list(modes.keys())}")
        self.use(modes[workload], load_factor)

    @abstractmethod
    def perform_maintenance(self, technician_note: str):
        pass

    def get_info(self) -> str:
        holder = self.assigned_worker.full_name if self.assigned_worker else "На складі"
        return (
            f"[ID: {self.inventory_id}] {self.name} (S/N: {self.serial_number}) | "
            f"Знос: {self.wear_level}% | Статус: {holder}"
        )


class PowerTool(Tool):
    def __init__(self, inventory_id: int, name: str, serial_number: str, power_watts: int):
        super().__init__(inventory_id, name, serial_number)
        self.power_watts = power_watts
        self.brushes_condition_ok = True

    def perform_maintenance(self, technician_note: str):
        self.brushes_condition_ok = True
        self.wear_level = max(0.0, self.wear_level - 15.0)
        record = f"ТО електроінструменту: заміна щіток, змащення редуктора. ({technician_note})"
        self.maintenance_history.append(record)
        print(f"-> {self.name}: {record}")

    def get_info(self) -> str:
        return f"{super().get_info()} | Потужність: {self.power_watts} Вт"


class MeasuringTool(Tool):
    def __init__(self, inventory_id: int, name: str, serial_number: str, accuracy_mm: float):
        super().__init__(inventory_id, name, serial_number)
        self.accuracy_mm = accuracy_mm
        self.__calibration_offset = 0.0

    def calibrate(self):
        self.__calibration_offset = 0.0
        print(f"-> {self.name}: виконано калібрування еталоном. Похибку обнулено.")

    def use(self, workload, load_factor: float = 1.0):
        prev_wear = self.wear_level
        super().use(workload, load_factor)
        if isinstance(workload, (int, float)) and self.wear_level > prev_wear:
            self.__calibration_offset = round(self.__calibration_offset + 0.015, 4)

    def perform_maintenance(self, technician_note: str):
        self.calibrate()
        self.wear_level = max(0.0, self.wear_level - 5.0)
        record = f"Повірка точності (допуск {self.accuracy_mm} мм). ({technician_note})"
        self.maintenance_history.append(record)
        print(f"-> {self.name}: {record}")

    def get_info(self) -> str:
        return (
            f"{super().get_info()} | Точність: ±{self.accuracy_mm} мм | "
            f"Поточне відхилення: {self.__calibration_offset} мм"
        )


class Workshop:
    def __init__(self, title: str):
        self.title = title
        self.__tools: list[Tool] = []

    def add_tool(self, tool: Tool):
        self.__tools.append(tool)

    # Перевантаження пошуку: int шукає за ID, str — за назвою
    @singledispatchmethod
    def find_tool(self, query):
        raise TypeError("Підтримується пошук лише за ID (int) або назвою (str).")

    @find_tool.register
    def _(self, query: int) -> Tool | None:
        for tool in self.__tools:
            if tool.inventory_id == query:
                return tool
        return None

    @find_tool.register
    def _(self, query: str) -> list[Tool]:
        return [t for t in self.__tools if query.lower() in t.name.lower()]

    def run_mass_maintenance(self, wear_threshold: float = 20.0):
        print(f"\n--- Планове ТО у цеху '{self.title}' (поріг зносу > {wear_threshold}%) ---")
        for tool in self.__tools:
            if tool.wear_level >= wear_threshold:
                tool.perform_maintenance("Планова перевірка за графіком")

    def print_inventory(self):
        print(f"\n=== Інвентаризація: {self.title} ===")
        for tool in self.__tools:
            print(tool.get_info())


if __name__ == "__main__":
    worker_ivan = Worker(101, "Іван Коваленко", "Слюсар-складальник")
    worker_olena = Worker(102, "Олена Мельник", "Інженер з контролю якості")

    drill = PowerTool(1, "Перфоратор Bosch GBH 2-26", "BSH-99812", power_watts=800)
    grinder = PowerTool(2, "КШМ Makita GA5030", "MKT-44120", power_watts=720)
    caliper = MeasuringTool(3, "Штангенциркуль цифровий Mitutoyo", "MIT-7731", accuracy_mm=0.01)

    assembly_shop = Workshop("Механоскладальний цех №1")
    assembly_shop.add_tool(drill)
    assembly_shop.add_tool(grinder)
    assembly_shop.add_tool(caliper)

    drill.assign_to(worker_ivan)
    caliper.assign_to(worker_olena)

    drill.use(10, load_factor=1.5)
    caliper.use("heavy")
    grinder.use(5)

    assembly_shop.print_inventory()

    print("\n--- Пошук інструментів ---")
    found_by_id = assembly_shop.find_tool(1)
    if found_by_id:
        print(f"Знайдено за ID 1: {found_by_id.name}")

    found_by_name = assembly_shop.find_tool("штангенциркуль")
    print(f"Знайдено за назвою: {[t.name for t in found_by_name]}")

    assembly_shop.run_mass_maintenance(wear_threshold=15.0)

    print("\n--- Історія ТО перфоратора ---")
    for record in drill.maintenance_history:
        print(f" * {record}")

    drill.release()
    assembly_shop.print_inventory()