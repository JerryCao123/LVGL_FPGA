#include "my_gui.h"
#include "lvgl.h"
#include "play.h"
#include "puse.h"
#include "setting.h"
#include "wave.h"

//分页相关全局变量
#define TOTAL_PAGES 50
#define PAGE_ROWS 10

static uint8_t current_page=1;
static char table_data[TOTAL_PAGES][PAGE_ROWS][6][32]={0};

static lv_obj_t *main_screen;
static lv_obj_t *win;
static lv_obj_t *time;
static bool flag=true;
 lv_obj_t *data_table;  //新增：
static lv_obj_t *page_label;  // 新增：页码标签全局变量，直接记录标签对象

LV_IMG_DECLARE(play);
LV_IMG_DECLARE(puse);
LV_IMG_DECLARE(wave);
LV_IMG_DECLARE(setting);

//新增1；初始化表格数据
static void init_table_data(void)
{
    for (int page = 0; page < TOTAL_PAGES; page++)
   {  // 遍历50页
        for (int row = 0; row < PAGE_ROWS; row++)
       {   // 遍历每页10行
            int data_idx = page * PAGE_ROWS + row + 1;  // 数据编号（1~500）
//                       // 填充6列数据（NO.、Channel ID、Time、Level、Pulse、Counter）
            snprintf(table_data[page][row][0], 32, "%d", data_idx);          // NO.
//            snprintf(table_data[page][row][1], 32, "%d", (data_idx % 3) + 1); // Channel ID（1~3循环）
//            snprintf(table_data[page][row][2], 32, "2025/08/%02d %02d:%02d",  // Time
//                     (data_idx % 30) + 1, (data_idx % 24), (data_idx % 60));
//            snprintf(table_data[page][row][3], 32, "16~40V");                 // Level
//            snprintf(table_data[page][row][4], 32, "%dns", (data_idx % 500) + 50); // Pulse
//            snprintf(table_data[page][row][5], 32, "%d", data_idx * 5);       // Counter
        }
    }
}
//新增2：刷新当前页表格数据
static void refresh_table_page(void)
{
    if (data_table == NULL) return;
    int page_idx = current_page - 1;  // 数组索引从0开始，页码从1开始

    // 刷新当前页的10行数据（表格第0行是表头，数据从第1行开始）
    for (int row = 0; row < PAGE_ROWS; row++)
    {
        for (int col = 0; col < 6; col++)
         {  // 遍历6列
            lv_table_set_cell_value(data_table, row + 1, col, table_data[page_idx][row][col]);
        }
    }

    // 更新页码显示标签（需先创建，见后续代码）
   lv_label_set_text_fmt(page_label, "Page: %d/%d", current_page, TOTAL_PAGES);
}

//新增3：上一页按钮回调

static void prev_page_cb(lv_event_t *e)
{
    if (lv_event_get_code(e) != LV_EVENT_CLICKED) return;
    if (current_page > 1)
    {  // 边界判断：不能小于第1页
        current_page--;
        refresh_table_page(); // 刷新当前页数据
    }
}

//新增4：下一页按钮回调

static void next_page_cb(lv_event_t *e)
{
    if (lv_event_get_code(e) != LV_EVENT_CLICKED) return;
    if (current_page < TOTAL_PAGES)
    {  // 边界判断：不能大于总页数
        current_page++;
        refresh_table_page(); // 刷新当前页数据
    }
}

