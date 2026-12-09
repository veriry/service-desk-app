
BEGIN;


-- 0. Очистка. 

TRUNCATE TABLE comments, ticket_status_history, tickets, employees, equipment
    RESTART IDENTITY CASCADE;


-- 1. Сотрудники

INSERT INTO employees (id, full_name, job_title, department, is_deleted) VALUES
    (1, 'Иванов Алексей Петрович',   'Бухгалтер',                      'Бухгалтерия',  FALSE),
    (2, 'Смирнова Мария Игоревна',   'Менеджер по продажам',           'Отдел продаж', FALSE),
    (3, 'Козлов Дмитрий Сергеевич',  'Инженер технической поддержки',  'ИТ-отдел',     FALSE),
    (4, 'Новикова Елена Андреевна',  'Старший инженер',                'ИТ-отдел',     FALSE),
    (5, 'Орлов Сергей Викторович',   'Системный администратор',        'ИТ-отдел',     TRUE),
    (6, 'Васильев Игорь Николаевич', 'Специалист по кадрам',           'Отдел кадров', FALSE);

-- 2. Оборудование

INSERT INTO equipment (id, inventory_number, name, department, is_deleted) VALUES
    (1, 'INV-001', 'Ноутбук Lenovo ThinkPad E15',        'Бухгалтерия',  FALSE),
    (2, 'INV-002', 'МФУ HP LaserJet Pro M428',           'Отдел продаж', FALSE),
    (3, 'INV-003', 'Системный блок Dell OptiPlex 7090',  'ИТ-отдел',     FALSE),
    (4, 'INV-004', 'Принтер Canon i-SENSYS LBP6030',     'Отдел кадров', FALSE),
    (5, 'INV-005', 'Монитор Samsung S24 (списан)',       'Бухгалтерия',  TRUE);


-- 3. Заявки

INSERT INTO tickets (id, author_id, equipment_id, title, description, priority, status, created_at, assignee_id) VALUES
    (1, 1, 1, 'Не включается ноутбук',
        'Ноутбук не реагирует на кнопку питания, индикатор не горит.',
        'High', 'New', now() - interval '30 minutes', NULL),

    (2, 2, 2, 'МФУ не печатает',
        'При отправке документа на печать задание зависает в очереди.',
        'Normal', 'InProgress', now() - interval '5 hours', 3),

    (3, 6, 4, 'Замятие бумаги в принтере',
        'Бумага застревает при печати двусторонних документов.',
        'Low', 'Resolved', '2026-11-10 08:00:00+00', 4),

    (4, 2, 2, 'Заменить картридж в МФУ',
        'Печать идёт с полосами, требуется замена картриджа.',
        'Normal', 'Closed', '2026-11-05 10:00:00+00', 3),

    (5, 1, 1, 'Установить графический редактор',
        'Нужна установка Adobe Photoshop на рабочий ноутбук.',
        'Low', 'Cancelled', '2026-11-12 11:00:00+00', NULL),

    (6, 2, 2, 'Нет доступа к сетевой папке отдела',
        'После обновления системы не открывается общая папка продаж.',
        'High', 'New', '2026-11-28 09:00:00+00', NULL),

    (42, 1, 3, 'Не работает сервер печати',
        'Остановлена печать документов во всей бухгалтерии, срочно.',
        'Critical', 'InProgress', '2026-11-25 08:00:00+00', 4);


-- 4. История статусов

INSERT INTO ticket_status_history (ticket_id, from_status, to_status, changed_at, changed_by_id) VALUES
    -- №1 New
    (1,  NULL,         'New',        now() - interval '30 minutes',               1),

    -- №2 InProgress
    (2,  NULL,         'New',        now() - interval '5 hours',                  2),
    (2,  'New',        'InProgress', now() - interval '4 hours 30 minutes',       3),

    -- №3 Resolved
    (3,  NULL,         'New',        '2026-11-10 08:00:00+00',                    6),
    (3,  'New',        'InProgress', '2026-11-10 09:00:00+00',                    4),
    (3,  'InProgress', 'Resolved',   '2026-11-10 15:30:00+00',                    4),

    -- №4 Closed
    (4,  NULL,         'New',        '2026-11-05 10:00:00+00',                    2),
    (4,  'New',        'InProgress', '2026-11-05 10:30:00+00',                    3),
    (4,  'InProgress', 'Resolved',   '2026-11-05 16:00:00+00',                    3),
    (4,  'Resolved',   'Closed',     '2026-11-06 09:00:00+00',                    2),

    -- №5 Cancelled
    (5,  NULL,         'New',        '2026-11-12 11:00:00+00',                    1),
    (5,  'New',        'Cancelled',  '2026-11-12 12:00:00+00',                    1),

    -- №6 New (просрочена)
    (6,  NULL,         'New',        '2026-11-28 09:00:00+00',                    2),

    -- №42 InProgress (просрочена, задача B2)
    (42, NULL,         'New',        '2026-11-25 08:00:00+00',                    1),
    (42, 'New',        'InProgress', '2026-11-25 08:20:00+00',                    4);


-- 5. Комментарии
INSERT INTO comments (ticket_id, author_id, text, created_at) VALUES
    (2,  3, 'Выезд на место, проверяю драйвер принтера.',            now() - interval '4 hours'),
    (3,  4, 'Почистил прижимной ролик, бумага больше не застревает.', '2026-11-10 15:20:00+00'),
    (42, 4, 'Перезапускаю службу печати на сервере.',                '2026-11-25 08:30:00+00'),
    (42, 1, 'Печать по-прежнему не работает, ждём.',                 '2026-11-25 09:10:00+00');


-- 6. Синхронизация счётчиков id

SELECT setval(pg_get_serial_sequence('employees', 'id'), (SELECT MAX(id) FROM employees));
SELECT setval(pg_get_serial_sequence('equipment', 'id'), (SELECT MAX(id) FROM equipment));
SELECT setval(pg_get_serial_sequence('tickets',   'id'), (SELECT MAX(id) FROM tickets));

COMMIT;

