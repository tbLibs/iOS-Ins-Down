var STATUS_MAX_TIMES = 20
var CHECK_MAX_TIMES = 3

var isClickCooling = true
var collectRootNode = null;
var nowIndex = 0;
var collectLength = 0;
var isStartCollect = false;
var indicatorArrays = null;
var timeoutId = -1;
var stepIndex = 0;
var duplicateCheck = null;
var checkTimes = 0;
var coverImg = null;
var lastStamp = 0;
var leftClassName = null
var rightClassName = null
var num = 0

function warn(tag, msg = "") {
    window.webkit.messageHandlers.warn.postMessage(tag, msg);
}

function receiveJsParseResult(jsonResult) {
    window.webkit.messageHandlers.receiveJsParseResult.postMessage(jsonResult);
}

function startReceiveData(userProfile, collectNum, isStory) {
    window.webkit.messageHandlers.startReceiveData.postMessage(JSON.stringify(userProfile), collectNum, isStory);
}

function sendBlobData(thumbnailUrl, sorceUrl) {
    window.webkit.messageHandlers.sendBlobData.postMessage(thumbnailUrl, sorceUrl);
}

function sendDataJson(dataJson) {
    window.webkit.messageHandlers.sendDataJson.postMessage(dataJson);
}

function reportError(msg) {
    window.webkit.messageHandlers.reportError.postMessage(msg);
}

function endReceiveData() {
    window.webkit.messageHandlers.endReceiveData;
}

function checkClipboard() {
    window.webkit.messageHandlers.checkClipboard;
}
console.log = function(message) {
    window.webkit.messageHandlers.consoleLogHandler.postMessage(message);
};

var createBtn = function(top) {
	var div = document.createElement("DIV")
	div.className = "ins_dl";
	div.setAttribute("style", "position:absolute;top:" + top +
		";left:0px;width: 60px; height: 60px; z-index:9999 ");
	div.innerHTML =
		'<img style="position:absolute;top:0px;bottom:0px;left:0px;right:0px;margin:auto;;width: 60px; height: 60px;pointer-events: none" src="data:image/png;base64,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" />';
	return div;
}

var tagMedia = function(rootNode, ele, parentNode, isStory) {
    var buttons = document.querySelectorAll('[role="button"]');
    if (buttons.length > 0) {
        if(buttons[0].childNodes[0].nodeName == '#text'){
//            console.log('123345'+buttons[i].textContent );
//            console.log('buttons123345'+buttons[i]);
            buttons[0].click();
        }
//        for (var i = 0; i < buttons.length; i++) {
//            console.log('12334'+buttons[i].textContent );
////            if(buttons[i].childNodes[0].nodeName == 'View story' || buttons[i].textContent == 'View Story' || buttons[i].textContent == '查看快拍'){
////                console.log('123345'+buttons[i].textContent );
////                console.log('buttons123345'+buttons[i]);
////                buttons[i].click();
////            }
//
//            if(buttons[0].childNodes[0].nodeName == '#text'){
//                console.log('123345'+buttons[i].textContent );
//                console.log('buttons123345'+buttons[i]);
//                buttons[i].click();
//            }
//        }
    }
    
	var tagName = ele.tagName
	var targetContainer = parentNode
	if (targetContainer.getAttribute("tag") == 1) {
		return;
	}
	var top = "0px"
	if (isStory) {
		top = "120px"
	}
	div = createBtn(top)
	div.onclick = function(event) {
		if (!isClickCooling) {
			return
		}
		isClickCooling = false
		setTimeout(function() {
			isClickCooling = true;
		}, 1500);
		event.stopPropagation();
		resetStatus();
		var userProfile = null;
		if (isStory) {
			userProfile = findUserProfileInStory(rootNode)
		} else {
			userProfile = findUserProfile(rootNode)
		}
		var dataTags = rootNode.getElementsByTagName("li");
		if (dataTags.length > 0) {
			collectImgs(rootNode, userProfile)
		} else {
			if (event.target.className != "ins_dl") {
				clickTarget = event.target.parentNode.parentNode
			} else {
				clickTarget = event.target.parentNode
			}
			var videos = clickTarget.getElementsByTagName("video")
			if (videos.length > 0) {
				var videoUrl = videos[0].src;
				if (!videoUrl) {
					var sources = videos[0].getElementsByTagName("source")
					if (sources.length > 0) {
						videoUrl = sources[0].src
					}
				}
				var thumbnailUrl = videos[0].poster
				if (thumbnailUrl && thumbnailUrl.indexOf("base64") >= 0) {
					var imgs = clickTarget.getElementsByTagName("IMG")
					var thumbnailUrl = ""
					if (imgs.length > 0) {
						thumbnailUrl = imgs[0].src
					}
				}
				if (!isEmpty(videoUrl)) {
					startReceiveData(userProfile, 1, isStory);
					if (videoUrl.startsWith("blob")) {
						var sourceUrl = findSourceUrl(rootNode);
						sendBlobData(thumbnailUrl, sourceUrl)
					} else {
						var videoData = {
							displayUrl: thumbnailUrl,
							videoUrl: videoUrl
						}
						sendDataJson(JSON.stringify(videoData))
					}
					endReceiveData()
				} else {
					warn("INS_VIDEO_URL_INVALID", videoUrl);
                    reportError('none')
				}
			} else {
				var imgs = clickTarget.getElementsByTagName("img");
				var imgUrl = null;
				if (imgs.length > 0) {
					if (isEmpty(imgs[0].className) && imgs.length > 1) {
						imgUrl = imgs[1].src
					} else {
						imgUrl = imgs[0].src
					}
				}
				if (!isEmpty(imgUrl)) {
					var imgData = {
						displayUrl: imgUrl,
						videoUrl: ""
					}
					startReceiveData(userProfile, 1, isStory);
					sendDataJson(JSON.stringify(imgData))
					endReceiveData()
				} else {
					warn("INS_IMG_URL_INVALID", imgUrl);
				}
			}
		}
	}
	targetContainer.appendChild(div);
	targetContainer.setAttribute("tag", 1)
    setTimeout(function () {
        div.click();
    }, 1500)
}

