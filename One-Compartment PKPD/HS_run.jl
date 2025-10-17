using HetaSimulator, Plots

p = load_platform(".", rm_out=false)
m = models(p)[:nameless]

scn = Scenario(m, (0., 100.); parameters=[:dose => 5.0], saveat=0:1.0:100.0, events_save=(false,false))
s = sim(scn)

plot(s, vars=[:C])
plot(s, vars=[:PD])

dt = [5.0, 20.0, 50.0, 80.0, 100.0]
data_C = [s(t, :C) .+ 0.01randn() for t in dt]
data_PD = [s(t, :PD) + 0.01randn() for t in dt]
