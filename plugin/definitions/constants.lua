return {
    debugMode = false, -- Click Interfaces item slots to spawn items on dev servers
    debugMatching = false, -- Log why the currently open teleport menu wasn't matched.
    debugForceMigrations = false, -- Rerun all migrations on reload; restore old test data to repeat a conversion.
    debugLanguage = nil, -- Override language selection, e.g. "German"; nil uses the client language.
    debugNativeLabels = nil, -- Simulate native labels; nil disables substitution

    maxWidth = 450,
    defaultShadowColor = 0x00000066,
    defaultShadowColorHovered = 0xFFFFFFCC,
}