function findUserProfile(rootNode) {
	var titleParent = rootNode.getElementsByTagName("header")[0]
	var title = ""
	if (titleParent != null) {
		var titleE = titleParent.getElementsByTagName("a")[0]
		if (titleE != null) {
			title = titleE.innerText;
		}
	}

	var userEle = rootNode.getElementsByTagName("header")[0]
	var headUrl = ""
	var userName = ""
	var describe = ""
	if (!isEmpty(userEle)) {
		var headEle = userEle.getElementsByTagName("img")[0]
		if (!isEmpty(userEle)) {
			headUrl = headEle.src
		}
		var usernameEle = userEle.children[1].getElementsByTagName("a")[0]
		if (!isEmpty(usernameEle)) {
			userName = usernameEle.innerText
		}
	}
	var commentRoot = rootNode.children[2]
	if (commentRoot != null) {
		var selectedE = commentRoot.getElementsByTagName("section")[0]
		if (selectedE != null) {
			var selectedParentE = selectedE.parentNode
			var describeParentE = selectedParentE.children[2]
			if (describeParentE != null) {
				var nameE = describeParentE.getElementsByTagName("a")[0]
				if (nameE != null) {
					describe = nameE.parentNode.innerText
				}
			}
		}
	}
	return {
		"headUrl": headUrl,
		"userName": userName,
		"describe": describe,
	}
}

function findUserProfileInStory(rootNode) {
	var headerE = rootNode.getElementsByTagName("header")[0]
	var headUrl = ""
	var userName = ""
	var describe = ""
	if (headerE != null) {
		var headEle = headerE.getElementsByTagName("img")[0]
		if (headEle != null) {
			headUrl = headEle.src
		}
		var timeE = headerE.getElementsByTagName("time")[0]
		if (timeE != null) {
			var usernameEle = timeE.parentNode.parentNode.getElementsByTagName("a")[0];
			if (usernameEle != null) {
				userName = usernameEle.innerText
			}
		}
	}
	return {
		"headUrl": headUrl,
		"userName": userName,
		"describe": describe,
	}
}

function findSourceUrl(rootNode) {
	var timeE = rootNode.getElementsByTagName("time")[0]
	if (timeE != null) {
		return timeE.parentNode.parentNode.href;
	}
	return ""
}

