///|
test "ecosystem catalog covers MoonSuite core, LunaNexus, cases, and foundations" {
  assert_eq(core_products().length(), 9)
  assert_eq(luna_products().length(), 8)
  assert_eq(case_products().length(), 10)
  assert_eq(products().length(), 27)
  assert_eq(foundations().length(), 14)
}

///|
test "key MoonSuite and LunaNexus routes resolve cleanly" {
  for
    slug in [
      "moonclaw", "moonbook", "moonfort", "moonos", "lunanexa", "lunaflux", "lunacake",
      "lunagrad", "lunachip", "moonrobo", "moonbird", "moonwatt",
    ] {
    assert_true(product_by_slug(slug) is Some(_))
  }
}

///|
test "unknown product routes remain explicit" {
  assert_true(product_by_slug("not-a-moon") is None)
}

///|
test "the evolution loop leaves a verified capability for the next cycle" {
  let steps = loop_steps()
  assert_eq(steps.length(), 5)
  assert_eq(steps[0].capability, "research_brief@v12")
  assert_eq(steps[2].capability, "research_brief@v13-rc1")
  assert_eq(steps[4].capability, "research_brief@v13")
  assert_eq(
    steps[4].evidence.get(En),
    "Next-cycle baseline: research_brief@v13",
  )
}

///|
test "the logo family maps both parent stacks and every product to stable SVG paths" {
  assert_eq(logo_path("suite"), "/logos/moonsuite.svg")
  assert_eq(logo_path("nexus"), "/logos/lunanexus.svg")
  for product in products() {
    assert_eq(logo_path(product.slug), "/logos/\{product.slug}.svg")
  }
}
