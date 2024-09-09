//
//  DDRepostLoadingTableViewCell.m
//  ins
//
//  Created by DaVinci on 2023/7/28.
//

#import "DDRepostLoadingTableViewCell.h"
@interface DDRepostLoadingTableViewCell()
@end
@implementation DDRepostLoadingTableViewCell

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
        
        self.contentView.backgroundColor = [UIColor baseViewBackgroundColor];
        
        UIView *view1= [[UIView alloc] init];
        view1.sui_cornerRadius = 10;
        view1.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view1];
        [view1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView).offset(21);
            make.top.equalTo(self.contentView).offset(18);
            make.size.mas_equalTo(CGSizeMake(92, 92));
        }];
        UIView *view2= [[UIView alloc] init];
        view2.sui_cornerRadius = 4;
        view2.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view2];
        [view2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-90);
            make.top.equalTo(view1);
            make.height.mas_equalTo(18);
        }];
        UIView *view3= [[UIView alloc] init];
        view3.sui_cornerRadius = 3;
        view3.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view3];
        [view3 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-20);
            make.top.equalTo(view2.mas_bottom).offset(15);
            make.height.mas_equalTo(13);
        }];
        
        
        UIView *view4= [[UIView alloc] init];
        view4.sui_cornerRadius = 3;
        view4.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:view4];
        [view4 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(view1.mas_right).offset(15);
            make.right.equalTo(self.contentView).offset(-150);
            make.top.equalTo(view3.mas_bottom).offset(10);
            make.height.mas_equalTo(13);
        }];
        
        


        
        
        
        self.progewssView = [[UIProgressView alloc] init];
        [self.contentView addSubview:self.progewssView];
        [self.progewssView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(view1.mas_bottom).offset(25);
            make.left.equalTo(self.contentView).offset(21);
            make.right.equalTo(self.contentView).offset(-60);
            make.height.equalTo(@8);
        }];
        
        self.rate_Label = [[UILabel alloc] init];
        self.rate_Label.textColor =[[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.4];
        self.rate_Label.text = @"0%";
        self.rate_Label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self.contentView addSubview:self.rate_Label];
        [self.rate_Label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.progewssView);
            make.left.equalTo(self.progewssView.mas_right).offset(16);
        }];
        
        
        UIView *line= [[UIView alloc] init];
        line.backgroundColor = [[UIColor colorWithHexString:@"#FFFFFF"] colorWithAlphaComponent:0.1];
        [self.contentView addSubview:line];
        [line mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.contentView);
            make.right.equalTo(self.contentView);
            make.bottom.equalTo(self.contentView);
            make.height.mas_equalTo(1);
        }];
        
      
    }
    return self;
}
@end
