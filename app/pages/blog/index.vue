<script setup>
const { find } = useStrapi()
const { data: posts, error } = await useAsyncData('all-posts', () => 
  find('blog-posts', { populate: '*' })
)
</script>


<template>
  <div class="container mx-auto px-6 py-20">
    <div class="max-w-3xl mb-16 text-center mx-auto">
      <h1 class="text-4xl md:text-6xl font-black mb-6 uppercase tracking-tighter">The Journal</h1>
      <p class="text-slate-400 text-lg italic">Thoughts on development, design, and digital culture.</p>
    </div>

    <div class="max-w-4xl mx-auto space-y-12">
      <NuxtLink v-for="post in posts?.data" :key="post.id" :to="`/blog/${post.slug}`" class="block group">
        <article class="flex flex-col md:flex-row gap-8 items-center glass p-8 rounded-[2rem] hover:border-emerald-500/50 transition-all transform hover:scale-[1.01]">
          <div class="w-full md:w-64 h-48 rounded-2xl overflow-hidden flex-shrink-0">
            <img v-if="post.coverImage" 
                 :src="`http://localhost:1337${post.coverImage.url}`" 
                 class="w-full h-full object-cover group-hover:scale-110 transition-transform duration-500" 
            />
            <div v-else class="w-full h-full bg-slate-900 border border-white/5"></div>
          </div>
          
          <div class="flex-grow">
            <div class="flex items-center gap-4 text-xs font-bold text-emerald-400 uppercase tracking-widest mb-3">
              <span>{{ new Date(post.publishedDate || post.createdAt).toLocaleDateString() }}</span>
              <span class="w-1 h-1 bg-white/20 rounded-full"></span>
              <span>{{ post.readingTime || '5 min read' }}</span>
            </div>
            
            <h2 class="text-3xl font-bold mb-4 group-hover:text-emerald-400 transition-colors">{{ post.title }}</h2>
            <p class="text-slate-400 leading-relaxed line-clamp-2 italic">"{{ post.excerpt }}"</p>
          </div>
        </article>
      </NuxtLink>
    </div>

  </div>
</template>
