import Foundation
// Подключаем Foundation. В этом коде можно и без него,
// но обычно его оставляют в Swift-файлах.


// MARK: - Задание №1. Протокол описания объекта

// protocol — это "правило" или "шаблон".
// Любой тип, который принимает этот протокол,
// обязан иметь name и метод describe().
protocol Describable {
    // var name: String { get }
    // означает: у объекта должно быть свойство name типа String.
    // { get } значит, что это свойство обязательно можно читать.
    var name: String { get }
    
    // Метод должен возвращать строку с описанием объекта.
    func describe() -> String
}

// struct Book реализует протокол Describable.
// Значит, внутри Book обязательно должны быть name и describe().
struct Book: Describable {
    var name: String       // Название книги
    var author: String     // Автор книги
    
    // Метод возвращает описание книги.
    func describe() -> String {
        return "Книга: \(name), автор: \(author)"
    }
}

// struct Movie тоже реализует Describable.
struct Movie: Describable {
    var name: String              // Название фильма
    var durationMinutes: Int      // Длительность фильма в минутах
    
    // Метод возвращает описание фильма.
    func describe() -> String {
        return "Фильм: \(name), длительность: \(durationMinutes) минут"
    }
}

print("Задание 1:")

// let создает константу.
// items — массив объектов, которые соответствуют протоколу Describable.
// В одном массиве могут лежать и Book, и Movie,
// потому что оба типа имеют общий протокол Describable.
let items: [Describable] = [
    Book(name: "Гарри Поттер", author: "Дж. К. Роулинг"),
    Movie(name: "Интерстеллар", durationMinutes: 169)
]

// for проходит по каждому элементу массива.
// item — текущий элемент массива.
for item in items {
    // У каждого item вызываем describe().
    // Swift знает, что метод describe() есть,
    // потому что item имеет тип Describable.
    print(item.describe())
}

print()
// Пустой print просто делает пустую строку для красивого вывода.


// MARK: - Задание №2. Протокол с расчетом и принудительное раскрытие

// Priceable — протокол для объектов, у которых есть цена.
protocol Priceable {
    // price можно читать.
    var price: Double { get }
    
    // Метод должен возвращать цену с налогом.
    func priceWithTax() -> Double
}

// Product реализует протокол Priceable.
struct Product: Priceable {
    var title: String    // Название товара
    var price: Double    // Цена товара без налога
    
    // Метод считает цену с налогом 22%.
    func priceWithTax() -> Double {
        // 1.22 значит +22% к цене.
        return price * 1.22
    }
}

// Функция ищет товар по названию.
// Product? означает: функция может вернуть Product, а может вернуть nil.
func findProduct(by title: String, in products: [Product]) -> Product? {
    // Проходим по всем товарам в массиве products.
    for product in products {
        // Если название товара совпало с title,
        // возвращаем найденный товар.
        if product.title == title {
            return product
        }
    }
    
    // Если цикл закончился и товар не найден,
    // возвращаем nil.
    return nil
}

print("Задание 2:")

// Создаем массив товаров.
let products = [
    Product(title: "Laptop", price: 1000),
    Product(title: "Phone", price: 700),
    Product(title: "Mouse", price: 50)
]

// findProduct возвращает Product?.
// В этом случае мы точно знаем, что Laptop есть в массиве.
// Поэтому используем ! — принудительное раскрытие optional.
let foundProduct = findProduct(by: "Laptop", in: products)!

// Выводим цену найденного товара с налогом.
print("Цена Laptop с налогом:", foundProduct.priceWithTax())

// Теперь ищем товар, которого нет.
// Здесь используем if let — безопасное раскрытие optional.
if let missingProduct = findProduct(by: "Tablet", in: products) {
    // Этот блок выполнится, если товар найден.
    print("Цена Tablet с налогом:", missingProduct.priceWithTax())
} else {
    // Этот блок выполнится, если функция вернула nil.
    print("Товар Tablet не найден")
}

print()


// MARK: - Задание №3. Парсинг даты с guard let

