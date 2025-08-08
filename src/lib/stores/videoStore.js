import { writable } from 'svelte/store';

function createVideoStore() {
  const { subscribe, set, update } = writable({
    videos: [],
    loading: false
  });

  return {
    subscribe,
    
    initializeDemoData() {
      const demoVideos = [
        {
          id: '1',
          prompt: 'נשר מלכותי מרחף מעל הרים מושלגים בשקיעה',
          duration: 15,
          style: 'cinematic',
          resolution: '1080p',
          fps: 30,
          status: 'completed',
          created_at: new Date(Date.now() - 3600000).toISOString()
        },
        {
          id: '2',
          prompt: 'עיר סייברפאנק עם אורות ניאון ומכוניות מעופפות',
          duration: 30,
          style: 'artistic',
          resolution: '720p',
          fps: 24,
          status: 'processing',
          progress: 75,
          current_step: 'מרנדר וידאו סופי',
          created_at: new Date(Date.now() - 1800000).toISOString()
        },
        {
          id: '3',
          prompt: 'גלי ים מתנפצים על צוקים סלעיים בהילוך איטי',
          duration: 20,
          style: 'realistic',
          resolution: '4k',
          fps: 60,
          status: 'failed',
          error: 'אין מספיק זיכרון GPU לרינדור 4K',
          created_at: new Date(Date.now() - 7200000).toISOString()
        }
      ];
      
      update(state => ({
        ...state,
        videos: demoVideos
      }));
    },
    
    addVideo(video) {
      update(state => ({
        ...state,
        videos: [video, ...state.videos]
      }));
    },
    
    updateVideo(videoId, updates) {
      update(state => ({
        ...state,
        videos: state.videos.map(video => 
          video.id === videoId ? { ...video, ...updates } : video
        )
      }));
    },
    
    removeVideo(videoId) {
      update(state => ({
        ...state,
        videos: state.videos.filter(video => video.id !== videoId)
      }));
    }
  };
}

export const videoStore = createVideoStore();
