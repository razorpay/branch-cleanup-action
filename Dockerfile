FROM alpine:latest@sha256:deacde40308b959536d03736c06b3d40e090189155a25fe244ec5c606cf9dc2e
MAINTAINER Jessica Frazelle <jess@linux.com>

LABEL "com.github.actions.name"="Branch Cleanup"
LABEL "com.github.actions.description"="Delete the branch after a pull request has been merged"
LABEL "com.github.actions.icon"="activity"
LABEL "com.github.actions.color"="red"

RUN	apk add --no-cache \
	bash \
	ca-certificates \
	curl \
	jq

COPY cleanup-pr-branch /usr/bin/cleanup-pr-branch

USER nobody
ENTRYPOINT ["cleanup-pr-branch"]
