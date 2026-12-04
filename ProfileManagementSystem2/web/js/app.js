/* Toast notification */
function showToast(message, type) {
    var toast = document.getElementById('toast');
    if (!toast) return;
    toast.className = 'toast ' + (type || 'success');
    toast.querySelector('.toast-text').textContent = message;
    toast.querySelector('i').className = type === 'danger'
        ? 'bi bi-x-circle-fill' : 'bi bi-check-circle-fill';
    setTimeout(function () { toast.classList.add('show'); }, 150);
    setTimeout(function () { toast.classList.remove('show'); }, 3800);
}

/* Delete confirmation modal */
function openDeleteModal(studentID, name) {
    document.getElementById('deleteId').value = studentID;
    document.getElementById('deleteName').textContent = name + ' (' + studentID + ')';
    document.getElementById('deleteModal').classList.add('open');
}
function closeDeleteModal() {
    document.getElementById('deleteModal').classList.remove('open');
}
document.addEventListener('keydown', function (e) {
    if (e.key === 'Escape' && document.getElementById('deleteModal')) closeDeleteModal();
});

/* Character counter */
function initCounters() {
    document.querySelectorAll('[data-counter]').forEach(function (field) {
        var counter = document.getElementById(field.getAttribute('data-counter'));
        var max = field.getAttribute('maxlength');
        var update = function () {
            counter.textContent = field.value.length + ' / ' + max;
            counter.classList.toggle('limit', field.value.length >= max * 0.9);
        };
        field.addEventListener('input', update);
        update();
    });
}

/* Live hobby chip preview */
function initHobbyPreview() {
    var input = document.getElementById('hobbies');
    var preview = document.getElementById('hobbyPreview');
    if (!input || !preview) return;
    var render = function () {
        preview.innerHTML = '';
        input.value.split(',').forEach(function (h) {
            h = h.trim();
            if (h) {
                var chip = document.createElement('span');
                chip.className = 'chip';
                chip.textContent = h;
                preview.appendChild(chip);
            }
        });
    };
    input.addEventListener('input', render);
    render();
}

/* Client-side validation */
function initValidation(formId) {
    var form = document.getElementById(formId);
    if (!form) return;
    form.addEventListener('submit', function (e) {
        var ok = true;
        form.querySelectorAll('[required]').forEach(function (f) {
            var bad = !f.value.trim() || (f.type === 'email' && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(f.value));
            f.classList.toggle('invalid', bad);
            if (bad) ok = false;
        });
        if (!ok) {
            e.preventDefault();
            showToast('Please complete all required fields correctly.', 'danger');
            return;
        }
        try {
            var data = {};
            new FormData(form).forEach(function (v, k) { data[k] = v; });
            sessionStorage.setItem('profileDraft', JSON.stringify(data));
        } catch (err) { }
    });
    form.querySelectorAll('[required]').forEach(function (f) {
        f.addEventListener('input', function () { f.classList.remove('invalid'); });
    });
}

/* Card / table view toggle */
function setView(view) {
    var cards = document.getElementById('cardView');
    var table = document.getElementById('tableView');
    if (!cards || !table) return;
    cards.classList.toggle('hidden', view !== 'cards');
    table.classList.toggle('hidden', view !== 'table');
    document.querySelectorAll('.view-toggle button').forEach(function (b) {
        b.classList.toggle('active', b.getAttribute('data-view') === view);
    });
    try { localStorage.setItem('profileView', view); } catch (err) { }
}
function initViewToggle() {
    var saved = 'cards';
    try { saved = localStorage.getItem('profileView') || 'cards'; } catch (err) { }
    setView(saved);
}

/* Stagger card animation */
function staggerCards() {
    document.querySelectorAll('.profile-card').forEach(function (c, i) {
        c.style.animationDelay = (i * 0.06) + 's';
    });
}
