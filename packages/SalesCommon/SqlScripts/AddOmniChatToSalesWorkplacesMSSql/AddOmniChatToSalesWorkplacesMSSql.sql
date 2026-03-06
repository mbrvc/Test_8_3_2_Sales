IF NOT OBJECT_ID('[dbo].[tsp_AddChatInWorkplace]') IS NULL
BEGIN
	EXEC tsp_AddChatInWorkplace @WorkplaceName='Sales', @ChatPosition = 17;
END