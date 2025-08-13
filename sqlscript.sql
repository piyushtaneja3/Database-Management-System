REM   Script: dbms project final tobesubmitted
REM   dbms

create table customers (customer_id number(10) primary key,Customer_name varchar2(50)not null,Email_id varchar2(50)not null,Phone_no number(10));

insert into customers values(1,'John doe','john.doe@gmail.com',1234567890);

insert into customers values(2,'Jain Smith','Jain.Smith@gmail.com',9574637282);

insert into customers values(3,'Michael Johnson','Michael.Johnson@gmail.com',8464632828);

insert into customers values(4,'Emily Davis','Emily.Davis@gmail.com',7836483738);

insert into customers values(5,'Robert Brown','Robert.Brown@gmail.com',6483748393);

select * from customers;

create table movies (movie_id number(10) primary key,Movie_name varchar2(50) not null,length number(10),language varchar2(20));

insert into Movies values(1,'Movie_1',120,'English') 
insert into Movies values(2,'Movie_2',110,'Spanish') 
insert into Movies values(3,'Movie_3',130,'French') 
insert into Movies values(4,'Movie_4',100,'German') 
insert into Movies values(5,'Movie_5',150,'Japanese');

insert into Movies values(1,'Movie_1',120,'English');

insert into Movies values(2,'Movie_2',110,'Spanish');

insert into Movies values(3,'Movie_3',130,'French');

insert into Movies values(4,'Movie_4',100,'German');

insert into Movies values(5,'Movie_5',150,'Japanese');

select * from Movies;

create table Genre ( Movie_id number(10) references Movies(Movie_id), Genre varchar2(10),primary key(Movie_id,Genre));

insert into Genre values(1,'Action');

insert into Genre values(2,'Drama');

insert into Genre values(3,'Comedy');

insert into Genre values(4,'Romance');

insert into Genre values(5,'Thriller');

select * from Genre;

create table Shows (show_id number(10) primary key,D_Date date,Time varchar2(10),Hall_id number(10) references Halls(Hall_id),Movie_id number(10) references Movies(Movie_id));

create table price (price_id number(10) primary key,Type varchar2(20),price number(10) );

insert into price values(1,'Standard',20);

insert into price values(2,'Premium',15);

insert into price values(3,'VIP',20);

insert into price values(4,'Balcony',25);

insert into price values(5,'Box',30);

select * from price ;

create table Halls (hall_id number(10) primary key);

insert into Halls values(1);

insert into Halls values(2);

insert into Halls values(3);

insert into Halls values(4);

insert into Halls values(5);

select * from halls;

create table Seats(Seat_id number(10) primary key,No_of_seats number(10),Seat_Category Varchar2(10),Class varchar(20),hall_id references halls(hall_id) );

alter table seats drop column class;

insert into seats values(1,100,'Standard',1);

insert into seats values(2,20,'Premium',1);

insert into Seats values(3,50,'VIP',1);

insert into seats values(4,30,'Balcony',1);

insert into seats values(5,10,'Box',1);

insert into seats values(6,70,'Standard',2);

insert into seats values(7,20,'Premium',2);

insert into seats values(8,15,'VIP',2);

insert into seats values(9,10,'Box',2);

insert into seats values(10,25,'Balcony',2);

insert into seats values(11,90,'Standard',3);

insert into seats values(12,40,'Premium',3);

insert into seats values(13,20,'VIP',3);

insert into seats values(14,10,'Box',3);

insert into seats values(15,15,'Balcony',3);

insert into seats values(16,60,'Standard',4);

insert into seats values(17,20,'Premium',4);

insert into seats values(18,10,'VIP',4);

insert into seats values(19,5,'Box',4);

insert into seats values(20,8,'Balcony',4);

insert into seats values(21,95,'Standard',5);

insert into seats values(22,45,'Premium',5);

insert into seats values(23,25,'VIP',5);

insert into seats values(24,15,'Box',5);

insert into seats values(25,10,'Balcony',5);

select * from Seats ;

create table Shows (show_id number(10) primary key,show_Date date,Time varchar2(10),Hall_id number(10) references Halls(Hall_id),Movie_id number(10) references Movies(Movie_id));

insert into Shows values(1,to_date('2025-05-05','YYYY-MM-DD'),'18:00',1,1);

insert into Shows values(2,to_date('2025-05-05','YYYY-MM-DD'),'20:00',2,2);

insert into Shows values(3,to_date('2025-05-06','YYYY-MM-DD'),'19:00',3,3);

insert into Shows values(4,to_date('2025-05-06','YYYY-MM-DD'),'21:00',4,4);

