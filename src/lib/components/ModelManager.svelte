<script>
  let models = [
    {
      name: 'Stable Diffusion v1.5',
      description: 'מודל יצירת תמונות מטקסט',
      size: '4.2 GB',
      status: 'downloaded',
      type: 'text-to-image',
      emoji: '🎨'
    },
    {
      name: 'Stable Video Diffusion',
      description: 'מודל יצירת וידאו מתמונות',
      size: '8.5 GB',
      status: 'available',
      type: 'image-to-video',
      emoji: '🎬'
    },
    {
      name: 'AnimateDiff',
      description: 'מתאם תנועה לאנימציית וידאו',
      size: '2.1 GB',
      status: 'downloading',
      progress: 65,
      type: 'motion-adapter',
      emoji: '🎭'
    },
    {
      name: 'ControlNet Depth',
      description: 'מודל יצירה מונחית עומק',
      size: '1.4 GB',
      status: 'available',
      type: 'controlnet',
      emoji: '🎯'
    }
  ];

  function getStatusColor(status) {
    switch (status) {
      case 'downloaded': return 'text-green-400';
      case 'downloading': return 'text-blue-400';
      case 'available': return 'text-gray-400';
      case 'error': return 'text-red-400';
      default: return 'text-gray-400';
    }
  }

  function getStatusIcon(status) {
    switch (status) {
      case 'downloaded': return '✅';
      case 'downloading': return '⏳';
      case 'available': return '📥';
      case 'error': return '❌';
      default: return '❓';
    }
  }

  async function downloadModel(modelIndex) {
    models[modelIndex].status = 'downloading';
    models[modelIndex].progress = 0;
    
    for (let i = 0; i <= 100; i += 5) {
      await new Promise(resolve => setTimeout(resolve, 100));
      models[modelIndex].progress = i;
      models = [...models];
    }
    
    models[modelIndex].status = 'downloaded';
    models[modelIndex].progress = undefined;
    models = [...models];
  }

  function deleteModel(modelIndex) {
    if (confirm(`האם אתה בטוח שברצונך למחוק את ${models[modelIndex].name}?`)) {
      models[modelIndex].status = 'available';
      models = [...models];
    }
  }

  $: totalSize = models.reduce((sum, model) => {
    if (model.status === 'downloaded') {
      return sum + parseFloat(model.size);
    }
    return sum;
  }, 0);

  $: downloadedCount = models.filter(m => m.status === 'downloaded').length;
</script>

<div class="bg-white/10 backdrop-blur-md rounded-3xl p-8 shadow-2xl">
  <div class="flex items-center gap-3 mb-8">
    <div class="text-4xl">🤖</div>
    <h2 class="text-3xl font-bold text-white">מודלי AI</h2>
  </div>

   Summary Stats 
  <div class="grid grid-cols-1 md:grid-cols-3 gap-6 mb-8">
    <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
      <div class="flex items-center gap-3 mb-2">
        <div class="text-2xl">📊</div>
        <h3 class="text-lg font-semibold text-white">מודלים</h3>
      </div>
      <div class="text-2xl font-bold text-white">
        {downloadedCount} / {models.length}
      </div>
      <div class="text-sm text-gray-400">הורדו</div>
    </div>

    <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
      <div class="flex items-center gap-3 mb-2">
        <div class="text-2xl">💾</div>
        <h3 class="text-lg font-semibold text-white">אחסון</h3>
      </div>
      <div class="text-2xl font-bold text-white">
        {totalSize.toFixed(1)} GB
      </div>
      <div class="text-sm text-gray-400">בשימוש</div>
    </div>

    <div class="bg-white/5 rounded-2xl p-6 border border-white/10">
      <div class="flex items-center gap-3 mb-2">
        <div class="text-2xl">🚀</div>
        <h3 class="text-lg font-semibold text-white">סטטוס</h3>
      </div>
      <div class="text-2xl font-bold text-green-400">
        מוכן
      </div>
      <div class="text-sm text-gray-400">מערכת</div>
    </div>
  </div>

   Models List 
  <div class="space-y-4">
    {#each models as model, index}
      <div class="bg-white/5 rounded-2xl p-6 border border-white/10 hover:bg-white/10 transition-all duration-300">
        <div class="flex items-start justify-between">
          <div class="flex items-start gap-4 flex-1">
            <div class="text-3xl">{model.emoji}</div>
            <div class="flex-1">
              <div class="flex items-center gap-3 mb-2">
                <h3 class="text-lg font-semibold text-white">{model.name}</h3>
                <span class="text-xl">{getStatusIcon(model.status)}</span>
                <span class="text-sm {getStatusColor(model.status)} capitalize">
                  {model.status === 'downloaded' ? 'הורד' :
                   model.status === 'downloading' ? 'מוריד' :
                   model.status === 'available' ? 'זמין' : model.status}
                </span>
              </div>
              <p class="text-gray-400 mb-2">{model.description}</p>
              <div class="flex items-center gap-4 text-sm text-gray-400">
                <span>📦 {model.size}</span>
                <span class="capitalize">🏷️ {model.type.replace('-', ' ')}</span>
              </div>
            </div>
          </div>
          
          <div class="flex items-center gap-2 ml-4">
            {#if model.status === 'available'}
              <button
                on:click={() => downloadModel(index)}
                class="px-4 py-2 bg-blue-600 hover:bg-blue-700 text-white rounded-lg transition-colors flex items-center gap-2"
              >
                📥 הורד
              </button>
            {:else if model.status === 'downloaded'}
              <button
                on:click={() => deleteModel(index)}
                class="px-4 py-2 bg-red-600 hover:bg-red-700 text-white rounded-lg transition-colors flex items-center gap-2"
              >
                🗑️ מחק
              </button>
            {:else if model.status === 'downloading'}
              <div class="px-4 py-2 bg-gray-600 text-white rounded-lg flex items-center gap-2">
                <div class="w-4 h-4 border-2 border-white border-t-transparent rounded-full animate-spin"></div>
                מוריד...
              </div>
            {/if}
          </div>
        </div>

        {#if model.status === 'downloading' && model.progress !== undefined}
          <div class="mt-4">
            <div class="flex justify-between text-sm text-gray-400 mb-2">
              <span>התקדמות: {model.progress}%</span>
              <span>מוריד קבצי מודל...</span>
            </div>
            <div class="w-full bg-white/10 rounded-full h-2">
              <div 
                class="bg-gradient-to-r from-blue-500 to-blue-600 h-2 rounded-full transition-all duration-300"
                style="width: {model.progress}%"
              ></div>
            </div>
          </div>
        {/if}
      </div>
    {/each}
  </div>

   Download All Button 
  <div class="mt-8 text-center">
    <button
      on:click={() => {
        models.forEach((model, index) => {
          if (model.status === 'available') {
            downloadModel(index);
          }
        });
      }}
      class="px-8 py-3 bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 text-white font-bold rounded-xl transition-all duration-300 transform hover:scale-105"
    >
      📥 הורד את כל המודלים הזמינים
    </button>
  </div>
</div>