function tagRealVideo(videoSrc, videoParent, videoInfoPPE) {
	var targetContainer = videoParent
	if (isEmpty(videoSrc) || targetContainer.getAttribute("tag") == 1) {
		return;
	}
	div = createBtn("0px")
	div.onclick = function(event) {
		if (!isClickCooling) {
			return
		}
		isClickCooling = false
		setTimeout(function() {
			isClickCooling = true;
		}, 1500);
		event.stopPropagation();
		var videoUrl = videoSrc;
		var headUrl = "";
		var userName = "";
		var describe = "";
		var infoPPE = videoInfoPPE.children[1]
		if (infoPPE != null) {
			var infoPE = infoPPE.children[0]
			if (infoPE != null) {
				var infoE = infoPE.children[1]
				if (infoE != null) {
					var userInfoPPPE = infoE.children[0]
					if (userInfoPPPE != null) {
						var headE = userInfoPPPE.getElementsByTagName("img")[0]
						headUrl = headE.src;
						var userInfoPPE = userInfoPPPE.children[0]
						if (userInfoPPE != null) {
							var userInfoPE = userInfoPPE.children[0]
							if (userInfoPE != null) {
								var userNameE = userInfoPE.children[1]
								if (userNameE != null) {
									userName = userNameE.textContent;
								}
							}
						}
					}
					var describeE = infoE.children[1]
					if (describeE != null) {
						describe = describeE.innerText
					}
				}
			}
		}
		var userProfile = {
			"headUrl": headUrl,
			"userName": userName,
			"describe": describe,
		}
		startReceiveData(userProfile, 1, false);
		var videoData = {
			videoUrl: videoUrl
		}
		sendDataJson(JSON.stringify(videoData))
		endReceiveData()
	}
	targetContainer.appendChild(div);
	targetContainer.setAttribute("tag", 1)
}

var findAllMedias = function(target, from) {
	var currUrl = window.location.href;
	if (/https?:\/\/.*instagram\.com\/stories\.*\//.test(currUrl)) {
		if (target.className == "section") {
			handleSection(target)
		} else {
			var sections = target.getElementsByTagName("section")
            
			if (sections.length > 0) {
				for (var i = 0; i < sections.length; i++) {
					handleSection(sections[i])
				}
            }else{
                reportError('none')
            }
		}
	} else if (/https?:\/\/.*instagram\.com\/reels\/videos\.*\//.test(currUrl)) {
		var mainE = document.getElementsByTagName("main")[0]
		if (mainE != null) {
			var mainChildOne = mainE.children[0]
			if (mainChildOne != null) {
				var listParent = mainChildOne.children[0]
				if (listParent != null) {
					var list = listParent.childNodes
					for (var i = 0; i < list.length; i++) {
						var mediaItemE = list[i];
						var videoInfoPPE = mediaItemE.children[0]
						if (videoInfoPPE != null) {
							var videoE = videoInfoPPE.getElementsByTagName("video")[0]
							if (videoE != null) {
								tagRealVideo(videoE.src, mediaItemE, videoInfoPPE)
							}
						}
					}
				}
			}
		}
	} else {
		if (target.className == "article") {
			handleArticle(target)
		} else {
			if (/https?:\/\/.*instagram\.com\/p\.*\//.test(currUrl)) {
                if(num > 0){
                    return
                }
				let firstArticle = target.getElementsByTagName("section")[0];
				let imgElements = firstArticle.querySelectorAll('img');
				let uname = firstArticle.querySelectorAll('a')[2].textContent;
				let uicon = imgElements[0].src
				let contentUrl = imgElements[1].src
                if(!contentUrl){
                    reportError('none')
                    return
                }
				let info = {
                    headUrl: uicon,
                    userName: uname,
                    describe: '',
				}
				startReceiveData(info)
				
				var imgData = {
                    displayUrl: contentUrl,
                    videoUrl:''
				}
				sendDataJson(JSON.stringify(imgData))
				 num++;
			}
			if (/https?:\/\/.*instagram\.com\/reel\.*\//.test(currUrl)) {
               
                if(num > 0){
                    
                    return
                }
				let firstArticle = target.getElementsByTagName("section")[0];
				let imgElements = firstArticle.querySelectorAll('img');
				let VideoElements = firstArticle.querySelectorAll('video');
				let uname = firstArticle.querySelectorAll('a')[2].textContent;
				let uicon = imgElements[0].src
				let videoSrl = VideoElements[0].currentSrc
                if(!videoSrl){
                    reportError('none')
                    return
                }
                let info = {
                    headUrl: uicon,
                    userName: uname,
                    describe: '',
                }
                startReceiveData(info)
                
                var videoData = {
                    displayUrl: '',
                    videoUrl:videoSrl
                }
				sendDataJson(JSON.stringify(videoData))
				num ++;
			}
			// var articles = target.getElementsByTagName("article")
			// if (articles.length > 0) {
			// 	var hasMedia = true;
			// 	if (articles.length > 4) {
			// 		hasMedia = false;
			// 	}
			// 	for (var i = 0; i < articles.length; i++) {
			// 		var isValid = handleArticle(articles[i])
			// 		if (isValid) {
			// 			hasMedia = true;
			// 		}
			// 	}
			// }
		}
	}
}

