/* =========================================
   ECI Candidate Portal JS
========================================= */

let votesReady = false;

/* =========================================
   PAGE LOAD
========================================= */

document.addEventListener("DOMContentLoaded", function ()
{
    loadCandidateImages();

    loadCandidateDetails();

    setupTabs();
});

/* =========================================
   LOAD IMAGES
========================================= */


function loadCandidateImages()
{
    const photoDiv =
        document.getElementById("cc-photo");

    const symbolDiv =
        document.getElementById("cc-sym");

    const electionPhoto =
        document.getElementById("el-photo");

    const electionSymbol =
        document.getElementById("el-sym");

    console.log("DP =", candidate.dp);
    console.log("SYMBOL =", candidate.partySymbol);

    /* ===== Candidate DP ===== */

    if(candidate.dp &&
       candidate.dp !== "null" &&
       candidate.dp.trim() !== "")
    {
        const photoHTML =
            `<img src="${window.contextPath}/dp/${candidate.dp}"
                  alt="Candidate Photo"
                  class="profile-img">`;

        if(photoDiv)
        {
            photoDiv.innerHTML = photoHTML;
        }

        if(electionPhoto)
        {
            electionPhoto.innerHTML = photoHTML;
        }
    }
    else
    {
        const firstLetter =
            candidate.username
                     .charAt(0)
                     .toUpperCase();

        const fallback =
            `<div class="fallback-avatar">
                ${firstLetter}
             </div>`;

        if(photoDiv)
        {
            photoDiv.innerHTML = fallback;
        }

        if(electionPhoto)
        {
            electionPhoto.innerHTML = fallback;
        }
    }

    /* ===== Party Symbol ===== */

    if(candidate.partySymbol &&
       candidate.partySymbol !== "null" &&
       candidate.partySymbol.trim() !== "")
    {
        const symbolHTML =
            `<img src="${window.contextPath}/dp/${candidate.partySymbol}"
                  alt="Party Symbol"
                  class="symbol-img">`;

        if(symbolDiv)
        {
            symbolDiv.innerHTML = symbolHTML;
        }

        if(electionSymbol)
        {
            electionSymbol.innerHTML = symbolHTML;
        }
    }
    else
    {
        const fallbackSymbol =
            `<div class="fallback-symbol">
                🏛️
             </div>`;

        if(symbolDiv)
        {
            symbolDiv.innerHTML = fallbackSymbol;
        }

        if(electionSymbol)
        {
            electionSymbol.innerHTML = fallbackSymbol;
        }
    }
}


/* =========================================
   LOAD DETAILS
========================================= */

function loadCandidateDetails()
{
    setText("cc-state", candidate.state);

    setText("cc-voted",
        candidate.hasVoted ? "Yes" : "No");

    setText("cc-status",
        candidate.isApproved);

    setText("el-state",
        candidate.state);

    setText("el-const",
        candidate.constituency);

    setText("el-party",
        candidate.partyName);

    setText("el-role",
        candidate.role);

    setText("el-voted",
        candidate.hasVoted ? "Yes" : "No");

    setText("el-approval",
        candidate.isApproved);
}

/* =========================================
   TAB SETUP
========================================= */

function setupTabs()
{
    document.querySelectorAll(".nav-item")
        .forEach(function(btn)
    {
        btn.addEventListener("click", function ()
        {
            const tab =
                btn.getAttribute("data-tab");

            switchTab(tab, btn);
        });
    });
}

/* =========================================
   TAB SWITCHING
========================================= */

function switchTab(tab, btn)
{
    document.querySelectorAll(".nav-item")
        .forEach(function(b)
    {
        b.classList.remove("active");
    });

    btn.classList.add("active");

    document.querySelectorAll(".panel")
        .forEach(function(panel)
    {
        panel.classList.remove("active");
    });

    const selectedPanel =
        document.getElementById(
            "panel-" + tab
        );

    if(selectedPanel)
    {
        selectedPanel.classList.add("active");
    }

    if(tab === "votes")
    {
        initVotes();
    }
}

/* =========================================
   VOTE TALLY
========================================= */

function initVotes()
{
    if(votesReady)
    {
        return;
    }

    votesReady = true;

    const yourVotes =
        Number(candidate.totalVotes || 0);

    const totalVotes =
        Number(
            candidate.totalConstituencyVotes || 0
        );

    const otherVotes =
        totalVotes - yourVotes;

    let percent = 0;

    if(totalVotes > 0)
    {
        percent =
            Math.round(
                (yourVotes / totalVotes) * 100
            );
    }

    setText(
        "vt-const",
        candidate.constituency
    );

    setText(
        "vbs-name",
        candidate.username
    );

    setText(
        "vbs-pct-label",
        percent + "%"
    );

    setText(
        "tt-your-name",
        "Votes for " + candidate.username
    );

    setText(
        "tt-your-votes",
        formatNumber(yourVotes)
    );

    setText(
        "tt-others",
        formatNumber(otherVotes)
    );

    setText(
        "tt-total",
        formatNumber(totalVotes)
    );

    const currentTime =
        new Date().toLocaleString();

    setText(
        "tally-time",
        currentTime
    );

    animateCount(
        "tally-num",
        yourVotes,
        1200
    );

    animateCount(
        "tally-total",
        totalVotes,
        1200
    );

    animatePercent(
        "tally-pct",
        percent,
        1200
    );

    setTimeout(function ()
    {
        const bar =
            document.getElementById("vote-bar");

        if(bar)
        {
            bar.style.width =
                percent + "%";
        }

    }, 200);
}

/* =========================================
   LOGOUT
========================================= */

function handleLogout()
{
    window.location.href = "logout";
}

/* =========================================
   HELPERS
========================================= */

function setText(id, value)
{
    const el =
        document.getElementById(id);

    if(el)
    {
        el.textContent = value;
    }
}

function formatNumber(num)
{
    return Number(num)
        .toLocaleString("en-IN");
}

/* =========================================
   ANIMATION
========================================= */

function animateCount(id, target, duration)
{
    const el =
        document.getElementById(id);

    if(!el)
    {
        return;
    }

    let start = 0;

    const increment =
        target / (duration / 20);

    const timer =
        setInterval(function ()
    {
        start += increment;

        if(start >= target)
        {
            start = target;

            clearInterval(timer);
        }

        el.textContent =
            formatNumber(
                Math.floor(start)
            );

    }, 20);
}

function animatePercent(id, target, duration)
{
    const el =
        document.getElementById(id);

    if(!el)
    {
        return;
    }

    let start = 0;

    const increment =
        target / (duration / 20);

    const timer =
        setInterval(function ()
    {
        start += increment;

        if(start >= target)
        {
            start = target;

            clearInterval(timer);
        }

        el.textContent =
            Math.floor(start) + "%";

    }, 20);
}