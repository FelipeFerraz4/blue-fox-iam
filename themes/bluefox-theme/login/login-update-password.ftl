<#import "template.ftl" as layout>
<#--
    Tela de definição/troca de senha (required action UPDATE_PASSWORD).
    Aparece no primeiro acesso quando o admin marca a senha como temporária,
    no fim do fluxo de "esqueci a senha" e quando a própria app pede a troca
    (isAppInitiatedAction). Campos e nomes seguem o base do Keycloak 26.6:
    password-new, password-confirm, logout-sessions, login e cancel-aia.
-->
<@layout.registrationLayout displayMessage=!messagesPerField.existsError('password','password-confirm'); section>
    <#if section = "header">
        ${msg("bfUpdatePasswordTitle")}
    <#elseif section = "form">
        <p class="bf-form-intro">${msg("bfUpdatePasswordIntro")}</p>

        <form id="kc-passwd-update-form" class="bf-form" action="${url.loginAction}" method="post"
              onsubmit="var btn = document.getElementById('kc-submit'); if (btn &amp;&amp; !(event.submitter &amp;&amp; event.submitter.name === 'cancel-aia')) { btn.disabled = true; btn.querySelector('span').textContent = btn.getAttribute('data-saving-label'); } return true;">

            <#-- Usuário oculto para que gerenciadores de senha associem a nova senha à conta certa -->
            <#if (auth.attemptedUsername)?has_content>
                <input type="text" id="username" name="username" value="${auth.attemptedUsername}" autocomplete="username" readonly style="display:none;" />
            </#if>

            <#-- Nova senha -->
            <div class="bf-form-group">
                <label for="password-new" class="bf-label">${msg("bfNewPasswordLabel")}</label>
                <div class="bf-input-wrapper<#if messagesPerField.existsError('password')> bf-has-error</#if>">
                    <span class="bf-input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                        </svg>
                    </span>
                    <input type="password"
                           id="password-new"
                           name="password-new"
                           class="bf-input bf-input-password"
                           autofocus
                           autocomplete="new-password"
                           placeholder="${msg('bfPasswordPlaceholder')}"
                           aria-invalid="<#if messagesPerField.existsError('password')>true<#else>false</#if>"
                           <#if messagesPerField.existsError('password')>aria-describedby="input-error-password"</#if> />
                    <@passwordToggle target="password-new" />
                </div>
                <#if messagesPerField.existsError('password')>
                    <span id="input-error-password" class="bf-field-error" aria-live="polite">
                        ${kcSanitize(messagesPerField.get('password'))?no_esc}
                    </span>
                </#if>
            </div>

            <#-- Confirmação -->
            <div class="bf-form-group">
                <label for="password-confirm" class="bf-label">${msg("bfConfirmPasswordLabel")}</label>
                <div class="bf-input-wrapper<#if messagesPerField.existsError('password-confirm')> bf-has-error</#if>">
                    <span class="bf-input-icon">
                        <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                            <polyline points="9 12 11 14 15 10"></polyline>
                        </svg>
                    </span>
                    <input type="password"
                           id="password-confirm"
                           name="password-confirm"
                           class="bf-input bf-input-password"
                           autocomplete="new-password"
                           placeholder="${msg('bfPasswordPlaceholder')}"
                           aria-invalid="<#if messagesPerField.existsError('password-confirm')>true<#else>false</#if>"
                           <#if messagesPerField.existsError('password-confirm')>aria-describedby="input-error-password-confirm"</#if> />
                    <@passwordToggle target="password-confirm" />
                </div>
                <#if messagesPerField.existsError('password-confirm')>
                    <span id="input-error-password-confirm" class="bf-field-error" aria-live="polite">
                        ${kcSanitize(messagesPerField.get('password-confirm'))?no_esc}
                    </span>
                </#if>
            </div>

            <#-- Encerrar outras sessões (mesmo campo do password-commons.ftl do base) -->
            <div class="bf-form-options">
                <label class="bf-checkbox-label">
                    <input type="checkbox" id="logout-sessions" name="logout-sessions" value="on" checked>
                    <span class="bf-checkbox-text">${msg("bfLogoutOtherSessions")}</span>
                </label>
            </div>

            <div class="bf-form-actions<#if isAppInitiatedAction??> bf-form-actions-split</#if>">
                <button class="bf-btn-primary" name="login" id="kc-submit" type="submit" data-saving-label="${msg('bfSaving')}">
                    <span>${msg("bfSavePassword")}</span>
                    <svg viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2.2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="20 6 9 17 4 12"></polyline>
                    </svg>
                </button>
                <#if isAppInitiatedAction??>
                    <button class="bf-btn-secondary" type="submit" name="cancel-aia" value="true" formnovalidate>
                        ${msg("bfCancel")}
                    </button>
                </#if>
            </div>
        </form>

        <script>
            (function () {
                var toggles = document.querySelectorAll('[data-bf-password-toggle]');
                for (var i = 0; i < toggles.length; i++) {
                    toggles[i].addEventListener('click', function () {
                        var input = document.getElementById(this.getAttribute('aria-controls'));
                        if (!input) return;
                        var show = input.type === 'password';
                        input.type = show ? 'text' : 'password';
                        this.querySelector('.bf-eye-open').style.display = show ? 'none' : 'block';
                        this.querySelector('.bf-eye-closed').style.display = show ? 'block' : 'none';
                        this.setAttribute('aria-label', this.getAttribute(show ? 'data-label-hide' : 'data-label-show'));
                        this.setAttribute('aria-pressed', show ? 'true' : 'false');
                    });
                }
            })();
        </script>
    </#if>
</@layout.registrationLayout>

<#macro passwordToggle target>
    <button type="button"
            class="bf-password-toggle"
            data-bf-password-toggle
            aria-controls="${target}"
            aria-pressed="false"
            aria-label="${msg('bfShowPassword')}"
            data-label-show="${msg('bfShowPassword')}"
            data-label-hide="${msg('bfHidePassword')}">
        <svg class="bf-eye-open" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
            <circle cx="12" cy="12" r="3"></circle>
        </svg>
        <svg class="bf-eye-closed" style="display:none;" viewBox="0 0 24 24" width="18" height="18" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path>
            <line x1="1" y1="1" x2="23" y2="23"></line>
        </svg>
    </button>
</#macro>
