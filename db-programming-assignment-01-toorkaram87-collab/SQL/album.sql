SELECT al.AlbumId, al.Title, ar.Name AS ArtistName,
       COUNT(t.TrackId) AS TrackCount,
       SUM(t.Milliseconds)/60000 AS Duration
FROM Albums al
JOIN Artists ar ON al.ArtistId = ar.ArtistId
LEFT JOIN Tracks t ON al.AlbumId = t.AlbumId
GROUP BY al.AlbumId, al.Title, ar.Name
ORDER BY al.Title;