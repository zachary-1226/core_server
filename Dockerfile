# 使用轻量级官方 Go 镜像作为基础镜像
FROM golang:1.20-alpine

# 设置全局工作目录
WORKDIR /app

# 安装必要的系统工具和构建工具
RUN apk add --no-cache git make build-base

# 拷贝当前目录下的所有文件到容器的 /app 目录下
COPY . .

# 下载 Go 依赖并缓存
RUN go mod download

# 编译核心服务
RUN go build -v -o /app/bin/core_server ./cmd/core_server

# 暴露常用的应用端口（如果是生成式 gRPC/Web 服务，可以映射此端口）
EXPOSE 8080

# 容器启动时默认运行的核心服务命令
CMD ["/app/bin/core_server", "--help"]
