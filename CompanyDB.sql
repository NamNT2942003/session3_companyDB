CREATE SCHEMA company

CREATE TABLE company.Departments(
    department_id   SERIAL PRIMARY KEY ,
    department_name VARCHAR(150) NOT NULL
)
CREATE TABLE company.Project(
    project_id      SERIAL PRIMARY KEY ,
    project_name    VARCHAR(150) NOT NULL ,
    start_date      DATE   DEFAULT current_date,
    end_date        DATE                        
)
CREATE TABLE company.Employees(
    emp_id   SERIAL  PRIMARY KEY ,
    name     VARCHAR(150) NOT NULL ,
    dob      DATE,
    department_id INT REFERENCES company.Departments(department_id)
)
CREATE TABLE company.EmployeeProject(
    emp_id   INT    REFERENCES company.Employees(emp_id),
    project_id INT   REFERENCES company.Project(project_id)
)