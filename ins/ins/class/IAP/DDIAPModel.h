//
//  DDIAPModel.h
//  ins
//
//  Created by DaVinci on 2023/9/26.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@interface latest_receipt_infoModel : NSObject

@property(nonatomic,copy) NSString *expires_date_ms;
@end
@interface DDIAPModel : NSObject
@property(nonatomic,assign) BOOL status;
@property(nonatomic,copy) NSArray *latest_receipt_info;
@end

NS_ASSUME_NONNULL_END
