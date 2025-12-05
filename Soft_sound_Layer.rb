use_bpm 152
use_debug false

melody = (ring :g4, :f4, :g4, :bb4, :g4, :f4, :d4, :bb3)
melody2 = (ring :bb4, :g4, :f4, :g4, :f4, :d4, :bb3, :g3)

live_loop :intro_ambience do
  sample :ambi_dark_woosh, rate: 0.25, amp: 0.18
  sleep 8
end

live_loop :theremin_melody do
  melody.length.times do |i|
    note1 = melody[i]
    note2 = melody[(i+1) % melody.length]
    
    use_synth :dark_ambience
    with_fx :reverb, room: 0.95, mix: 0.8 do
      with_fx :echo, phase: 0.5, mix: 0.4 do
        with_fx :krush, mix: 0.3, gain: 3 do
          n = play note1,
            amp: 0.6,
            attack: 0.4,
            sustain: 0.9,
            release: 1.2,
            note_slide: 0.9
          control n, note: note2
        end
      end
    end
    sleep 1
  end
end

live_loop :theremin_counter, sync: :theremin_melody do
  melody2.length.times do |i|
    note = melody2[i]
    use_synth :sine
    with_fx :reverb, room: 1, mix: 0.5 do
      with_fx :echo, phase: 0.7, mix: 0.3 do
        play note, amp: 0.12, release: 1.8
      end
    end
    sleep 1
  end
end

live_loop :twigs_transformed, sync: :theremin_melody do
  sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka2_Current.wav",
    start: [0.1, 0.15, 0.2].choose,
    finish: [0.5, 0.7].choose,
    rate: [0.4, 0.6].choose,
    amp: 0.3,
    pan: rrand(-0.8, 0.8)
  
  sleep [12, 16].choose
end

live_loop :twigs_transformed, sync: :theremin_melody do
  sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka4_Current.wav",
    start: 0.1,
    finish: 0.7,
    rate: 1,
    amp: 1.5,
    pan: 0
  
  sleep 12
end
