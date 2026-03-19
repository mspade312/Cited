//
//  Citation+CoreDataProperties.m
//  Cited
//
//  Created by Michael Spade on 6/30/19.
//  Copyright © 2019 Spade Apps, LLC. All rights reserved.
//
//

#import "Citation+CoreDataProperties.h"

@implementation Citation (CoreDataProperties)

+ (NSFetchRequest<Citation *> *)fetchRequest {
	return [NSFetchRequest fetchRequestWithEntityName:@"Citation"];
}

@dynamic author;
@dynamic date;
@dynamic format;
@dynamic name;
@dynamic text;
@dynamic type;

@end
