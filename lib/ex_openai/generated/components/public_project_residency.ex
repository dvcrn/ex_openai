defmodule ExOpenAI.Components.PublicProjectResidency do
  @moduledoc """
  Module for representing the OpenAI schema PublicProjectResidency.

  ## Type

  `:GLOBAL | :US_STORAGE_PROCESSING | :EU_STORAGE_PROCESSING | :JP_STORAGE | :KR_STORAGE | :CA_STORAGE | :SG_STORAGE | :IN_STORAGE | :AU_STORAGE | :GB_STORAGE | :AE_STORAGE | :AE_STORAGE_PROCESSING`

  ## Allowed Values

  `"GLOBAL"`, `"US_STORAGE_PROCESSING"`, `"EU_STORAGE_PROCESSING"`, `"JP_STORAGE"`, `"KR_STORAGE"`, `"CA_STORAGE"`, `"SG_STORAGE"`, `"IN_STORAGE"`, `"AU_STORAGE"`, `"GB_STORAGE"`, `"AE_STORAGE"`, `"AE_STORAGE_PROCESSING"`
  """
  @type t() ::
          ((((((((((:GLOBAL | :US_STORAGE_PROCESSING) | :EU_STORAGE_PROCESSING) | :JP_STORAGE)
                 | :KR_STORAGE)
                | :CA_STORAGE)
               | :SG_STORAGE)
              | :IN_STORAGE)
             | :AU_STORAGE)
            | :GB_STORAGE)
           | :AE_STORAGE)
          | :AE_STORAGE_PROCESSING
  @type input() ::
          (((((((((((:GLOBAL | :US_STORAGE_PROCESSING) | :EU_STORAGE_PROCESSING) | :JP_STORAGE)
                  | :KR_STORAGE)
                 | :CA_STORAGE)
                | :SG_STORAGE)
               | :IN_STORAGE)
              | :AU_STORAGE)
             | :GB_STORAGE)
            | :AE_STORAGE)
           | :AE_STORAGE_PROCESSING)
          | String.t()
end
