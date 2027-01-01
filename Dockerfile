FROM node:24-bookworm-slim
ENV config_dir=/config
ENV HTTP_HOST=0.0.0.0
RUN mkdir -p /usr/src/app && mkdir /config
WORKDIR /usr/src/app

COPY package.json /usr/src/app
COPY .snyk /usr/src/app
RUN npm install

COPY default_settings.js /usr/src/app
COPY index.js /usr/src/app
COPY mqtt/hadockermon_mqtt.js /usr/src/app/mqtt/hadockermon_mqtt.js
CMD ["npm", "start"]
