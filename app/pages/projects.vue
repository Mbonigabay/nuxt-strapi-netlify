<script setup>
const { find } = useStrapi()
const { data: projects, error } = await useAsyncData('all-projects', () => 
  find('projects', { populate: '*' })
)
</script>


<template>
  <div class="container mx-auto px-6 py-20">
    <div class="max-w-3xl mb-16">
      <h1 class="text-4xl md:text-5xl font-bold mb-6 italic">Selected Projects</h1>
      <p class="text-slate-400 text-lg leading-relaxed">
        A collection of my work focusing on performance, scalability, and user experience. 
        Each project represents a unique challenge and solution.
      </p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-12">
      <div v-for="project in projects?.data" :key="project.id" class="group">
        <div class="relative aspect-video rounded-3xl overflow-hidden glass mb-6 transition-all transform group-hover:-translate-y-2 group-hover:border-blue-500/50">
          <img v-if="project.coverImage" 
               :src="`http://localhost:1337${project.coverImage.url}`" 
               class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-105" 
          />
          <div v-else class="w-full h-full flex items-center justify-center bg-slate-900 text-slate-700 font-bold italic">
            PROJECT PREVIEW
          </div>
          
          <div class="absolute inset-0 bg-gradient-to-t from-slate-950/80 via-transparent to-transparent opacity-0 group-hover:opacity-100 transition-opacity flex items-end p-8">
            <div class="flex gap-4">
              <a v-if="project.githubUrl" :href="project.githubUrl" target="_blank" class="text-white hover:text-blue-400 font-medium">GitHub</a>
              <a v-if="project.liveUrl" :href="project.liveUrl" target="_blank" class="text-white hover:text-blue-400 font-medium">Live Demo</a>
            </div>
          </div>
        </div>
        
        <h3 class="text-2xl font-bold mb-2 group-hover:text-blue-400 transition-colors">{{ project.title }}</h3>
        <p class="text-slate-400 mb-4 line-clamp-3 leading-relaxed">{{ project.description }}</p>
        
        <div class="flex flex-wrap gap-2">
          <span v-for="tech in project.technologies?.split(',')" :key="tech" class="text-xs font-bold text-slate-500 px-3 py-1 rounded-full border border-white/5 bg-white/5">
            {{ tech.trim() }}
          </span>
        </div>
      </div>
    </div>

  </div>
</template>
