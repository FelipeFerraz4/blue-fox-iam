<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#--
    "Esqueci a senha": pede o usuário/e-mail e dispara o e-mail de redefinição.
    Hoje o realm tem resetPasswordAllowed=false, então a tela só aparece se a
    opção for ligada no console admin.
-->
<@layout.registrationLayout displayInfo=true displayMessage=!messagesPerField.existsError('username'); section>
    <#if section = "header">
        ${msg("bfForgotTitle")}
    <#elseif section = "form">
        <p class="bf-form-intro">
            <#if realm.duplicateEmailsAllowed>${msg("bfForgotIntroUsername")}<#else>${msg("bfForgotIntro")}</#if>
        </p>

        <form id="kc-reset-password-form" class="bf-form" action="${url.loginAction}" method="post"
              onsubmit="var btn = document.getElementById('kc-submit'); if (btn) { btn.disabled = true; } return true;">
            <div class="bf-form-group">
                <label for="username" class="bf-label">
                    <#if !realm.loginWithEmailAllowed>
                        ${msg("username")}
                    <#elseif !realm.registrationEmailAsUsername>
                        ${msg("usernameOrEmail")}
                    <#else>
                        ${msg("bfCorporateEmail")}
                    </#if>
                </label>
                <div class="bf-input-wrapper<#if messagesPerField.existsError('username')> bf-has-error</#if>">
                    <span class="bf-input-icon"><@bf.icon name="mail" /></span>
                    <input type="text"
                           id="username"
                           name="username"
                           class="bf-input"
                           autofocus
                           autocomplete="username"
                           value="${(auth.attemptedUsername!'')}"
                           placeholder="${msg('bfEmailPlaceholder')}"
                           dir="ltr"
                           aria-invalid="<#if messagesPerField.existsError('username')>true<#else>false</#if>"
                           <#if messagesPerField.existsError('username')>aria-describedby="input-error-username"</#if> />
                </div>
                <#if messagesPerField.existsError('username')>
                    <span id="input-error-username" class="bf-field-error" aria-live="polite">
                        ${kcSanitize(messagesPerField.get('username'))?no_esc}
                    </span>
                </#if>
            </div>

            <div class="bf-form-actions">
                <button class="bf-btn-primary" id="kc-submit" type="submit">
                    <span>${msg("bfSendInstructions")}</span>
                    <@bf.icon name="send" />
                </button>
            </div>
        </form>
    <#elseif section = "info">
        <div class="bf-register-prompt">
            <a class="bf-link-highlight bf-link-with-icon" href="${url.loginUrl}">
                <@bf.icon name="arrow-left" size=16 />
                <span>${msg("bfBackToLogin")}</span>
            </a>
        </div>
    </#if>
</@layout.registrationLayout>
