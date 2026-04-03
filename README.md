<div align="center">
    <h2>Alwie Attar Elfandra</h2>
    <h2>2306241726</h2>
</div>


### 1. Level
- Tuas (Lever) hanya bisa berinteraksi saat status "off".
- Menarik tuas memicu sekuens 3 platform naik secara bertahap (tidak serentak) ke `y = -3.15`.
- Setiap platform memiliki jeda 2 detik saat berada di atas, lalu kemudian turun kembali.
- Tuas akan reset otomatis setelah platform ke-3 kembali turun.

### 2. Lava
- Membuat scene Lava Mandiri dengan shader kustom yang bergerak menggunakan GLSL.
- Menambahkan area Collision maut: saat Player menyentuhnya, keseluruhan *scene* akan otomatis merestart (`get_tree().call_deferred("reload_current_scene")`).

### 3. Player
- **Walk (Default)**: Kecepatan awal diturunkan dari 10.0 menjadi 7.0.
- **Run (Shift)**: Kecepatan lari pada nilai 10.0.
- **Crouch (Ctrl)**: Kecepatan lambat (2.5). Tinggi kamera, kapsul player, dan Collision Shape di-scale -50% untuk merunduk dan menghindari objek dari atas. Player tidak bisa lompat saat sedang merunduk.

### 4. Koin
- Script berdiri-sendiri yang ditambahkan ke `coin.tscn` agar bisa dipakai secara luas.
- Berputar pada sumbu Y setiap _frame_.
- Menggunakan kalkulasi gelombang rotasi *(sin wave)* agar koin terlihat sedikit naik turun/mengambang secara dinamis di tempat. 
- Koin dihancurkan saat diambil, lalu akan hidup kembali sesuai status map awal ketika _scene_ direload setelah mati/kena lava.