insert into Shows values(5,to_date('2025-05-07','YYYY-MM-DD'),'17:00',5,5);

select * from movies;

select * from shows;

create table Transaction (Transaction_id number(10) primary key ,Amount number(10),T_Date date,Price_id references Price(price_id));

insert into Transaction values(1,20,to_date('2025-05-05','YYYY-MM-DD'),1);

insert into Transaction values(2,45,to_date('2025-05-05','YYYY-MM-DD'),2);

insert into Transaction values(3,60,to_date('2025-05-05','YYYY-MM-DD'),3);

insert into Transaction values(4,50,to_date('2025-05-06','YYYY-MM-DD'),4);

insert into Transaction values(5,120,to_date('2025-05-07','YYYY-MM-DD'),5);

select * from transaction;

create table Booked_Ticket (Ticket_no number(10) primary key,transaction_id references Transaction(transaction_id),Show_id references Shows(Show_id),seat_id references seats(seat_id),hall_id references halls(hall_id));

insert into Booked_ticket values(1,1,1) 
insert into Booked_ticket values(2,2,2) 
insert into Booked_ticket values(3,2,2);

insert into Booked_ticket values(1,1,1,1,1);

insert into Booked_ticket values(2,2,1,2,1);

insert into Booked_ticket values(3,2,1,2,1);

insert into Booked_ticket values(4,2,2,7,2);

insert into Booked_ticket values(5,3,1,3,1);

insert into Booked_ticket values(6,3,2,8,2);

insert into Booked_ticket values(7,3,3,13,3);

insert into Booked_ticket values(8,4,1,4,1);

insert into Booked_ticket values(9,4,2,10,2);

insert into Booked_ticket values(10,5,3,14,3);

insert into Booked_ticket values(11,5,1,5,1);

insert into Booked_ticket values(12,5,2,9,2);

insert into Booked_ticket values(13,5,4,19,4);

select * from booked_ticket;

select * from booked_ticket;

select * from booked_ticket;

select * from booked_ticket;

ALTER TABLE Booked_Ticket  
ADD ( 
    customer_id NUMBER(10), 
    CONSTRAINT fk_customer_id FOREIGN KEY (customer_id) REFERENCES Customers(customer_id) 
);

truncate table booked_ticket


INSERT INTO Customers VALUES (6, 'Daniel Wilson', 'Daniel.Wilson@gmail.com', 9123456789);

INSERT INTO Customers VALUES (7, 'Sophia Martinez', 'Sophia.Martinez@gmail.com', 9988776655);

INSERT INTO Customers VALUES (8, 'William Anderson', 'William.Anderson@gmail.com', 8877665544);

INSERT INTO Customers VALUES (9, 'Olivia Taylor', 'Olivia.Taylor@gmail.com', 7766554433);

INSERT INTO Customers VALUES (10, 'James Thomas', 'James.Thomas@gmail.com', 6655443322);

INSERT INTO Customers VALUES (11, 'Ava Moore', 'Ava.Moore@gmail.com', 5544332211);

INSERT INTO Customers VALUES (12, 'Benjamin Jackson', 'Benjamin.Jackson@gmail.com', 4433221100);

INSERT INTO Customers VALUES (13, 'Isabella White', 'Isabella.White@gmail.com', 3322110099);

insert into Booked_ticket values(1,1,1,1,1,1);

insert into Booked_ticket values(2,2,1,2,1,2);

insert into Booked_ticket values(3,2,1,2,1,3);

insert into Booked_ticket values(4,2,2,7,2,4);

insert into Booked_ticket values(5,3,1,3,1,5);

insert into Booked_ticket values(6,3,2,8,2,6);

insert into Booked_ticket values(7,3,3,13,3,7);

insert into Booked_ticket values(8,4,1,4,1,8);

insert into Booked_ticket values(9,4,2,10,2,9);

insert into Booked_ticket values(10,5,3,14,3,10);

insert into Booked_ticket values(11,5,1,5,1,11);

insert into Booked_ticket values(12,5,2,9,2,12);

insert into Booked_ticket values(13,5,4,19,4,13);

CREATE OR REPLACE PROCEDURE BookTickets(  
    p_customer_id IN NUMBER,  
    p_show_id IN NUMBER,  
    p_hall_id IN NUMBER,       
    p_num_tickets IN NUMBER,  
    p_seat_category IN VARCHAR2  
) AS  
    v_available_seats NUMBER;  
    v_ticket_price NUMBER;  
    v_total_price NUMBER;  
    v_seat_id NUMBER;  
    v_transaction_id NUMBER;  
    v_ticket_no NUMBER;  
