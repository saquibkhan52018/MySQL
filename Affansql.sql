show databases;
create database bankingdb;
use BankingDB;
create table customers
(
customerID int,
FirstNAME VARCHAR(50),
LASTNAME VARCHAR (50),
EMAIL VARCHAR (100),
Phone varchar(20)
);
show table;
drop table customers;

create table customers
(
customerID int,
FirstNAME VARCHAR(50),
LASTNAME VARCHAR (50),
EMAIL VARCHAR (100),
Phone varchar(20),
AccountCreationDate date
);

create table accounts(
AccountID int,
accountType varchar(20),
Balance decimal(10,2)
);

Create table Transactions(
TransactionID int,
TransactionDate date,
Amount Decimal(10,2),
Transactiontype varchar(20)
);
create table Branches(
BranchID int,
BranchName varchar(100),
BranchAddress varchar(200),
Branchphone varchar(15)
);

create table AccountBranches(
AssignmentDate date
);

create table Loans(
LoanID int,
LoanAmount decimal(10,2),
IntrestRate decimal(5,2),
StartDate date,
EndDate date
);

 


