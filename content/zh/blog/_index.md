---
title: 博客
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
      title: 最新博客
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

*“还记得三四年前，有一个学生来买我的书，从衣袋里掏出钱来放在我手里，那钱上还带着体温。这体温便烙印了我的心，至今要写文字时，还常使我怕毒害了这类的青年，迟疑不敢下笔。”*

记录一些科研与生活中的所见、所学、所思，包括技术探索、科研方法、文献阅读，以及偶尔的生活随笔
