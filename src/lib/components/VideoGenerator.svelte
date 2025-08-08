<script>
  import { videoStore } from '../stores/videoStore.js';

  let prompt = '';
  let duration = 10;
  let style = 'realistic';
  let resolution = '1080p';
  let fps = 30;
  let isGenerating = false;
  let showAdvanced = false;

  const styles = [
    { value: 'realistic', label: 'ריאליסטי', description: 'יצירת וידאו פוטוריאליסטי', emoji: '📸' },
    { value: 'animated', label: 'אנימציה', description: 'סגנון קריקטורה ואנימציה', emoji: '🎨' },
    { value: 'artistic', label: 'אמנותי', description: 'עיבוד אמנותי מסוגנן', emoji: '🖼️' },
    { value: 'cinematic', label: 'קולנועי', description: 'צילום קולנועי מקצועי', emoji: '🎬' }
  ];

  const resolutions = [
    { value: '480p', label: '480p (854×480)' },
    { value: '720p', label: '720p (1280×720)' },
    { value: '1080p', label: '1080p (1920×1080)' },
    { value: '4k', label: '4K (3840×2160)' }
  ];

  const examplePrompts = [
    "נשר מלכותי מרחף מעל הרים מושלגים בשקיעה",
    "עיר סייברפאנק עם אורות ניאון ומכוניות מעופפות",
    "גלי ים מתנפצים על צוקים סלעיים בהילוך איטי",
    "יער קסום עם גחליליות זוהרות ועצים עתיקים",
    "צמיחת פרח בגינה שטופת שמש בטיים לאפס"
  ];

  function useExamplePrompt(example) {
    prompt = example;
  }

  async function generateVideo() {
    if (!prompt.trim()) return;

    isGenerating = true;
    
    // Create demo video
    const videoId = Date.now().toString();
    
    videoStore.addVideo({
      id: videoId,
      prompt: prompt.trim(),
      duration,
      style,
      resolution,
      fps,
      status: 'processing',
      progress: 0,
      created_at: new Date().toISOString()
    });

    // Simulate progress
    const steps = [
      { name: 'טוען מודלי AI', progress: 10 },
      { name: 'יוצר פריימים מפתח', progress: 30 },
      { name: 'יוצר פריימים ביניים', progress: 60 },
      { name: 'מוסיף אפקטי תנועה', progress: 80 },
      { name: 'מרנדר וידאו סופי', progress: 95 },
      { name: 'הושלם', progress: 100 }
    ];

    for (const step of steps) {
      await new Promise(resolve => setTimeout(resolve, 2000));
      videoStore.updateVideo(videoId, {
        progress: step.progress,
        current_step: step.name,
        status: step.progress === 100 ? 'completed' : 'processing'
      });
    }

    prompt = '';
    isGenerating = false;
  }
</script>

