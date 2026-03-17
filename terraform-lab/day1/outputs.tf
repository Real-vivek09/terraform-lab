output "file_path" {
  description = "The path to the created file"
  value       = local_file.hello.filename
}

output "file_content" {
  description = "The content written to the file"
  value       = local_file.hello.content
}
