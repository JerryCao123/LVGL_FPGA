/*
 * timer.h
 *
 *  Created on: 2025Äê8ÔÂ16ÈÕ
 *      Author: DELL
 */

#ifndef SRC_TIMER_TIMER_H_
#define SRC_TIMER_TIMER_H_

#include "xparameters.h"
#include "xscutimer.h"
#include "xscugic.h"
#include "xgpiops.h"
#include "xil_exception.h"
#include "xil_printf.h"
int timer_init(XScuGic *intc_ptr);


#endif /* SRC_TIMER_TIMER_H_ */
