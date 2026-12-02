# 🎮 Cub3D – Beyond the Raycasting Limit

> *A high-performance 3D raycasting engine that pushes the boundaries of what's possible in C*

---

## 🌟 Overview

**Cub3D** is a fully optimized 3D raycasting game engine developed as part of the **42 / 1337 School** curriculum. What began as a challenge to create a game similar to *Wolfenstein 3D* evolved into a sophisticated, modular engine featuring mouse-controlled views, dynamic menus, portals, and in-engine video playback.

### Vision

Build a **performant, expandable, and cleanly engineered system** that maximizes every frame within constrained tools while delivering an immersive visual experience.

---

## ⚙️ Core Design Philosophy

Our approach is built on four pillars:

**Performance First** — Every pixel and ray calculation is meticulously optimized for maximum speed

**Mathematical Precision** — From wall collisions to door mechanics, every motion is computed with accuracy, never approximated

**Engine Modularity** — Clean architecture enables seamless integration of advanced features like portals, video playback, and UI systems

**Immersive Experience** — GTA-style minimap, animated doors, cinematic intros, and responsive controls create a modern gaming feel

---

## 🎯 Mandatory Part – Core Engine

The foundation of Cub3D includes:

- **🧭 DDA Raycasting** — Precise wall collision detection and texture mapping

- **⚡ Optimized Rendering** — Selective redraws targeting only changed regions (sky, floor, walls)

- **🧩 Smart Map Parsing** — Automatic validation, space padding, and comprehensive boundary checks

- **🧮 Advanced Corrections** — Fisheye distortion removal and distance computation reuse

## 🔧 Setup

### 1) Clone the repository

```bash
git clone https://github.com/medob6/cube3D.git
cd cube3D
```

### 2) Run setup script

```bash
./setup.sh
```

### 3) Build the project

```bash
make
```

### 4) Run with a map file

```bash
./cub3D maps/example.cub
```

---

## ⚡ Technical Highlights

**DDA Raycasting Algorithm** — Accurate wall detection with minimal performance overhead

**Selective Rendering System** — Intelligent redraw strategy targeting only updated regions

**Optimized Minimap Rendering** — Canvas-based minimap with player position tracking

**Trigonometric Optimization** — Distance reuse and angle correction for enhanced performance

**Interactive Geometry** — Time-based equations power door and portal mechanics

**FFmpeg Integration** — Real-time video decoding and seamless in-game playback

**Modular Engine API** — Clean separation between rendering, input, and event handling layers

---

## 📚 References & Resources

- [Permadi Raycasting Tutorial](https://permadi.com/1996/05/ray-casting-tutorial-table-of-contents/)
- [MiniLibX Documentation](https://harm-smits.github.io/42docs/libs/minilibx)
- [OpenSSL Documentation](https://www.openssl.org/docs/)
- [Dranger FFmpeg Tutorial](http://dranger.com/ffmpeg/)
- [FFmpeg Wiki – Using libavcodec](https://trac.ffmpeg.org/wiki/Using%20libav*)
- [FFmpeg Official Documentation](https://ffmpeg.org/documentation.html)

---

## 👥 Authors

**Mohamed Boussetta** — Core engine, rendering pipeline, raycasting optimization, video player integration, and performance enhancements

**Omar Bencherif** — Map parsing, UI system, and menu integration

---

## 💡 Project Philosophy

Cub3D represents more than fulfilling requirements — it demonstrates how far creativity and engineering discipline can push a minimalist framework. This project proves that C can feel like a modern game engine when wielded with mathematical precision and passion.

> *"The boundaries were the challenge. The performance was the reward."*

---

**Built with dedication at 42 / 1337 School** 🚀
