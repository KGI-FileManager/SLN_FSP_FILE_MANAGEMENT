CREATE TABLE [dbo].[group_functions] (
    [group_number] NUMERIC (20) NOT NULL,
    [function_id]  NUMERIC (20) NOT NULL,
    CONSTRAINT [pk_group_functions] PRIMARY KEY CLUSTERED ([group_number] DESC, [function_id] DESC)
);

