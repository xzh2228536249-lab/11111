const http = require('http');

const body = JSON.stringify({
  keyword: "Hermes Agent AI 本地部署",
  from_time: Math.floor(Date.now()/1000) - 2592000,
  to_time: Math.floor(Date.now()/1000)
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
