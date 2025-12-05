use_bpm 152
use_debug false

melody = (ring :g4, :f4, :g4, :bb4, :g4, :f4, :d4, :bb3)
melody2 = (ring :bb4, :g4, :f4, :g4, :f4, :d4, :bb3, :g3)

live_loop :intro_ambience do
  sample :ambi_soft_buzz, rate: 0.3, amp: 0.15
  sleep 8
end

live_loop :theremin_melody do
  melody.length.times do |i|
    note1 = melody[i]
    note2 = melody[(i+1) % melody.length]
    
    use_synth :kalimba
    with_fx :reverb, room: 1, mix: 0.7 do
      with_fx :echo, phase: 0.375, mix: 0.3 do
        n = play note1,
          amp: 0.75,
          attack: 0.3,
          sustain: 0.7,
          release: 0.7,
          note_slide: 0.7
        control n, note: note2
      end
    end
    sleep 1
  end
end

live_loop :theremin_counter, sync: :theremin_melody do
  melody2.length.times do |i|
    note = melody2[i]
    use_synth :pluck
    with_fx :reverb, room: 0.8, mix: 0.5 do
      with_fx :echo, phase: 0.5, mix: 0.25 do
        play note, amp: 0.15, release: 1.2
      end
    end
    sleep 1
  end
end

live_loop :twigs_transformed, sync: :theremin_melody do
  sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka1_Current.wav",
    start: [0.05, 0.1, 0.2].choose,
    finish: [0.5, 0.7, 0.9].choose,
    rate: [0.5, 0.75, 1, 1.25].choose,
    amp: 0.25,
    pan: rrand(-0.6, 0.6)
  
  sleep [8, 12, 16].choose
end