// 1. 设置按钮回调（打开窗口）
static void event_cb_open_win(lv_event_t *e)
{
    if (lv_event_get_code(e) == LV_EVENT_CLICKED)
    {
    	// 避免重复创建窗口（防止多层窗口叠加导致卡顿）
        if (win == NULL )
        {
            create_window_screen();
        }
        else
        {
            lv_obj_clear_flag(win, LV_OBJ_FLAG_HIDDEN); // 已存在则直接显示
        }
        printf("Open setting window\n");
    }
}
// 2. 关闭窗口回调
static void event_cb_close_win(lv_event_t *e)
{
    if (lv_event_get_code(e) == LV_EVENT_CLICKED)
    {
        if (win != NULL)
        {
            lv_obj_add_flag(win, LV_OBJ_FLAG_HIDDEN); // 隐藏窗口（而非删除，复用更高效）
        }
        printf("Close setting window\n");
    }
}
// 3. 播放/暂停按钮回调（修复参数格式，同步状态）
static void event_cb_play_pause(lv_event_t *e)
{
    if (lv_event_get_code(e) != LV_EVENT_CLICKED) return;

    // 1. 获取当前按钮对象（通过事件对象获取，避免参数错误）
    lv_obj_t *imgbtn = lv_event_get_target(e);
    if (imgbtn == NULL) return;

    // 2. 切换播放状态
    flag = !flag;

    // 3. 同步更新 RELEASED 和 PRESSED 状态的图片（避免状态混乱）
    if (flag) {
        lv_imgbtn_set_src(imgbtn, LV_IMGBTN_STATE_RELEASED, NULL, &play, NULL);
        lv_imgbtn_set_src(imgbtn, LV_IMGBTN_STATE_PRESSED, NULL, &play, NULL); // 鎸変笅鏃朵篃鏄剧ず褰撳墠鐘舵�佸浘
    } else {
        lv_imgbtn_set_src(imgbtn, LV_IMGBTN_STATE_RELEASED, NULL, &puse, NULL);
        lv_imgbtn_set_src(imgbtn, LV_IMGBTN_STATE_PRESSED, NULL, &puse, NULL);
    }
    printf("Play/Pause toggled: %s\n", flag ? "Play" : "Pause");
}

// 4. 定时器回调函数：更新时间到 time
static void time_update_cb(lv_timer_t *timer)
{
//     // ① 获取当前时间（示例：假设已通过 RTC 拿到时、分、秒）
//    uint8_t hour = rtc_get_hour();   // 需自行实现硬件时间获取
//    uint8_t min  = rtc_get_minute();
//    uint8_t sec  = rtc_get_second();
    uint16_t year = 2025;   // 需自行实现硬件时间获取
    uint8_t month = 8;
    uint8_t day  = 21;
    uint8_t hour = 14;   // 需自行实现硬件时间获取
    uint8_t min  = 22;
    uint8_t sec  = 12;


    // ② 格式化时间并更新 Label
    lv_label_set_text_fmt(time, "%04d/%02d/%02d %02d:%02d:%02d", year,month,day,hour, min, sec);
}

