drop database if exists PROJECT_2021;  
										
create database PROJECT_2021;

use PROJECT_2021;

 create table employee (
 E_AT integer,
 ENAME varchar(20),
 ELASTNAME varchar(20),
 EAVENUE varchar(20),
 EAVENUE_NUMBER integer,
 ECITY varchar(15),
 EPHONE integer,
 ESALARY integer,
 INTERNSHIP varchar(30),
 Recruitment_DATE date,
 primary key(E_AT));

create table branch_store (
 E_AT integer,
 SNUMBER integer,
 SNAME varchar(20),
 SPHONE integer,
 SAVENUE varchar(20),
 SAVENUE_NUMBER integer,
 SCITY varchar(15),
 primary key(SNUMBER,E_AT),
 CONSTRAINT foreign key(E_AT) references employee(E_AT));

create table manager (
 E_AT integer,
 DEEGRE_TITLE varchar(20),
 AQUISITION date,
 primary key (E_AT),
 CONSTRAINT foreign key(E_AT) references employee(E_AT));
 
 create table expert (
 E_AT integer,
 WORK_EXPERIENCE integer,
 primary key (E_AT),
 CONSTRAINT foreign key(E_AT) references employee(E_AT));
 
 create table charge (
 E_AT integer,
 CNAME varchar(20),
 SEX char(1),
 AGE integer,
 primary key (E_AT,CNAME),
 CONSTRAINT foreign key(E_AT) references employee(E_AT));

create table buyer (
B_AT integer,
BNAME varchar(20),
BLASTNAME varchar(20),
BAVENUE varchar(20),
BAVENUE_NUMBER integer,
BCITY varchar(15),
LICENCE_NUMBER integer,
bDATE date,
primary key (B_AT));

create table association(
B_AT integer,
E_AT integer,
SNUMBER integer,
primary key (B_AT,E_AT,SNUMBER),
CONSTRAINT foreign key(E_AT) references employee(E_AT),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(SNUMBER) references branch_store(SNUMBER));

create table Car (
LICENCE_PLATE varchar(10),
FACTORY_PRICE integer,
CUBIC_METRES integer,
primary key (LICENCE_PLATE,CUBIC_METRES));

create table Accidents (
ANUMBER integer,
ADATE date,
ALOCATION varchar(30),
primary key (ANUMBER,ADATE,ALOCATION));

create table Insucrance_plan (
INUMBER integer,
ISTART date,
IEND date,
IPRICE integer,
COMPENSATION integer,
primary key (INUMBER));

create table Commercial (
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
primary key (LICENCE_PLATE,CUBIC_METRES),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES));
 
create table Passenger (
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
primary key (LICENCE_PLATE,CUBIC_METRES),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES));

create table Buyer_HAS_Car (
B_AT integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
primary key (B_AT,LICENCE_PLATE,CUBIC_METRES),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES));


create table Connected_on_accidents(
B_AT integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
ANUMBER integer,
ADATE date,
ALOCATION varchar(30),
primary key (B_AT,LICENCE_PLATE,CUBIC_METRES,ANUMBER,ADATE,ALOCATION),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES),
CONSTRAINT foreign key(ANUMBER) references Accidents(ANUMBER),
CONSTRAINT foreign key(ADATE) references Accidents(ADATE),
CONSTRAINT foreign key(ALOCATION) references Accidents(ALOCATION));

create table AGGREGATION_Car_buyer (
B_AT integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
primary key (B_AT,LICENCE_PLATE,CUBIC_METRES),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES));

create table AGGREGATION_Car_buyer_Accidents (
B_AT integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
ANUMBER integer,
ADATE date,
ALOCATION varchar(30),
primary key (B_AT,LICENCE_PLATE,CUBIC_METRES,ANUMBER,ADATE,ALOCATION),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES),
CONSTRAINT foreign key(ANUMBER) references Accidents(ANUMBER),
CONSTRAINT foreign key(ADATE) references Accidents(ADATE),
CONSTRAINT foreign key(ALOCATION) references Accidents(ALOCATION));

create table Responsible_Employee (
E_AT integer,
B_AT integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
ANUMBER integer,
ADATE date,
ALOCATION varchar(30),
primary key (E_AT,B_AT,LICENCE_PLATE,CUBIC_METRES,ANUMBER,ADATE,ALOCATION),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(E_AT) references employee(E_AT),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES),
CONSTRAINT foreign key(ANUMBER) references Accidents(ANUMBER),
CONSTRAINT foreign key(ADATE) references Accidents(ADATE),
CONSTRAINT foreign key(ALOCATION) references Accidents(ALOCATION));

