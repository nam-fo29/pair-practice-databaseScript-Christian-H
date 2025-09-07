START TRANSACTION;

DROP TABLE IF EXISTS course_materials, library_item, library_resources, departments;

CREATE TABLE course_materials (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(50)
);


CREATE TABLE library_item (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    course_materials_id INT NOT NULL REFERENCES course_materials(id),
    title VARCHAR(50)
    
    
);

CREATE TABLE library_resources (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(80)
);

CREATE TABLE departments (
	id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50),
    teacher VARCHAR(50)
    
);


INSERT INTO course_materials (title) VALUES ('Textbook');
INSERT INTO library_item (course_materials_id, title) VALUES (1, 'Biology Textbook');
INSERT INTO library_resources (title) VALUES ('study room');
INSERT INTO departments (department_name, teacher) VALUES ('Science', 'Mr. Stroud');


COMMIT;