//创建设置窗口
void create_window_screen(void)
{
   win=lv_win_create(lv_scr_act(),40);
   lv_obj_set_size(win, 400, 300);
   lv_obj_center(win);
   lv_obj_set_style_border_width(win,1,LV_STATE_DEFAULT);

   lv_obj_t *title=lv_win_add_title(win,"Setting");
   lv_obj_t *btn=lv_win_add_btn(win,LV_SYMBOL_CLOSE,20);
   lv_obj_add_event_cb(btn,event_cb_close_win,LV_EVENT_CLICKED,NULL);

   lv_obj_t *content=lv_win_get_content(win);
   lv_obj_t *switch1=lv_switch_create(content);
   lv_obj_align(switch1, LV_ALIGN_TOP_LEFT, 160, 0);
   lv_obj_t *switch2=lv_switch_create(content);
   lv_obj_align(switch2, LV_ALIGN_TOP_LEFT, 160,40);
   lv_obj_t *switch3=lv_switch_create(content);
   lv_obj_align(switch3, LV_ALIGN_TOP_LEFT, 160, 80);

   lv_obj_t *label1=lv_label_create(content);
   lv_obj_align(label1, LV_ALIGN_TOP_LEFT, 0, 0);
   lv_label_set_text(label1,"Open Channel ID");

   lv_obj_t *label2=lv_label_create(content);
   lv_obj_align(label2, LV_ALIGN_TOP_LEFT, 220, 10);
   lv_label_set_text(label2,"Channel 1");

   lv_obj_t *label3=lv_label_create(content);
   lv_obj_align(label3, LV_ALIGN_TOP_LEFT, 220, 50);
   lv_label_set_text(label3,"Channel 2");

   lv_obj_t *label4=lv_label_create(content);
   lv_obj_align(label4, LV_ALIGN_TOP_LEFT, 220, 90);
   lv_label_set_text(label4,"Channel 3");

   lv_obj_t *label5=lv_label_create(content);
   lv_obj_align(label5, LV_ALIGN_TOP_LEFT, 0, 130);
   lv_label_set_text(label5,"Time Setting");

   lv_obj_t *yy=lv_dropdown_create(content);
   lv_obj_set_size(yy,80,35);
   lv_obj_align(yy, LV_ALIGN_TOP_LEFT, 100, 120);
   lv_dropdown_set_options(yy,"2024\n2025\n2026\n2027\n2028\n2029\n2030\n2031\n2032\n2033\n2034\n2035\n");

   lv_obj_t *mm=lv_dropdown_create(content);
   lv_obj_set_size(mm,60,35);
   lv_obj_align(mm, LV_ALIGN_TOP_LEFT, 180, 120);
   lv_dropdown_set_options(mm,"1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n");

   lv_obj_t *dd=lv_dropdown_create(content);
   lv_obj_set_size(dd,60,35);
   lv_obj_align(dd, LV_ALIGN_TOP_LEFT, 240, 120);
   lv_dropdown_set_options(dd,"1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n20\n21\n22\n23\n24\n25\n26\n27\n28\n29\n30\n31\n");

   lv_obj_t *hh=lv_dropdown_create(content);
   lv_obj_set_size(hh,60,35);
   lv_obj_align(hh, LV_ALIGN_TOP_LEFT, 100, 180);
   lv_dropdown_set_options(hh,"0\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n20\n21\n22\n23\n");

   lv_obj_t *ff=lv_dropdown_create(content);
   lv_obj_set_size(ff,60,35);
   lv_obj_align(ff, LV_ALIGN_TOP_LEFT, 160, 180);
   lv_dropdown_set_options(ff,"0\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n20\n21\n22\n23\n24\n25\n26\n27\n28\n29\n30\n31\n32\n33\n34\n35\n36\n37\n38\n39\n40\n41\n42\n43\n44\n45\n46\n47\n48\n49\n50\n51\n52\n53\n54\n55\n56\n57\n58\n59\n");

   lv_obj_t *ss=lv_dropdown_create(content);
   lv_obj_set_size(ss,60,35);
   lv_obj_align(ss, LV_ALIGN_TOP_LEFT, 220, 180);
   lv_dropdown_set_options(ss,"0\n1\n2\n3\n4\n5\n6\n7\n8\n9\n10\n11\n12\n13\n14\n15\n16\n17\n18\n19\n20\n21\n22\n23\n24\n25\n26\n27\n28\n29\n30\n31\n32\n33\n34\n35\n36\n37\n38\n39\n40\n41\n42\n43\n44\n45\n46\n47\n48\n49\n50\n51\n52\n53\n54\n55\n56\n57\n58\n59\n");
}


