//
//  DDHasTagsDetailTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/8/11.
//

#import "DDHasTagsDetailTableViewCell.h"
@interface DDHasTagsDetailTableViewCell()
@property(nonatomic, strong) UILabel *title_label;
@property(nonatomic, strong) UIView *content_view;
@property(nonatomic, strong) UILabel *tags_label;

//@property(nonatomic, strong) UIView *tags_content_view;
@end
@implementation DDHasTagsDetailTableViewCell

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
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        self.backgroundColor = [UIColor baseViewBackgroundColor];
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];;
        
        
        self.content_view = [[UIView alloc] init];
        [self.contentView addSubview:self.content_view];
        self.content_view.sui_cornerRadius = 10;
        self.content_view.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.content_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.contentView).offset(20);
            make.left.equalTo(self.contentView).offset(20);
            make.right.equalTo(self.contentView).offset(-20);
            make.bottom.equalTo(self.contentView);
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.textColor = [UIColor colorWithHexString:@"#FFFFFF"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Medium" size:20];
        self.title_label.text = @"japan";
        [self.content_view addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.content_view).offset(15);
            make.left.equalTo(self.content_view).offset(15);
        }];
        self.tags_label = [[UILabel alloc] init];
        self.tags_label.textColor = [UIColor colorWithHexString:@"#3797EF"];
        self.tags_label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
        self.tags_label.numberOfLines = 0;
        [self.content_view addSubview:self.tags_label];
        [self.tags_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.title_label.mas_bottom).offset(15);
            make.left.equalTo(self.content_view).offset(15);
            make.right.equalTo(self.content_view).offset(-15);
        }];
        
//
//        self.tags_content_view = [[UIView alloc] init];
//        self.tags_content_view.backgroundColor = [UIColor redColor];
//        [self.content_view addSubview:self.tags_content_view];
//        [self.tags_content_view mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.equalTo(self.title_label.mas_bottom).offset(15);
//            make.left.equalTo(self.content_view);
//            make.right.equalTo(self.content_view);
//            make.bottom.equalTo(self.content_view).offset(-20);
////            make.height.equalTo(@300);
//        }];
        
        
        
        self.tags_copy_button = [UIButton buttonWithType:UIButtonTypeCustom];
        self.tags_copy_button.backgroundColor = [UIColor colorWithHexString:@"#3797EF"];
        self.tags_copy_button.sui_cornerRadius  = 21;
        [self.tags_copy_button setImage:[UIImage imageNamed:@"hashtagscopy"] forState:UIControlStateNormal];
        [self.tags_copy_button setTitle:STRING(@"Hashtags_HashtagsDetail_Copy") forState:UIControlStateNormal];
        [self.tags_copy_button setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        self.tags_copy_button.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        
        [self.tags_copy_button setTitleEdgeInsets:UIEdgeInsetsMake(0, 0, 0, -5)];
        [self.tags_copy_button setImageEdgeInsets:UIEdgeInsetsMake(0, 0, 0, 5)];
        [self.content_view addSubview:self.tags_copy_button];
        [self.tags_copy_button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.tags_label.mas_bottom).offset(15);
            make.size.mas_equalTo(CGSizeMake(130, 42));
            make.left.equalTo(self.content_view).offset(15);
            make.bottom.equalTo(self.content_view).offset(-20);
        }];

        self.tags_share_button = [UIButton buttonWithType:UIButtonTypeCustom];
        self.tags_share_button.backgroundColor = [UIColor colorWithHexString:@"#FFA72D"];
        self.tags_share_button.sui_cornerRadius  = 21;
        [self.tags_share_button setImage:[UIImage imageNamed:@"hastags_share"] forState:UIControlStateNormal];
        [self.tags_share_button setTitle:STRING(@"Hashtags_HashtagsDetail_Share") forState:UIControlStateNormal];
        [self.tags_share_button setTitleColor:[UIColor colorWithHexString:@"#FFFFFF"] forState:UIControlStateNormal];
        self.tags_share_button.titleLabel.font = [UIFont fontWithName:@"Poppins-Medium" size:18];
        [self.tags_share_button setTitleEdgeInsets:UIEdgeInsetsMake(0, 0, 0, -5)];
        [self.tags_share_button setImageEdgeInsets:UIEdgeInsetsMake(0, 0, 0, 5)];
        [self.content_view addSubview:self.tags_share_button];
        [self.tags_share_button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(CGSizeMake(130, 42));
            make.right.equalTo(self.content_view).offset(-15);
            make.bottom.equalTo(self.content_view).offset(-20);
        }];
        
        __weak typeof(self)weakself = self;
        [self.tags_copy_button sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            if (weakself.callBackCopy) {
                weakself.callBackCopy(weakself.tags_label.text);
            }
        }];
        [self.tags_share_button sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            if (weakself.callBackShare) {
                weakself.callBackShare(weakself.tags_label.text);
            }
        }];
        
    }
    return self;
}

