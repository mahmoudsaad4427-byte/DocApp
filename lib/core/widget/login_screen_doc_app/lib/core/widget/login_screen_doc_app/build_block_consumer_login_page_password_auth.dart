import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../features/Auth/data/logic/cubit/cubit/sign_in_with_password_cubit.dart';
import '../../../../../home_page/home_page.dart';

class BuildBlockConsumerLoginPagePasswordAuth extends StatelessWidget {
  final Widget child;
  const BuildBlockConsumerLoginPagePasswordAuth(this.child);

  @override
  Widget build(BuildContext context) {
    return buildBlockConsumer(child);
  }
}

Widget buildBlockConsumer(Widget child) {
  return BlocConsumer<SignInWithPasswordCubit, SignInWithPasswordState>(
    builder: (context, state) => _buildUi(context, state, child),
    listener: _handleAuthListener,
  );
}

void _handleAuthListener(BuildContext context, SignInWithPasswordState state) {
  state.whenOrNull(
    authenticated: (user) => _onAuthenticated(context),
    error: (message) => _onError(message, context),
  );
}

void _onAuthenticated(BuildContext context) {
  Navigator.push(context, MaterialPageRoute(builder: (context) => HomePage()));
}

void _onError(String message, BuildContext context) {
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message), backgroundColor: Colors.red));
}

Widget _buildUi(
  BuildContext context,
  SignInWithPasswordState state,
  Widget child,
) {
  final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);

  return AbsorbPointer(
    absorbing: isLoading,
    child: Opacity(opacity: isLoading ? 0.6 : 1.0, child: child),
  );
}
