-- ============================================================================
-- DocHiveArchivalDB - Full SQL Server Schema & Data Export
-- Generated from .\SQLEXPRESS (DocHiveArchivalDB)
-- ============================================================================
IF DB_ID(N'DocHiveArchivalDB') IS NULL BEGIN CREATE DATABASE [DocHiveArchivalDB]; END
GO
USE [DocHiveArchivalDB];
GO

IF OBJECT_ID(N'[dbo].[__EFMigrationsHistory]', N'U') IS NULL
CREATE TABLE [dbo].[__EFMigrationsHistory] (
    [MigrationId] nvarchar(150) NOT NULL,
    [ProductVersion] nvarchar(32) NOT NULL,
    CONSTRAINT [PK___EFMigrationsHistory] PRIMARY KEY ([MigrationId])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetRoles]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetRoles] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Description] nvarchar(250) NOT NULL,
    [Name] nvarchar(256) NULL,
    [NormalizedName] nvarchar(256) NULL,
    [ConcurrencyStamp] nvarchar(MAX) NULL,
    CONSTRAINT [PK_AspNetRoles] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetUsers]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetUsers] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [FullName] nvarchar(120) NOT NULL,
    [Role] nvarchar(40) NOT NULL,
    [UserGroup] nvarchar(100) NOT NULL,
    [ManagedDepartmentCode] nvarchar(20) NULL,
    [IsActive] bit NOT NULL,
    [LockReason] nvarchar(300) NULL,
    [ReputationPoints] int NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    [LastLoginAt] datetime2(7) NULL,
    [UserName] nvarchar(256) NULL,
    [NormalizedUserName] nvarchar(256) NULL,
    [Email] nvarchar(256) NULL,
    [NormalizedEmail] nvarchar(256) NULL,
    [EmailConfirmed] bit NOT NULL,
    [PasswordHash] nvarchar(MAX) NULL,
    [SecurityStamp] nvarchar(MAX) NULL,
    [ConcurrencyStamp] nvarchar(MAX) NULL,
    [PhoneNumber] nvarchar(MAX) NULL,
    [PhoneNumberConfirmed] bit NOT NULL,
    [TwoFactorEnabled] bit NOT NULL,
    [LockoutEnd] datetimeoffset(7) NULL,
    [LockoutEnabled] bit NOT NULL,
    [AccessFailedCount] int NOT NULL,
    CONSTRAINT [PK_AspNetUsers] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetUserTokens]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetUserTokens] (
    [UserId] int NOT NULL,
    [LoginProvider] nvarchar(450) NOT NULL,
    [Name] nvarchar(450) NOT NULL,
    [Value] nvarchar(MAX) NULL,
    CONSTRAINT [PK_AspNetUserTokens] PRIMARY KEY ([UserId], [LoginProvider], [Name])
);
GO
IF OBJECT_ID(N'[dbo].[DepartmentShelves]', N'U') IS NULL
CREATE TABLE [dbo].[DepartmentShelves] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Code] nvarchar(20) NOT NULL,
    [ShelfLabel] nvarchar(50) NOT NULL,
    [Name] nvarchar(150) NOT NULL,
    [EnglishName] nvarchar(150) NOT NULL,
    [IconClass] nvarchar(60) NOT NULL,
    [DisplayOrder] int NOT NULL,
    CONSTRAINT [PK_DepartmentShelves] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[SecurityEvents]', N'U') IS NULL
CREATE TABLE [dbo].[SecurityEvents] (
    [Id] bigint IDENTITY(1,1) NOT NULL,
    [EventType] nvarchar(40) NOT NULL,
    [Severity] nvarchar(20) NOT NULL,
    [RequestPath] nvarchar(300) NOT NULL,
    [ClientIp] nvarchar(64) NOT NULL,
    [ActorEmail] nvarchar(150) NULL,
    [PayloadSnippet] nvarchar(400) NOT NULL,
    [Blocked] bit NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_SecurityEvents] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[StampAuditLogs]', N'U') IS NULL
CREATE TABLE [dbo].[StampAuditLogs] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [ActionTime] nvarchar(50) NOT NULL,
    [ActionDescription] nvarchar(500) NOT NULL,
    [ActorName] nvarchar(120) NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_StampAuditLogs] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[StudyBundles]', N'U') IS NULL
CREATE TABLE [dbo].[StudyBundles] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [Title] nvarchar(200) NOT NULL,
    [Description] nvarchar(500) NOT NULL,
    [DepartmentCode] nvarchar(20) NOT NULL,
    [CourseName] nvarchar(150) NOT NULL,
    [CreatedByEmail] nvarchar(150) NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_StudyBundles] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[Subjects]', N'U') IS NULL
CREATE TABLE [dbo].[Subjects] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DepartmentCode] nvarchar(20) NOT NULL,
    [Code] nvarchar(30) NOT NULL,
    [Name] nvarchar(150) NOT NULL,
    [Credits] int NOT NULL,
    [IsActive] bit NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_Subjects] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[UserNotifications]', N'U') IS NULL
CREATE TABLE [dbo].[UserNotifications] (
    [Id] bigint IDENTITY(1,1) NOT NULL,
    [UserId] int NOT NULL,
    [Type] nvarchar(40) NOT NULL,
    [Title] nvarchar(200) NOT NULL,
    [Message] nvarchar(600) NOT NULL,
    [TargetUrl] nvarchar(250) NULL,
    [IsRead] bit NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_UserNotifications] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AcademicDocuments]', N'U') IS NULL
CREATE TABLE [dbo].[AcademicDocuments] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DossierCode] nvarchar(20) NOT NULL,
    [Title] nvarchar(350) NOT NULL,
    [DepartmentCode] nvarchar(20) NOT NULL,
    [CourseName] nvarchar(150) NOT NULL,
    [AcademicYear] nvarchar(15) NOT NULL,
    [Format] nvarchar(15) NOT NULL,
    [OriginalFileName] nvarchar(260) NOT NULL,
    [StoredFileName] nvarchar(120) NOT NULL,
    [StoredRelativePath] nvarchar(400) NOT NULL,
    [Sha256Hash] nvarchar(64) NOT NULL,
    [FileSizeDisplay] nvarchar(30) NOT NULL,
    [FileSizeBytes] bigint NOT NULL,
    [PageCount] int NOT NULL,
    [CurrentVersion] int NOT NULL,
    [Views] int NOT NULL,
    [Downloads] int NOT NULL,
    [AverageRating] float NOT NULL,
    [RatingCount] int NOT NULL,
    [Status] tinyint NOT NULL,
    [IsStamped] bit NOT NULL,
    [RejectionReason] nvarchar(500) NULL,
    [SealText] nvarchar(150) NOT NULL,
    [StampedAt] datetime2(7) NULL,
    [StampedBy] nvarchar(120) NULL,
    [SubjectId] int NULL,
    [IsFeatured] bit NOT NULL,
    [UploadedByUserId] int NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    [Summary] nvarchar(MAX) NOT NULL,
    CONSTRAINT [PK_AcademicDocuments] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetRoleClaims]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetRoleClaims] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [RoleId] int NOT NULL,
    [ClaimType] nvarchar(MAX) NULL,
    [ClaimValue] nvarchar(MAX) NULL,
    CONSTRAINT [PK_AspNetRoleClaims] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetUserClaims]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetUserClaims] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [UserId] int NOT NULL,
    [ClaimType] nvarchar(MAX) NULL,
    [ClaimValue] nvarchar(MAX) NULL,
    CONSTRAINT [PK_AspNetUserClaims] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetUserLogins]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetUserLogins] (
    [LoginProvider] nvarchar(450) NOT NULL,
    [ProviderKey] nvarchar(450) NOT NULL,
    [ProviderDisplayName] nvarchar(MAX) NULL,
    [UserId] int NOT NULL,
    CONSTRAINT [PK_AspNetUserLogins] PRIMARY KEY ([LoginProvider], [ProviderKey])
);
GO
IF OBJECT_ID(N'[dbo].[AspNetUserRoles]', N'U') IS NULL
CREATE TABLE [dbo].[AspNetUserRoles] (
    [UserId] int NOT NULL,
    [RoleId] int NOT NULL,
    CONSTRAINT [PK_AspNetUserRoles] PRIMARY KEY ([UserId], [RoleId])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentComments]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentComments] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [UserId] int NOT NULL,
    [PageNumber] int NULL,
    [Content] nvarchar(1000) NOT NULL,
    [IsBestAnswer] bit NOT NULL,
    [IsHidden] bit NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_DocumentComments] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentPageIndexes]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentPageIndexes] (
    [Id] bigint IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [PageNumber] int NOT NULL,
    [PlainText] nvarchar(MAX) NOT NULL,
    [IndexedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_DocumentPageIndexes] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentPageSheets]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentPageSheets] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [PageNumber] int NOT NULL,
    [PageTitle] nvarchar(300) NOT NULL,
    [HtmlContent] nvarchar(MAX) NOT NULL,
    CONSTRAINT [PK_DocumentPageSheets] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentRatings]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentRatings] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [UserId] int NOT NULL,
    [Stars] int NOT NULL,
    [ReviewText] nvarchar(300) NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    [UpdatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_DocumentRatings] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentReports]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentReports] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [ReporterUserId] int NOT NULL,
    [HandledByUserId] int NULL,
    [ReasonCode] nvarchar(40) NOT NULL,
    [Description] nvarchar(500) NOT NULL,
    [Status] tinyint NOT NULL,
    [ResolutionNote] nvarchar(500) NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    [ResolvedAt] datetime2(7) NULL,
    CONSTRAINT [PK_DocumentReports] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DocumentVersions]', N'U') IS NULL
