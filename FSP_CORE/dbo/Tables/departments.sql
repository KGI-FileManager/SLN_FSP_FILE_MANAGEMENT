CREATE TABLE [dbo].[departments] (
    [created_by]      NVARCHAR (50)  CONSTRAINT [df_departments_created_by] DEFAULT (N'SYSTEM') NOT NULL,
    [created_at]      DATETIME       CONSTRAINT [df_departments_created_at] DEFAULT (getdate()) NOT NULL,
    [updated_by]      NVARCHAR (50)  CONSTRAINT [df_departments_updated_by] DEFAULT (N'SYSTEM') NOT NULL,
    [updated_at]      DATETIME       CONSTRAINT [df_departments_updated_at] DEFAULT (getdate()) NOT NULL,
    [department_id]   NVARCHAR (50)  NOT NULL,
    [department_name] NVARCHAR (100) CONSTRAINT [df_departments_department_name] DEFAULT (N'') NOT NULL,
    [company_phone]   NVARCHAR (30)  CONSTRAINT [df_departments_company_phone] DEFAULT (N'') NOT NULL,
    [is_branch]       BIT            CONSTRAINT [df_departments_is_branch] DEFAULT ((0)) NOT NULL,
    [is_active]       BIT            CONSTRAINT [df_departments_is_active] DEFAULT ((1)) NOT NULL,
    CONSTRAINT [pk_departments] PRIMARY KEY CLUSTERED ([department_id] DESC)
);

