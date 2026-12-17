FROM alpine:3.25

ENV LANG=C.UTF-8

RUN apk add --no-cache bash curl gcc git libgcc libstdc++ musl-dev \
      neovim npm python3 ripgrep shellcheck stylua tree-sitter-cli

RUN set -eux; \
    npm install -g --prefix /usr/local @anthropic-ai/claude-code@2.1.352 \
      --allow-scripts=@anthropic-ai/claude-code; \
    claude --version; \
    npm cache clean --force

CMD ["bash"]
