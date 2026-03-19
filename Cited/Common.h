//
//  Common.h
//  Cited
//
//  Created by Michael Spade on 8/7/13.
//  Copyright (c) 2013 Spade Apps, LLC. All rights reserved.
//

#import <Foundation/Foundation.h>

//1
void drawLinearGradient(CGContextRef context, CGRect rect, CGColorRef startColor, CGColorRef endColor);
//2
CGRect rectFor1PxStroke(CGRect rect);
//3
void draw1PxStroke(CGContextRef context, CGPoint startPoint, CGPoint endPoint, CGColorRef color);

//4
void drawGlossAndGradient(CGContextRef context, CGRect rect, CGColorRef startColor, CGColorRef endColor);