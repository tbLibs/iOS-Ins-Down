//
//  DDRepostTableViewCell.h
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import <UIKit/UIKit.h>
#import "DDRepostModel.h"
NS_ASSUME_NONNULL_BEGIN

@interface DDRepostTableViewCell : UITableViewCell
-(void)fillCell:(DDRepostModel *)model;
@end

NS_ASSUME_NONNULL_END
