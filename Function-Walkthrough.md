* **API_main.m:** Main function which calls the other function to create the OpenSCENARIO dynamics. _Inputs:_ name_ego (the name of the ego vehicle in Prescan), name_experiment (name of the Prescan experiment) and name_experiment_template (name .xosc file).  _Outputs:_ -.

* **delete_files:** Function which deletes old files of which do not have the OpenSCENARIO changes in them. _Inputs:_ folder_name (the name of newly created folder), name_experiment (name of the Prescan experiment) .  _Outputs:_ -.

* **initialize_actors:** Function which changes the initial positions of the actors in Prescan. _Inputs:_ models (Structure made from .pb file of the Prescan experiment), Struct_OpenSCENARIO (Structure made from .xosc file), Struct_pex (Structure made from .pex file of the Prescan experiment), name_ego (the name of the ego vehicle in Prescan).  _Outputs:_ Struct_OpenSCENARIO, Struct_pex , models.

