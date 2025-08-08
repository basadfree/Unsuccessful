<script>
  import { onMount } from 'svelte';
  import VideoGenerator from './lib/components/VideoGenerator.svelte';
  import VideoHistory from './lib/components/VideoHistory.svelte';
  import ProgressTracker from './lib/components/ProgressTracker.svelte';
  import ModelManager from './lib/components/ModelManager.svelte';
  import { videoStore } from './lib/stores/videoStore.js';
  import { wsStore } from './lib/stores/websocketStore.js';

  let activeTab = 'generate';

  onMount(() => {
    // Initialize demo data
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
        Generate stunning videos from text using AI - completely free with local processing
      </p>
      <div class="mt-4 flex justify-center items-center gap-4 text-sm text-gray-400">
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-green-500 rounded-full animate-pulse"></div>
          <span>Local AI Models</span>
        </div>
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-blue-500 rounded-full"></div>
          <span>No API Calls</span>
        </div>
        <div class="flex items-center gap-2">
          <div class="w-3 h-3 bg-purple-500 rounded-full"></div>
          <span>Completely Free</span>
        </div>
      </div>
    </header>

     Navigation 
    <nav class="flex justify-center mb-8">
      <div class="bg-white/10 backdrop-blur-md rounded-full p-1">
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'generate' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'generate'}
        >
          🎬 Generate Video
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'history' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'history'}
        >
          📚 Video History
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'progress' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'progress'}
        >
          📊 Progress
        </button>
        <button
          class="px-6 py-3 rounded-full transition-all duration-300 {activeTab === 'models' ? 'bg-white text-purple-900 shadow-lg' : 'text-white hover:bg-white/20'}"
          on:click={() => activeTab = 'models'}
        >
          🤖 AI Models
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
      <p>VidorAI - Powered by local AI models • No API calls • Completely free</p>
      <p class="text-sm mt-2">Built with Svelte, FastAPI, and Stable Diffusion</p>
    </footer>
  </div>
</div>
