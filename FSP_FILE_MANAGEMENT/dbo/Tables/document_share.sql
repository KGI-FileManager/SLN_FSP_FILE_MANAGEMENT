CREATE TABLE [dbo].[document_share] (
    [row_sequence] UNIQUEIDENTIFIER NOT NULL,
    [created_by]   NVARCHAR (50)    CONSTRAINT [df_document_share_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]   DATETIME         CONSTRAINT [df_document_share_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]   NVARCHAR (50)    CONSTRAINT [df_document_share_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]   DATETIME         CONSTRAINT [df_document_share_updated_at] DEFAULT (getdate()) NOT NULL,
    [deleted_at]   DATETIME         NULL,
    [document_id]  UNIQUEIDENTIFIER NOT NULL,
    [recipient_id] NVARCHAR (30)    CONSTRAINT [df_document_share_recipient_id] DEFAULT (N'') NOT NULL,
    [can_preview]  BIT              CONSTRAINT [df_document_share_can_preview] DEFAULT ((0)) NOT NULL,
    [can_download] BIT              CONSTRAINT [df_document_share_can_download] DEFAULT ((0)) NOT NULL,
    [expires_at]   DATETIME         NULL,
    [is_deleted]   BIT              CONSTRAINT [df_document_share_is_deleted] DEFAULT ((0)) NOT NULL,
    CONSTRAINT [pk_document_share] PRIMARY KEY CLUSTERED ([row_sequence] DESC)
);


GO
CREATE NONCLUSTERED INDEX [idx_document_share_updated_at]
    ON [dbo].[document_share]([updated_at] DESC);

