#!/bin/bash


# 获取传入的文件路径
file_path="$1"
# 上传文件的信息
content_value="$2"


# 检查并安装 jq，如果未安装
if ! command -v jq &> /dev/null; then
    echo "jq 未安装，正在安装..."
    brew install jq || { echo "安装 jq 失败"; exit 1; }
else
    echo "jq 已经安装"
fi


# 发送POST请求获取token，将token保存到变量中
response=$(curl -s -X POST \
  -H "Content-Type: application/json" \
  -d '{"name":"zj_taobo","pwd":"e10adc3949ba59abbe56e057f20f883e"}' \
  https://insdoss.freeapptools.com/node/admin/login)

# 使用jq提取token
token=$(echo "$response" | jq -r '.data.token')

# 检查是否成功提取到token
if [ -n "$token" ]; then
    echo "Token 提取成功: $token"
else
    echo "Token 提取失败"
    exit 1
fi


# content 的值，你可以根据实际情况修改
# content_value="testcontent"

# 发送带文件上传的 POST 请求
response=$(curl --progress-bar --verbose -X POST \
  -H "token:$token" \
  -F "file=@$file_path" \
  -F "content=$content_value" \
  https://insdoss.freeapptools.com/node/uploadPackage/upload)

# 打印响应结果
echo "响应结果："
echo "$response"
# 解析code字段
upload_code=$(echo "$response" | jq -r '.code')

# 判断code是否为0
if [ "$upload_code" == "0" ]; then
    echo "文件上传成功 ✅"
else
    echo "文件上传失败 ❌"
    exit 1
fi





