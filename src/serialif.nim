import asyncdispatch, httpclient, json, strutils
const api = "https://color.serialif.com"
var headers = newHttpHeaders({
    "Connection": "keep-alive",
    "user-agent": "Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36",
    "Host": "color.serialif.com",
    "accept": "application/json"
})

proc get_color_by_name*(color:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/" & $color)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc search_color_by_name*(color:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/keyword=" & $color)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_color_by_rgb*(rgb:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/" & rgb)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc search_color_by_rgb*(rgb:int): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/rgb=" & $rgb)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_color_by_rgba*(rgba:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/" & rgba)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc search_color_by_rgba*(rgba:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/rgba=" & rgba)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_color_by_hsl*(hsl:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/hsl=" & hsl)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

proc get_color_by_hsla*(hsla:string): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  try:
    let response = await client.get(api & "/hsla=" & hsla)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()

