SELECT a.ArtistId, a.Name, COUNT(al.AlbumId) AS AlbumCount
FROM Artists a
LEFT JOIN Albums al ON a.ArtistId = al.ArtistId
GROUP BY a.ArtistId, a.Name
ORDER BY a.Name;