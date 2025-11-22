var jsLang = [];
var currentSelectEmployee = [];
var allGrades = [];

function formatBalance(balance) {
    return balance.toString().replace(/\B(?=(\d{3})+(?!\d))/g, ".");
}

$(document).ready(function () {
    function bossMenuFullHtml() {
        $('.bossmenu-container').html(`
            <div class="bossmenu-tablet"></div>
            <div class="bossmenu-shadow"></div>
            <div class="bossmenu-shadowhold"></div>
            <div class="bossmenu-closebutton"></div>
            <div class="bossmenu-main">
                <div class="b-r-m-bosstitle">
                    <img class="b-r-m-p-image" src="img/pearls_logo.webp" alt="">
                    <div>
                        <div class="b-r-m-p-title">${jsLang.nui2_pearls}</div>
                        <div class="b-r-m-p-description">${jsLang.nui2_boss_menu}</div>
                    </div>
                </div>
                <div class="b-r-m-profile">
                    <img class="b-r-m-p-image2" src="img/store_logo.webp" alt="">
                    <div>
                        <div id="bossmenu-username" class="b-r-m-p-title2">Soufiane Dev</div>
                        <div id="bossmenu-gradename" class="b-r-m-p-description2">Manager</div>
                    </div>
                </div>
            </div>
            <div class="bossmenu-actionblock">
                <div class="bossmenu-actionblock-finance">
                    <div class="bossmenu-actionblock-finance-title">
                        <i class="fa-solid fa-landmark bossmenu-actionblock-finance-title-icon"></i>
                        <div class="bossmenu-actionblock-finance-title-text">${jsLang.nui2_finance}</div>
                    </div>
    
                    <div class="bossmenu-actionblock-finance-balance">
                        <div class="bossmenu-actionblock-finance-balance-title">${jsLang.nui2_balance}</div>
                        <div id="society-balance" class="bossmenu-actionblock-finance-balance-amount">3.500$</div>
                    </div>
    
                    <div class="bossmenu-actionblock-finance-buttons">
                        <div id="society-withdraw" class="bossmenu-actionblock-finance-buttons-withdraw">${jsLang.nui2_withdraw}</div>
                        <div id="society-deposit" class="bossmenu-actionblock-finance-buttons-deposit">${jsLang.nui2_deposit}</div>
                    </div>
                </div>
    
                <div class="bossmenu-actionblock-employees">
                    <div class="bossmenu-actionblock-finance-title">
                        <i class="fa-solid fa-user bossmenu-actionblock-finance-title-icon"></i>
                        <div class="bossmenu-actionblock-finance-title-text">${jsLang.nui2_employees}</div>
                    </div>
    
                    <div style="display: flex; gap: 1vw; margin-top: 1vw;">
                        <div id="total-members" class="bossmenu-actionblock-miniblocks">
                            <div class="bossmenu-actionblock-miniblocks-title">
                                <i class="fa-solid fa-user-group bossmenu-actionblock-miniblocks-title-icon"></i>
                                <div class="bossmenu-actionblock-miniblocks-title-text">${jsLang.nui2_total_members}</div>
                            </div>
                            <div style="display: flex;">
                                <div id="total-employees" class="result-number">22</div>
                                <i class="fa-solid fa-chevron-right right-arrow"></i>
                            </div>               
                        </div>
    
                        <div id="open-leaderborad" class="bossmenu-actionblock-miniblocks">
                            <div class="bossmenu-actionblock-miniblocks-title">
                                <i class="fa-solid fa-ranking-star bossmenu-actionblock-miniblocks-title-icon"></i>
                                <div class="bossmenu-actionblock-miniblocks-title-text">${jsLang.nui2_leaderboard}</div>
                            </div>
                            <div style="display: flex;">
                                <!-- <div class="result-number">5</div> -->
                                <i class="fa-solid fa-ranking-star square-icon"></i>
                                <i class="fa-solid fa-chevron-right right-arrow"></i>
                            </div>               
                        </div>
                    </div>
                </div>
    
                <div class="bossmenu-actionblock-bottons">
                    <div id="open-outfits" class="bossmenu-actionblock-miniblocks">
                        <div class="bossmenu-actionblock-miniblocks-title">
                            <i class="fa-solid fa-shirt bossmenu-actionblock-miniblocks-title-icon"></i>
                            <div class="bossmenu-actionblock-miniblocks-title-text">${jsLang.nui2_outfit}</div>
                        </div>
                        <div style="display: flex;">
                            <i class="fa-solid fa-shirt square-icon"></i>
                            <i class="fa-solid fa-chevron-right right-arrow"></i>
                        </div>               
                    </div>
                    <div id="open-storage" class="bossmenu-actionblock-miniblocks">
                        <div class="bossmenu-actionblock-miniblocks-title">
                            <i class="fa-solid fa-box-archive bossmenu-actionblock-miniblocks-title-icon"></i>
                            <div class="bossmenu-actionblock-miniblocks-title-text">${jsLang.nui2_storage}</div>
                        </div>
                        <div style="display: flex;">
                            <i class="fa-solid fa-box-archive square-icon"></i>
                            <i class="fa-solid fa-chevron-right right-arrow"></i>
                        </div>               
                    </div>
                </div>
    
                <div class="bossmenu-actionblock-invite">
                    <div class="b-r-a-i-left">
                        <div class="bossmenu-actionblock-miniblocks-title">
                            <i class="fa-solid fa-circle-plus bossmenu-actionblock-miniblocks-title-icon"></i>
                            <div class="bossmenu-actionblock-miniblocks-title-text">${jsLang.nui2_invite_employees}</div>
                        </div>
                        <div class="b-r-a-i-description">
                            ${jsLang.nui2_invite_description}
                        </div>
                    </div>   
                    
                    <div id="invite-player-by-id" class="b-r-a-i-right">
                        <input class="b-r-a-i-r-idinput" type="number" min="0" max="10000" placeholder="${jsLang.nui2_player_id}">
                        <div class="b-r-a-i-r-invitebutton">${jsLang.nui2_invite}</div>
                    </div>
                </div>
            </div>
    
            <div class="bossmenu-withdraw">
                <i id="close-withdraw" class="fa-solid fa-xmark money-close-icon"></i>
                <div class="b-w-title">
                    <i class="fa-solid fa-money-bills money-action-icon"></i>
                    <div class="b-w-t-hold-title">
                        <div class="b-w-t-title">${jsLang.nui2_withdraw2}</div>
                        <div class="b-w-t-description">${jsLang.nui2_withdraw_your_money}</div>
                    </div>          
                </div>
                <input id="withdraw-value" class="b-w-input" type="number">
                <div id="withdraw-action" class="b-w-confirm">${jsLang.nui2_withdraw}</div>
            </div>
    
            <div class="bossmenu-deposit">
                <i id="close-deposit" class="fa-solid fa-xmark money-close-icon2"></i>
                <div class="b-d-title">
                    <i class="fa-solid fa-money-bills money-action-icon2"></i>
                    <div class="b-d-t-hold-title">
                        <div class="b-d-t-title">${jsLang.nui2_deposit2}</div>
                        <div class="b-d-t-description">${jsLang.nui2_deposit_your_money}</div>
                    </div>          
                </div>
                <input id="deposit-value" class="b-d-input" type="number">
                <div id="deposit-action" class="b-d-confirm">${jsLang.nui2_deposit}</div>
            </div>
    
            <div class="bossmenu-memberslist">
                <div class="bossmenu-memberslist-shadowhold"></div>
                <div class="bossmenu-memberslist-title">
                    <i class="fa-solid fa-user-group"></i>
                    ${jsLang.nui2_employees_list}
                </div>
                <div class="bossmenu-memberslist-topblock">
                    <i id="close-employees-list" class="fa-solid fa-xmark b-m-t-close-icon"></i>
                    <!-- <i class="fa-solid fa-xmark bossmenu-memberslist-top-close"></i> -->
                    <i class="fa-solid fa-magnifying-glass bossmenu-memberslist-top-icon"></i>
                    <input class="bossmenu-memberslist-top-input" type="text" placeholder="${jsLang.nui2_search}">
                </div>
                <div id="cancel-search-employees" class="cancel-search-employees">${jsLang.nui2_no_Employees_with_this_name}</div>
                <div class="bossmenu-memberslist-bottomblock">
                    
                </div>             
            </div>
    
            <div class="bossmenu-rank-modify">
                <div style="right: 0.7vw; top: -1.5vw;" class="bossmenu-member-off">.</div>
                <div class="bossmenu-rank-modify-memberinfo">
                    <img class="bossmenu-rank-modify-logo" src="img/store_logo.webp" alt="">
                    <div class="bossmenu-rank-modify-namerank">
                        <div class="bossmenu-rank-modify-nm-name">Soufiane GN</div>
                        <div class="bossmenu-rank-modify-nm-rank">Boss</div>
                    </div>
                </div>
                <div class="bossmenu-r-m-minititle">${jsLang.nui2_ranks_edit}</div>
                <div class="dropdown-container">
                    <button class="dropdown-button">
                        <div class="dropdown-select-text">Select</div>      
                        <i class="fa-solid fa-caret-up dropdown-arrow"></i>                        
                    </button>
                    <div id="dropdown-rank-list" class="dropdown-list">
                        
                    </div>
                </div>
                <div class="bossmenu-r-m-buttons">
                    <div class="bossmenu-r-m-save">
                        <i class="fa-solid fa-floppy-disk"></i>
                        ${jsLang.nui2_save}
                    </div>
                    <div class="bossmenu-r-m-close">
                        ${jsLang.nui2_cancel}
                    </div>
                </div>             
            </div>
    
            <div class="bossmenu-fire">
                <div class="bossmenu-fire-title">${jsLang.nui2_fire_employee}</div>
                <div class="bossmenu-fire-description">${jsLang.nui2_are_you_sure_you_want_fire} <br><span id="username-fire-employe" style="color: rgb(33, 87, 206);">(Soufiane Gnioui)</span></div>
                <div class="bossmenu-fire-buttons">
                    <div class="bossmenu-fire-buttons-cancel">${jsLang.nui2_cancel}</div>
                    <div class="bossmenu-fire-buttons-fire">${jsLang.nui2_fire}</div>              
                </div>
            </div>
    
            <div class="bossmenu-leaderboard">
                <i id="close-leaderboard" class="fa-solid fa-xmark bossmenu-leaderboard-leave"></i>
                <div class="bossmenu-leaderboard-title">${jsLang.nui2_employees_leaderboard}</div>
                <div id="cancel-search-leaderboard" class="cancel-search-employees">${jsLang.nui2_no_one_has_experience}</div>
                <div class="bossmenu-leaderboard-holding">
                    <table class="bossmenu-leaderboard-table">
                        <thead>
                            <tr>
                                <th class="bossmenu-l-t-minititles">${jsLang.nui2_rank2}</th>
                                <th class="bossmenu-l-t-minititles">${jsLang.nui2_member}</th>
                                <th class="bossmenu-l-t-minititles">${jsLang.nui2_experience2}</th>
                            </tr>
                        </thead>
                        <tbody>
                            
                        </tbody>
                    </table>
                </div>   
            </div>
        `)

        function forceCloseShildren() {
            $('.bossmenu-deposit').hide();
            $('.bossmenu-withdraw').hide();
            $('.bossmenu-leaderboard').hide();
            $('.bossmenu-rank-modify').hide();
            $('.bossmenu-fire').hide();
            $('.bossmenu-memberslist').hide();
            $('.bossmenu-memberslist-shadowhold').hide();
            $('.bossmenu-shadowhold').hide();
    
            // -- \\
    
            $(".bossmenu-memberslist-top-input").val("");
            $('.b-r-a-i-r-idinput').val("");
            $('#cancel-search-employees').hide();
            $('#cancel-search-leaderboard').hide();
        }
    
        function openBossMenu(theType, data, callback) {
            var element = $('.bossmenu-container');
        
            if (element.length === 0) return;
        
            if (theType === 'open') {
                if (!element.is(":visible")) {
                    element.css('display', 'flex');
                    element.addClass('bossMenu-zoomIn');
                    element.on("animationend", function() {
                        element.removeClass('bossMenu-zoomIn');
                        element.off("animationend");
        
                        // Trigger the callback if provided
                        if (typeof callback === 'function') {
                            callback('open');
                        }
                    });
                }
    
                $('.b-r-m-p-image2').attr('src', data.imageLink);
                $('#total-employees').text(data.totalEmployees);
                $('#society-balance').text(formatBalance(data.societyBalance));
                $('#bossmenu-username').text(data.fullName);
                $('#bossmenu-gradename').text(data.gradeLabel);
            } else {
                if (element.is(":visible")) {
                    element.addClass('bossMenu-zoomOut');
                    element.on("animationend", function() {
                        element.css('display', 'none');
                        element.removeClass('bossMenu-zoomOut');
                        element.off("animationend");
        
                        if (typeof callback === 'function') {
                            callback('close');
                        }
        
                        $.post('https://sf_pearls/closeBossMenu', JSON.stringify({}));
                    });
    
                    setTimeout(function () {
                        forceCloseShildren();
                    }, 500);
                }
            }
        }
    
        function refreshBossData() {
            $.post('https://sf_pearls/refreshMainProfileData', JSON.stringify({}), function(data) {   
                if (data && data.data) {
                    const info = data.data;
    
                    if ($('.bossmenu-container').is(":visible")) {
                        $('.b-r-m-p-image2').attr('src', info.imageLink);
                        $('#total-employees').text(info.totalEmployees);
                        $('#society-balance').text(formatBalance(info.societyBalance));
                        $('#bossmenu-username').text(info.fullName);
                        $('#bossmenu-gradename').text(info.gradeLabel);
                    }
                }
            });
        }
    
        // main close 
        $(".bossmenu-closebutton").click(function () {
            openBossMenu('close', {})       
        });
            
        
        // withdraw section
        $("#society-withdraw").click(function () {
            var element = $('.bossmenu-withdraw');
            $('.bossmenu-shadowhold').fadeIn(0, function() {
                element.fadeIn(300, function() {
                    $('#withdraw-value').focus();
                })
            })       
        });
    
        $("#close-withdraw").click(function () {
            var element = $('.bossmenu-withdraw');
            element.fadeOut(300, function() {
                $('.bossmenu-shadowhold').fadeOut(0, function() {
                    $('#withdraw-value').val('');
                })
            }) 
        });
    
        $("#withdraw-action").click(function () {
            var withdrawValue = $('#withdraw-value').val();
            if (withdrawValue && parseFloat(withdrawValue) > 0) {
                $.post('https://sf_pearls/bossMenuWithdraw', JSON.stringify({amount: withdrawValue}), function(data) {   
                    if (data) {
                        $('.bossmenu-withdraw').fadeOut(300, function() {
                            $('.bossmenu-shadowhold').fadeOut(0, function() {
                                $('#withdraw-value').val('');
                                $('#society-balance').text(formatBalance(data.newAmount));
                            })
                        })
                    }
                });
            }
        });
    
        // deposit section
        $("#society-deposit").click(function () {
            var element = $('.bossmenu-deposit');
            $('.bossmenu-shadowhold').fadeIn(0, function() {
                element.fadeIn(300, function() {
                    $('#deposit-value').focus();
                })
            }) 
        });
    
        $("#close-deposit").click(function () {
            var element = $('.bossmenu-deposit');
            element.fadeOut(300, function() {
                $('.bossmenu-shadowhold').fadeOut(0, function() {
                    $('#deposit-value').val('');
                })
            }) 
        });
    
        $("#deposit-action").click(function () {
            var depositValue = $('#deposit-value').val();
            if (depositValue && parseFloat(depositValue) > 0) {
                $.post('https://sf_pearls/bossMenuDeposit', JSON.stringify({amount: depositValue}), function(data) {   
                    if (data) {
                        $('.bossmenu-deposit').fadeOut(300, function() {
                            $('.bossmenu-shadowhold').fadeOut(0, function() {
                                $('#deposit-value').val('');
                                $('#society-balance').text(formatBalance(data.newAmount));
                            })
                        })
                    }
                });
            }
        });
    
        // outfit - storage
        $("#open-outfits").click(function () {
            openBossMenu('close', {}, function() {
                $.post('https://sf_pearls/bossMenuopenOutfits', JSON.stringify({}));
            });
            
        });
    
        $("#open-storage").click(function () {
            openBossMenu('close', {}, function() {
                $.post('https://sf_pearls/bossMenuopenStorage', JSON.stringify({}));
            });
        });
    
        // Leaderboard 
        $("#open-leaderborad").click(function () {
            const shadowHold = $('.bossmenu-shadowhold');
            const leaderboardContainer = $('.bossmenu-leaderboard');
            const colors = {
                1: 'gold',
                2: 'rgb(133, 133, 133)',
                3: '#533e2d'
            };
        
            shadowHold.fadeIn(0, function () {
                $.post('https://sf_pearls/bossMenuGetLeaderboard', JSON.stringify({}), function (data) {
                    var tableRows = '';
                    const leaderboardEntries = Object.entries(data.leaderboard);
    
                    if (data?.state && data.leaderboard) {
                        if (leaderboardEntries.length > 0) {
                            // Sort leaderboard entries by XP in descending order
                            leaderboardEntries.sort((a, b) => b[1].xp - a[1].xp);
                    
                            tableRows = leaderboardEntries.map(([key, value], index) => {
                                const rank = index + 1;
                                return `
                                    <tr>
                                        <td style="color: ${colors[rank] || 'rgb(11, 125, 160)'};" class="bossmenu-l-t-rank">${rank}</td>
                                        <td class="bossmenu-l-t-membername">${value.fullname}</td>
                                        <td class="bossmenu-l-t-xp">${value.xp}</td>
                                    </tr>
                                `;
                            }).join('');
                        }
                    }
                    
    
                    leaderboardContainer.html(`
                        <i id="close-leaderboard" class="fa-solid fa-xmark bossmenu-leaderboard-leave"></i>
                        <div class="bossmenu-leaderboard-title">${jsLang.nui2_employees_leaderboard}</div>
                        <div class="bossmenu-leaderboard-holding">
                            <table class="bossmenu-leaderboard-table">
                                <thead>
                                    <tr>
                                        <th class="bossmenu-l-t-minititles">${jsLang.nui2_rank2}</th>
                                        <th class="bossmenu-l-t-minititles">${jsLang.nui2_member}</th>
                                        <th class="bossmenu-l-t-minititles">${jsLang.nui2_experience2}</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    ${tableRows}
                                </tbody>
                            </table>
                        </div>   
                        <div class="cancel-search-employees cancel-search-leaderboard">${jsLang.nui2_no_one_has_experience}</div>
                    `);
    
                    if (leaderboardEntries.length <= 0) {
                        $('.cancel-search-leaderboard').show();
                    }
    
                    $("#close-leaderboard").click(function () {
                        leaderboardContainer.fadeOut(300, function () {
                            shadowHold.fadeOut(0);
                            $('.cancel-search-leaderboard').hide();
                        });
                    });
    
                    leaderboardContainer.fadeIn(300);
                });
            });
        });    
    
        function openEmploymentList() {
            $.post('https://sf_pearls/bossMenugetEmployeesData', JSON.stringify({}), function(data) {   
                if (data && data.employeesData) {
                    const employeesData = data.employeesData;
                    var element = $('.bossmenu-memberslist-bottomblock');
    
                    element.empty();
    
                    Object.entries(employeesData)
                    .sort((a, b) => a[1].fullName.localeCompare(b[1].fullName)) // Sort alphabetically by fullName
                    .forEach(([key, v]) => {
                        var onlineStat = v.isOnline 
                            ? `<div class="bossmenu-member-on">.</div>` 
                            : `<div class="bossmenu-member-off">.</div>`;

                        // Append member with data attributes
                        if (v.isBoss) {
                            element.append(`
                                <div class="bossmenu-member-bosshold">
                                    ${onlineStat}
                                    <div class="bossmenu-memberinfo">
                                        <img class="bossmenu-memberinfo-logo" src="${v.imageLink}" alt="">
                                        <div class="bossmenu-member-namerank">
                                            <div class="bossmenu-member-nm-name">${v.fullName}</div>
                                            <div class="bossmenu-member-nm-rank">${v.gradeName}</div>
                                        </div>
                                    </div>
                                    <div class="bossmenu-member-rank-salary">
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_rank}</div>
                                            <div class="bossmenu-member-r-description">${v.gradeName}</div>
                                        </div>
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_salary}</div>
                                            <div class="bossmenu-member-s-description">$ ${v.salary}</div>
                                        </div>
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_experience}</div>
                                            <div class="bossmenu-member-r-description">${v.xp} <span class="bossmenu-xpcolor">${jsLang.nui2_xp}</span></div>
                                        </div>
                                    </div>
                                    <div class="bossmenu-member-buttons-incative">
                                        <div class="bossmenu-member-b-edit">
                                            <i class="fa-solid fa-square-pen bossmenu-member-b-e-icon"></i>
                                            ${jsLang.nui2_edit}
                                        </div>
                                        <i class="fa-solid fa-right-to-bracket bossmenu-member-b-icon"></i>
                                        <div class="bossmenu-member-buttons-hodlign">${jsLang.nui2_boss}</div>
                                    </div>
                                </div>
                            `);
                        } else {
                            element.append(`
                                <div class="bossmenu-member" data-identifier="${v.identifier}" data-fullname="${v.fullName}" data-rank="${v.gradeName}" data-ranklevel="${v.gradeLevel}" data-online="${v.isOnline}" data-logo="${v.imageLink}">
                                    ${onlineStat}
                                    <div class="bossmenu-memberinfo">
                                        <img class="bossmenu-memberinfo-logo" src="${v.imageLink}" alt="">
                                        <div class="bossmenu-member-namerank">
                                            <div class="bossmenu-member-nm-name">${v.fullName}</div>
                                            <div class="bossmenu-member-nm-rank">${v.gradeName}</div>
                                        </div>
                                    </div>
                                    <div class="bossmenu-member-rank-salary">
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_rank}</div>
                                            <div class="bossmenu-member-r-description">${v.gradeName}</div>
                                        </div>
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_salary}</div>
                                            <div class="bossmenu-member-s-description">$ ${v.salary}</div>
                                        </div>
                                        <div class="bossmenu-member-rs">
                                            <div class="bossmenu-member-r-title">${jsLang.nui2_experience}</div>
                                            <div class="bossmenu-member-r-description">${v.xp} <span class="bossmenu-xpcolor">${jsLang.nui2_xp}</span></div>
                                        </div>
                                    </div>
                                    <div class="bossmenu-member-buttons">
                                        <div class="bossmenu-member-b-edit edit-grade-member">
                                            <i class="fa-solid fa-square-pen bossmenu-member-b-e-icon"></i>
                                            ${jsLang.nui2_edit}
                                        </div>
                                        <i class="fa-solid fa-right-to-bracket bossmenu-member-b-icon fire-member"></i>
                                    </div>
                                </div>
                            `);
                        }
                    });

    
                    // Handle edit button click
                    $(".edit-grade-member").click(function () {
                        const memberElement = $(this).closest('.bossmenu-member');
                        const identifier = memberElement.data('identifier');
                        const fullName = memberElement.data('fullname');
                        const rank = memberElement.data('rank');
                        const ranklevel = memberElement.data('ranklevel');
                        const isOnline = memberElement.data('online');
                        const logo = memberElement.data('logo');
                    
                        // Generate ranks dropdown options
                        const ranksDropdown = Object.entries(allGrades)
                            .filter(([key, v]) => v.CanGive)
                            .map(([key, v]) => `<div class="dropdown-text">${v.Label}</div>`)
                            .join("");
    
                    
                        // Online status indicator
                        const onlineStat = isOnline
                            ? `<div style="right: 0.7vw; top: -1.5vw;" class="bossmenu-member-on">.</div>`
                            : `<div style="right: 0.7vw; top: -1.5vw;" class="bossmenu-member-off">.</div>`;
                    
                        // Update modal content
                        $(".bossmenu-rank-modify").html(`
                            ${onlineStat}
                            <div class="bossmenu-rank-modify-memberinfo">
                                <img class="bossmenu-rank-modify-logo" src="${logo}" alt="">
                                <div class="bossmenu-rank-modify-namerank">
                                    <div class="bossmenu-rank-modify-nm-name">${fullName}</div>
                                    <div class="bossmenu-rank-modify-nm-rank">${rank}</div>
                                </div>
                            </div>
                            <div class="bossmenu-r-m-minititle">${jsLang.nui2_ranks_edit}</div>
                            <div class="dropdown-container">
                                <button class="dropdown-button">
                                    <div class="dropdown-select-text selected-grade-update">${rank}</div>      
                                    <i class="fa-solid fa-caret-up dropdown-arrow"></i>                        
                                </button>
                                <div class="dropdown-list">
                                    ${ranksDropdown}
                                </div>
                            </div>
                            <div class="bossmenu-r-m-buttons">
                                <div class="bossmenu-r-m-save">
                                    <i class="fa-solid fa-floppy-disk"></i>
                                    ${jsLang.nui2_save}
                                </div>
                                <div class="bossmenu-r-m-close">
                                    ${jsLang.nui2_cancel}
                                </div>
                            </div>
                        `);
                    
                        // Initialize dropdown functionality
                        initializeDropdowns();
                    
                        // Show the modal
                        $('.bossmenu-memberslist-shadowhold').fadeIn(0);
                        $('.bossmenu-rank-modify').fadeIn(300);
                    
                        // Attach click handlers to "Save" and "Cancel" buttons
                        $(".bossmenu-r-m-save").off("click").on("click", function () {
                            const ranklabel = $('.selected-grade-update').text();
                            console.log(ranklabel)
                            $.post('https://sf_pearls/bossMenuUpdateGrade', JSON.stringify({identifier: identifier, gradeLabel: ranklabel}), function (data) {
                                if (data && data.stats) {
                                    $('.bossmenu-rank-modify').fadeOut(300, function () {
                                        $('.bossmenu-memberslist-shadowhold').fadeOut(0);
                                        openEmploymentList();
                                    });
                                } else {
                                    $('.bossmenu-rank-modify').fadeOut(300, function () {
                                        $('.bossmenu-memberslist-shadowhold').fadeOut(0);
                                    });
                                }
                            });
                        });
                    
                        $(".bossmenu-r-m-close").off("click").on("click", function () {
                            $('.bossmenu-rank-modify').fadeOut(300, function () {
                                $('.bossmenu-memberslist-shadowhold').fadeOut(0);
                            });
                        });
                    });
                    
    
                    // Handle fire button click
                    $(".fire-member").click(function () {
                        const memberElement = $(this).closest('.bossmenu-member');
                        const fullName = memberElement.data('fullname');
    
                        currentSelectEmployee = {
                            identifier: memberElement.data('identifier'),
                            fullName: fullName
                        };
                        
                        $("#username-fire-employe").text(fullName)
                        
                        $('.bossmenu-memberslist-shadowhold').fadeIn(0, function() {
                            $('.bossmenu-fire').fadeIn(300);
                        })
                    });
                }
    
                const memberElement = $(".bossmenu-memberslist");
                if (!memberElement.is(":visible")) {
                    memberElement.fadeIn(300);
                } 
            });
        }
    
        $('.bossmenu-memberslist-top-input').on('keyup', function() {
            const query = $(this).val().toLowerCase();
            let found = false;
        
            $('.bossmenu-member').each(function() {
                const name = $(this).find('.bossmenu-member-nm-name').text().toLowerCase();
                if (name.includes(query)) {
                    $(this).show();
                    found = true;
                } else {
                    $(this).hide();
                }
            });
        
            $('.bossmenu-member-bosshold').each(function() {
                const name = $(this).find('.bossmenu-member-nm-name').text().toLowerCase();
                if (name.includes(query)) {
                    $(this).show();
                    found = true;
                } else {
                    $(this).hide();
                }
            });
        
            // Show or hide the "cancel-search-employees" element based on whether a match is found
            if (found) {
                $('#cancel-search-employees').hide();
            } else {
                $('#cancel-search-employees').show();
            }
        });
        
    
        // Employees
        $("#total-members").click(function () {
            $('.bossmenu-shadowhold').fadeIn(0, function() {
                openEmploymentList();
            }); 
        });    
    
        $(".bossmenu-fire-buttons-cancel").click(function () {
            $('.bossmenu-fire').fadeOut(300, function() {
                $('.bossmenu-memberslist-shadowhold').fadeOut(0)
            }) 
        });
    
        $(".bossmenu-fire-buttons-fire").click(function () {
            $.post('https://sf_pearls/bossMenuFireEmployee', JSON.stringify({identifier: currentSelectEmployee.identifier}), function (data) {
                if (data && data.stats) {
                    $('.bossmenu-fire').fadeOut(300, function() {
                        $('.bossmenu-memberslist-shadowhold').fadeOut(0)
                        openEmploymentList();
                        refreshBossData();
                    });
                } else {
                    $('.bossmenu-fire').fadeOut(300, function() {
                        $('.bossmenu-memberslist-shadowhold').fadeOut(0)
                    });
                }
            });
        });
    
        $("#close-employees-list").click(function () {
            var element = $('.bossmenu-memberslist');
            element.fadeOut(300, function() {
                $('.bossmenu-shadowhold').fadeOut(0)
                $(".bossmenu-memberslist-top-input").val("");
                $('#cancel-search-employees').hide();
            }) 
        });
        
        // Invitation
        $(".b-r-a-i-r-invitebutton").click(function () {
            var element = $('.b-r-a-i-r-idinput');
            var playerId = element.val();
            if (playerId && parseFloat(playerId) > 0) {
                $.post('https://sf_pearls/inviteEmployees', JSON.stringify({target: playerId}));
                element.val("");
                element.focus();
            };
        });
    
        // inputs hold
        var limitInput = 10000000;
        $('#withdraw-value, #deposit-value, .b-r-a-i-r-idinput').on('keydown', function(event) {
            if (event.key === 'e') {
                event.preventDefault();
            }
    
            if (event.key === '-') {
                event.preventDefault();
            }
        });
    
        $('#withdraw-value, #deposit-value, .b-r-a-i-r-idinput').on('keypress', function(event) {
            var currentValue = parseInt($(this).val() + event.key);
            if (currentValue > limitInput) {
                event.preventDefault();
            } else if (currentValue < 1) {
                event.preventDefault();
            }
        });
    
        $('#withdraw-value, #deposit-value, .b-r-a-i-r-idinput').on('input', function() {
            var value = parseInt($(this).val());
            if (value > limitInput) {
                $(this).val(limitInput);
            } else if (value < 1) {
                $(this).val(1);
            }
        }); 
    
        window.addEventListener("keydown", (event) => {
            const key = event.key;
            if (key === "Escape") {  
                openBossMenu('close')      
            }
        });
        
        window.addEventListener("message", (evt) => {
            const { data } = evt;
        
            if (!data) return false;
        
            if (data.type === "OPEN_BOSSMENU") {
                openBossMenu('open', data.data);
            } else if (data.type === "BOSSMENU_REFRESH") {
                refreshBossData();
            }
        });
    }

    // Receive Data
    $.post('https://sf_pearls/bossMenugetGradeList', JSON.stringify({}), function(data) {   
        if (data && data.grades && data.langs) {
            allGrades = data.grades;
            jsLang = data.langs;

            // translate full html
            bossMenuFullHtml()
        }
    });
});