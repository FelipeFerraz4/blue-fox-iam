<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#import "user-profile-commons.ftl" as userProfileCommons>
<#-- Required actions UPDATE_PROFILE / VERIFY_PROFILE: completar ou revisar os dados da conta -->
<@layout.registrationLayout displayMessage=messagesPerField.exists('global') displayRequiredFields=true; section>
    <#if section = "header">
        ${msg("bfUpdateProfileTitle")}
    <#elseif section = "form">
        <p class="bf-form-intro">${msg("bfUpdateProfileIntro")}</p>

        <form id="kc-update-profile-form" class="bf-form" action="${url.loginAction}" method="post"
              onsubmit="var btn = document.getElementById('kc-submit'); if (btn &amp;&amp; !(event.submitter &amp;&amp; event.submitter.name === 'cancel-aia')) { btn.disabled = true; btn.querySelector('span').textContent = btn.getAttribute('data-saving-label'); } return true;">

            <@userProfileCommons.userProfileFormFields/>

            <p class="bf-required-hint"><span class="bf-required" aria-hidden="true">*</span> ${msg("bfRequiredFields")}</p>

            <div class="bf-form-actions<#if isAppInitiatedAction??> bf-form-actions-split</#if>">
                <button class="bf-btn-primary" id="kc-submit" type="submit" data-saving-label="${msg('bfSaving')}">
                    <span>${msg("bfSaveAndContinue")}</span>
                    <@bf.icon name="arrow-right" />
                </button>
                <#if isAppInitiatedAction??>
                    <button class="bf-btn-secondary" type="submit" name="cancel-aia" value="true" formnovalidate>
                        ${msg("bfCancel")}
                    </button>
                </#if>
            </div>
        </form>
    </#if>
</@layout.registrationLayout>