BEGIN  
      
    SELECT SUM(No_of_Seats)  
    INTO v_available_seats  
    FROM Seats  
    WHERE Seat_Category = p_seat_category  
      AND Hall_id = p_hall_id;  
  
    IF v_available_seats < p_num_tickets THEN  
        DBMS_OUTPUT.PUT_LINE('Not enough seats available for Hall: ' || p_hall_id);  
        RETURN;  
    END IF;  
  
      
    SELECT Price  
    INTO v_ticket_price  
    FROM Price  
    WHERE Type = p_seat_category;  
  
    
    v_total_price := v_ticket_price * p_num_tickets;  
  
     
    SELECT NVL(MAX(Transaction_id), 0) + 1  
    INTO v_transaction_id  
    FROM Transaction;  
  
    INSERT INTO Transaction(Transaction_id, Amount, T_Date, Price_id)  
    VALUES (v_transaction_id, v_total_price, SYSDATE,  
            (SELECT Price_id FROM Price WHERE Type = p_seat_category));  
  
   
    FOR i IN 1..p_num_tickets LOOP  
         
        SELECT Seat_id  
        INTO v_seat_id  
        FROM (  
            SELECT Seat_id  
            FROM Seats  
            WHERE Seat_Category = p_seat_category  
              AND Hall_id = p_hall_id  
        );  
  
         
        SELECT NVL(MAX(Ticket_no), 0) + 1  
        INTO v_ticket_no  
        FROM Booked_Ticket;  
  
          
        INSERT INTO Booked_Ticket(Ticket_no, Transaction_id, Show_id, Seat_id, Customer_id, Hall_id)  
        VALUES (v_ticket_no, v_transaction_id, p_show_id, v_seat_id, p_customer_id, p_hall_id);  
    END LOOP;  
  
    DBMS_OUTPUT.PUT_LINE('Tickets booked successfully for Hall ID: ' || p_hall_id);  
    DBMS_OUTPUT.PUT_LINE('Total Amount: ' || v_total_price);  
  
EXCEPTION  
    WHEN NO_DATA_FOUND THEN  
        DBMS_OUTPUT.PUT_LINE('Error: Required data not found.');  
    WHEN OTHERS THEN  
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM);  
END;  
/

BEGIN 
    BookTickets( 
        p_customer_id   => 1,       
        p_show_id       => 1,        
        p_hall_id       => 1,        
        p_num_tickets   => 2,         
        p_seat_category => 'Premium'   
    ); 
END; 
/

CREATE OR REPLACE PROCEDURE CancelBooking( 
    p_ticket_no IN NUMBER 
) AS 
    v_count NUMBER; 
BEGIN 
    SELECT COUNT(*) INTO v_count 
    FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    IF v_count = 0 THEN 
        DBMS_OUTPUT.PUT_LINE('Error: Ticket number ' || p_ticket_no || ' does not exist.'); 
        RETURN; 
    END IF; 
 
    DELETE FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    DBMS_OUTPUT.PUT_LINE('Booking with Ticket Number ' || p_ticket_no || ' has been successfully canceled.'); 
EXCEPTION 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM); 
END; 
/

CREATE OR REPLACE PROCEDURE CancelBooking( 
    p_ticket_no IN NUMBER 
) AS 
    v_count NUMBER; 
BEGIN 
    SELECT COUNT(*) INTO v_count 
    FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    IF v_count = 0 THEN 
        DBMS_OUTPUT.PUT_LINE('Error: Ticket number ' || p_ticket_no || ' does not exist.'); 
        RETURN; 
    END IF; 
 
    DELETE FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    DBMS_OUTPUT.PUT_LINE('Booking with Ticket Number ' || p_ticket_no || ' has been successfully canceled.'); 
EXCEPTION 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM); 
END; 
/

CREATE OR REPLACE PROCEDURE CancelBooking( 
    p_ticket_no IN NUMBER 
) AS 
    v_count NUMBER; 
BEGIN 
    SELECT COUNT(*) INTO v_count 
    FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    IF v_count = 0 THEN 
        DBMS_OUTPUT.PUT_LINE('Error: Ticket number ' || p_ticket_no || ' does not exist.'); 
        RETURN; 
    END IF; 
 
    DELETE FROM Booked_Ticket 
    WHERE Ticket_no = p_ticket_no; 
 
    DBMS_OUTPUT.PUT_LINE('Booking with Ticket Number ' || p_ticket_no || ' has been successfully canceled.'); 
EXCEPTION 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM); 
END; 
/

BEGIN 
    CancelBooking(p_ticket_no => 1); 
END; 
/

