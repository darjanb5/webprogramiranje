// ---------- NAVIGATION ----------
function navigate(page) {
    document.querySelectorAll('.page').forEach(p => p.classList.remove('visible'));
    document.getElementById(page).classList.add('visible');

    if (page === 'players') loadPlayers();
    if (page === 'admin') loadAdminPlayers();
}

// ---------- API ----------
async function api(action, data = {}) {
    const res = await fetch(`api.php?action=${action}`, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(data)
    });
    return res.json();
}

// ---------- LOAD PLAYERS ----------
async function loadPlayers() {
    const data = await fetch('api.php?action=getPlayers');
    const players = await data.json();

    const container = document.getElementById('playersContainer');
    container.innerHTML = '';

    // Grupiraj igrače po timu
    const teams = {};
    players.forEach(p => {
        if (!teams[p.team]) teams[p.team] = [];
        teams[p.team].push(p);
    });

    // Sortiraj timove abecedno
    const sortedTeamNames = Object.keys(teams).sort();

    // Generiraj HTML po abecednom redu timova
    sortedTeamNames.forEach(team => {
        container.innerHTML += `
            <div class="team-container">
                <h3>${team}</h3>
                <div class="team-grid"></div>
            </div>
        `;
        const teamDiv = container.querySelector('.team-container:last-child .team-grid');

        teams[team].forEach(p => {
            teamDiv.innerHTML += `
                <div class="card">
                    <h4>${p.name}</h4>
                    <p><strong>Pozicija:</strong> ${p.position}</p>
                    <p><strong>Visina:</strong> ${p.height_cm} cm</p>
                    <p><strong>Težina:</strong> ${p.weight_kg} kg</p>
                    <p>${p.description}</p>
                </div>
            `;
        });
    });
}




// ---------- LOGIN ----------
async function submitLogin(e) {
    e.preventDefault();

    const user = document.getElementById('loginUser').value;
    const pass = document.getElementById('loginPass').value;

    const res = await api('login', { username: user, password: pass });

    if (res.success) {
        alert('Uspješna prijava!');
        sessionUpdate(res.user);
        navigate('home');
    } else alert(res.message);
}

// ---------- REGISTER ----------
async function submitRegister(e) {
    e.preventDefault();

    const u = document.getElementById('regUser').value;
    const e1 = document.getElementById('regEmail').value;
    const p = document.getElementById('regPass').value;

    const res = await api('register', { username: u, email: e1, password: p });
    alert(res.message);
}

// ---------- SESSION ----------
async function checkSession() {
    const res = await fetch("api.php?action=checkSession");
    const data = await res.json();

    if (data.success) sessionUpdate(data.user);
    else sessionUpdate(null);
}

function sessionUpdate(user) {
    const loginNav = document.getElementById("loginNav");
    const adminNav = document.getElementById("adminNav");
    const logoutNav = document.getElementById("logoutNav");
    const currentUser = document.getElementById("currentUser");
    const userNav = document.getElementById("userNav");

    if (user) {

        loginNav.style.display = "none";
        logoutNav.style.display = "block";

        currentUser.textContent = "Ulogiran: " + user.username;
        userNav.style.display = "inline-block";

        if (user.role === "admin") adminNav.style.display = "inline-block";
        else adminNav.style.display = "none";

    } else {
        loginNav.style.display = "inline-block";
        logoutNav.style.display = "none";
        adminNav.style.display = "none";
        userNav.style.display = "none";
        currentUser.textContent = "";
    }
}

// ---------- LOGOUT ----------
async function logout() {
    await api('logout');
    sessionUpdate(null);
    navigate("home");
}

// ---------- ADMIN CRUD ----------
async function loadAdminPlayers() {
    const data = await fetch('api.php?action=getPlayers');
    const players = await data.json();
    const container = document.getElementById('adminPlayers');
    container.innerHTML = '';

    players.forEach(p => {
        container.innerHTML += `
        <div class="card">
            <h3>${p.name}</h3>
            <button onclick="editPlayer(${p.id})">Uredi</button>
            <button onclick="deletePlayer(${p.id})">Obriši</button>
        </div>`;
    });
}

async function adminSavePlayer(e) {
    e.preventDefault();

    const id = document.getElementById('playerId').value;
    const name = document.getElementById('playerName').value;
    const team = document.getElementById('playerTeam').value;
    const position = document.getElementById('playerPos').value;
    const height = document.getElementById('playerHeight').value;
    const weight = document.getElementById('playerWeight').value;
    const description = document.getElementById('playerDesc').value;

    const data = { id, name, team, position, height, weight, description };

    const res = await api('savePlayer', data);

    if (res.success) {
        alert('Igrač spremljen!');
        loadAdminPlayers();
        document.getElementById('playerForm').reset();
        document.getElementById('playerId').value = '';
    } else alert(res.message);
}

async function deletePlayer(id) {
    if (!confirm('Jeste li sigurni?')) return;

    const res = await api('deletePlayer', { id });
    if (res.success) loadAdminPlayers();
}

function editPlayer(id) {
    fetch('api.php?action=getPlayers')
        .then(res => res.json())
        .then(players => {
            const p = players.find(pl => pl.id == id);
            if (!p) return;

            document.getElementById('playerId').value = p.id;
            document.getElementById('playerName').value = p.name;
            document.getElementById('playerTeam').value = p.team;
            document.getElementById('playerPos').value = p.position;
            document.getElementById('playerHeight').value = p.height_cm;
            document.getElementById('playerWeight').value = p.weight_kg;
            document.getElementById('playerDesc').value = p.description;

            navigate('admin');
        });
}

// ---------- EVENTS ----------
document.getElementById("loginForm").addEventListener("submit", submitLogin);
document.getElementById("registerForm").addEventListener("submit", submitRegister);
document.getElementById("playerForm").addEventListener("submit", adminSavePlayer);

// ---------- INITIALIZE ----------
checkSession();

// Export for inline HTML calls
window.navigate = navigate;
window.editPlayer = editPlayer;
window.deletePlayer = deletePlayer;
window.logout = logout;
