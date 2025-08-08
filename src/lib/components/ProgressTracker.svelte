<script>
  import { videoStore } from '../stores/videoStore.js';
  import { onMount } from 'svelte';

  $: videos = $videoStore.videos;
  $: activeVideos = videos.filter(v => v.status === 'processing' || v.status === 'queued');

  let systemStats = {
    cpu_usage: 45,
    memory_usage: 62,
    memory_used: 8.2,
    memory_total: 16,
    gpu_usage: 78,
    gpu_memory_used: 6.4,
    gpu_memory_total: 8,
    timestamp: new Date().toISOString()
  };

  onMount(() => {
    const interval = setInterval(() => {
      systemStats = {
        ...systemStats,
        cpu_usage: Math.max(20, Math.min(90, systemStats.cpu_usage + (Math.random() - 0.5) * 10)),
        memory_usage: Math.max(30, Math.min(85, systemStats.memory_usage + (Math.random() - 0.5) * 5)),
        gpu_usage: Math.max(40, Math.min(95, systemStats.gpu_usage + (Math.random() - 0.5) * 15)),
        timestamp: new Date().toISOString()
      };
    }, 2000);

    return () => clearInterval(interval);
  });
</script>

<div class="space-y-8">
   System Stats 
  <div class="bg-white/10 backdrop-blur-md rounded-3xl p-8 shadow-2xl">
    <h2 class="text-3xl font-bold text-white mb-8 flex items-center gap-3">
      <div class="text-4xl">📊</div>
      ביצועי המערכת
    </h2>

    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-4 gap-6">
      <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
        <div class="flex items-center gap-3 mb-4">
          <div class="text-2xl">🖥️</div>
          <h3 class="text-lg font-semibold text-white">מעבד</h3>
        </div>
        <div class="text-3xl font-bold text-white mb-2">
          {systemStats.cpu_usage.toFixed(1)}%
        </div>
        <div class="w-full bg-white/10 rounded-full h-2">
          <div 
            class="bg-gradient-to-r from-blue-500 to-blue-600 h-2 rounded-full transition-all duration-300"
            style="width: {systemStats.cpu_usage}%"
          ></div>
        </div>
      </div>

      <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
        <div class="flex items-center gap-3 mb-4">
          <div class="text-2xl">💾</div>
          <h3 class="text-lg font-semibold text-white">זיכרון</h3>
        </div>
        <div class="text-3xl font-bold text-white mb-2">
          {systemStats.memory_usage.toFixed(1)}%
        </div>
        <div class="w-full bg-white/10 rounded-full h-2">
          <div 
            class="bg-gradient-to-r from-green-500 to-green-600 h-2 rounded-full transition-all duration-300"
            style="width: {systemStats.memory_usage}%"
          ></div>
        </div>
        <div class="text-sm text-gray-400 mt-2">
          {systemStats.memory_used.toFixed(1)} GB / {systemStats.memory_total} GB
        </div>
      </div>

      <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
        <div class="flex items-center gap-3 mb-4">
          <div class="text-2xl">🚀</div>
          <h3 class="text-lg font-semibold text-white">כרטיס מסך</h3>
        </div>
        <div class="text-3xl font-bold text-white mb-2">
          {systemStats.gpu_usage.toFixed(1)}%
        </div>
        <div class="w-full bg-white/10 rounded-full h-2">
          <div 
            class="bg-gradient-to-r from-yellow-500 to-yellow-600 h-2 rounded-full transition-all duration-300"
            style="width: {systemStats.gpu_usage}%"
          ></div>
        </div>
        <div class="text-sm text-gray-400 mt-2">
          {systemStats.gpu_memory_used.toFixed(1)} GB / {systemStats.gpu_memory_total} GB
        </div>
      </div>

      <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
        <div class="flex items-center gap-3 mb-4">
          <div class="text-2xl">⚡</div>
          <h3 class="text-lg font-semibold text-white">תור</h3>
        </div>
        <div class="text-3xl font-bold text-white mb-2">
          {activeVideos.length}
        </div>
        <div class="text-sm text-gray-400">
          משימות פעילות
        </div>
      </div>
    </div>
  </div>

   Active Tasks 
  <div class="bg-white/10 backdrop-blur-md rounded-3xl p-8 shadow-2xl">
    <h2 class="text-3xl font-bold text-white mb-8 flex items-center gap-3">
      <div class="text-4xl">⚡</div>
      משימות פעילות
    </h2>

    {#if activeVideos.length === 0}
      <div class="text-center py-12">
        <div class="text-8xl mb-6">😴</div>
        <h3 class="text-xl font-semibold text-white mb-2">אין משימות פעילות</h3>
        <p class="text-gray-400">כל משימות יצירת הוידאו הושלמו</p>
      </div>
    {:else}
      <div class="space-y-6">
        {#each activeVideos as video (video.id)}
          <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
            <div class="flex items-start justify-between mb-4">
              <div class="flex-1">
                <h3 class="text-white font-medium mb-2 line-clamp-2">
                  {video.prompt}
                </h3>
                <div class="flex items-center gap-4 text-sm text-gray-400">
                  <span>⏱️ {Math.floor(video.duration / 60)}:{(video.duration % 60).toString().padStart(2, '0')}</span>
                  <span>📺 {video.resolution}</span>
                  <span>🎞️ {video.fps} FPS</span>
                  <span class="capitalize">🎨 {video.style}</span>
                </div>
              </div>
              
              <div class="text-right">
                <div class="text-sm font-medium text-blue-400 capitalize mb-1 flex items-center gap-2">
                  <div class="w-2 h-2 bg-blue-400 rounded-full animate-pulse"></div>
                  {video.status === 'processing' ? 'מעבד' : 'בתור'}
                </div>
                {#if video.current_step}
                  <div class="text-xs text-gray-400">
                    {video.current_step}
                  </div>
                {/if}
              </div>
            </div>

            {#if video.progress !== undefined}
              <div class="space-y-2">
                <div class="flex justify-between text-sm text-gray-400">
                  <span>התקדמות: {video.progress}%</span>
                </div>
                <div class="w-full bg-white/10 rounded-full h-3">
                  <div 
                    class="bg-gradient-to-r from-purple-600 to-pink-600 h-3 rounded-full transition-all duration-300 relative overflow-hidden"
                    style="width: {video.progress}%"
                  >
                    <div class="absolute inset-0 bg-gradient-to-r from-transparent via-white/20 to-transparent animate-pulse"></div>
                  </div>
                </div>
              </div>
            {/if}
          </div>
        {/each}
      </div>
    {/if}
  </div>
</div>

<style>
  .line-clamp-2 {
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
</style>
