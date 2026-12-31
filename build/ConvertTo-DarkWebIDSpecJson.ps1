function ConvertTo-DarkWebIDSpecJson {
<#
.NOTES
    Copyright 1990-2027 Celerium

    NAME: ConvertTo-DarkWebIDSpecJson.ps1
    Type: PowerShell

        AUTHOR:  David Schulte
        DATE:    2026-12-30
        EMAIL:   celerium@Celerium.org

    TODO:

.SYNOPSIS
    Converts the upstream Dark Web ID API spec to JSON

.DESCRIPTION
    The ConvertTo-DarkWebIDSpecJson function converts the upstream Dark Web ID API spec to JSON text

    Dark Web ID does not publish the spec as a JSON file. It is a JavaScript object literal, the value of the
    spec property of 'new SwaggerUi({' in the doc.js file of the API viewer. The function finds that literal
    & reads it with its own tokenizer, the text is never executed (no Invoke-Expression)

    Supported syntax is double & single quoted strings with escapes, quoted & unquoted keys, numbers,
    true, false, null, objects, arrays, trailing commas, & line or block comments. Anything else, such as a
    function call, string concatenation, or a template string, throws with the position & a snippet.
    Duplicate keys in one object also throw

    The JSON is indented with 2 spaces, uses LF line endings, & ends with a new line. The order of the
    properties is kept, numbers are written as they are, & non ASCII characters are not escaped. The result
    is identical on Windows PowerShell 5.1 & PowerShell 7+

    Only these three normalisations are made to a converted spec:

        - swagger '1.0' is changed to '2.0', the content of the spec is Swagger 2.0
        - An empty info.title is changed to 'Dark Web ID'
        - The host 'secure.darkwebid.com' is added when the spec does not have a host

    Text that already is a JSON spec is returned as it is, only CRLF line endings are changed to LF

.PARAMETER Text
    The content of the doc.js file or of a JSON spec

.PARAMETER Source
    The url or path that the text comes from, it is used in error messages

.EXAMPLE
    . .\ConvertTo-DarkWebIDSpecJson.ps1
    ConvertTo-DarkWebIDSpecJson -Text (Get-Content -Path .\doc.js -Raw -Encoding UTF8) -Source .\doc.js

    Converts a local copy of doc.js to JSON text

.INPUTS
    N/A

.OUTPUTS
    System.String

.LINK
    https://celerium.org

#>

    [CmdletBinding()]
    [OutputType([string])]
    param (
        [Parameter(Mandatory = $true)]
        [AllowEmptyString()]
        [string]$Text,

        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$Source
    )

    #Region     [ Helper Functions ]

    function Get-SpecErrorText {
        # The message of a syntax error with its position & a snippet of the text
        param ([string]$Message, [int]$Position)

        $Before  = $Text.Substring(0, [Math]::Min($Position, $Text.Length))
        $Line    = $Before.Split("`n").Count
        $Column  = $Before.Length - $Before.LastIndexOf("`n")
        $Snippet = $Text.Substring($Before.Length, [Math]::Min(40, $Text.Length - $Before.Length)) -replace '\s+', ' '

        return "The spec from [ $Source ] can not be converted, $Message at position [ $Position ] (line [ $Line ], column [ $Column ]) near [ $Snippet ]"
    }

    function ConvertFrom-JsStringLiteral {
        # The value of a quoted JavaScript string
        param ([string]$Literal, [int]$Position)

        $Value = $Literal.Substring(1, $Literal.Length - 2)
        if ($Value.IndexOf('\') -lt 0) { return $Value }

        $Builder = [System.Text.StringBuilder]::new()
        $Last    = 0

        foreach ($Escape in [regex]::Matches($Value, '\\(u\{[0-9A-Fa-f]{1,6}\}|u[0-9A-Fa-f]{4}|x[0-9A-Fa-f]{2}|0(?![0-9])|[\s\S])')) {

            $null = $Builder.Append($Value, $Last, $Escape.Index - $Last)
            $Last = $Escape.Index + $Escape.Length
            $Code = $Escape.Groups[1].Value

            if ($Code.Length -gt 1) {
                $Number = [System.Convert]::ToInt32($Code.Substring(1).Trim('{', '}'), 16)
                if ($Code.StartsWith('u{')) { $null = $Builder.Append([char]::ConvertFromUtf32($Number)) }
                else { $null = $Builder.Append([char]$Number) }
            }
            elseif ($Code -cmatch '^[1-9ux]$') { throw (Get-SpecErrorText -Message "the string has an unsupported escape [ \$Code ]" -Position $Position) }
            elseif ($Code -ceq 'b') { $null = $Builder.Append([char]8) }
            elseif ($Code -ceq 't') { $null = $Builder.Append([char]9) }
            elseif ($Code -ceq 'n') { $null = $Builder.Append([char]10) }
            elseif ($Code -ceq 'v') { $null = $Builder.Append([char]11) }
            elseif ($Code -ceq 'f') { $null = $Builder.Append([char]12) }
            elseif ($Code -ceq 'r') { $null = $Builder.Append([char]13) }
            elseif ($Code -ceq '0') { $null = $Builder.Append([char]0) }
            elseif ($Code -cne "`n") { $null = $Builder.Append($Code) }     # A backslash before a new line continues the string

        }

        $null = $Builder.Append($Value, $Last, $Value.Length - $Last)

        return $Builder.ToString()
    }

    function ConvertTo-JsonStringLiteral {
        # ConvertTo-Json escapes different characters on each PowerShell edition, so strings are escaped here
        param ([string]$Value)

        if (-not $EscapePattern.IsMatch($Value)) { return '"' + $Value + '"' }

        $Builder = [System.Text.StringBuilder]::new('"')

        for ($Index = 0; $Index -lt $Value.Length; $Index++) {

            $Character = $Value[$Index]
            $Code      = [int]$Character

            if ($Code -eq 34) { $null = $Builder.Append('\"') }
            elseif ($Code -eq 92) { $null = $Builder.Append('\\') }
            elseif ($Code -eq 8) { $null = $Builder.Append('\b') }
            elseif ($Code -eq 9) { $null = $Builder.Append('\t') }
            elseif ($Code -eq 10) { $null = $Builder.Append('\n') }
            elseif ($Code -eq 12) { $null = $Builder.Append('\f') }
            elseif ($Code -eq 13) { $null = $Builder.Append('\r') }
            elseif ([char]::IsHighSurrogate($Character) -and $Index + 1 -lt $Value.Length -and [char]::IsLowSurrogate($Value[$Index + 1])) {
                $null = $Builder.Append($Character).Append($Value[$Index + 1])
                $Index++
            }
            elseif ($Code -lt 32 -or [char]::IsSurrogate($Character)) { $null = $Builder.AppendFormat('\u{0:x4}', $Code) }
            else { $null = $Builder.Append($Character) }

        }

        return $Builder.Append('"').ToString()
    }

    function Add-JsonText {
        # Writes an object or array with an indent of 2 spaces, every other value is already encoded
        param ($Node, [string]$Indent, [System.Text.StringBuilder]$Builder)

        $IsObject = $Node -is [System.Collections.IDictionary]
        $Open, $Close = if ($IsObject) { '{', '}' } else { '[', ']' }

        # get_Count() & get_Keys() are used because a key of the spec can have the same name as a property
        if ($Node.get_Count() -eq 0) { $null = $Builder.Append($Open + $Close); return }

        $ChildIndent = $Indent + '  '
        $Separator   = "`n"
        $null = $Builder.Append($Open)

        if ($IsObject) {
            foreach ($Entry in $Node.GetEnumerator()) {
                $Name = if ($EscapePattern.IsMatch($Entry.Key)) { ConvertTo-JsonStringLiteral -Value $Entry.Key } else { '"' + $Entry.Key + '"' }
                $null = $Builder.Append($Separator).Append($ChildIndent).Append($Name).Append(': ')
                if ($Entry.Value -is [string]) { $null = $Builder.Append($Entry.Value) }
                else { Add-JsonText -Node $Entry.Value -Indent $ChildIndent -Builder $Builder }
                $Separator = ",`n"
            }
        }
        else {
            foreach ($Item in $Node) {
                $null = $Builder.Append($Separator).Append($ChildIndent)
                if ($Item -is [string]) { $null = $Builder.Append($Item) }
                else { Add-JsonText -Node $Item -Indent $ChildIndent -Builder $Builder }
                $Separator = ",`n"
            }
        }

        $null = $Builder.Append("`n").Append($Indent).Append($Close)
    }

    #EndRegion  [ Helper Functions ]

    #Region     [ Input ]

    $Text    = $Text.TrimStart([char]0xFEFF) -replace "`r`n", "`n"
    $Trimmed = $Text.TrimStart()

    if ($Trimmed.StartsWith('<')) {
        throw "The spec from [ $Source ] is an HTML page (such as the Dark Web ID login page) & not a spec, use the doc.js file of the API viewer or a JSON spec"
    }

    if ($Trimmed.StartsWith('{') -or $Trimmed.StartsWith('[')) {
        try { $null = $Text | ConvertFrom-Json -ErrorAction Stop }
        catch { throw "The spec from [ $Source ] is not valid JSON - $($_.Exception.Message)" }
        return $Text
    }

    #EndRegion  [ Input ]

    #Region     [ Find the spec ]

    $Comment = '//[^\n]*|/\*[\s\S]*?\*/'
    $Strings = '"(?>[^"\\\n]+|\\[\s\S])*"|''(?>[^''\\\n]+|\\[\s\S])*'''

    $Start = [regex]::Match($Text, 'new\s+SwaggerUi\s*\(\s*(?=\{)')
    if (-not $Start.Success) { throw "The spec from [ $Source ] can not be converted, [ new SwaggerUi({ ] was not found" }

    # Walks the options of SwaggerUi until the spec property, strings & comments are skipped
    $SkipPattern = [regex]::new("\G(?:(?<Comment>$Comment)|(?<String>$Strings|``(?>[^``\\]+|\\[\s\S])*``)|(?<Open>[{\[(])|(?<Close>[}\])])|(?<Word>[A-Za-z_`$][A-Za-z0-9_`$]*)|(?<Other>[\s\S]))")
    $ColonPattern = [regex]::new("\G(?>\s+|$Comment)*:")

    $Position = $Start.Index + $Start.Length
    $Depth    = 0
    $Found    = $false

    do {

        $Match = $SkipPattern.Match($Text, $Position)
        if (-not $Match.Success) { break }
        $Position += $Match.Length

        if ($Match.Groups['Open'].Success) { $Depth++ }
        elseif ($Match.Groups['Close'].Success) { $Depth-- }
        elseif ($Depth -eq 1 -and ($Match.Value -ceq 'spec' -or $Match.Value -ceq '"spec"' -or $Match.Value -ceq "'spec'")) {
            $Colon = $ColonPattern.Match($Text, $Position)
            if ($Colon.Success) {
                $Position += $Colon.Length
                $Found = $true
            }
        }

    } while (-not $Found -and $Depth -gt 0)

    if (-not $Found) { throw "The spec from [ $Source ] can not be converted, the [ spec ] property of [ new SwaggerUi({ ] was not found" }

    #EndRegion  [ Find the spec ]

    #Region     [ Parse ]

    # White space & comments before a token are skipped by the pattern
    $TokenPattern  = [regex]::new("\G(?>\s+|$Comment)*(?:(?<String>$Strings)|(?<Number>-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?(?![A-Za-z0-9_`$.]))|(?<Word>[A-Za-z_`$][A-Za-z0-9_`$]*)|(?<Punctuation>[{}\[\]:,]))")
    $EscapePattern = [regex]::new('["\\\x00-\x1F\uD800-\uDFFF]')
    # A double quoted string that is already written as JSON, most strings of the spec are
    $PlainPattern  = [regex]::new('^"[^"\\\x00-\x1F\uD800-\uDFFF]*"$')

    $Stack = [System.Collections.Generic.Stack[object]]::new()
    $Root  = $null
    $Key   = $null
    $State = 'Value'    # Value, ValueOrEnd, KeyOrEnd, Colon, or CommaOrEnd

    while ($true) {

        $Match = $TokenPattern.Match($Text, $Position)
        if (-not $Match.Success) {
            $Message = if ($Position -ge $Text.Length) { 'the text ends before the spec is complete' } else { 'unsupported syntax' }
            throw (Get-SpecErrorText -Message $Message -Position $Position)
        }

        $Position     += $Match.Length
        $Token         = $Match.Value.Substring($Match.Value.Length - ($Match.Groups['String'].Length + $Match.Groups['Number'].Length + $Match.Groups['Word'].Length + $Match.Groups['Punctuation'].Length))
        $TokenPosition = $Position - $Token.Length
        $Unexpected = "unexpected [ $Token ]"

        if ($Match.Groups['Punctuation'].Success) {

            if ($Token -ceq '{' -or $Token -ceq '[') {

                if ($State -cne 'Value' -and $State -cne 'ValueOrEnd') { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }

                # Assigned in each branch, an if statement used as a value would unroll an empty collection
                if ($Token -ceq '{') { $Node = [System.Collections.Specialized.OrderedDictionary]::new([System.StringComparer]::Ordinal); $NextState = 'KeyOrEnd' }
                else { $Node = [System.Collections.Generic.List[object]]::new(); $NextState = 'ValueOrEnd' }

                if ($Stack.Count -eq 0) {
                    if ($Token -cne '{') { throw (Get-SpecErrorText -Message 'the spec is not an object' -Position $TokenPosition) }
                    $Root = $Node
                }
                elseif ($Stack.Peek() -is [System.Collections.IDictionary]) { $Stack.Peek().Add($Key, $Node) }
                else { $Stack.Peek().Add($Node) }

                $Stack.Push($Node)
                $State = $NextState

            }
            elseif ($Token -ceq ':') {
                if ($State -cne 'Colon') { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }
                $State = 'Value'
            }
            elseif ($Token -ceq ',') {
                if ($State -cne 'CommaOrEnd') { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }
                $State = if ($Stack.Peek() -is [System.Collections.IDictionary]) { 'KeyOrEnd' } else { 'ValueOrEnd' }
            }
            else {

                $IsObject = $Stack.Count -gt 0 -and $Stack.Peek() -is [System.Collections.IDictionary]
                $Expected = if ($IsObject) { '}' } else { ']' }
                $EndState = if ($IsObject) { 'KeyOrEnd' } else { 'ValueOrEnd' }

                if ($Stack.Count -eq 0 -or $Token -cne $Expected -or ($State -cne 'CommaOrEnd' -and $State -cne $EndState)) { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }

                $null = $Stack.Pop()
                if ($Stack.Count -eq 0) { break }
                $State = 'CommaOrEnd'

            }

        }
        elseif ($State -ceq 'KeyOrEnd') {

            if ($PlainPattern.IsMatch($Token)) { $Key = $Token.Substring(1, $Token.Length - 2) }
            elseif ($Match.Groups['String'].Success) { $Key = ConvertFrom-JsStringLiteral -Literal $Token -Position $TokenPosition }
            elseif ($Match.Groups['Word'].Success -or $Token -match '^[0-9]+$') { $Key = $Token }
            else { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }

            if ($Stack.Peek().Contains($Key)) { throw (Get-SpecErrorText -Message "duplicate key [ $Key ]" -Position $TokenPosition) }
            $State = 'Colon'

        }
        elseif ($Stack.Count -gt 0 -and ($State -ceq 'Value' -or $State -ceq 'ValueOrEnd')) {

            if ($PlainPattern.IsMatch($Token)) { $Value = $Token }
            elseif ($Match.Groups['String'].Success) { $Value = ConvertTo-JsonStringLiteral -Value (ConvertFrom-JsStringLiteral -Literal $Token -Position $TokenPosition) }
            elseif ($Match.Groups['Number'].Success -or $Token -ceq 'true' -or $Token -ceq 'false' -or $Token -ceq 'null') { $Value = $Token }
            else { throw (Get-SpecErrorText -Message "unsupported value [ $Token ]" -Position $TokenPosition) }

            if ($Stack.Peek() -is [System.Collections.IDictionary]) { $Stack.Peek().Add($Key, $Value) }
            else { $Stack.Peek().Add($Value) }
            $State = 'CommaOrEnd'

        }
        else { throw (Get-SpecErrorText -Message $Unexpected -Position $TokenPosition) }

    }

    # The literal must be the whole value of the spec property, such as not followed by a method call
    if (-not [regex]::new("\G(?>\s+|$Comment)*[,}]").Match($Text, $Position).Success) {
        throw (Get-SpecErrorText -Message 'unsupported syntax after the spec' -Position $Position)
    }

    #EndRegion  [ Parse ]

    #Region     [ Normalise ]

    # Every value is stored as its JSON text
    if ($Root.Contains('swagger') -and $Root['swagger'] -is [string] -and $Root['swagger'] -ceq '"1.0"') { $Root['swagger'] = '"2.0"' }

    if ($Root.Contains('info') -and $Root['info'] -is [System.Collections.IDictionary] -and $Root['info'].Contains('title')) {
        if ($Root['info']['title'] -is [string] -and $Root['info']['title'] -ceq '""') { $Root['info']['title'] = '"Dark Web ID"' }
    }

    if (-not $Root.Contains('host') -and -not $Root.Contains('openapi')) {
        # Placed after info, at the start when there is no info
        $Index = [System.Array]::IndexOf([object[]]@($Root.get_Keys()), 'info') + 1
        $Root.Insert($Index, 'host', '"secure.darkwebid.com"')
    }

    #EndRegion  [ Normalise ]

    $Json = [System.Text.StringBuilder]::new()
    Add-JsonText -Node $Root -Indent '' -Builder $Json

    return $Json.Append("`n").ToString()

}
