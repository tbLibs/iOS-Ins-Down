javascript: (function () {

    var deviceModel = '%device-model%';
    var ua_global = 'Mozilla/5.0 (iPhone; CPU iPhone OS 16_5_1 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Mobile/15E148'


    var regIns = RegExp(/instagram/);

    var oldHref = document.location.href;

    function isSpecialPhone() {
        return deviceModel === ''
    }

    if ((document.readyState === 'interactive' || document.readyState === 'complete') && isSpecialPhone()) {
        var websiteHost = location.host
        if (websiteHost === null || websiteHost === '') {
            return true;
        }
        clearVideoListData(oldHref)
        loadSinglePlayWebsite();
        loadTimeLineWebsite();
    }

    window.onload = function () {
    }

    window.addEventListener('beforeunload', clearVideoListData(location.href));

    document.onreadystatechange = function () {
        if (document.readyState === 'complete') {
            var sourceUrl = this.location.host;
            if (sourceUrl === null) {
                return;
            }
            if (sourceUrl.match(regIns)) {
                window.webkit.messageHandlers.loadLocalJsFile;
            }
        }
    };

    function clearVideoListData(url) {
		window.webkit.messageHandlersOLDER.postParseEnd;
        window.webkit.messageHandlers.userChangePage.postMessage(url);
    }
}());
