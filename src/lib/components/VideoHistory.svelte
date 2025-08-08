<script>
  import { videoStore } from '../stores/videoStore.js';

  $: videos = $videoStore.videos;

  function getStatusIcon(status) {
    switch (status) {
      case 'completed': return '✅';
      case 'failed': return '❌';
      case 'processing': return '⏳';
      default: return '🕐';
    }
  }

  function getStatusColor(status) {
    switch (status) {
      case 'completed': return 'text-green-400';
      case 'failed': return 'text-red-400';
      case 'processing': return 'text-blue-400';
      default: return 'text-yellow-400';
    }
  }

  function formatDuration(seconds) {
    const mins = Math.floor(seconds / 60);
    const secs = seconds % 60;
    return `${mins}:${secs.toString().padStart(2, '0')}`;
  }

  function formatDate(dateString) {
    return new Date(dateString).toLocaleDateString('he-IL', {
      year: 'numeric',
      month: 'short',
      day: 'numeric',
      hour: '2-digit',
      minute: '2-digit'
    });
  }

  function downloadVideo(video) {
    if (video.status !== 'completed') return;
    alert(`הורדת וידאו: ${video.prompt.slice(0, 50)}...`);
  }

  function deleteVideo(videoId) {
    if (!confirm('האם אתה בטוח שברצונך למחוק את הוידאו?')) return;
    videoStore.removeVideo(videoId);
  }
</script>

<div class="bg-white/10 backdrop-blur-md rounded-3xl p-8 shadow-2xl">
  <div class="flex items-center gap-3 mb-8">
    <div class="text-4xl">📚</div>
    <h2 class="text-3xl font-bold text-white">היסטוריית וידאו</h2>
  </div>

  {#if videos.length === 0}
    <div class="text-center py-12">
      <div class="text-8xl mb-6">🎬</div>
      <h3 class="text-xl font-semibold text-white mb-2">אין וידאו עדיין</h3>
      <p class="text-gray-400">צור את הוידאו הראשון שלך כדי לראות אותו כאן</p>
    </div>
  {:else}
    <div class="grid gap-6">
      {#each videos as video (video.id)}
        <div class="bg-white/5 rounded-2xl p-6 border border-white/10 hover:bg-white/10 transition-all duration-300">
          <div class="flex items-start justify-between mb-4">
            <div class="flex-1">
              <div class="flex items-center gap-3 mb-2">
                <span class="text-xl">{getStatusIcon(video.status)}</span>
                <span class="text-sm font-medium {getStatusColor(video.status)} capitalize">
                  {video.status === 'completed' ? 'הושלם' : 
                   video.status === 'processing' ? 'מעבד' :
                   video.status === 'failed' ? 'נכשל' : 'בתור'}
                </span>
                <span class="text-sm text-gray-400">
                  {formatDate(video.created_at)}
                </span>
              </div>
              <p class="text-white font-medium mb-2 line-clamp-2">
                {video.prompt}
              </p>
              <div class="flex items-center gap-4 text-sm text-gray-400">
                <span>⏱️ {formatDuration(video.duration)}</span>
                <span>📺 {video.resolution}</span>
                <span>🎞️ {video.fps} FPS</span>
                <span class="capitalize">🎨 {video.style}</span>
              </div>
            </div>
            
            <div class="flex items-center gap-2 ml-4">
              {#if video.status === 'completed'}
                <button
                  on:click={() => downloadVideo(video)}
                  class="p-2 bg-green-600 hover:bg-green-700 text-white rounded-lg transition-colors"
                  title="הורד וידאו"
                >
                  📥
                </button>
              {/if}
              
              <button
                on:click={() => deleteVideo(video.id)}
                class="p-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors"
                title="מחק וידאו"
              >
                🗑️
              </button>
            </div>
          </div>

          {#if video.status === 'processing' && video.progress !== undefined}
            <div class="mt-4">
              <div class="flex justify-between text-sm text-gray-400 mb-2">
                <span>התקדמות: {video.progress}%</span>
                {#if video.current_step}
                  <span>{video.current_step}</span>
                {/if}
              </div>
              <div class="w-full bg-white/10 rounded-full h-2">
                <div 
                  class="bg-gradient-to-r from-purple-600 to-pink-600 h-2 rounded-full transition-all duration-300"
                  style="width: {video.progress}%"
                ></div>
              </div>
            </div>
          {/if}

          {#if video.status === 'failed' && video.error}
            <div class="mt-4 p-3 bg-red-900/30 border border-red-500/30 rounded-lg">
              <p class="text-red-400 text-sm">{video.error}</p>
            </div>
          {/if}
        </div>
      {/each}
    </div>
  {/if}
</div>

<style>
  .line-clamp-2 {
    display: -webkit-box;
    -webkit-line-clamp: 2;
    -webkit-box-orient: vertical;
    overflow: hidden;
  }
</style>