CREATE TABLE [dbo].[DocumentVersions] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [VersionNumber] int NOT NULL,
    [OriginalFileName] nvarchar(260) NOT NULL,
    [StoredFileName] nvarchar(120) NOT NULL,
    [StoredRelativePath] nvarchar(400) NOT NULL,
    [Sha256Hash] nvarchar(64) NOT NULL,
    [FileSizeBytes] bigint NOT NULL,
    [FileSizeDisplay] nvarchar(30) NOT NULL,
    [PageCount] int NOT NULL,
    [ChangeNote] nvarchar(400) NOT NULL,
    [UploadedByEmail] nvarchar(150) NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_DocumentVersions] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[DownloadHistories]', N'U') IS NULL
CREATE TABLE [dbo].[DownloadHistories] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [UserEmail] nvarchar(150) NULL,
    [IpAddress] nvarchar(60) NULL,
    [DownloadedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_DownloadHistories] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[StudyBundleItems]', N'U') IS NULL
CREATE TABLE [dbo].[StudyBundleItems] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [BundleId] int NOT NULL,
    [DocumentId] int NOT NULL,
    [DisplayOrder] int NOT NULL,
    CONSTRAINT [PK_StudyBundleItems] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[StudyFlashcards]', N'U') IS NULL
CREATE TABLE [dbo].[StudyFlashcards] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [DocumentId] int NOT NULL,
    [UserId] int NOT NULL,
    [FrontQuestion] nvarchar(400) NOT NULL,
    [BackAnswer] nvarchar(1000) NOT NULL,
    [PageNumber] int NULL,
    [IsPublic] bit NOT NULL,
    [BoxLevel] int NOT NULL,
    [NextReviewAt] datetime2(7) NOT NULL,
    [CreatedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_StudyFlashcards] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[UserSavedDossiers]', N'U') IS NULL
