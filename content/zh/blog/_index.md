---
title: 笔记
summary: AI与元技能、方法与概念、文献与资料、数据与资源、资讯与观察、半岛铁盒。
type: landing

sections:
  - block: collection
    id: note-categories
    content:
      title: 笔记分类
      subtitle: ''
      text: 这里整理 AI 与研究方法、科学概念、文献阅读、数据资源与处理，以及研究之外的生活发现。
      count: 6
      offset: 1
      sort_by: Weight
      sort_ascending: true
      filters:
        folders:
          - blog
        kinds:
          - section
    design:
      view: article-grid
      columns: 3
      show_date: false
      show_read_time: false
      show_read_more: true

  - block: collection
    id: recent-notes
    content:
      title: 最新笔记
      subtitle: ''
      text: ''
      count: 12
      filters:
        folders:
          - blog
        kinds:
          - page
        exclude_featured: false
        exclude_future: false
        exclude_past: false
      offset: 0
      order: desc
    design:
      view: article-grid
      columns: 2
---
