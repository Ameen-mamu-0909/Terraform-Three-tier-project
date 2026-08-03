resource "aws_vpc" "main" {
    cidr_block = var.vpc_cidr 
    enable_dns_hostnames = true

    tags = merge (
        local.common_tags,
        var.vpc_tags, 
        {
           Name = local.Name
        }
    )
}    

resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.main.id 

    tags = var.igw_tags   
}


resource "aws_subnet" "public" {
    count = length(var.public_subnet_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.public_subnet_cidrs[count.index]
    availability_zone = var.availability_zones[count.index]
    map_public_ip_on_launch = true

    tags = {
        Name = "public-subnet-${count.index + 1}"
    }
} 

resource "aws_subnet" "private_app" {
    count = length(var.private_subnet_app_cidrs)
    vpc_id = aws_vpc.main.id
    cidr_block = var.private_subnet_app_cidrs[count.index]
    availability_zone = var.zone_ids[count.index]

    tags = {
        Name = "private_subnet_app-${count.index + 1}"
    }
} 

resource "aws_subnet" "private_db" {
    count = length(var.private_subnet_db_cidrs) 
    vpc_id =  aws_vpc.main.id 
    cidr_block = var.private_subnet_db_cidrs[count.index]
    availability_zone = var.zone_id[count.index]

    tags = {
        Name = "private_subnet_db-${count.index + 1}"
    }
}

resource "aws_eip" "nat" {
    domain = "vpc" 

    tags = var.eip_tags 
}

resource "aws_nat_gateway" "nat" {
    allocation_id = aws_eip.nat.id
    subnet_id     = aws_subnet.public[0].id

    tags = var.nat_tags
    depends_on = [aws_internet_gateway.igw]
}  

resource "aws_route" "public_internet_access" {
    route_table_id         = aws_route_table.public.id
    destination_cidr_block = "0.0.0.0/0"
    gateway_id             = aws_internet_gateway.igw.id
} 

resource "aws_route" "private_app_internet_access" {
    route_table_id         = aws_route_table.private_app.id
    destination_cidr_block = "0.0.0.0/0"
    nat_gateway_id         = aws_nat_gateway.nat.id
} 
     
resource "aws_route_table" "public" {
    vpc_id = aws_vpc.main.id

    tags = var.public_route_table
}

resource "aws_route_table" "private_app" {
    vpc_id = aws_vpc.main.id

    tags = var.private_route_table_app
}

resource "aws_route_table" "private_db" {
    vpc_id = aws_vpc.main.id

    tags = var.private_route_table_db
}
resource "aws_route_table_association" "public" {
    count = length(var.public_subnet_cidrs)

    subnet_id      = aws_subnet.public[count.index].id
    route_table_id = aws_route_table.public.id
}

resource "aws_route_table_association" "private_app" {
    count = length(var.private_subnet_app_cidrs)

    subnet_id      = aws_subnet.private_app[count.index].id
    route_table_id = aws_route_table.private_app.id
}

resource "aws_route_table_association" "private_db" {
    count = length(var.private_subnet_db_cidrs)

    subnet_id      = aws_subnet.private_db[count.index].id
    route_table_id = aws_route_table.private_db.id
}