create table commensurate (
B_AT integer,
E_AT integer,
SNUMBER integer,
LICENCE_PLATE varchar(10),
CUBIC_METRES integer,
INUMBER integer,
ANUMBER integer,
ADATE date,
ALOCATION varchar(30),
primary key (B_AT,E_AT,SNUMBER,LICENCE_PLATE,CUBIC_METRES,INUMBER,ANUMBER,ADATE,ALOCATION),
CONSTRAINT foreign key(B_AT) references buyer(B_AT),
CONSTRAINT foreign key(E_AT) references employee(E_AT),
CONSTRAINT foreign key(SNUMBER) references branch_store(SNUMBER),
CONSTRAINT foreign key(LICENCE_PLATE) references Car(LICENCE_PLATE),
CONSTRAINT foreign key(CUBIC_METRES) references Car(CUBIC_METRES),
CONSTRAINT foreign key(INUMBER) references Insucrance_plan(INUMBER),
CONSTRAINT foreign key(ANUMBER) references Accidents(ANUMBER),
CONSTRAINT foreign key(ADATE) references Accidents(ADATE),
CONSTRAINT foreign key(ALOCATION) references Accidents(ALOCATION));

insert into branch_store values
(6513,1,'Έργο Η.',2810386555,'Αβέρωφ',1,'ΗΡΑΚΛΕΙΟ'),
(4861,2,'Έργο Α.',210747555,'Λυσιμαχίας',14,'ΑΘΗΝΑ'),
(4365,3,'Έργο Θ.',2310856555,'Αναπαύσεως',38,'ΘΕΣΣΑΛΟΝΙΚΗ'),
(3964,4,'Έργο Χ.',28210324555 ,'Καλισπερίδων',8,'ΧΑΝΙΑ'),
(1432,5,'Έργο Ρ.',28310748555 ,'Δημακόπουλου',4,'ΡΕΘΥΜΝΟ');

