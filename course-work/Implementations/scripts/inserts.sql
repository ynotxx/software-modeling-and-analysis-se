USE EduPlatformDB;
GO

INSERT INTO [USER] (Username, Email, Password, Phone_Number, Date_Of_Birth) VALUES
('dimitarVelev','dimitar.velev@gmail.com','b3stP@ss','0881234765','1987-01-20'),
('misho_manev','misho_manev@abv.bg','m1sho123','0876539876','1999-02-19'),
('slavi_milev','s.milevv@gmail.com','slavSl93','0891234567','1993-05-22'),
('iva_peneva','iva.peneva@gmail.com','artSpirit','0897896514','1991-04-14'),
('petya_ilieva','petya.ilieva@gmail.com','pretty123','0889614235','2002-03-18'),
('niki_kirova','niki.kirova@gmail.com','testT3st','0894335678','1994-07-20'),
('marry_todorova','mary.todorova23@gmail.com','Qwerty123','0895637491','1994-01-13'),
('ivan_ivanov','i.ivanov@gmail.com','ivanpass12','0896254837','2001-11-20'),
('georgi_hristov','georgi.h@gmail.com','geoPass1','0897645123','1988-08-08'),
('katrin_slavova','kat.slav@gmail.com','katPass8','0897123456','1995-12-11'),
('teodor_angelov','t.angelov@abv.bg','teoPass99','0884512987','1997-06-15'),
('simona_raykova','simona.r@gmail.com','simo2025','0893412876','2000-09-29');

INSERT INTO INSTRUCTOR (First_Name, Last_Name, Bio, Hire_Date) VALUES
(N'Александър', N'Тодоров', N'Софтуерен архитект с 10 години опит в .NET и бази данни.', '2022-03-15'),
(N'Виктория', N'Николова', N'BI анализатор и специалист по визуализация на данни.', '2023-01-10'),
(N'Стефан', N'Василев', N'UI/UX дизайнер и уеб разработчик.', '2023-06-20'),
(N'Десислава', N'Кръстева', N'Ръководител на ИТ проекти и бизнес анализатор.', '2024-02-01'),
(N'Калоян', N'Маринов', N'Backend разработчик и специалист по микроуслуги.', '2023-09-12'),
(N'Радостина', N'Пенева', N'Експерт по информационна сигурност и мрежи.', '2024-04-18'),
(N'Мартин', N'Костов', N'DevOps инженер с фокус върху облачни технологии.', '2023-11-05'),
(N'Биляна', N'Стоянова', N'Маркетинг стратег и SEO консултант.', '2024-05-22'),
(N'Никола', N'Добрев', N'Data Scientist и лектор по машинно обучение.', '2023-08-30'),
(N'Елица', N'Григорова', N'Финансов анализатор и експерт по бизнес моделиране.', '2024-07-14');

INSERT INTO CATEGORY (Name, Description) VALUES
('Programming', 'Software development and coding courses'),
('Databases & BI', 'Relational databases, SQL and Power BI analytics'),
('Web Design', 'UI/UX design, Figma and prototyping'),
('Data Science', 'Python, statistics and machine learning'),
('Business & Management', 'Agile, Scrum and project management'),
('Cybersecurity', 'Network security, ethical hacking and data protection'),
('DevOps & Cloud', 'Docker, Kubernetes, CI/CD and cloud infrastructure'),
('Digital Marketing', 'SEO, content strategy and paid advertising'),
('Mobile Development', 'iOS and Android application development'),
('Finance & Excel', 'Financial analysis, Excel modeling and accounting');

