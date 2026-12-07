<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#-- Required action VERIFY_EMAIL: avisa que o e-mail foi enviado e permite reenviar -->
<@layout.registrationLayout displayInfo=true; section>
    <#if section = "header">
        ${msg("bfVerifyEmailTitle")}
    <#elseif section = "form">
        <div class="bf-status">
            <@bf.statusIcon name="mail" />
            <#if verifyEmail??>
                <p class="bf-status-message">${msg("bfVerifyEmailSent")}</p>
                <span class="bf-status-highlight" dir="ltr">${verifyEmail}</span>
            <#else>
                <p class="bf-status-message">${msg("bfVerifyEmailToSend")}</p>
                <span class="bf-status-highlight" dir="ltr">${(user.email)!''}</span>
            </#if>
            <p class="bf-status-detail">${msg("bfVerifyEmailSpamHint")}</p>

            <#if isAppInitiatedAction??>
                <form id="kc-verify-email-form" class="bf-actions-stack" action="${url.loginAction}" method="post">
                    <button class="bf-btn-primary" type="submit">
                        <span><#if verifyEmail??>${msg("bfResendEmail")}<#else>${msg("bfSendEmail")}</#if></span>
                        <@bf.icon name="send" />
                    </button>
                    <button class="bf-btn-secondary" type="submit" name="cancel-aia" value="true" formnovalidate>
                        ${msg("bfCancel")}
                    </button>
                </form>
            </#if>
        </div>
    <#elseif section = "info">
        <#if !isAppInitiatedAction??>
            <div class="bf-register-prompt">
                <span>${msg("bfVerifyEmailNotReceived")}</span>
                <a class="bf-link-highlight" href="${url.loginAction}">${msg("bfResendEmail")}</a>
            </div>
        </#if>
    </#if>
</@layout.registrationLayout>
