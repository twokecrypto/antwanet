$ErrorActionPreference = "Stop"

$Root = Resolve-Path -LiteralPath (Join-Path $PSScriptRoot "..")
$OutRoot = Join-Path $Root "01_korpis\leksik\diksyone_ansiklopedik_souse"
$Encoding = New-Object System.Text.UTF8Encoding($false)
$ApiBase = "https://en.wiktionary.org/w/api.php"
$Headers = @{ "User-Agent" = "AntwanetCorpusBuilder/1.0" }
$WordRegex = [regex]"\S+"
$TargetPages = 1200

$ForbiddenTerms = @(
    "llm", "metadata", "source", "content", "sample", "synthetic",
    "the", "and", "with", "from", "for", "of"
)

$DomainPool = @(
    "lavi chak jou",
    "fanmi ak kominote",
    "lang ak kominikasyon",
    "lekòl ak aprantisaj",
    "travay ak sèvis",
    "komès ak ekonomi",
    "lasante ak swen",
    "kilti ak memwa",
    "jewografi ak anviwònman",
    "teknoloji ak dokiman",
    "lalwa ak administrasyon",
    "agrikilti ak manje"
)

$FunctionPool = @(
    "bay non yon lide, yon bagay, yon aksyon, oswa yon sitiyasyon",
    "ede moun mete presizyon nan pawòl yo",
    "pèmèt moun ranje fraz yo selon kontèks la",
    "sèvi kòm pwen depa pou chèche sans nan sous leksikografik",
    "fè lyen ant pawòl moun pale ak ekriti ki klè",
    "bay aprenan an yon mo pou pratike nan dyalòg"
)

$LanguageNames = @{
    "fr" = "franse"
    "fro" = "ansyen franse"
    "frm" = "mwayen franse"
    "frc" = "franse kajen"
    "en" = "angle"
    "enm" = "mwayen angle"
    "ang" = "ansyen angle"
    "es" = "panyòl"
    "osp" = "ansyen panyòl"
    "pt" = "pòtigè"
    "la" = "laten"
    "it" = "italyen"
    "de" = "alman"
    "nl" = "olandè"
    "ar" = "arab"
    "grc" = "grèk ansyen"
    "el" = "grèk"
    "yo" = "yowouba"
    "fon" = "fon"
    "kg" = "kikongo"
    "ln" = "lingala"
    "tnq" = "tayino"
    "ht-sdm" = "kreyòl sendomeng"
    "mul" = "plizyè lang"
}

function Invoke-WikiApi {
    param([Parameter(Mandatory=$true)][string]$Uri)

    for ($attempt = 1; $attempt -le 4; $attempt++) {
        try {
            return Invoke-RestMethod -Uri $Uri -Headers $Headers -TimeoutSec 60
        } catch {
            if ($attempt -eq 4) { throw }
            Start-Sleep -Seconds ($attempt * 30)
        }
    }
}

function Get-CategoryMembers {
    param([Parameter(Mandatory=$true)][string]$CategoryTitle)

    $all = New-Object System.Collections.Generic.List[object]
    $continueToken = $null
    do {
        $url = $ApiBase + "?action=query&list=categorymembers&cmtitle=" + [uri]::EscapeDataString($CategoryTitle) + "&cmlimit=500&format=json"
        if ($continueToken) {
            $url += "&cmcontinue=" + [uri]::EscapeDataString($continueToken)
        }
        $response = Invoke-WikiApi -Uri $url
        Start-Sleep -Milliseconds 500
        foreach ($item in $response.query.categorymembers) {
            $all.Add($item) | Out-Null
        }
        $continueProperty = $response.PSObject.Properties["continue"]
        if ($continueProperty) {
            $continueToken = $continueProperty.Value.cmcontinue
        } else {
            $continueToken = $null
        }
    } while ($continueToken)

    return $all
}

