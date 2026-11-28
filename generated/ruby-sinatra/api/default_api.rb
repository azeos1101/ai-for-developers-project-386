require 'json'


MyApp.add_route('POST', '/api/bookings', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_create_booking",
  "responseClass" => "Booking",
  "endpoint" => "/api/bookings",
  "notes" => "Запись на слот. Формат полей и доменные правила (дата вне окна, старт в прошлом, старт не на сетке 30 минут или не влезающий в часы, неизвестный `meeting_type_id`) — 422 validation. Пересечение интервалов, включая частичное наложение разных типов встреч и одновременные запросы, — 409 conflict; при гонке создаётся ровно одна бронь.",
  "parameters" => [
    {
      "name" => "body",
      "description" => "",
      "dataType" => "BookingInput",
      "paramType" => "body",
    }
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('POST', '/api/meeting-types', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_create_meeting_type",
  "responseClass" => "MeetingType",
  "endpoint" => "/api/meeting-types",
  "notes" => "Создание типа встречи. `id` задаёт владелец — слаг `^[a-z0-9-]{1,64}$`. Неверный формат `id`, названия или длительности (вне 30-240 или не кратна 30) — 422 validation; занятый `id` — 409 conflict.",
  "parameters" => [
    {
      "name" => "body",
      "description" => "",
      "dataType" => "MeetingTypeInput",
      "paramType" => "body",
    }
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('GET', '/api/availability', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_get_availability",
  "responseClass" => "Availability",
  "endpoint" => "/api/availability",
  "notes" => "Доступность стартов конкретной даты: только старты с шагом 30 минут, целиком влезающие в рабочие часы 09:00-18:00. Прошедшие старты сегодняшнего дня — `available: false`. Неизвестный `meeting_type_id` — 404 not_found; дата в прошлом, вне окна или неверного формата — 422 validation.",
  "parameters" => [
    {
      "name" => "date",
      "description" => "Дата в формате YYYY-MM-DD",
      "dataType" => "String",
      "allowableValues" => "",
      "paramType" => "query",
    },
    {
      "name" => "meeting_type_id",
      "description" => "Идентификатор типа встречи (слаг)",
      "dataType" => "String",
      "allowableValues" => "",
      "paramType" => "query",
    },
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('GET', '/api/availability/days', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_get_availability_days",
  "responseClass" => "AvailabilitySummary",
  "endpoint" => "/api/availability/days",
  "notes" => "Счётчики свободных слотов по всем дням окна записи за один запрос. Ответ содержит все 14 дней окна по возрастанию даты, включая дни с нулём свободных слотов. Неизвестный `meeting_type_id` — 404 not_found; неверный формат параметра — 422 validation.",
  "parameters" => [
    {
      "name" => "meeting_type_id",
      "description" => "Идентификатор типа встречи (слаг)",
      "dataType" => "String",
      "allowableValues" => "",
      "paramType" => "query",
    },
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('GET', '/api/health', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_health",
  "responseClass" => "HealthStatus",
  "endpoint" => "/api/health",
  "notes" => "Проверка живости сервиса",
  "parameters" => [
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('GET', '/api/bookings', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_list_bookings",
  "responseClass" => "Array<Booking>",
  "endpoint" => "/api/bookings",
  "notes" => "Предстоящие брони: только со стартом строго позже текущего момента (Europe/Moscow), отсортированы по дате и началу по возрастанию; пустой массив, когда записей нет.",
  "parameters" => [
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end


MyApp.add_route('GET', '/api/meeting-types', {
  "resourcePath" => "/Default",
  "summary" => "",
  "nickname" => "api_list_meeting_types",
  "responseClass" => "Array<MeetingType>",
  "endpoint" => "/api/meeting-types",
  "notes" => "Список типов встреч",
  "parameters" => [
    ]}) do
  cross_origin
  # the guts live here

  {"message" => "yes, it worked"}.to_json
end

