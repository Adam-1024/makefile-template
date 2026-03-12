# 設定編譯器
CC = gcc
CFLAGS = -Wall -O2 -I$(INC_DIR)

# 目錄定義
INC_DIR  = include
LIB_DIR  = lib
SRC_DIR  = src

# 目標執行檔名稱
TARGET = my_app.exe

# 1. 自動抓取 lib 目錄下所有的 .a 檔案 [cite: 1]
ALL_LIBS = $(wildcard $(LIB_DIR)/*.a)

# 2. 自動抓取 src 目錄下所有的 .c 檔案
SRC_FILES = $(wildcard $(SRC_DIR)/*.c)

# 預設目標 [cite: 1]
all: $(TARGET)

# 連結階段：將 main.c 與 src 中的所有 .c 檔編譯，並與靜態庫連結 [cite: 1]
# 我們將 $(SRC_FILES) 加入相依性清單與編譯指令中
$(TARGET): main.c $(SRC_FILES)
	$(CC) $(CFLAGS) main.c $(SRC_FILES) -o $(TARGET) $(ALL_LIBS)
	@echo --- compile done: $(TARGET) ---

# 清理執行檔 [cite: 1]
clean:
	@if exist $(TARGET) del $(TARGET)
	@echo --- file clean ---

.PHONY: all clean
