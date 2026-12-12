///|
fn logo_path(slug : String) -> String {
  match slug {
    "suite" => "/logos/moonsuite.svg"
    "nexus" => "/logos/lunanexus.svg"
    _ => "/logos/\{slug}.svg"
  }
}

///|
fn suite_logo(class_name : String) -> @rabbita.Html {
  img(
    class=class_name,
    src=logo_path("suite"),
    alt="MoonSuite emblem",
    attrs=@html.Attrs::build().width(40).height(40),
  )
}

///|
fn nexus_logo(class_name : String) -> @rabbita.Html {
  img(
    class=class_name,
    src=logo_path("nexus"),
    alt="LunaNexus emblem",
    attrs=@html.Attrs::build().width(40).height(40),
  )
}

///|
fn product_logo(product : Product, class_name : String) -> @rabbita.Html {
  img(
    class=class_name,
    src=logo_path(product.slug),
    alt="\{product.name} emblem",
    attrs=@html.Attrs::build().width(48).height(48),
  )
}
