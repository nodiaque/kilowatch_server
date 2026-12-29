# Kilowatch Server in docker for Unraid
This allow unraid to host the Kilowatch server, a community package for Nemesis / HMG-API (https://github.com/zpoon/gen5w-kilowatch)


**Configuration:** 
Everything is configured from environment file. If you want to enable HTTPS through reverse proxy, read official instruction at:
https://github.com/zpoon/gen5w-kilowatch/blob/main/server/README.md


## Env params
| Name | Description | Default |
| --- | --- | --- |
| KW_PORT | The port it listen to | 8080 |
| KW_DB | Database location | /data/kilowatch.db |
| KW_SECURE | Enable HTTPS only (1) | 0 (Disable) |
| UID | User Identifier | 99 |
| GID | Group Identifier | 100 |


## Run example
```
docker run --name Kilowatch_Server -d \
	-p 8080:8080/tcp \
	--env 'UID=99' \
	--env 'GID=100' \
	--volume /path/to/data:/data \
	nodiaque/kilowatch_server
```

This Docker was mainly edited for better use with Unraid, if you don't use Unraid you should definitely try it!


### Support Thread for unraid template: https://forums.unraid.net/topic/151809-support-nodiaque-gameserver-docker
### Support for Kilowatch Server itself: https://github.com/zpoon/gen5w-kilowatch
