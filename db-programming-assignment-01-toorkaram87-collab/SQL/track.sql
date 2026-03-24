SELECT t.TrackId, t.Name AS TrackName, t.Milliseconds, t.UnitPrice,
       al.Title AS AlbumTitle, ar.Name AS ArtistName
FROM Tracks t
JOIN Albums al ON t.AlbumId = al.AlbumId
JOIN Artists ar ON al.ArtistId = ar.ArtistId
ORDER BY ar.Name;