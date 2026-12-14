# So sanh `git revert` va `git reset --hard`

- **`git revert <commit>`**: Tao mot **commit moi** co tac dung dao nguoc lai thay doi cua commit can hoan tac. Lich su commit van duoc giu nguyen va tien ve phia truoc, nen an toan khi lam viec nhom hoac da day len remote repository.
- **`git reset --hard <commit>`**: Dua con tro nhanh (va thu muc lam viec/staging area) **lui tro ve** dung trang thai cua commit dich, dong thoi **xoa bo** cac commit sau do khoi nhanh hien tai va huy moi thay doi chua commit. Neu dung tren nhanh da chia se/push len remote se de gay xung dot lich su.

# Cau hoi ve giay phep ma nguon mo (Phan 5.1)

- **(a) Loai giay phep da chon**: Giay phep **MIT** thuoc nhom **permissive**.
- **(b) Diem khac biet chinh giua MIT va GPL-3.0**: MIT cho phep su dung, sua doi va phan phoi lai (ke ca trong ma nguon dong/thuong mai) chi can giu thong bao ban quyen va mien tru trach nhiem, khong bat buoc phan phoi ma nguon phai sinh theo cung giay phep; trong khi GPL-3.0 la giay phep **copyleft**, yeu cau khi phan phoi phan mem/ban phat sinh dua tren ma nguon GPL-3.0 thi phai cung cap ma nguon va giu nguyen giay phep GPL-3.0.
- **(c) 3 phan mem ma nguon mo da dung trong bai va giay phep**:
  1. **GNU Bash**: GPL-3.0-or-later.
  2. **Git**: GPLv2.
  3. **GNU Core Utilities (`coreutils`)**: GPL-3.0-or-later.