var handleArticle = function(article) {
	var isValid = false
	var ulE = article.getElementsByTagName("ul")[0]
	if (ulE != null) {
		var liEs = article.getElementsByTagName("li")
		if (liEs.length > 0) {
			for (var idx = 0; idx < liEs.length; idx++) {
				var liE = liEs[idx]
				var imgE = liE.getElementsByTagName("img")[0]
				if (imgE != null) {
					isValid = true
					tagMedia(article.children[0], imgE, liE, false)
				} else {
					var videoE = liE.getElementsByTagName("video")[0]
					if (videoE != null) {
						isValid = true
						tagMedia(article.children[0], videoE, liE, false)
					}
				}
			}
		}
	} else {
		var rootNode = article.children[0]
		if (rootNode != null) {
			var contentRoot = rootNode.children[1]
			if (contentRoot != null) {
				var imgs = contentRoot.getElementsByTagName("img")
				var imgE = imgs[0]
				if (imgs.length == 1 && imgE.parentNode.className != "ins_dl") {
					tagMedia(rootNode, imgs[0], imgs[0].parentNode, false)
				} else {
					var videos = contentRoot.getElementsByTagName("video")
					if (videos.length == 1) {
						tagMedia(rootNode, videos[0], videos[0].parentNode, false)
					}
				}
			}
		}
	}
	return isValid;
}

var handleSection = function(section) {
	var videoE = section.getElementsByTagName("video")[0];
	if (videoE != null) {
		tagMedia(section, videoE, videoE.parentNode, true)
	} else {
		var imgE = section.getElementsByTagName("img")[0];
		if (imgE != null) {
			tagMedia(section, imgE, imgE.parentNode, true)
        }else{
            reportError('none')
        }
	}
}

function collectImgs(rootNode, userProfile, isStory) {
	if (collectLength != 0) {
		return;
	}
	collectRootNode = rootNode;
	collectLength = 1
	indicatorArrays = getIndicatorArray(rootNode)
	if (indicatorArrays != null) {
		collectLength = indicatorArrays.children.length;
	}
	nowIndex = getNowIndex(indicatorArrays);
	startReceiveData(userProfile, collectLength, isStory);
}

function startCollectData() {
	stepIndex = 1;
	isStartCollect = true;
	checkStep();
}

function checkStep() {
	if (collectLength == 0) {
		return;
	}
	cancelTimeout();
	if (stepIndex == 1) {
		checkToLeft();
	} else if (stepIndex == 2) {
		collectImg();
	} else if (stepIndex == 3) {
		restoreIndex();
	} else if (stepIndex == 4) {
		reportEndReceive();
	} else {
		resetStatus();
	}
}

function resetStatus() {
	collectRootNode = null;
	nowIndex = 0;
	collectLength = 0;
	indicatorArrays = null;
	timeoutId = -1;
	stepIndex = 0;
	duplicateCheck = null;
	checkTimes = 0;
}

function checkToLeft() {
	if (nowIndex != 0) {
		var index = getNowIndex(indicatorArrays);
		if (index > 0) {
			for (var i = 0; i <= index; i++) {
				leftBtnClick(collectRootNode, 0);
			}
			checkTimes = 0;
			timeoutCheck(50);
			return
		}
	}
	stepIndex = 2;
	checkTimes = 0;
	checkStep();
}

