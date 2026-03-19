//
//  TemplateCell.h
//  Cited
//
//  Created by Michael Spade on 7/2/16.
//  Copyright © 2016 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>

@interface TemplateCell : UITableViewCell

@property (strong, nonatomic) IBOutlet UILabel *nameLabel;
@property (strong, nonatomic) IBOutlet UILabel *dateLabel;
@property (strong, nonatomic) IBOutlet UITextView *nameTextview;
@property (weak, nonatomic) IBOutlet UIView *templateCellView;

@end

