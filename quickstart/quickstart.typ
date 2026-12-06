// HALPI2 Quick Start Guide. README.md describes the sheet, the panel order
// and the folding.

// The source revision, e.g. "2026-10-28 11299c7", which ./run passes in so a
// printed guide can be traced to its source.
#let revision = sys.inputs.at("revision", default: none)
#let guides = sys.inputs.at("guides", default: "false") == "true"
// Replaces every panel with its name and orientation markers, for checking
// the duplex imposition.
#let labels = sys.inputs.at("labels", default: "false") == "true"

#let strip-length = 297mm
#let strip-height = 105mm
#let panel-count = 4
#let panel-width = strip-length / panel-count
#let panel-height = strip-height
// Keeps content clear of the printer's unprintable edge, the centre cut and
// the folds, with room for duplex misregistration.
#let margin = 6mm
#let content-width = panel-width - 2 * margin
#let content-height = panel-height - 2 * margin

#let ink = rgb("#2e2014")
#let band-grey = rgb("#b0b4bd")
#let link-blue = rgb("#2a5ea0")
#let guide-colour = rgb("#e0007a")

#set document(title: "HALPI2 Quick Start Guide", author: "Hat Labs Oy")
#set page(paper: "a4", margin: 0pt)
#set text(
  font: "IBM Plex Sans",
  size: 8pt,
  fill: ink,
  lang: "en",
  hyphenate: false,
)
#set par(leading: 0.62em, spacing: 0.9em)
// The source text uses straight apostrophes.
#set smartquote(enabled: false)
// Typed names and addresses, such as Halos-XXXX: the monospace face keeps
// characters such as l and 1 apart, and the box keeps them on one line.
#show raw.where(block: false): it => box(text(font: "IBM Plex Mono", size: 7.5pt, it.text))

#set heading(outlined: false, bookmarked: false)
#show heading: it => block(above: 1.1em, below: 0.75em, text(
  font: "IBM Plex Mono",
  size: 12pt,
  weight: "regular",
  it.body,
))

#let diamond = box(baseline: 0.2pt, polygon(
  stroke: 0.5pt + ink,
  (2.2pt, 0pt),
  (4.4pt, 2.2pt),
  (2.2pt, 4.4pt),
  (0pt, 2.2pt),
))
#set list(marker: diamond, indent: 0.3em, body-indent: 0.6em, spacing: 0.65em)

// A labelled web address. Print readers type the address, so it has no
// scheme, and the monospace face keeps characters such as l and 1 apart.
#let site(name, address) = block(above: 1.1em, below: 1.1em, {
  text(weight: "bold", name)
  linebreak()
  text(font: "IBM Plex Mono", size: 7.5pt, address)
})

#let email(address) = link("mailto:" + address, text(fill: link-blue, address))

