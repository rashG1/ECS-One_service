resource "aws_ecs_service" "app" {
  name            = "app-service-${var.env}"
  cluster         = var.cluster_id
  task_definition = var.task_definition_arn
  desired_count   = 1
  launch_type     = "EC2"
  network_configuration {
  subnets         = var.private_subnet_ids
  security_groups = [var.ecs_task_sg_id]
  assign_public_ip = false
}


  
  load_balancer {
    target_group_arn = var.target_group_arn
    container_name   = "app"
    container_port   = 3000
  }

  depends_on = [var.alb_listener]
}