CREATE OR REPLACE FUNCTION GetTicketDetails  
 RETURN SYS_REFCURSOR  
 IS  
 v_cursor SYS_REFCURSOR;  
 BEGIN  
 OPEN v_cursor FOR  
 SELECT BT.Ticket_No, C.Customer_name, P.Type  
 FROM Booked_Ticket BT  
 JOIN Customers C ON BT.Customer_Id = C.Customer_id  
 JOIN Transaction S ON BT.transaction_id = S.transaction_id  
 JOIN Price P ON S.Price_ID = P.Price_ID;  
 RETURN v_cursor;  
 END;  
/

DECLARE  
 v_ticket_cursor SYS_REFCURSOR;  
 v_ticket_id NUMBER;  
 v_customer_name VARCHAR2(50);  
 v_ticket_type VARCHAR2(20);  
 BEGIN  
 v_ticket_cursor := GetTicketDetails;  
 LOOP  
 FETCH v_ticket_cursor INTO v_ticket_id, v_customer_name,  
 v_ticket_type;  
 EXIT WHEN v_ticket_cursor%NOTFOUND;  
 DBMS_OUTPUT.PUT_LINE('Ticket ID: ' || v_ticket_id || ',  
 Customer Name: ' || v_customer_name || ', Ticket Type: ' ||  
 v_ticket_type);  
 END LOOP;  
 CLOSE v_ticket_cursor;  
 END;
/

CREATE OR REPLACE FUNCTION CheckAvailableSeats(  
 p_show_id IN NUMBER  
 ) RETURN NUMBER  
 IS  
 v_total_seats NUMBER;  
 v_booked_seats NUMBER;  
 v_available_seats NUMBER;  
 BEGIN  
 SELECT No_of_seats INTO v_total_seats  
 FROM Seats  
 WHERE Seat_id = (SELECT Seat_id FROM Halls WHERE  
 Hall_ID = (SELECT Hall_ID FROM Shows WHERE Show_ID =  
 p_show_id));  
 SELECT COUNT(*) INTO v_booked_seats  
 FROM Booked_Ticket  
 WHERE Show_ID = p_show_id;  
 v_available_seats := v_total_seats- v_booked_seats;  
 RETURN v_available_seats;  
 END; 
/

CREATE OR REPLACE FUNCTION CheckAvailableSeats(  
 p_show_id IN NUMBER  
 ) RETURN NUMBER  
 IS  
 v_total_seats NUMBER;  
 v_booked_seats NUMBER;  
 v_available_seats NUMBER;  
 BEGIN  
 SELECT No_of_seats INTO v_total_seats  
 FROM Seats  
 WHERE Seat_id = (SELECT Seat_id FROM Halls WHERE  
 Hall_ID = (SELECT Hall_ID FROM Shows WHERE Show_ID =  
 p_show_id));  
 SELECT COUNT(*) INTO v_booked_seats  
 FROM Booked_Ticket  
 WHERE Show_ID = p_show_id;  
 v_available_seats := v_total_seats- v_booked_seats;  
 RETURN v_available_seats;  
 END; 
/

CREATE OR REPLACE FUNCTION CheckAvailableSeats( 
    p_show_id IN NUMBER 
) RETURN NUMBER 
IS 
    v_hall_id         NUMBER; 
    v_total_seats     NUMBER := 0; 
    v_booked_seats    NUMBER := 0; 
    v_available_seats NUMBER := 0; 
BEGIN 
 
    SELECT Hall_ID INTO v_hall_id 
    FROM Shows 
    WHERE Show_ID = p_show_id; 
 
    SELECT SUM(No_of_Seats) INTO v_total_seats 
    FROM Seats 
    WHERE Hall_ID = v_hall_id; 
 
    SELECT COUNT(*) INTO v_booked_seats 
    FROM Booked_Ticket 
    WHERE Show_ID = p_show_id; 
 
    v_available_seats := v_total_seats - v_booked_seats; 
 
    RETURN v_available_seats; 
 
EXCEPTION 
    WHEN NO_DATA_FOUND THEN 
        DBMS_OUTPUT.PUT_LINE('No data found for Show_ID: ' || p_show_id); 
        RETURN NULL; 
    WHEN OTHERS THEN 
        DBMS_OUTPUT.PUT_LINE('An unexpected error occurred: ' || SQLERRM); 
        RETURN NULL; 
END; 
/

DECLARE  
 v_show_id NUMBER := 1;  
 v_available_seats NUMBER;  
 BEGIN  
 v_available_seats := CheckAvailableSeats(v_show_id);  
DBMS_OUTPUT.PUT_LINE('Available Seats for Show ' ||  
 v_show_id || ': ' || v_available_seats);  
 END;
/

