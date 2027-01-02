using Plots
const PlotsBase = Plots.PlotsBase  #hide
unicodeplots()
import FileIO, FreeType  #hide
PlotsBase.reset_defaults()  #hide
using StableRNGs  #hide
rng = StableRNG(1234)  #hide
nothing  #hide

p = plot([sin, cos], zeros(0), leg = false, xlims = (0, 2π), ylims = (-1, 1))
anim = @animate(for x = range(0, stop = 2π, length = 20)
            push!(p, x, Float64[sin(x), cos(x)])
        end)
animate(anim)  #hide

# This file was generated using Literate.jl, https://github.com/fredrikekre/Literate.jl
