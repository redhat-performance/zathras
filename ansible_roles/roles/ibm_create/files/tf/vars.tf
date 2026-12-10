variable "machine_type" {
  description = "IBM Cloud VSI profile (instance type)"
  type        = string
}

variable "cloud_os_version" {
  description = "OS version identifier"
  type        = string
}

variable "run_label" {
  description = "Label for this test run"
  type        = string

  validation {
    condition     = length("zathras_run_id:${var.run_label}") <= 128
    error_message = "run_label must be 113 characters or fewer so the zathras_run_id tag stays within IBM's 128-character tag limit."
  }
}

variable "region" {
  description = "IBM Cloud region"
  type        = string
  default     = "us-south"
}

variable "zone" {
  description = "IBM Cloud zone within region"
  type        = string
  default     = "us-south-1"
}

variable "test_user" {
  description = "User for SSH access"
  type        = string
}

variable "ssh_key_id" {
  description = "ID of an existing SSH key in IBM Cloud (persistent or not). When set, Terraform attaches this key and skips the by-name lookup."
  type        = string
  default     = ""
}

variable "ssh_key_name" {
  description = "Name of an existing SSH key in IBM Cloud (persistent or not). Used to look up the key ID only when ssh_key_id is empty."
  type        = string
  default     = ""
}

variable "vm_image" {
  description = "IBM Cloud image ID"
  type        = string
}

variable "vm_count" {
  description = "Number of VSIs to create"
  type        = number
  default     = 1
}

variable "network_count" {
  description = "Number of additional networks"
  type        = number
  default     = 0
}

variable "ibm_vpc_name" {
  description = "Existing VPC name (if empty, creates new VPC)"
  type        = string
  default     = ""
}

variable "resource_group_id" {
  description = "IBM Cloud resource group ID"
  type        = string
  default     = ""
}

variable "disk_count" {
  description = "Number of data volumes per instance"
  type        = number
  default     = 0
}

variable "disk_size" {
  description = "Size of each data volume in GB"
  type        = number
  default     = 100
}

variable "disk_profile" {
  description = "IBM Cloud volume profile"
  type        = string
  default     = "general-purpose"
}

variable "use_spot_instances" {
  description = "Use spot instances for VSIs"
  type        = bool
  default     = false
}

# User / Project (and other cloud tags) are declared generically via
# burden's add_vars_tf and appended onto this file at create time —
# do not redeclare them here, terraform rejects duplicate declarations.
