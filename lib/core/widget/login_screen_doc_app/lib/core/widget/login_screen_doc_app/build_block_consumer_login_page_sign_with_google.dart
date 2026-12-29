import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../../features/Auth/data/logic/cubit/cubit/cubit/sigin_in_with_google_cubit.dart';
import '../../../../../home_page/home_page.dart';

class BuildBlockConsumerLoginPageSignWithGoogle extends StatelessWidget {
  final Widget child;
  const BuildBlockConsumerLoginPageSignWithGoogle({ required this.child});

  @override
  Widget build(BuildContext context) {
    return buildBlockConsumerLoginPageSignWithGoogle(child);
  }
}

 Widget buildBlockConsumerLoginPageSignWithGoogle( Widget child , ) {
  return BlocConsumer<SiginInWithGoogleCubit, SiginInWithGoogleState>(
    listener: _handleAuthListener,
    builder:(context , state)=> _buildUi(context, state, child)
  );
}

void _handleAuthListener(BuildContext context, SiginInWithGoogleState state) {
  state.whenOrNull(
    success: (response) => _onAuthenticated(context),
    failure: (message) => _onError(context, message)
  );
}

void _onAuthenticated(BuildContext context) {
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => HomePage()),
  );
}

void _onError(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message),backgroundColor: Colors.red,),);
}
Widget _buildUi(
  BuildContext context,
  SiginInWithGoogleState state,
  Widget child,
) {
  final isLoading = state.maybeWhen(loading: () => true, orElse: () => false);

  return AbsorbPointer(
    absorbing: isLoading,
    child: Opacity(opacity: isLoading ? 0.6 : 1.0, child: child),
  );
}