CREATE TABLE [dbo].[UserSavedDossiers] (
    [Id] int IDENTITY(1,1) NOT NULL,
    [UserEmail] nvarchar(150) NOT NULL,
    [DocumentId] int NOT NULL,
    [SavedAt] datetime2(7) NOT NULL,
    CONSTRAINT [PK_UserSavedDossiers] PRIMARY KEY ([Id])
);
GO
IF OBJECT_ID(N'[dbo].[FK_AcademicDocuments_Subjects_SubjectId]', N'F') IS NULL
ALTER TABLE [dbo].[AcademicDocuments] ADD CONSTRAINT [FK_AcademicDocuments_Subjects_SubjectId] FOREIGN KEY ([SubjectId]) REFERENCES [dbo].[Subjects] ([Id]) ON DELETE SET NULL;
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetRoleClaims_AspNetRoles_RoleId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetRoleClaims] ADD CONSTRAINT [FK_AspNetRoleClaims_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [dbo].[AspNetRoles] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_StudyFlashcards_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[StudyFlashcards] ADD CONSTRAINT [FK_StudyFlashcards_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]);
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetUserTokens_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetUserTokens] ADD CONSTRAINT [FK_AspNetUserTokens_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetUserLogins_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetUserLogins] ADD CONSTRAINT [FK_AspNetUserLogins_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetUserClaims_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetUserClaims] ADD CONSTRAINT [FK_AspNetUserClaims_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DownloadHistories_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DownloadHistories] ADD CONSTRAINT [FK_DownloadHistories_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentReports_AspNetUsers_ReporterUserId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentReports] ADD CONSTRAINT [FK_DocumentReports_AspNetUsers_ReporterUserId] FOREIGN KEY ([ReporterUserId]) REFERENCES [dbo].[AspNetUsers] ([Id]);
GO
IF OBJECT_ID(N'[dbo].[FK_StudyFlashcards_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[StudyFlashcards] ADD CONSTRAINT [FK_StudyFlashcards_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentVersions_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentVersions] ADD CONSTRAINT [FK_DocumentVersions_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_Subjects_DepartmentShelves_DepartmentCode]', N'F') IS NULL
ALTER TABLE [dbo].[Subjects] ADD CONSTRAINT [FK_Subjects_DepartmentShelves_DepartmentCode] FOREIGN KEY ([DepartmentCode]) REFERENCES [dbo].[DepartmentShelves] ([Code]);
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentRatings_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentRatings] ADD CONSTRAINT [FK_DocumentRatings_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]);
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetUserRoles_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetUserRoles] ADD CONSTRAINT [FK_AspNetUserRoles_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentRatings_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentRatings] ADD CONSTRAINT [FK_DocumentRatings_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_UserSavedDossiers_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[UserSavedDossiers] ADD CONSTRAINT [FK_UserSavedDossiers_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentComments_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentComments] ADD CONSTRAINT [FK_DocumentComments_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_StudyBundleItems_StudyBundles_BundleId]', N'F') IS NULL
ALTER TABLE [dbo].[StudyBundleItems] ADD CONSTRAINT [FK_StudyBundleItems_StudyBundles_BundleId] FOREIGN KEY ([BundleId]) REFERENCES [dbo].[StudyBundles] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_AcademicDocuments_DepartmentShelves_DepartmentCode]', N'F') IS NULL
ALTER TABLE [dbo].[AcademicDocuments] ADD CONSTRAINT [FK_AcademicDocuments_DepartmentShelves_DepartmentCode] FOREIGN KEY ([DepartmentCode]) REFERENCES [dbo].[DepartmentShelves] ([Code]);
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentReports_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentReports] ADD CONSTRAINT [FK_DocumentReports_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_AspNetUserRoles_AspNetRoles_RoleId]', N'F') IS NULL
ALTER TABLE [dbo].[AspNetUserRoles] ADD CONSTRAINT [FK_AspNetUserRoles_AspNetRoles_RoleId] FOREIGN KEY ([RoleId]) REFERENCES [dbo].[AspNetRoles] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_UserNotifications_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[UserNotifications] ADD CONSTRAINT [FK_UserNotifications_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentPageSheets_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentPageSheets] ADD CONSTRAINT [FK_DocumentPageSheets_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentComments_AspNetUsers_UserId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentComments] ADD CONSTRAINT [FK_DocumentComments_AspNetUsers_UserId] FOREIGN KEY ([UserId]) REFERENCES [dbo].[AspNetUsers] ([Id]);
GO
IF OBJECT_ID(N'[dbo].[FK_StudyBundleItems_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[StudyBundleItems] ADD CONSTRAINT [FK_StudyBundleItems_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
IF OBJECT_ID(N'[dbo].[FK_AcademicDocuments_AspNetUsers_UploadedByUserId]', N'F') IS NULL
ALTER TABLE [dbo].[AcademicDocuments] ADD CONSTRAINT [FK_AcademicDocuments_AspNetUsers_UploadedByUserId] FOREIGN KEY ([UploadedByUserId]) REFERENCES [dbo].[AspNetUsers] ([Id]) ON DELETE SET NULL;
GO
IF OBJECT_ID(N'[dbo].[FK_DocumentPageIndexes_AcademicDocuments_DocumentId]', N'F') IS NULL
ALTER TABLE [dbo].[DocumentPageIndexes] ADD CONSTRAINT [FK_DocumentPageIndexes_AcademicDocuments_DocumentId] FOREIGN KEY ([DocumentId]) REFERENCES [dbo].[AcademicDocuments] ([Id]) ON DELETE CASCADE;
GO
-- Data: [dbo].[__EFMigrationsHistory] (1 rows)
INSERT INTO [dbo].[__EFMigrationsHistory] ([MigrationId], [ProductVersion]) VALUES (N'20261222113337_InitialArchivalIdentitySchema', N'10.0.0');
GO
-- Data: [dbo].[AspNetRoles] (4 rows)
SET IDENTITY_INSERT [dbo].[AspNetRoles] ON;
INSERT INTO [dbo].[AspNetRoles] ([Id], [Description], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (1, N'Chủ sở hữu tối cao — toàn quyền quản trị và phân quyền', N'SuperAdmin', N'SUPERADMIN', N'13287766-a064-4b10-b9ef-dcb619bee4a9');
INSERT INTO [dbo].[AspNetRoles] ([Id], [Description], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (2, N'Quản trị viên vận hành — quản lý danh mục, người dùng, báo cáo', N'SubAdmin', N'SUBADMIN', N'4d924a2a-2ca4-4891-801f-f7b77eb1fdf2');
INSERT INTO [dbo].[AspNetRoles] ([Id], [Description], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (3, N'Kiểm duyệt viên học thuật — thẩm định & đóng dấu tài liệu theo Khoa', N'Moderator', N'MODERATOR', N'842e012e-b93a-46d2-acc3-a55a73120b1f');
INSERT INTO [dbo].[AspNetRoles] ([Id], [Description], [Name], [NormalizedName], [ConcurrencyStamp]) VALUES (4, N'Sinh viên / Thành viên đóng góp và khai thác học liệu', N'Student', N'STUDENT', N'4e8d884c-4eca-40fd-b481-faa20446de38');
SET IDENTITY_INSERT [dbo].[AspNetRoles] OFF;
GO
-- Data: [dbo].[AspNetUsers] (13 rows)
SET IDENTITY_INSERT [dbo].[AspNetUsers] ON;
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (5, N'Vũ Khắc Huy', N'SuperAdmin', N'Ban quản trị DocHive', NULL, 1, NULL, 0, CAST(N'2026-12-27T09:45:59.055' AS DATETIME2), CAST(N'2026-12-28T07:17:25.609' AS DATETIME2), N'vukhachuy.ad@gmail.com', N'VUKHACHUY.AD@GMAIL.COM', N'vukhachuy.ad@gmail.com', N'VUKHACHUY.AD@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEN9jDBeLsfgdkQKLVtq4z5QOJeBdsuvq9OG/ZzUP1wvFlZF90kA6+SDCd6MF4ij+0w==', N'LB6NHC3T47NQFDGBGH5OBENG4BCUHPPI', N'dd1aad62-a980-4468-a670-e2308d672f79', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (7, N'Bùi Quang Đông', N'Moderator', N'Kiểm duyệt viên Khoa CNTT', N'CNTT', 1, NULL, 0, CAST(N'2026-12-27T09:45:59.666' AS DATETIME2), NULL, N'buiquangdong.cntt@gmail.com', N'BUIQUANGDONG.CNTT@GMAIL.COM', N'buiquangdong.cntt@gmail.com', N'BUIQUANGDONG.CNTT@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEOr7/MaThK9RWqJ36iRCNGJAqrBhGZ2tI076dS7oJ0syWKTdJCkRkNTCEE2yeo8R8g==', N'IBBBHWQTCFHLGIC3V3WJTSXZZ5YXPRHF', N'b1cc0d2c-143e-4ff2-bc99-c61c54a11a3d', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (8, N'Trần Đức Anh', N'Student', N'Thành viên DocHive', NULL, 1, NULL, 0, CAST(N'2026-12-27T09:45:59.748' AS DATETIME2), NULL, N'ducanh.cntt23@gmail.com', N'DUCANH.CNTT23@GMAIL.COM', N'ducanh.cntt23@gmail.com', N'DUCANH.CNTT23@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEOZryW6Z0nGPhnLaGMjg7CapOzlVqQ1Ws3b3fOdNL10Wgte4/+7aKongqxjIUL9Tuw==', N'PW3FTDLKGLG3RLIKRJCBQ7AREF6M2TGT', N'55a0ceca-a03f-4174-9d28-dae212bf626c', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (9, N'Vũ Nông Việt Thi', N'SubAdmin', N'Ban Quản trị Hệ thống', NULL, 1, NULL, 0, CAST(N'2026-12-27T10:02:53.374' AS DATETIME2), NULL, N'vunongvietthi.ql@gmail.com', N'VUNONGVIETTHI.QL@GMAIL.COM', N'vunongvietthi.ql@gmail.com', N'VUNONGVIETTHI.QL@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEBmmAEw97BY2RrfkkoFRnv5pR4CXFXU7a6YE2uTbd9wMZoVXgRH1rgeLuGXfofM59g==', N'JQTTCUSAAJZLQWZOYOAFJU7AKZCQPIEG', N'4e6c59ca-db80-4d46-8214-663334feb822', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (10, N'Nguyễn Hoàng Nam', N'Moderator', N'Kiểm duyệt viên Khoa Ô tô', N'CNOTO', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.261' AS DATETIME2), NULL, N'hoangnam.cnoto@gmail.com', N'HOANGNAM.CNOTO@GMAIL.COM', N'hoangnam.cnoto@gmail.com', N'HOANGNAM.CNOTO@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEIu/znbltHd2GrM4XXOXRRJUdgNVEXvlDaKKd00it7idSZ526m78in9zt43AW5GyGA==', N'C4UR2UOVKQRIG2NSVHF7U45RHKHEN4XO', N'5a78624e-80ab-4fbc-9df5-7d75e36d574c', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (11, N'Lê Minh Hằng', N'Moderator', N'Kiểm duyệt viên Khoa Kinh tế', N'KTQT', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.571' AS DATETIME2), NULL, N'minhhang.ktqt@gmail.com', N'MINHHANG.KTQT@GMAIL.COM', N'minhhang.ktqt@gmail.com', N'MINHHANG.KTQT@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEDvU+lpf8ENfFd5r9OWiCRGe23/a70vuM47WyfDXplBQJAm1i1y05fnd9ltfqhsnTQ==', N'S3SZDH5FUEG7LV5FMOSRVSMW5BNW4SJF', N'53acbf7c-7b57-430a-8026-fba44ee4d960', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (12, N'Đỗ Thảo Linh', N'Moderator', N'Kiểm duyệt viên Khoa Báo chí', N'TTBC', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.647' AS DATETIME2), NULL, N'thaolinh.ttbc@gmail.com', N'THAOLINH.TTBC@GMAIL.COM', N'thaolinh.ttbc@gmail.com', N'THAOLINH.TTBC@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEIALINfQZO+V8GOFh1sBw3azvt5y6SVPezGD9SXIEI7n3gB0wzqdolGBVpzk40r7Kg==', N'XRXGNBU3BAN752QZFLA65F7SEIM6JBI5', N'499b61f0-2a6b-4ac6-8393-8447377f408a', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (13, N'Phạm Thu Trang', N'Moderator', N'Kiểm duyệt viên Khoa Ngoại ngữ', N'NN', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.711' AS DATETIME2), NULL, N'thutrang.nn26@gmail.com', N'THUTRANG.NN26@GMAIL.COM', N'thutrang.nn26@gmail.com', N'THUTRANG.NN26@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEFSaJjyUTjvw/dEGuTOnWnROyPtPE/ykfDR2ml40uzbNto0XZlilkTXHVYhRxUsQ1A==', N'7LTWM37BNNI45G3MDYQOS6ZGNGYK6KAY', N'e14019fb-ef0a-492d-8544-b76406fe13d9', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (14, N'Hoàng Quốc Bảo', N'Moderator', N'Kiểm duyệt viên Khoa Điện - ĐT', N'DDT', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.770' AS DATETIME2), NULL, N'quocbao.ddt26@gmail.com', N'QUOCBAO.DDT26@GMAIL.COM', N'quocbao.ddt26@gmail.com', N'QUOCBAO.DDT26@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEAMu9M1QBHZgbTO4+L0iy5nsAWlFz0PTfrH8TdfTUxQifs9/V8LNkMWh1PsjPDGK8w==', N'GAAIGXOCQNROWOBGZNMCSMHUCPSHJEJ6', N'f2b46764-e860-4621-96dd-af423fd4dc97', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (15, N'Vũ Mai Phương', N'Moderator', N'Kiểm duyệt viên Khoa Xã hội học', N'CTXH', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.830' AS DATETIME2), NULL, N'maiphuong.ctxh@gmail.com', N'MAIPHUONG.CTXH@GMAIL.COM', N'maiphuong.ctxh@gmail.com', N'MAIPHUONG.CTXH@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAELc2VnU/WsolIBY1W1GVH3iXO3tdCoTBM9hKQ7yhosDtUq6IsYsca6mYdhH7aHwuvg==', N'JPM3Q7PI6TWFGE5YMKNFIHYJ7D5OY5M2', N'7b45c159-8748-4c1b-ba63-f8535c045d6f', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (16, N'Trịnh Gia Huy', N'Moderator', N'Kiểm duyệt viên Khoa Du lịch', N'DLKS', 1, NULL, 0, CAST(N'2026-12-28T07:08:55.909' AS DATETIME2), NULL, N'giahuy.dlks26@gmail.com', N'GIAHUY.DLKS26@GMAIL.COM', N'giahuy.dlks26@gmail.com', N'GIAHUY.DLKS26@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEMQWq/xvkB+NrvdvEZlMGfD6vlt7DdXCfegIfCwrkVbiMXtKQf7J7zZRTwN62X7Bjg==', N'DOZAZGNBF3BJ4CYSUFHVX633JBESZ7ZE', N'39f14563-c654-40af-a7a6-a9aca674b8c6', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (17, N'Nguyễn Khánh Linh', N'Student', N'Thành viên DocHive', NULL, 1, NULL, 0, CAST(N'2026-12-28T07:08:56.054' AS DATETIME2), NULL, N'khanhlinh.sv23@gmail.com', N'KHANHLINH.SV23@GMAIL.COM', N'khanhlinh.sv23@gmail.com', N'KHANHLINH.SV23@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEGJgQr/tMqnyxe0HFoRQO2tsNgvGB0KlMnxhHXeopg1HGMTUU+ukLlg+MCuMTtDScQ==', N'42JC75IEL55NYNEFPLWSAV4XGRAYRLRV', N'751734f7-883d-4d4d-a313-6069128b0949', NULL, 0, 0, NULL, 1, 0);
INSERT INTO [dbo].[AspNetUsers] ([Id], [FullName], [Role], [UserGroup], [ManagedDepartmentCode], [IsActive], [LockReason], [ReputationPoints], [CreatedAt], [LastLoginAt], [UserName], [NormalizedUserName], [Email], [NormalizedEmail], [EmailConfirmed], [PasswordHash], [SecurityStamp], [ConcurrencyStamp], [PhoneNumber], [PhoneNumberConfirmed], [TwoFactorEnabled], [LockoutEnd], [LockoutEnabled], [AccessFailedCount]) VALUES (18, N'Lê Minh Quân', N'Student', N'Thành viên DocHive', NULL, 1, NULL, 0, CAST(N'2026-12-28T07:08:56.133' AS DATETIME2), NULL, N'minhquan.sv24@gmail.com', N'MINHQUAN.SV24@GMAIL.COM', N'minhquan.sv24@gmail.com', N'MINHQUAN.SV24@GMAIL.COM', 1, N'AQAAAAIAAYagAAAAEL1E+MhfKjqueALLqM8H5faE0n2Fg9uL9vGbRdK04iOK4XXuj7gpC8Gt0V0h+rn71A==', N'TKH5L3UJDYNTGF7PNKKHKRMUM6CUFHZ3', N'dd72fe15-8b9b-45cb-902b-131b6a12934f', NULL, 0, 0, NULL, 1, 0);
SET IDENTITY_INSERT [dbo].[AspNetUsers] OFF;
GO
-- Data: [dbo].[DepartmentShelves] (8 rows)
SET IDENTITY_INSERT [dbo].[DepartmentShelves] ON;
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (1, N'CNOTO', N'KỆ CNOTO', N'Cơ khí Động lực & Công nghệ Ô tô', N'AUTOMOTIVE & MECHANICAL ENGINEERING', N'fa-car-side', 1);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (2, N'CNTT', N'KỆ CNTT', N'Công nghệ Thông tin & Phần mềm', N'INFORMATION TECHNOLOGY', N'fa-laptop-code', 2);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (3, N'KTQT', N'KỆ KTQT', N'Kinh tế, Kế toán & Marketing', N'ECONOMICS, ACCOUNTING & MARKETING', N'fa-chart-line', 3);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (4, N'TTBC', N'KỆ TTBC', N'Báo chí & Truyền thông Đa phương tiện', N'MEDIA & COMMUNICATION', N'fa-bullhorn', 4);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (5, N'NN', N'KỆ NN', N'Ngoại ngữ & Sư phạm Tiếng Anh', N'ENGLISH LANGUAGE & PEDAGOGY', N'fa-language', 5);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (6, N'CTXH', N'KỆ CTXH', N'Xã hội học & Công tác Xã hội', N'SOCIOLOGY & SOCIAL WORK', N'fa-people-group', 6);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (7, N'DDT', N'KỆ Đ-ĐT', N'Kỹ thuật Điện - Điện tử & Vật lý', N'ELECTRICAL ENGINEERING & PHYSICS', N'fa-microchip', 7);
INSERT INTO [dbo].[DepartmentShelves] ([Id], [Code], [ShelfLabel], [Name], [EnglishName], [IconClass], [DisplayOrder]) VALUES (8, N'DLKS', N'KỆ DLKS', N'Du lịch & Quản trị Dịch vụ Lữ hành', N'TOURISM & HOSPITALITY MANAGEMENT', N'fa-suitcase-rolling', 8);
SET IDENTITY_INSERT [dbo].[DepartmentShelves] OFF;
GO
-- Data: [dbo].[StampAuditLogs] (5 rows)
SET IDENTITY_INSERT [dbo].[StampAuditLogs] ON;
INSERT INTO [dbo].[StampAuditLogs] ([Id], [ActionTime], [ActionDescription], [ActorName], [CreatedAt]) VALUES (1, N'23/12/2026 20:53', N'Đăng nhập xác thực Identity thành công (SuperAdmin).', N'Chủ Sở Hữu Tối Cao (Super Admin)', CAST(N'2026-12-23T20:53:30.964' AS DATETIME2));
INSERT INTO [dbo].[StampAuditLogs] ([Id], [ActionTime], [ActionDescription], [ActorName], [CreatedAt]) VALUES (2, N'27/12/2026 16:47', N'Đăng nhập hệ thống thành công (SuperAdmin).', N'Vũ Khắc Huy', CAST(N'2026-12-27T16:47:10.033' AS DATETIME2));
INSERT INTO [dbo].[StampAuditLogs] ([Id], [ActionTime], [ActionDescription], [ActorName], [CreatedAt]) VALUES (3, N'28/12/2026 14:10', N'Đăng nhập hệ thống thành công (SuperAdmin).', N'Vũ Khắc Huy', CAST(N'2026-12-28T14:10:44.361' AS DATETIME2));
INSERT INTO [dbo].[StampAuditLogs] ([Id], [ActionTime], [ActionDescription], [ActorName], [CreatedAt]) VALUES (4, N'28/12/2026 14:12', N'Đã đăng xuất khỏi phiên làm việc.', N'vukhachuy.ad@gmail.com', CAST(N'2026-12-28T14:12:43.406' AS DATETIME2));
INSERT INTO [dbo].[StampAuditLogs] ([Id], [ActionTime], [ActionDescription], [ActorName], [CreatedAt]) VALUES (5, N'28/12/2026 14:17', N'Đăng nhập hệ thống thành công (SuperAdmin).', N'Vũ Khắc Huy', CAST(N'2026-12-28T14:17:25.699' AS DATETIME2));
SET IDENTITY_INSERT [dbo].[StampAuditLogs] OFF;
GO
-- Data: [dbo].[Subjects] (29 rows)
SET IDENTITY_INSERT [dbo].[Subjects] ON;
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (1, N'CNOTO', N'OTO101', N'Cấu tạo ô tô', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (2, N'CNOTO', N'OTO201', N'Kỹ thuật sửa chữa ô tô', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (3, N'CNOTO', N'OTO202', N'Hệ thống truyền lực ô tô', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (4, N'CNOTO', N'OTO301', N'Điện tử ô tô & Hộp số tự động', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (5, N'CNOTO', N'OTO302', N'Kỹ thuật chẩn đoán ô tô', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (6, N'CNOTO', N'OTO102', N'Vẽ kỹ thuật cơ khí - ô tô', 2, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (7, N'CNOTO', N'OTO203', N'Nhiệt động lực học kỹ thuật', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (8, N'CNTT', N'IT201', N'Cấu trúc dữ liệu & Giải thuật', 4, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (9, N'CNTT', N'IT202', N'Hệ quản trị CSDL SQL Server', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (10, N'CNTT', N'IT301', N'Quản trị cơ sở dữ liệu', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (11, N'CNTT', N'IT302', N'Lập trình .NET / C#', 4, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (12, N'CNTT', N'IT203', N'Thiết kế & Lập trình Web', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (13, N'KTQT', N'EC101', N'Kinh tế học vĩ mô', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (14, N'KTQT', N'AC101', N'Nguyên lý kế toán', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (15, N'KTQT', N'AC201', N'Kế toán tài chính doanh nghiệp', 4, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (16, N'KTQT', N'MK201', N'Quản trị Marketing', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (17, N'TTBC', N'MC201', N'Truyền thông đa phương tiện', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (18, N'TTBC', N'MC301', N'Quản trị dự án truyền thông', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (19, N'TTBC', N'MC202', N'Pháp luật & Đạo đức truyền thông', 2, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (20, N'TTBC', N'MC203', N'Phương pháp nghiên cứu truyền thông', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (21, N'TTBC', N'MC204', N'Tâm lý học truyền thông', 2, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (22, N'NN', N'EN201', N'Phương pháp giảng dạy Tiếng Anh', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (23, N'NN', N'EN202', N'Viết học thuật (IELTS Writing)', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (24, N'NN', N'EN301', N'Tiếng Anh thương mại', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (25, N'NN', N'EN203', N'Từ vựng học & Ngữ nghĩa học', 2, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (26, N'CTXH', N'SW101', N'Nhập môn Công tác xã hội', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (27, N'CTXH', N'SW102', N'Xã hội học đại cương', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (28, N'DDT', N'EE201', N'Mạch điện xoay chiều & Vật lý', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
INSERT INTO [dbo].[Subjects] ([Id], [DepartmentCode], [Code], [Name], [Credits], [IsActive], [CreatedAt]) VALUES (29, N'DLKS', N'TH201', N'Quản trị dịch vụ du lịch & Lữ hành', 3, 1, CAST(N'2026-12-23T13:38:41.642' AS DATETIME2));
SET IDENTITY_INSERT [dbo].[Subjects] OFF;
GO
-- Data: [dbo].[AcademicDocuments] (31 rows)
SET IDENTITY_INSERT [dbo].[AcademicDocuments] ON;
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (102, N'#102', N'Đề cương Bài giảng Cấu tạo Ô tô', N'CNOTO', N'Cấu tạo ô tô', N'2026', N'PDF', N'CNOTO_BaiGiang_CauTaoOto.pdf', N'Cấu tạo ô tô.pdf', N'App_Data/Documents/Cấu tạo ô tô.pdf', N'e496519ae3f4c7a944846419b5c74eed73245ddf9e92efe13419da1688a1433d', N'1,14 MB', 1190209, 20, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:41.887' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:41.887' AS DATETIME2), N'Tài liệu giảng dạy Trường ĐH Sư phạm Kỹ thuật Hưng Yên: cấu tạo và nguyên lý làm việc của động cơ, truyền lực, ly hợp, hộp số, phanh, treo và lái.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (103, N'#103', N'Giáo trình Kỹ thuật Bảo dưỡng và Sửa chữa Ô tô', N'CNOTO', N'Kỹ thuật sửa chữa ô tô', N'2026', N'PDF', N'CNOTO_GiaoTrinh_KyThuatSuaChuaOto.pdf', N'Giáo trình kỹ thuật sửa chữa ô tô.pdf', N'App_Data/Documents/Giáo trình kỹ thuật sửa chữa ô tô.pdf', N'0e1ac1df598b88b2fa600ee24106a05c64fa8aada4e2af7b1fc0c2e610f6c116', N'11,45 MB', 12010801, 401, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:42.417' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:42.417' AS DATETIME2), N'Biên soạn bởi TS. Hoàng Đình Long (NXB Giáo dục): quy trình tháo lắp, kiểm tra, bảo dưỡng định kỳ và sửa chữa động cơ, gầm và điện ô tô.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (104, N'#104', N'Giáo trình Nhập môn Công tác Xã hội', N'CTXH', N'Nhập môn Công tác xã hội', N'2026', N'PDF', N'CTXH_GiaoTrinh_NhapMonCongTacXaHoi.pdf', N'Giáo trình nhập môn Công tác xã hội.pdf', N'App_Data/Documents/Giáo trình nhập môn Công tác xã hội.pdf', N'1ab108c1b9823783d487f3edcfe7991ef3a1553be5ce167bee6cd880187799b9', N'923 KB', 944752, 65, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:42.453' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:42.453' AS DATETIME2), N'Tổng quan lịch sử hình thành, nguyên tắc đạo đức nghề nghiệp và phương pháp công tác xã hội với cá nhân, nhóm và cộng đồng.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (105, N'#105', N'Giáo trình Tâm lý học Tuyên truyền và Truyền thông', N'TTBC', N'Tâm lý học truyền thông', N'2026', N'PDF', N'TTBC_GiaoTrinh_TamLyHocTuyenTruyen.pdf', N'Giáo trình Tâm lý học tuyên truyền.pdf', N'App_Data/Documents/Giáo trình Tâm lý học tuyên truyền.pdf', N'23d1d4577e8a4462c6fdf14a8378c63e86cd5bf9aabf06959cc8a01a1c4a0e1d', N'3,84 MB', 4028159, 175, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:44.077' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:44.076' AS DATETIME2), N'Biên soạn bởi TS. Hà Thị Bình Hòa (Học viện Báo chí và Tuyên truyền): cơ chế tiếp nhận thông điệp, hình thành dư luận xã hội và kỹ năng thuyết phục công chúng.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (106, N'#106', N'Giáo trình Xã hội học Đại cương — ĐH KHXH&NV', N'CTXH', N'Xã hội học đại cương', N'2026', N'PDF', N'CTXH_GiaoTrinh_XaHoiHocDaiCuong.pdf', N'Giáo trình Xã hội học đại cương - Khoa Xã hội học.pdf', N'App_Data/Documents/Giáo trình Xã hội học đại cương - Khoa Xã hội học.pdf', N'a358fe2a63c58521af75f9261e8c78939bd8c68e91e94e5e61bb1fcccac8645b', N'8,12 MB', 8509527, 369, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.008' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.008' AS DATETIME2), N'Biên soạn bởi Khoa Xã hội học (Trường ĐH Khoa học Xã hội và Nhân văn — ĐHQG Hà Nội): cơ cấu xã hội, thiết chế, phân tầng, xã hội hóa và phương pháp điều tra xã hội học.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (107, N'#107', N'Giáo trình Cấu trúc Dữ liệu và Giải thuật', N'CNTT', N'Cấu trúc dữ liệu & Giải thuật', N'2026', N'PDF', N'CNTT_GiaoTrinh_CauTrucDuLieuVaGiaiThuat.pdf', N'Giáo-trình-cấu-trúc-dữ-liệu-và-giải-thuật.pdf', N'App_Data/Documents/Giáo-trình-cấu-trúc-dữ-liệu-và-giải-thuật.pdf', N'7bc93f491db192132ede5dfb905fc3d24303729cc8eab17d3ccca7b45d97537f', N'1,67 MB', 1756250, 229, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.058' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.058' AS DATETIME2), N'Trình bày đệ quy, danh sách liên kết, ngăn xếp, hàng đợi, cây nhị phân tìm kiếm, đồ thị và các thuật toán tìm kiếm, sắp xếp.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (108, N'#108', N'Giáo trình Kế toán Tài chính Doanh nghiệp', N'KTQT', N'Kế toán tài chính doanh nghiệp', N'2026', N'PDF', N'KTQT_GiaoTrinh_KeToanTaiChinhDoanhNghiep.pdf', N'giao-trinh-ke-toan-tai-chinh-doanh-nghiep.pdf', N'App_Data/Documents/giao-trinh-ke-toan-tai-chinh-doanh-nghiep.pdf', N'b2f09deb69b3280d001df8f2eaff0a45bebd0bc5c4f53409267860fd24cb3fde', N'4,85 MB', 5080488, 304, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.659' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.659' AS DATETIME2), N'Biên soạn bởi TS. Trần Phước (Trường ĐH Công nghiệp TP.HCM): hạch toán vốn bằng tiền, vật tư, tài sản cố định, chi phí sản xuất và lập báo cáo tài chính.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (109, N'#109', N'Giáo trình Nguyên lý Kế toán — ThS. Lê Diệu Thúy', N'KTQT', N'Nguyên lý kế toán', N'2026', N'PDF', N'KTQT_GiaoTrinh_NguyenLyKeToan.pdf', N'giao-trinh-nguyen-ly-ke-toan.pdf', N'App_Data/Documents/giao-trinh-nguyen-ly-ke-toan.pdf', N'8cdf96910b62cab0bc40dab4596e5ad27e6363fcb8c7b4b13cff601cdf9232ff', N'890 KB', 910931, 91, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.694' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.694' AS DATETIME2), N'Tài liệu Trường ĐH Công nghiệp Vinh: các nguyên tắc kế toán cơ bản, hệ thống tài khoản theo Thông tư 200, ghi sổ kép, chứng từ và lập báo cáo kế toán.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (110, N'#110', N'Giáo trình Hệ quản trị Cơ sở dữ liệu Microsoft SQL Server', N'CNTT', N'Hệ quản trị CSDL SQL Server', N'2026', N'PDF', N'CNTT_GiaoTrinh_HeQuanTriCSDL_SQLServer.pdf', N'Giao-trinh-SQL-Server.pdf', N'App_Data/Documents/Giao-trinh-SQL-Server.pdf', N'0c9c1e88a7745bf814dc3f26a295cc401e626e5e29d7df31de6187fb32eb933b', N'4,12 MB', 4325362, 87, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.806' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.805' AS DATETIME2), N'Biên soạn bởi Phan Thị Thùy Nhung: thiết kế bảng, quan hệ cơ sở dữ liệu, truy vấn T-SQL, View, Stored Procedure và Trigger.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (111, N'#111', N'Giáo trình Hệ thống Truyền lực và Truyền động Ô tô', N'CNOTO', N'Hệ thống truyền lực ô tô', N'2026', N'PDF', N'CNOTO_GiaoTrinh_HeThongTruyenLucOto.pdf', N'Hệ thống truyền lực và truyền động.pdf', N'App_Data/Documents/Hệ thống truyền lực và truyền động.pdf', N'52b9a579ebdff351eeaf430cc0e57fa06559b118a0c7796d6d61312b9e86cbc0', N'1,62 MB', 1699760, 70, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.857' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.857' AS DATETIME2), N'Phân tích kết cấu và tính toán động lực học của ly hợp, hộp số, trục các đăng, bộ vi sai và bán trục trên ô tô.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (113, N'#113', N'Giáo trình Luyện thi IELTS Writing Task 1 & Task 2', N'NN', N'Viết học thuật (IELTS Writing)', N'2026', N'PDF', N'NN_GiaoTrinh_IELTS_Writing_Task1_Task2.pdf', N'IELTS writing book thay Mike - collected by ielts-nguyenhuyen.pdf', N'App_Data/Documents/IELTS writing book thay Mike - collected by ielts-nguyenhuyen.pdf', N'f149e9cb7399ab7441e3ad0e5e3321315c9d7a87992bfc951a761e06437ec1c8', N'2,70 MB', 2826922, 195, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:46.929' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:46.929' AS DATETIME2), N'Biên soạn bởi Mike Wattie: cách phân tích biểu đồ Task 1, triển khai dàn ý bài luận Task 2 và mở rộng vốn từ vựng học thuật.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (115, N'#115', N'Giáo trình Kỹ thuật Chẩn đoán Ô tô', N'CNOTO', N'Kỹ thuật chẩn đoán ô tô', N'2026', N'PDF', N'CNOTO_GiaoTrinh_KyThuatChanDoanOto.pdf', N'Kỹ thuật chẩn đoán ô tô.pdf', N'App_Data/Documents/Kỹ thuật chẩn đoán ô tô.pdf', N'915a2dd1f21755c6d2c3be4e406fd61999a379808a8315ab0ee5d0a824837156', N'5,83 MB', 6117289, 291, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:47.150' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:47.150' AS DATETIME2), N'Biên soạn bởi PGS.TS. Nguyễn Khắc Trai (NXB Giao thông Vận tải): các phương pháp chẩn đoán động cơ, truyền lực, phanh ABS và đọc mã lỗi OBD-II.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (116, N'#116', N'Giáo trình Lập trình Windows Forms với C# (.NET)', N'CNTT', N'Lập trình .NET / C#', N'2026', N'PDF', N'CNTT_GiaoTrinh_LapTrinhWindowsForms_CSharp.pdf', N'Lap trinh Windows Form bang C#.pdf', N'App_Data/Documents/Lap trinh Windows Form bang C#.pdf', N'36e9410299c211a5c1638a2c05f6e07cf40e6fda1d9cefc301f8ee8f047801b7', N'4,14 MB', 4342460, 144, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:47.268' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:47.268' AS DATETIME2), N'Hướng dẫn xây dựng ứng dụng desktop bằng C# trên .NET: các điều khiển giao diện thông dụng, xử lý tệp System.IO, kết nối ADO.NET và báo cáo.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (117, N'#117', N'Giáo trình Luật và Đạo đức trong Truyền thông (MKTT1133)', N'TTBC', N'Pháp luật & Đạo đức truyền thông', N'2026', N'PDF', N'TTBC_GiaoTrinh_LuatVaDaoDucTruyenThong.pdf', N'Luật và đạo đức trong truyềnt thông.pdf', N'App_Data/Documents/Luật và đạo đức trong truyềnt thông.pdf', N'f5c4a7508d023ff54675e1413abdac436047094d566ffdb9df1dfdaba14f6fb1', N'1,19 MB', 1250589, 100, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.034' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.034' AS DATETIME2), N'Hệ thống quy định pháp luật báo chí – truyền thông Việt Nam, quyền sở hữu trí tuệ và chuẩn mực đạo đức nghề nghiệp trong hoạt động truyền thông.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (118, N'#118', N'Giáo trình Quản trị Cơ sở dữ liệu (Mô đun MĐ18)', N'CNTT', N'Quản trị cơ sở dữ liệu', N'2026', N'PDF', N'CNTT_GiaoTrinh_QuanTriCSDL_MD18.pdf', N'MĐ18- QUAN TRI CSDL 23.pdf', N'App_Data/Documents/MĐ18- QUAN TRI CSDL 23.pdf', N'1b58cf04995436ff029f1f8124fae11ad6fb0cb2e1b71ad53129c912aa855174', N'1,83 MB', 1917528, 63, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.105' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.105' AS DATETIME2), N'Tài liệu đào tạo Trường Trung cấp Kinh tế - Kỹ thuật Tây Ninh: cài đặt SQL Server, quản lý tệp dữ liệu, phân quyền người dùng, sao lưu và phục hồi.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (120, N'#120', N'Bài giảng Nguyên lý thứ nhất của Nhiệt động lực học', N'DDT', N'Vật lý đại cương & Nhiệt động lực học', N'2026', N'PDF', N'DDT_BaiGiang_NguyenLyNhietDongLucHoc.pdf', N'Nguyen y Nhiet dong luc hoc ky thuat.pdf', N'App_Data/Documents/Nguyen y Nhiet dong luc hoc ky thuat.pdf', N'bedf535cc5a7125ba7756fffbe2cb74efde9b187bb97d44718bf98e9e088969f', N'1,35 MB', 1410338, 21, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.157' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.157' AS DATETIME2), N'Bài giảng Chương 20 của Bộ môn Vật lý (Trường ĐH Sư phạm Kỹ thuật TP.HCM): nội năng, công, nhiệt lượng, nguyên lý thứ nhất nhiệt động lực học và các quá trình khí lý tưởng.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (122, N'#122', N'Tài liệu Quản trị Dự án cho Doanh nghiệp Nhỏ và Vừa', N'KTQT', N'Quản trị dự án doanh nghiệp', N'2026', N'PDF', N'KTQT_GiaoTrinh_QuanTriDuAnDoanhNghiep.pdf', N'Quản trị dự án truyền thông.pdf', N'App_Data/Documents/Quản trị dự án truyền thông.pdf', N'99aaf0dc4d7628d67af64fdbd8116f04967d5873d325791a075e9d2783ff8e60', N'1,91 MB', 2001726, 111, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.251' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.251' AS DATETIME2), N'Chuyên đề của Cục Phát triển Doanh nghiệp (Bộ Kế hoạch và Đầu tư): lập kế hoạch dự án, phân bổ nguồn lực, kiểm soát tiến độ, chi phí và quản trị rủi ro.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (123, N'#123', N'Giáo trình Quản trị Marketing', N'KTQT', N'Quản trị Marketing', N'2026', N'PDF', N'KTQT_GiaoTrinh_QuanTriMarketing.pdf', N'Quản trị marketing - 2017.pdf', N'App_Data/Documents/Quản trị marketing - 2017.pdf', N'd2b90e6385641d38580a817663db632d1b9e68d4376cd9be79a0fac37053127a', N'4,69 MB', 4916882, 306, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.348' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.348' AS DATETIME2), N'Biên soạn bởi Nguyễn Thị Phương Dung (Học viện Công nghệ Bưu chính Viễn thông): nghiên cứu thị trường, hành vi khách hàng, sản phẩm, giá, phân phối và truyền thông tiếp thị.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (124, N'#124', N'Chương trình Đào tạo & Đề cương Ngành Sư phạm Tiếng Anh', N'NN', N'Phương pháp giảng dạy Tiếng Anh', N'2026', N'PDF', N'NN_DeCuong_SuPhamTiengAnh.pdf', N'Su pham tieng Anh.pdf', N'App_Data/Documents/Su pham tieng Anh.pdf', N'eab25b8d7ebc551f4514a2ef93f05c45b75fa27b938ed3cb07b395f7a0dd8b0e', N'2,87 MB', 3008508, 237, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:48.437' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:48.437' AS DATETIME2), N'Khung chương trình đào tạo đại học và đề cương chi tiết các học phần chuyên ngành Sư phạm Tiếng Anh của Trường ĐH Sài Gòn.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (125, N'#125', N'Giáo trình Thiết kế Web và HTML/CSS Cơ bản', N'CNTT', N'Thiết kế & Lập trình Web', N'2026', N'PDF', N'CNTT_GiaoTrinh_ThietKeWeb_HTML_CSS.pdf', N'TaiLieuHtmlCoBan.pdf', N'App_Data/Documents/TaiLieuHtmlCoBan.pdf', N'38846b8d3036a5f8a6cbe358bd5951635f2731aa914f83a1ebab2636c81e3284', N'3,02 MB', 3171239, 91, 1, 3, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:49.136' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:49.136' AS DATETIME2), N'Giới thiệu cấu trúc trang HTML5, trình bày văn bản, danh sách, bảng biểu, biểu mẫu nhập liệu và dàn trang web cơ bản.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (127, N'#127', N'Giáo trình Truyền thông Đa phương tiện', N'TTBC', N'Truyền thông đa phương tiện', N'2026', N'PDF', N'TTBC_GiaoTrinh_TruyenThongDaPhuongTien.pdf', N'Truyền thông đa phương tiện.pdf', N'App_Data/Documents/Truyền thông đa phương tiện.pdf', N'8f23ce9b07f4ab96955c97da4e8730dbb299c4c465b7d6de5a9a6e92501349d5', N'5,29 MB', 5550951, 282, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:49.272' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:49.272' AS DATETIME2), N'Biên soạn bởi Trần Quang Đức (Trường ĐH Bách Khoa Hà Nội): nguyên lý xử lý văn bản, hình ảnh, âm thanh, video số và truyền thông đa nền tảng.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (128, N'#128', N'Giáo trình Từ vựng học Tiếng Anh', N'NN', N'Từ vựng học & Ngữ nghĩa học', N'2026', N'PDF', N'NN_GiaoTrinh_TuVungHocTiengAnh.pdf', N'Từ vựng học tiếng Anh.pdf', N'App_Data/Documents/Từ vựng học tiếng Anh.pdf', N'fa7e50efd4e5bbee70026e9095c79e23d741edfea1f00f5fb065cc6c13634da2', N'3,39 MB', 3552642, 163, 1, 23, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:49.650' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:49.649' AS DATETIME2), N'Biên soạn bởi Nguyễn Mạnh Hùng và Lê Quốc Hạnh (Trường ĐH Ngoại ngữ Hà Nội): cấu tạo từ, hình vị, ngữ nghĩa, đồng nghĩa – trái nghĩa và thành ngữ tiếng Anh.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (129, N'#129', N'Giáo trình Vẽ Kỹ thuật Ngành Công nghệ Ô tô', N'CNOTO', N'Vẽ kỹ thuật cơ khí - ô tô', N'2026', N'PDF', N'CNOTO_GiaoTrinh_VeKyThuatOto.pdf', N'Vẽ kỹ thuật oto.pdf', N'App_Data/Documents/Vẽ kỹ thuật oto.pdf', N'17ca6b3fa5b23a1990cd88801d348ec72b78f1ccbd6c66c539597aefaf95e4bc', N'6,96 MB', 7293874, 154, 1, 10, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU KÝ GỬI • DOCHIVE ARCHIVAL', CAST(N'2026-12-23T13:38:49.847' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-23T13:38:49.847' AS DATETIME2), N'Tài liệu đào tạo Trường Cao đẳng Bình Phước: tiêu chuẩn bản vẽ kỹ thuật, hình chiếu vuông góc, hình chiếu trục đo, hình cắt, mặt cắt và bản vẽ lắp.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (130, N'#130', N'Giáo trình Bảo dưỡng và Sửa chữa Trang bị Điện Ô tô', N'CNOTO', N'Trang bị điện ô tô', N'2026', N'PDF', N'CNOTO_GiaoTrinh_TrangBiDienOto.pdf', N'CNOTO_GiaoTrinh_TrangBiDienOto.pdf', N'App_Data/Documents/CNOTO_GiaoTrinh_TrangBiDienOto.pdf', N'3b540d83ff9d0281c2175a5f5a822d7e037f3e46c764d51c2841479271b48663', N'3,45 MB', 3617960, 130, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.095' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.094' AS DATETIME2), N'Giáo trình mô đun nghề Công nghệ Ô tô (Tổng cục Dạy nghề): tổng quan trang bị điện trên ô tô, bảo dưỡng động cơ điện, hệ thống nạp, khởi động và chiếu sáng.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (131, N'#131', N'Giáo trình Điện Cơ bản', N'DDT', N'Điện cơ bản & Đo lường điện', N'2026', N'PDF', N'DDT_GiaoTrinh_DienCoBan.pdf', N'DDT_GiaoTrinh_DienCoBan.pdf', N'App_Data/Documents/DDT_GiaoTrinh_DienCoBan.pdf', N'db1ddbc890562182d02f54a19c004e080abc886f5ccbd65c71ed5dc852efb959', N'2,11 MB', 2210826, 105, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.204' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.204' AS DATETIME2), N'Tài liệu đào tạo Trường Cao đẳng Điện lực Miền Bắc: sử dụng thiết bị đo điện (đồng hồ vạn năng, mê-gôm-mét), mạch chiếu sáng, khí cụ điện hạ áp và an toàn điện.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (132, N'#132', N'Giáo trình Điện tử Cơ bản', N'DDT', N'Điện tử cơ bản', N'2026', N'PDF', N'DDT_GiaoTrinh_DienTuCoBan.pdf', N'DDT_GiaoTrinh_DienTuCoBan.pdf', N'App_Data/Documents/DDT_GiaoTrinh_DienTuCoBan.pdf', N'2e018d3bbdd9502ee5e66a55be58d9763bc6e3528ec904d890dd2b874c094d56', N'1,72 MB', 1804892, 95, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.251' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.251' AS DATETIME2), N'Tài liệu đào tạo Trường Cao đẳng Cơ điện - Xây dựng và Nông lâm Trung bộ: linh kiện bán dẫn, đi-ốt, transistor, mạch khuếch đại, chỉnh lưu và ổn áp.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (133, N'#133', N'Giáo trình Kỹ thuật Điện (MH12)', N'DDT', N'Kỹ thuật điện', N'2026', N'PDF', N'DDT_GiaoTrinh_KyThuatDien.pdf', N'DDT_GiaoTrinh_KyThuatDien.pdf', N'App_Data/Documents/DDT_GiaoTrinh_KyThuatDien.pdf', N'53fdfc356555f33fab042a686ec15fe6b5f090f0e6d6036305750b67ffa93480', N'2,35 MB', 2462712, 101, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.300' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.300' AS DATETIME2), N'Tài liệu đào tạo Trường Cao đẳng Điện lực Miền Bắc: mạch điện một chiều, dòng điện xoay chiều hình sin một pha – ba pha, máy biến áp và máy điện quay.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (134, N'#134', N'Giáo trình Nghiệp vụ Thuyết minh viên Du lịch', N'DLKS', N'Nghiệp vụ hướng dẫn & Thuyết minh du lịch', N'2026', N'PDF', N'DLKS_GiaoTrinh_NghiepVuThuyetMinhDuLich.pdf', N'DLKS_GiaoTrinh_NghiepVuThuyetMinhDuLich.pdf', N'App_Data/Documents/DLKS_GiaoTrinh_NghiepVuThuyetMinhDuLich.pdf', N'eab5d02d5575118237594df4c2c84c23b77f9ff577a3f6651ec0af007e9db4fb', N'2,47 MB', 2587377, 324, 1, 0, 0, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.355' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.355' AS DATETIME2), N'Biên soạn bởi Tổng cục Du lịch (Bộ Văn hóa, Thể thao và Du lịch): kiến thức tuyến điểm, kỹ năng xây dựng bài thuyết minh, giao tiếp và xử lý tình huống với du khách.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (135, N'#135', N'Giáo trình Quản trị Kinh doanh Lữ hành — ĐH Kinh tế Quốc dân', N'DLKS', N'Quản trị dịch vụ du lịch & Lữ hành', N'2026', N'PDF', N'DLKS_GiaoTrinh_QuanTriKinhDoanhLuHanh.pdf', N'DLKS_GiaoTrinh_QuanTriKinhDoanhLuHanh.pdf', N'App_Data/Documents/DLKS_GiaoTrinh_QuanTriKinhDoanhLuHanh.pdf', N'4983d6b4ff43d6d650a610bcc85c811c8b1b2e26d6adc45a45202ca0d78f7d57', N'10,48 MB', 10987288, 495, 1, 1, 2, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.598' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.598' AS DATETIME2), N'Chủ biên PGS.TS. Nguyễn Văn Mạnh và PGS.TS. Phạm Hồng Chương (Khoa Du lịch & Khách sạn, ĐH Kinh tế Quốc dân): tổ chức doanh nghiệp lữ hành, thiết kế tour, điều hành và marketing lữ hành.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (136, N'#136', N'Bài giảng Kinh tế Học Vĩ mô — ĐH Tài chính - Marketing', N'KTQT', N'Kinh tế học vĩ mô', N'2026', N'PDF', N'KTQT_GiaoTrinh_KinhTeViMo.pdf', N'KTQT_GiaoTrinh_KinhTeViMo.pdf', N'App_Data/Documents/KTQT_GiaoTrinh_KinhTeViMo.pdf', N'07766ca6d23a29a79058e2299273b98d1f22f80923c743d09725dd095a3ab31c', N'8,24 MB', 8636640, 260, 1, 1, 2, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.740' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.740' AS DATETIME2), N'Chủ biên PGS.TS. Trần Nguyễn Ngọc Anh Thư (Trường ĐH Tài chính - Marketing): đo lường sản lượng quốc gia, tổng cung – tổng cầu, chính sách tài khóa, tiền tệ và lạm phát.');
INSERT INTO [dbo].[AcademicDocuments] ([Id], [DossierCode], [Title], [DepartmentCode], [CourseName], [AcademicYear], [Format], [OriginalFileName], [StoredFileName], [StoredRelativePath], [Sha256Hash], [FileSizeDisplay], [FileSizeBytes], [PageCount], [CurrentVersion], [Views], [Downloads], [AverageRating], [RatingCount], [Status], [IsStamped], [RejectionReason], [SealText], [StampedAt], [StampedBy], [SubjectId], [IsFeatured], [UploadedByUserId], [CreatedAt], [Summary]) VALUES (137, N'#137', N'Giáo trình Tiếng Anh Chuyên ngành Kỹ thuật', N'NN', N'Tiếng Anh chuyên ngành', N'2026', N'PDF', N'NN_GiaoTrinh_TiengAnhChuyenNganh.pdf', N'NN_GiaoTrinh_TiengAnhChuyenNganh.pdf', N'App_Data/Documents/NN_GiaoTrinh_TiengAnhChuyenNganh.pdf', N'4e6d6d4c503decd4644787da5fea20c1e0c0c56df4e62c9549b517f4365f3593', N'4,13 MB', 4332417, 111, 1, 1, 4, 0, 0, 1, 1, NULL, N'ẤN DẤU HỌC THUẬT • DOCHIVE', CAST(N'2026-12-27T09:46:00.806' AS DATETIME2), N'vukhachuy.ad@gmail.com', NULL, 0, NULL, CAST(N'2026-12-27T09:46:00.806' AS DATETIME2), N'Tài liệu đào tạo Trường Cao đẳng Điện lực Miền Bắc: từ vựng kỹ thuật, đọc hiểu tài liệu hướng dẫn vận hành, thông số thiết bị và giao tiếp nghề nghiệp.');
SET IDENTITY_INSERT [dbo].[AcademicDocuments] OFF;
GO
-- Data: [dbo].[AspNetUserRoles] (13 rows)
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (5, 1);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (9, 2);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (7, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (10, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (11, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (12, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (13, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (14, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (15, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (16, 3);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (8, 4);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (17, 4);
INSERT INTO [dbo].[AspNetUserRoles] ([UserId], [RoleId]) VALUES (18, 4);
GO
-- Data: [dbo].[DownloadHistories] (8 rows)
SET IDENTITY_INSERT [dbo].[DownloadHistories] ON;
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (1, 137, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:26.199' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (2, 137, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:26.268' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (3, 137, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:33.896' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (4, 137, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:33.914' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (5, 136, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:43.288' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (6, 136, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:43.303' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (7, 135, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:53.116' AS DATETIME2));
INSERT INTO [dbo].[DownloadHistories] ([Id], [DocumentId], [UserEmail], [IpAddress], [DownloadedAt]) VALUES (8, 135, N'vukhachuy.ad@gmail.com', N'::1', CAST(N'2026-12-28T07:11:53.131' AS DATETIME2));
SET IDENTITY_INSERT [dbo].[DownloadHistories] OFF;
GO
