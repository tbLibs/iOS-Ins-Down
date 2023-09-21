//
//  DDLanguageTool.h
//  AIChai
//
//  Created by DaVinci on 2023/6/30.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface DDLanguageTool : NSObject
+ (NSString*)preferredLanguage;
+ (void)setLanguage:(NSString *)languageCode;
@end

NS_ASSUME_NONNULL_END
