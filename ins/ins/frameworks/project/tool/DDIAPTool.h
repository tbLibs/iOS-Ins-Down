//
//  DDIAPTool.h
//  ins
//
//  Created by DaVinci on 2023/9/26.
//

#import <Foundation/Foundation.h>
#import <StoreKit/StoreKit.h>
NS_ASSUME_NONNULL_BEGIN

@interface DDIAPTool : NSObject
+(instancetype)shareInstance;
@property(nonatomic, assign) BOOL production;
@property(nonatomic, copy) NSArray<SKProduct *> *products;
@property(nonatomic,copy,nullable) void(^validateReceipt)(NSString *error_string,BOOL success);
@property(nonatomic,copy,nullable) void(^TransactionFailed)(NSString *error_string,BOOL success);
@property(nonatomic,copy,nullable) void(^restoreCompleted)(NSString *error_string,BOOL success);
@property(nonatomic,copy,nullable) void(^productsRequest)(void);
//@property(nonatomic,copy,nullable) void(^productsRequest)(void);
- (NSString *)sharedSecretKey;
-(void)requestProduct;
-(void)checkPurchaseStatus;
-(void)buyPaymen:(SKPayment *)payment;
-(void)restorePaymen;
@end

NS_ASSUME_NONNULL_END
