///|
#derive(Eq, Debug)
enum Lang {
  Zh
  En
}

///|
struct Bilingual {
  zh : String
  en : String
}

///|
fn bi(zh : String, en : String) -> Bilingual {
  { zh, en, }
}

///|
fn Bilingual::get(self : Bilingual, lang : Lang) -> String {
  match lang {
    Zh => self.zh
    En => self.en
  }
}

///|
#derive(Eq, Debug)
enum ProductKind {
  Core
  Luna
  Case
}

///|
#derive(Eq, Debug)
enum Stage {
  Open
  Alpha
  Building
}

///|
#derive(Eq, Debug)
enum CatalogTab {
  All
  CoreTab
  LunaTab
  WorldsTab
  FoundationsTab
}

///|
struct Product {
  slug : String
  name : String
  role : Bilingual
  kind : ProductKind
  stage : Stage
  github : String
  visual : String
  philosophy : Bilingual
  intro : Bilingual
  deep_dive : Bilingual
  opc : Bilingual
  strengths : Array[Bilingual]
  interfaces : Array[String]
  evidence : Bilingual
}

///|
struct FoundationItem {
  name : String
  role : Bilingual
  category : Bilingual
  github : String
}

///|
struct LoopStep {
  title : Bilingual
  copy : Bilingual
  state : Bilingual
  evidence : Bilingual
  capability : String
}

///|
#derive(Eq, Debug)
enum Theme {
  Dark
  Light
}

///|
struct Model {
  lang : Lang
  theme : Theme
  active_step : Int32
  active_tab : CatalogTab
  search_query : String
  active_arch : String
  menu_open : Bool
  path : String
}

///|
#derive(Debug)
enum Msg {
  ToggleLang
  ToggleTheme
  ToggleMenu
  CloseMenu
  SelectStep(Int32)
  SelectTab(CatalogTab)
  SearchCatalog(String)
  SelectArchNode(String)
}

///|
type Dispatch[A] = @rabbita.Emit[A]
