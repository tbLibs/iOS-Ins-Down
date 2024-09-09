//
//  ASDESTools.m
//  DES加密和解密
//
//  Created by Mac on 2020/4/15.
//  Copyright © 2020 Mac. All rights reserved.
//

#import "ASDESTools.h"
#import <CommonCrypto/CommonCryptor.h>

#define kASDESKEY  @"20230724"

/// 两个iv任选其一，必须要和你的后台对应。（CBC模式）
const Byte iv[] = {'5','1','4','3','9','8','2','1'};


const Byte gptIv[] = {'0','0','5','1','4','3','2','1'};


@implementation ASDESTools

//**************************CBC模式*********************************

/// 需要初始化iv的DES加密。（CBC模式）
+ (NSString *)encodeDesCBCWithString:(NSString*)stringCBC {
    
    NSData*data;
//    NSString*ciphertext =nil;
    NSData *textData = [stringCBC dataUsingEncoding:NSUTF8StringEncoding];
    NSUInteger dataLength = [textData length];
    unsigned char buffer[1024];
    
    memset(buffer,0,sizeof(char));
    size_t numBytesEncrypted = 0;
    CCCryptorStatus cryptStatus = CCCrypt(kCCEncrypt, kCCAlgorithmDES,
                                          kCCOptionPKCS7Padding ,
                                          [kASDESKEY UTF8String],kCCKeySizeDES,
                                          iv,
                                          [textData bytes], dataLength,
                                          buffer,1024,
                                          &numBytesEncrypted);
    
    if(cryptStatus ==kCCSuccess) {
        
        data = [NSData dataWithBytes:buffer length:(NSUInteger)numBytesEncrypted];
    }
    
    NSString *result = [data base64EncodedStringWithOptions:NSDataBase64Encoding64CharacterLineLength];
    
    return result;
    
    
}

/// 需要初始化iv的DES解密。（CBC模式）
+ (NSString*)decodeDesCBCWithString:(NSString *)stringCBC {
    NSString*plaintext =nil;
    NSData *cipherdata = [[NSData alloc] initWithBase64EncodedString:stringCBC options:NSDataBase64DecodingIgnoreUnknownCharacters];
    size_t numBytesDecrypted = 0;
    
    NSMutableData *decryptedData = [NSMutableData dataWithLength:stringCBC.length + kCCBlockSizeAES128];
    CCCryptorStatus cryptStatus = CCCrypt(kCCDecrypt, kCCAlgorithmDES,
                                          kCCOptionPKCS7Padding ,
                                          [kASDESKEY UTF8String],kCCKeySizeDES,
                                          iv,
                                          [cipherdata bytes], [cipherdata length],
                                          decryptedData.mutableBytes,    // encrypted data out
                                          decryptedData.length,
                                          &numBytesDecrypted);
    
    if (cryptStatus ==kCCSuccess) {
        decryptedData.length = numBytesDecrypted;
        plaintext = [[NSString alloc]initWithData:decryptedData encoding:NSUTF8StringEncoding];
    }
    
    return plaintext;
    
}
+ (NSString*)GPTdecodeDesCBCWithString:(NSString *)stringCBC {
    NSString*plaintext =nil;
    NSData *cipherdata = [[NSData alloc] initWithBase64EncodedString:stringCBC options:NSDataBase64DecodingIgnoreUnknownCharacters];
    size_t numBytesDecrypted = 0;
    
    NSMutableData *decryptedData = [NSMutableData dataWithLength:stringCBC.length + kCCBlockSizeAES128];
    CCCryptorStatus cryptStatus = CCCrypt(kCCDecrypt, kCCAlgorithmDES,
                                          kCCOptionPKCS7Padding ,
                                          [@"20190826" UTF8String],kCCKeySizeDES,
                                          gptIv,
                                          [cipherdata bytes], [cipherdata length],
                                          decryptedData.mutableBytes,    // encrypted data out
                                          decryptedData.length,
                                          &numBytesDecrypted);
    
    if (cryptStatus ==kCCSuccess) {
        decryptedData.length = numBytesDecrypted;
        plaintext = [[NSString alloc]initWithData:decryptedData encoding:NSUTF8StringEncoding];
    }
  
    return plaintext;
    
}

//**************************ECB模式*********************************


/// 不需要初始化iv的DES加密。（ECB模式）
+ (NSString *)encodeDesECBWithString:(NSString*)stringECB {
    
    NSData*data;
//    NSString*ciphertext =nil;
    NSData *textData = [stringECB dataUsingEncoding:NSUTF8StringEncoding];
    NSUInteger dataLength = [textData length];
    unsigned char buffer[1024];
    
    memset(buffer,0,sizeof(char));
    size_t numBytesEncrypted = 0;
    CCCryptorStatus cryptStatus = CCCrypt(kCCEncrypt, kCCAlgorithmDES,
                                          kCCOptionPKCS7Padding | kCCOptionECBMode,
                                          [kASDESKEY UTF8String],kCCKeySizeDES,
                                          NULL,
                                          [textData bytes], dataLength,
                                          buffer,1024,
                                          &numBytesEncrypted);
    if(cryptStatus ==kCCSuccess) {
        
        data = [NSData dataWithBytes:buffer length:(NSUInteger)numBytesEncrypted];
    }
    
    NSString *result = [data base64EncodedStringWithOptions:NSDataBase64Encoding64CharacterLineLength];
    
    return result;
    
}

/// 不需要初始化iv的DES解密。（ECB模式）
+ (NSString*)decodeDesECBWithString:(NSString *)stringECB {
    
//    NSData*plaindata = nil;
    NSString*plaintext = nil;
    //    NSData *cipherdata = [GTMBase64 decodeString:stringECB];
    NSData *cipherdata = [[NSData alloc] initWithBase64EncodedString:stringECB options:NSDataBase64DecodingIgnoreUnknownCharacters];
    unsigned char buffer[1024];
    
    memset(buffer,0,sizeof(char));
    size_t numBytesDecrypted = 0;
    CCCryptorStatus cryptStatus = CCCrypt(kCCDecrypt, kCCAlgorithmDES,
                                          kCCOptionPKCS7Padding | kCCOptionECBMode,
                                          [kASDESKEY UTF8String],kCCKeySizeDES,
                                          NULL,
                                          [cipherdata bytes], [cipherdata length],
                                          buffer,1024,
                                          &numBytesDecrypted);
    
    if (cryptStatus == kCCSuccess) {
        
        NSData*plaindata = [NSData dataWithBytes:buffer length:(NSUInteger)numBytesDecrypted];
        plaintext = [[NSString alloc]initWithData:plaindata encoding:NSUTF8StringEncoding];
    }
    return plaintext;
}








@end
