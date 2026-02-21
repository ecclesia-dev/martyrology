# martyrology

**Read the Roman Martyrology from your terminal.**

`366 Days · 1962 Edition · Single Binary · Public Domain`

A command-line tool for reading the Roman Martyrology — the official catalogue of saints and martyrs commemorated each day in the traditional Roman Rite. Text from the 1962 edition via the Divinum Officium project.

Built for Catholics who live in the terminal. One command, today's saints.

---

## Quick Start

```
$ martyrology
══════════════════════════════════════
  Roman Martyrology — February 21
══════════════════════════════════════

  Upon the 21st day of February are commemorated
  The blessed martyrs of Tyre, in Phoenicia...
```

## Installation

### From source

```sh
git clone https://github.com/ecclesia-dev/martyrology.git
cd martyrology
make
sudo make install
```

To uninstall:

```sh
sudo make uninstall
```

## Usage

```
martyrology [date]

  martyrology              today's entry
  martyrology feb 20       lookup by month name
  martyrology 2/20         lookup by number
  martyrology 02-20        lookup by number
  -l                       list all dates
  -r                       random day
  -h                       show help
```

### Examples

```sh
$ martyrology                  # today's saints
$ martyrology dec 25           # Christmas
$ martyrology 6/29             # Sts. Peter and Paul
$ martyrology 8/28             # St. Augustine
$ martyrology -r               # random day
$ martyrology -l               # list all 366 days
```

### Piping

```sh
martyrology | grep -i "martyr"         # find martyrs in today's entry
martyrology 3/17 | wc -w               # word count for St. Patrick's day
```

## Data

All 366 days of the Roman Martyrology (1962 edition), sourced from the [Divinum Officium](https://github.com/DivinumOfficium/divinum-officium) project. The data is embedded in the single-file binary — no external files needed.

## What Is the Martyrology?

The Roman Martyrology is read daily in religious communities as part of the Divine Office (at Prime). Each entry lists the saints, martyrs, confessors, and virgins commemorated on that date, with brief accounts of their lives and deaths. The 1962 edition is the last pre-conciliar version.

## Related Projects

| Tool | Description |
|------|-------------|
| **[drb](https://github.com/ecclesia-dev/drb)** | Douay-Rheims Bible |
| **[lectionary](https://github.com/ecclesia-dev/lectionary)** | TLM Daily Mass Readings |
| **[opus](https://github.com/ecclesia-dev/opus)** | Traditional Divine Office |
| **[pray](https://github.com/ecclesia-dev/pray)** | Catholic prayers (Rosary, Angelus, and more) |

*Ad Maiorem Dei Gloriam.*
