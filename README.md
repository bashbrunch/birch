<div align="center">

  <img src="https://bashbrunch.attaditya.space/birch/logo.png" alt="Logo" width="200" height="200">
  
  # BIRCH
  _Bash Indent Reader Creating HTML_
  \
  Create HTML from Readable Indented Format files.

</div>

This is BIRCH! A Single Page Application Library that creates HTML from a readable indented format. Created with pure Bash, you don't need any other dependencies to use it.

## Get BIRCH

```bash
# install with
curl -fsSL https://bashbrunch.attaditya.space/birch/install | bash

# and to use it, just run
birch
```

## Why BIRCH?

### Designed for Anywhere

BIRCH is made purely in Bash and runs in any terminal with bash 3.2+ present. That makes it compatible with almost 99% of all Unix-like systems.

Windows user? Bash is available for Windows as well, once set up, BIRCH can come there too!

### Just meets expectations

BIRCH is unfortunately not a full-fledged HTML generator, nor a Server-Side Rendering engine. It is a simple tool that allows you to write components and stitch them together to create a single-page application.

You still need JS, CSS and static files to make your application work. BIRCH is just a tool to help you create HTML, but from chunks.

> NOTE: With possible development of BIRCH, there might be more features added to include Styles and Functionalities.

## Using BIRCH

Compiling always targets the `root.rif` file in the `components/` directory.

```bash
sh-3.2$ birch
Build ready at: build/

>>> 
```

## RIF (Readable Indented Format) Files

RIF Files contain the fabric of your UI layouts. These file contain the structure as tree-like indented format.

Indentation is done using 2 spaces. Each line represents a node in the tree, and the indentation represents the depth of that node.

You can use the following syntax to create nodes:

- `tagname`
  - Creates a node with the given tag name.
  - Example:
    - `h1` -> `<h1></h1>`
    - `div` -> `<div></div>`
    - `span` -> `<span></span>`
- `!tagname` _(deprecated: void tags now automatically self-close)_
  - Creates a node with the given tag name, but self-closing.
  - Example:
    - `!img` -> `<img>`
    - `!br` -> `<br>`
    - `!input` -> `<input>`
- `@prop=value`
  - Adds a property to the last created node.
  - Example:
    - `@class=container` -> `<div class="container"></div>`
    - `@id=main` -> `<div id="main"></div>`
    - `@src=image.png` -> `<img src="image.png" />`
- `#text`
  - Adds text content to the last created node.
  - Each component supports only one text content
  - Example:
    - `#Hello World` -> `<div>Hello World</div>`
- `.componentname`
  - Includes a component from the `components` directory.
  - Example:
    - `.header` -> `<div class="header"></div>` (if `components/header.rif` exists)
    - `.pages.home` -> `<div class="home"></div>` (if `components/pages/home.rif` exists)
- `*sub=value`
  - Substitutes a value in the included component.
  - Example:
    - `*title=Hello World` -> Replaces `*title` in the included component with `Hello World`.
    - `*image=image.png` -> Replaces `*image` in the included component with `image.png`.

## Example

### Directory Structure

```
.
├── birch.sh
├── components/
│   ├── root.rif
│   └── card.rif
└── static/
    ├── image1.png
    └── image2.png
```

### Code Files

- `root.rif`
  ```rif
  html
    head
      title
        #My BIRCH App
    body
      h1
        @class=header
        #Welcome to My BIRCH App
      main
        .card
          *title=Card 1
          *image=image1.png
        .card
          *title=Card 2
          *image=image2.png
        .card
          *title=Card 3
          *image=image3.png
  ```
- `card.rif`
  ```rif
  div
    @class=card
    h2
      #*title
    img
      @src=*image
  ```

### Output HTML

```
.
├── birch.sh
├── components/
│   ├── root.rif
│   └── card.rif
├── static/
│   ├── image1.png
│   └── image2.png
└── build/
    ├── index.html
    └── static/
        ├── image1.png
        └── image2.png
```

> Output HTML will not be formatted, but will be valid 1-line HTML.

```html
<html>
  <head>
    <title>My BIRCH App</title>
  </head>
  <body>
    <h1 class="header">Welcome to My BIRCH App</h1>
    <main>
      <div class="card">
        <h2>Card 1</h2>
        <img src="image1.png" />
      </div>
      <div class="card">
        <h2>Card 2</h2>
        <img src="image2.png" />
      </div>
      <div class="card">
        <h2>Card 3</h2>
        <img src="image3.png" />
      </div>
    </main>
  </body>
</html>
```

## Environment Variables

| Variable | Description | Default |
|----------|-------------|---------|
| `BIRCH_ROOT` | Installation directory | `~/.birch` |

## Requirements

- `bash` 3.2+

---

> _Made with <3 by [AttAditya](https://attaditya.space)_

