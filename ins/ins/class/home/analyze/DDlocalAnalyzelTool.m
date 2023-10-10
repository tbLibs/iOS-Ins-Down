//
//  DDlocalAnalyzelTool.m
//  ins
//
//  Created by DaVinci on 2023/10/7.
//

#import "DDlocalAnalyzelTool.h"

@implementation DDlocalAnalyzelTool
-(void)scanUrl:(NSString *)url withCompletionBlock:(void(^)(NSString *, NSError *))completionBlock{

    NSURLRequest *request = [NSURLRequest requestWithURL:[NSURL URLWithString:url]];
    [[[NSURLSession sharedSession] dataTaskWithRequest:request completionHandler:^(NSData * _Nullable data, NSURLResponse * _Nullable response, NSError * _Nullable error) {
            
            if (error || !data)
            {
                // something went wrong
                NSError *error = [NSError errorWithDomain:@"DownloadFailed"
                                                     code:-1
                                                 userInfo:@{ NSLocalizedFailureReasonErrorKey : NSLocalizedString(@"Invalid url",nil)}];
                completionBlock(nil,error);
                return;
            }
            NSString *html = [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
            NSScanner *scanner = [NSScanner scannerWithString:html];
            NSString *jsonString = nil;
            NSString *targetString = @"<script type=\"application/ld+json\"";
            [scanner scanUpToString:targetString intoString:nil];
            NSCharacterSet *charset = [NSCharacterSet characterSetWithCharactersInString:@">"];
            NSCharacterSet *charset1 = [NSCharacterSet characterSetWithCharactersInString:@"["];
            [scanner scanUpToCharactersFromSet:charset intoString:nil];
            [scanner scanUpToCharactersFromSet:charset1 intoString:nil];
            [scanner scanUpToString:@"</script><" intoString:&jsonString];
            
            if(jsonString.length > 0){
                
                completionBlock(jsonString,nil);
            }else{
                NSError *error = [NSError errorWithDomain:@"ParsingFailed"
                                                     code:-2
                                                 userInfo:@{ NSLocalizedFailureReasonErrorKey : NSLocalizedString(@"parsing failed",nil)}];
                completionBlock(nil,error);
            }
            
        }] resume];
}
@end
