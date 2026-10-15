import 'package:flutter/material.dart';
import 'package:ungdungonthi/giaodienhocsinh/StudentNavigation.dart';
class TaiLieuDaLuu extends StatefulWidget {
	const TaiLieuDaLuu({super.key});
	@override
	TaiLieuDaLuuState createState() => TaiLieuDaLuuState();
}
class TaiLieuDaLuuState extends State<TaiLieuDaLuu> {
	String _selectedType = 'Tất cả';

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SafeArea(
				child: Container(
					constraints: const BoxConstraints.expand(),
					color: Color(0xFFFFFFFF),
					child: Column(
						crossAxisAlignment: CrossAxisAlignment.start,
						children: [
							Expanded(
								child: IntrinsicHeight(
									child: Container(
										color: Color(0xFFFFFFFF),
										width: double.infinity,
										height: double.infinity,
										child: SingleChildScrollView(
											child: Column(
												crossAxisAlignment: CrossAxisAlignment.start,
												children: [
													IntrinsicHeight(
														child: Container(
															decoration: BoxDecoration(
																gradient: LinearGradient(
																	begin: Alignment(-1, -1),
																	end: Alignment(-1, 1),
																	colors: [
																		Color(0xFFFFFFFF),
																		Color(0xB0F3EBEB),
																	],
																),
															),
															padding: const EdgeInsets.only( top: 48),
															width: double.infinity,
															child: Column(
																crossAxisAlignment: CrossAxisAlignment.start,
																children: [
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 26, left: 14, right: 14),
																			width: double.infinity,
																			child: Row(
																				mainAxisAlignment: MainAxisAlignment.spaceBetween,
																				children: [
																					StudentBackButton(
																						icon: Image.network(
																							"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6yrgz13h_expires_30_days.png",
																							fit: BoxFit.fill,
																						),
																					),
																					Text(
																						"Tài liệu đã lưu",
																						style: TextStyle(
																							color: Color(0xFF16202E),
																							fontSize: 22,
																							fontWeight: FontWeight.bold,
																						),
																					),
																					Container(
																						decoration: BoxDecoration(
																							borderRadius: BorderRadius.circular(100),
																						),
																						width: 34,
																						height: 34,
																						child: ClipRRect(
																							borderRadius: BorderRadius.circular(100),
																							child: Image.network(
																								"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0mjmzism_expires_30_days.png",
																								fit: BoxFit.fill,
																							)
																						)
																					),
																				]
																			),
																		),
																	),
																	IntrinsicHeight(
																		child: Container(
																			margin: const EdgeInsets.only( bottom: 227, left: 20, right: 20),
																			width: double.infinity,
																			child: Column(
																				crossAxisAlignment: CrossAxisAlignment.start,
																				children: [
																					IntrinsicHeight(
																						child: Container(
																							margin: const EdgeInsets.only( bottom: 25),
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												borderRadius: BorderRadius.circular(8),
																												color: Color(0xFFF1F3F6),
																											),
																											padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 8),
																														width: 26,
																														height: 26,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/7jlscqlo_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Text(
																														"Tìm tài liệu...",
																														style: TextStyle(
																															color: Color(0xFF667085),
																															fontSize: 16,
																														),
																													),
																													Expanded(
																														child: Container(
																															width: double.infinity,
																															child: SizedBox(),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														width: 34,
																														height: 24,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/efdspicb_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											width: double.infinity,
																											child: Row(
																												children: [
																													Expanded(
																														child: InkWell(
																															onTap: () => setState(() => _selectedType = 'Tất cả'),
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: _selectedType == 'Tất cả'
																																			? Color(0xFFFF3B7D)
																																			: Color(0xFFF1F2F6),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 10),
																																	margin: const EdgeInsets.only( right: 9),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"Tất cả",
																																				style: TextStyle(
																																					color: _selectedType == 'Tất cả'
																																						? Color(0xFFFFFFFF)
																																						: Color(0xFF667085),
																																					fontSize: 16,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () => setState(() => _selectedType = 'PDF'),
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: _selectedType == 'PDF'
																																			? Color(0xFFFF3B7D)
																																			: Color(0xFFF1F2F6),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 10),
																																	margin: const EdgeInsets.only( right: 8),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"PDF",
																																				style: TextStyle(
																																					color: _selectedType == 'PDF'
																																						? Color(0xFFFFFFFF)
																																						: Color(0xFF667085),
																																					fontSize: 16,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () => setState(() => _selectedType = 'DOC'),
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: _selectedType == 'DOC'
																																			? Color(0xFFFF3B7D)
																																			: Color(0xFFF1F2F6),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 10),
																																	margin: const EdgeInsets.only( right: 9),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"DOC",
																																				style: TextStyle(
																																					color: _selectedType == 'DOC'
																																						? Color(0xFFFFFFFF)
																																						: Color(0xFF667085),
																																					fontSize: 16,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																													Expanded(
																														child: InkWell(
																															onTap: () => setState(() => _selectedType = 'Hình ảnh'),
																															child: IntrinsicHeight(
																																child: Container(
																																	decoration: BoxDecoration(
																																		borderRadius: BorderRadius.circular(8),
																																		color: _selectedType == 'Hình ảnh'
																																			? Color(0xFFFF3B7D)
																																			: Color(0xFFF1F2F6),
																																	),
																																	padding: const EdgeInsets.symmetric(vertical: 10),
																																	width: double.infinity,
																																	child: Column(
																																		children: [
																																			Text(
																																				"Hình ảnh",
																																				style: TextStyle(
																																					color: _selectedType == 'Hình ảnh'
																																						? Color(0xFFFFFFFF)
																																						: Color(0xFF667085),
																																					fontSize: 16,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		]
																																	),
																																),
																															),
																														),
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																					IntrinsicHeight(
																						child: Container(
																							width: double.infinity,
																							child: Column(
																								crossAxisAlignment: CrossAxisAlignment.start,
																								children: [
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 20),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 44,
																														height: 46,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/fe7cjbi2_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			width: double.infinity,
																																			child: Text(
																																				"Tóm tắt công thức Toán 12.pdf",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"PDF · 2.4 MB · 22/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/ja94csxn_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 20),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 46,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/4w334e98_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Đề thi thử Vật lý.docx",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"DOCX · 1.8 MB · 20/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/d5iuvrrf_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 9, bottom: 9, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 20),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 44,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/0v4gff67_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Sơ đồ tư duy Hóa học.png",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"PNG · 1.2 MB · 18/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/z3y62s94_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																											margin: const EdgeInsets.only( bottom: 20),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 46,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/razls032_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Lý thuyết Dao động.pdf",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"PDF · 3.1 MB · 15/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/3epabtba_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																									IntrinsicHeight(
																										child: Container(
																											decoration: BoxDecoration(
																												border: Border.all(
																													color: Color(0xFFEEF0F4),
																													width: 1,
																												),
																												borderRadius: BorderRadius.circular(10),
																												color: Color(0xFFFFFFFF),
																											),
																											padding: const EdgeInsets.only( top: 8, bottom: 8, left: 12, right: 12),
																											width: double.infinity,
																											child: Row(
																												children: [
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(8),
																														),
																														margin: const EdgeInsets.only( right: 10),
																														width: 42,
																														height: 46,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(8),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/mr6cprw1_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																													Expanded(
																														child: IntrinsicHeight(
																															child: Container(
																																margin: const EdgeInsets.only( right: 10),
																																width: double.infinity,
																																child: Column(
																																	crossAxisAlignment: CrossAxisAlignment.start,
																																	children: [
																																		Container(
																																			margin: const EdgeInsets.only( bottom: 5),
																																			child: Text(
																																				"Từ vựng tiếng Anh.docx",
																																				style: TextStyle(
																																					color: Color(0xFF17233C),
																																					fontSize: 15,
																																					fontWeight: FontWeight.bold,
																																				),
																																			),
																																		),
																																		Text(
																																			"DOCX · 1.5 MB · 08/10/2026",
																																			style: TextStyle(
																																				color: Color(0xFF667085),
																																				fontSize: 13,
																																			),
																																		),
																																	]
																																),
																															),
																														),
																													),
																													Container(
																														decoration: BoxDecoration(
																															borderRadius: BorderRadius.circular(10),
																														),
																														width: 18,
																														height: 18,
																														child: ClipRRect(
																															borderRadius: BorderRadius.circular(10),
																															child: Image.network(
																																"https://storage.googleapis.com/tagjs-prod.appspot.com/v1/D7CNdugjbT/6hqmq8cd_expires_30_days.png",
																																fit: BoxFit.fill,
																															)
																														)
																													),
																												]
																											),
																										),
																									),
																								]
																							),
																						),
																					),
																				]
																			),
																		),
																	),
																]
															),
														),
													),
												],
											)
										),
									),
								),
							),
						],
					),
				),
			),
		);
	}
}