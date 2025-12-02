// 页面加载完成后执行
window.addEventListener('DOMContentLoaded', function() {
    // 侧边栏菜单交互
    const menuItems = document.querySelectorAll('.sidebar-menu li');
    menuItems.forEach(item => {
        item.addEventListener('click', function() {
            // 移除所有菜单项的活跃状态
            menuItems.forEach(menuItem => {
                menuItem.classList.remove('active');
            });
            // 添加当前菜单项的活跃状态
            this.classList.add('active');
        });
    });

    // 检查是否需要显示侧边栏折叠按钮
    const toggleSidebarBtn = document.getElementById('toggle-sidebar');
    const sidebar = document.querySelector('.sidebar');
    const mainContent = document.querySelector('.main-content');
    
    if (toggleSidebarBtn) {
        toggleSidebarBtn.addEventListener('click', function() {
            sidebar.classList.toggle('collapsed');
            mainContent.classList.toggle('expanded');
        });
    }

    // 表单提交验证
    const forms = document.querySelectorAll('form');
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            // 简单的表单验证
            const requiredFields = this.querySelectorAll('[required]');
            let isValid = true;
            
            requiredFields.forEach(field => {
                if (!field.value.trim()) {
                    isValid = false;
                    field.classList.add('error');
                    // 显示错误信息（如果有相关的错误元素）
                    const errorElement = document.getElementById(field.name + '-error');
                    if (errorElement) {
                        errorElement.textContent = '此字段为必填项';
                        errorElement.style.display = 'block';
                    }
                } else {
                    field.classList.remove('error');
                    const errorElement = document.getElementById(field.name + '-error');
                    if (errorElement) {
                        errorElement.style.display = 'none';
                    }
                }
            });

            if (!isValid) {
                e.preventDefault();
                alert('请填写所有必填字段');
            }
        });
    });

    // 为必填字段添加失焦验证
    const requiredFields = document.querySelectorAll('[required]');
    requiredFields.forEach(field => {
        field.addEventListener('blur', function() {
            if (!this.value.trim()) {
                this.classList.add('error');
                const errorElement = document.getElementById(this.name + '-error');
                if (errorElement) {
                    errorElement.textContent = '此字段为必填项';
                    errorElement.style.display = 'block';
                }
            } else {
                this.classList.remove('error');
                const errorElement = document.getElementById(this.name + '-error');
                if (errorElement) {
                    errorElement.style.display = 'none';
                }
            }
        });
    });

    // 数字输入验证
    const numberInputs = document.querySelectorAll('input[type="number"]');
    numberInputs.forEach(input => {
        input.addEventListener('input', function() {
            // 确保输入的是数字
            this.value = this.value.replace(/[^0-9]/g, '');
        });
    });

    // 处理模态框（如果有的话）
    const modalTriggers = document.querySelectorAll('[data-target]');
    const modals = document.querySelectorAll('.modal');
    const closeButtons = document.querySelectorAll('.close-modal, .modal-backdrop');
    
    modalTriggers.forEach(trigger => {
        trigger.addEventListener('click', function() {
            const targetId = this.getAttribute('data-target');
            const modal = document.getElementById(targetId);
            if (modal) {
                modal.classList.add('show');
                document.body.style.overflow = 'hidden'; // 防止背景滚动
            }
        });
    });

    closeButtons.forEach(button => {
        button.addEventListener('click', function() {
            const modal = this.closest('.modal');
            if (modal) {
                modal.classList.remove('show');
                document.body.style.overflow = ''; // 恢复背景滚动
            }
        });
    });

    // 点击模态框内容区域外关闭（可选）
    modals.forEach(modal => {
        modal.addEventListener('click', function(e) {
            if (e.target === this) {
                this.classList.remove('show');
                document.body.style.overflow = '';
            }
        });
    });

    // ESC键关闭模态框
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            modals.forEach(modal => {
                if (modal.classList.contains('show')) {
                    modal.classList.remove('show');
                    document.body.style.overflow = '';
                }
            });
        }
    });

    // 处理删除确认
    const deleteButtons = document.querySelectorAll('.delete-btn');
    deleteButtons.forEach(button => {
        button.addEventListener('click', function(e) {
            e.preventDefault();
            const deleteUrl = this.getAttribute('href');
            if (confirm('确定要删除这条记录吗？此操作不可撤销。')) {
                window.location.href = deleteUrl;
            }
        });
    });

    // 表格行悬停效果
    const tableRows = document.querySelectorAll('table tbody tr');
    tableRows.forEach(row => {
        row.addEventListener('mouseenter', function() {
            this.classList.add('hover');
        });
        row.addEventListener('mouseleave', function() {
            this.classList.remove('hover');
        });
    });

    // 初始化日期选择器（如果有input type="date"）
    const dateInputs = document.querySelectorAll('input[type="date"]');
    dateInputs.forEach(input => {
        // 设置最大日期为今天
        const today = new Date().toISOString().split('T')[0];
        input.max = today;
    });

    // 处理状态切换按钮
    const statusButtons = document.querySelectorAll('.status-toggle');
    statusButtons.forEach(button => {
        button.addEventListener('click', function() {
            const currentStatus = this.getAttribute('data-status');
            const newStatus = currentStatus === 'active' ? 'inactive' : 'active';
            this.setAttribute('data-status', newStatus);
            
            // 更新按钮样式
            if (newStatus === 'active') {
                this.classList.remove('inactive');
                this.classList.add('active');
                this.textContent = '激活';
            } else {
                this.classList.remove('active');
                this.classList.add('inactive');
                this.textContent = '禁用';
            }
        });
    });

    // 搜索功能
    const searchInputs = document.querySelectorAll('.search-input');
    searchInputs.forEach(input => {
        input.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();
            const table = this.closest('.table-container').querySelector('table');
            const rows = table.querySelectorAll('tbody tr');
            
            rows.forEach(row => {
                const text = row.textContent.toLowerCase();
                row.style.display = text.includes(searchTerm) ? '' : 'none';
            });
        });
    });

    // 处理分页
    const paginationLinks = document.querySelectorAll('.pagination a');
    paginationLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            if (!this.classList.contains('disabled')) {
                // 这里可以添加加载中状态
                // 实际的分页请求由后端处理
            } else {
                e.preventDefault();
            }
        });
    });

    // 初始化统计卡片动画
    const statsCards = document.querySelectorAll('.stats-card');
    statsCards.forEach((card, index) => {
        setTimeout(() => {
            card.classList.add('fade-in');
        }, index * 100);
    });
});

