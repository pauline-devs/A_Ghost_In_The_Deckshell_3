#Lyra Addon

use_bpm 152
use_synth :pretty_bell  # doux et cristallin

chords = [
  chord(:c3, :minor),
  chord(:ab3, :major7),
  chord(:ab3, :major),
  chord(:eb3, :major)
]

define :arp_chord do |ch|
  with_fx :reverb, mix: 0.7, room: 0.9 do
    with_fx :echo, mix: 0.3, phase: 0.375 do
      ch.each do |n|
        play n, release: 0.6, amp: 0.8, pan: rrand(-0.4, 0.4)
        sleep 0.25
      end
    end
  end
end

live_loop :lyre_twigs do
  chords.each do |chord|
    arp_chord(chord.shuffle.take(4))
    sleep 1.5
  end
end


live_loop :ambiance, sync: :lyre_twigs do
  with_fx :reverb, mix: 0.6 do
    with_fx :slicer, phase: 0.5, mix: 0.2 do
      sample :ambi_glass_hum, rate: 0.3, amp: 0.4
      sleep 8
    end
  end
end

live_loop :tabla_rhythm,sync: :ambiance do
  with_fx :reverb, mix: 0.4, room: 0.8 do
    with_fx :bitcrusher, mix: 0.4, room: 0.8 do
      sample :tabla_dhec, amp: 0.6, pan: 0.3
      sleep 1
      
      sample :tabla_na, amp: 0.5, pan: -0.3
      sleep 0.5
      
      sample :tabla_tin, amp: 0.4, pan: 0.2
      sleep 0.5
      
      sleep 1.05
      
      sample :tabla_dhec, amp: 0.6, pan: 0.3
      sleep 1
      
      
      sample :tabla_ge, amp: 0.5, pan: -0.2
      sleep 0.5
      
      
      sample :tabla_na, amp: 0.4, pan: 0.1
      sleep 0.5
    end
  end
end