var oldNotification = []
var oldNotificationOpen = false

window.addEventListener('message', function (event) {
    switch (event.data.action) {
        case 'normal':
            Normal(event.data);
            break;
        case 'showOld':
            oldNotificationFunc(event.data);
            break;
        case 'yonel':
            for (let i = 0; i < 30; i++) {
                const data = oldNotification[i];
                if (data) {
                    if (data.bildirimId == parseInt(event.data.bildirimId)) {
                        if (data.yonel) {
                            if ((data.yonel).search(event.data.name) == -1) {
                                if (data.yonel) {
                                    data.yonel = data.yonel + ", " + event.data.name
                                }
                            }
                        } else {
                            data.yonel = event.data.name
                        }
                        const id = "#yonelen-" + event.data.bildirimId
                        $(id).css("display", "block");
                        $(id).html(data.yonel)
                        break
                    }
                } else {
                    break
                }
            }
            break;
    }
});

function Normal(data) {
    oldNotification.push(data)
    if (oldNotificationOpen) {
        htmlData(data, "Sol Tıklayarak GPS'de işaretle, Sağ Tıklayarak Yönel", "#oldNotifi")
    } else {
        htmlData(data, "[E] GPS'de işaretle [F9] Yönel", "#notifi")
        setTimeout(function () { $("#notifi #bildirim-" + data.bildirimId).fadeOut(300, function () { $(this).remove(); }) }, 10000);
    }
}

function oldNotificationFunc(data) {
    oldNotification.reverse();
    $('#notifi').empty()
    $("#notifi").css("display", "none");
    $("#top-bar-oldNotifi").css("display", "flex");
    oldNotificationOpen = true
    for (let i = 0; i < 30; i++) {
        const data = oldNotification[i];
        if (data) {
            htmlData(data, "Sol Tıklayarak GPS'de işaretle, Sağ Tıklayarak Yönel", "#oldNotifi")
        } else {
            break
        }
    }
    oldNotification.reverse();
}

function htmlData(data, text, type) {
    let yonelStyle = "none"
    if (data.yonel) { yonelStyle = "block" }

    let newHtmlData = `
        <div class="notification-ic tamplate" id="bildirim-${data.bildirimId}" onClick="setCoords(${data.coords, data.coords})" oncontextmenu="yonel(${data.bildirimId})">
            <div class="yonelen" style="display:${yonelStyle};" id="yonelen-${data.bildirimId}">${data.yonel}</div>
            <div class="notifData">
                <div class="line-1">
                    <div class="kirmizi">Bildirim</div><div class="baslik" id="baslik">${data.suc}</div>
                </div> 

                <div class="line-8">
                    <i class="fas fa-clock"></i><div class ="ikon-sagi" id="konum">${data.date}</div>
                </div>

                <div class="line-2">
                    <i class="fas fa-globe-europe"></i><div class ="ikon-sagi" id="konum">${data.sokakadi}</div>
                </div>

                <div class="line-3 gizle tgiann-arac-${data.bildirimId}">
                    <i class="fas fa-car"></i><div class ="ikon-sagi" id="arac">${data.arac}</div>
                </div>

                <div class="line-4 gizle tgiann-plaka-${data.bildirimId}">
                    <i class="fas fa-closed-captioning"></i><div class ="ikon-sagi" id="plaka">${data.plaka}</div>
                </div>

                <div class="line-5 gizle tgiann-renk-${data.bildirimId}">
                    <i class="fas fa-palette"></i><div class ="ikon-sagi" id="renk">${data.renk}</div>
                </div>

                <div class="line-6">
                    <i class="fas fa-venus-mars"></i><div class="ikon-sagi" id="cinsiyet">${data.cinsiyet}</div>
                </div>
            </div>
            <div class="e-bas">${text}</div> 
        </div> 
    `
    if (type == "#oldNotifi") {
        $(type).append(newHtmlData);
    } else {
        $(type).prepend(newHtmlData);
    }

    if (data.arac != "yok") {
        $(".tgiann-arac-" + data.bildirimId).removeClass('gizle');
        $(".tgiann-plaka-" + data.bildirimId).removeClass('gizle');
        $(".tgiann-renk-" + data.bildirimId).removeClass('gizle');
    } else {
        $(".tgiann-arac-" + data.bildirimId).addClass('gizle');
        $(".tgiann-plaka-" + data.bildirimId).addClass('gizle');
        $(".tgiann-renk-" + data.bildirimId).addClass('gizle');
    }
}

function closeOldNotificationFunc() {
    if (oldNotificationOpen) {
        oldNotificationOpen = false
        $('#oldNotifi').empty()
        $("#notifi").css("display", "flex");
        $("#top-bar-oldNotifi").css("display", "none");
        $.post('https://tgiann-polisbildirim/closeui');
    }
}

function setCoords(x, y) {
    closeOldNotificationFunc()
    $.post('https://tgiann-polisbildirim/setCoords', JSON.stringify({ x: x, y: y }));
}

function yonel(bildirimId) {
    $.post('https://tgiann-polisbildirim/yonel', JSON.stringify({ bildirimId: bildirimId }));
}

$(document).on('click', 'body', function (e) {
    closeOldNotificationFunc()
});

$(document).on('keydown', function () {
    switch (event.keyCode) {
        case 192:
            closeOldNotificationFunc()
            break;
    }
});