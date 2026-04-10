# chrome-cjk

基于 `zenika/alpine-chrome:latest`，补齐中文与 emoji 字体，适合作为 OpenClaw 的 remote browser 容器。

## 包含内容

- `font-noto`
- `font-noto-cjk`
- `font-noto-emoji`
- `ttf-dejavu`
- `fontconfig`

## 自动构建

GitHub Actions 会在以下情况自动构建并发布到 GHCR：

- 手动触发 `workflow_dispatch`
- 每天定时构建一次
- `main` 分支上相关文件有变更时

镜像地址：

```text
ghcr.io/<你的 GitHub 用户名>/chrome-cjk:latest
```

## Unraid 用法

把 Unraid 里原来的镜像名替换成：

```text
ghcr.io/<你的 GitHub 用户名>/chrome-cjk:latest
```

原有启动参数可以继续保留，例如：

```text
--no-sandbox --disable-gpu --disable-dev-shm-usage --remote-debugging-address=0.0.0.0 --remote-debugging-port=9222 --hide-scrollbars
```

## 验证

启动后检查：

```bash
curl http://<unraid-ip>:9222/json/version
```

若返回 `webSocketDebuggerUrl`，说明 CDP 正常。
