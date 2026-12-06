# 博客更新流程

站点有两处：GitHub Pages（push 自动部署）+ 自己的服务器（手动 pull 构建）。

## 本地写文章

1. 在 `src/content/posts/` 新建 Markdown 文件（文件名即 URL）：

   ```markdown
   ---
   title: 标题
   date: 2026-09-15
   description: 摘要。
   category: 随想        # 观影 / 随想 / 投资 / 技术，也可新建
   ---

   正文……
   ```

2. 本地预览：`npm run dev`，打开 http://localhost:4321
3. 提交推送：

   ```sh
   git add -A && git commit -m "new post: 标题" && git push origin main
   ```

推送后 GitHub Pages 自动构建发布（Actions 跑 `npm test` + 部署，约 1 分钟），无需其他操作。

## 一键发布（推荐）

本地改完后，一条命令完成全部流程：

```sh
npm run deploy                      # 默认提交信息（含时间）
npm run deploy "新文章：xxx"         # 自定义提交信息
```

它会依次做：本地 `npm test` 校验（失败即中止，不会发布坏版本）→ `git commit` → `git push` → ssh 到服务器 `git pull && npm ci && npm run build` → 验证 `https://peteryao.cn/` 返回 200。脚本在 `scripts/deploy.sh`，依赖本地已配置的 `ssh bot` 别名。

> 注意：只要 `package.json` 的依赖有变化（比如新增了某个插件），脚本里的 `npm ci` 会在服务器上按 `package-lock.json` 精确重装，无需手动处理。nginx 配置不需要改动，除非改了站点结构或端口。

## 手动更新（服务器，nginx 那份）

万一不在本地、或想手动操作，ssh 到服务器后：

```sh
cd ~/s0meb0dy3.github.io
git pull
npm ci          # 依赖有变化时必跑；纯文章改动可省略，改用 npm run build
npm run build
```

完成。nginx 直接指向项目内的 `dist/`，构建完即刻生效，无需 reload nginx。

## 媒体文件（视频 / 大图）

视频不进 git 仓库，也不放进 `dist/`（`npm run build` 会清空它）。服务器统一放在 `/var/www/blog-media/`，在 **`listen 443 ssl` 的那个 server 块**里加（服务器上已配置好）：

```nginx
location ^~ /media/ {
    alias /var/www/blog-media/;
}
```

改完执行 `sudo nginx -t && sudo systemctl reload nginx`，通过 `https://peteryao.cn/media/<文件名>` 访问。

所有视频**平铺在这一个目录**，不按文章建子目录；文件名用「项目标识-用途」，例如 `dsh-scratch-workspace-demo.mp4`。哪篇文章用哪个视频，由文章里那行绝对 URL 唯一确定，不要在别处再维护一份清单。新增视频只需 `scp` 上传，不用改 nginx，也不用重新构建博客：

```sh
scp 本地视频.mp4 bot:/var/www/blog-media/项目名-demo.mp4
```

文章里直接写 HTML（Astro 的 `.md` 会原样保留）：

```html
<video controls playsinline preload="metadata" src="https://peteryao.cn/media/dsh-scratch-workspace-demo.mp4">你的浏览器不支持视频播放。</video>
```

必须保持 HTTPS：GitHub Pages 是 `https://s0meb0dy3.github.io`，HTTP 媒体会被浏览器按 mixed content 拦截。普通 `<video>` 跨域不需要 CORS 头，nginx 静态文件默认支持 Range（拖进度条）。

**图片默认不走这条路**。文章配图继续放 `src/assets/`，在 Markdown 里用相对路径引用（见 README「写文章」）：`![说明](../../assets/xxx.png)`。Astro 会自动压成 WebP、生成带 hash 的文件名、补 `width` / `height` / `loading="lazy"`，并自动适配 `BASE_PATH`；路径写错还会直接构建失败，不会留下死链。改用绝对外链 `<img>` 会把这些好处全部丢掉。只有单篇文章有大量或很大的截图、图片由外部流程生成、或需要跨站复用时，才比照视频放到 `/media/` 用绝对 URL。

## 地址

- GitHub Pages：https://s0meb0dy3.github.io/
- 服务器：https://peteryao.cn/ （原 http://8.163.15.243/ 会 301 跳到 HTTPS）
