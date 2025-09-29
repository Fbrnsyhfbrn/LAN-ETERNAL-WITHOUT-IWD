# Manage WiFi Automatically Based on LAN (iwd)

Skrip ini otomatis mematikan WiFi saat LAN terhubung dan mengaktifkan WiFi saat LAN tidak terhubung. Menggunakan **iwd** untuk WiFi dan **systemd** untuk otomatisasi.

## Prasyarat

- Linux dengan systemd  
- iwd sudah terpasang (`sudo pacman -S iwd` atau sesuai distro)  
- Akses root (sudo)  
- Interface LAN dan WiFi valid (`enp0s25` dan `wlan0` pada contoh)  
- Wajib menggunakan iwd jika menggunakan network manager itu tidak usah menggunakan ini

## Instalasi

1. Ekstrak zip:

```bash
unzip manage-wifi-installer.zip
cd manage-wifi-installer
```

2. Jalankan installer:

```bash
sudo bash install.sh
```

3. Reboot sistem untuk memastikan service berjalan otomatis.

## Catatan

- Ganti `SSID` sesuai jaringan WiFi di `manage-wifi-based-on-lan.sh`.  
- Ganti interface LAN/WiFi jika berbeda (`ip link` untuk cek).  
- Skrip ini bekerja dengan **iwd**, pastikan iwd aktif dan dikelola (`systemctl enable iwd`).  
