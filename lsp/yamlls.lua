return {
  settings = {
    yaml = {
      telemetry = { enabled = false },
      format = {
        enable = true,
        bracketSpacing = true,
      },
      keyOrdering = false,
      customTags = {
        "!Cidr sequence",
        "!Equals sequence",
        "!FindInMap sequence",
        "!GetAZs",
        "!GetAtt",
        "!ImportValue",
        "!Join sequence",
        "!Ref sequence",
        "!Ref",
        "!Select sequence",
        "!Split sequence",
        "!Sub",
        "!reference sequence",
        "!If sequence",
      }
    }
  }
}
