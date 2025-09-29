import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:http/http.dart';
import 'dart:async';
import 'dart:convert';
import 'package:result_dart/result_dart.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'dart:developer';

import 'package:teste/view_teste_inputs.dart';

class ApiException implements Exception {
  final String title;
  final String detail;
  final String instance;
  final int status;

  ApiException(
      {required this.detail,
      required this.status,
      required this.title,
      required this.instance});

  @override
  String toString() => 'ApiException: $detail (Status Code: $status)';

  factory ApiException.fromResponse(http.Response response) {
    try {
      final json = jsonDecode(response.body) as Map<String, dynamic>;

      final title = json['title'] as String? ?? 'Erro desconhecido';
      final status = json['status'] as int? ?? response.statusCode;
      final detail = json['detail'] as String? ?? 'Nenhum detalhe fornecido';
      final instance = json['instance'] as String? ?? '';

      return ApiException(
          title: title, status: status, detail: detail, instance: instance);
    } catch (e) {
      return ApiException(
        title: response.reasonPhrase ?? 'Erro Inesperado do Servidor',
        status: response.statusCode,
        detail:
            'A resposta do servidor não seguiu o formato esperado. Corpo: ${response.body}',
        instance: '',
      );
    }
  }
}

class NotFoundException implements Exception {
  NotFoundException();
}

class UnauthorizedException implements Exception {
  UnauthorizedException();
}

class ForbiddenException implements Exception {
  ForbiddenException();
}

class MustUpdateException implements Exception {
  MustUpdateException();
}

class TooManyRequestsException implements Exception {
  TooManyRequestsException();
}

class InternalServerErrorException implements Exception {
  InternalServerErrorException();
}

class BaseHttpClientDecoration extends BaseClient {
  final bool _needAuthorization = true;
  final Client _inner;

  BaseHttpClientDecoration(this._inner);

  @override
  Future<StreamedResponse> send(BaseRequest request) async {
    String token = '';
    String appVersion = '';

    request.headers['Content-Type'] = 'application/json; charset=UTF-8';

    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      appVersion = packageInfo.version;
    } catch (e, s) {
      log('Erro ao pegar app_version no decorator de BaseHttpClientDecoration',
          error: e, stackTrace: s);

      appVersion = '';
    }

    if (appVersion.isNotEmpty) {
      request.headers['App-Version'] = appVersion;
    }

    if (_needAuthorization) {
      try {
        final prefs = await SharedPreferences.getInstance();
        token = prefs.getString('_token') ?? '';
      } catch (e, s) {
        log(
          'Erro ao pegar token do sharedPreferences no decorator de BaseHttpClientDecoration',
          error: e,
          stackTrace: s,
        );

        token = '';
      }

      if (token.isNotEmpty) {
        request.headers['Authorization'] = 'Bearer $token';
      }
    }

    return _inner.send(request);
  }
}

class BaseService {
  final String _baseUrl;
  final http.Client _client;

  BaseService({required http.Client client, required String baseUrl})
      : _client = client,
        _baseUrl = baseUrl;

  Future<http.Response> get(
      {required String path, required Duration duration}) async {
    // MUDANÇA 1: Comente ou remova a chamada de rede real.
    return await _client.get(Uri.parse('$_baseUrl$path')).timeout(duration);
    print("--- SIMULANDO UMA RESPOSTA DE ERRO DO SERVIDOR ---");
    // MUDANÇA 2: Crie e retorne uma resposta falsa com status 410.
    // O corpo pode ser um JSON de erro qualquer, para simular uma API real.
    // Isso é importante para testar se o `ApiException.fromResponse` consegue fazer o parse.
    // final fakeErrorBody = jsonEncode({
    //   "title": "Internal Server Error",
    //   "status": 500,
    //   "detail":
    //       "Ocorreu um erro inesperado no processamento da sua requisição.",
    //   "instance": "$_baseUrl$path"
    // });

    // // Adicionamos um pequeno delay para simular o tempo da requisição.
    // await Future.delayed(const Duration(seconds: 1));

    // // MUDANÇA 3: Retorne uma resposta falsa com status 500.
    // return http.Response(fakeErrorBody, 500, headers: {
    //   'Content-Type': 'application/json',
    // });
  }

  dynamic handleResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      case 201:
        return json.decode(response.body);
      case 404:
        throw NotFoundException();
      case 410:
        throw MustUpdateException();
      default:
        throw ApiException.fromResponse(
            response); // Simplificado para usar seu factory
    }
  }
}

class ProductService {
  final BaseService _baseService;

  ProductService(this._baseService);