-(void)fillCell:(NSArray *)array title:(NSString *)title{
//    __weak typeof(self)weakself = self;
    NSString *title_string = title;
    if(array.count > 2){
        title_string = [array componentsJoinedByString:@"#"];
    }
    
    self.title_label.text = title;
    self.tags_label.text = [NSString stringWithFormat:@"#%@",title_string];
    
//    [array enumerateObjectsUsingBlock:^(NSString *  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
//
//        UILabel *label = [weakself creatlabel:obj];
//        [weakself.content_view addSubview:label];
//
//        CGFloat width = [obj sui_GETWidthWithFont:label.font constrainedToHeight:33];
//        UILabel *preLabel;
//        [label mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.equalTo(weakself.title_label.mas_bottom).offset(15);
//            make.left.equalTo(weakself.content_view).offset(15);
//            make.width.equalTo(@(width+24));
//            make.height.equalTo(@33);
////                make.bottom.equalTo(weakself.contentView).offset(-20);
//        }];
//
//
////        if(idx == 0){
////            [label mas_makeConstraints:^(MASConstraintMaker *make) {
////                make.top.equalTo(weakself.tags_content_view).offset(15);
////                make.left.equalTo(weakself.tags_content_view).offset(15);
////                make.width.equalTo(@(width+24));
////                make.height.equalTo(@33);
////            }];
////
////        }else{
//
////            if((preLabel.sui_x + width) > (SCREENW-30)){
////                [label mas_makeConstraints:^(MASConstraintMaker *make) {
////                    make.top.equalTo(preLabel.mas_bottom).offset(15);
////                    make.left.equalTo(weakself.tags_content_view).offset(15);
////                    make.width.equalTo(@(width+24));
////                    make.height.equalTo(@33);
////                }];
////            }else{
////                [label mas_makeConstraints:^(MASConstraintMaker *make) {
////                    make.top.equalTo(preLabel);
////                    make.left.equalTo(preLabel.mas_right).offset(15);
////                    make.width.equalTo(@(width+24));
////                    make.height.equalTo(@33);
////                }];
////            }
////
////
////
////
////        }
//
//        if(idx == array.count-1){
//            [label mas_updateConstraints:^(MASConstraintMaker *make) {
//                make.bottom.equalTo(weakself.content_view.mas_bottom).offset(-15);
//            }];
//        }
////       preLabel = label;
////       [preLabel layoutIfNeeded];
//    }];
}

-(UILabel *)creatlabel:(NSString *)title{
    UILabel *label = [[UILabel alloc] init];
    label.sui_cornerRadius = 10;
    label.sui_borderColor = [UIColor colorWithHexString:@"#3797EF"];
    label.sui_borderWidth  = 1;
    
    label.textColor = [UIColor colorWithHexString:@"#3797EF"];
    label.font = [UIFont fontWithName:@"Poppins-Regular" size:13];
    label.text = title;
    
    label.numberOfLines = 0;
    label.textAlignment = NSTextAlignmentCenter;
    
//    label.translatesAutoresizingMaskIntoConstraints = NO;
    return label;
}
@end
