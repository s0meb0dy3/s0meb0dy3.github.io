---
title: DSH临时工作区插件
date: 2026-11-06
description: DSH 临时工作区插件
category: 项目
---
最近做了一个DSH的插件，功能很简单，对于我自己来说还是挺实用的，其实这个功能之前在使用codex或者claude code的时候就想做了，最终在DSH的插件机制下实现，不知道对于其他人来说有没有用。不管怎样，我已经把项目放到了github，也收录到了DSH的插件市场里面，希望对大家有帮助吧😁

**产品介绍**

![临时工作区插件界面](../../assets/DSH.png)
大概就是图中的样子,点击临时工作区按钮，即可看到临时工作区管理界面，也可以创建新的临时工作区。临时工作区如果闲置一定时间（可以设置），比如闲置了24小时，那么后台会自动删除文件夹。

一个简短的产品介绍视频：

<video class="square" controls playsinline preload="metadata" src="https://peteryao.cn/media/dsh-scratch-workspace-demo.mp4">你的浏览器不支持视频播放。</video>

**安装方式**

DSH中插件安装界面输入：`@s0meb0dy3/dsh-scratch-workspace`

或者在DSH插件市场中搜索：scratch workspace

项目地址：[github.com/s0meb0dy3/dsh-scratch-workspace](https://github.com/s0meb0dy3/dsh-scratch-workspace)

**做这个的想法**

有时候，一个临时的任务，比如
1. 调研一个新产品
2. 妈妈突然让我做一个word文档啥的
3. 其他小的需要agent来做的任务

之前需要我打开coding agent，然后在一个文件夹里面新建session，然后开始工作，但是这个文件夹可能本身是用来做其他的任务的。或者就新建一个空的文件夹，然后在里面工作。我就觉得很麻烦，**对于这种小的琐碎的任务，有没有一个在coding agent里面一键新建工作区的功能呢？** 于是，我萌生了在DSH中使用插件实现的想法。

开发过程倒是很简单，毕竟功能也不复杂，现在的模型可以轻松做到。

**视频制作**

产品的介绍视频是由agent自己录屏，自己生成的（~~绝对不会是我不会做视频~~）。最终效果感觉一般，但是也能用吧，我其实很好奇如果是claude模型做这个视频，会做成什么效果，毕竟claude 做视频的效果实在是太好，可惜很难用上这个模型。

做视频的过程中，虽然是模型自己录视频制作啥的， 但是其实人工还是参与并提供了很多建议，不知道是不是没有用做视频skill的原因，但是其实后面用remotion skill又做了一个视频，效果也就那样。看来怎么用agent做出一个美观的，有品味的视频还是需要研究。最近我看了deepseek harness官方在B站发的第一个视频，也就是DSH的产品介绍，我觉得很不错，我的下一个产品我一定要做一个精美的介绍视频，已经在开发中了hh。