<div class="bg-white/10 backdrop-blur-md rounded-3xl p-8 shadow-2xl">
  <div class="flex items-center gap-3 mb-8">
    <div class="text-4xl">✨</div>
    <h2 class="text-3xl font-bold text-white">צור את הוידאו שלך</h2>
  </div>

   Example Prompts 
  <div class="mb-6">
    <h3 class="text-lg font-medium text-white mb-3">💡 דוגמאות לתיאור</h3>
    <div class="flex flex-wrap gap-2">
      {#each examplePrompts as example}
        <button
          on:click={() => useExamplePrompt(example)}
          class="px-3 py-2 bg-white/10 hover:bg-white/20 text-white text-sm rounded-lg transition-colors border border-white/20"
        >
          {example.slice(0, 30)}...
        </button>
      {/each}
    </div>
  </div>

  <form on:submit|preventDefault={generateVideo} class="space-y-6">
     Prompt Input 
    <div>
      <label for="prompt" class="block text-lg font-medium text-white mb-3">
        📝 תאר את הוידאו שלך
      </label>
      <textarea
        id="prompt"
        bind:value={prompt}
        placeholder="נשר מלכותי מרחף מעל הרים מושלגים בשקיעה, צילום רחב קולנועי..."
        class="w-full h-32 px-4 py-3 bg-white/20 border border-white/30 rounded-xl text-white placeholder-gray-300 focus:outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent resize-none"
        required
      ></textarea>
      <div class="text-sm text-gray-300 mt-2">
        תווים: {prompt.length}/500
      </div>
    </div>

     Duration and Style 
    <div class="grid grid-cols-1 md:grid-cols-2 gap-6">
      <div>
        <label for="duration" class="block text-lg font-medium text-white mb-3">
          ⏱️ משך (שניות)
        </label>
        <input
          id="duration"
          type="range"
          min="2"
          max="3600"
          bind:value={duration}
          class="w-full h-2 bg-white/20 rounded-lg appearance-none cursor-pointer slider"
        />
        <div class="flex justify-between text-sm text-gray-300 mt-2">
          <span>2 שניות</span>
          <span class="font-medium text-white">{duration} שניות ({Math.floor(duration / 60)}:{(duration % 60).toString().padStart(2, '0')})</span>
          <span>60 דקות</span>
        </div>
      </div>

      <div>
        <label for="style" class="block text-lg font-medium text-white mb-3">
          🎨 סגנון וידאו
        </label>
        <div class="grid grid-cols-2 gap-2">
          {#each styles as styleOption}
            <button
              type="button"
              on:click={() => style = styleOption.value}
              class="p-3 rounded-xl border-2 transition-all {style === styleOption.value ? 'border-purple-400 bg-purple-400/20' : 'border-white/20 bg-white/10 hover:bg-white/20'}"
            >
              <div class="text-2xl mb-1">{styleOption.emoji}</div>
              <div class="text-white font-medium text-sm">{styleOption.label}</div>
            </button>
          {/each}
        </div>
        <p class="text-sm text-gray-300 mt-2">
          {styles.find(s => s.value === style)?.description}
        </p>
      </div>
    </div>

     Advanced Settings 
    <div>
      <button
        type="button"
        on:click={() => showAdvanced = !showAdvanced}
        class="flex items-center gap-2 text-white hover:text-purple-400 transition-colors"
      >
        <div class="text-xl">⚙️</div>
        הגדרות מתקדמות
        <div class="text-sm transition-transform {showAdvanced ? 'rotate-180' : ''}">▼</div>
      </button>

      {#if showAdvanced}
        <div class="mt-4 grid grid-cols-1 md:grid-cols-2 gap-6 p-6 bg-white/5 rounded-xl">
          <div>
            <label for="resolution" class="block text-lg font-medium text-white mb-3">
              📺 רזולוציה
            </label>
            <select
              id="resolution"
              bind:value={resolution}
              class="w-full px-4 py-3 bg-white/20 border border-white/30 rounded-xl text-white focus:outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"
            >
              {#each resolutions as res}
                <option value={res.value} class="bg-gray-800">
                  {res.label}
                </option>
              {/each}
            </select>
          </div>

          <div>
            <label for="fps" class="block text-lg font-medium text-white mb-3">
              🎞️ קצב פריימים (FPS)
            </label>
            <select
              id="fps"
              bind:value={fps}
              class="w-full px-4 py-3 bg-white/20 border border-white/30 rounded-xl text-white focus:outline-none focus:ring-2 focus:ring-purple-400 focus:border-transparent"
            >
              <option value={24} class="bg-gray-800">24 FPS (קולנועי)</option>
              <option value={30} class="bg-gray-800">30 FPS (סטנדרטי)</option>
              <option value={60} class="bg-gray-800">60 FPS (חלק)</option>
            </select>
          </div>
        </div>
      {/if}
    </div>

     Generate Button 
    <button
      type="submit"
      disabled={isGenerating || !prompt.trim()}
      class="w-full py-4 px-8 bg-gradient-to-r from-purple-600 to-pink-600 hover:from-purple-700 hover:to-pink-700 disabled:from-gray-600 disabled:to-gray-600 text-white font-bold rounded-xl transition-all duration-300 transform hover:scale-105 disabled:scale-100 disabled:cursor-not-allowed flex items-center justify-center gap-3"
    >
      {#if isGenerating}
        <div class="w-6 h-6 border-2 border-white border-t-transparent rounded-full animate-spin"></div>
        יוצר וידאו...
      {:else}
        <div class="text-xl">🎬</div>
        צור וידאו
      {/if}
    </button>
  </form>
</div>

<style>
  .slider::-webkit-slider-thumb {
    appearance: none;
    height: 20px;
    width: 20px;
    border-radius: 50%;
    background: linear-gradient(45deg, #8b5cf6, #ec4899);
    cursor: pointer;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
  }

  .slider::-moz-range-thumb {
    height: 20px;
    width: 20px;
    border-radius: 50%;
    background: linear-gradient(45deg, #8b5cf6, #ec4899);
    cursor: pointer;
    border: none;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
  }
</style>
