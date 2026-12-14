FROM python:3
LABEL maintainer="Arne Wohlert <16501863+shaguarger@users.noreply.github.com>"

# /tag holds the PlatformIO release this image is built for; copying it
# invalidates the build cache whenever a new release triggers a build.
COPY tag /tag
RUN curl -fsSL -o /tmp/get-platformio.py https://raw.githubusercontent.com/platformio/platformio-core-installer/master/get-platformio.py \
 && python /tmp/get-platformio.py \
 && rm /tmp/get-platformio.py /tag
ENV PATH="/root/.platformio/penv/bin:${PATH}"
RUN platformio platform update
