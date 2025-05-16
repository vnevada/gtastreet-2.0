var translations = {};
var isTranslationSet = false;

$(document).ready(function() {
    $.post(`https://${GetParentResourceName()}/getTranslations`, function(data) {
        translations = data;
    }).fail(function(error) {
        console.error('Error getting translations:', error);
    });
});

function translate(key, ...args) {
    if (!isTranslationSet) {
        return `Translations not yet loaded`;
    }

    if (translations[key]) {
        let result = translations[key];
        args.forEach((arg, index) => {
            result = result.replace(/%s/, arg === undefined ? '' : arg);
        });
        result = result.replace(/%s/g, '');
        return result;
    } else {
        return `Translation missing for key: ${key}`;
    }
}

async function setTranslation() {
    if (isTranslationSet) return;

    isTranslationSet = true

    //// HTML ////

    // Modal
    $("#modal-create-lab-title").text(translate('modal_create_title'));
    $("#modal-create-lab-entrance").text(translate('modal_create_entrance'));
    $(".modal-create-lab-coords").text(translate('modal_create_coords'));
    $("#modal-create-lab-heading").text(translate('modal_create_heading'));
    $("#modal-create-lab-ventilation").text(translate('modal_create_ventilation'));
    $("#modal-create-lab-rotation").text(translate('modal_create_rotation'));
    $("#modal-create-lab-price-text").text(translate('modal_create_price'));
    $("#modal-create-lab-button-text").text(translate('modal_create_button'));
    $("#modal-button-cancel-text").text(translate('modal_button_cancel_text'));
    $("#modal-button-continue-text").text(translate('modal_button_continue_text'));

    // Plant Statistics
    $("#plant-temp-title").text(translate('plant_statistics_temp'));
    $("#plant-progress-grow-title").text(translate('plant_statistics_grow'));
    $("#plant-progress-hydration-title").text(translate('plant_statistics_hydration'));

    // Laptop desktop icons
    $("#laptop-shop-name").text(translate('laptop_shop_name'));
    $("#laptop-keys-name").text(translate('laptop_keys_name'));
    $("#laptop-darkweb-name").text(translate('laptop_darkweb_name'));
    $("#laptop-control-name").text(translate('laptop_control_name'));
    $("#laptop-bills-name").text(translate('laptop_bills_name'));
    $("#laptop-settings-name").text(translate('laptop_settings_name'));

    // Keys App
    $("#keys-app-name").text(translate('keys_app_name'));
    $("#keys-app-button-add-keys-text").text(translate('keys_app_button_add_keys'));

    // DarkWeb App
    $("#darkweb-nav-post-title").text(translate('darkweb_nav_post_title'));
    $("#darkweb-nav-post-username").text(translate('darkweb_nav_post_username'));

    // Settings App
    $("#settings-app-name").text(translate('settings_app_name'));
    $("#settings-app-change-password-title").text(translate('settings_app_change_password_title'));
    $("#settings-app-change-password-title2").text(translate('settings_app_change_password_title2'));
    $("#settings-button-sell-city").text(translate('settings_button_sell_city'));
    $("#settings-button-sell-player").text(translate('settings_button_sell_player'));

    // Control App
    $("#control-app-name").text(translate('control_app_name'));
    $("#control-app-ventilation-title").text(translate('control_app_ventilation_title'));
    $(".control-app-mode-title").text(translate('control_app_mode_title'));
    $(".control-app-economy-title").text(translate('control_app_economy_title'));
    $(".control-app-balanced-title").text(translate('control_app_balanced_title'));
    $(".control-app-performance-title").text(translate('control_app_performance_title'));
    $("#control-app-slider-ventilation").text(translate('control_app_slider_ventilation'));
    $("#control-app-heater-title").text(translate('control_app_heater_title'));

    // Bills App
    $("#bills-app-name").text(translate('bills_app_name'));
    $("#bills-header").text(translate('bills_header'));
    $("#bills-no-bills").text(translate('bills_no_bills'));
    $("#bill-nav-title").text(translate('bill_nav_title'));
    $("#bill-nav-company").text(translate('bill_nav_company'));
    $("#bill-nav-account").text(translate('bill_nav_account'));
    $("#bill-nav-statement").text(translate('bill_nav_statement'));
    $("#bill-nav-due").text(translate('bill_nav_due'));
    $("#bill-content-service").text(translate('bill_content_service'));
    $("#bill-content-player-name").text(translate('bill_content_player_name'));
    $("#bill-content-questions").text(translate('bill_content_questions'));
    $("#bill-content-work-time").text(translate('bill_content_work_time'));
    $("#bill-content-work-phone").text(translate('bill_content_work_phone'));
    $("#bill-content-work-website").text(translate('bill_content_work_website'));
    $("#bill-content-summary").text(translate('bill_content_summary'));
    $("#bill-charge-text-1").text(translate('bill_charge_text_1'));
    $("#bill-charge-text-2").text(translate('bill_charge_text_2'));
    $("#bill-content-button-text").text(translate('bill_content_button_text'));
}