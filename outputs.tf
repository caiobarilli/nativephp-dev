output "php_app_url" {
  value = "http://localhost:${var.php_port}"
}

output "db_connection" {
  value = "mysql://nativeuser:nativepass@localhost:${var.mysql_port}/nativephp"
}
