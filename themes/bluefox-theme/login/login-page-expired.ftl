<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#-- Página de login que ficou aberta tempo demais (ou foi aberta pelo botão Voltar do navegador) -->
<@layout.registrationLayout; section>
    <#if section = "header">
        ${msg("bfPageExpiredTitle")}
    <#elseif section = "form">
        <div class="bf-status">
            <@bf.statusIcon name="clock" variant="warning" />
            <p class="bf-status-message">${msg("bfPageExpiredText")}</p>

            <div class="bf-actions-stack">
                <a id="loginRestartLink" class="bf-btn-primary" href="${url.loginRestartFlowUrl}">
                    <span>${msg("bfRestartLogin")}</span>
                    <@bf.icon name="refresh" />
                </a>
                <a id="loginContinueLink" class="bf-btn-secondary" href="${url.loginAction}">
                    <span>${msg("bfContinueLogin")}</span>
                </a>
            </div>
        </div>
    </#if>
</@layout.registrationLayout>