function collectImg() {
	if (duplicateCheck == null) {
		duplicateCheck = new Set();
	}
	var index = getNowIndex(indicatorArrays);
	var dataTags = collectRootNode.getElementsByTagName("li");
	var length = dataTags.length;
	var dataSize = duplicateCheck.size;
	var hasEmpty = false;
	for (var i = 0; i < length; i++) {
		var videoData = getVideoUrl(dataTags[i])
		if (videoData != null) {
		}
		if (videoData != null && !duplicateCheck.has(videoData.videoUrl)) {
			duplicateCheck.add(videoData.videoUrl)
			sendDataJson(JSON.stringify(videoData))
		} else {
			var imgData = getImagUrl(dataTags[i]);
			if (imgData != null) {
			}
			if (imgData != null && !duplicateCheck.has(imgData.displayUrl)) {
				duplicateCheck.add(imgData.displayUrl)
				sendDataJson(JSON.stringify(imgData))
			} else {
				hasEmpty = true;
			}
		}
	}
	if (!hasEmpty && dataSize != duplicateCheck.size && collectLength != 2) {
		checkTimes = 0;
		rightBtnClick(collectRootNode, 100);
	} else if (checkTimes != 0 && checkTimes % CHECK_MAX_TIMES == 0) {
		rightBtnClick(collectRootNode, 100);
	}
	if (duplicateCheck.size != collectLength) {
		timeoutCheck(50);
	} else {
		checkTimes = 0;
		stepIndex = 3;
		checkStep();
	}
}

function restoreIndex() {
	if (collectLength != 0) {
		isStartCollect = false;
		var index = getNowIndex(indicatorArrays);
		if (index < nowIndex) {
			var delayTime = 300;
			if (rightClassName == null) {
				delayTime = 700;
			}
			rightBtnClick(collectRootNode, delayTime);
			timeoutCheck(100);
			return;
		} else if (index > nowIndex) {
			var delayTime = 300;
			if (leftClassName == null) {
				delayTime = 700;
			}
			leftBtnClick(collectRootNode, delayTime)
			timeoutCheck(100);
			return;
		}
		stepIndex = 4;
		checkStep();
	}
}

function reportEndReceive() {
	endReceiveData();
	stepIndex = 5;
	checkStep();
}

function timeoutCheck(timeout) {
	if (checkTimes < STATUS_MAX_TIMES) {
		checkTimes++;
		timeoutId = setTimeout(function() {
			checkStep();
		}, timeout);
	} else {
		checkTimes = 0;
		stepIndex++;
		checkStep();
	}
}

function cancelTimeout() {
	if (timeoutId != -1) {
		clearTimeout(timeoutId);
		timeoutId = -1;
	}
}

function isEmpty(obj) {
	if (typeof obj == "undefined" || obj == null || obj == "") {
		return true;
	} else {
		return false;
	}
}

function getImagUrl(imgParent) {
	if (imgParent != null) {
		var imgSelf = imgParent.getElementsByTagName("img")[0]
		if (imgSelf != null) {
			var imgUrl = imgSelf.src;
			if (!isEmpty(imgUrl)) {
				return {
					displayUrl: imgUrl,
					videoUrl: ""
				}
			}
		}
	}
	return null;
}

function getVideoUrl(videoParent) {
	if (videoParent != null) {
		var videoTag = videoParent.getElementsByTagName("video")[0];
		if (videoTag != null) {
			var videoUrl = videoTag.src;
			if (!videoUrl) {
				var sources = videoTag.getElementsByTagName("source")
				if (sources.length > 0) {
					videoUrl = sources[0].src
				}
			}
			var thumbnailUrl = videoTag.poster
			if (thumbnailUrl && thumbnailUrl.indexOf("base64") >= 0) {
				var imgs = videoParent.getElementsByTagName("IMG")
				var thumbnailUrl = ""
				if (imgs.length > 0) {
					thumbnailUrl = imgs[0].src
				}
			}
			if (videoUrl && !videoUrl.startsWith("blob") && /[^\s]/.test(videoUrl)) {
				return {
					displayUrl: thumbnailUrl,
					videoUrl: videoUrl
				}
			} else {
			}
		}
	}
	return null;
}

function getNowIndex(indicatorArrays) {
	var confirmLength = -1
	var curIndex = -1
	if (indicatorArrays != null) {
		for (var i = 0; i < indicatorArrays.children.length; i++) {
			var curIndicator = indicatorArrays.children[i]
			console.log("getNowIndex i: " + i + " indicatorArrays[i]: " + curIndicator.className);
			var nowClassListLength = curIndicator.classList.length
			if (curIndex == -1) {
				confirmLength = nowClassListLength;
				curIndex = i
			} else if (nowClassListLength > confirmLength) {
				return i;
			} else if (nowClassListLength < confirmLength) {
				return curIndex;
			}
		}
	}
	return -1;
}

