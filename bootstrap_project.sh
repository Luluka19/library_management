#!/usr/bin/env bash
set -euo pipefail

SOURCE_DIR="$(cd "$(dirname "$0")" && pwd)"
APP_DIR="$SOURCE_DIR/library_management_app"

if ! command -v rails >/dev/null 2>&1; then
  echo "Rails не найден. Установите Ruby через rbenv и Rails 7.1.6, затем повторите запуск."
  exit 1
fi
if [[ "$(rails -v)" != "Rails 7.1.6" ]]; then
  echo "Ожидается Rails 7.1.6, обнаружено: $(rails -v)"
  exit 1
fi
if [[ -e "$APP_DIR" ]]; then
  echo "Каталог $APP_DIR уже существует. Удалите его или переименуйте перед повторным запуском."
  exit 1
fi

rails new "$APP_DIR" -d postgresql --skip-git
cp "$SOURCE_DIR/Gemfile" "$APP_DIR/Gemfile"
cp "$SOURCE_DIR/.ruby-version" "$APP_DIR/.ruby-version"
cp "$SOURCE_DIR/.gitignore" "$APP_DIR/.gitignore"
cd "$APP_DIR"
bundle install
rails generate devise:install
rails generate devise User
rails active_storage:install

# Overlay the lab implementation after generators have created their required files.
for path in app config db test docs README.md SUBMISSION_CHECKLIST.md; do
  if [[ -e "$SOURCE_DIR/$path" ]]; then
    cp -a "$SOURCE_DIR/$path" "$APP_DIR/"
  fi
done
rm -f "$APP_DIR/app/views/layouts/application.html.erb"

bundle install
rails db:create
rails db:migrate
rails db:seed

echo
echo "Проект создан: $APP_DIR"
echo "Запуск: cd '$APP_DIR' && rails server"
echo "Тесты:  cd '$APP_DIR' && rails test"
