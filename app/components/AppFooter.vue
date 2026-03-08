<template>
  <footer class="mt-20 border-t border-white/10 py-12 bg-slate-950">
    <div class="container mx-auto px-6 flex flex-col md:flex-row justify-between items-center">
      <div class="text-slate-400 text-sm mb-6 md:mb-0">
        © {{ new Date().getFullYear() }} Hyper-Light Portfolio. Built with Nuxt & Strapi.
      </div>
      
      <div class="flex space-x-6 text-slate-400">
        <a href="#" class="hover:text-white transition-colors">GitHub</a>
        <a href="#" class="hover:text-white transition-colors">LinkedIn</a>
        <a href="#" class="hover:text-white transition-colors">Twitter</a>
      </div>
    </div>
  </footer>
</template>