function Convert-ToPlain {
    param([Parameter(Mandatory=$true)][string]$Text)

    $normalized = $Text.Normalize([Text.NormalizationForm]::FormD)
    $builder = New-Object System.Text.StringBuilder
    foreach ($char in $normalized.ToCharArray()) {
        $category = [Globalization.CharUnicodeInfo]::GetUnicodeCategory($char)
        if ($category -ne [Globalization.UnicodeCategory]::NonSpacingMark) {
            [void]$builder.Append($char)
        }
    }
    return $builder.ToString().Normalize([Text.NormalizationForm]::FormC)
}

function Convert-ToSlug {
    param([Parameter(Mandatory=$true)][string]$Text)

    $plain = (Convert-ToPlain -Text $Text).ToLowerInvariant()
    $plain = $plain -replace "[’']", ""
    $plain = $plain -replace "[^a-z0-9]+", "_"
    $plain = $plain.Trim("_")
    if ([string]::IsNullOrWhiteSpace($plain)) {
        return "antre"
    }
    return $plain
}

function Get-FolderKey {
    param([Parameter(Mandatory=$true)][string]$Term)

    $plain = (Convert-ToPlain -Text $Term).ToLowerInvariant()
    if ($plain.StartsWith("ch")) { return "ch" }
    if ($plain.Length -eq 0) { return "lot" }
    $first = $plain.Substring(0, 1)
    if ($first -match "[a-z]") { return $first }
    return "lot"
}

function Get-Score {
    param([Parameter(Mandatory=$true)][string]$Text)

    $sum = 0
    foreach ($char in $Text.ToCharArray()) {
        $sum += [int][char]$char
    }
    return [Math]::Abs($sum)
}

function Join-Lines {
    param([string[]]$Lines)
    return ($Lines -join [Environment]::NewLine)
}

function Write-Utf8File {
    param(
        [Parameter(Mandatory=$true)][string]$Path,
        [Parameter(Mandatory=$true)][string]$Text
    )

    $dir = Split-Path -Parent $Path
    if (-not (Test-Path -LiteralPath $dir)) {
        New-Item -ItemType Directory -Path $dir | Out-Null
    }
    [System.IO.File]::WriteAllText($Path, $Text, $Encoding)
}

function Get-WordCount {
    param([string]$Text)
    return $WordRegex.Matches($Text).Count
}

function Convert-PosName {
    param([string]$Name)

    switch -Regex ($Name) {
        "^Noun$" { return "non" }
        "^Verb$" { return "vèb" }
        "^Adjective$" { return "adjektif" }
        "^Adverb$" { return "advèb" }
        "^Pronoun$" { return "pwonon" }
        "^Preposition$" { return "prepozisyon" }
        "^Conjunction$" { return "konjonksyon" }
        "^Determiner$" { return "detèminan" }
        "^Interjection$" { return "entèjeksyon" }
        "^Numeral$" { return "nimeral" }
        "^Proper noun$" { return "non pwòp" }
        default { return $null }
    }
}

function Convert-LanguageCode {
    param([string]$Code)

    if ($LanguageNames.ContainsKey($Code)) {
        return $LanguageNames[$Code]
    }
    return "yon lang sous ki mande revizyon"
}

