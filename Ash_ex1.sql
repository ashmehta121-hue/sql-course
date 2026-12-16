/*
This statement finds artists that have more than 10 purchased track lines.
It joins InvoiceLine to Track, then Album, then Artist; counts the matching
track lines for each artist; adds their unit prices; and sorts the artists
from the highest track-line count to the lowest.

Returned columns:
- ArtistName: the artist's name
- NumberOfTracks: the number of matching invoice-line records
- Price: the total UnitPrice of the matching tracks

COUNT(*) counts invoice-line records, not necessarily unique tracks.
*/

SELECT   ar.Name AS ArtistName,
         COUNT(*) AS NumberOfTracks,
         SUM(il.UnitPrice) AS Price
FROM     InvoiceLine AS il
         INNER JOIN
         Track AS t
         ON il.TrackId = t.TrackId
         INNER JOIN
         Album AS ab
         ON ab.AlbumId = t.AlbumId
         INNER JOIN
         Artist AS ar
         ON ar.ArtistId = ab.ArtistId
GROUP BY ar.Name
HAVING   COUNT(*) > 10
ORDER BY NumberOfTracks DESC;