INSERT INTO COURSE (Instructor_ID, Title, Description, Price, Level, Published_Date) VALUES
(1, 'C# Fundamentals', 'Complete object-oriented programming course with C#.', 50.00, 'Beginner', '2024-01-15'),
(1, 'MS SQL Server Advanced', 'Query optimization, stored procedures and triggers.', 75.00, 'Advanced', '2024-03-10'),
(2, 'Power BI Data Analytics', 'Building interactive dashboards and data models.', 60.00, 'Intermediate', '2024-05-05'),
(2, 'Python for Data Analysis', 'Working with Pandas, NumPy and data cleaning.', 65.00, 'Intermediate', '2024-07-20'),
(3, 'Modern UI/UX with Figma', 'Designing user interfaces from scratch.', 40.00, 'Beginner', '2024-09-01'),
(3, 'React Frontend Development', 'Building dynamic single-page web applications.', 70.00, 'Intermediate', '2024-11-12'),
(4, 'Agile Project Management', 'Scrum framework and team leadership.', 45.00, 'Beginner', '2025-01-18'),
(5, 'ASP.NET Core Web API', 'Creating RESTful services with .NET 8.', 80.00, 'Advanced', '2025-02-22'),
(6, 'Cybersecurity Essentials', 'Protecting networks, servers and web applications.', 55.00, 'Beginner', '2025-03-14'),
(7, 'Docker and Kubernetes Basics', 'Containerization and orchestration in production.', 85.00, 'Advanced', '2025-04-09'),
(8, 'Digital Marketing & SEO', 'Search engine optimization and social media campaigns.', 35.00, 'Beginner', '2025-05-19'),
(9, 'Machine Learning with Scikit-Learn', 'Supervised and unsupervised learning models in Python.', 90.00, 'Advanced', '2025-06-25'),
(10, 'Excel for Business Finance', 'Pivot tables, financial forecasting and macros.', 45.00, 'Intermediate', '2025-08-03');

INSERT INTO LESSON (Course_ID, Title, Duration_Minutes, Video_URL) VALUES
(1, 'Introduction to .NET', 25, 'https://cdn.eduplatform.bg/cs-01'),
(1, 'Variables and Loops', 40, 'https://cdn.eduplatform.bg/cs-02'),
(2, 'Indexes and Execution Plans', 45, 'https://cdn.eduplatform.bg/sql-01'),
(2, 'Stored Procedures and Triggers', 50, 'https://cdn.eduplatform.bg/sql-02'),
(3, 'Connecting Data Sources', 30, 'https://cdn.eduplatform.bg/pbi-01'),
(3, 'DAX Measures and Visuals', 45, 'https://cdn.eduplatform.bg/pbi-02'),
(4, 'Pandas DataFrames', 35, 'https://cdn.eduplatform.bg/py-01'),
(5, 'Color Theory and Typography', 30, 'https://cdn.eduplatform.bg/fig-01'),
(6, 'Components and Hooks', 50, 'https://cdn.eduplatform.bg/react-01'),
(7, 'Sprint Planning Basics', 25, 'https://cdn.eduplatform.bg/agile-01'),
(8, 'Controllers and Middleware', 40, 'https://cdn.eduplatform.bg/api-01'),
(9, 'Common Web Vulnerabilities', 35, 'https://cdn.eduplatform.bg/sec-01'),
(9, 'Firewalls and Encryption', 45, 'https://cdn.eduplatform.bg/sec-02'),
(10, 'Writing Dockerfiles', 40, 'https://cdn.eduplatform.bg/doc-01'),
(10, 'Kubernetes Pods and Services', 55, 'https://cdn.eduplatform.bg/doc-02'),
(11, 'Keyword Research Strategies', 30, 'https://cdn.eduplatform.bg/seo-01'),
(12, 'Linear Regression and Classification', 50, 'https://cdn.eduplatform.bg/ml-01'),
(13, 'Dynamic Financial Models', 40, 'https://cdn.eduplatform.bg/xls-01');

INSERT INTO COURSE_CATEGORY (Course_ID, Category_ID) VALUES
(1, 1),
(2, 1), (2, 2),
(3, 2), (3, 5),
(4, 1), (4, 4),
(5, 3),
(6, 1), (6, 3), (6, 9),
(7, 5),
(8, 1),
(9, 6),
(10, 7), (10, 1),
(11, 8),
(12, 4),
(13, 10), (13, 5);

