# HTB Machine Search Script

## Overview

This script provides a quick and efficient way to search through HackTheBox (HTB) machine writeups created by S4vitar. It allows users to easily find specific machines and access their corresponding walkthroughs and solutions.

## Description

S4vitar is a renowned cybersecurity professional who has documented numerous HackTheBox machine solutions. This search tool was developed to help penetration testing students and cybersecurity enthusiasts quickly locate and reference specific machine writeups from S4vitar's extensive collection.

## Features

- Search HTB machines by name, OS, IP.
- Filter machines by difficulty level
- Quick access to S4vitar's walkthroughs
- Command-line interface for easy integration into your workflow

## Usage

	u) Update database
	m) Looking properties by machine name
	i) Looking machine name by IP address
	o) Get machines by OS
	y) Get youtube video resolution
	d) Get machines by difficulty
	s) Get machines by Skill
	h) Show help text

## Example

- ./searcher.sh -m Fulcrum
- ./searcher.sh -o Linux -d Insane
- ./searcher.sh -y Holiday
