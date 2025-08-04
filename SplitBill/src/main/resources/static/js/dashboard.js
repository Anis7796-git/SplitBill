document.addEventListener('DOMContentLoaded', function() {
    // Mobile menu toggle
    document.querySelectorAll('.sidebar-tab').forEach(item => {
        item.addEventListener('click', function() {
            if (window.innerWidth <= 768) {
                document.getElementById('menu-toggle').checked = false;
            }
        });
    });

    // Group selection handler
    document.querySelectorAll('.sidebar-tab[data-group-id]').forEach(button => {
        button.addEventListener('click', function() {
            document.querySelectorAll('.sidebar-tab').forEach(tab => tab.classList.remove('active'));
            this.classList.add('active');
            
            const groupId = this.getAttribute('data-group-id');
            const groupName = this.getAttribute('data-group-name');
            const memberCount = this.getAttribute('data-group-member-count');
            const groupImage = this.getAttribute('data-group-image');
            const paymentsData = this.getAttribute('data-group-payments');
            const currentUserId = this.getAttribute('data-current-user-id');
            const membersData = this.getAttribute('data-group-members');
            
            const contentSection = document.getElementById('groups-content');
            contentSection.innerHTML = '<div class="loading-spinner active-spinner"></div>';
            
            setTimeout(() => {
                contentSection.innerHTML = `
                    <div class="group-container">
                        <div class="group-header">
                            <div class="group-info">
                                <div class="group-image-container">
                                    ${groupImage ? 
                                        `<img src="${groupImage}" alt="${groupName}" class="group-image">` : 
                                        `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="#999"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm0 3c1.66 0 3 1.34 3 3s-1.34 3-3 3-3-1.34-3-3 1.34-3 3-3zm0 14.2c-2.5 0-4.71-1.28-6-3.22.03-1.99 4-3.08 6-3.08 1.99 0 5.97 1.09 6 3.08-1.29 1.94-3.5 3.22-6 3.22z"/></svg>`
                                    }
                                </div>
                                <div class="group-text">
                                    <h2 class="group-name">${groupName}</h2>
                                    <span class="group-members">${memberCount} people</span>
                                </div>
                            </div>
                            <div class="group-actions">
                                <button class="action-btn add-expense">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="white"><path d="M19 13h-6v6h-2v-6H5v-2h6V5h2v6h6v2z"/></svg>
                                    Add an expense
                                </button>
                                <button class="action-btn settle-up">
                                    <svg width="18" height="18" viewBox="0 0 24 24" fill="white"><path d="M12 2C6.48 2 2 6.48 2 12s4.48 10 10 10 10-4.48 10-10S17.52 2 12 2zm-2 15l-5-5 1.41-1.41L10 14.17l7.59-7.59L19 8l-9 9z"/></svg>
                                    Settle up
                                </button>
                            </div>
                        </div>
                        <div class="group-body">
                            <div class="payment-list"></div>
                        </div>
                    </div>
                `;
                
                parseAndDisplayPayments(paymentsData, membersData, currentUserId);
                setupGroupActionButtons(contentSection, groupId);
            }, 300);
        });
    });
    
    const firstGroupButton = document.querySelector('.sidebar-tab[data-group-id]');
    if (firstGroupButton) {
        firstGroupButton.click();
    }
    
    showEmptyStateIfNoGroups();

    function parseAndDisplayPayments(paymentsData, membersData, currentUserId) {
        const members = {};
        membersData.split(',').forEach(memberStr => {
            if (memberStr) {
                const [id, name] = memberStr.split(':');
                members[id] = name;
            }
        });
        
        const payments = [];
        paymentsData.split(',').forEach(paymentStr => {
            if (paymentStr.trim()) {
                const parts = paymentStr.split(':');
                if (parts.length >= 5) {
                    const payment = {
                        id: parts[0],
                        amount: parseFloat(parts[1]),
                        description: parts[2],
                        image: parts[3],
                        settlements: parts[4] ? parts[4].split('|').filter(s => s).map(s => {
                            const settlementParts = s.split(':');
                            return {
                                id: settlementParts[0],
                                amount: parseFloat(settlementParts[1]),
                                paidById: settlementParts[2],
                                receivedById: settlementParts[3]
                            };
                        }) : []
                    };
                    payments.push(payment);
                }
            }
        });
        
        displayPayments(payments, members, currentUserId);
    }

    function displayPayments(payments, members, currentUserId) {
        const paymentListContainer = document.querySelector('.payment-list');
        
        if (!paymentListContainer) {
            console.error('Payment list container not found');
            return;
        }
        
        paymentListContainer.innerHTML = '';
        
        if (payments.length === 0) {
            paymentListContainer.innerHTML = `
                <div class="empty-payment-state">
                    <div class="illustration-container">
                        <div class="illustration"></div>
                    </div>
                    <div class="empty-state">
                        <h3 class="empty-title">You have not added any expenses yet</h3>
                        <p class="empty-subtext">To add a new expense, click the orange 'Add an expense' button above.</p>
                    </div>
                </div>
            `;
            return;
        }
        
        payments.forEach(payment => {
            const paymentDetails = calculatePaymentDetails(payment, currentUserId);
            paymentListContainer.appendChild(createPaymentItem(payment, paymentDetails));
        });
    }

    function calculatePaymentDetails(payment, currentUserId) {
        let paidByUser = false;
        let userPaidAmount = 0;
        let userLentAmount = 0;
        
        payment.settlements.forEach(settlement => {
            if (settlement.paidById === currentUserId) {
                paidByUser = true;
                userPaidAmount += settlement.amount;
            }
            if (settlement.receivedById === currentUserId) {
                userLentAmount += settlement.amount;
            }
        });
        
        return {
            paidByUser,
            userPaidAmount,
            userLentAmount
        };
    }

    function createPaymentItem(payment, paymentDetails) {
        const paymentItem = document.createElement('div');
        paymentItem.className = 'payment-item';
        
        const currentDate = new Date();
        const month = currentDate.toLocaleString('default', { month: 'short' }).toUpperCase();
        const day = currentDate.getDate();
        
        paymentItem.innerHTML = `
            <div class="payment-header">
                <div>
                    <span class="payment-date">${month} ${day}</span>
                    <span class="payment-category">${payment.description || 'expense'}</span>
                </div>
            </div>
            <div class="payment-amount">$${payment.amount.toFixed(2)}</div>
            <div class="payment-details">
                <div class="payment-detail-line payment-you-paid">
                    <span>you paid</span>
                    <span>$${paymentDetails.userPaidAmount.toFixed(2)}</span>
                </div>
                <div class="payment-detail-line payment-you-lent">
                    <span>you lent</span>
                    <span>$${paymentDetails.userLentAmount.toFixed(2)}</span>
                </div>
            </div>
        `;
        
        return paymentItem;
    }

    function setupGroupActionButtons(contentSection, groupId) {
        contentSection.querySelector('.add-expense').addEventListener('click', function() {
            handleAddExpenseClick(contentSection);
        });
        
        contentSection.querySelector('.settle-up').addEventListener('click', function() {
            console.log('Settle up for group:', groupId);
        });
    }

    function handleAddExpenseClick(contentSection) {
        const activeTab = document.querySelector('.sidebar-tab.active');
        if (!activeTab) return;
        
        const groupId = activeTab.dataset.groupId;
        const groupName = activeTab.dataset.groupName;
        const currentUserId = activeTab.dataset.currentUserId;
        const membersData = activeTab.dataset.groupMembers;
        
        const members = parseMembersData(membersData);
        const expenseContainer = createExpenseContainer(groupId, groupName, currentUserId, members);
        
        const groupBody = contentSection.querySelector('.group-body');
        groupBody.innerHTML = '';
        groupBody.appendChild(expenseContainer);
        
        initializeExpenseForm(expenseContainer);
    }

    function parseMembersData(membersData) {
        const members = [];
        const membersArray = membersData.split(',');
        membersArray.forEach(memberStr => {
            if (memberStr.trim()) {
                const [id, name] = memberStr.split(':');
                members.push({ id, name });
            }
        });
        return members;
    }

    function createExpenseContainer(groupId, groupName, currentUserId, members) {
        const expenseContainer = document.createElement('div');
        expenseContainer.className = 'expenseContainer';
        expenseContainer.innerHTML = `
            <div class="expenseContainer-header">
                <h1>Expense Splitter</h1>
                <p>Split bills easily with ${groupName}</p>
            </div>
            <div class="expenseContainer-content">
                <form id="expenseForm" action="/payments/add" method="POST" enctype="multipart/form-data">
                    <input type="hidden" name="groupId" value="${groupId}">
                    <input type="hidden" name="paidBy" value="${currentUserId}">
                    <input type="hidden" name="splitCount" value="${members.length}">
                    
                    <div class="expenseContainer-input-group">
                        <label class="expenseContainer-label" for="description">What was the expense?</label>
                        <input type="text" id="description" class="expenseContainer-input" name="description" placeholder="Dinner, Movie tickets, etc." required>
                    </div>
                    
                    <div class="expenseContainer-input-group">
                        <label class="expenseContainer-label" for="amount">Total amount</label>
                        <input type="number" id="amount" class="expenseContainer-input" name="amount" placeholder="0.00" step="0.01" min="0.01" required
                               oninput="updateSplitAmounts(this.value, ${members.length})">
                    </div>
                    
                    <button type="button" class="expenseContainer-btn expenseContainer-member-btn" id="selectPayerBtn"
                            onclick="toggleElement('payerOptions')">Select who paid</button>
                    
                    <div class="expenseContainer-member-options" id="payerOptions" style="display:none;">
                        ${members.map(member => `
                            <button type="button" class="expenseContainer-member-option ${member.id === currentUserId ? 'selected' : ''}" 
                                data-name="${member.name}" data-id="${member.id}"
                                onclick="selectPayer(this)">
                                ${member.id === currentUserId ? 'You' : member.name}
                            </button>
                        `).join('')}
                    </div>
                    
                    <div class="expenseContainer-split-info">
                        <div class="expenseContainer-split-row">
                            <span>Total amount:</span>
                            <span id="totalAmount">$0.00</span>
                        </div>
                        <div class="expenseContainer-split-row">
                            <span>Each pays (${members.length} people):</span>
                            <span id="perPerson">$0.00</span>
                        </div>
                    </div>
                    
                    <button type="button" class="expenseContainer-btn expenseContainer-btn-notes" id="toggleNotesBtn"
                            onclick="toggleElement('notesContainer')">Bill/Note</button>
                    
                    <div class="expenseContainer-notes-container" id="notesContainer" style="display:none;">
                        <div class="expenseContainer-input-group">
                            <label class="expenseContainer-label" for="notes">Notes</label>
                            <textarea id="notes" class="expenseContainer-textarea" name="notes" rows="3" placeholder="Any additional notes"></textarea>
                        </div>
                        <div class="expenseContainer-image-upload">
                            <label for="billImage" class="expenseContainer-image-label">
                                <span>Click to upload bill image</span>
                                <input type="file" id="billImage" name="bill" accept="image/*">
                            </label>
                        </div>
                    </div>
                    
                    <div class="expenseContainer-buttons">
                        <button type="reset" class="expenseContainer-btn expenseContainer-btn-cancel">Reset</button>
                        <button type="submit" class="expenseContainer-btn expenseContainer-btn-save">Save Expense</button>
                    </div>
                </form>
            </div>
        `;
        
        return expenseContainer;
    }

    function initializeExpenseForm(container) {
        const form = container.querySelector('#expenseForm');
        if (form) {
            form.addEventListener('submit', function(e) {
                // Add any pre-submission validation here if needed
                console.log('Form submitted with file:', form.querySelector('#billImage').files[0]);
            });
        }
    }

    function showEmptyStateIfNoGroups() {
        if (document.getElementById('groups-tab')?.checked && 
            !document.querySelector('.sidebar-tab[data-group-id]')) {
            const groupsContent = document.getElementById('groups-content');
            if (groupsContent) {
                groupsContent.innerHTML = `
                    <div class="group-container">
                        <div class="group-b ody" style="justify-content: center; text-align: center;">
                            <div class="empty-state">
                                <h3 class="empty-title">You don't have any groups yet</h3>
                                <p class="empty-subtext">Create your first group by clicking the + button in the sidebar</p>
                            </div>
                        </div>
                    </div>
                `;
            }
        }
    }
});

// Global functions for inline event handlers
function toggleElement(id) {
    const el = document.getElementById(id);
    if (el) {
        el.style.display = el.style.display === 'none' ? 'block' : 'none';
    }
}

function selectPayer(button) {
    const payerBtn = document.getElementById('selectPayerBtn');
    const paidByInput = document.querySelector('input[name="paidBy"]');
    
    if (payerBtn) payerBtn.textContent = button.getAttribute('data-name');
    if (paidByInput) paidByInput.value = button.getAttribute('data-id');
    toggleElement('payerOptions');
}

function updateSplitAmounts(amount, memberCount) {
    const parsedAmount = parseFloat(amount) || 0;
    const totalAmountEl = document.getElementById('totalAmount');
    const perPersonEl = document.getElementById('perPerson');
    
    if (totalAmountEl) totalAmountEl.textContent = '$' + parsedAmount.toFixed(2);
    if (perPersonEl) perPersonEl.textContent = '$' + (parsedAmount / memberCount).toFixed(2);
}