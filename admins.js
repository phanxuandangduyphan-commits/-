// ===== TÀI KHOẢN ADMIN (file riêng, chỉ nằm trên server) =====
// Mỗi dòng là 1 tài khoản. Sửa xong chạy lại:  wrangler deploy
// Thêm role: "ctv" cho tài khoản CTV => chỉ quản lý KEY, KHÔNG sửa được Thông báo / CTV / Scan.
//   Ví dụ: { username: "ten_ctv", password: "matkhau", role: "ctv" },
// Không ghi role (hoặc role: "admin") => toàn quyền.
// Xóa 1 dòng = tài khoản đó mất quyền ngay; đổi mật khẩu = các phiên cũ bị đăng xuất.
export const ADMINS = [
  { username: "admin", password: "adminpxdduy" },
  { username: "admin", password: "quynhless" },
];
