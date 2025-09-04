#!/bin/bash

contentString="$1"

# 项目参数
# 脚本路径
script_dir=$(dirname "$0")
# 项目地址
PROJECT_PATH="$script_dir/.."
# 项目的SCHEME
SCHEME="ins"
# 工作站的路径
WORKSPACE_PATH="$PROJECT_PATH/$SCHEME.xcworkspace"
# 生产包
CONFIGURATION="Release"
# 打包的plist文件
EXPORT_OPTIONS_PLIST="$PROJECT_PATH/ExportOptions.plist"
# 打包的xcarchive文件路径
ARCHIVE_PATH="$PROJECT_PATH/build/$SCHEME.xcarchive"
# 输出【ipa】文件的路径
IPA_PATH="$PROJECT_PATH/build/IpaFile"
# 日志文件路径
LOG_PATH="$PROJECT_PATH/build/build.log"

# 日志方法
log_info() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [指尖智能_"$SCHEME"_INFO] $1" | tee -a "$LOG_PATH"
}

log_error() {
    echo "$(date '+%Y-%m-%d %H:%M:%S') [指尖智能_"$SCHEME"_ERROR] $1" | tee -a "$LOG_PATH"
}

# 清空旧日志
mkdir -p "$PROJECT_PATH/build"
: >"$LOG_PATH"

log_info "脚本所在目录: $script_dir"
log_info "项目路径: $PROJECT_PATH"

cd "$PROJECT_PATH" || exit

# 清理项目
log_info "清理项目..."
xcodebuild -scheme "$SCHEME" -workspace "$WORKSPACE_PATH" -sdk iphoneos -configuration "$CONFIGURATION" clean

# 归档项目
log_info "开始归档..."
xcodebuild -scheme "$SCHEME" -workspace "$WORKSPACE_PATH" -sdk iphoneos -configuration "$CONFIGURATION" archive -archivePath "$ARCHIVE_PATH"
if [ $? -eq 0 ]; then
    log_info "✅ 项目归档成功"

    # 导出 IPA
    log_info "开始导出 IPA..."
    xcodebuild -exportArchive -archivePath "$ARCHIVE_PATH" -exportOptionsPlist "$EXPORT_OPTIONS_PLIST" -exportPath "$IPA_PATH"

    if [ $? -eq 0 ]; then
        log_info "✅ IPA 文件导出成功，路径为: $IPA_PATH"

        # 提取 dSYM 文件
        DSYM_SOURCE="$ARCHIVE_PATH/dSYMs"
        DSYM_DEST="$PROJECT_PATH/build/dSYMs"
        mkdir -p "$DSYM_DEST"
        cp -R "$DSYM_SOURCE"/* "$DSYM_DEST"
        log_info "✅ dSYM 文件已提取到: $DSYM_DEST"

        # 创建导出 zip 的目标文件夹
        DSYM_EXPORT_DIR="$PROJECT_PATH/build/dSYMs Files"
        mkdir -p "$DSYM_EXPORT_DIR"

        # 压缩 build/dSYMs 文件夹为 dSYMs.zip
        DSYM_ZIP_TEMP_PATH="$PROJECT_PATH/build/dSYMs.zip"
        # 压缩 dSYMs 文件夹为 dSYMs.zip（压入的是内容，不是路径）
        cd "$DSYM_DEST"
        zip -r "$DSYM_ZIP_TEMP_PATH" ./*
        cd - > /dev/null
        log_info "✅ dSYMs.zip 已生成并移至: $DSYM_EXPORT_DIR"

        # 移动 zip 到目标文件夹
        mv "$DSYM_ZIP_TEMP_PATH" "$DSYM_EXPORT_DIR"
        log_info "✅ dSYMs.zip 已生成并移至: $DSYM_EXPORT_DIR"


        # 上传
        log_info "开始上传 IPA..."
        # sh "$script_dir/upload.sh" "$PROJECT_PATH/build/IpaFile/$SCHEME.ipa" "$contentString"
    else
        log_error "❌ IPA 文件导出失败"
        say "IPA 文件导出失败"
    fi
else
    log_error "❌ 项目归档失败"
    say "项目归档失败"
fi