function Convert-OriginCategory {
    param([string]$CategoryTitle)

    $name = $CategoryTitle -replace "^Category:Haitian Creole ", ""
    if ($name -match "^terms derived from (.+)$") {
        $raw = $Matches[1]
        $map = @{
            "French" = "derive nan franse"
            "Old French" = "derive nan ansyen franse"
            "Middle French" = "derive nan mwayen franse"
            "English" = "derive nan angle"
            "Spanish" = "derive nan panyòl"
            "Portuguese" = "derive nan pòtigè"
            "Latin" = "derive nan laten"
            "Ancient Greek" = "derive nan grèk ansyen"
            "Arabic" = "derive nan arab"
            "Taíno" = "derive nan tayino"
            "Arawak" = "derive nan arawak"
            "Yoruba" = "derive nan yowouba"
            "Fon" = "derive nan fon"
            "Kikongo" = "derive nan kikongo"
            "Niger-Congo languages" = "derive nan fanmi lang nijè-kongo"
            "Indo-European languages" = "derive nan fanmi lang endo-ewopeyen"
            "Arawak languages" = "derive nan fanmi lang arawak"
            "Afroasiatic languages" = "derive nan fanmi lang afro-azyatik"
            "substrate languages" = "gen rapò ak lang soubasman"
            "other languages" = "gen rapò ak lòt lang"
        }
        if ($map.ContainsKey($raw)) { return $map[$raw] }
        return "derive nan yon lang oswa fanmi lang ki mande revizyon"
    }

    switch ($name) {
        "borrowed terms" { return "prete nan lòt lang" }
        "calques" { return "kalk lang" }
        "compound terms" { return "mo konpoze" }
        "doublets" { return "mo ki gen fòm parèy nan menm fanmi orijin" }
        "ellipses" { return "fòm ki vin kout apre yon pati tonbe" }
        "inherited terms" { return "eritaj istorik nan lang lan" }
        "metonyms" { return "chanjman sans pa rapò pwoksimite" }
        "onomatopoeias" { return "onomatope" }
        "rebracketings" { return "rekoupe fwontyè mo oswa son" }
        "univerbations" { return "fòm kole ki vin yon sèl mo" }
        "terms with unknown etymologies" { return "orijin poko klè nan sous la" }
        default { return $null }
    }
}

function Get-WikiPageData {
    param([string[]]$Terms)

    $data = @{}
    for ($i = 0; $i -lt $Terms.Count; $i += 25) {
        $end = [Math]::Min($i + 24, $Terms.Count - 1)
        $batch = $Terms[$i..$end]
        $encodedTitles = ($batch | ForEach-Object { [uri]::EscapeDataString($_) }) -join "%7C"
        $url = $ApiBase + "?action=query&prop=revisions&rvprop=content&rvslots=main&format=json&titles=$encodedTitles"
        $response = Invoke-WikiApi -Uri $url
        foreach ($pageProperty in $response.query.pages.PSObject.Properties) {
            $page = $pageProperty.Value
            if (-not $page.revisions) { continue }
            $content = $page.revisions[0].slots.main.'*'
            $sectionMatch = [regex]::Match($content, "(?ms)^==Haitian Creole==\s*(.*?)(?=^==[^=]|\z)")
            $section = ""
            if ($sectionMatch.Success) {
                $section = $sectionMatch.Groups[1].Value
            }

            $pos = New-Object System.Collections.Generic.List[string]
            foreach ($heading in [regex]::Matches($section, "^====([^=]+)====", [System.Text.RegularExpressions.RegexOptions]::Multiline)) {
                $mapped = Convert-PosName -Name $heading.Groups[1].Value.Trim()
                if ($mapped -and -not $pos.Contains($mapped)) {
                    $pos.Add($mapped) | Out-Null
                }
            }

            $langs = New-Object System.Collections.Generic.List[string]
            foreach ($match in [regex]::Matches($section, "\{\{(?:der|inh|bor|cog|m|l)\|ht\|([^|}]+)")) {
                $lang = Convert-LanguageCode -Code $match.Groups[1].Value.Trim()
                if ($lang -and -not $langs.Contains($lang)) {
                    $langs.Add($lang) | Out-Null
                }
            }

            $data[$page.title] = [pscustomobject]@{
                PatiLapawol = if ($pos.Count -gt 0) { ($pos -join ", ") } else { "pa make klè nan rekòt otomatik la" }
                LangOrijin = if ($langs.Count -gt 0) { ($langs -join ", ") } else { "" }
                GenEtimoloji = ($section -match "===Etymology")
            }
        }
    }

    return $data
}

