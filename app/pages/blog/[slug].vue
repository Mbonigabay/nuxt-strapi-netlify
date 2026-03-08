<script setup>
const route = useRoute()
const { findOne } = useStrapi()

const { data: post, error } = await useAsyncData(`post-${route.params.slug}`, () => 
  findOne('blog-posts', {
    filters: { slug: { $eq: route.params.slug } },
    populate: '*'
  })
)


const article = computed(() => post.value?.data[0] || null)
</script>


<template>
  <div class="container mx-auto px-6 py-20 max-w-4xl" v-if="article">
    <NuxtLink to="/blog" class="inline-flex items-center text-slate-500 hover:text-white mb-12 transition-colors uppercase text-xs font-bold tracking-widest">
      <span class="mr-2 italic">←</span> Back to journal
    </NuxtLink>

    <div class="mb-12">
      <h1 class="text-4xl md:text-6xl font-black mb-8 leading-none tracking-tighter uppercase">{{ article.title }}</h1>
      <div class="flex items-center gap-6 text-sm italic text-slate-400 border-l-2 border-emerald-500/50 pl-6 py-2">
        <span>Published on {{ new Date(article.publishedDate || article.createdAt).toLocaleDateString() }}</span>
        <span class="w-1 h-1 bg-white/20 rounded-full"></span>
        <span>{{ article.readingTime || '5 min read' }}</span>
      </div>
    </div>

    <div class="w-full aspect-[21/9] rounded-[3rem] overflow-hidden mb-16 glass shadow-2xl shadow-blue-500/10">
      <img v-if="article.coverImage" 
           :src="`http://localhost:1337${article.coverImage.url}`" 
           class="w-full h-full object-cover" 
      />
      <div v-else class="w-full h-full bg-slate-900 border border-white/5"></div>
    </div>


    <div class="prose prose-invert prose-emerald max-w-none">
      <div v-html="article.content"></div>
    </div>

    <div class="mt-20 pt-12 border-t border-white/10 italic text-slate-500 flex justify-between items-center text-sm">
      <span>Thanks for reading.</span>
      <div class="flex gap-4">
        <span v-for="tag in article.tags?.split(',')" :key="tag" class="text-emerald-400">#{{ tag.trim() }}</span>
      </div>
    </div>
  </div>
  <div v-else class="container mx-auto px-6 py-40 text-center">
    <h1 class="text-2xl italic text-slate-500">Retrieving article...</h1>
  </div>
</template>

<style>
.prose p {
  @apply text-lg leading-relaxed text-slate-400 mb-6;
}
.prose h2 {
  @apply text-3xl font-bold mt-12 mb-6 text-white uppercase tracking-tight;
}
.prose ul {
  @apply list-disc list-inside space-y-3 mb-8 italic;
}
</style>
