/// Flutter Framework Base — 基础工具层
///
/// 提供整个框架的核心基础类型：
/// - [Result] / [Success] / [Failure] — 统一操作结果类型
/// - [AppException] 体系 — 框架异常基类
/// - [AppLogger] — 日志抽象接口
/// - [BaseController] — 资源管理基类
/// - [BaseWidget] / [BaseStatefulWidget] — Presentation 基类
/// - [BaseViewModel] — ViewModel 基类
/// - 扩展方法 — StringExt / ListExt / DateTimeExt
library;

// 核心类型
export 'src/domain/result.dart';
export 'src/domain/exceptions.dart';
export 'src/domain/base_controller.dart';

// 日志
export 'src/logger/app_logger.dart';
export 'src/logger/log_level.dart';
export 'src/logger/console_logger.dart';
export 'src/logger/silent_logger.dart';

// Presentation 基类
export 'src/presentation/base_widget.dart';
export 'src/presentation/base_view_model.dart';

// 扩展方法
export 'src/extensions/string_ext.dart';
export 'src/extensions/list_ext.dart';
export 'src/extensions/date_time_ext.dart';

// 常量
export 'src/constants/app_constants.dart';
export 'src/constants/regex_patterns.dart';

// 工具类
export 'src/utils/debouncer.dart';
export 'src/utils/throttle.dart';
export 'src/utils/event_bus.dart';
export 'src/utils/date_util.dart';
export 'src/utils/decimal_utils.dart';
export 'src/utils/reg_exp_util.dart';
export 'src/utils/sp_utils.dart';
export 'src/utils/password_checker.dart';

// Widget 扩展
export 'src/extensions/widget_extensions.dart';
export 'src/extensions/padding_extensions.dart';

// 输入格式化器
export 'src/formatters/num_length_input_formatter.dart';
export 'src/formatters/thousand_separator_input_formatter.dart';
export 'src/formatters/precision_limit_formatter.dart';

// 格式化工具
export 'src/formatters/currency_formatter.dart';
