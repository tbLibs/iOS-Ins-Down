//
//  DDCaptionNodata_view.m
//  ins
//
//  Created by DaVinci on 2023/8/16.
//

#import "DDCaptionNodata_view.h"
#import "DDCationNoData_Cell.h"
@interface DDCaptionNodata_view()
@property (nonatomic, strong) UIImageView *content_imageView;
@property (nonatomic, strong) UILabel *title_label;
@property (nonatomic, strong) UILabel *describe_label;
@property (nonatomic, strong) DDCationNoData_Cell *conten_cell;

@property (nonatomic, strong) UILabel *title_label2;
@property (nonatomic, strong) UILabel *describe_label2;
@property (nonatomic, strong) DDCationNoData_Cell *conten_cell2;

@end
@implementation DDCaptionNodata_view

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [UIColor baseNavBackgroundColor];
        self.content_imageView = [[UIImageView alloc] init];
        self.content_imageView.image = [UIImage imageNamed:@"caption_nodata"];
        [self addSubview:self.content_imageView];
        [self.content_imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self);
            make.centerX.equalTo(self);
            make.size.mas_equalTo(CGSizeMake(74, 74));
        }];
        
        self.title_label = [[UILabel alloc] init];
        self.title_label.text = STRING(@"Caption_Nodata_title1");
        self.title_label.textColor = [UIColor colorWithHexString:@"#626262"];
        self.title_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_label.numberOfLines = 0;
        [self addSubview:self.title_label];
        [self.title_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.content_imageView.mas_bottom).offset(12);
            make.left.equalTo(self);
            make.right.equalTo(self);
        }];

        self.describe_label = [[UILabel alloc] init];
        self.describe_label.text = STRING(@"Caption_Nodata_describe1");
        self.describe_label.textColor = [UIColor colorWithHexString:@"#3A3A3A"];
        self.describe_label.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self addSubview:self.describe_label];
        [self.describe_label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.title_label.mas_bottom);
            make.left.equalTo(self);
            make.right.equalTo(self);
        }];
        
        self.conten_cell = [[DDCationNoData_Cell alloc] init];
        [self addSubview:self.conten_cell];
        [self.conten_cell mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.describe_label.mas_bottom).offset(10);
            make.left.equalTo(self);
            make.right.equalTo(self);
            make.height.mas_equalTo(220);
        }];
        
        
    
        
        self.title_label2 = [[UILabel alloc] init];
        self.title_label2.text = STRING(@"Caption_Nodata_title2");
        self.title_label2.textColor = [UIColor colorWithHexString:@"#626262"];
        self.title_label2.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        self.title_label2.numberOfLines = 0;
        [self addSubview:self.title_label2];
        [self.title_label2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.conten_cell.mas_bottom).offset(12);
            make.left.equalTo(self);
            make.right.equalTo(self);
        }];

        self.describe_label2 = [[UILabel alloc] init];
        self.describe_label2.text = STRING(@"Caption_Nodata_describe2");
        self.describe_label2.textColor = [UIColor colorWithHexString:@"#3A3A3A"];
        self.describe_label2.font = [UIFont fontWithName:@"Poppins-Regular" size:15];
        [self addSubview:self.describe_label2];
        [self.describe_label2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.title_label2.mas_bottom);
            make.left.equalTo(self);
            make.right.equalTo(self);
        }];
        
        self.conten_cell2 = [[DDCationNoData_Cell alloc] init];
        [self addSubview:self.conten_cell2];
        [self.conten_cell2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.describe_label2.mas_bottom).offset(10);
            make.left.equalTo(self);
            make.right.equalTo(self);
            make.height.mas_equalTo(220);
        }];
        
        
        
        self.conten_cell.search_title_Label.text = STRING(@"Caption_Nodata_Search_title1");
        self.conten_cell.cell1_title_Label.text = STRING(@"Caption_Nodata_Search_title1_content1");
        self.conten_cell.cell2_title_Label.text = STRING(@"Caption_Nodata_Search_title1_content2");
        
        self.conten_cell2.search_title_Label.text = STRING(@"Caption_Nodata_Search_title2");;
        self.conten_cell2.cell1_title_Label.text = STRING(@"Caption_Nodata_Search_title2_content1");;
        self.conten_cell2.cell2_title_Label.text = STRING(@"Caption_Nodata_Search_title2_content2");;
    }
    return self;
}

@end
