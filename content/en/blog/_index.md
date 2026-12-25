---
title: Blog
type: landing

sections:
  - block: collection
    id: note-categories
    content:
      title: Note Categories
      subtitle: ''
      text: Notes on AI and research methodology, scientific concepts, literature, data resources and processing, and discoveries beyond research.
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
      title: Recent Notes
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

*"All things work together for good."*

A space to share what I learn, discover, and think about along the way, from exploring new technologies and research methods to reading papers and reflecting on everyday life.
