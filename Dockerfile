FROM redmine:7.0

# GemfileのRailsバージョン指定（8.1.4固定など）を8.1.4.1以上へ緩和
RUN sed -i "s/gem 'rails', '8.1.4'/gem 'rails', '>= 8.1.4.1', '< 8.2'/g" Gemfile

# frozenモードを一時解除してRails（およびactivestorage）をアップデート
RUN bundle config set --local frozen false && \
    bundle update rails activestorage --conservative && \
    bundle config set --local frozen true