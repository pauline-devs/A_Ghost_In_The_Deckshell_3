use_bpm 152
use_debug false

melody = (ring :g4, :f4, :g4, :bb4, :g4, :f4, :d4, :bb3)
melody2 = (ring :bb4, :g4, :f4, :g4, :f4, :d4, :bb3, :g3)

live_loop :intro_ambience do
  sample :ambi_soft_buzz, rate: 0.2, amp: 0.1
  sleep 8
end

live_loop :theremin_melody do
  melody.length.times do |i|
    note1 = melody[i]
    note2 = melody[(i+1) % melody.length]
    
    use_synth :hollow
    with_fx :reverb, room: 1, mix: 0.9 do
      with_fx :echo, phase: 0.5, mix: 0.4 do
        with_fx :ixi_techno, phase: 0.5, mix: 0.4 do
          n = play note1,
            amp: 0.5,
            attack: 0.5,
            sustain: 0.8,
            release: 1.0,
            note_slide: 0.8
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
    use_synth :pretty_bell
    with_fx :reverb, room: 1, mix: 0.6 do
      with_fx :echo, phase: 0.75, mix: 0.3 do
        play note, amp: 0.12, release: 1.5
      end
    end
    sleep 1
  end
end

live_loop :twigs_transformed, sync: :theremin_melody do
  sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka8_Current.wav",
    start: [0.1, 0.15].choose,
    finish: [0.6, 0.8].choose,
    rate: [0.4, 0.6, 0.8].choose,
    amp: 1,
    pan: rrand(-0.3, 0.3)
  
  sleep [12, 16].choose
end

live_loop :distant_field, sync: :theremin_melody do
  sample choose([:ambi_sauna, :ambi_glass_hum, :ambi_soft_buzz]), rate: 0.3 + rrand(-0.05, 0.05), amp: 0.07, pan: rrand(-0.4, 0.4)
  sleep 16
end
