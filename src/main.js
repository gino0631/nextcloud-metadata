import { getSidebar, FileType } from '@nextcloud/files'
import { t } from '@nextcloud/l10n'
import { defineAsyncComponent, defineCustomElement } from 'vue'
import MetadataIconSvg from './info.svg?raw'

getSidebar().registerTab({
    id: 'metadata',
    displayName: t('metadata', 'Metadata'),
    iconSvgInline: MetadataIconSvg,
    order: 70,
    tagName: 'metadata-files-sidebar-tab',

    enabled({ node }) {
        if (node.type === FileType.File) {
            return (['audio/flac', 'audio/mp4', 'audio/mpeg', 'audio/ogg', 'audio/wav',
                'image/gif', 'image/heic', 'image/jpeg', 'image/png', 'image/tiff', 'image/x-dcraw',
                'video/3gpp', 'video/dvd', 'video/MP2T', 'video/mp4', 'video/mpeg', 'video/quicktime',
                'video/webm', 'video/x-flv', 'video/x-matroska', 'video/x-msvideo',
                'application/pdf', 'application/zip'].indexOf(node.mime) > -1);
        }

        return false;
    },

    onInit() {
        const MetadataTabComponent = defineAsyncComponent(() => import('./MetadataTab.vue'))
        const MetadataTabElement = defineCustomElement(MetadataTabComponent, { shadowRoot: false })
        customElements.define('metadata-files-sidebar-tab', MetadataTabElement)
    }
});
