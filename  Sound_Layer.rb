
use_bpm 152
#use_debug false

use_synth :pluck

define :lyre_note do |note, amp=0.5, rel=0.4|
  with_fx :reverb, room: 0.9, mix: 0.6 do
    with_fx :echo, phase: 0.375, mix: 0.3 do
      play note, amp: amp, release: rel
    end
  end
end

define :pad_note do |note, amp=0.3, rel=1.5|
  use_synth :hollow
  with_fx :reverb, mix: 0.7, room: 1 do
    with_fx :echo, mix: 0.4, phase: 0.5 do
      play note, amp: amp, release: rel
    end
  end
end

melody = (ring :g4, :f4, :g4, :bb4, :g4, :f4, :d4, :bb3)
melody2 = (ring :bb4, :g4, :f4, :g4, :f4, :d4, :bb3, :g3)

set :start_main, false

live_loop :intro_ambience do
  unless get(:start_main)
    sample :ambi_soft_buzz, rate: 0.3, amp: 0.2
    sleep 8
  else
    stop
  end
end

live_loop :intro_drops do
  unless get(:start_main)
    use_synth :beep
    with_fx :reverb, room: 1, mix: 0.6 do
      with_fx :echo, phase: 0.25, mix: 0.4 do
        play melody.choose, release: 0.1, amp: 0.1, pan: rrand(-0.5, 0.5)
      end
    end
    sleep 1.5
  else
    stop
  end
end

live_loop :starter do
  sleep 16
  set :start_main, false
  stop
end

live_loop :floating_melody do
  if get(:start_main)
    melody.length.times do |i|
      lyre_note melody[i], 0.5, 0.3
      sleep 0.5
    end
  else
    sleep 1
  end
end

live_loop :floating_counter, sync: :floating_melody do
  if get(:start_main)
    melody2.length.times do |i|
      lyre_note melody2[i], 0.3, 0.25
      sleep 0.5
    end
  else
    sleep 1
  end
end


live_loop :gold_dust, sync: :floating_melody do
  if get(:start_main)
    use_synth :blade
    with_fx :ixi_techno, phase: 4, mix: 0.1 do
      play choose([:eb6, :g6, :bb5, :c6]), release: 0.3, amp: 0.1, pan: rrand(-0.6, 0.6)
    end
    sleep [2, 4].choose
  else
    sleep 1
  end
end


live_loop :shimmer, sync: :floating_melody do
  if get(:start_main)
    use_synth :pretty_bell
    with_fx :echo, phase: 0.375, mix: 0.5 do
      play choose([:c6, :g5, :bb5, :eb6]), release: 0.2, amp: 0.1, pan: rrand(-1, 1)
    end
    sleep [1.5, 3, 4.5].choose
  else
    sleep 1
  end
end

live_loop :twigs_transformed, sync: :floating_melody do
  if get(:start_main)
    with_fx :reverb, mix: 0.7, room: 0.9 do
      with_fx :echo, phase: 0.75, mix: 0.4 do
        with_fx :slicer, phase: [0.125, 0.25, 0.5].choose, mix: 0.3 do
          with_fx :krush, gain: 2, mix: 0.2 do
            with_fx :pitch_shift, pitch: [-5, -3, 0, 3, 5].choose, mix: 0.5 do
              sample sample_path,
                start: [0.05, 0.1, 0.2].choose,
                finish: [0.5, 0.7, 0.9].choose,
                rate: [0.5, 0.75, 1, 1.25].choose,
                amp: 0.3,
                pan: rrand(-0.6, 0.6)
            end
          end
        end
      end
    end
    sleep [8, 12, 16].choose
  else
    sleep 1
  end
end

##| live_loop :twigs_transformed, sync: :floating_melody do
##|   #Raspberry Pi, Mac, Linux
##|   sample "/Users/paulinerondeau/Desktop/nibibu track/samples-fka/fka4_Current.wav",
##|     start: [0.05, 0.1, 0.2].choose,
##|     finish: [0.5, 0.7, 0.9].choose,
##|     rate: [0.5, 0.75, 1, 1.25].choose,
##|     amp: 0.5,
##|     pan: rrand(-0.6, 0.6)

##|   sleep [8, 12, 16].choose
##| end