// Функция принимает строку и пытается получить из нее дату.
// Возвращает кортеж: day, month, year.
// В конце стоит ?, значит функция может вернуть nil.
func parseDate(_ input: String) -> (day: Int, month: Int, year: Int)? {
    
    // split(separator: ".") делит строку по точкам.
    // Например "12.04.2025" станет ["12", "04", "2025"].
    let parts = input.split(separator: ".")
    
    // guard проверяет условие.
    // Если условие false, выполняется else и функция сразу заканчивается.
    guard parts.count == 3 else {
        return nil
    }
    
    // Int(parts[0]) пытается превратить первую часть в число.
    // Например "12" станет 12.
    // Если преобразовать нельзя, получится nil.
    guard let day = Int(parts[0]) else {
        return nil
    }
    
    // Преобразуем вторую часть строки в месяц.
    guard let month = Int(parts[1]) else {
        return nil
    }
    
    // Преобразуем третью часть строки в год.
    guard let year = Int(parts[2]) else {
        return nil
    }
    
    // Проверяем, что день от 1 до 31.
    guard day >= 1 && day <= 31 else {
        return nil
    }
    
    // Проверяем, что месяц от 1 до 12.
    guard month >= 1 && month <= 12 else {
        return nil
    }
    
    // Проверяем, что год больше 0.
    guard year > 0 else {
        return nil
    }
    
    // Если все проверки прошли успешно,
    // возвращаем кортеж из трех чисел.
    return (day, month, year)
}

print("Задание 3:")

// Массив строк для проверки функции parseDate.
let dates = [
    "12.04.2025",    // правильная дата
    "12-04-2025",    // неправильный разделитель
    "абв.02.2025",   // первая часть не число
    "20.15.2025"     // месяц 15 неправильный
]

// Проверяем каждую дату из массива.
for date in dates {
    // parseDate(date) возвращает optional.
    // if let безопасно раскрывает результат.
    if let parsedDate = parseDate(date) {
        // Если дата корректная, выводим день, месяц и год.
        print("\(date): день \(parsedDate.day), месяц \(parsedDate.month), год \(parsedDate.year)")
    } else {
        // Если функция вернула nil, значит дата неправильная.
        print("\(date): неверный формат даты")
    }
}

print()


// MARK: - Задание №4. Профиль пользователя и оператор ??

struct UserProfile {
    var username: String      // Обязательное поле
    var nickname: String?     // Optional: может быть строкой или nil
    var city: String?         // Optional
    var phone: String?        // Optional
    
    // Метод возвращает строку с информацией о пользователе.
    func displayInfo() -> String {
        
        // ?? означает: если слева nil, взять значение справа.
        // Если nickname есть, используем nickname.
        // Если nickname == nil, используем username.
        let finalNickname = nickname ?? username
        
        // Если city == nil, подставляем "не указан".
        let finalCity = city ?? "не указан"
        
        // Если phone == nil, подставляем "не указан".
        let finalPhone = phone ?? "не указан"
        
        // Возвращаем готовую строку.
        return "Пользователь: \(username), ник: \(finalNickname), город: \(finalCity), телефон: \(finalPhone)"
    }
}

print("Задание 4:")

// Профиль, где заполнены все поля.
let fullProfile = UserProfile(
    username: "alex",
    nickname: "AlexPro",
    city: "Almaty",
    phone: "+77777777777"
)

// Профиль, где nickname и city равны nil.
let partialProfile = UserProfile(
    username: "ivan",
    nickname: nil,
    city: nil,
    phone: "87001234567"
)

// Выводим информацию о первом профиле.
print(fullProfile.displayInfo())

// Выводим информацию о втором профиле.
// Там, где nil, подставятся значения по умолчанию.
print(partialProfile.displayInfo())

print()


// MARK: - Задание №5. Опциональная цепочка в иерархии классов

class Address {
    var street: String
    
    // init вызывается при создании Address.
    init(street: String) {
        // self.street — свойство объекта.
        // street справа — параметр init.
        self.street = street
    }
}

class Company {
    var name: String
    var address: Address? // Компания может иметь адрес, а может не иметь.
    
    init(name: String, address: Address?) {
        self.name = name
        self.address = address
    }
}

class Employee {
    var fullName: String
    var company: Company? // Сотрудник может иметь компанию, а может не иметь.
    
    init(fullName: String, company: Company?) {
        self.fullName = fullName
        self.company = company
    }
}

