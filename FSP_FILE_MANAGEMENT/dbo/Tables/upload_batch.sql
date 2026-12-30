CREATE TABLE [dbo].[upload_batch] (
    [row_sequence]    UNIQUEIDENTIFIER NOT NULL,
    [created_by]      NVARCHAR (50)    CONSTRAINT [df_upload_batch_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]      DATETIME         CONSTRAINT [df_upload_batch_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]      NVARCHAR (50)    CONSTRAINT [df_upload_batch_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]      DATETIME         CONSTRAINT [df_upload_batch_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]      DATETIME         NULL,
    [department_id]   NVARCHAR (50)    CONSTRAINT [df_upload_batch_department_id] DEFAULT (N'') NOT NULL,
    [source_system]   NVARCHAR (50)    CONSTRAINT [df_upload_batch_source_system] DEFAULT (N'') NOT NULL,
    [idempotency_key] NVARCHAR (100)   CONSTRAINT [df_upload_batch_idempotency_key] DEFAULT (N'') NOT NULL,
    [request_hash]    NVARCHAR (64)    CONSTRAINT [df_upload_batch_request_hash] DEFAULT (N'') NOT NULL,
    CONSTRAINT [pk_upload_batch] PRIMARY KEY CLUSTERED ([row_sequence] DESC)
);


GO
CREATE NONCLUSTERED INDEX [idx_upload_batch_updated_at]
    ON [dbo].[upload_batch]([updated_at] DESC);