CREATE OR REPLACE FUNCTION CalculateShowRevenue  
 RETURN VARCHAR2  
 IS  
 v_show_id NUMBER;  
 v_total_revenue NUMBER := 0;  
 v_show_revenue VARCHAR2(200) := '';  
 CURSOR show_cursor IS  
 SELECT DISTINCT Show_ID  
 FROM Booked_Ticket;  
 BEGIN  
 FOR show_rec IN show_cursor LOOP  
 v_show_id := show_rec.Show_ID;  
 DECLARE  
 v_show_total_revenue NUMBER := 0;  
 v_ticket_price NUMBER;  
 BEGIN  
 FOR ticket_rec IN (SELECT * FROM Booked_Ticket  
 WHERE Show_ID = v_show_id) LOOP  
 SELECT Price  
 INTO v_ticket_price  
 FROM Price  
 WHERE Price_ID = (SELECT Price_ID FROM transaction  
 WHERE transaction_ID = v_show_id);  
 v_show_total_revenue := v_show_total_revenue +  
 v_ticket_price;  
END LOOP;  
 v_show_revenue := v_show_revenue || 'Show ID: ' ||  
 v_show_id || ', Revenue: ' || TO_CHAR(v_show_total_revenue) ||  
 CHR(10);  
 v_total_revenue := v_total_revenue +  
 v_show_total_revenue;  
 END;  
 END LOOP;  
 v_show_revenue := v_show_revenue || 'Total Revenue: ' ||  
 TO_CHAR(v_total_revenue);  
 RETURN v_show_revenue;  
 END;
/

CREATE OR REPLACE FUNCTION CalculateShowRevenue  
 RETURN VARCHAR2  
 IS  
 v_show_id NUMBER;  
 v_total_revenue NUMBER := 0;  
 v_show_revenue VARCHAR2(200) := '';  
 CURSOR show_cursor IS  
 SELECT DISTINCT Show_ID  
 FROM Booked_Ticket;  
 BEGIN  
 FOR show_rec IN show_cursor LOOP  
 v_show_id := show_rec.Show_ID;  
 DECLARE  
 v_show_total_revenue NUMBER := 0;  
 v_ticket_price NUMBER;  
 BEGIN  
 FOR ticket_rec IN (SELECT * FROM Booked_Ticket  
 WHERE Show_ID = v_show_id) LOOP  
 SELECT Price  
 INTO v_ticket_price  
 FROM Price  
 WHERE Price_ID = (SELECT Price_ID FROM transaction  
 WHERE transaction_ID = v_show_id);  
 v_show_total_revenue := v_show_total_revenue +  
 v_ticket_price;  
END LOOP;  
 v_show_revenue := v_show_revenue || 'Show ID: ' ||  
 v_show_id || ', Revenue: ' || TO_CHAR(v_show_total_revenue) ||  
 CHR(10);  
 v_total_revenue := v_total_revenue +  
 v_show_total_revenue;  
 END;  
 END LOOP;  
 v_show_revenue := v_show_revenue || 'Total Revenue: ' ||  
 TO_CHAR(v_total_revenue);  
 RETURN v_show_revenue;  
 END; 
/

DECLARE  
 v_show_revenue VARCHAR2(200);  
 BEGIN  
 v_show_revenue := CalculateShowRevenue;  
 DBMS_OUTPUT.PUT_LINE(v_show_revenue);  
 END;
/

CREATE OR REPLACE TRIGGER Phone_Number_Length_Trigger  
 BEFORE INSERT OR UPDATE ON Customers  
 FOR EACH ROW  
 BEGIN  
 IF Length(:NEW.Phone_No) < 9 THEN  
 RAISE_APPLICATION_ERROR(-20019, 'Phone number cannot be  
 under 10 characters!');  
 END IF;  
 END;
/

INSERT INTO Customers (Customer_id, Customer_Name, Email_Id,  
 Phone_NO)  
 VALUES (6, 'Trap', 'trapscam@scammer.com', '99999');

insert into customers values(6,'joe doe','joe.doe@gamil.com','12345');

CREATE OR REPLACE TRIGGER Minimum_Length_Trigger  
 BEFORE INSERT ON Customers  
 FOR EACH ROW  
 BEGIN  
 IF LENGTH(:NEW.Customer_Name) < 5 THEN  
 RAISE_APPLICATION_ERROR(-20001, 'Customer name must be at  
 least 5 characters long!');  
 END IF;  
 END;
/

INSERT INTO Customers (Customer_id, Customer_Name, Email_Id,  
 Phone_NO)  
 VALUES (6, 'Trap', 'trapscam@scammer.com', '99999');

