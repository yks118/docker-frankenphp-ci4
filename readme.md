# Docker FrankenPHP CI4

기존 Docker 에 [FrankenPHP](https://frankenphp.dev/) 가 있지만, 자동 업데이트를 사용하기 위해서는 [AI 제미니](https://gemini.google.com/)가 이미지 단위로 해야한다고 해서..  
만들어둔 저장소 입니다.  
[CodeIgniter4](https://github.com/codeigniter4/CodeIgniter4) 용으로 빌드가 되며, 일반 PHP 사이트도 사용은 가능할거라 생각됩니다.

## yaml

```yaml
services:
  frankenphp:
    image: ghcr.io/yks118/docker-frankenphp-ci4:latest
    container_name: frankenphp
    restart: unless-stopped
    environment:
      - TZ=Asia/Seoul
    ports:
      - "80:80"
    volumes:
      - ./Caddyfile:/etc/caddy/Caddyfile
      - ./apps:/app
      - ./override.ini:/usr/local/etc/php/conf.d/z-override.ini:ro
```

## override.ini

```ini
date.timezone = Asia/Seoul
memory_limit = 128M
```
