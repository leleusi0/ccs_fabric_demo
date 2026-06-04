[StagingDefinition = [Kind = "FastCopy"]]
section Section1;
shared #"CCS_2025_Synthetic_StarSchema xlsx (2)" = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true)
in
  #"Imported Excel workbook";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "dim_province_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared dim_province = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true),
  #"Navigation 4" = #"Imported Excel workbook"{[Item = "dim_province", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 4", {{"Column1", type text}, {"Column2", type text}, {"Column3", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"Population2025", Int64.Type}})
in
  #"Changed column type 1";
shared dim_cancer_type = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true),
  #"Navigation 4" = #"Imported Excel workbook"{[Item = "dim_cancer_type", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 4", {{"Column1", type text}, {"Column2", type text}, {"Column3", type text}, {"Column4", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true])
in
  #"Promoted headers";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "dim_sex_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared dim_sex = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true),
  #"Navigation 4" = #"Imported Excel workbook"{[Item = "dim_sex", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 4", {{"Column1", type text}, {"Column2", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true])
in
  #"Promoted headers";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "dim_age_group_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared dim_age_group = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true),
  #"Navigation 4" = #"Imported Excel workbook"{[Item = "dim_age_group", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 4", {{"Column1", type text}, {"Column3", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"SortOrder", Int64.Type}})
in
  #"Changed column type 1";
[DataDestinations = {[Definition = [Kind = "Reference", QueryName = "dim_date_DataDestination", IsNewTarget = true], Settings = [Kind = "Automatic", TypeSettings = [Kind = "Table"]]]}]
shared dim_date = let
  Source = Lakehouse.Contents(null),
  Navigation = Source{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  #"Navigation 1" = Navigation{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  #"Navigation 2" = #"Navigation 1"{[Id = "Files", ItemKind = "Folder"]}[Data],
  #"Navigation 3" = #"Navigation 2"{[Name = "CCS_2025_Synthetic_StarSchema.xlsx"]}[Content],
  #"Imported Excel workbook" = Excel.Workbook(#"Navigation 3", null, true),
  #"Navigation 4" = #"Imported Excel workbook"{[Item = "dim_date", Kind = "Sheet"]}[Data],
  #"Changed column type" = Table.TransformColumnTypes(#"Navigation 4", {{"Column1", type text}, {"Column3", type text}, {"Column5", type text}, {"Column7", type text}}),
  #"Removed top rows" = Table.Skip(#"Changed column type", 2),
  #"Promoted headers" = Table.PromoteHeaders(#"Removed top rows", [PromoteAllScalars = true]),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Promoted headers", {{"Date", type date}, {"Year", Int64.Type}, {"Month", Int64.Type}, {"Day", Int64.Type}})
in
  #"Changed column type 1";
shared dim_date_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "dim_date", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared dim_age_group_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "dim_age_group", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared dim_sex_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "dim_sex", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
shared dim_province_DataDestination = let
  Pattern = Lakehouse.Contents([CreateNavigationProperties = false, EnableFolding = false, HierarchicalNavigation = true, EnableVorder = true, OutputMetadataRefresh = true]),
  Navigation_1 = Pattern{[workspaceId = "6bc2f696-9422-4ad5-9150-d06b766f97ed"]}[Data],
  Navigation_2 = Navigation_1{[lakehouseId = "f971ffe3-6c31-4e88-99e5-8d0162531af4"]}[Data],
  Navigation_3 = Navigation_2{[Id = "dbo", ItemKind = "Schema"]}[Data],
  TableNavigation = Navigation_3{[Id = "dim_province", ItemKind = "Table"]}?[Data]?
in
  TableNavigation;