INSERT INTO ENROLLMENT (User_ID, Course_ID, Status, Amount, Completion_Percentage, Enrolled_At) VALUES
(1, 1, 'Completed', 50.00, 100, '2025-02-14'),
(2, 2, 'Completed', 75.00, 100, '2025-03-05'),
(3, 3, 'Completed', 60.00, 100, '2025-04-10'),
(4, 3, 'Completed', 60.00, 90, '2025-04-22'),
(5, 4, 'Completed', 65.00, 85, '2025-05-12'),
(6, 5, 'Completed', 40.00, 100, '2025-06-02'),
(7, 6, 'Active', 70.00, 45, '2025-07-12'),
(8, 7, 'Pending', 45.00, 0, '2025-08-15'),
(9, 8, 'Completed', 80.00, 95, '2025-09-05'),
(10, 9, 'Completed', 55.00, 100, '2025-10-18'),
(11, 10, 'Active', 85.00, 50, '2025-11-03'),
(12, 11, 'Completed', 35.00, 100, '2025-12-11'),
(1, 12, 'Completed', 90.00, 80, '2026-01-19'),
(2, 13, 'Completed', 45.00, 100, '2026-02-08'),
(3, 1, 'Completed', 50.00, 100, '2026-03-14'),
(4, 6, 'Active', 70.00, 65, '2026-04-20'),
(5, 9, 'Pending', 55.00, 0, '2026-05-11'),
(6, 10, 'Completed', 85.00, 90, '2026-06-25'),
(7, 11, 'Completed', 35.00, 100, '2026-08-09'),
(8, 13, 'Active', 45.00, 30, '2026-09-17');

INSERT INTO PAYMENT (Enrollment_ID, Amount, Status, TimeStamp) VALUES
(1, 50.00, 'Paid', '2025-02-14'),
(2, 75.00, 'Paid', '2025-03-05'),
(3, 60.00, 'Paid', '2025-04-10'),
(4, 60.00, 'Paid', '2025-04-22'),
(5, 65.00, 'Paid', '2025-05-12'),
(6, 40.00, 'Paid', '2025-06-02'),
(7, 70.00, 'Paid', '2025-07-12'),
(8, 45.00, 'Pending', '2025-08-15'),
(9, 80.00, 'Paid', '2025-09-05'),
(10, 55.00, 'Paid', '2025-10-18'),
(11, 85.00, 'Paid', '2025-11-03'),
(12, 35.00, 'Paid', '2025-12-11'),
(13, 90.00, 'Paid', '2026-01-19'),
(14, 45.00, 'Paid', '2026-02-08'),
(15, 50.00, 'Paid', '2026-03-14'),
(16, 70.00, 'Paid', '2026-04-20'),
(17, 55.00, 'Pending', '2026-05-11'),
(18, 85.00, 'Paid', '2026-06-25'),
(19, 35.00, 'Paid', '2026-08-09'),
(20, 45.00, 'Paid', '2026-09-17');

INSERT INTO REVIEW (User_ID, Enrollment_ID, Rating, Content) VALUES
(1, 1, 5, N'Много ясни обяснения и добри примери.'),
(2, 2, 5, N'Супер курс за оптимизация на заявки в SQL.'),
(3, 3, 5, N'Практически курс по Power BI, веднага го приложих на работа.'),
(4, 4, 5, N'Добре структурирани уроци с реални данни.'),
(5, 5, 4, N'Добро темпо, покрива основите на Pandas.'),
(6, 6, 4, N'Добро въведение във Figma, но ми се искаше още упражнения.'),
(7, 7, 3, N'Добър материал, но втората част е малко бърза.'),
(9, 9, 5, N'Най-добрият курс за .NET API, който съм минавал.'),
(10, 10, 4, N'Полезни съвети за сигурност в мрежата.'),
(12, 12, 4, N'Кратко и ясно, върши работа за начинаещи.'),
(1, 13, 5, N'Сложен материал, но обяснен достъпно.'),
(2, 14, 5, N'Много полезни трикове за Excel.'),
(3, 15, 4, N'Добър старт в C#.'),
(6, 18, 3, N'Добра основа за Docker, но Kubernetes частта е кратка.');
GO