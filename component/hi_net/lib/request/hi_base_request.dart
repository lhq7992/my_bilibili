enum HttpMethod { GET, POST, DELETE }

abstract class HiBaseRequest {
  // curl -X GET "http://api.devio.org/uapi/test/test?requestPrams=11" -H "accept: */*"
  // curl -X GET "https://api.devio.org/uapi/test/test/1

  var pathParams;
  bool useHttps = true;

  bool isHttps() => useHttps;

  String authority() {
    return "api.devio.org";
  }

  HttpMethod httpMethod();

  String path();

  bool needLogin();

  Map<String, String> params = Map();

  String url() {
    Uri uri;
    String pathStr = path();
    //拼接Path参数
    if (pathParams != null) {
      if (path().endsWith("/")) {
        pathStr = "${pathStr}$pathParams";
      } else {
        pathStr = "${pathStr}/$pathParams";
      }
    }
    //http和https切换
    if (isHttps()) {
      uri = Uri.https(authority(), pathStr, params);
    } else {
      uri = Uri.http(authority(), pathStr, params);
    }
    print("url: ${uri.toString()}");
    return uri.toString();
  }

  //添加参数
  HiBaseRequest addParams(String key, Object value) {
    params[key] = value.toString();
    return this;
  }

  Map<String, dynamic> header = {};

  //添加header
  HiBaseRequest addHeader(String key, Object value) {
    header[key] = value.toString();
    return this;
  }
}
