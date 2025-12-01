USE university;
GO

INSERT INTO department VALUES
('Software Engineering', 'Engineering Building', 116000),
('Computer Engineering', 'Engineering Building', 115000),
('Teaching', 'Education Building', 110000),
('Architecture', 'Architecture Building', 120000);

INSERT INTO instructor VALUES
('1111', 'Ferhun Yorgancýoðlu', 'Software Engineering', 87000),
('4444', 'Cem Kalyoncu', 'Computer Engineering', 86000),
('5555', 'Vesile Evrim', 'Computer Engineering', 85000),
('2222', 'Ali Yücel', 'Teaching', 78000),
('6666', 'Ayþe Ertan', 'Teaching', 85000),
('3333', 'Deniz Demir', 'Architecture', 83000),
('7777', 'Canan Kaya', 'Architecture', 89000);

INSERT INTO student VALUES
('22120889', 'Ezgi Bacak', 'Software Engineering', 70),
('21125690', 'Ahmet Demir', 'Teaching', 55),
('22326950', 'Elif Kaya', 'Architecture', 58),
('21120888', 'Mahmud Acar', 'Computer Engineering', 60),
('21120881', 'Zeynep Acar', 'Computer Engineering', 58),
('21120882', 'Mehmet Yýlmaz', 'Computer Engineering', 60),
('21120883', 'Buse Taþ', 'Computer Engineering', 57),
('21120884', 'Emre Kaya', 'Computer Engineering', 59),
('21120885', 'Selin Güneþ', 'Computer Engineering', 60),
('20120888', 'Özde Ceylan', 'Software Engineering', 60),
('20231234', 'John Doe', 'Software Engineering', 60);

INSERT INTO advisor VALUES
('22120889', '1111'),
('21125690', '2222'),
('22326950', '3333'),
('21120888', '4444'),
('20120888', '5555'),
('21120881', '4444'),
('21120882', '5555'),
('21120883', '4444'),
('21120884', '5555'),
('21120885', '4444');

INSERT INTO course VALUES
('COMP337', 'Database Management Systems', 'Software Engineering', 4),
('COMP400', 'Advanced Databases', 'Software Engineering', 3),
('COMP401', 'Software Project Management', 'Software Engineering', 3),
('COMP402', 'Machine Learning', 'Software Engineering', 4),
('EDU201', 'Educational Psychology', 'Teaching', 3),
('ARC101', 'Design Fundamentals', 'Architecture', 3),
('COMP315', 'Object Oriented Programming 2', 'Computer Engineering', 4),
('COMP214', 'Operating Systems', 'Computer Engineering', 3),
('COMP218', 'Object Oriented Programming 1', 'Computer Engineering', 4);

INSERT INTO classroom VALUES
('Engineering Building', 'ASA100', 100),
('Engineering Building', 'AS115', 90),
('Education Building', 'AS121', 60),
('Architecture Building', 'AR303', 55);

INSERT INTO time_slot VALUES
('TS1', 'Wednesday', '14:00:00', '17:00:00'),
('TS2', 'Monday', '11:00:00', '12:30:00'),
('TS3', 'Friday', '14:00:00', '15:30:00'),
('TS4', 'Wednesday', '09:00:00', '12:00:00'),
('TS5', 'Tuesday', '09:00:00', '12:00:00'),
('TS6', 'Friday', '13:00:00', '16:00:00'),
('TS7', 'Thursday', '10:00:00', '13:00:00');

INSERT INTO section VALUES
('COMP337', '1', 'Fall', 2023, 'Engineering Building', 'ASA100', 'TS1'),
('COMP315', '1', 'Fall', 2024, 'Engineering Building', 'AS115', 'TS4'),
('COMP214', '1', 'Fall', 2024, 'Engineering Building', 'ASA100', 'TS5'),
('COMP218', '1', 'Fall', 2023, 'Engineering Building', 'AS115', 'TS6'),
('EDU201', '1', 'Spring', 2024, 'Education Building', 'AS121', 'TS2'),
('ARC101', '1', 'Spring', 2024, 'Architecture Building', 'AR303', 'TS3'),
('COMP214', '2', 'Fall', 2023, 'Engineering Building', 'AS115', 'TS6');

INSERT INTO teaches VALUES
('1111', 'COMP337', '1', 'Fall', 2023),
('1111', 'COMP218', '1', 'Fall', 2023),
('2222', 'EDU201', '1', 'Spring', 2024),
('3333', 'ARC101', '1', 'Spring', 2024),
('4444', 'COMP315', '1', 'Fall', 2024),
('5555', 'COMP214', '1', 'Fall', 2024);

INSERT INTO takes VALUES
('22120889', 'COMP337', '1', 'Fall', 2023, 'A'),
('21120888', 'COMP337', '1', 'Fall', 2023, 'B'),
('20231234', 'COMP337', '1', 'Fall', 2023, 'B'),
('21120881', 'COMP218', '1', 'Fall', 2023, 'B'),
('20120888', 'COMP218', '1', 'Fall', 2023, 'A'),
('21125690', 'EDU201', '1', 'Spring', 2024, 'B'),
('22326950', 'ARC101', '1', 'Spring', 2024, 'A');

INSERT INTO prereq VALUES
('COMP214', 'COMP315'),
('COMP218', 'COMP214');