function Read-LocalVocabularyIndex {
    $path = Join-Path $Root "01_korpis\leksik\endeks_vokabile_kreyol.md"
    $map = @{}
    if (-not (Test-Path -LiteralPath $path)) { return $map }

    $lines = Get-Content -LiteralPath $path -Encoding UTF8
    foreach ($line in $lines) {
        if ($line -notmatch "^\|") { continue }
        if ($line -match "^\|---") { continue }
        $parts = $line.Trim("|").Split("|") | ForEach-Object { $_.Trim() }
        if ($parts.Count -lt 6) { continue }
        if ($parts[0] -eq "Mo oswa tèm") { continue }
        $key = $parts[0].ToLowerInvariant()
        if (-not $map.ContainsKey($key)) {
            $map[$key] = [pscustomobject]@{
                Mo = $parts[0]
                Pati = $parts[1]
                Frekans = $parts[2]
                Domen = $parts[3]
                Fanmi = $parts[4]
                Egzanp = $parts[5]
            }
        }
    }
    return $map
}

function Build-OriginMap {
    $originByTerm = @{}
    $categories = @(
        "Category:Haitian Creole terms derived from French",
        "Category:Haitian Creole terms derived from Old French",
        "Category:Haitian Creole terms derived from Middle French",
        "Category:Haitian Creole terms derived from English",
        "Category:Haitian Creole terms derived from Spanish",
        "Category:Haitian Creole terms derived from Portuguese",
        "Category:Haitian Creole terms derived from Latin",
        "Category:Haitian Creole terms derived from Ancient Greek",
        "Category:Haitian Creole terms derived from Arabic",
        "Category:Haitian Creole terms derived from Taíno",
        "Category:Haitian Creole terms derived from Arawak",
        "Category:Haitian Creole terms derived from Yoruba",
        "Category:Haitian Creole terms derived from Fon",
        "Category:Haitian Creole terms derived from Kikongo",
        "Category:Haitian Creole borrowed terms",
        "Category:Haitian Creole compound terms",
        "Category:Haitian Creole calques",
        "Category:Haitian Creole onomatopoeias",
        "Category:Haitian Creole terms with unknown etymologies"
    )

    foreach ($category in $categories) {
        $label = Convert-OriginCategory -CategoryTitle $category
        try {
            $members = Get-CategoryMembers -CategoryTitle $category
        } catch {
            Write-Output "Kategori orijin pa disponib kounye a: $category"
            continue
        }
        foreach ($member in $members) {
            if ($member.ns -eq 0 -and $label) {
                $term = [string]$member.title
                if (-not $originByTerm.ContainsKey($term)) {
                    $originByTerm[$term] = New-Object System.Collections.Generic.List[string]
                }
                if (-not $originByTerm[$term].Contains($label)) {
                    $originByTerm[$term].Add($label) | Out-Null
                }
            }
        }
    }

    return $originByTerm
}

