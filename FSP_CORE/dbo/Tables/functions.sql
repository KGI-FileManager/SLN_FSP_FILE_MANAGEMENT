CREATE TABLE [dbo].[functions] (
    [id]            NUMERIC (20)   NOT NULL,
    [parent_id]     NUMERIC (20)   CONSTRAINT [df_functions_parent_id] DEFAULT ((0)) NOT NULL,
    [function_type] NVARCHAR (20)  CONSTRAINT [df_functions_function_type] DEFAULT (N'') NOT NULL,
    [caption]       NVARCHAR (100) CONSTRAINT [df_functions_caption] DEFAULT (N'') NOT NULL,
    [sort_order]    NUMERIC (20)   CONSTRAINT [df_functions_sort_order] DEFAULT ((0)) NOT NULL,
    [enabled]       BIT            CONSTRAINT [df_functions_enabled] DEFAULT ((1)) NOT NULL,
    CONSTRAINT [pk_functions] PRIMARY KEY CLUSTERED ([id] DESC)
);

