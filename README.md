This is an example of custom MCP server written in Python. It uses US National Weather Service APIs to fetch the weather of a US location based on coordinates. 

It also has a Dockerfile that allows us to deploy this server straight away to cloud run using:

```
gcloud run deploy weather-mcp \
  --source . \
  --allow-unauthenticated \
  --region us-central1
```