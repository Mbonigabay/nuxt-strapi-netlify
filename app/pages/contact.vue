<script setup>
import { Mail, Twitter, Linkedin, Github, Send, CheckCircle, AlertCircle, Loader2 } from 'lucide-vue-next'

const form = ref({
  name: '',
  email: '',
  message: ''
})

const status = ref('idle') // idle, sending, success, error
const errorMessage = ref('')

const { data: globalSettings } = await useAsyncData('global-settings', () => 
  useStrapi().find('global-setting')
)

const settings = computed(() => globalSettings.value?.data || {})

async function handleSubmit() {
  status.value = 'sending'
  
  const formData = new FormData()
  formData.append('form-name', 'contact')
  Object.keys(form.value).forEach(key => {
    formData.append(key, form.value[key])
  })

  try {
    const response = await fetch('/', {
      method: 'POST',
      body: formData
    })
    
    if (response.ok) {
      status.value = 'success'
      form.value = { name: '', email: '', message: '' }
    } else {
      throw new Error('Form submission failed')
    }
  } catch (err) {
    status.value = 'error'
    errorMessage.value = 'Something went wrong. Please try again later.'
    console.error('Submission error:', err)
  }
}
</script>

<template>
  <div class="container mx-auto px-6 py-20 max-w-4xl">
    <div class="text-center mb-16">
      <h1 class="text-5xl md:text-7xl font-black uppercase tracking-tighter italic mb-4">Let's Connect.</h1>
      <p class="text-slate-400 text-lg italic">Have a project in mind or just want to say hi? I'm always open to new opportunities.</p>
    </div>

    <div class="grid grid-cols-1 md:grid-cols-2 gap-16">
      <div>
        <h3 class="text-xs font-bold uppercase tracking-widest text-blue-400 mb-6">Contact Details</h3>
        <div class="space-y-8">
          <div class="group" v-if="settings.email">
            <span class="block text-slate-500 text-sm mb-1 uppercase tracking-widest">Email</span>
            <a :href="`mailto:${settings.email}`" class="flex items-center gap-3 text-xl font-bold hover:text-blue-400 transition-colors italic leading-none">
              <Mail class="w-5 h-5 text-blue-500/50 group-hover:text-blue-400 transition-colors" />
              {{ settings.email }}
            </a>
          </div>
          <div>
            <span class="block text-slate-500 text-sm mb-1 uppercase tracking-widest">Social</span>
            <div class="flex gap-6 mt-4">
              <a v-if="settings.twitter" :href="settings.twitter" target="_blank" class="p-3 glass rounded-xl hover:text-blue-400 transition-all hover:scale-110">
                <Twitter class="w-6 h-6" />
              </a>
              <a v-if="settings.linkedin" :href="settings.linkedin" target="_blank" class="p-3 glass rounded-xl hover:text-blue-600 transition-all hover:scale-110">
                <Linkedin class="w-6 h-6" />
              </a>
              <a v-if="settings.github" :href="settings.github" target="_blank" class="p-3 glass rounded-xl hover:text-white transition-all hover:scale-110">
                <Github class="w-6 h-6" />
              </a>
            </div>
          </div>
        </div>

        
        <div class="mt-16 glass p-8 rounded-[2rem] border border-white/5 relative overflow-hidden group">
          <div class="absolute -right-4 -bottom-4 opacity-5 group-hover:opacity-10 transition-opacity">
            <Mail class="w-32 h-32" />
          </div>
          <p class="text-sm italic text-slate-400 relative z-10">
            "I usually respond within 24 hours. Looking forward to hearing from you."
          </p>
        </div>
      </div>

      <div class="relative">
        <!-- Success State -->
        <Transition
          enter-active-class="transition duration-500 ease-out"
          enter-from-class="transform translate-y-4 opacity-0"
          enter-to-class="transform translate-y-0 opacity-100"
          leave-active-class="transition duration-300 ease-in"
          leave-from-class="transform translate-y-0 opacity-100"
          leave-to-class="transform -translate-y-4 opacity-0"
        >
          <div v-if="status === 'success'" class="absolute inset-0 z-50 glass rounded-[2.5rem] flex flex-col items-center justify-center text-center p-8 bg-slate-950/50 backdrop-blur-xl border border-emerald-500/20">
            <div class="w-20 h-20 bg-emerald-500/10 rounded-full flex items-center justify-center mb-6">
              <CheckCircle class="w-10 h-10 text-emerald-500" />
            </div>
            <h3 class="text-3xl font-bold mb-2">Message Sent!</h3>
            <p class="text-slate-400 italic mb-8">Thanks for reaching out. I'll get back to you soon.</p>
            <button @click="status = 'idle'" class="px-8 py-3 glass rounded-xl hover:bg-white/5 transition-colors">
              Send another
            </button>
          </div>
        </Transition>

        <form 
          name="contact" 
          method="POST" 
          data-netlify="true" 
          @submit.prevent="handleSubmit"
          class="space-y-6"
          :class="{ 'opacity-20 pointer-events-none blur-sm': status === 'sending' || status === 'success' }"
        >
          <input type="hidden" name="form-name" value="contact" />
          
          <div>
            <label class="block text-xs font-bold uppercase tracking-widest text-slate-500 mb-2 px-1">Name</label>
            <input 
              v-model="form.name"
              type="text" 
              name="name" 
              required 
              class="w-full glass border-white/10 rounded-2xl px-6 py-4 outline-none focus:border-blue-500/50 transition-all bg-white/5 focus:bg-white/10" 
              placeholder="Your Name" 
            />
          </div>
          
          <div>
            <label class="block text-xs font-bold uppercase tracking-widest text-slate-500 mb-2 px-1">Email</label>
            <input 
              v-model="form.email"
              type="email" 
              name="email" 
              required 
              class="w-full glass border-white/10 rounded-2xl px-6 py-4 outline-none focus:border-blue-500/50 transition-all bg-white/5 focus:bg-white/10" 
              placeholder="email@example.com" 
            />
          </div>
          
          <div>
            <label class="block text-xs font-bold uppercase tracking-widest text-slate-500 mb-2 px-1">Message</label>
            <textarea 
              v-model="form.message"
              name="message" 
              required 
              rows="5" 
              class="w-full glass border-white/10 rounded-3xl px-6 py-4 outline-none focus:border-blue-500/50 transition-all bg-white/5 focus:bg-white/10 resize-none" 
              placeholder="Tell me about your project..."
            ></textarea>
          </div>
          
          <div v-if="status === 'error'" class="p-4 bg-red-500/10 border border-red-500/20 rounded-xl flex items-center gap-3 text-red-500 text-sm">
            <AlertCircle class="w-5 h-5 flex-shrink-0" />
            {{ errorMessage }}
          </div>

          <button 
            type="submit" 
            :disabled="status === 'sending'"
            class="w-full bg-blue-600 hover:bg-blue-500 disabled:bg-blue-800 disabled:opacity-50 text-white font-bold py-5 rounded-2xl transition-all transform hover:scale-[1.02] shadow-xl shadow-blue-500/10 flex items-center justify-center gap-3"
          >
            <Loader2 v-if="status === 'sending'" class="w-5 h-5 animate-spin" />
            <Send v-else class="w-5 h-5" />
            {{ status === 'sending' ? 'Sending...' : 'Send Message' }}
          </button>
        </form>
      </div>
    </div>
  </div>
</template>