// Функция пытается вывести улицу компании сотрудника.
func printEmployeeStreet(_ employee: Employee) {
    
    // employee.company?.address?.street — optional chaining.
    // Swift идет по цепочке:
    // 1. Есть ли company?
    // 2. Есть ли у company address?
    // 3. Если есть, берет street.
    // Если на любом этапе nil, весь результат будет nil.
    if let street = employee.company?.address?.street {
        // Если улица найдена, выводим ее.
        print("\(employee.fullName), улица компании: \(street)")
    } else {
        // Если company или address равны nil, выводим сообщение.
        print("\(employee.fullName): Улица недоступна")
    }
}

print("Задание 5:")

// Сотрудник без компании.
let employeeWithoutCompany = Employee(fullName: "Иван Иванов", company: nil)

// Компания без адреса.
let companyWithoutAddress = Company(name: "NoAddressCompany", address: nil)

// Сотрудник с компанией, но у компании нет адреса.
let employeeWithoutAddress = Employee(fullName: "Петр Петров", company: companyWithoutAddress)

// Создаем адрес.
let address = Address(street: "Абая")

// Создаем компанию с адресом.
let companyWithAddress = Company(name: "TechCorp", address: address)

// Создаем сотрудника с компанией и адресом.
let employeeWithFullData = Employee(fullName: "Анна Смирнова", company: companyWithAddress)

// Проверяем все три случая.
printEmployeeStreet(employeeWithoutCompany)
printEmployeeStreet(employeeWithoutAddress)
printEmployeeStreet(employeeWithFullData)

print()


// MARK: - Задание №6. Словарь конфигурации с опциональным поиском

struct Settings {
    
    // private значит, что storage нельзя читать или менять напрямую извне.
    // Работать со словарем можно только через методы структуры.
    private var storage: [String: String]
    
    // init принимает словарь и сохраняет его в storage.
    init(storage: [String: String]) {
        self.storage = storage
    }
    
    // Метод ищет значение по ключу.
    // Возвращает String?, потому что ключ может отсутствовать.
    func value(for key: String) -> String? {
        return storage[key]
    }
    
    // Метод ищет значение по ключу.
    // Если ключа нет, возвращает defaultValue.
    func value(for key: String, default defaultValue: String) -> String {
        // storage[key] может вернуть nil.
        // ?? подставляет defaultValue, если слева nil.
        return storage[key] ?? defaultValue
    }
    
    // Метод возвращает первый символ значения.
    // Character? потому что символ может отсутствовать.
    func firstCharacter(for key: String) -> Character? {
        // storage[key] возвращает String?.
        // ?.first пытается взять первый символ только если строка есть.
        // Если ключа нет или строка пустая, результат будет nil.
        return storage[key]?.first
    }
}

// Отдельная демонстрационная функция для guard let.
func demonstrateExistingKey(settings: Settings, key: String) {
    
    // settings.value(for: key) возвращает String?.
    // guard let безопасно раскрывает optional.
    // Если nil, выполняется else.
    guard let value = settings.value(for: key) else {
        print("Ключ \(key) не найден")
        return
    }
    
    // Если значение найдено, оно уже не optional,
    // и его можно спокойно использовать.
    print("Значение для ключа \(key): \(value)")
}

print("Задание 6:")

// Создаем объект Settings.
// Внутри storage будет храниться этот словарь.
let settings = Settings(storage: [
    "theme": "dark",
    "language": "ru",
    "empty": ""
])

// Ищем существующий ключ theme через функцию с guard let.
demonstrateExistingKey(settings: settings, key: "theme")

// Ищем отсутствующий ключ font.
// Такого ключа нет, поэтому вернется значение по умолчанию "system".
let missingValue = settings.value(for: "font", default: "system")
print("Значение отсутствующего ключа font:", missingValue)

// Пытаемся получить первый символ значения по ключу language.
if let first = settings.firstCharacter(for: "language") {
    // language = "ru", первый символ — r.
    print("Первый символ language:", first)
} else {
    print("Первый символ language недоступен")
}

// Пытаемся получить первый символ отсутствующего ключа font.
if let first = settings.firstCharacter(for: "font") {
    print("Первый символ font:", first)
} else {
    // Этот блок выполнится, потому что ключа font нет.
    print("Первый символ font недоступен")
}

// Пытаемся получить первый символ пустой строки.
if let first = settings.firstCharacter(for: "empty") {
    print("Первый символ empty:", first)
} else {
    // Этот блок выполнится, потому что строка пустая.
    print("Первый символ empty недоступен")
}
