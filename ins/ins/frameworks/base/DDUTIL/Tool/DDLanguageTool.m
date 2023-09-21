//
//  DDLanguageTool.m
//  AIChai
//
//  Created by DaVinci on 2023/6/30.
//

#import "DDLanguageTool.h"
static NSString *const UWUserLanguageKey = @"UWUserLanguageKey";
static NSString *const UWUserSettingLanguageKey = @"UWUserFirstSettingLanguageKey";
@implementation DDLanguageTool
+ (NSString*)preferredLanguage
{
    NSUserDefaults* defs = [NSUserDefaults standardUserDefaults];
    NSArray* languages = [defs objectForKey:@"AppleLanguages"];
    NSString* preferredLang = [languages objectAtIndex:0];
    return preferredLang;
}
+ (void)setLanguage:(NSString *)languageCode {
    [NSBundle setLanguage:languageCode];
    [[NSUserDefaults standardUserDefaults] setObject:@[languageCode] forKey:@"AppleLanguages"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}
@end
