<script setup>
const { data: projects, error } = await useAsyncData('featured-projects', () => 
  useStrapi().find('projects', {
    filters: { featured: { $eq: true } },
    populate: '*',
    pagination: { limit: 3 }
  })
)
</script>


<template>
  <div class="container mx-auto px-6 py-20">
    <!-- Hero Section -->
    <section class="max-w-4xl mb-32">
      <h1 class="text-5xl md:text-7xl font-bold mb-6 leading-tight">
        Building <span class="gradient-text">Hyper-Light</span> digital experiences.
      </h1>
      <p class="text-xl text-slate-400 mb-10 leading-relaxed max-w-2xl">
        I'm a developer focused on performance, SEO, and the modern JAMstack. 
        Transforming complex ideas into seamless, high-speed reality.
      </p>
      
      <div class="flex flex-wrap gap-4">
        <NuxtLink to="/projects" class="bg-blue-600 hover:bg-blue-500 text-white px-8 py-4 rounded-xl font-medium transition-all transform hover:scale-105">
          View Projects
        </NuxtLink>
        <NuxtLink to="/contact" class="glass px-8 py-4 rounded-xl font-medium hover:bg-white/10 transition-all border border-white/20">
          Get in touch
        </NuxtLink>
      </div>
    </section>

    <!-- Featured Projects -->
    <section>
      <div class="flex items-center justify-between mb-12">
        <h2 class="text-3xl font-bold">Featured Projects</h2>
        <NuxtLink to="/projects" class="text-blue-400 hover:underline flex items-center">
          View all <span class="ml-2">→</span>
        </NuxtLink>
      </div>
      
      <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-8">
        <div v-for="project in projects?.data" :key="project.id" class="glass rounded-2xl overflow-hidden group hover:border-blue-500/50 transition-all transform hover:-translate-y-2">
          <div class="h-48 overflow-hidden bg-slate-900 flex items-center justify-center">
            <img v-if="project.coverImage" 
                 :src="`http://localhost:1337${project.coverImage.url}`" 
                 class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" 
            />
            <div v-else class="text-slate-700 font-bold text-lg">No Image</div>
          </div>
          
          <div class="p-6">
            <h3 class="text-xl font-bold mb-2 group-hover:text-blue-400 transition-colors">{{ project.title }}</h3>
            <p class="text-slate-400 text-sm mb-4 line-clamp-2">
              {{ project.description }}
            </p>
            <div class="flex flex-wrap gap-2">
              <span v-for="tag in project.technologies?.split(',')" :key="tag" class="text-[10px] uppercase font-bold tracking-wider px-2 py-1 rounded bg-slate-900/50 text-slate-500 border border-white/5">
                {{ tag.trim() }}
              </span>
            </div>
          </div>
        </div>
      </div>

    </section>
  </div>
</template>
