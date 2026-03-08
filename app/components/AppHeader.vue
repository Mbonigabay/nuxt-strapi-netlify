<template>
  <header class="fixed top-0 w-full z-50 glass border-b border-white/10">
    <nav class="container mx-auto px-6 h-16 flex items-center justify-between">
      <NuxtLink to="/" class="text-xl font-bold gradient-text">Hyper-Light</NuxtLink>
      
      <div class="hidden md:flex items-center space-x-8">
        <NuxtLink to="/projects" class="hover:text-blue-400 transition-colors">Projects</NuxtLink>
        <NuxtLink to="/blog" class="hover:text-blue-400 transition-colors">Blog</NuxtLink>
        <NuxtLink to="/about" class="hover:text-blue-400 transition-colors">About</NuxtLink>
        <NuxtLink to="/contact" class="hover:text-blue-400 transition-colors text-blue-400 border border-blue-400/30 px-4 py-1.5 rounded-full hover:bg-blue-400/10 transition-all">
          Contact
        </NuxtLink>
      </div>
    </nav>
  </header>
</template>