function leftBtnClick(parentNode, checkTime) {
	if (checkTime > 0) {
		var timestamp = new Date().getTime();
		console.log("leftBtnClick timestamp: " + timestamp + " lastStamp: " + lastStamp + " diff: " + (
			timestamp - lastStamp) + " checkTime: " + checkTime);
		if (timestamp - lastStamp < checkTime) {
			return;
		}
	}
	var leftBtn = getLeftBtnEle(parentNode);
	console.log("leftBtnClick enter ==> ");
	if (leftBtn != null) {
		leftBtn.click();
		console.log("leftBtnClick click");
		return true
	} else {
		console.log("leftBtn is null")
	}
	return false;
}

function rightBtnClick(parentNode, checkTime) {
	if (checkTime > 0) {
		var timestamp = new Date().getTime();
		console.log("rightBtnClick timestamp: " + timestamp + " lastStamp: " + lastStamp + " diff: " + (
			timestamp - lastStamp) + " checkTime: " + checkTime);
		if (timestamp - lastStamp < checkTime) {
			return;
		}
	}
	lastStamp = timestamp;
	var rightBtn = getRightBtnEle(parentNode);
	console.log("rightBtnClick enter ==> ");
	if (rightBtn != null) {
		rightBtn.click();
		console.log("rightBtnClick click");
		return true
	} else {
		console.log("rightBtn is null")
	}
	return false;
}

var observerOptions = {
	childList: true,
	attributes: true,
	subtree: true,
	attributeFilter: ['style', 'class']
}

var observer = new MutationObserver(function(mutations, observer) {
	mutations.forEach((mutation) => {
		switch (mutation.type) {
			case 'childList':
				mutation.addedNodes.forEach((node) => {
					if (node.classList.contains('_abmn')) {
						checkClipboard();
					}
					if (isStartCollect) {
						checkTimes = 0;
						checkStep();
					}
					console.log("mutation.addedNodes: " + node.className + " tagName: " + node
						.tagName)
					if ((node.tagName == "DIV" || node.tagName == "SECTION" || node.tagName ==
							"LI" || node.tagName == "ARTICLE" || node.tagName == "IMG") && node
						.className != "ins_dl") {
						findAllMedias(document, "childList")
					}
				});
				break;
		}
	});
});

function getIndicatorArray(rootNode) {
	var contentRoot = rootNode.children[1]
	if (contentRoot != null) {
		var contentParent = contentRoot.children[0];
		if (contentParent != null) {
			return contentParent.children[1]
		}
	}
	console.log("getIndicatorArray null")
	return null
}

function getLeftBtnEle(rootNode) {
	console.log("getLeftBtnEle: " + leftClassName)
	if (isEmpty(leftClassName)) {
		var index = getNowIndex(indicatorArrays);
		if (index <= 0) {
			return null
		}
		var ulE = rootNode.getElementsByTagName("ul")[0];
		if (ulE != null) {
			var btnParent = ulE.parentNode.parentNode.parentNode;
			if (btnParent != null) {
				var btnParentLength = btnParent.children.length;
				if (btnParentLength > 1) {
					var btnEs = btnParent.children[1];
					console.log("getLeftBtnEle btnEs: " + btnEs + " btnEs.tagName: " + btnEs.tagName +
						" btnParentLength: " + btnParentLength + " index: " + index)
					if (btnEs != null && btnEs.tagName == "BUTTON") {
						leftClassName = btnEs.className;
					}
				}
			}
		}
		console.log("leftClassName: " + leftClassName)
	}
	if (isEmpty(leftClassName)) {
		return null
	}
	return rootNode.getElementsByClassName(leftClassName)[0]
}

function getRightBtnEle(rootNode) {
	console.log("getRightBtnEle: " + rightClassName)
	if (isEmpty(rightClassName)) {
		var index = getNowIndex(indicatorArrays);
		if (index == collectLength - 1) {
			return null
		}
		var ulE = rootNode.getElementsByTagName("ul")[0];
		if (ulE != null) {
			var btnParent = ulE.parentNode.parentNode.parentNode;
			if (btnParent != null) {
				var btnParentLength = btnParent.children.length;
				if (btnParentLength > 1) {
					var btnEs = btnParent.children[btnParentLength - 1];
					console.log("getRightBtnEle btnEs: " + btnEs + " btnEs.tagName: " + btnEs.tagName)
					if (btnEs != null && btnEs.tagName == "BUTTON") {
						rightClassName = btnEs.className;
					}
				}
			}
		}
		console.log("rightClassName: " + rightClassName)
	}
	if (isEmpty(rightClassName)) {
		return null
	}
	return rootNode.getElementsByClassName(rightClassName)[0]
}

findAllMedias(document, "all")
observer.observe(document.body, observerOptions);
