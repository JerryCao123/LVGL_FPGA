/**
 * @file lv_port_indev_templ.c
 *
 */

/*Copy this file as "lv_port_indev.c" and set this value to "1" to enable content*/
#if 1

  #include "lv_port_indev_template.h"
  #include "../../lvgl.h"
  #include "../../../../../src/TOUCH/touch.h"

  static void touchpad_init(void);
  static void touchpad_read(lv_indev_drv_t * indev_drv, lv_indev_data_t * data);
  static bool touchpad_is_pressed(void);
  static void touchpad_get_xy(lv_coord_t * x, lv_coord_t * y);

 lv_indev_t * indev_touchpad;

 void lv_port_indev_init(void)
 {

     static lv_indev_drv_t indev_drv;

     /*Initialize your touchpad if you have*/
     touchpad_init();

     /*Register a touchpad input device*/
     lv_indev_drv_init(&indev_drv);
     indev_drv.type = LV_INDEV_TYPE_POINTER;
     indev_drv.read_cb = touchpad_read;


     indev_touchpad = lv_indev_drv_register(&indev_drv);
 }

 /*Initialize your touchpad*/
 static void touchpad_init(void)
 {
     /*Your code comes here*/
  tp_dev.init();//&#254;
 }

 /*Will be called by the library to read the touchpad*/
 static void touchpad_read(lv_indev_drv_t * indev_drv, lv_indev_data_t * data)
 {
     static lv_coord_t last_x = 0;
     static lv_coord_t last_y = 0;

     /*Save the pressed coordinates and the state*/
     if(touchpad_is_pressed()) {
         touchpad_get_xy(&last_x, &last_y);
         data->state = LV_INDEV_STATE_PR;
     } else {
         data->state = LV_INDEV_STATE_REL;
     }

//     static uint32_t debug_cnt = 0;
//         if(debug_cnt % 10 == 0) {  // 每10次采样打印一次（避免刷屏）
//             printf("Touch: pressed=%d, x=%d, y=%d\n", data->state, last_x, last_y);
//             debug_cnt = 0;
//         }

     /*Set the last pressed coordinates*/
     data->point.x = last_y;
     data->point.y =480- last_x;  //凑出来的，要根据touchtype来配置，配置了横屏时，xy反了，x始终超不过480。
 }

 /*Return true is the touchpad is pressed*/
 static bool touchpad_is_pressed(void)
 {
     /*Your code comes here*/

  tp_dev.scan();

  if (tp_dev.sta & TP_PRES_DOWN)
  {
      return true;
  }

     return false;
 }

 /*Get the x and y coordinates if the touchpad is pressed*/
 static void touchpad_get_xy(lv_coord_t * x, lv_coord_t * y)
 {
     /*Your code comes here*/

     (*x) = tp_dev.x[0];
     (*y) = tp_dev.y[0];
 }

 #else /*Enable this file at the top*/

 /*This dummy typedef exists purely to silence -Wpedantic.*/
 typedef int keep_pedantic_happy;
 #endif
