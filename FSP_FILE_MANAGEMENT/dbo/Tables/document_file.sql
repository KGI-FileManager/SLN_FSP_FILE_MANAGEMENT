CREATE TABLE [dbo].[document_file] (
    [row_sequence]    UNIQUEIDENTIFIER NOT NULL,
    [created_by]      NVARCHAR (50)    CONSTRAINT [df_document_file_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]      DATETIME         CONSTRAINT [df_document_file_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]      NVARCHAR (50)    CONSTRAINT [df_document_file_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]      DATETIME         CONSTRAINT [df_document_file_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]      DATETIME         NULL,
    [document_id]     UNIQUEIDENTIFIER NOT NULL,
    [upload_batch_id] UNIQUEIDENTIFIER NOT NULL,
    [version_number]  NUMERIC (20)     CONSTRAINT [df_document_file_version_number] DEFAULT ((1)) NOT NULL,
    [original_name]   NVARCHAR (255)   CONSTRAINT [df_document_file_original_name] DEFAULT (N'') NOT NULL,
    [storage_path]    NVARCHAR (1000)  CONSTRAINT [df_document_file_storage_path] DEFAULT (N'') NOT NULL,
    [extension]       NVARCHAR (20)    CONSTRAINT [df_document_file_extension] DEFAULT (N'') NOT NULL,
    [content_type]    NVARCHAR (100)   CONSTRAINT [df_document_file_content_type] DEFAULT (N'') NOT NULL,
    [size_bytes]      NUMERIC (20)     CONSTRAINT [df_document_file_size_bytes] DEFAULT ((0)) NOT NULL,
    [checksum_sha256] NVARCHAR (64)    CONSTRAINT [df_document_file_checksum_sha256] DEFAULT (N'') NOT NULL,
    CONSTRAINT [pk_document_file] PRIMARY KEY CLUSTERED ([row_sequence] DESC),
    CONSTRAINT [ck_document_file_size_bytes] CHECK ([size_bytes]>(0)),
    CONSTRAINT [ck_document_file_version_number] CHECK ([version_number]>=(1))
);


GO
CREATE NONCLUSTERED INDEX [idx_document_file_updated_at]
    ON [dbo].[document_file]([updated_at] DESC);

