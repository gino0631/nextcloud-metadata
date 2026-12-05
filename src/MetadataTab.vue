<script setup lang="ts">
import axios from '@nextcloud/axios'
import type { IFolder, INode, IView } from '@nextcloud/files'
import { translate as t } from '@nextcloud/l10n'
import { generateUrl } from '@nextcloud/router'
import NcModal from '@nextcloud/vue/components/NcModal'
import NcLoadingIcon from '@nextcloud/vue/components/NcLoadingIcon'
import { ref } from 'vue'

const props = defineProps<{
  node: INode
  folder: IFolder
  view: IView
  active: boolean
}>()

const loading = ref<boolean>(true)
const metadata = ref<object>()
const location = ref<string>()
const error = ref<string>()
const map = ref<string>()
let data = null

const url = generateUrl('/apps/metadata/get'), params = { source: props.node.dirname + '/' + props.node.basename }
axios.get(url, { params : params })
    .then(function (response) {
      data = response.data
      updateDisplay()
    })

const updateDisplay = (): void => {
  loading.value = false

  if (data.response === 'success') {
    metadata.value = data.metadata

    const showLocation = (data.loc !== null) || ((data.lat !== null) && (data.lon !== null))
    if (showLocation) {
      if (data.loc !== null) {
        let address = [];
        add(data.loc.city, address)
        add(data.loc.state, address)
        add(data.loc.country, address)
        location.value = address.join(', ')

      } else {
        location.value = t('metadata', 'Resolving, click here to view on map …')
      }

      if ((data.lat !== null) && (data.lon !== null)) {
        const url = 'https://nominatim.openstreetmap.org/reverse', params = { lat: data.lat, lon: data.lon, format: 'json', zoom: 18 }
        axios.get(url, { params : params })
            .then(function (response) {
              const resolved = response.data.address
              const selected = []
              add(resolved.building || resolved.attraction || resolved.artwork || resolved.monument || resolved.viewpoint || resolved.museum || resolved.cafe || resolved.shop || resolved.garden || resolved.aerodrome || resolved.address29 || resolved.house_number, selected)
              add(resolved.road || resolved.pedestrian || resolved.path || resolved.steps || resolved.footway || resolved.cycleway || resolved.bridleway || resolved.construction, selected)
              add(resolved.city || resolved.town || resolved.village || resolved.hamlet || resolved.isolated_dwelling, selected)
              add(resolved.country, selected)
              location.value = selected.join(', ')

            }).catch(function () {
              location.value = t('metadata', 'Nominatim service unavailable, click here to view on map')
            })
      }
    }

  } else {
    error.value = data.msg
  }
}

const openMap = (): void => {
  if ((data.lat === null) || (data.lon === null)) {
    const url = 'https://nominatim.openstreetmap.org/search', params = {city: data.loc.city, state: data.loc.state, country: data.loc.country, format: 'json', limit: 1}
    axios.get(url, {params: params})
        .then(function (response) {
          if (response.data.length > 0) {
            data.lat = response.data[0].lat
            data.lon = response.data[0].lon

          } else {
            console.log(t('metadata', 'Location could not be determined'))
          }

        }).catch(function () {
          console.log(t('metadata', 'Nominatim service unavailable'))
        })
  }

  if ((data.lat !== null) && (data.lon !== null)) {
   const bbox = [data.lon - 0.004, data.lat - 0.004, data.lon + 0.004, data.lat + 0.004]
    map.value = 'https://www.openstreetmap.org/export/embed.html?bbox=' + bbox.join() + '&marker=' + data.lat + ',' + data.lon
  }
}

const closeMap = (): void => {
  map.value = null
}

const formatValue = (value): void => {
  return Array.isArray(value) ? value.join('; ') : value
}

const add = (val, array): void => {
  if (val) {
    array.push(val);
  }
}
</script>

<template>
  <div style="text-align:center; word-wrap:break-word;" class="metadata-tab-view">
    <p v-if="loading">
      <br/>
      <NcLoadingIcon :size="40" />
      <br/>
      {{ t('metadata', 'Reading metadata …') }}
    </p>
    <p v-if="error">{{ error }}</p>
    <table v-if="metadata">
      <tr v-for="(value, key) in metadata">
        <td class="key">{{ key }}:</td>
        <td class="value">{{ formatValue(value) }}</td>
      </tr>
      <tr v-if="location">
        <td class="key">{{ t('metadata', 'Location') }}:</td>
        <td class="value"><a href="#" @click="openMap">{{ location }}</a></td>
      </tr>
    </table>
  </div>
  <NcModal v-if="map" size="large" name="OpenStreetMap" closeOnClickOutside="true" outTransition="true" @close="closeMap">
    <div style="padding: 1em" @keydown.esc="closeMap">
      <p style="padding-bottom: .6em">{{ location }}</p>
      <iframe width="870px" height="560px" :src="map"/>
    </div>
  </NcModal>
</template>

<style lang="css" scoped>
.metadata-tab-view table {
  margin-left: .5em;
}
.metadata-tab-view tr:hover {
  background-color: transparent;
}
.metadata-tab-view td {
  border: none;
  padding: 0;
}
.metadata-tab-view .key {
  color: #999;
  padding-right: .5em;
  vertical-align: top;
}
.metadata-tab-view .value {
  width: 100%;
  text-overflow: ellipsis;
  overflow: hidden;
  max-width: 1px;
}
.metadata-tab-view .value:hover {
  white-space: pre-wrap;
}
</style>
