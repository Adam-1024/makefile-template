# 設定編譯器
CC = gcc
AR = ar
STRIP = strip

# 目錄定義
LIB_DIR  = lib
OBJ_DIR  = obj
SRC_DIR  = src
INC_DIR  = include

# 檔案定義
LIB_NAME = test.a
SRCS     = $(wildcard $(SRC_DIR)/*.c)
OBJS     = $(patsubst $(SRC_DIR)/%.c, $(OBJ_DIR)/%.o, $(SRCS))

# 編譯參數
CFLAGS   = -Wall -O2 -I$(INC_DIR) -g

# 預設目標
all: $(LIB_DIR)/$(LIB_NAME)

# 打包 .a 檔
$(LIB_DIR)/$(LIB_NAME): $(OBJS)
	@if not exist $(LIB_DIR) mkdir $(LIB_DIR)
	@echo --- Step 1: Prepare for File.a ---
	$(AR) rcs $@ $(OBJS)
	@echo --- Step 2: Execute Symbol Stripping ---
	$(STRIP) --strip-unneeded $@
	@echo --- Step End: Static Library Created: $@ ---

# 編譯 .c 到 .o
$(OBJ_DIR)/%.o: $(SRC_DIR)/%.c
	@if not exist $(OBJ_DIR) mkdir $(OBJ_DIR)
	$(CC) $(CFLAGS) -c $< -o $@

# 清理檔案 (Windows 版)
clean:
	@if exist $(OBJ_DIR) rmdir /s /q $(OBJ_DIR)
	@if exist $(LIB_DIR) rmdir /s /q $(LIB_DIR)
	@echo --- Cleaned up ---

.PHONY: all clean