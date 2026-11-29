USE EduPlatformDB;
GO

CREATE TRIGGER trg_CreatePayment_AfterEnrollment
ON ENROLLMENT
AFTER INSERT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO PAYMENT (Enrollment_ID, Amount, Status, TimeStamp)
    SELECT ID, Amount, 'Pending', GETDATE()
    FROM INSERTED;
END;
GO

INSERT INTO ENROLLMENT
    (User_ID, Course_ID, Status, Amount, Completion_Percentage, Enrolled_At)
VALUES
    (4, 6, 'Pending', 70.00, 0, GETDATE());

SELECT TOP 1 * FROM ENROLLMENT
ORDER BY ID DESC;

SELECT TOP 1 * FROM PAYMENT
ORDER BY ID DESC;
GO