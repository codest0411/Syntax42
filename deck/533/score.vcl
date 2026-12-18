sub vcl_recv { set req.http.Score = "42"; }
