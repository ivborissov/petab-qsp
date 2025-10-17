using PEtab

model_name = "one_compartment_pkpd"
path_yaml = joinpath(@__DIR__, "./petab_one_compartment_pkpd/", "$model_name.yaml")
petab_model = PEtabModel(path_yaml)
petab_problem = PEtabODEProblem(petab_model)
