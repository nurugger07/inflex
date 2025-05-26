defmodule Inflex.Pluralize do
  @moduledoc false

  @uncountable [
    "aircraft",
    "bellows",
    "bison",
    "deer",
    "equipment",
    "fish",
    "hovercraft",
    "information",
    "jeans",
    "means",
    "measles",
    "money",
    "moose",
    "news",
    "pants",
    "police",
    "rice",
    "series",
    "sheep",
    "spacecraft",
    "species",
    "swine",
    "tights",
    "tongs",
    "trousers"
  ]

  @irregular [
    {~s/(alumn|cact|fung|radi|stimul|syllab)i/, "i", "\\1us"},
    {~s/(alg|antenn|amoeb|larv|vertebr)ae/, "i", "\\1a"},
    {~s/^(gen)era$/, "i", "\\1us"},
    {~s/(pe)ople/, "i", "\\1rson"},
    {~s/^(zombie)s$/, "i", "\\1"},
    {~s/(g)eese/, "i", "\\1oose"},
    {~s/(criteri)a/, "i", "\\1on"},
    {~s/^(m)en$/, "i", "\\1an"},
    {~s/^(echo)es/, "i", "\\1"},
    {~s/^(hero)es/, "i", "\\1"},
    {~s/^(potato)es/, "i", "\\1"},
    {~s/^(tomato)es/, "i", "\\1"},
    {~s/^(t)eeth/, "i", "\\1ooth"},
    {~s/^(l)ice$/, "i", "\\1ouse"},
    {~s/^(addend|bacteri|curricul|dat|memorand|quant)a$/, "i", "\\1um"},
    {~s/^(di)ce/, "i", "\\1e"},
    {~s/^(f)eet/, "i", "\\1oot"},
    {~s/^(phenomen)a/, "i", "\\1on"}
  ]

  @plural_irregular [
    {~s/(alumn|cact|fung|radi|stimul|syllab)us/, "i", "\\1i"},
    {~s/(alg|antenn|amoeb|larv|vertebr)a/, "i", "\\1ae"},
    {~s/^(gen)us$/, "i", "\\1era"},
    {~s/(pe)rson$/, "i", "\\1ople"},
    {~s/^(zombie)s$/, "i", "\\1"},
    {~s/(g)oose$/, "i", "\\1eese"},
    {~s/(criteri)on/, "i", "\\1a"},
    {~s/^(men)$/, "i", "\\1"},
    {~s/^(women)/, "i", "\\1"},
    {~s/^(echo)$/, "i", "\\1es"},
    {~s/^(hero)$/, "i", "\\1es"},
    {~s/^(potato)/, "i", "\\1es"},
    {~s/^(tomato)/, "i", "\\1es"},
    {~s/^(t)ooth$/, "i", "\\1eeth"},
    {~s/^(l)ouse$/, "i", "\\1ice"},
    {~s/^(addend|bacteri|curricul|dat|memorand|quant)um$/, "i", "\\1a"},
    {~s/^(di)e$/, "i", "\\1ce"},
    {~s/^(f)oot$/, "i", "\\1eet"},
    {~s/^(phenomen)on/, "i", "\\1a"}
  ]

  @singular @irregular ++
              [
                {~s/(child)ren/, "i", "\\1"},
                {~s/(wo|sea)men$/, "i", "\\1man"},
                {~s/^(m|l)ice$/, "i", "\\1ouse"},
                {~s/(bus|canvas|status|alias)(es)?$/, "i", "\\1"},
                {~s/(ss)$/, "i", "\\1"},
                {~s/(database)s$/, "i", "\\1"},
                {~s/([ti])a$/, "i", "\\1um"},
                {~s/((a)naly|(b)a|(d)iagno|(p)arenthe|(p)rogno|(s)ynop|(t)he)(sis|ses)$/, "i",
                 "\\1sis"},
                {~s/(analy)(sis|ses)$/, "i", "\\1sis"},
                {~s/(octop|vir)i$/, "i", "\\1us"},
                {~s/(hive)s$/, "i", "\\1"},
                {~s/(tive)s$/, "i", "\\1"},
                {~s/(er)ves$/, "i", "\\1ve"},
                {~s/([lora])ves$/, "i", "\\1f"},
                {~s/([^f])ves$/, "i", "\\1fe"},
                {~s/([^aeiouy]|qu)ies$/, "i", "\\1y"},
                {~s/(m)ovies$/, "i", "\\1ovie"},
                {~s/(x|ch|ss|sh)es$/, "i", "\\1"},
                {~s/(shoe)s$/, "i", "\\1"},
                {~s/(o)es$/, "i", "\\1"},
                {~s/s$/, "i", ""}
              ]

  @plural @plural_irregular ++
            [
              {~s/(child)$/, "i", "\\1ren"},
              {~s/(m)an$/, "i", "\\1en"},
              {~s/(m|l)ouse/, "i", "\\1ice"},
              {~s/(database)s$/, "i", "\\1"},
              {~s/(quiz)$/, "i", "\\1zes"},
              {~s/^(ox)$/, "i", "\\1en"},
              {~s/(matr|vert|ind)ix|ex$/, "i", "\\1ices"},
              {~s/(x|ch|ss|sh)$/, "i", "\\1es"},
              {~s/([^aeiouy]|qu)y$/, "i", "\\1ies"},
              {~s/(hive)$/, "i", "\\1s"},
              {~s/(sc[au]rf)$/, "i", "\\1s"},
              {~s/(?:([^f])fe|((hoo)|([lra]))f)$/, "i", "\\2\\1ves"},
              {~s/sis$/, "i", "ses"},
              {~s/([ti])um$/, "i", "\\1a"},
              {~s/(buffal|tomat)o$/, "i", "\\1oes"},
              {~s/(octop|vir)us$/, "i", "\\1i"},
              {~s/(bus|alias|status|canvas)$/, "i", "\\1es"},
              {~s/(ax|test)is$/, "i", "\\1es"},
              {~s/s$/, "i", "s"},
              {~s/data$/, "i", "data"},
              {~s/$/, "i", "s"}
            ]

  @singular @irregular ++
              [
                {~s/(child)ren/, "i", "\\1"},
                {~s/(wo|sea)men$/, "i", "\\1man"},
                {~s/^(m|l)ice$/, "i", "\\1ouse"},
                {~s/(bus|canvas|status|alias)(es)?$/, "i", "\\1"},
                {~s/(ss)$/, "i", "\\1"},
                {~s/(database)s$/, "i", "\\1"},
                {~s/([ti])a$/, "i", "\\1um"},
                {~s/((a)naly|(b)a|(d)iagno|(p)arenthe|(p)rogno|(s)ynop|(t)he)(sis|ses)$/, "i",
                 "\\1sis"},
                {~s/(analy)(sis|ses)$/, "i", "\\1sis"},
                {~s/(octop|vir)i$/, "i", "\\1us"},
                {~s/(hive)s$/, "i", "\\1"},
                {~s/(tive)s$/, "i", "\\1"},
                {~s/(er)ves$/, "i", "\\1ve"},
                {~s/([lora])ves$/, "i", "\\1f"},
                {~s/([^f])ves$/, "i", "\\1fe"},
                {~s/([^aeiouy]|qu)ies$/, "i", "\\1y"},
                {~s/(m)ovies$/, "i", "\\1ovie"},
                {~s/(x|ch|ss|sh)es$/, "i", "\\1"},
                {~s/(shoe)s$/, "i", "\\1"},
                {~s/(o)es$/, "i", "\\1"},
                {~s/s$/, "i", ""}
              ]

  @plural @plural_irregular ++
            [
              {~s/(child)$/, "i", "\\1ren"},
              {~s/(m)an$/, "i", "\\1en"},
              {~s/(m|l)ouse/, "i", "\\1ice"},
              {~s/(database)s$/, "i", "\\1"},
              {~s/(quiz)$/, "i", "\\1zes"},
              {~s/^(ox)$/, "i", "\\1en"},
              {~s/(matr|vert|ind)ix|ex$/, "i", "\\1ices"},
              {~s/(x|ch|ss|sh)$/, "i", "\\1es"},
              {~s/([^aeiouy]|qu)y$/, "i", "\\1ies"},
              {~s/(hive)$/, "i", "\\1s"},
              {~s/(sc[au]rf)$/, "i", "\\1s"},
              {~s/(?:([^f])fe|((hoo)|([lra]))f)$/, "i", "\\2\\1ves"},
              {~s/sis$/, "i", "ses"},
              {~s/([ti])um$/, "i", "\\1a"},
              {~s/(buffal|tomat)o$/, "i", "\\1oes"},
              {~s/(octop|vir)us$/, "i", "\\1i"},
              {~s/(bus|alias|status|canvas)$/, "i", "\\1es"},
              {~s/(ax|test)is$/, "i", "\\1es"},
              {~s/s$/, "i", "s"},
              {~s/data$/, "i", "data"},
              {~s/$/, "i", "s"}
            ]

  defp compile_rules(rules) do
    Enum.map(rules, fn {pattern, opts, repl} ->
      {Regex.compile!(pattern, opts), repl}
    end)
  end

  def singularize(word) when is_atom(word) do
    @singular
    |> compile_rules()
    |> find_match(to_string(word))
  end

  def singularize(word) do
    @singular
    |> compile_rules()
    |> find_match(word)
  end

  def pluralize(word) when is_atom(word) do
    @plural
    |> compile_rules()
    |> find_match(to_string(word))
  end

  def pluralize(word) do
    @plural
    |> compile_rules()
    |> find_match(word)
  end

  def inflect(word, n) when n == 1, do: singularize(word)
  def inflect(word, n) when is_number(n), do: pluralize(word)

  defp find_match(set, word) do
    cond do
      uncountable?(word) -> word
      true -> replace_match(set, word)
    end
  end

  defp replace_match(set, word) do
    find_in_set(set, word) |> replace(word)
  end

  defp find_in_set(set, word) do
    Enum.find(set, fn {reg, _} -> Regex.match?(reg, word) end)
  end

  defp replace({regex, replacement}, word) do
    Regex.replace(regex, word, replacement)
  end

  defp replace(_, word), do: word

  defp uncountable?(word), do: Enum.member?(@uncountable, word)
end
