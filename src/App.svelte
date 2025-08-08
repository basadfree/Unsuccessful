<script>
  import { onMount } from 'svelte';
  import VideoGenerator from './lib/components/VideoGenerator.svelte';
  import VideoHistory from './lib/components/VideoHistory.svelte';
  import ProgressTracker from './lib/components/ProgressTracker.svelte';
  import ModelManager from './lib/components/ModelManager.svelte';
  import { videoStore } from './lib/stores/videoStore.js';

  let activeTab = 'generate';

  onMount(() => {
    videoStore.initializeDemoData();
  });
</script>

<div class="min-h-screen bg-gradient-to-br from-purple-900 via-blue-900 to-indigo-900">
  <div class="container mx-auto px-4 py-8">
     Header 
    <header class="text-center mb-12">
      <h1 class="text-6xl font-bold text-white mb-4 bg-gradient-to-r from-purple-400 to-pink-400 bg-clip-text text-transparent">
        VidorAI
      </h1>
      <p class="text-xl text-gray-300 max-w-2xl mx-auto">
        צור וידאו מדהימים מטקסט בעזרת בינה מלאכותית - חינם לחלוטין עם עיבוד מקומי
      </p>
      <div class="mt-4 flex justify-center items-center gap-4 text-sm text-gray-400">
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-green-500 rounded-full animate-pulse"></div>
          <span>מודלי AI מקומיים</span>
        </div>
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-blue-500 rounded-full"></div>
          <span>ללא קריאות API</span>
        </div>
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-purple-500 rounded-full"></div>
          <span>חינם לחלוטין</span>
        </div>
      </div>
      
       Demo Notice 
      <div class="mt-6 p-4 bg-blue-900/30 border border-blue-500/30 rounded-xl max-w-2xl mx-auto">
        <div class="flex items-center justify-center gap-2 text-blue-300">
          <div class="text-xl">🌐</div>
          <span class="font-medium">גרסת הדגמה - GitHub Pages</span>
        </div>
        <p class="text-sm text-blue-200 mt-2">
          זוהי גרסת הדגמה. להפעלה מלאה עם AI, הורד את הקוד והרץ מקומית
        </p>
      </div>
    </header>

     Navigation 
    <nav class="flex justify-center mb-8">
      <div class="bg-white/10 backdrop-blur-md rounded-full p-1">
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'generate' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'generate'}
        >
          🎬 יצירת וידאו
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'history' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'history'}
        >
          📚 היסטוריה
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'progress' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'progress'}
        >
          📊 התקדמות
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'models' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'models'}
        >
          🤖 מודלי AI
        </button>
      </div>
    </nav>

     Main Content 
    <main class="max-w-6xl mx-auto">
      {#if activeTab === 'generate'}
        <VideoGenerator />
      {:else if activeTab === 'history'}
        <VideoHistory />
      {:else if activeTab === 'progress'}
        <ProgressTracker />
      {:else if activeTab === 'models'}
        <ModelManager />
      {/if}
    </main>

     Footer 
    <footer class="text-center mt-16 text-gray-400">
      <p>VidorAI - מופעל על ידי מודלי AI מקומיים • ללא קריאות API • חינם לחלוטין</p>
      <p class="text-sm mt-2">נבנה עם Svelte, FastAPI ו-Stable Diffusion</p>
    </footer>
  </div>
</div>
