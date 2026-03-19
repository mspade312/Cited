//
//  MultiCiteList.h
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//

#import <UIKit/UIKit.h>
#import "CoreDataTableController.h"
#import "Citation+CoreDataProperties.h"
#import "Citation+CoreDataClass.h"
#import "MultiTemplates.h"
#import "EditMultiCite.h"

@interface MultiCiteList : CoreDataTableController

@property (strong, nonatomic) NSFetchedResultsController *fetchedResultsController;
@property (strong, nonatomic) NSManagedObjectContext *managedObjectContext;
@property (strong, nonatomic) Citation *selectedName;
@property (strong, nonatomic) Citation *selectedCite;

@end
