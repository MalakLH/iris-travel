import 'package:flutter/material.dart';

class SignUpScreen extends StatelessWidget {
	const SignUpScreen({super.key});

	static const _background = Color(0xFFF5F9FF);
	static const _lightBlue = Color(0xFF74A4C3);

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			backgroundColor: _background,
			body: SafeArea(
				child: SingleChildScrollView(
					padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.stretch,
						children: [
							const SizedBox(height: 24.0),
							_buildLogoSection(),
							const SizedBox(height: 40.0),
							_buildLabeledField(label: 'Full name'),
							const SizedBox(height: 16.0),
							_buildLabeledField(label: 'Email', keyboardType: TextInputType.emailAddress),
							const SizedBox(height: 16.0),
							_buildLabeledField(label: 'Password', obscureText: true),
							const SizedBox(height: 16.0),
							_buildLabeledField(label: 'Confirm Password', obscureText: true),
							const SizedBox(height: 24.0),
							_PrimaryButton(
								label: 'Sign up',
								textColor: Colors.black,
								borderColor: Colors.black,
								onPressed: () {
									Navigator.pushReplacementNamed(context, '/login');
								},
							),
							const SizedBox(height: 24.0),
							Center(
								child: Text(
									'OR',
									style: TextStyle(
										color: _lightBlue,
										fontWeight: FontWeight.w600,
									),
								),
							),
							const SizedBox(height: 16.0),
							_PrimaryButton(
								label: 'Login with Google',
								leading: const Icon(Icons.g_mobiledata, size: 24.0, color: Colors.redAccent),
								borderColor: Colors.grey.shade400,
								onPressed: () {},
							),
							const SizedBox(height: 12.0),
							_PrimaryButton(
								label: 'Login with Facebook',
								leading: const Icon(Icons.facebook, size: 22.0, color: Color(0xFF1778F2)),
								borderColor: Colors.grey.shade400,
								onPressed: () {},
							),
							const SizedBox(height: 24.0),
						],
					),
				),
			),
		);
	}

	Widget _buildLogoSection() {
		return Column(
			mainAxisSize: MainAxisSize.min,
			children: [
				const Icon(
					Icons.location_on_outlined,
					size: 64.0,
					color: Colors.black,
				),
				const SizedBox(height: 8.0),
				Row(
					mainAxisAlignment: MainAxisAlignment.center,
					children: [
						_UnderlinedWord(text: 'Iris', color: _lightBlue, isBold: false),
						const SizedBox(width: 4.0),
						_UnderlinedWord(text: 'Travel', color: Colors.black87, isBold: true),
					],
				),
			],
		);
	}

	static Widget _buildLabeledField({
		required String label,
		TextInputType? keyboardType,
		bool obscureText = false,
	}) {
		return Column(
			crossAxisAlignment: CrossAxisAlignment.start,
			children: [
				Text(
					label,
					style: const TextStyle(
						color: Colors.black87,
						fontSize: 14.0,
						fontWeight: FontWeight.w500,
					),
				),
				const SizedBox(height: 8.0),
				TextFormField(
					keyboardType: keyboardType,
					obscureText: obscureText,
					decoration: InputDecoration(
						hintText: 'Value',
						hintStyle: TextStyle(color: Colors.grey.shade500),
						filled: true,
						fillColor: Colors.white,
						contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
						enabledBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(30.0),
							borderSide: BorderSide(color: Colors.grey.shade400),
						),
						focusedBorder: OutlineInputBorder(
							borderRadius: BorderRadius.circular(30.0),
							borderSide: const BorderSide(color: Colors.black87, width: 1.2),
						),
					),
				),
			],
		);
	}
}

class _UnderlinedWord extends StatelessWidget {
	const _UnderlinedWord({
		required this.text,
		required this.color,
		required this.isBold,
	});

	final String text;
	final Color color;
	final bool isBold;

	@override
	Widget build(BuildContext context) {
		return Container(
			decoration: BoxDecoration(
				border: Border(
					bottom: BorderSide(color: color, width: 2.0),
				),
			),
			padding: const EdgeInsets.only(bottom: 2.0),
			child: Text(
				text,
				style: TextStyle(
					color: color,
					fontSize: 24.0,
					fontWeight: isBold ? FontWeight.w700 : FontWeight.w600,
				),
			),
		);
	}
}

class _PrimaryButton extends StatelessWidget {
	const _PrimaryButton({
		required this.label,
		required this.onPressed,
		this.textColor,
		this.borderColor,
		this.leading,
	});

	final String label;
	final VoidCallback onPressed;
	final Color? textColor;
	final Color? borderColor;
	final Widget? leading;

	@override
	Widget build(BuildContext context) {
		return SizedBox(
			height: 48.0,
			child: OutlinedButton(
				style: OutlinedButton.styleFrom(
					backgroundColor: Colors.white,
					side: BorderSide(color: borderColor ?? Colors.grey.shade400, width: 1.2),
					shape: const StadiumBorder(),
					padding: const EdgeInsets.symmetric(horizontal: 16.0),
				),
				onPressed: onPressed,
				child: Row(
					mainAxisAlignment: MainAxisAlignment.center,
					mainAxisSize: MainAxisSize.min,
					children: [
						if (leading != null) ...[
							leading!,
							const SizedBox(width: 8.0),
						],
						Text(
							label,
							style: TextStyle(
								color: textColor ?? Colors.black,
								fontSize: 16.0,
								fontWeight: FontWeight.w700,
							),
						),
					],
				),
			),
		);
	}
}
