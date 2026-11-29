USE EduPlatformDB;
GO

CREATE FUNCTION dbo.GetAverageCourseRating (@Course_ID INT)
RETURNS DECIMAL(4,2)
AS
BEGIN
    DECLARE @AvgRating DECIMAL(4,2);

    SELECT @AvgRating = AVG(CAST(R.Rating AS DECIMAL(4,2)))
    FROM REVIEW R
    INNER JOIN ENROLLMENT E ON R.Enrollment_ID = E.ID
    WHERE E.Course_ID = @Course_ID;

    RETURN ISNULL(@AvgRating, 0);
END;
GO

SELECT dbo.GetAverageCourseRating(3) AS AverageRating;