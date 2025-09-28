//
//  DDWebViewInsLoginViewController.m
//  ins
//
//  Created by DaVinci on 2023/8/25.
//

#import "DDWebViewInsLoginViewController.h"
#import <WebKit/WebKit.h>


@interface DDWebViewInsLoginViewController ()<WKNavigationDelegate,WKUIDelegate>
@property(nonatomic, strong) WKWebView *webView;
@end

@implementation DDWebViewInsLoginViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.title = STRING(@"LoginWithInstagram_navigation_title");
    __weak typeof(self)weakself = self;
    [[JTNavigationRightView shareManager] initWithTitle:nil andImage:[UIImage imageNamed:@"close_web"] andNavi:self andblock:^{
        
        [weakself back];
    }];
    [self initUI];
    [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_login_dialog"];
}

/// 重新加载
- (void)reload {
    NSURL *url = [NSURL URLWithString:@"https://www.instagram.com/accounts/login/"];
    NSURLRequest *request = [NSURLRequest requestWithURL:url];
    [self.webView loadRequest:request];
}

-(void)initUI{
    
    UIView *content_View = [[UIView alloc] init];
    [self.view addSubview:content_View];
    [content_View mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.equalTo(self.view);
        make.height.mas_equalTo(100);
    }];
    
    
    UIImageView *iconView = [[UIImageView alloc] init];
    iconView.image =[UIImage imageNamed:@"icon_web_login"];
    [content_View addSubview:iconView];
    [iconView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerY.equalTo(content_View);
        make.left.equalTo(content_View).offset(16);
        make.size.mas_equalTo(CGSizeMake(43, 43));
    }];
    
    
    UILabel *title_label = [[UILabel alloc] init];
    title_label.textColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
    title_label.numberOfLines = 0;
    title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:12];
    title_label.text = STRING(@"LoginWithInstagram_describe");;
    [content_View addSubview:title_label];
    [title_label mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(content_View).offset(8);
        make.bottom.equalTo(content_View).offset(-8);
        make.left.equalTo(iconView.mas_right).offset(8);
        make.right.equalTo(content_View).offset(-20);
    }];
  
    
    [self.view addSubview:self.webView];
    [self.webView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.equalTo(self.view);
        make.top.equalTo(content_View.mas_bottom);
    }];
    
    
       NSURL *url = [NSURL URLWithString:@"https://www.instagram.com/accounts/login/"];
//    NSURL *url = [NSURL URLWithString:@"https://www.instagram.com/accounts/login/?next=https://www.instagram.com/s/aGlnaGxpZ2h0OjE3OTY3OTQ2MTYyODU3Njk1?story_media_id=3006101748435465068&igshid=MzRlODBiNWFlZA=="];
    
    

       NSURLRequest *request = [NSURLRequest requestWithURL:url];
       [self.webView loadRequest:request];
    
    
    [self.webView evaluateJavaScript:@"navigator.userAgent" completionHandler:^(id result, NSError *error) {
        if (!error) {

            [[NSUserDefaults standardUserDefaults] setObject:result forKey:USER_INS_login_UserAgent];
        }
    }];
    
#if DEBUG
    UIButton * btn = [UIButton buttonWithType:UIButtonTypeCustom];
    btn.center = CGPointMake(200, 700);
    btn.bounds = CGRectMake(0, 0, 100, 50);
    btn.backgroundColor = UIColor.blueColor;
    [btn setTitleColor:UIColor.whiteColor forState:UIControlStateNormal];
    [btn setTitle:@"登录" forState:UIControlStateNormal];
    [btn addTarget:self action:@selector(loginSuccess) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:btn];
#endif
    
}

- (void)loginSuccess {
    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:USER_INS_login];
    [[NSUserDefaults standardUserDefaults] setObject:@"USER_INS_login_SessionID" forKey:USER_INS_login_SessionID];
    [[NSNotificationCenter defaultCenter] postNotificationName:@"Ins_Login_Success" object:nil];
    if(self.callBack){
        self.callBack();
    }
}


-(void)back{
    [super back];
    __weak typeof(self)weakself = self;
    [self dismissViewControllerAnimated:YES completion:^{
        if(weakself.closeCallBack){
            weakself.closeCallBack();
        }
    }];
}


