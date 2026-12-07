<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#-- Tela de erro genérica (client inválido, link expirado, cookie perdido etc.) -->
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        ${msg("bfErrorTitle")}
    <#elseif section = "form">
        <div class="bf-status" id="kc-error-message">
            <@bf.statusIcon name="error" variant="error" />
            <p class="bf-status-message">${kcSanitize(message.summary)?no_esc}</p>

            <#if traceId??>
                <div class="bf-trace">
                    <span class="bf-trace-label">${msg("bfTraceIdHint")}</span>
                    <code class="bf-trace-code" id="traceId">${traceId}</code>
                </div>
            </#if>

            <#if !skipLink?? && client?? && client.baseUrl?has_content>
                <div class="bf-actions-stack">
                    <a id="backToApplication" class="bf-btn-primary" href="${client.baseUrl}">
                        <span>${msg("bfBackToApplication")}</span>
                        <@bf.icon name="arrow-right" />
                    </a>
                </div>
            </#if>
        </div>
    </#if>
</@layout.registrationLayout>
