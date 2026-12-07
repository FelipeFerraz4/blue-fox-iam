<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#-- Confirmação de logout (RP-initiated logout sem id_token_hint) -->
<@layout.registrationLayout; section>
    <#if section = "header">
        ${msg("bfLogoutTitle")}
    <#elseif section = "form">
        <div class="bf-status" id="kc-logout-confirm">
            <@bf.statusIcon name="logout" />
            <p class="bf-status-message">${msg("bfLogoutQuestion")}</p>

            <form class="bf-actions-stack" action="${url.logoutConfirmAction}" method="POST"
                  onsubmit="var btn = document.getElementById('kc-logout'); if (btn) { setTimeout(function () { btn.disabled = true; }, 0); } return true;">
                <input type="hidden" name="session_code" value="${logoutConfirm.code}">
                <button class="bf-btn-primary" name="confirmLogout" id="kc-logout" type="submit" value="true">
                    <span>${msg("bfLogoutButton")}</span>
                    <@bf.icon name="logout" />
                </button>
                <#if !logoutConfirm.skipLink && (client.baseUrl)?has_content>
                    <a class="bf-btn-secondary" href="${client.baseUrl}">
                        <span>${msg("bfStayLoggedIn")}</span>
                    </a>
                </#if>
            </form>
        </div>
    </#if>
</@layout.registrationLayout>
