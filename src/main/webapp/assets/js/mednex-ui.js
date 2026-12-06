document.addEventListener('DOMContentLoaded',function(){
 // Mobile navigation: clicking the arrow area opens the submenu without losing keyboard access.
 document.querySelectorAll('.nav-dropdown').forEach(function(group){
  var parent=group.querySelector('.nav-parent');
  if(!parent)return;
  parent.addEventListener('click',function(e){if(window.matchMedia('(max-width:980px)').matches){e.preventDefault();group.classList.toggle('expanded');parent.setAttribute('aria-expanded',group.classList.contains('expanded')?'true':'false')}});
 });
 var chat=document.getElementById('mnChat');if(!chat)return;
 var open=document.getElementById('mnChatToggle'),panel=document.getElementById('mnChatPanel'),close=document.getElementById('mnChatClose'),form=document.getElementById('mnChatForm'),input=document.getElementById('mnChatInput'),messages=document.getElementById('mnChatMessages');
 function toggle(show){panel.hidden=!show;open.setAttribute('aria-expanded',String(show));if(show)input.focus()}
 open.addEventListener('click',function(){toggle(panel.hidden)});close.addEventListener('click',function(){toggle(false)});
 document.addEventListener('keydown',function(e){if(e.key==='Escape'&&!panel.hidden)toggle(false)});
 function answer(text){var t=text.toLocaleLowerCase('vi-VN');
  if(/đặt lịch|đặt hẹn|lịch khám|buổi khám|appointment/.test(t))return 'Bạn vào mục Đặt lịch khám, chọn chuyên khoa, ngày và buổi khám rồi gửi yêu cầu. Yêu cầu sẽ được lưu trong hệ thống ở trạng thái Chờ xác nhận, chưa phải lịch đã được bác sĩ xác nhận.';
  if(/chuyên khoa|tim mạch|nhi khoa|xương khớp|tổng quát/.test(t))return 'MEDNEX đang giới thiệu các nhóm khám tim mạch, cơ xương khớp, nhi khoa và khám tổng quát. Bạn có thể xem thêm trong trang Chuyên khoa.';
  if(/tài khoản|đăng nhập|đăng ký|mật khẩu/.test(t))return 'Để tạo tài khoản, chọn Đăng ký trên menu và điền họ tên, email, mật khẩu. Nếu đã có tài khoản, chọn Đăng nhập. Không chia sẻ mật khẩu trong chatbox.';
  if(/bác sĩ|khám với ai/.test(t))return 'Bạn có thể xem trang Đội ngũ bác sĩ. Bạn có thể chọn bác sĩ đang hoạt động khi điền form đặt lịch.';
  if(/giá|ưu đãi|gói khám|chi phí/.test(t))return 'Bạn xem mục Gói khám & ưu đãi. Các mức giá trên trang chỉ để minh họa, chưa phải giá chính thức.';
  if(/liên hệ|hotline|địa chỉ|giờ làm/.test(t))return 'Thông tin hotline, địa chỉ và giờ làm việc chưa được đơn vị triển khai cập nhật. Bạn có thể kiểm tra tại mục Liên hệ & Hỏi đáp.';
  if(/cấp cứu|khó thở|đau ngực|ngất/.test(t))return 'Chatbox không hỗ trợ tình huống khẩn cấp. Nếu đang gặp dấu hiệu nguy hiểm, hãy liên hệ cấp cứu địa phương hoặc cơ sở y tế gần nhất ngay.';
  return 'Mình là chatbox FAQ tự động. Bạn có thể hỏi về đặt lịch khám, chuyên khoa, bác sĩ, tài khoản hoặc gói khám. Thông tin chi tiết hơn đang được MEDNEX cập nhật.';}
 function add(text,role){var b=document.createElement('div');b.className='mn-bubble '+role;b.textContent=text;messages.appendChild(b);messages.scrollTop=messages.scrollHeight}
 function ask(value){var text=value.trim();if(!text)return;add(text,'user');add(answer(text),'bot');input.value=''}
 form.addEventListener('submit',function(e){e.preventDefault();ask(input.value)});
 chat.querySelectorAll('[data-chat-question]').forEach(function(b){b.addEventListener('click',function(){ask(b.dataset.chatQuestion)})});
});