// 工具函数
function showMessage(message, type = 'info') {
    // 创建消息元素
    const messageElement = document.createElement('div');
    messageElement.className = `system-message ${type}`;
    messageElement.textContent = message;
    
    // 添加到页面
    document.body.appendChild(messageElement);
    
    // 显示消息
    setTimeout(() => {
        messageElement.classList.add('show');
    }, 10);
    
    // 自动关闭
    setTimeout(() => {
        messageElement.classList.remove('show');
        setTimeout(() => {
            document.body.removeChild(messageElement);
        }, 300);
    }, 3000);
}

// 表单提交后的消息处理
function handleFormSubmission(form, successMessage, errorMessage) {
    const submitButton = form.querySelector('button[type="submit"]');
    const originalText = submitButton.textContent;
    
    submitButton.disabled = true;
    submitButton.textContent = '提交中...';
    
    // 模拟表单提交
    setTimeout(() => {
        submitButton.disabled = false;
        submitButton.textContent = originalText;
        
        // 这里应该是实际的表单提交逻辑
        // 成功时
        showMessage(successMessage, 'success');
        
        // 如果需要重置表单
        if (form.hasAttribute('data-reset')) {
            form.reset();
        }
        
        // 如果需要关闭模态框
        const modal = form.closest('.modal');
        if (modal) {
            modal.classList.remove('show');
            document.body.style.overflow = '';
        }
    }, 1000);
}

// 检查用户权限
function checkPermission(requiredPermission) {
    // 这里应该根据实际的权限系统来实现
    // 目前只是一个示例
    const userPermissions = window.userPermissions || [];
    return userPermissions.includes(requiredPermission);
}

// 根据权限隐藏/显示元素
function applyPermissionBasedDisplay() {
    const restrictedElements = document.querySelectorAll('[data-permission]');
    restrictedElements.forEach(element => {
        const requiredPermission = element.getAttribute('data-permission');
        if (!checkPermission(requiredPermission)) {
            element.style.display = 'none';
        }
    });
}