let client ?(host = "github.com") ?client_secret client_id =
  let url path = "https://" ^ host ^ path in
  Openapi_oauth2.client ?client_secret
    ~authorization_endpoint:(url "/login/oauth/authorize")
    ~device_authorization_endpoint:(url "/login/device/code")
    ~token_endpoint:(url "/login/oauth/access_token")
    client_id
