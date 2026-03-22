// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'watchlist_api.dart';

// dart format off

// **************************************************************************
// RetrofitGenerator
// **************************************************************************

// ignore_for_file: unnecessary_brace_in_string_interps,no_leading_underscores_for_local_identifiers,unused_element,unnecessary_string_interpolations,unused_element_parameter,avoid_unused_constructor_parameters,unreachable_from_main

class _WatchlistApi implements WatchlistApi {
  _WatchlistApi(this._dio, {this.baseUrl, this.errorLogger}) {
    baseUrl ??= 'https://api.example.com';
  }

  final Dio _dio;

  String? baseUrl;

  final ParseErrorLogger? errorLogger;

  @override
  Future<WatchlistResp> fetchWatchlists() async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<WatchlistResp>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'watchlist/api/v1/fetchWatchlists',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    // final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    // late WatchlistResp _value;
    // try {
    //   _value = WatchlistResp.fromJson(_result.data!);
    // } on Object catch (e, s) {
    //   errorLogger?.logError(e, s, _options, response: _result);
    //   rethrow;
    // }
    // return _value;

    late WatchlistResp _value;
    final String response = await rootBundle.loadString(
      'assets/jsons/watchlist.json',
    );
    final data = jsonDecode(response);
    _value = WatchlistResp.fromJson(data);
    return _value;

  }

  @override
  Future<StockResp> fetchStocks({String? watchlistId}) async {
    final _extra = <String, dynamic>{};
    final queryParameters = <String, dynamic>{r'watchlistId': watchlistId};
    final _headers = <String, dynamic>{};
    const Map<String, dynamic>? _data = null;
    final _options = _setStreamType<StockResp>(
      Options(method: 'GET', headers: _headers, extra: _extra)
          .compose(
            _dio.options,
            'watchlist/api/v1/fetchStocks',
            queryParameters: queryParameters,
            data: _data,
          )
          .copyWith(baseUrl: _combineBaseUrls(_dio.options.baseUrl, baseUrl)),
    );
    // final _result = await _dio.fetch<Map<String, dynamic>>(_options);
    // late StockResp _value;
    // try {
    //   _value = StockResp.fromJson(_result.data!);
    // } on Object catch (e, s) {
    //   errorLogger?.logError(e, s, _options, response: _result);
    //   rethrow;
    // }
    // return _value;

    late StockResp _value;
    final String response = await rootBundle.loadString(
      'assets/jsons/stocks.json',
    );
    final data = jsonDecode(response);
    _value = StockResp.fromJson(data);
    return _value;
  }

  RequestOptions _setStreamType<T>(RequestOptions requestOptions) {
    if (T != dynamic &&
        !(requestOptions.responseType == ResponseType.bytes ||
            requestOptions.responseType == ResponseType.stream)) {
      if (T == String) {
        requestOptions.responseType = ResponseType.plain;
      } else {
        requestOptions.responseType = ResponseType.json;
      }
    }
    return requestOptions;
  }

  String _combineBaseUrls(String dioBaseUrl, String? baseUrl) {
    if (baseUrl == null || baseUrl.trim().isEmpty) {
      return dioBaseUrl;
    }

    final url = Uri.parse(baseUrl);

    if (url.isAbsolute) {
      return url.toString();
    }

    return Uri.parse(dioBaseUrl).resolveUri(url).toString();
  }
}

// dart format on
