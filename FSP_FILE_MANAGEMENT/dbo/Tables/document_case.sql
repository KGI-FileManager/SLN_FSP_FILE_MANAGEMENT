CREATE TABLE [dbo].[document_case] (
    [row_sequence]    UNIQUEIDENTIFIER NOT NULL,
    [created_by]      NVARCHAR (50)    CONSTRAINT [df_document_case_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]      DATETIME         CONSTRAINT [df_document_case_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]      NVARCHAR (50)    CONSTRAINT [df_document_case_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]      DATETIME         CONSTRAINT [df_document_case_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]      DATETIME         NULL,
    [document_id]     UNIQUEIDENTIFIER NOT NULL,
    [source_system]   NVARCHAR (50)    CONSTRAINT [df_document_case_source_system] DEFAULT (N'') NOT NULL,
    [business_type]   NVARCHAR (50)    CONSTRAINT [df_document_case_business_type] DEFAULT (N'') NOT NULL,
    [business_number] NVARCHAR (100)   CONSTRAINT [df_document_case_business_number] DEFAULT (N'') NOT NULL,
    [is_deleted]      BIT              CONSTRAINT [df_document_case_is_deleted] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_document_case] PRIMARY KEY CLUSTERED ([row_sequence] DESC)
);


GO
CREATE NONCLUSTERED INDEX [idx_document_case_updated_at]
    ON [dbo].[document_case]([updated_at] DESC);

