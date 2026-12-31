const mysql = require('mysql2')

let connection = mysql.createConnection({
	host:'localhost',
	user:'root',
	password:'123456',
	database:'vuestore'
})

// 数据库连接异常时只记录日志，不让整个进程崩溃（无数据库时仍可访问 /api/index 等静态接口）
connection.on('error', function (err) {
    console.error('[mysql] 数据库连接错误：' + (err.code || err.message))
})

module.exports = connection