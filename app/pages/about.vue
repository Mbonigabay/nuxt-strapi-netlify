<template>
  <div class="container mx-auto px-6 py-20 max-w-5xl">
    <div class="grid grid-cols-1 md:grid-cols-2 gap-20 items-center">
      <div class="relative group">
        <div class="absolute -inset-4 bg-gradient-to-tr from-blue-600 to-emerald-600 rounded-[3rem] opacity-20 blur-2xl group-hover:opacity-30 transition-opacity"></div>
        <div class="relative aspect-square rounded-[3rem] overflow-hidden glass border-2 border-white/10 scale-95 group-hover:scale-100 transition-transform duration-700">
          <div class="w-full h-full bg-slate-900 flex items-center justify-center italic text-slate-600 font-black text-4xl uppercase tracking-tighter">
            Portrait
          </div>
        </div>
      </div>

      <div>
        <h1 class="text-5xl md:text-7xl font-black mb-8 uppercase tracking-tighter leading-none italic">
          High <span class="gradient-text">Performance</span> Specialist.
        </h1>
        <p class="text-xl text-slate-400 mb-8 leading-relaxed italic">
          "I build digital platforms that don't just work, but excel. Speed is not a feature; it's a foundation."
        </p>
        
        <div class="space-y-6">
          <div v-for="(skill, category) in skills" :key="category">
            <h3 class="text-xs font-bold uppercase tracking-widest text-blue-400 mb-3">{{ category }}</h3>
            <div class="flex flex-wrap gap-3">
              <span v-for="item in skill" :key="item" class="px-4 py-2 glass rounded-2xl text-sm font-medium hover:bg-white/10 transition-colors">
                {{ item }}
              </span>
            </div>
          </div>
        </div>

        <div class="mt-12 flex gap-8 items-center border-t border-white/10 pt-8">
          <a href="#" class="text-blue-400 font-bold hover:underline flex items-center">
            Download CV <span class="ml-2">↓</span>
          </a>
          <NuxtLink to="/contact" class="text-emerald-400 font-bold hover:underline flex items-center">
            Let's talk <span class="ml-2">→</span>
          </NuxtLink>
        </div>
      </div>
    </div>
  </div>
</template>

<script setup>
const skills = {
  frontend: ['Vue.js', 'Nuxt 3', 'Tailwind CSS', 'TypeScript'],
  backend: ['Strapi CMS', 'Node.js', 'PostgreSQL', 'SQLite'],
  DevOps: ['Netlify', 'CI/CD', 'SEO Optimization', 'Lighthouse']
}
</script>
