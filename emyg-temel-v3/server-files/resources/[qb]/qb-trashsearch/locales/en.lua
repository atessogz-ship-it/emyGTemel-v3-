local Translations = {
    info = {
        search = 'Çöpleri ara',
    },
    error = {
        cooldown = 'Tekrar aramak için %{time} saniye beklemelisin',
        hasBeenSearched = "Bu çöp kutusu zaten aranmış!",
        nothingFound = "Hiçbir şey bulamadın!",
    },
    progressbar = {
        searching = "Çöpleri arıyor",
    },
    reward = {
        money = "%{amount}$ buldun",
    }
}


Lang = Locale:new({
    phrases = Translations,
    warnOnMissing = true
})