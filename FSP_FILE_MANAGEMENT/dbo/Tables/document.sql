CREATE TABLE [dbo].[document] (
    [row_sequence]  UNIQUEIDENTIFIER NOT NULL,
    [created_by]    NVARCHAR (50)    CONSTRAINT [df_document_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]    DATETIME         CONSTRAINT [df_document_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]    NVARCHAR (50)    CONSTRAINT [df_document_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]    DATETIME         CONSTRAINT [df_document_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]    DATETIME         NULL,
    [name]          NVARCHAR (255)   CONSTRAINT [df_document_name] DEFAULT (N'') NOT NULL,
    [owner_id]      NVARCHAR (30)    CONSTRAINT [df_document_owner_id] DEFAULT (N'') NOT NULL,
    [department_id] NVARCHAR (50)    CONSTRAINT [df_document_department_id] DEFAULT (N'') NOT NULL,
    [is_deleted]    BIT              CONSTRAINT [df_document_is_deleted] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_document] PRIMARY KEY CLUSTERED ([row_sequence] DESC)
);


GO
CREATE NONCLUSTERED INDEX [idx_document_updated_at]
    ON [dbo].[document]([updated_at] DESC);

