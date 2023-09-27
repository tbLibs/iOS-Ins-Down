//
//  DDRepostDetailTableViewCell_style_1.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailTableViewCell_style_1.h"
#import "DDRepostDetai_style_1_CollectionViewCell.h"
@interface DDRepostDetailTableViewCell_style_1()<UICollectionViewDelegate,UICollectionViewDataSource>
@property(nonatomic, strong) UICollectionView *collectionView;
@property(nonatomic, strong) NSArray *dataArray;
@property(nonatomic, assign) NSInteger select_idx;
@end
@implementation DDRepostDetailTableViewCell_style_1

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if(self){
        if(DDVipTool.isVip){
            self.select_idx = 0;
        }else{
            self.select_idx = 1;
        }
        
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.line = [[UIView alloc] init];
        self.line.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:self.line];
        [self.line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.equalTo(self.contentView);
            make.height.mas_equalTo(1);
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        self.title_label.text = STRING(@"RepostVideo_Detail_MarkPosition");
        [self.contentView addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(12);
            make.left.equalTo(self.contentView).offset(21);
        }];
        
        [self.contentView addSubview:self.collectionView];
        
    }
    
    
    return self;
}


-(UICollectionView *)collectionView{
    if(!_collectionView){
        UICollectionViewFlowLayout *flowLayout = [[UICollectionViewFlowLayout alloc] init];
        flowLayout.minimumLineSpacing = 10;
        flowLayout.itemSize = CGSizeMake(110, 77);
        flowLayout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectMake(20,50, SCREENW-20, 77) collectionViewLayout:flowLayout];
        _collectionView.backgroundColor = [UIColor clearColor];
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.showsVerticalScrollIndicator = NO;
        [_collectionView registerClass:[DDRepostDetai_style_1_CollectionViewCell class] forCellWithReuseIdentifier:@"DDRepostDetai_style_1_CollectionViewCell"];
        
        _collectionView.dataSource = self;
        _collectionView.delegate = self;
    }
    
    
    return _collectionView;
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count;
   
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    DDRepostDetai_style_1_CollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"DDRepostDetai_style_1_CollectionViewCell" forIndexPath:indexPath];
    NSDictionary *dict = self.dataArray[indexPath.row];
    cell.title_label.text = dict[@"name"];
    cell.content_imageView.image = [UIImage imageNamed:dict[@"iv"]];
    if(self.select_idx == indexPath.row){
        cell.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
    }else{
        cell.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
    }
    return cell;
}
- (UIEdgeInsets)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout insetForSectionAtIndex:(NSInteger)section{
    return UIEdgeInsetsMake(0, 0, 0, 0);
}
-(NSArray *)dataArray{
    if(!_dataArray){
        _dataArray = @[
            @{@"name":STRING(@"RepostVideo_Detail_Nowatermark"),@"iv":@"MarkPosition_NoWatermark",@"style":@(MarkPosition_NoWatermark)},
            @{@"name":STRING(@"RepostVideo_Detail_LowerLeft"),@"iv":@"MarkPosition_LowerLeft",@"style":@(MarkPosition_BottomLeft)},
            @{@"name":STRING(@"RepostVideo_Detail_LowerRight"),@"iv":@"MarkPosition_LowerRight",@"style":@(MarkPosition_BottomRight)},
            @{@"name":STRING(@"RepostVideo_Detail_TopLeft"),@"iv":@"MarkPosition_TopLeft",@"style":@(MarkPosition_TopLeft)},
            @{@"name":STRING(@"RepostVideo_Detail_TopRight"),@"iv":@"MarkPosition_TopRight",@"style":@(MarkPosition_TopRight)},
        ];
    }
    return _dataArray;
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if(indexPath.row == 0){
        if(!DDVipTool.isVip){
            [[DDAnalyzeTool shareInstance] track:@"pro_plan_show" properties:@{ @"source": @"nowatermark"}];
            return  [DDTool pushIAPViewController];
        };
        
    }
    
    self.select_idx = indexPath.row;
    [self.collectionView reloadData];
    if(self.callBack){
        self.callBack(self.select_idx);
    }
   
}
@end
