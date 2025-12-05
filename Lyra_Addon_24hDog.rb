# Lyra Addon _ "24h Dog"
use_bpm 152
use_synth :pluck

define :lyre_phrase do |notes, amp=1|
  with_fx :reverb, mix: 0.6, room: 0.8 do
    with_fx :echo, mix: 0.3, phase: 0.375 do
      notes.each do |n|
        play n, amp: amp, release: 1.5, pan: rrand(-0.3, 0.3)
        sleep rrand(0.25, 0.5)
      end
    end
  end
end

live_loop :lyre_melodie do
  # Gamme de Do mineur ou pentatonique
  scale_notes = scale(:c4, :minor_pentatonic, num_octaves: 2).shuffle
  lyre_phrase(scale_notes.take(5), 0.8)
  sleep 2
end


live_loop :twigs_transformed, sync: :lyre_melodie do
  #Raspberry Pi, Mac, Linux
  sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka2_Current.wav",
    start: [0.05, 0.1, 0.2].choose,
    finish: [0.5, 0.7, 0.9].choose,
    rate: [0.5, 0.75, 1, 1.25].choose,
    amp: 1.75,
    pan: rrand(-0.6, 0.6)
  
  sleep [8, 12, 16].choose
end