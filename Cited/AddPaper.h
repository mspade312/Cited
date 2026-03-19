//
//  AddPaper.h
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "Citation+CoreDataProperties.h"
#import "Citation+CoreDataClass.h"

@interface AddPaper : UITableViewController<UITextFieldDelegate>

@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;

@end

