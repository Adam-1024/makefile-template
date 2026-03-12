# 設定編譯器
CC = gcc
CFLAGS = -Wall -O2 -I$(INC_DIR)

# 目錄定義
INC_DIR  = include
LIB_DIR  = lib

# 目標執行檔名稱
TARGET = my_app.exe

# 自動抓取lib目錄下所有的 .a 檔案
ALL_LIBS = $(wildcard $(LIB_DIR)/*.a)

# 預設目標
all: $(TARGET)

# 連結階段：將 main.c 編譯並與靜態庫連結
$(TARGET): main.c
	$(CC) $(CFLAGS) main.c -o $(TARGET) $(ALL_LIBS)
	@echo --- compile done: $(TARGET) ---

# 清理執行檔
clean:
	@if exist $(TARGET) del $(TARGET)
	@echo --- file clean ---

.PHONY: all clean