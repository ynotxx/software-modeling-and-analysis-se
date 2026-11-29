CREATE DATABASE EduPlatformDB;
GO
USE EduPlatformDB;
GO

CREATE TABLE [USER] (
    ID INT IDENTITY(1,1),
    Username NVARCHAR(100),
    Email NVARCHAR(100),
    Password NVARCHAR(100) NOT NULL,
    Phone_Number NVARCHAR(20),
    Date_Of_Birth DATE,
    Created_At DATETIME DEFAULT GETDATE(),
    CONSTRAINT PK_User PRIMARY KEY (ID),
    CONSTRAINT NN01_User_Username CHECK (Username IS NOT NULL),
    CONSTRAINT NN02_User_Email CHECK (Email IS NOT NULL),
    CONSTRAINT UQ01_User_Email UNIQUE (Email),
    CONSTRAINT NN03_User_Password CHECK (Password IS NOT NULL)
);

CREATE TABLE INSTRUCTOR (
    ID INT IDENTITY(1,1),
    First_Name NVARCHAR(50) NOT NULL,
    Last_Name NVARCHAR(50) NOT NULL,
    Bio NVARCHAR(MAX),
    Hire_Date DATE DEFAULT GETDATE(),
    CONSTRAINT PK_Instructor PRIMARY KEY (ID),
    CONSTRAINT NN01_Instructor_FirstName CHECK (First_Name IS NOT NULL),
    CONSTRAINT NN02_Instructor_LastName CHECK (Last_Name IS NOT NULL)
);

CREATE TABLE CATEGORY (
    ID INT IDENTITY(1,1),
    Name NVARCHAR(100) NOT NULL,
    Description NVARCHAR(255),
    CONSTRAINT PK_Category PRIMARY KEY (ID),
    CONSTRAINT NN01_Category_Name CHECK (Name IS NOT NULL),
    CONSTRAINT UQ01_Category_Name UNIQUE (Name)
);

CREATE TABLE COURSE (
    ID INT IDENTITY(1,1),
    Instructor_ID INT NOT NULL,
    Title NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX),
    Price DECIMAL(10,2) NOT NULL,
    Level NVARCHAR(20) NOT NULL,
    Published_Date DATE DEFAULT GETDATE(),
    CONSTRAINT PK_Course PRIMARY KEY (ID),
    CONSTRAINT FK01_Course_Instructor FOREIGN KEY (Instructor_ID) REFERENCES INSTRUCTOR(ID),
    CONSTRAINT NN01_Course_Title CHECK (Title IS NOT NULL),
    CONSTRAINT NN02_Course_Price CHECK (Price > 0),
    CONSTRAINT CK01_Course_Level CHECK (Level IN ('Beginner', 'Intermediate', 'Advanced'))
);

CREATE TABLE LESSON (
    ID INT IDENTITY(1,1),
    Course_ID INT NOT NULL,
    Title NVARCHAR(150) NOT NULL,
    Duration_Minutes INT NOT NULL,
    Video_URL NVARCHAR(255),
    CONSTRAINT PK_Lesson PRIMARY KEY (ID),
    CONSTRAINT FK01_Lesson_Course FOREIGN KEY (Course_ID) REFERENCES COURSE(ID),
    CONSTRAINT NN01_Lesson_Title CHECK (Title IS NOT NULL),
    CONSTRAINT NN02_Lesson_Duration CHECK (Duration_Minutes > 0)
);

CREATE TABLE COURSE_CATEGORY (
    Course_ID INT NOT NULL,
    Category_ID INT NOT NULL,
    CONSTRAINT PK_CourseCategory PRIMARY KEY (Course_ID, Category_ID),
    CONSTRAINT FK01_CourseCategory_Course FOREIGN KEY (Course_ID) REFERENCES COURSE(ID) ON DELETE CASCADE,
    CONSTRAINT FK02_CourseCategory_Category FOREIGN KEY (Category_ID) REFERENCES CATEGORY(ID) ON DELETE CASCADE
);

CREATE TABLE ENROLLMENT (
    ID INT IDENTITY(1,1),
    User_ID INT NOT NULL,
    Course_ID INT NOT NULL,
    Status NVARCHAR(20),
    Amount DECIMAL(10,2) NOT NULL,
    Completion_Percentage INT DEFAULT 0,
    Enrolled_At DATETIME DEFAULT GETDATE(),
    CONSTRAINT PK_Enrollment PRIMARY KEY (ID),
    CONSTRAINT FK01_Enrollment_User FOREIGN KEY (User_ID) REFERENCES [USER](ID),
    CONSTRAINT FK02_Enrollment_Course FOREIGN KEY (Course_ID) REFERENCES COURSE(ID),
    CONSTRAINT NN01_Enrollment_Amount CHECK (Amount > 0),
    CONSTRAINT CK01_Enrollment_Progress CHECK (Completion_Percentage BETWEEN 0 AND 100)
);

CREATE TABLE REVIEW (
    ID INT IDENTITY(1,1),
    User_ID INT NOT NULL,
    Enrollment_ID INT NOT NULL,
    Rating INT CHECK (Rating BETWEEN 1 AND 5),
    Content NVARCHAR(MAX),
    CONSTRAINT PK_Review PRIMARY KEY (ID),
    CONSTRAINT FK01_Review_User FOREIGN KEY (User_ID) REFERENCES [USER](ID),
    CONSTRAINT FK02_Review_Enrollment FOREIGN KEY (Enrollment_ID) REFERENCES ENROLLMENT(ID)
);

CREATE TABLE PAYMENT (
    ID INT IDENTITY(1,1),
    Enrollment_ID INT NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    Status VARCHAR(20) NOT NULL,
    TimeStamp DATETIME NOT NULL,
    CONSTRAINT PK_Payment PRIMARY KEY (ID),
    CONSTRAINT FK01_Payment_Enrollment FOREIGN KEY (Enrollment_ID) REFERENCES ENROLLMENT(ID),
    CONSTRAINT NN01_Payment_Amount CHECK (Amount IS NOT NULL),
    CONSTRAINT NN02_Payment_Status CHECK (Status IS NOT NULL),
    CONSTRAINT NN03_Payment_TimeStamp CHECK (TimeStamp IS NOT NULL)
);
GO