  AsyncResult<Map<String, dynamic>> getProducts() async {
    try {
      // 1. Faz a chamada. Se a rede falhar, o 'catch' abaixo será acionado.
      final response = await _baseService.get(
          path: 'sss', duration: const Duration(seconds: 15));

      // 2. Se a chamada de rede for bem-sucedida (qualquer status code),
      //    o handleResponse é chamado para interpretar o resultado.
      //    Se ele lançar uma exceção (ex: MustUpdateException), o 'catch' também será acionado.
      final jsonData =
          _baseService.handleResponse(response) as Map<String, dynamic>;

      // 3. Se tudo deu certo, retorna o sucesso.
      return Success(jsonData);
    } on Exception catch (e) {
      // 4. Captura QUALQUER exceção, seja da rede (passo 1) ou do handleResponse (passo 2).
      return Failure(e);
    }
  }
}

abstract class IProductRepository {
  AsyncResult<List<Product>> getProducts();
}

class ProductRepository implements IProductRepository {
  final ProductService _productService;

  ProductRepository(this._productService);

  @override
  AsyncResult<List<Product>> getProducts() async {
    final result = await _productService.getProducts();

    return result.fold(
      (productListJson) {
        try {
          final product = Product.fromJson(productListJson);
          return Success([product]);
        } on Exception catch (e) {
          return Failure(
              Exception('Erro ao converter os dados dos produtos: $e'));
        }
      },
      (failure) {
        return Failure(failure);
      },
    );
  }
}

class StatInfo {
  final String name;
  final String url;

  StatInfo({required this.name, required this.url});

  factory StatInfo.fromJson(Map<String, dynamic> json) {
    return StatInfo(
      name: json['name'] as String,
      url: json['url'] as String,
    );
  }
}

class Product {
  final int id;
  final String name;
  final StatInfo? decreasedStat;
  final StatInfo? increasedStat;

  Product({
    required this.id,
    required this.name,
    this.decreasedStat,
    this.increasedStat,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    try {
      final decreasedStatJson = json['decreased_stat'];
      final increasedStatJson = json['increased_stat'];

      return Product(
        id: json['id'] as int,
        name: json['name'] as String,
        decreasedStat: decreasedStatJson != null
            ? StatInfo.fromJson(decreasedStatJson)
            : null,
        increasedStat: increasedStatJson != null
            ? StatInfo.fromJson(increasedStatJson)
            : null,
      );
    } catch (e) {
      throw FormatException('Erro ao fazer o parse do JSON de Nature: $e');
    }
  }
}

class ProductViewModel {
  final IProductRepository _productRepository;

  ProductViewModel(this._productRepository);

  bool is410Error = false;

  Future<void> loadProducts() async {
    final result = await _productRepository.getProducts();

    result.fold(
      (products) {
        // Lógica para lidar com a lista de produtos
        for (var product in products) {
          print('Nome: ${product.name}, Poder: ${product.increasedStat?.name}');
        }
      },
      (error) {
        if (error is MustUpdateException) {
          is410Error = true;
          // Lógica para mostrar modal de atualização
          print('Erro 410: Você deve atualizar o app.');
        } else if (error is UnauthorizedException) {
          // Lógica para redirecionar para a tela de login
          print(
              'Erro 401: Usuário não autorizado. Redirecionando para login...');
        } else if (error is NotFoundException) {
          print('Erro 404: Recurso não encontrado.');
        } else if (error is ApiException) {
          print('Erro da API: ${error.title} - ${error.detail}');
        } else {
          print('Erro desconhecido: $error');
        }
        print('Erro ao carregar produtos: $error');
      },
    );
  }
}

class ProductView extends StatefulWidget {
  const ProductView({super.key});

  @override
  State<ProductView> createState() => _ProductViewState();
}

class _ProductViewState extends State<ProductView> {
  late final ProductViewModel _viewModel;

  void modalError410(String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Você deve atualizar o seu app'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    _viewModel = ProductViewModel(
      ProductRepository(
        ProductService(
          BaseService(
            client: BaseHttpClientDecoration(http.Client()),
            baseUrl: 'https://pokeapi.co/api/v2/nature/',
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Produtos')),
      body: Center(
        child: ElevatedButton(
          onPressed: () async {
            await _viewModel.loadProducts();
          },
          child: const Text('Carregar Produtos'),
        ),
      ),
    );
  }
}

void main(List<String> args) {
  void _inject() {}

  runApp(const MaterialApp(home: ViewTesteInputs()));
}




// lib/
// ├── data/
// │   ├── core/
// │   │   └──  http_client.dart  # <-- (Interface/Abstração)
// │   ├── datasources/
// │   │   └── remote/
// │   │       └── product_remote_datasource.dart # Este arquivo usará o HttpClient
// |   ├── repositories/     # Abstrações dos repositórios
// ├── domain/
// │   ├── entities/         # Entidades de negócio
// │   └── usecases/         # Casos de uso
// └── ui/
//     ├── app_widget.dart   # Widget raiz com o MaterialApp.router
//     ├── shared/
//     │   └── components/
//     │   └── theme/
//     ├── core/
//     │   └── tracking/
//     │   └── navigation/
//     │       ├── app_routes.dart  # Constantes com os nomes das rotas
//     │       └── router.dart      # Configuração do GoRouter (ou outro)
//     └── home
//         ├── home_screen.dart
//         └── home_viewmodel.dart
//         ... # outros módulos/features



