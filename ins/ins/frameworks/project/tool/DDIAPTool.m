//
//  DDIAPTool.m
//  ins
//
//  Created by DaVinci on 2023/9/26.
//

#import "DDIAPTool.h"
#import "DDIAPModel.h"

@interface DDIAPTool()<SKPaymentTransactionObserver,SKProductsRequestDelegate>
@property(nonatomic, assign) BOOL isRestoring;
@end
@implementation DDIAPTool
+ (instancetype)shareInstance{ 
    static DDIAPTool *instance;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[DDIAPTool alloc] init];
        [instance initData];
    });
    return instance;
}

-(void)initData{
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] addTransactionObserver:self];
    }
}
-(void)dealloc{
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] removeTransactionObserver:self];
    }
}

- (NSString *)sharedSecretKey {
    if (IS_Real_APP) {
        // 生产环境
        return @"8f062b66f69047dfb9f53039d331c846";
    } else {
        // 测试环境
        return @"4d09466b40264791bf1e249dd568dd9f";
    }
}

-(void)checkPurchaseStatus{
    NSSet *productIdentifiers = [NSSet new];
    
    if ([DDVipTool.iapType  intValue] == 2) {
        productIdentifiers = [[NSSet alloc] initWithObjects:APP_product_id_week_discount,APP_product_id_month ,nil];
    } else {
        productIdentifiers = [[NSSet alloc] initWithObjects:APP_product_id_week_trial,APP_product_id_month ,nil];
    }
    for (NSString *productId in productIdentifiers) {
        NSLog(@"内购状态:%d---%d---%@", [XYStoreiTunesReceiptVerifier.shareInstance isSubscribedWithAutoRenewProduct:productId],[XYStoreiTunesReceiptVerifier.shareInstance isValidWithPersistentProductId:productId],productId);
        if ([XYStoreiTunesReceiptVerifier.shareInstance isSubscribedWithAutoRenewProduct:productId] ||
            [XYStoreiTunesReceiptVerifier.shareInstance isValidWithPersistentProductId:productId]) {
            
            DDVipTool.isVip=YES;
            return;
        }
    }

    DDVipTool.isVip=NO;
}

-(void)requestProduct{
    
    NSSet *productIdentifiers = [NSSet new];
    
    if ([DDVipTool.iapType  intValue] == 2) {
        productIdentifiers = [[NSSet alloc] initWithObjects:APP_product_id_week_discount,APP_product_id_month ,nil]; 
    } else {
        productIdentifiers = [[NSSet alloc] initWithObjects:APP_product_id_week_trial,APP_product_id_month ,nil];
    }
    
   
    SKProductsRequest *productsRequest = [[SKProductsRequest alloc] initWithProductIdentifiers:productIdentifiers];
    productsRequest.delegate = self;
    [productsRequest start];
}
-(void)buyPaymen:(SKPayment *)payment{
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] addPayment:payment];
    }
   
}
-(void)restorePaymen{
    if ([SKPaymentQueue defaultQueue]) {
        [[SKPaymentQueue defaultQueue] restoreCompletedTransactions];
    }
    }
   