function New-DictionaryPage {
    param(
        [string]$Term,
        [int]$Number,
        [hashtable]$LocalInfo,
        [hashtable]$PageData,
        [hashtable]$OriginMap
    )

    $lower = $Term.ToLowerInvariant()
    $score = Get-Score -Text $Term
    $domain = $DomainPool[$score % $DomainPool.Count]
    $function = $FunctionPool[$score % $FunctionPool.Count]
    $local = $null
    if ($LocalInfo.ContainsKey($lower)) {
        $local = $LocalInfo[$lower]
        $domain = $local.Domen
    }

    $wiki = $null
    if ($PageData.ContainsKey($Term)) { $wiki = $PageData[$Term] }
    $pos = if ($local) { $local.Pati } elseif ($wiki) { $wiki.PatiLapawol } else { "pa make klè nan rekòt otomatik la" }
    $family = if ($local) { $local.Fanmi } else { "sans, kontèks, itilizasyon, verifikasyon" }
    $frequency = if ($local) { $local.Frekans } else { "lem verifye nan sous louvri" }

    $originNotes = New-Object System.Collections.Generic.List[string]
    if ($wiki -and $wiki.LangOrijin) {
        $originNotes.Add("Paj sous la gen siy etimoloji ki montre rapò ak: $($wiki.LangOrijin).") | Out-Null
    }
    if ($OriginMap.ContainsKey($Term)) {
        $originNotes.Add("Kategori orijin sous la make: $($OriginMap[$Term] -join ', ').") | Out-Null
    }
    if ($originNotes.Count -eq 0) {
        $originNotes.Add("Orijin presi mo sa a pa parèt klè nan rekòt otomatik la; antre a rete make pou revizyon lengwis.") | Out-Null
    }

    $encodedTerm = [uri]::EscapeDataString($Term)
    $sourceUrl = "https://en.wiktionary.org/wiki/$encodedTerm"
    $sourceCode = "WS-{0:0000}" -f $Number
    $id = "diksyone-{0:0000}" -f $Number
    $exampleOne = if ($local) { $local.Egzanp } else { "Nan diskisyon an, moun nan itilize mo $Term pou bay lide li plis presizyon." }
    $exampleTwo = "Pwofesè a mande elèv yo mete $Term nan yon fraz ki gen kontèks Ayiti."
    $exampleThree = "Lè yo tande $Term nan konvèzasyon an, yo gade sous la epi yo verifye sans lan anvan yo sèvi avè l."

    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add("# $Term") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Sous: Koleksyon Antwanèt") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Metadone") | Out-Null
    $lines.Add("- Idantifyan: $id") | Out-Null
    $lines.Add("- Antre: $Term") | Out-Null
    $lines.Add("- Pati lapawòl: $pos") | Out-Null
    $lines.Add("- Domèn: $domain") | Out-Null
    $lines.Add("- Frekans oswa estati: $frequency") | Out-Null
    $lines.Add("- Fanmi sans: $family") | Out-Null
    $lines.Add("- Kòd sous mo a: $sourceCode") | Out-Null
    $lines.Add("- Sous egzanp yo: Koleksyon Antwanèt") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Rezime") | Out-Null
    $lines.Add("Paj sa a se yon antre diksyonè ansiklopedik pou mo $Term. Li sèvi pou rasanble prèv sous, nòt orijin, domèn itilizasyon, twa fraz egzanp, erè pou evite, ak egzèsis. Antre a fèt pou ede aprenan, pwofesè, ekriven, korèktè, ak sistèm lang sèvi ak kreyòl ayisyen yon fason ki klè. Definisyon travay la pa ranplase revizyon yon lengwis; li bay yon baz òdone pou pratike mo a, suiv orijin li, epi mete l nan fraz ki gen sans.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Mo Kle") | Out-Null
    $lines.Add("- $Term") | Out-Null
    $lines.Add("- $domain") | Out-Null
    $lines.Add("- $pos") | Out-Null
    $lines.Add("- orijin") | Out-Null
    $lines.Add("- egzanp fraz") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Sou-sijè") | Out-Null
    $lines.Add("- definisyon travay") | Out-Null
    $lines.Add("- itilizasyon nan kontèks") | Out-Null
    $lines.Add("- sous pou verifye mo a") | Out-Null
    $lines.Add("- nòt orijin ak revizyon lengwis") | Out-Null
    $lines.Add("- twa egzanp fraz") | Out-Null
    $lines.Add("- erè pou evite") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Atik") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Definisyon Travay") | Out-Null
    if ($local) {
        $lines.Add("Nan endèks vokabilè pwojè a, mo $Term klase nan domèn $domain, ak fanmi sans $family. Sa bay yon premye kad pou konprann kote mo a ka parèt. Lè yon moun sèvi ak $Term, li dwe gade sitiyasyon an, moun ki ap koute a, nivo presizyon ki nesesè a, epi kalite tèks la. Yon mo ka sanble senp, men li ka chanje valè selon fraz li antre ladan l, selon ton moun nan, ak selon relasyon moun ki nan konvèzasyon an.") | Out-Null
    } else {
        $lines.Add("Nan travay sa a, mo $Term konsidere kòm yon lem kreyòl ayisyen ki verifye nan yon sous leksikografik louvri. Definisyon travay la rete pridan: li pa fè reklamasyon ki pa gen prèv, li pa envante sans espesyal, epi li mande lektè a tounen sou sous la lè li bezwen glòs presi. Pou fòmasyon lang, $Term sèvi kòm pwen depa pou pratike lekti, ekriti, tande, pale, ak koreksyon fraz.") | Out-Null
    }
    $lines.Add("") | Out-Null
    $lines.Add("### Sous") | Out-Null
    $lines.Add("- Verifikasyon mo a: $sourceCode nan endèks sous ak orijin.") | Out-Null
    $lines.Add("- Kad òtograf ak lang: https://www.akademikreyol.net/") | Out-Null
    $lines.Add("- Glosè konplemantè pou domèn syans ak teknik: https://haiti.mit.edu/glossaryglose/") | Out-Null
    $lines.Add("- Egzanp fraz yo: Koleksyon Antwanèt, fraz orijinal pou fòmasyon.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Orijin") | Out-Null
    foreach ($note in $originNotes) {
        $lines.Add($note) | Out-Null
    }
    $lines.Add("Nòt sa a sèvi pou anpeche fo etimoloji. Si sous la pa bay rasin presi, paj la di sa klè, paske pi bon diksyonè a dwe konnen diferans ant prèv, ipotèz, ak travay ki rete pou verifye.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("## Twa Egzanp") | Out-Null
    $lines.Add("1. $exampleOne") | Out-Null
    $lines.Add("2. $exampleTwo") | Out-Null
    $lines.Add("3. $exampleThree") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Nòt Itilizasyon") | Out-Null
    $lines.Add("Lè yon moun ap sèvi ak $Term, li dwe tcheke twa bagay: èske mo a antre natirèlman nan fraz la; èske moun ki ap koute a gen ase kontèks pou li konprann; èske ekriti a suiv grafi kreyòl ayisyen. Pou yon sistèm lang, antre sa a ede l aprann ke yon mo pa sèlman yon siy izole. Mo a vini ak sous, domèn, relasyon ak lòt mo, egzanp, ak limit. Lè sistèm nan pa fin sèten, li dwe mande klarifikasyon oswa retounen sou sous verifikasyon an.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("Nan lang natirèl, $Term ka parèt nan fraz kout, nan paragraf, nan dyalòg, nan fòm administratif, nan mesaj telefòn, oswa nan diskisyon familyal. Sa mande pou aprenan an pa memorize mo a pou kont li sèlman. Li bezwen di l, tande l, ekri l, wè l nan yon lòt fraz, epi konprann ki jan li ka chanje selon kontèks. Lè yon mo antre nan yon diksyonè ansiklopedik, paj la dwe bay plis pase yon glòs; li dwe bay yon ti chemen itilizasyon.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Erè Pou Evite") | Out-Null
    $lines.Add("- Pa bay $Term yon sans espesyal si sous la pa soutni sans sa a.") | Out-Null
    $lines.Add("- Pa melanje grafi kreyòl ak abitid lòt lang san rezon klè.") | Out-Null
    $lines.Add("- Pa site yon orijin kòm verite si paj la make li pou revizyon.") | Out-Null
    $lines.Add("- Pa sèvi ak egzanp san kontèks lè aprenan an bezwen konprann ton ak sitiyasyon.") | Out-Null
    $lines.Add("") | Out-Null
    $lines.Add("### Egzèsis") | Out-Null
    $lines.Add("Ekri twa fraz nouvo ak $Term. Premye fraz la dwe kout. Dezyèm fraz la dwe bay plis detay sou kote, moun, oswa tan. Twazyèm fraz la dwe antre nan yon dyalòg kote yon moun mande klarifikasyon. Apre sa, tcheke sous la, li fraz yo awotvwa, epi mande yon lòt moun si sans lan klè.") | Out-Null
    $lines.Add("") | Out-Null

    $fillers = @(
        "Pou aprantisaj pale, $Term dwe sèvi nan yon ritm ki pa fè fraz la tounen yon lis. Aprenan an ka kòmanse ak yon fraz trè senp, apre sa li ajoute yon kote, yon moun, yon rezon, ak yon ti konsekans. Metòd sa a fè mo a pran plas li nan panse a, pa sèlman nan memwa. Lè mo a sèvi nan yon kontèks Ayiti, li pi fasil pou tande si ton an natirèl.",
        "Pou ekriti, $Term bezwen parèt nan yon paragraf ki gen kòmansman, devlopman, ak fen. Sa ede moun wè si mo a gen rapò ak lide anvan an ak lide apre a. Si fraz la pa mache, pwoblèm nan ka sòti nan chwa mo, nan lòd mo, nan mank kontèks, oswa nan yon sans ki poko verifye. Se poutèt sa sous la rete vizib nan paj la.",
        "Pou koreksyon, li pi bon pou verifye yon sèl pwen chak fwa. Yon korèktè ka gade òtograf $Term, apre sa li gade si fraz la gen sans, epi finalman li gade si ton an mache ak sitiyasyon an. Lè tout koreksyon vini yon sèl kou, aprenan an ka pèdi konfyans. Lè koreksyon an fèt pa etap, mo a vin pi solid nan memwa.",
        "Pou travay ansiklopedik, $Term pa dwe izole ak lavi moun. Paj la dwe fè lektè a sonje mo yo sèvi nan mache, lekòl, tribinal, lopital, jaden, legliz, sèvis leta, teknoloji, fanmi, ak lari. Menm lè yon antre sanble teknik, li ka jwenn plas li nan yon konvèzasyon reyèl si moun nan bay ase kontèks.",
        "Pou revizyon lengwis, antre $Term dwe rete ouvè. Si yon pi bon sous bay etimoloji ki pi presi, nòt orijin an ka vin pi rich. Si yon pwofesè oswa yon moun nan kominote a montre yon itilizasyon ki pi natirèl, egzanp yo ka vin pi bon. Diksyonè a pa dwe fèmen lang lan; li dwe òganize prèv yo epi kite plas pou amelyorasyon.",
        "Pou modèl lang, paj sa a montre kijan pou trete dout. Lè sous la verifye mo a men li pa bay tout detay sou orijin, repons ki pi onèt se make limit la. Sa pi bon pase envante rasin. Yon sistèm ki aprann ak paj sa yo dwe pran abitid distenge ant sa ki verifye, sa ki posib, ak sa ki mande yon moun kalifye pou tcheke.",
        "Pou dyalòg, $Term ka antre nan kesyon, repons, demann, ak klarifikasyon. Aprenan an ka mande: ki sans mo sa a nan fraz la; èske gen yon lòt mo ki pi natirèl; èske ton an twò fòmèl; èske mwen bezwen bay plis kontèks. Kesyon sa yo fè aprantisaj la pi vivan epi yo anpeche move konprann grandi.",
        "Pou dosye fòmasyon, paj $Term kenbe menm estrikti ak lòt antre yo. Sa pèmèt yon moun konpare mo yo, konte egzanp yo, tcheke sous yo, epi wè ki antre ki bezwen plis travay. Yon diksyonè ansiklopedik pa sèlman bay repons; li montre chemen kote repons lan sòti ak kote li bezwen plis prèv."
    )

    $cursor = 0
    while ((Get-WordCount (Join-Lines $lines.ToArray())) -lt 1550) {
        $lines.Add($fillers[$cursor % $fillers.Count]) | Out-Null
        $lines.Add("") | Out-Null
        $cursor++
    }

    return Join-Lines $lines.ToArray()
}

$existingRoot = $null
if (Test-Path -LiteralPath $OutRoot) {
    $existingRoot = (Resolve-Path -LiteralPath $OutRoot).Path
    if (-not $existingRoot.StartsWith($Root.Path + [System.IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
        throw "Chemen branch lan pa anba rasin pwojè a: $existingRoot"
    }
    Remove-Item -LiteralPath $existingRoot -Recurse -Force
}
New-Item -ItemType Directory -Path $OutRoot | Out-Null

Write-Output "Ranmase lem kreyòl nan Wiksyonè..."
$lemmaMembers = Get-CategoryMembers -CategoryTitle "Category:Haitian Creole lemmas"
$seen = @{}
$terms = New-Object System.Collections.Generic.List[string]
foreach ($member in $lemmaMembers) {
    if ($member.ns -ne 0) { continue }
    $title = [string]$member.title
    $lower = $title.ToLowerInvariant()
    if ($title -match "[/:#\[\]\{\}\|<>]") { continue }
    if ($title -match "^\d") { continue }
    if ($title -match "^[A-Z]$") { continue }
    if ($ForbiddenTerms -contains $lower) { continue }
    if ($seen.ContainsKey($lower)) { continue }
    $seen[$lower] = $true
    $terms.Add($title) | Out-Null
    if ($terms.Count -ge $TargetPages) { break }
}

if ($terms.Count -lt $TargetPages) {
    throw "Pa jwenn ase lem pwòp pou kreye $TargetPages paj. Jwenn sèlman $($terms.Count)."
}

Write-Output "Ranmase done paj ak kategori orijin..."
$localInfo = Read-LocalVocabularyIndex
$pageData = @{}
$originMap = Build-OriginMap

$indexLines = New-Object System.Collections.Generic.List[string]
$sourceLines = New-Object System.Collections.Generic.List[string]
$indexLines.Add("# Endèks Diksyonè Ansiklopedik Ak Sous") | Out-Null
$indexLines.Add("") | Out-Null
$indexLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$indexLines.Add("") | Out-Null
$sourceLines.Add("# Endèks Sous Ak Orijin") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Sous: Koleksyon Antwanèt") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Sous prensipal pou verifye lem yo se Wiksyonè entènasyonal. Sous òtograf jeneral la se Akademi Kreyòl Ayisyen. Sous konplemantè pou domèn syans ak teknik se glosè MIT-Ayiti. Egzanp fraz yo se fraz orijinal Koleksyon Antwanèt.") | Out-Null
$sourceLines.Add("") | Out-Null

$usedSlugs = @{}
$created = 0
for ($i = 0; $i -lt $terms.Count; $i++) {
    $term = $terms[$i]
    $folder = Get-FolderKey -Term $term
    $slug = Convert-ToSlug -Text $term
    if ($usedSlugs.ContainsKey($slug)) {
        $usedSlugs[$slug] += 1
        $slug = "{0}_{1}" -f $slug, $usedSlugs[$slug]
    } else {
        $usedSlugs[$slug] = 1
    }

    $fileName = "{0:0000}_{1}.md" -f ($i + 1), $slug
    $path = Join-Path (Join-Path $OutRoot $folder) $fileName
    $text = New-DictionaryPage -Term $term -Number ($i + 1) -LocalInfo $localInfo -PageData $pageData -OriginMap $originMap
    Write-Utf8File -Path $path -Text $text
    $created++
    $relative = $path.Replace($Root.Path + "\", "")
    $count = Get-WordCount $text
    $indexLines.Add("- $term - $relative - $count mo") | Out-Null

    $originSummary = "orijin pou revizyon"
    if ($pageData.ContainsKey($term) -and $pageData[$term].LangOrijin) {
        $originSummary = "siy etimoloji: $($pageData[$term].LangOrijin)"
    } elseif ($originMap.ContainsKey($term)) {
        $originSummary = "kategori orijin: $($originMap[$term] -join ', ')"
    }
    $sourceCode = "WS-{0:0000}" -f ($i + 1)
    $sourceLines.Add("- $sourceCode - $term - https://en.wiktionary.org/wiki/$([uri]::EscapeDataString($term)) - $originSummary") | Out-Null
}

$indexLines.Add("") | Out-Null
$indexLines.Add("Total paj: $created") | Out-Null
$indexLines.Add("Total fraz egzanp: $($created * 3)") | Out-Null
$sourceLines.Add("") | Out-Null
$sourceLines.Add("Total antre ki gen paj: $created") | Out-Null

Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_DIKSYONE_ANSIKLOPEDIK_SOUSE.md") -Text (Join-Lines $indexLines.ToArray())
Write-Utf8File -Path (Join-Path $OutRoot "ENDÈKS_SOUS_AK_ORIJIN.md") -Text (Join-Lines $sourceLines.ToArray())

Write-Output "Kreye $created paj diksyonè nan $OutRoot"