insert into employee values
(4861,'Κώστας','Αναγνώστου','Χαλάνδρη',121,'ΑΘΗΝΑ',6983346578,1000,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΔΙΑΜΕΣΟΛΑΒΗΤΗΣ','2000-3-1'),
(7615,'Γιώργος','Παπαβασηλίου','Μαρούσι',69,'ΑΘΗΝΑ',6949534674,1500,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΠΡΑΓΜΑΤΟΓΝΩΜΟΝΩΝ','2013-10-10'),
(5789,'Γιάννης','Γιάνναρης','Κολοκοτρώνη',37,'ΘΕΣΣΑΛΟΝΙΚΗ',6932465723,1100,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΠΡΑΓΜΑΤΟΓΝΩΜΟΝΩΝ','1986-25-3'),
(4365,'Μαρία','Δουμπιώτη','Κλειούς',8,'ΘΕΣΣΑΛΟΝΙΚΗ',6931879645,1500,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΔΙΑΜΕΣΟΛΑΒΗΤΗΣ','2010-20-8'),
(8742,'Ιωάννα','Ζαχαρίου','Γιαμπουλάκη',25,'ΧΑΝΙΑ',6944785647,900,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΠΡΑΓΜΑΤΟΓΝΩΜΟΝΩΝ','2019-13-11'),
(3964,'Παντελής','Διαμαντόπουλος','Κυδωνίας',15,'ΧΑΝΙΑ',6989872345,1500,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΔΙΑΜΕΣΟΛΑΒΗΤΗΣ','1997-25-12'),
(1234,'Αφροδήτη','Κεχαγιά','Κουρητών',44,'ΡΕΘΥΜΝΟ',6945768234,1000,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΠΡΑΓΜΑΤΟΓΝΩΜΟΝΩΝ','2008-12-7'),
(1432,'Στέλιος','Κούνδουρος','Γερακάρη',32,'ΡΕΘΥΜΝΟ',6959874631,1500,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΔΙΑΜΕΣΟΛΑΒΗΤΗΣ','1999-3-9'),
(9798,'Δούκισα','Νομικού','Θερίσσου',8,'ΗΡΑΚΛΕΙΟ',6931245120,1200,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΠΡΑΓΜΑΤΟΓΝΩΜΟΝΩΝ','2004-27-2'),
(6513,'Βασίλης','Δράκος','Έβανς',20,'ΗΡΑΚΛΕΙΟ',6949564833,2000,'ΑΣΦΑΛΙΣΤΙΚΟΣ ΔΙΑΜΕΣΟΛΑΒΗΤΗΣ','1996-22-6');

insert into manager values
(4861,'Ασφαλιστικά Χρηματοοικονομικά','1998-3-10'),
(4365,'Ασφαλιστικά Χρηματοοικονομικά','2008-20-8'),
(3964,'Ασφαλιστικά Χρηματοοικονομικά','1996-25-9'),
(1432,'Ασφαλιστικά Χρηματοοικονομικά','1998-3-10'),
(6513,'Ασφαλιστικά Χρηματοοικονομικά','1995-22-9');

insert into expert values
(7615,12),
(5789,3),
(8742,10),
(1234,7),
(9798,5);

insert into charge values
(7615,'Αποστόλης','M',15),
(5789,'Μαρία','F',17),
(8742,'Ανδρομάχη','F',13),
(6513,'Γιώργος','M',11),
(3964,'Παύλος','M',18);

insert into buyer values
(4162,'Κώστας','Βούρος','Θερίσσου',142,'ΗΡΑΚΛΕΙΟ',015238769,'1985-3-1'),
(7928,'Γιώργος','Θεοδωσίου','Μαρούσι',43,'ΑΘΗΝΑ',018765423,'1997-10-10'),
(5598,'Γιάννης','Ηλιάδης','Κολοκοτρώνη',2,'ΘΕΣΣΑΛΟΝΙΚΗ',016231256,'2000-25-3'),
(4875,'Μαρία','Αγγελίδου','Γερακάρη',87,'ΡΕΘΥΜΝΟ',019757328,'1999-20-8'),
(8723,'Ιωάννα','Γαλάνη','Γιαμπουλάκη',7,'ΧΑΝΙΑ',018583729,'1995-13-11');

insert into association values
(4162,6513,1),
(7928,4861,2),
(5598,4365,3),
(8723,1432,4),
(4875,3964,5);

insert into Car values
('ΗΡΚ-3897',44000,1800),
('ΥΑΚ-3467',35000,1600),
('ΝΑΚ-3478',60000,2000),
('ΡΕΚ-5478',28000,1400),
('ΧΝΚ-1367',12500,1000),
('ΗΡΒ-3797',39000,1700),
('ΥΑΒ-3367',32000,1500),
('ΝΑΒ-3278',50000,1900),
('ΡΕΒ-5778',24000,1300),
('ΧΝΒ-1967',15000,1100);

insert into Accidents values
(12125,'2017-3-25','ΗΡΑΚΛΕΙΟ'),
(23256,'2018-5-8','ΑΘΗΝΑ'),
(34467,'2019-8-13','ΘΕΣΣΑΛΟΝΙΚΗ'),
(45758,'2020-1-30','ΡΕΘΥΜΝΟ'),
(46869,'2020-11-11','ΧΑΝΙΑ');

insert into Insurance_plan values
(237569.4,'2020-1-23','2020-27-7',130,20000),
(243467.4,'2020-2-11','2020-18-8',115,15000),
(252364.4,'2020-3-27','2020-6-10',150,25000),
(267897.4,'2020-4-5','2020-10-15',100,12000),
(272156.4,'2020-5-30','2020-29-12',80,10000);

insert into Commercial values
('ΗΡΚ-3897',1800),
('ΥΑΚ-3467',1600),
('ΝΑΚ-3478',2000),
('ΡΕΚ-5478',1400),
('ΧΝΚ-1367',1000);

insert into Passenger values
('ΗΡΒ-3797',1700),
('ΥΑΒ-3367',1500),
('ΝΑΒ-3278',1900),
('ΡΕΒ-5778',1300),
('ΧΝΒ-1967',1100);

insert into Buyer_HAS_Car values
(4162,'ΗΡΒ-3797',1700),
(7928,'ΥΑΒ-3367',1500),
(7928,'ΗΡΚ-3897',1800),
(7928,'ΥΑΚ-3467',1600),
(5598,'ΝΑΒ-3278',1900),
(5598,'ΝΑΚ-3478',2000),
(4875,'ΡΕΒ-5778',1300),
(4875,'ΡΕΚ-5478',1400),
(8723,'ΧΝΚ-1367',1000),
(8723,'ΧΝΒ-1967',1100);

insert into Connected_on_accidents values
(4162,'ΗΡΒ-3797',1700,12125,'2017-25-3','ΗΡΑΚΛΕΙΟ'),
(7928,'ΥΑΚ-3467',1600,23256,'2018-8-5','ΑΘΗΝΑ'),
(5598,'ΝΑΒ-3278',1900,34467,'2019-13-8','ΘΕΣΣΑΛΟΝΙΚΗ'),
(4875,'ΡΕΚ-5478',1400,45758,'2020-30-1','ΡΕΘΥΜΝΟ'),
(8723,'ΧΝΚ-1367',1000,46869,'2020-11-11','ΧΑΝΙΑ');

insert into AGGREGATION_Car_buyer values
(4162,'ΗΡΒ-3797',1700),
(7928,'ΥΑΒ-3367',1500),
(7928,'ΗΡΚ-3897',1800),
(7928,'ΥΑΚ-3467',1600),
(5598,'ΝΑΒ-3278',1900),
(5598,'ΝΑΚ-3478',2000),
(4875,'ΡΕΒ-5778',1300),
(4875,'ΡΕΚ-5478',1400),
(8723,'ΧΝΚ-1367',1000),
(8723,'ΧΝΒ-1967',1100);

insert into AGGREGATION_Car_buyer_Accidents values
(4162,'ΗΡΒ-3797',1700,12125,'2017-25-3','ΗΡΑΚΛΕΙΟ'),
(7928,'ΥΑΚ-3467',1600,23256,'2018-8-5','ΑΘΗΝΑ'),
(5598,'ΝΑΒ-3278',1900,34467,'2019-13-8','ΘΕΣΣΑΛΟΝΙΚΗ'),
(4875,'ΡΕΚ-5478',1400,45758,'2020-30-1','ΡΕΘΥΜΝΟ'),
(8723,'ΧΝΚ-1367',1000,46869,'2020-11-11','ΧΑΝΙΑ');

insert into commensurate values
(4162,6513,1,'ΗΡΒ-3797',1700,237569.4,12125,'2017-25-3','ΗΡΑΚΛΕΙΟ'),
(7928,4861,2,'ΥΑΚ-3467',1600,243467.4,23256,'2018-8-5','ΑΘΗΝΑ'),
(5598,4365,3,'ΝΑΒ-3278',1900,252364.4,34467,'2019-13-8','ΘΕΣΣΑΛΟΝΙΚΗ'),
(4875,1432,4,'ΡΕΚ-5478',1400,267897.4,45758,'2020-30-1','ΡΕΘΥΜΝΟ'),
(8723,3964,5,'ΧΝΚ-1367',1000,272156.4,46869,'2020-11-11','ΧΑΝΙΑ');

insert into Responsible_Employee values
(9798,4162,'ΗΡΒ-3797',1700,12125,'2017-25-3','ΗΡΑΚΛΕΙΟ'),
(7615,7928,'ΥΑΚ-3467',1600,23256,'2018-8-5','ΑΘΗΝΑ'),
(5789,5598,'ΝΑΒ-3278',1900,34467,'2019-13-8','ΘΕΣΣΑΛΟΝΙΚΗ'),
(1234,4875,'ΡΕΚ-5478',1400,45758,'2020-30-1','ΡΕΘΥΜΝΟ'),
(8742,8723,'ΧΝΚ-1367',1000,46869,'2020-11-11','ΧΑΝΙΑ');

update employee
set ESALARY=ESALARY+ESALARY*10/100
where Recruitment_DATE <= '2000-30-11';
select * from employee;

delete from Insurance_plan
where  IEND <= '2015-30-11';
select * from Insurance_plan;

SELECT B_AT,BNAME,BLASTNAME
from buyer
where BCITY='ΗΡΑΚΛΕΙΟ';

SELECT ANUMBER,ADATE,ALOCATION
from Responsible_Employee,employee,buyer
where E_AT=E_AT and ENAME='Κώστας' and ELASTNAME='Παπαδόπουλος'
or B_AT=B_AT and BNAME='Κώστας' and BLASTNAME='Παπαδόπουλος';

SELECT B_AT,BNAME,BLASTNAME
from AGGREGATION_Car_buyer_Accidents,buyer
where ADATE>='2014-1-1' and ADATE<='2014-31-12' and ALOCATION='ΗΡΑΚΛΕΙΟ';

SELECT ALOCATION
from Accidents
where ADATE>='2014-1-1' and ADATE<='2014-31-12' and count(ANUMBER)>=ALL(SELECT count(ANUMBER)
																        from Accidents   
                                                                        group by ALOCATION);

SELECT E_AT,ENAME,ELASTNAME 
from commensurate,manager,branch_store,insurance_plan,employee
where sum(IPRICE)>= All(select sum(IPRICE)
				       from insurance_plan,commensurate,branch_store
                       group by SNUMBER);

SELECT ENAME,ELASTNAME,Recruitment_DATE
from employee
where  ECITY='ΗΡΑΚΛΕΙΟ';