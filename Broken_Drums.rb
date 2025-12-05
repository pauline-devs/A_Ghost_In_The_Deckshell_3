use_bpm 78

# --- Texture cosmique sombre ---
with_fx :reverb, room: 0.9, mix: 0.6 do
  with_fx :slicer, phase: 4, invert_wave: 1, mix: 0.2 do
    live_loop :cosmic_void do
      play :e2, sustain: 4, release: 2, amp: 0.6, cutoff: 70
      sleep 4
    end
  end
end


# --- Broken drums: rythmes instables et glitchés ---
live_loop :broken_drums do
  sample :drum_heavy_kick, amp: 1.2, rate: [1, 0.9, 1.1].choose
  sleep [0.75, 0.5, 0.25, 1].choose
  
  sample :drum_snare_soft, amp: 0.8, rate: [-1, 1].choose
  sleep [0.25, 0.5, 0.75].choose
  
  if one_in(4)
    sample :glitch_perc1, amp: 0.6, rate: rrand(0.5, 1.5)
  end
end


# --- Pulsations destructurées ---
live_loop :fractured_beats do
  sync :broken_drums
  with_fx :echo, phase: 0.125, decay: 2, mix: 0.3 do
    play (scale :e3, :minor_pentatonic).choose,
      amp: 0.6, sustain: 0.1, release: 0.15, cutoff: rrand(80, 110)
  end
  sleep [0.25, 0.5, 0.125].choose
end


# --- Artefacts sonores : “dead connection” ---
live_loop :signal_decay do
  with_fx :distortion, distort: 0.4, mix: 0.5 do
    with_fx :hpf, cutoff: 90 do
      sample :elec_ping, rate: rrand(-1.5, 1.5), amp: 0.4
    end
  end
  sleep [1.5, 0.75, 2].choose
end

