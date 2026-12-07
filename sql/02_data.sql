-- Всего 120 сотрудников, 10 отделов, 12 позиций в каждом.

INSERT INTO departments (department_name, location) VALUES
('Sales', 'Moscow'),
('Support', 'Moscow'),
('Engineering', 'Saint Petersburg'),
('Marketing', 'Moscow'),
('Finance', 'Moscow'),
('HR', 'Kazan'),
('Legal', 'Moscow'),
('Operations', 'Novosibirsk'),
('Product', 'Saint Petersburg'),
('Design', 'Kazan');

INSERT INTO positions (position_name, base_salary) VALUES
('Junior Specialist', 30000.00),
('Specialist', 40000.00),
('Senior Specialist', 55000.00),
('Analyst', 50000.00),
('Developer', 65000.00),
('Designer', 48000.00),
('Coordinator', 38000.00),
('Team Lead', 75000.00),
('Manager', 70000.00),
('Director', 95000.00);


-- Для таблицы employees я попросила ИИ сгенерировать данные по моим трендам:
-- 1) в sales и support будет повышенная текучка кадров;
-- 2) engineering и finance будут иметь более высокие ЗП, чем другие отделы, при той же должности;
-- 3) пиковым периодом приема на работу в 2024 году будет первый и третий квартал.

INSERT INTO employees (full_name, department_id, position_id, salary, hire_date, termination_date)
SELECT
    'Employee ' || i,
    ((i - 1) % 10) + 1 AS department_id,
    (((i - 1) + ((i - 1) / 10)) % 10) + 1 AS position_id,
    ROUND(
        (
            (SELECT base_salary FROM positions WHERE position_id = (((i - 1) + ((i - 1) / 10)) % 10) + 1)
            * CASE
                WHEN ((i - 1) % 10) + 1 IN (3, 5) THEN 1.25
                WHEN ((i - 1) % 10) + 1 = 2 THEN 0.90
                ELSE 1.00
              END
            + ((i * 97) % 400) - 150
        )::numeric,
        2
    ) AS salary,
    DATE '2024-01-01' + (
        CASE
            WHEN i <= 16 THEN (i % 28)               -- Jan: 16 hires
            WHEN i <= 30 THEN 31 + (i % 27)          -- Feb: 14 hires
            WHEN i <= 42 THEN 60 + (i % 28)          -- Mar: 12 hires
            WHEN i <= 50 THEN 91 + (i % 27)          -- Apr: 8 hires
            WHEN i <= 57 THEN 121 + (i % 28)         -- May: 7 hires
            WHEN i <= 63 THEN 152 + (i % 27)         -- Jun: 6 hires
            WHEN i <= 73 THEN 182 + (i % 28)         -- Jul: 10 hires
            WHEN i <= 87 THEN 213 + (i % 28)         -- Aug: 14 hires
            WHEN i <= 102 THEN 244 + (i % 27)        -- Sep: 15 hires
            WHEN i <= 110 THEN 274 + (i % 28)        -- Oct: 8 hires
            WHEN i <= 116 THEN 305 + (i % 27)        -- Nov: 6 hires
            ELSE 335 + (i % 28)                      -- Dec: 4 hires
        END
    ) AS hire_date,
    CASE
        WHEN ((i - 1) % 10) + 1 = 1 AND ((i - 1) / 10) < 6 THEN DATE '2025-03-01' + (i % 25)
        WHEN ((i - 1) % 10) + 1 = 2 AND ((i - 1) / 10) < 5 THEN DATE '2025-04-01' + (i % 25)
        WHEN ((i - 1) % 10) + 1 IN (4, 8) AND ((i - 1) / 10) < 2 THEN DATE '2025-05-01' + (i % 25)
        WHEN ((i - 1) % 10) + 1 IN (3, 5, 6, 7, 9, 10) AND ((i - 1) / 10) = 0 THEN DATE '2025-06-01' + (i % 25)
        ELSE NULL
    END AS termination_date
FROM generate_series(1, 120) AS i;