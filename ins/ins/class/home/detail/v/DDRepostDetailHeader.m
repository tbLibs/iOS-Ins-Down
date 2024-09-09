//
//  DDRepostDetailHeader.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailHeader.h"

#import "DDRepostDetaiMedialModel.h"

@interface DDRepostDetailHeader()<UICollectionViewDataSource,UICollectionViewDelegate>
@property (nonatomic, strong,readwrite) UICollectionView *collectionView;
@property (nonatomic, strong) UIPageControl *pageControl;
@end
@implementation DDRepostDetailHeader

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        [self addSubview:self.collectionView];
        [self addSubview:self.pageControl];
        [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.equalTo(self);
            make.top.equalTo(self.collectionView.mas_bottom).offset(2);
            make.size.mas_equalTo(CGSizeMake(SCREENW, 26));
        }];
    }
    return self;
}

-(UICollectionView *)collectionView{
    if(!_collectionView){
        UICollectionViewFlowLayout *flowLayout = [[UICollectionViewFlowLayout alloc] init];
        flowLayout.minimumLineSpacing = 0;
        flowLayout.itemSize = CGSizeMake(SCREENW, SCREENW);
        flowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(0,0, SCREENW, SCREENW) collectionViewLayout:flowLayout];
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.showsVerticalScrollIndicator = NO;
        _collectionView.pagingEnabled = YES;
        [_collectionView registerClass:[DDRepostDetailHeaderCollectionViewCell class] forCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell"];
        [_collectionView registerClass:[DDRepostDetailHeaderCollectionViewCell_vedio class] forCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell_vedio"];
        
        _collectionView.dataSource = self;
        _collectionView.delegate = self;
    }
    
    
    return _collectionView;
}
-(void)setDataArray:(NSArray *)dataArray{
    _dataArray = dataArray;
    self.pageControl.numberOfPages = self.dataArray.count;
}
-(UIPageControl *)pageControl{
    if(!_pageControl){
        _pageControl = [[UIPageControl alloc] init];
        _pageControl.backgroundColor = [UIColor baseViewBackgroundColor];
        _pageControl.numberOfPages = self.dataArray.count;
        _pageControl.pageIndicatorTintColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.5];
        _pageControl.currentPageIndicatorTintColor = [UIColor colorWithHexString:@"#3797EF"];
        
    }
    
    return _pageControl;
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
   
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
  
    if(indexPath.row <self.dataArray.count){
        DDRepostDetaiMedialModel *model = self.dataArray[indexPath.row];
        if([model.__typename isEqualToString:@"GraphImage"] || [model.__typename isEqualToString:@"photo"]){
            DDRepostDetailHeaderCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell" forIndexPath:indexPath];
            cell.WarterMarkStyle = _WarterMarkStyle;
            cell.markPositionStyle = _markPositionStyle;
            cell.WaterMark_view.name_label.text = self.repostModel.owner.username;
            [cell.WaterMark_view.avatar_imageView sd_setImageWithURL:[NSURL URLWithString:self.repostModel.owner.profile_pic_url]];
            [cell fillCell:model.display_url];
            return cell;
        }else{
            DDRepostDetailHeaderCollectionViewCell_vedio *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell_vedio" forIndexPath:indexPath];
            cell.repostStuate = self.repostModel.repostStuate;
            cell.urlStr = model.display_url;
            cell.WarterMarkStyle = _WarterMarkStyle;
            cell.markPositionStyle = _markPositionStyle;
            cell.WaterMark_view.name_label.text = self.repostModel.owner.username;
            [cell.WaterMark_view.avatar_imageView sd_setImageWithURL:[NSURL URLWithString:self.repostModel.owner.profile_pic_url]];
            return cell;
        }
       
    }else{
        DDRepostDetailHeaderCollectionViewCell_vedio *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"DDRepostDetailHeaderCollectionViewCell_vedio" forIndexPath:indexPath];
        return cell;
    }
}
- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout insetForSectionAtIndex:(NSInteger)section{
    return UIEdgeInsetsMake(0, 0, 0, 0);
}
//-(NSArray *)dataArray{
//    if(!_dataArray){
//        _dataArray = @[
//            @{@"name":@"No watermark",@"iv":@"MarkPosition_NoWatermark",@"style":@(MarkPosition_NoWatermark)},
//            @{@"name":@"Lower Left",@"iv":@"MarkPosition_LowerLeft",@"style":@(MarkPosition_BottomLeft)},
//            @{@"name":@"Lower Right",@"iv":@"MarkPosition_LowerRight",@"style":@(MarkPosition_BottomRight)},
//            @{@"name":@"Top Left",@"iv":@"MarkPosition_TopLeft",@"style":@(MarkPosition_TopLeft)},
//            @{@"name":@"Top Right",@"iv":@"MarkPosition_TopRight",@"style":@(MarkPosition_TopRight)},
//        ];
//    }
//    return _dataArray;
//}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
  
   
}
-(void)scrollViewDidScroll:(UIScrollView *)scrollView{
    
    
    NSInteger page = self.collectionView.contentOffset.x/SCREENW;
    self.pageControl.currentPage = page;
    
    if(self.callBack){
        self.callBack(page);
    }
    
}

-(void)switchWaterMark{
    NSArray *array = [self.collectionView visibleCells];
    for (UICollectionViewCell *cell in array) {
        if([cell isKindOfClass:[DDRepostDetailHeaderCollectionViewCell class]]){
            [(DDRepostDetailHeaderCollectionViewCell*)cell SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
        }else if ([cell isKindOfClass:[DDRepostDetailHeaderCollectionViewCell_vedio class]]){
            [(DDRepostDetailHeaderCollectionViewCell_vedio*)cell SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
        }
    }
}
-(void)collectionView:(UICollectionView *)collectionView willDisplayCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath{
    
        if([cell isKindOfClass:[DDRepostDetailHeaderCollectionViewCell class]]){
            self.WaterMark_view = ((DDRepostDetailHeaderCollectionViewCell*)cell).WaterMark_view;
            [(DDRepostDetailHeaderCollectionViewCell*)cell SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
        }else if ([cell isKindOfClass:[DDRepostDetailHeaderCollectionViewCell_vedio class]]){
            self.WaterMark_view = ((DDRepostDetailHeaderCollectionViewCell_vedio*)cell).WaterMark_view;
            [(DDRepostDetailHeaderCollectionViewCell_vedio*)cell SwitchWater_markMarkPositionStyle:self.markPositionStyle WarterMarkStyle:self.WarterMarkStyle];
        }
    
}

- (void)collectionView:(UICollectionView *)collectionView didEndDisplayingCell:(UICollectionViewCell *)cell forItemAtIndexPath:(NSIndexPath *)indexPath {
    if([cell isKindOfClass:[DDRepostDetailHeaderCollectionViewCell_vedio class]]){
        [((DDRepostDetailHeaderCollectionViewCell_vedio *)cell).avPlayerVC.player pause];
    }
}
@end
