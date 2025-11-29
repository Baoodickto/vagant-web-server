Vagrant.configure("2") do |config|
  # 1. Cấu hình OS Box
  config.vm.box = "ubuntu/focal64"

  # 2. Cấu hình Network (Mạng riêng)
  config.vm.network "private_network", ip: "192.168.56.20"

  # 3. Cấu hình Synced Folder (Đồng bộ thư mục)
  # "./html" là thư mục trên máy thật (Windows)
  # "/vagrant/html" là thư mục trên máy ảo (Linux)
  config.vm.synced_folder "./html", "/vagrant/html"

  # 4. Cấu hình tài nguyên phần cứng (RAM, CPU)
  config.vm.provider "virtualbox" do |vb|
    vb.name = "Web_Server_Do_An" # Đặt tên cho dễ nhìn trong VirtualBox
    vb.memory = "2048"           # Cấp 2GB RAM (2048MB)
    vb.cpus = 2                  # Cấp 2 nhân CPU
  end

  # 5. Tích hợp Provisioning Tool (Shell Script)
  # Gọi file install.sh bên ngoài vào chạy
  config.vm.provision "shell", path: "install.sh"
end