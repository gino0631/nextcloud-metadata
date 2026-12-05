import { createAppConfig } from '@nextcloud/vite-config'
import { defineConfig } from 'vite'

const viteConfig = defineConfig({
    build: {
        sourcemap: false
    },
 })

export default createAppConfig({
    main: 'src/main.js'
}, {
    inlineCSS: true,
    config: viteConfig
})
