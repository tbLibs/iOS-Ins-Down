//
//  DDRepostDetailTableViewCell_style_0.m
//  ins
//
//  Created by DaVinci on 2023/7/31.
//

#import "DDRepostDetailTableViewCell_style_0.h"

@implementation DDRepostDetailTableViewCell_style_0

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
        self.title_label.text = STRING(@"RepostVideo_Detail_MarkColor");
        [self.contentView addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.left.equalTo(self.contentView).offset(21);
        }];
        
        self.dark_View = [[UIView alloc] init];
        self.dark_View.backgroundColor = [UIColor clearColor];
        self.dark_View.sui_cornerRadius = 16.5;
        self.dark_View.sui_borderColor = [UIColor colorWithHexString:@"#3797EF"];
        self.dark_View.sui_borderWidth = 1;
        
        
        [self.contentView addSubview:self.dark_View];
        [self.dark_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.size.equalTo(@(CGSizeMake(33, 33)));
            make.right.equalTo(self.contentView).offset(-21);
        }];
        
        
        self.dark_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"markColor_dark"]];
        [self.contentView addSubview:self.dark_imageView];
        [self.dark_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(self.dark_View);
            make.size.mas_equalTo(CGSizeMake(27, 27));
            
        }];
        
        
        
        self.light_View = [[UIView alloc] init];
        self.light_View.backgroundColor = [UIColor clearColor];
        self.light_View.sui_cornerRadius = 16.5;
        self.light_View.sui_borderColor = [UIColor colorWithHexString:@"#3797EF"];
        self.light_View.sui_borderWidth = 1;
        
        
        [self.contentView addSubview:self.light_View];
        [self.light_View mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self.contentView);
            make.size.equalTo(@(CGSizeMake(33, 33)));
            make.right.equalTo(self.dark_View.mas_left).offset(-21);
        }];
        self.light_imageView = [[UIImageView alloc] initWithImage:[UIImage imageNamed:@"markColor_light"]];
        [self.contentView addSubview:self.light_imageView];
        [self.light_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.equalTo(self.light_View);
            make.size.mas_equalTo(CGSizeMake(27, 27));
            
        }];
        
        __weak typeof(self)weakself = self;
        [self.light_imageView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            weakself.light_View.hidden = NO;
            weakself.dark_View.hidden = YES;
            if(weakself.callBack){
                weakself.callBack(WarterMark_Light);
            }
        }];
        
       
        [self.dark_imageView sui_addTapGes:^(UITapGestureRecognizer * _Nonnull cTapGes) {
            weakself.light_View.hidden = YES;
            weakself.dark_View.hidden = NO;
            if(weakself.callBack){
                weakself.callBack(WarterMark_Dark);
            }
        }];
    }
    
    
    return self;
}

-(void)setWarterMarkStyle:(WarterMarkStyle )WarterMarkStyle{
    _WarterMarkStyle = WarterMarkStyle;
    if(WarterMarkStyle == WarterMark_Light){
        self.light_View.hidden = NO;
        self.dark_View.hidden = YES;
        
    }else{
        self.light_View.hidden = YES;
        self.dark_View.hidden = NO;
    }
}
@end
