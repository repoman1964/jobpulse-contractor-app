.PHONY: help install dev build preview

help:
	@echo "JobPulse Contractor App"
	@echo "  make install   npm install"
	@echo "  make dev       Dev server on :3000"
	@echo "  make build     Production build"
	@echo "  make preview   Preview production build"

install:
	npm install

dev:
	npm run dev -- --port 3000 --host

build:
	npm run build

preview:
	npm run preview -- --port 3000 --host
