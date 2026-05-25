CREATE EKZA
GO
USE [EKZA]
GO
/****** Object:  Table [dbo].[Заказ]    Script Date: 22.05.2026 21:12:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Заказ](
	[Номер_заказа] [int] NOT NULL,
	[Дата_заказа] [datetime] NULL,
	[Дата_доставки] [datetime] NULL,
	[Адрес_пункта_выдачи] [int] NULL,
	[ФИО_авторизованоного_пользователя] [nvarchar](max) NULL,
	[Код_пользователя] [int] NULL,
	[Код_для_получения] [nvarchar](max) NULL,
	[Статус_заказа] [nvarchar](max) NULL,
 CONSTRAINT [PK_Заказ] PRIMARY KEY CLUSTERED 
(
	[Номер_заказа] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Пользователь]    Script Date: 22.05.2026 21:12:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Пользователь](
	[Код] [int] NOT NULL,
	[ФИО] [varchar](50) NULL,
	[Роль_сотрудника] [varchar](50) NULL,
	[Логин] [varchar](50) NULL,
	[Пароль] [varchar](50) NULL,
 CONSTRAINT [PK_Пользователь] PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Пункт_выдачи]    Script Date: 22.05.2026 21:12:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Пункт_выдачи](
	[Код] [int] NOT NULL,
	[Адрес] [varchar](max) NOT NULL,
 CONSTRAINT [PK_Пункт_выдачи] PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Список_заказа]    Script Date: 22.05.2026 21:12:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Список_заказа](
	[Код] [int] NOT NULL,
	[Номер_заказа] [int] NULL,
	[Артикул] [varchar](50) NULL,
	[Количество] [int] NULL,
 CONSTRAINT [PK_Список_заказа] PRIMARY KEY CLUSTERED 
(
	[Код] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Товары]    Script Date: 22.05.2026 21:12:55 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Товары](
	[Артикул] [varchar](50) NOT NULL,
	[Наименование] [nvarchar](50) NULL,
	[Единица_измерения] [nvarchar](50) NULL,
	[Цена] [decimal](18, 0) NULL,
	[Поставщик] [nvarchar](50) NULL,
	[Производитель] [nvarchar](50) NULL,
	[Категория_товара] [nvarchar](50) NULL,
	[Деймтвующая_скидка] [float] NULL,
	[Кол_во_на_складе] [int] NULL,
	[Описание_товара] [nvarchar](50) NULL,
	[Фото] [nvarchar](50) NULL,
 CONSTRAINT [PK_Товары] PRIMARY KEY CLUSTERED 
(
	[Артикул] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Заказ]  WITH CHECK ADD  CONSTRAINT [FK_Заказ_Пользователь] FOREIGN KEY([Код_пользователя])
REFERENCES [dbo].[Пользователь] ([Код])
GO
ALTER TABLE [dbo].[Заказ] CHECK CONSTRAINT [FK_Заказ_Пользователь]
GO
ALTER TABLE [dbo].[Заказ]  WITH CHECK ADD  CONSTRAINT [FK_Заказ_Пункт_выдачи] FOREIGN KEY([Адрес_пункта_выдачи])
REFERENCES [dbo].[Пункт_выдачи] ([Код])
GO
ALTER TABLE [dbo].[Заказ] CHECK CONSTRAINT [FK_Заказ_Пункт_выдачи]
GO
ALTER TABLE [dbo].[Список_заказа]  WITH CHECK ADD  CONSTRAINT [FK_Список_заказа_Заказ] FOREIGN KEY([Номер_заказа])
REFERENCES [dbo].[Заказ] ([Номер_заказа])
GO
ALTER TABLE [dbo].[Список_заказа] CHECK CONSTRAINT [FK_Список_заказа_Заказ]
GO
ALTER TABLE [dbo].[Список_заказа]  WITH CHECK ADD  CONSTRAINT [FK_Список_заказа_Товары] FOREIGN KEY([Артикул])
REFERENCES [dbo].[Товары] ([Артикул])
GO
ALTER TABLE [dbo].[Список_заказа] CHECK CONSTRAINT [FK_Список_заказа_Товары]
GO
