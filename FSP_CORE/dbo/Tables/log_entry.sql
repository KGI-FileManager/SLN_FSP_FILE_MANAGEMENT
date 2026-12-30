CREATE TABLE [dbo].[log_entry] (
    [log_entry_sequence]  NUMERIC (20)   NOT NULL,
    [created_by]          NVARCHAR (50)  CONSTRAINT [df_log_entry_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]          DATETIME       CONSTRAINT [df_log_entry_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]          NVARCHAR (50)  CONSTRAINT [df_log_entry_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]          DATETIME       CONSTRAINT [df_log_entry_updated_at] DEFAULT (getdate()) NOT NULL,
    [log_entry_time]      DATETIME       CONSTRAINT [df_log_entry_log_entry_time] DEFAULT (getdate()) NOT NULL,
    [log_entry_level]     NVARCHAR (20)  CONSTRAINT [df_log_entry_log_entry_level] DEFAULT (N'') NOT NULL,
    [log_entry_category]  NVARCHAR (200) CONSTRAINT [df_log_entry_log_entry_category] DEFAULT (N'') NOT NULL,
    [log_entry_event_id]  NVARCHAR (50)  CONSTRAINT [df_log_entry_log_entry_event_id] DEFAULT (N'') NOT NULL,
    [log_entry_message]   NVARCHAR (MAX) CONSTRAINT [df_log_entry_log_entry_message] DEFAULT (N'') NOT NULL,
    [log_entry_exception] NVARCHAR (MAX) CONSTRAINT [df_log_entry_log_entry_exception] DEFAULT (N'') NOT NULL,
    [log_entry_trace_id]  NVARCHAR (200) CONSTRAINT [df_log_entry_log_entry_trace_id] DEFAULT (N'') NOT NULL,
    CONSTRAINT [pk_log_entry] PRIMARY KEY CLUSTERED ([log_entry_sequence] DESC)
);

