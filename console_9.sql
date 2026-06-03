create table employees (
                           emp_id serial primary key,
                           emp_name varchar(100),
                           job_level int,
                           salary numeric
);

create procedure adjust_salary(p_emp_id INT, OUT p_new_salary numeric)
as $$
    declare v_job_level int;
    begin
        select job_level into v_job_level from employees
        where emp_id = p_emp_id;
        if v_job_level = 1 THEN
            update employees
            set salary = salary * 1.05
            where emp_id = p_emp_id
            returning salary into p_new_salary;
        elsif v_job_level = 2 THEN
            update employees
            set salary = salary * 1.1
            where emp_id = p_emp_id
            returning salary into p_new_salary;
        else
            update employees
            set salary = salary * 1.15
            where emp_id = p_emp_id
            returning salary into p_new_salary;
        end if;
    end;
$$ language plpgsql;


call adjust_salary(3, p_new_salary := null);
select null;