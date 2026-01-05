import 'package:get/get.dart';

import '../models/job_detail_model.dart';

class JobDetailController extends GetxController {
  // Mocking the data from the image
  var jobDetail = JobDetailModel(
    bookingId: "#50-8CD91",
    schedule: "Jan 20-04:30 PM",
    customerName: "Mike Johnson",
    customerPhone: "+1 555 -0789",
    vehicleType: "Truck",
    vehicleModel: "Ford F-150",
    vehicleColor: "Blue",
    packageName: "Premium Wash",
    totalPrice: 149.00,
    paymentMethod: "Cash",
    address: "789 Pine Road. Industrial Park, CA 90212",
    currentStep: JobStep.arrived, // Starting state based on your image
  ).obs;

  void updateStep(JobStep nextStep) {
    // Logic to update UI based on button click
    jobDetail.value = JobDetailModel(
      bookingId: jobDetail.value.bookingId,
      schedule: jobDetail.value.schedule,
      customerName: jobDetail.value.customerName,
      customerPhone: jobDetail.value.customerPhone,
      vehicleType: jobDetail.value.vehicleType,
      vehicleModel: jobDetail.value.vehicleModel,
      vehicleColor: jobDetail.value.vehicleColor,
      packageName: jobDetail.value.packageName,
      totalPrice: jobDetail.value.totalPrice,
      paymentMethod: jobDetail.value.paymentMethod,
      address: jobDetail.value.address,
      currentStep: nextStep,
    );
  }
}