#let label-body(name) = {
  place(top + left, text(size: 10pt)[#(name)TL])
  place(bottom + right, text(size: 10pt)[#(name)BR])
  place(center + horizon, align(center, text(size: 28pt)[↑ \ UP \ #name]))
}

// One panel is an independent block: its content must fit inside the
// margins, otherwise compilation fails instead of text silently spilling
// across a fold.
#let panel(name, body) = block(
  width: panel-width,
  height: panel-height,
  inset: margin,
  if labels { label-body(name) } else {
    context {
      let size = measure(block(width: content-width, body))
      assert(
        size.height <= content-height,
        message: "panel " + name + " overflows by " + repr(size.height - content-height),
      )
      body
    }
  },
)

// Front side.

#let f1 = [
  = Default Passwords

  #table(
    columns: 3,
    stroke: none,
    inset: (x: 0pt, y: 3pt),
    column-gutter: 3mm,
    table.header[*Access Type*][*Username*][*Password*],
    [WiFi AP], [], `halos1234`,
    [Web Apps], `admin`, `halos`,
    [System User], `pi`, `halos`,
  )

  *IMPORTANT!* Change the WiFi password immediately. If the WiFi access point is not used, disable it.
]

#let f2 = [
  = Links

  For further information, visit the following sites:

  #site[Hat Labs][hatlabs.fi]
  #site[HALPI2 documentation][docs.hatlabs.fi/halpi2]
  #site[Discussion board][github.com/hatlabs/discussions]
]

#let f3 = {
  [
    = Warranty and Support

    HALPI2 comes with a two year manufacturer warranty. If you think your device is defective, contact Hat Labs at #email("info@hatlabs.fi") and we will help you out.

    = Declaration of Conformity

    HALPI2 is in conformity with the relevant European Union harmonisation legislation.
  ]
  v(1fr)
  align(center, {
    image("images/hat-labs-logo.svg", height: 12mm)
    v(3mm)
    [Hat Labs Oy \ hatlabs.fi \ #email("info@hatlabs.fi")]
  })
  v(1fr)
  if revision != none { place(bottom + right, text(size: 6pt, revision)) }
}

#let f4 = {
  block(width: 100%, fill: band-grey, inset: (x: 4mm, y: 3mm), grid(
    columns: (1fr, auto),
    align: top,
    text(size: 15pt, fill: white, top-edge: "cap-height")[HALPI2 \ Quick Start \ Guide],
    image("images/hat-labs-logo.svg", height: 10mm),
  ))
  v(1fr)
  image("images/halpi2.jpg", width: 100%)
}

// Back side.

#let b1 = [
  = Introduction

  Congratulations on your new HALPI2 computer! HALPI2 is a ready-to-use embedded computer based on the Raspberry Pi Compute Module 5 (CM5). It offers a comprehensive set of features well suited for marine, automotive, and many industrial applications.

  Being powered with a Raspberry Pi CM5, HALPI2 offers the exact same high performance and full software compatibility with the standard Raspberry Pi 5 single-board computer.

  Additionally, HALPI2 includes a waterproof aluminium enclosure and standard CAN-FD and RS-485 interfaces for NMEA 2000 and NMEA 0183 compatibility, as well as a power supply with a smart shutdown functionality.

  This document will help you get started with HALPI2. Detailed documentation is available at the HALPI2 documentation website at `docs.hatlabs.fi/halpi2`.
]

#let b2 = [
  = Package Contents

  Check that the package contains the following items:

  - HALPI2 computer with the memory and disk options specified in the order, with a pre-installed CR2032 real-time clock battery
  - A goodie bag with the following contents:
    - Raspberry Pi Compute Module antenna
    - Power cable with molded connector, length 2~m
    - Power connector to be used with custom cables
    - 3 x PG7 cable gland
    - Screw-mounted barrel connector pair (one male, one female)
    - 5-pin 3.81~mm Phoenix MC compatible terminal block plug for NMEA 0183
]

#let b3 = [
  = Hardware Quick Start

  *For detailed instructions, see the online documentation!*

  - Connect the WiFi/Bluetooth antenna
  - Connect Ethernet cable, if used
  - Connect NMEA 2000 drop cable, if used
  - When used as a desktop device: Connect HDMI display and USB keyboard and mouse
  - Connect a 12--32~V power supply. For temporary desktop installations, use the provided barrel connector and a regular 12~V power adapter
  - *Fuse:* In a vehicle or boat, protect the power cable with a 5~A fuse at the source end
]

#let b4 = [
  = Software Quick Start

  *For detailed instructions, see the online documentation!*

  - Connect to the WiFi access point `Halos-XXXX` (if not using Ethernet)
  - Use a browser to navigate to `https://halos.local/`. Accept the browser warning
  - Navigate to Cockpit
  - Connect to existing WiFi, change passwords, update system, install new web apps
]

// A strip in reading orientation, panels left to right.
#let strip(panels) = stack(dir: ltr, ..panels.pairs().map(((name, body)) => panel(name, body)))

// Long-edge duplex backs sheet point (x, y) with (210 mm − x, y). With the
// front strip turned counterclockwise, that puts the back strip, as read
// after turning it over, turned clockwise.
#let side(angle, panels) = {
  let s = rotate(angle, reflow: true, strip(panels))
  // Rotated, a strip is as wide on the sheet as it is tall when read.
  grid(columns: (strip-height, strip-height), s, s)
}

#set page(foreground: if guides {
  for k in range(1, panel-count) {
    place(top + left, dy: k * panel-width, line(
      length: 2 * strip-height,
      stroke: (paint: guide-colour, thickness: 0.3pt, dash: "dashed"),
    ))
  }
  place(top + left, dx: strip-height, line(
    angle: 90deg,
    length: strip-length,
    stroke: 0.3pt + guide-colour,
  ))
})

#side(-90deg, (F1: f1, F2: f2, F3: f3, F4: f4))
#pagebreak()
#side(90deg, (B1: b1, B2: b2, B3: b3, B4: b4))
