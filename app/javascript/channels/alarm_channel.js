import consumer from "channels/consumer"

function stopAlarm() {
  const audio = document.getElementById("alarm-sound")
  if (!audio) return

  audio.pause()
  audio.currentTime = 0
}

consumer.subscriptions.create("AlarmChannel", {
  connected() {
    console.log("✅ Connected to AlarmChannel")
  },

  disconnected() {
    console.log("❌ Disconnected from AlarmChannel")
  },

  received(data) {
    console.log("🔥 ALARM RECEIVED:", data)

    const audio = document.getElementById("alarm-sound")

    if (!audio) {
      console.error("No audio element found")
      return
    }

    audio.currentTime = 0
    audio.loop = false

    audio.play()
      .then(() => console.log("🔊 Playing alarm"))
      .catch(error => console.error("Couldn't play:", error))
  }
})

window.stopAlarm = stopAlarm
