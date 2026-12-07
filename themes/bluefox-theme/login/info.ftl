<#import "template.ftl" as layout>
<#import "bf-commons.ftl" as bf>
<#--
    Tela informativa: e-mail verificado, conta atualizada, link de "ações
    obrigatórias" enviado pelo admin (requiredActions + actionUri) etc.
-->
<#assign bfInfoVariant = "info">
<#assign bfInfoIcon = "info">
<#if requiredActions??>
    <#assign bfInfoIcon = "list">
<#elseif message?? && message.type == "success">
    <#assign bfInfoVariant = "success">
    <#assign bfInfoIcon = "success">
<#elseif message?? && (message.type == "warning" || message.type == "error")>
    <#assign bfInfoVariant = message.type>
    <#assign bfInfoIcon = message.type>
</#if>
<@layout.registrationLayout displayMessage=false; section>
    <#if section = "header">
        <#if messageHeader??>
            ${kcSanitize(msg("${messageHeader}"))?no_esc}
        <#elseif requiredActions??>
            ${msg("bfActionRequiredTitle")}
        <#elseif bfInfoVariant == "success">
            ${msg("bfSuccessTitle")}
        <#else>
            ${msg("bfInfoTitle")}
        </#if>
    <#elseif section = "form">
        <div class="bf-status" id="kc-info-message">
            <@bf.statusIcon name=bfInfoIcon variant=bfInfoVariant />

            <#if requiredActions??>
                <p class="bf-status-message">${msg("bfActionRequiredText")}</p>
                <ul class="bf-action-list">
                    <#list requiredActions as reqActionItem>
                        <li class="bf-action-item">
                            <span class="bf-action-bullet" aria-hidden="true">${reqActionItem?counter}</span>
                            <span>${kcSanitize(msg("requiredAction.${reqActionItem}"))?no_esc}</span>
                        </li>
                    </#list>
                </ul>
            <#else>
                <p class="bf-status-message">${kcSanitize(message.summary)?no_esc}</p>
            </#if>

            <#if !skipLink??>
                <#if pageRedirectUri?has_content>
                    <div class="bf-actions-stack">
                        <a class="bf-btn-primary" href="${pageRedirectUri}">
                            <span>${msg("bfBackToApplication")}</span>
                            <@bf.icon name="arrow-right" />
                        </a>
                    </div>
                <#elseif actionUri?has_content>
                    <div class="bf-actions-stack">
                        <a class="bf-btn-primary" href="${actionUri}">
                            <span>${msg("bfProceed")}</span>
                            <@bf.icon name="arrow-right" />
                        </a>
                    </div>
                <#elseif (client.baseUrl)?has_content>
                    <div class="bf-actions-stack">
                        <a class="bf-btn-primary" href="${client.baseUrl}">
                            <span>${msg("bfBackToApplication")}</span>
                            <@bf.icon name="arrow-right" />
                        </a>
                    </div>
                </#if>
            </#if>
        </div>
    </#if>
</@layout.registrationLayout>
