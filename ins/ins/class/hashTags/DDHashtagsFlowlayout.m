//
//  DDHashtagsFlowlayout.m
//  ins
//
//  Created by DaVinci on 2023/8/24.
//

#import "DDHashtagsFlowlayout.h"

@implementation DDHashtagsFlowlayout
- (NSArray<__kindof UICollectionViewLayoutAttributes *> *)layoutAttributesForElementsInRect:(CGRect)rect {
    NSArray *attris = [super layoutAttributesForElementsInRect:rect];
    for (int i = 0; i< attris.count; i++) {
        if (i>0) {
            UICollectionViewLayoutAttributes *curAtt = attris[i];
            UICollectionViewLayoutAttributes *preAtt = attris[i-1];
            if (curAtt.frame.origin.y == preAtt.frame.origin.y) {
                CGFloat curMaxX = curAtt.frame.origin.x+curAtt.frame.size.width;
                CGFloat preMaxX = preAtt.frame.origin.x+preAtt.frame.size.width;
                CGFloat targetX = preMaxX + self.minimumInteritemSpacing;
                if ((targetX < curMaxX) && (targetX+curAtt.frame.size.width) < self.collectionView.bounds.size.width) {
                    CGRect curFrame = curAtt.frame;
                    curFrame.origin.x = targetX;
                    curAtt.frame = curFrame;
                }
            }
        }
    }
    
    return attris;

}
@end
