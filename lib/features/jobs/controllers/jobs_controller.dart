import 'package:get/get.dart';

import 'package:get/get.dart';

import '../models/job_model.dart';

class JobController extends GetxController {
  var selectedTab = JobStatus.newJob.obs;

  // Observable list of jobs
  var allJobs = <JobModel>[
    JobModel(
      id: "1",
      customerName: "Mike Johnson",
      vehicleType: "Truck",
      vehicleModel: "Ford F-150",
      serviceName: "Premium Wash",
      dateTime: "Jan 20, 2025 • 04:30 PM",
      address: "789 Pine Road. Industrial Park, CA 90212",
      price: 149.00,
      status: JobStatus.newJob,
    ),
    JobModel(
      id: "2",
      customerName: "Sarah Connor",
      vehicleType: "Sedan",
      vehicleModel: "Tesla Model 3",
      serviceName: "Interior Detail",
      dateTime: "Jan 21, 2025 • 10:00 AM",
      address: "456 Oak Ave, Cyberdyne, CA 90210",
      price: 89.00,
      status: JobStatus.active,
    ),
  ].obs;

  void changeTab(JobStatus status) => selectedTab.value = status;

  // Filtered list based on tab
  List<JobModel> get filteredJobs =>
      allJobs.where((job) => job.status == selectedTab.value).toList();

  int get newJobsCount =>
      allJobs.where((j) => j.status == JobStatus.newJob).length;
}
