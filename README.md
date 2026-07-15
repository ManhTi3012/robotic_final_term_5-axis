# Mô Phỏng Điều Khiển và Động Lực Học Tay Máy 5 Bậc Tự Do

Repository này chứa mã nguồn MATLAB/Simulink và mô hình 3D cho dự án tính toán động học, động lực học và mô phỏng điều khiển bám quỹ đạo cho tay máy robot 5 bậc tự do (5-DOF).

## How to Run

Để chạy mô phỏng dự án này trên máy của bạn, vui lòng làm theo các bước sau:

1. **Khởi động MATLAB** và mở thư mục gốc của repository này.
2. **Add to Path:** Click chuột phải vào thư mục gốc $\rightarrow$ Chọn **Add to Path** $\rightarrow$ **Selected Folders and Subfolders** để MATLAB nhận diện toàn bộ các hàm phụ trợ.
3. **Nạp thông số:** Mở thư mục `simulink` và chạy file script `robot_DataFile.m`. Bước này sẽ nạp các biến môi trường và thông số vật lý cần thiết vào Workspace.
4. **Chạy Mô phỏng:** Mở file `robot.slx` (nằm trong thư mục `simulink`).
5. Nhấn nút **Run** trên thanh công cụ của Simulink để xem kết quả.
   
> Bạn có thể thay đổi hoặc thêm các điểm đích của quỹ đạo bằng cách chỉnh sửa trực tiếp bên trong function `waypoint_manager` của file Simulink.

---

## Cấu Trúc Thư Mục (Project Structure)

Dự án được chia thành các phân hệ chính như sau để tiện quản lý:

### 1. `simulink/` (File chạy chính)
Chứa các thành phần cốt lõi để mô phỏng hệ thống:
* `robot.slx`: File mô hình Simulink chính (bao gồm bộ điều khiển, quy hoạch quỹ đạo và mô hình Simscape).
* `robot_DataFile.m`: Script khởi tạo tham số.
* `link_*.STEP`: Các file CAD định dạng STEP của từng khâu (từ 0 đến 5) được import vào Simscape.

### 2. `matlab/` (Thuật toán lõi)
Chứa các script và function MATLAB xử lý tính toán chuyên sâu:
* **Không gian thao tác & Quỹ đạo:**
  * `ve_workspace.m`: Vẽ và trực quan hóa không gian làm việc của robot sử dụng Point Cloud.
  * `task_space_line_jerk7.m`: Thuật toán sinh quỹ đạo đường thẳng trong không gian thao tác.
  * `mo_phong_so.m`: Script vẽ đồ thị quỹ đạo từ `task_space_line_jerk7.m` và lực từ `dong_luc_hoc.m` để đối chiếu độc lập với kết quả của Simulink.
* **Động học (Kinematics):**
  * `forward_kinematic.m` / `dong_hoc_thuan.m`: Tính toán động học thuận.
  * `dong_hoc_thuan_sym.m`: Tính động học thuận sử dụng biến kí hiệu (symbolic).
  * `inverse_kinematic.m` / `dong_hoc_nguoc.m`: Giải bài toán động học ngược.
* **Động lực học (Dynamics):**
  * `dong_luc_hoc.m`: Script chính để tính toán các thông số động lực học.
  * `calc_M.m`: ma trận khối lượng (Mass matrix).
  * `calc_h.m`: lực suy rộng của thành phần Coriolis và lực quán tính ly tâm.
  * `calc_G.m`: lực suy rộng do thế năng (trọng trường).

### 3. `model_3D/`
Chứa các file thiết kế cơ khí nguyên bản của cánh tay robot được dựng trên phần mềm SolidWorks.

### 4. Media & Output
* `video/`: Nơi lưu trữ các video quay lại kết quả mô phỏng (VD: `square_path`, `planar_path`, `diagonal_path`).
* `png/`: Chứa các hình ảnh trích xuất từ Scope và đồ thị 3D dùng để viết báo cáo đồ án.

> *Lưu ý: Các thư mục như `test`, `slprj`, và `simulink-3d-scope` là các thư mục nháp hoặc chứa file tạm thời sinh ra trong quá trình MATLAB biên dịch mô phỏng nên không cần quan tâm đến chúng.*
