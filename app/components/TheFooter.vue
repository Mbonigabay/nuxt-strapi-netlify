<script setup>
import { Twitter, Linkedin, Github } from 'lucide-vue-next'

const { data: globalSettings } = await useAsyncData('global-settings-footer', () => 
  useStrapi().find('global-setting')
)

const settings = computed(() => globalSettings.value?.data || {})
</script>

<template>
  <footer class="bg-slate-950 border-t border-white/5 py-12 mt-20">
    <div class="container mx-auto px-6">
      <div class="flex flex-col md:flex-row justify-between items-center gap-8">
        <div>
          <NuxtLink to="/" class="text-2xl font-black italic tracking-tighter hover:text-blue-400 transition-colors">
            HYPER<span class="text-blue-500">LIGHT</span>
          </NuxtLink>
          <p class="text-slate-500 text-sm mt-2 max-w-xs">
            {{ settings.footerText || 'Built with passion and precision.' }}
          </p>
        </div>
        
        <div class="flex gap-6">
          <a v-if="settings.twitter" :href="settings.twitter" target="_blank" class="text-slate-500 hover:text-blue-400 transition-colors">
            <Twitter class="w-5 h-5" />
          </a>
          <a v-if="settings.linkedin" :href="settings.linkedin" target="_blank" class="text-slate-500 hover:text-blue-600 transition-colors">
            <Linkedin class="w-5 h-5" />
          </a>
          <a v-if="settings.github" :href="settings.github" target="_blank" class="text-slate-500 hover:text-white transition-colors">
            <Github class="w-5 h-5" />
          </a>
        </div>
      </div>
      
      <div class="mt-12 pt-8 border-t border-white/5 flex flex-col md:flex-row justify-between items-center gap-4 text-xs font-bold uppercase tracking-widest text-slate-600">
        <div>© {{ new Date().getFullYear() }} HyperLight</div>
        <div class="flex gap-8">
          <NuxtLink to="/projects" class="hover:text-white transition-colors">Projects</NuxtLink>
          <NuxtLink to="/blog" class="hover:text-white transition-colors">Blog</NuxtLink>
          <NuxtLink to="/contact" class="hover:text-white transition-colors">Contact</NuxtLink>
        </div>
      </div>
    </div>
  </footer>
</template>