//
-(WKWebView *)webView{
    if(!_webView){
        _webView = [[WKWebView alloc] init];
        // 设置自定义的JavaScript文件
//           NSString *jsFilePath = [[NSBundle mainBundle] pathForResource:@"page_on_ready" ofType:@"js"];
//           NSString *jsContent = [NSString stringWithContentsOfFile:jsFilePath encoding:NSUTF8StringEncoding error:nil];
//
//           WKUserScript *userScript = [[WKUserScript alloc] initWithSource:jsContent injectionTime:WKUserScriptInjectionTimeAtDocumentStart forMainFrameOnly:NO];
//
//           WKUserContentController *userContentController = [[WKUserContentController alloc] init];
//           [userContentController addUserScript:userScript];
//
//           WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
//           configuration.userContentController = userContentController;
//           _webView = [[WKWebView alloc] initWithFrame:CGRectMake(0, 100, SCREENW, SCREENH-Navigation_Height-100) configuration:configuration];

           _webView = [[WKWebView alloc] init];
           _webView.navigationDelegate = self;
//        [_webView evaluateJavaScript:@"navigator.userAgent" completionHandler:^(NSString  * _Nullable result, NSError * _Nullable error) {
//
//            }];
        _webView.UIDelegate = self;

    }

    return _webView;
}
- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation {
}
-(void)webView:(WKWebView *)webView didStartProvisionalNavigation:(WKNavigation *)navigation{




}
-(void)webView:(WKWebView *)webView decidePolicyForNavigationResponse:(nonnull WKNavigationResponse *)navigationResponse decisionHandler:(nonnull void (^)(WKNavigationResponsePolicy))decisionHandler{

    NSHTTPURLResponse *response = (NSHTTPURLResponse *)navigationResponse.response;
    WKHTTPCookieStore *cookirStore = webView.configuration.websiteDataStore.httpCookieStore;
    // 保存Cookies
    [cookirStore getAllCookies:^(NSArray<NSHTTPCookie *> * _Nonnull cookies) {
        [cookies enumerateObjectsUsingBlock:^(NSHTTPCookie * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            NSHTTPCookieStorage * storage = [NSHTTPCookieStorage sharedHTTPCookieStorage];
            [storage setCookie:obj];
        }];
    }];
    
    NSLog(@"%@", [NSHTTPCookieStorage sharedHTTPCookieStorage]);
    
    [cookirStore getAllCookies:^(NSArray<NSHTTPCookie *> * _Nonnull cookies) {
        
        [cookies enumerateObjectsUsingBlock:^(NSHTTPCookie * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
            if([obj.name isEqualToString:@"sessionid"]){
                [[ThinkingAnalyticsSDK sharedInstance] track:@"ins_login_s"];
                
                *stop = YES;
                [self dismissViewControllerAnimated:YES completion:^{
                    // 发送通知
                    NSLog(@"%@-ins登录成功-发起通知", [NSDate new]);
                    [[NSNotificationCenter defaultCenter] postNotificationName:@"Ins_Login_Success" object:nil];
                    [[NSUserDefaults standardUserDefaults] setBool:YES forKey:USER_INS_login];
                    [[NSUserDefaults standardUserDefaults] setObject:obj.value forKey:USER_INS_login_SessionID];
                    [[NSUserDefaults standardUserDefaults] synchronize];
                    [[DDBurialPoint shared] coreAction:@"login_success"];
                    if(self.callBack){
                        self.callBack();
                    }
                }];
            };
        }];
    }];
    decisionHandler(WKNavigationResponsePolicyAllow);
}

/*
 // 请求之前，决定是否要跳转:用户点击网页上的链接，需要打开新页面时，将先调用这个方法。
     - (void)webView:(WKWebView *)webView decidePolicyForNavigationAction:(WKNavigationAction *)navigationAction decisionHandler:(void (^)(WKNavigationActionPolicy))decisionHandler;
     
     // 页面开始加载时调用
     - (void)webView:(WKWebView *)webView didStartProvisionalNavigation:(null_unspecified WKNavigation *)navigation;
     
     // 接收到响应数据后，决定是否跳转
     - (void)webView:(WKWebView *)webView decidePolicyForNavigationResponse:(WKNavigationResponse *)navigationResponse decisionHandler:(void (^)(WKNavigationResponsePolicy))decisionHandler;
     
     // 主机地址被重定向时调用
     - (void)webView:(WKWebView *)webView didReceiveServerRedirectForProvisionalNavigation:(null_unspecified WKNavigation *)navigation;
     
     // 当开始加载主文档数据失败时调用
     - (void)webView:(WKWebView *)webView didFailProvisionalNavigation:(null_unspecified WKNavigation *)navigation withError:(NSError *)error;
     
     // 当内容开始返回时调用
     - (void)webView:(WKWebView *)webView didCommitNavigation:(null_unspecified WKNavigation *)navigation;
     
     // 页面加载完毕时调用
     - (void)webView:(WKWebView *)webView didFinishNavigation:(null_unspecified WKNavigation *)navigation;
     
     // 当主文档已committed时，如果发生错误将进行调用
     - (void)webView:(WKWebView *)webView didFailNavigation:(null_unspecified WKNavigation *)navigation withError:(NSError *)error;
     
     // 如果需要证书验证，进行验证，一般使用默认证书策略即可
     - (void)webView:(WKWebView *)webView didReceiveAuthenticationChallenge:(NSURLAuthenticationChallenge *)challenge completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition disposition, NSURLCredential *__nullable credential))completionHandler;
     
     // 9.0才能使用，web内容处理中断时会触发，可针对该情况进行reload操作，可解决部分白屏问题
*/
@end
