# Jimeng（即梦）

字节跳动 AI 创作平台 CLI，支持文生图和文生视频。

## 核心命令

```bash
# 认证检查
jimeng auth check --cookie-file "G:\cookies\jimeng.txt"

# 查余额
jimeng credit --cookie-file "G:\cookies\jimeng.txt"

# 查看可用模型
jimeng models --type image
jimeng models --type video

# 文生图
jimeng image generate "一只霓虹狐狸，赛博朋克风格" --download --cookie-file "G:\cookies\jimeng.txt"

# 文生视频
jimeng video generate "赛博朋克城市上空掠过一艘发光飞船" --download --cookie-file "G:\cookies\jimeng.txt"

# 下载历史生成
jimeng download <id> --cookie-file "G:\cookies\jimeng.txt"
```

## 前置条件

- 即梦账号（jimeng.jianying.com 注册登录）
- Cookies 文件（Netscape 格式）
- 有可用额度

## 视频制作中的用途

- **缩略图/封面**：文生图生成吸引眼球的封面
- **B-roll 空镜**：文生视频生成过渡镜头
- **品牌元素**：生成 logo 变体、背景纹理
- **概念图**：快速可视化创意方向