// 创建主界面
void create_main_screen(void)
{
    main_screen = lv_obj_create(NULL);
    lv_scr_load(main_screen); // 修复3：将main_screen设为主屏幕

    //创建时间
    time=lv_label_create(main_screen);
    lv_obj_set_size(time,300,50);
    lv_obj_align(time, LV_ALIGN_TOP_LEFT, 10, 20);
//    lv_label_set_text(time,"2025/8/20 16:04");
    lv_obj_set_style_bg_color( time, lv_color_hex(0xACD78E), LV_STATE_DEFAULT );
    lv_obj_set_style_text_font( time, &lv_font_montserrat_30, LV_STATE_DEFAULT );
    lv_timer_create(time_update_cb,1000,NULL);

//    lv_obj_set_style_bg_color(time,lv_color_hex(0xACD78E), 0);

    //创建图片按钮-开始和停止
    lv_obj_t *imgbtn_play_puse=lv_imgbtn_create(main_screen);
    lv_imgbtn_set_src(imgbtn_play_puse,LV_IMGBTN_STATE_RELEASED,NULL,&play,NULL);
    lv_imgbtn_set_src(imgbtn_play_puse,LV_IMGBTN_STATE_PRESSED,NULL,&puse,NULL);
    lv_obj_set_size(imgbtn_play_puse,64,64);
    lv_obj_align(imgbtn_play_puse, LV_ALIGN_TOP_RIGHT, -270, 0);
    lv_obj_add_event_cb(imgbtn_play_puse,event_cb_play_pause,LV_EVENT_CLICKED,NULL);

    //创建图片按钮-曲线
    lv_obj_t *imgbtn_wave=lv_imgbtn_create(main_screen);
    lv_imgbtn_set_src(imgbtn_wave,LV_IMGBTN_STATE_RELEASED,NULL,&wave,NULL);
    lv_obj_set_size(imgbtn_wave,64,64);
    lv_obj_align(imgbtn_wave, LV_ALIGN_TOP_RIGHT, -150, 0);

    //创建图片按钮-设置
    lv_obj_t *imgbtn_setting=lv_imgbtn_create(main_screen);
    lv_imgbtn_set_src(imgbtn_setting,LV_IMGBTN_STATE_RELEASED,NULL,&setting,NULL);
    lv_obj_set_size(imgbtn_setting,64,64);
    lv_obj_align(imgbtn_setting, LV_ALIGN_TOP_RIGHT, -30, 0);
    lv_obj_add_event_cb(imgbtn_setting,event_cb_open_win,LV_EVENT_CLICKED,NULL);


    //创建表格；修改部分
    data_table=lv_table_create(main_screen);
    lv_obj_set_size(data_table, 780, 355);
    lv_obj_align(data_table, LV_ALIGN_BOTTOM_MID, 0, -60);

    lv_table_set_row_cnt(data_table, PAGE_ROWS + 1);
    lv_table_set_col_cnt(data_table, 6);
    lv_table_set_row_cnt(data_table,10);
    lv_table_set_col_width(data_table,0,80);
    lv_table_set_col_width(data_table,1,150);
    lv_table_set_col_width(data_table,2,200);
    lv_table_set_col_width(data_table,3,120);
    lv_table_set_col_width(data_table,4,120);
    lv_table_set_col_width(data_table,5,130);

    lv_table_set_cell_value(data_table,0,0,"NO.");
    lv_table_set_cell_value(data_table,0,1,"Channel ID");
    lv_table_set_cell_value(data_table,0,2,"Time");
    lv_table_set_cell_value(data_table,0,3,"Level");
    lv_table_set_cell_value(data_table,0,4,"Pulse");
    lv_table_set_cell_value(data_table,0,5,"Counter");

    lv_table_set_cell_value(data_table,1,0,"1");
    lv_table_set_cell_value(data_table,1,1,"1");
    lv_table_set_cell_value(data_table,1,2,"2020/8/20 15:55");
    lv_table_set_cell_value(data_table,1,3,"16~40V");
    lv_table_set_cell_value(data_table,1,4,"100ns");
    lv_table_set_cell_value(data_table,1,5,"10");
    lv_obj_set_style_text_font( data_table, &lv_font_montserrat_18, LV_STATE_DEFAULT );

    // 1. 上一页按钮
    lv_obj_t *prev_btn = lv_btn_create(main_screen);
    lv_obj_set_size(prev_btn, 100, 30);
    lv_obj_align(prev_btn, LV_ALIGN_BOTTOM_MID, -120, -20);
    lv_obj_add_event_cb(prev_btn, prev_page_cb, LV_EVENT_CLICKED, NULL);
    lv_obj_t *prev_btn_label = lv_label_create(prev_btn);
    lv_label_set_text(prev_btn_label, "Prev Page");
    lv_obj_center(prev_btn_label);

    // 2. 下一页按钮
    lv_obj_t *next_btn = lv_btn_create(main_screen);
    lv_obj_set_size(next_btn, 100, 30);
    lv_obj_align(next_btn, LV_ALIGN_BOTTOM_MID, 120, -20);
    lv_obj_add_event_cb(next_btn, next_page_cb, LV_EVENT_CLICKED, NULL);
    lv_obj_t *next_btn_label = lv_label_create(next_btn);
    lv_label_set_text(next_btn_label, "Next Page");
    lv_obj_center(next_btn_label);

    // 3. 页码显示标签（设置name，方便刷新函数找到）
    page_label = lv_label_create(main_screen);
    lv_obj_align(page_label, LV_ALIGN_BOTTOM_MID, 0, -25);
    lv_obj_set_style_text_font(page_label, &lv_font_montserrat_20, LV_STATE_DEFAULT);

    init_table_data();
    refresh_table_page();
}


void my_gui(void)
{
	// 创建并显示主界面
    create_main_screen();


}