#pragma mark - SKProductsRequestDelegate
- (void)productsRequest:(SKProductsRequest *)request didReceiveResponse:(SKProductsResponse *)response {
    NSArray *products = response.products;
    if (products.count > 0) {
        [DDIAPTool shareInstance].products = products;
        if(self.productsRequest){
            self.productsRequest();
        }
    }
}
- (void)request:(SKRequest *)request didFailWithError:(NSError *)error {
    
}
#pragma mark - SKPaymentTransactionObserver
-(void)paymentQueueRestoreCompletedTransactionsFinished:(SKPaymentQueue *)queue{
    NSLog(@"%s",__func__);
    if(queue.transactions.count == 0){
        if(self.restoreCompleted){
            self.restoreCompleted(STRING(@"IAP_Sorryyoudonothaveanactivesubscription"), NO);
        }
        return;
    }
    
    
    if(self.isRestoring){
        for (SKPaymentTransaction *transaction in queue.transactions)
        {
            if(transaction.transactionState == SKPaymentTransactionStateRestored){
                self.isRestoring = NO;
                [self validateReceipt:transaction];
                break;
            }
        }
    }
   
    
  
}
-(void)paymentQueue:(SKPaymentQueue *)queue restoreCompletedTransactionsFailedWithError:(NSError *)error{
    if(self.restoreCompleted){
        self.restoreCompleted(error.localizedDescription, NO);
    }
}
- (void)paymentQueue:(SKPaymentQueue *)queue updatedTransactions:(NSArray<SKPaymentTransaction *> *)transactions {
    for (SKPaymentTransaction *transaction in transactions) {
        switch (transaction.transactionState) {
            case SKPaymentTransactionStatePurchased:
                if ([SKPaymentQueue defaultQueue]) {
                    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
                }
                [self validateReceipt:transaction];
                
                break;
                
            case SKPaymentTransactionStateFailed:
                if ([SKPaymentQueue defaultQueue]) {
                    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
                }
                if(self.TransactionFailed){
                    self.TransactionFailed(@"transaction failed", NO);
                }
                break;
                
            case SKPaymentTransactionStateRestored:
                self.isRestoring = YES;
                if ([SKPaymentQueue defaultQueue]) {
                    [[SKPaymentQueue defaultQueue] finishTransaction:transaction];
                }
                break;
                
            default:
                break;
        }
    }
}
- (void)validateReceipt:(SKPaymentTransaction *)transaction {
    
    __weak typeof(self)weakself = self;
    
    NSData *receiptData = [NSData dataWithContentsOfURL:[[NSBundle mainBundle] appStoreReceiptURL]];
    NSString *receiptBase64 = [receiptData base64EncodedStringWithOptions:0];
    NSDictionary *params = @{@"receipt-data": receiptBase64?:@"",@"password":APP_Secret_Key};
    
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.requestSerializer = [AFJSONRequestSerializer serializer];
    manager.responseSerializer = [AFJSONResponseSerializer serializer];
    
    
    NSString *requestURL = nil;
    if(self.production)
    {
        requestURL = @"https://buy.itunes.apple.com/verifyReceipt";
    }
    else {
        requestURL = @"https://sandbox.itunes.apple.com/verifyReceipt";
    }
    
    [manager POST:requestURL parameters:params headers:nil progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        // 请求成功，responseObject 包含了验证结果
        if(![responseObject isKindOfClass:[NSDictionary class]]){
            if(weakself.validateReceipt){
                weakself.validateReceipt(STRING(@"IAP_unknownmistake"),NO);
            }
            return;
        }
        DDIAPModel *responseModel = [DDIAPModel mj_objectWithKeyValues:responseObject];
        if (responseModel.status == 0) {
            [weakself handleModel:responseModel];
        } else {
            if(weakself.validateReceipt){
                weakself.validateReceipt(STRING(@"IAP_verificationfailed"),NO);
            }
        }
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        if(weakself.validateReceipt){
            weakself.validateReceipt(error.localizedDescription,NO);
        }
    }];
}

-(void)handleModel:(DDIAPModel *)responseModel{
    if(responseModel.latest_receipt_info.count > 0){
        for (latest_receipt_infoModel *model in responseModel.latest_receipt_info) {
            if(model.expires_date_ms.doubleValue > DDVipTool.expires_date_ms.doubleValue){
                DDVipTool.expires_date_ms = model.expires_date_ms;
                break;
            }
        }
        NSDate *datenow = [NSDate date];
        NSString *timeSp = [NSString stringWithFormat:@"%ld", (long)[datenow timeIntervalSince1970]*1000];
        if(DDVipTool.expires_date_ms.doubleValue >timeSp.doubleValue){
            DDVipTool.isVip = YES;
        }else{
            DDVipTool.isVip = NO;
        }
        [[NSNotificationCenter defaultCenter] postNotificationName:USER_VIP_Statue_Change object:nil];
        if(self.validateReceipt){
            self.validateReceipt(STRING(@"IAP_Congratulationsonyoursuccessfulpurchase"),YES);
        }
    }else{
        self.validateReceipt(STRING(@"IAP_Nosubscriptiondatayet"),NO);
    }
    
}
@end
