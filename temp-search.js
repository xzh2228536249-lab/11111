const http = require('http');

const body = JSON.stringify({
  keyword: "Hermes Agent GitHub",
  site: "github.com"
});

const req = http.request({
  host: '127.0.0.1',
  port: 19000,
  path: '/proxy/prosearch/search',
  method: 'POST',
  headers: {
    'Content-Type': 'application/json',
    'Content-Length': Buffer.byteLength(body)
  }
}, (res) => {
  let data = '';
  res.setEncoding('utf8');
  res.on('data', (chunk) => data += chunk);
  res.on('end', () => console.log(data));
});

req.on('error', (err) => console.error(JSON.stringify({ success: false, message: err.message })));
req.write(body);
req.end();
