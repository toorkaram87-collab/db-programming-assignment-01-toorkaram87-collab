
/*	PROG1340A (2026) Script for Atomic Music Inc. DB */

USE [master]
GO

IF EXISTS (SELECT name FROM sys.databases WHERE name = N'AtomicMusicDB')
BEGIN
	DROP DATABASE AtomicMusicDB
END
GO

CREATE DATABASE AtomicMusicDB
GO

USE AtomicMusicDB
GO

CREATE TABLE dbo.Artists (

	ArtistId	INT				NOT NULL IDENTITY(1,1),
	ArtistName	NVARCHAR(50)	NOT NULL,

	 CONSTRAINT PK_Artists		PRIMARY KEY (ArtistId ASC),
) ;
GO

CREATE TABLE dbo.Albums(

	AlbumId		INT					NOT NULL IDENTITY(1,1),
	ArtistId	INT					NOT NULL,
	Title		NVARCHAR(100)		NOT NULL,
	ReleaseDate	DATE				NOT NULL,

	CONSTRAINT PK_Albums			PRIMARY KEY (AlbumId),
	CONSTRAINT FK_Albums_Artists	FOREIGN KEY(ArtistID) REFERENCES Artists(ArtistID)
) ;
GO

CREATE TABLE dbo.Tracks
(
	TrackId		INT					NOT NULL IDENTITY(1,1),

	TrackNumber	INT					NOT NULL,
	AlbumId		INT					NOT NULL,
	Title		NVARCHAR(50)		NOT NULL,
	Genre		INT					NOT NULL,
	Price		MONEY				NOT NULL,
	TrackLength	INT					NOT NULL,

	CONSTRAINT PK_Tracks		PRIMARY KEY (TrackId),
	CONSTRAINT FK_Tracks_Albums	FOREIGN KEY (AlbumID) REFERENCES Albums(AlbumID)
) ;
GO


SET IDENTITY_INSERT [dbo].[Artists] ON 
GO
INSERT [dbo].[Artists] ([ArtistId], [ArtistName]) VALUES 
(1, N'U2'),
(2, N'Radiohead'),
(3, N'Chemical Brothers'),
(4, N'Moby'),
(5, N'Herbie Hancock') ;

SET IDENTITY_INSERT [dbo].[Artists] OFF
GO

SET IDENTITY_INSERT [dbo].[Albums] ON 
GO
INSERT [dbo].[Albums] ([AlbumId], [ArtistId], [ReleaseDate], [Title]) VALUES 
(3, 2, '1993-02-22', N'Pablo Honey'),
(4, 3, '1995-06-26', N'Exit Planet Dust'),
(5, 5, '1973-10-26', N'Head Hunters'),
(6, 5, '1974-09-06', N'Thrust'),
(7, 5, '1976-08-01', N'Secrets'),
(9, 1, '1984-10-01', N'The Unforgettable Fire') ;

SET IDENTITY_INSERT [dbo].[Albums] OFF
GO

SET IDENTITY_INSERT [dbo].[Tracks] ON 
GO

INSERT dbo.Tracks (TrackId, AlbumId, TrackNumber, Title, Genre, Price, TrackLength) VALUES 
(23, 3,	 1,	N'You',						1, 0.9900, 209),
(24, 3,	 2,	N'Creep',					1, 0.9900, 236),
(25, 3,	 3,	N'How Do You?',				1, 0.9900, 132),
(26, 3,	 4,	N'Stop Whispering',			1, 0.9900, 326),
(27, 3,	 5,	N'Thinking About You',		1, 0.9900, 161),
(28, 3,	 6,	N'Anyone Can Play Guitar',	1, 0.9900, 218),
(29, 3,	 7,	N'Ripcord',					1, 0.9900, 190),
(30, 3,	 8,	N'Vegetable',				1, 0.9900, 193),
(31, 3,	 9,	N'Prove Yourself',			1, 0.9900, 145),
(32, 3,	10,	N'I Can''t',				1, 0.9900, 253),
(33, 3,	12,	N'Blow Out',				1, 0.9900, 280) ;

INSERT dbo.Tracks (TrackId, AlbumId, TrackNumber, Title, Genre, Price, TrackLength) VALUES 
(34, 4,	 1,	N'Leave Home',						2, 1.2900, 332),
(35, 4,	 2,	N'In Dust We Trust',				2, 1.2900, 317),
(36, 4,	 3,	N'Song to the Siren',				2, 1.2900, 196),
(37, 4,	 5,	N'Three Little Birdies Down Beats', 2, 1.2900, 338),
(38, 4,	 6,	N'Chemical Beats',					2, 1.2900, 290),
(39, 4,	 7,	N'Chico''s Groove',					2, 1.2900, 288),
(40, 4,	 8,	N'One Too Many Mornings',			2, 1.2900, 253),
(41, 4,	 9,	N'Life is Sweet',					2, 1.2900, 393),
(42, 4,	10,	N'Playground for a Wedgeless Firm', 2, 1.2900, 151),
(43, 4,	11,	N'Alive Alone',						2, 1.2900, 316) ;

INSERT dbo.Tracks (TrackId, AlbumId, TrackNumber, Title, Genre, Price, TrackLength) VALUES 
(44, 5,	1,	N'Chameleon',		3, 1.3900, 941),
(45, 5,	2,	N'Watermelon Man',	3, 1.3900, 389),
(46, 5,	3,	N'Sly',				3, 1.3900, 615),
(47, 5,	4,	N'Vein Melter',		3, 1.3900, 549) ;

INSERT dbo.Tracks (TrackId, AlbumId, TrackNumber, Title, Genre, Price, TrackLength) VALUES 
(48, 7,	1,	N'Doin'' it',			3, 1.3900, 483),
(49, 7,	2,	N'People Music',		3, 1.3900, 431),
(50, 7,	3,	N'Cantelope Island',	3, 1.3900, 426),
(51, 7,	4,	N'Spider',				3, 1.3900, 441),
(52, 7,	5,	N'Gentle Thoughts',		3, 1.3900, 425),
(53, 7,	6,	N'Swamp Rat',			3, 1.3900, 386),
(54, 7,	7,	N'Sansho Shima',		3, 1.3900, 290) ;

INSERT dbo.Tracks (TrackId, AlbumId, TrackNumber, Title, Genre, Price, TrackLength) VALUES 
(55, 9,	 1,	N'A Sort of Homecoming',		1, 1.7900, 328),
(56, 9,	 2,	N'Pride (In The Name Of Love',	1, 1.7900, 228),
(57, 9,	 3,	N'Wire',						1, 1.7900, 259),
(58, 9,	 4,	N'The Unforgettable Fire',		1, 1.7900, 295),
(59, 9,	 5,	N'Promenade',					1, 1.7900, 155),
(60, 9,	 6,	N'4th of July',					1, 1.7900, 132),
(61, 9,	 7,	N'Bad',							1, 1.7900, 369),
(62, 9,	 8,	N'Indian Summer Sky',			1, 1.7900, 257),
(63, 9,	 9,	N'Elvis Presley And America',	1, 1.7900, 383),
(64, 9,	10,	N'MLK',							1, 1.7900, 151) ;

SET IDENTITY_INSERT [dbo].[Tracks] OFF
GO

USE [master]
GO
ALTER DATABASE [AtomicMusicDB] SET  READ_WRITE 
GO
