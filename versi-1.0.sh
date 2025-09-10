#!/bin/bash
# Password Generator dengan Kombinasi Berurutan dan Terbalik
# Script ini menghasilkan variasi password bertingkat dari nama input
# kalau bisa ngoding bantu kembangin bang

clear
echo "=================================================="
echo "    PASSWORD GENERATOR BY : DX. RDX. X. "
echo "                   UNTUK TERMUX"
echo "=================================================="
echo

# Fungsi utama untuk generate password
generate_password() {
    local name=$1
    local name_lower=$(echo "$name" | tr '[:upper:]' '[:lower:]')
    local timestamp=$(date +"%Y%m%d_%H%M%S")
    local output_file="${name_lower}pass_${timestamp}.txt"
    
    echo "Generating sequential and reverse passwords for: $name"
    echo "=================================================="
    
    # Hapus file output jika sudah ada
    if [ -f "$output_file" ]; then
        rm "$output_file"
    fi


    # a. Nama + huruf a-z
    for char in {a..z}; do
    echo "${name_lower}${char}" | tee -a "$output_file"
    done

    # b. Nama + huruf z-a (terbalik)
    for char in z y x w v u t s r q p o n m l k j i h g f e d c b a; do
    echo "${name_lower}@${char}" | tee -a "$output_file"
    done

    # c. Huruf a-z + nama
    for char in {a..z}; do
    echo "${char}${name_lower}" | tee -a "$output_file"
    done

    # d. Huruf z-a + nama (terbalik)
    for char in z y x w v u t s r q p o n m l k j i h g f e d c b a; do
    echo "${char}@${name_lower}" | tee -a "$output_file"
    done

    # e. Angka 9-0 + nama
    for i in $(seq 9 -1 0); do
    echo "${i}${name_lower}" | tee -a "$output_file"
    done

    # f. Nama + angka 1-9
    for i in {0..9}; do
    echo "${name_lower}@${i}" | tee -a "$output_file"
    done

    # g. Angka 1-9 + nama
    for i in {1..9}; do
    echo "${i}${name_lower}" | tee -a "$output_file"
    done

    # h. Nama + tahun 2000-3000 (increment 10 tahun untuk tidak terlalu banyak)
    for year in {2000..3000..10}; do
    echo "${name_lower}${year}" | tee -a "$output_file"
    done

    # j. Kombinasi dengan simbol @ # spes
    for i in $(seq 9 -1 0); do
    echo "${name_lower}@${i}" | tee -a "$output_file"
    echo "@${i}${name_lower}" | tee -a "$output_file"
    echo "${name_lower}#${i}" | tee -a "$output_file"
    echo "#${i}${name_lower}" | tee -a "$output_file"
    done

    for year in {2000..3000..10}; do
    echo "${name_lower}#${year}" | tee -a "$output_file"
    echo "#${year}${name_lower}" | tee -a "$output_file"
    echo "${name_lower}@${year}" | tee -a "$output_file"
    echo "@${year}${name_lower}" | tee -a "$output_file"
    done

    # k. Nama + angka berurutan 0-9 (0, 01, 012, ..., 0123456789)
    current_numbers=""
    for number in {0..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${name_lower}${current_numbers}" | tee -a "$output_file"
    done

    # k. Nama + angka berurutan terbalik 9-0 (9, 98, 987, ..., 9876543210)
    current_numbers=""
    for number in $(seq 9 -1 0); do
        current_numbers="${current_numbers}${number}"
        echo "${name_lower}${current_numbers}" | tee -a "$output_file"
    done

    # k. Nama + angka berurutan 1-9 (1, 12, 123, ..., 123456789)
    current_numbers=""
    for number in {1..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${name_lower}${current_numbers}" | tee -a "$output_file"
    done

    # l. Nama + angka berurutan terbalik 9-1 (9, 98, 987, ..., 987654321)
    current_numbers=""
    for number in $(seq 9 -1 1); do
        current_numbers="${current_numbers}${number}"
        echo "${name_lower}${current_numbers}" | tee -a "$output_file"
    done

    # l. Angka berurutan 0-9 + nama (0, 01, 012, ... + nama)
    current_numbers=""
    for number in {0..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${current_numbers}${name_lower}" | tee -a "$output_file"
    done

    # m. Angka berurutan terbalik 9-0 + nama (9, 98, 987, ... + nama)
    current_numbers=""
    for number in $(seq 9 -1 0); do
        current_numbers="${current_numbers}${number}"
        echo "${current_numbers}${name_lower}" | tee -a "$output_file"
    done

    # n. Angka berurutan 1-9 + nama (1, 12, 123, ... + nama)
    current_numbers=""
    for number in {1..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${current_numbers}${name_lower}" | tee -a "$output_file"
    done

    # o. Angka berurutan terbalik 9-1 + nama (9, 98, 987, ... + nama)
    current_numbers=""
    for number in $(seq 9 -1 1); do
        current_numbers="${current_numbers}${number}"
        echo "${current_numbers}${name_lower}" | tee -a "$output_file"
    done

    # p. Nama + huruf berurutan (a, ab, abc, ..., abcdefghijklmnopqrstuvwxyz)
    current_sequence=""
    for char in {a..z}; do
        current_sequence="${current_sequence}${char}"
        echo "${name_lower}${current_sequence}" | tee -a "$output_file"
    done

    # q. Nama + angka berurutan (1, 12, 123, ..., 123456789)
    current_numbers=""
    for number in {1..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${name_lower}${current_numbers}" | tee -a "$output_file"
    done

    # r. Huruf berurutan + nama (a, ab, abc, ... + nama)
    current_sequence=""
    for char in {a..z}; do
        current_sequence="${current_sequence}${char}"
        echo "${current_sequence}${name_lower}" | tee -a "$output_file"
    done

    # r. Angka berurutan + nama (1, 12, 123, ... + nama)
    current_numbers=""
    for number in {1..9}; do
        current_numbers="${current_numbers}${number}"
        echo "${current_numbers}${name_lower}" | tee -a "$output_file"
    done

    # r. Tambahan variasi lainnya
    echo "${name_lower}$@*" | tee -a "$output_file"
    echo "${name_lower}@$_" | tee -a "$output_file"
    echo "${name_lower}_@*#" | tee -a "$output_file"
    echo "${name_lower}*@$" | tee -a "$output_file"

    echo "=================================================="
    echo "SC | Passwords telah disimpan dalam file: $output_file"
    echo "Total password yang dihasilkan: $(wc -l < "$output_file")"
    echo "=================================================="
}

# Menu utama
while true; do
    echo "Pilihan:"
    echo "1. Generate password nama"
    echo "2. Tentang kami"
    echo "3. Keluar"
    echo
    read -p "Masukkan pilihan [1-3]: " choice
    
    case $choice in
        1)
            echo
            read -p "Masukkan nama: " name
            if [ -n "$name" ]; then
                echo
                generate_password "$name"
                echo
                read -p "Tekan Enter untuk melanjutkan..."
            else
                echo "Nama tidak boleh kosong!"
                read -p "Tekan Enter untuk melanjutkan..."
            fi
            ;;
        2)
            echo "Terima kasih telah menggunakan script ini!"
	    echo "INSTAGRAM : FULAN" sleep 3
		termux-open-url http://google.com
            ;;
        3)
            echo "Terima kasih telah menggunakan script ini!"
            exit 0
            ;;
        *)
            echo "Pilihan tidak valid!"
            read -p "Tekan Enter untuk melanjutkan..."
            ;;
    esac
    
    clear
    echo "=================================================="
    echo "    PASSWORD GENERATOR KOMBINASI BERURUTAN & TERBALIK"
    echo "                   UNTUK TERMUX"
    echo "=================================================="
    echo
done

