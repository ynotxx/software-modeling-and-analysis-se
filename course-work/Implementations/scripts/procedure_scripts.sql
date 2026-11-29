USE EduPlatformDB;
GO

CREATE PROCEDURE CreateEnrollment
    @User_ID INT,
    @Course_ID INT
AS
BEGIN
    SET NOCOUNT ON;

    DECLARE @CoursePrice DECIMAL(10,2);

    SELECT @CoursePrice = Price
    FROM COURSE
    WHERE ID = @Course_ID;

    INSERT INTO ENROLLMENT
        (User_ID, Course_ID, Status, Amount, Completion_Percentage, Enrolled_At)
    VALUES
        (@User_ID, @Course_ID, 'Pending', @CoursePrice, 0, GETDATE());
END;
GO

EXEC CreateEnrollment 3, 2;

SELECT * FROM ENROLLMENT;
GO