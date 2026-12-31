import {
	defineConfig
} from 'vite'
import vue from '@vitejs/plugin-vue'

import path from 'path'

// 开发/预览共用的接口代理：/api 转发到 Express 后端（默认 3000 端口）
const proxy = {
	'/api': {
		target: 'http://localhost:3000',
		changeOrigin: true,
	}
}

// https://vitejs.dev/config/
export default defineConfig({
	plugins: [vue()],
	// 配置根路径 @
	resolve: {
		alias: {
			'@': path.resolve(__dirname, './src')
		}
	},
	server: { proxy },
	preview: { proxy }
})
