<#import "bf-commons.ftl" as bf>
<#--
    Versão Blue Fox do user-profile-commons.ftl do base (Keycloak 26.6).
    Mantém os mesmos nomes de macro e os callbacks "beforeField"/"afterField",
    porque login-update-profile, register, idp-review-user-profile e
    update-email importam este arquivo. Só a marcação/classes mudam.
-->
<#macro userProfileFormFields>
    <#assign currentGroup="">

    <#list profile.attributes as attribute>

        <#if attribute.name=='locale' && realm.internationalizationEnabled && locale.currentLanguageTag?has_content>
            <input type="hidden" id="${attribute.name}" name="${attribute.name}" value="${locale.currentLanguageTag}"/>
        <#else>

            <#assign group = (attribute.group)!"">
            <#if group != currentGroup>
                <#assign currentGroup=group>
                <#if currentGroup != "">
                    <div class="bf-profile-group"
                    <#list group.html5DataAnnotations as key, value>
                        data-${key}="${value}"
                    </#list>
                    >
                        <#assign groupDisplayHeader=group.displayHeader!"">
                        <#if groupDisplayHeader != "">
                            <#assign groupHeaderText=advancedMsg(groupDisplayHeader)!group>
                        <#else>
                            <#assign groupHeaderText=group.name!"">
                        </#if>
                        <span id="header-${attribute.group.name}" class="bf-profile-group-title">${groupHeaderText}</span>

                        <#assign groupDisplayDescription=group.displayDescription!"">
                        <#if groupDisplayDescription != "">
                            <#assign groupDescriptionText=advancedMsg(groupDisplayDescription)!"">
                            <span id="description-${group.name}" class="bf-profile-group-description">${groupDescriptionText}</span>
                        </#if>
                    </div>
                </#if>
            </#if>

            <#nested "beforeField" attribute>
            <div class="bf-form-group">
                <label for="${attribute.name}" class="bf-label">
                    ${advancedMsg(attribute.displayName!'')}<#if attribute.required><span class="bf-required" aria-hidden="true">*</span></#if>
                </label>

                <#if attribute.annotations.inputHelperTextBefore??>
                    <div class="bf-input-helper" id="form-help-text-before-${attribute.name}" aria-live="polite">${kcSanitize(advancedMsg(attribute.annotations.inputHelperTextBefore))?no_esc}</div>
                </#if>

                <@inputFieldByType attribute=attribute/>

                <#if messagesPerField.existsError('${attribute.name}')>
                    <span id="input-error-${attribute.name}" class="bf-field-error" aria-live="polite">
                        ${kcSanitize(messagesPerField.get('${attribute.name}'))?no_esc}
                    </span>
                </#if>

                <#if attribute.annotations.inputHelperTextAfter??>
                    <div class="bf-input-helper" id="form-help-text-after-${attribute.name}" aria-live="polite">${kcSanitize(advancedMsg(attribute.annotations.inputHelperTextAfter))?no_esc}</div>
                </#if>
            </div>
            <#nested "afterField" attribute>

        </#if>
    </#list>

    <#list profile.html5DataAnnotations?keys as key>
        <script type="module" src="${url.resourcesPath}/js/${key}.js"></script>
    </#list>
</#macro>

<#macro inputFieldByType attribute>
    <#switch attribute.annotations.inputType!''>
    <#case 'textarea'>
        <@textareaTag attribute=attribute/>
        <#break>
    <#case 'select'>
    <#case 'multiselect'>
        <@selectTag attribute=attribute/>
        <#break>
    <#case 'select-radiobuttons'>
    <#case 'multiselect-checkboxes'>
        <@inputTagSelects attribute=attribute/>
        <#break>
    <#default>
        <#if attribute.multivalued && attribute.values?has_content>
            <#list attribute.values as value>
                <@inputTag attribute=attribute value=value!''/>
            </#list>
        <#else>
            <@inputTag attribute=attribute value=attribute.value!''/>
        </#if>
    </#switch>
</#macro>

<#-- Ícone do campo pelo nome do atributo (sem ícone para atributos customizados) -->
<#function fieldIcon attribute>
    <#if attribute.name == 'email'>
        <#return "mail">
    <#elseif attribute.name == 'username' || attribute.name == 'firstName' || attribute.name == 'lastName'>
        <#return "user">
    </#if>
    <#return "">
</#function>

<#macro inputTag attribute value>
    <#assign bfIcon = fieldIcon(attribute)>
    <div class="bf-input-wrapper<#if !bfIcon?has_content> bf-input-wrapper-noicon</#if><#if messagesPerField.existsError('${attribute.name}')> bf-has-error</#if><#if attribute.readOnly> bf-input-wrapper-readonly</#if>">
        <#if bfIcon?has_content>
            <span class="bf-input-icon"><@bf.icon name=bfIcon /></span>
        </#if>
        <input type="<@inputTagType attribute=attribute/>" id="${attribute.name}" name="${attribute.name}" value="${(value!'')}" class="bf-input"
            aria-invalid="<#if messagesPerField.existsError('${attribute.name}')>true<#else>false</#if>"
            <#if messagesPerField.existsError('${attribute.name}')>aria-describedby="input-error-${attribute.name}"</#if>
            <#if attribute.required>aria-required="true"</#if>
            <#if attribute.readOnly>disabled</#if>
            <#if attribute.name == 'email' || attribute.name == 'username'>dir="ltr"</#if>
            <#if attribute.autocomplete??>autocomplete="${attribute.autocomplete}"</#if>
            <#if attribute.annotations.inputTypePlaceholder??>placeholder="${advancedMsg(attribute.annotations.inputTypePlaceholder)}"</#if>
            <#if attribute.annotations.inputTypePattern??>pattern="${attribute.annotations.inputTypePattern}"</#if>
            <#if attribute.annotations.inputTypeSize??>size="${attribute.annotations.inputTypeSize}"</#if>
            <#if attribute.annotations.inputTypeMaxlength??>maxlength="${attribute.annotations.inputTypeMaxlength}"</#if>
            <#if attribute.annotations.inputTypeMinlength??>minlength="${attribute.annotations.inputTypeMinlength}"</#if>
            <#if attribute.annotations.inputTypeMax??>max="${attribute.annotations.inputTypeMax}"</#if>
            <#if attribute.annotations.inputTypeMin??>min="${attribute.annotations.inputTypeMin}"</#if>
            <#if attribute.annotations.inputTypeStep??>step="${attribute.annotations.inputTypeStep}"</#if>
            <#list attribute.html5DataAnnotations as key, value>
                data-${key}="${value}"
            </#list>
        />
    </div>
</#macro>

<#macro inputTagType attribute>
    <#compress>
    <#if attribute.annotations.inputType??>
        <#if attribute.annotations.inputType?starts_with("html5-")>
            ${attribute.annotations.inputType[6..]}
        <#else>
            ${attribute.annotations.inputType}
        </#if>
    <#else>
    text
    </#if>
    </#compress>
</#macro>

<#macro textareaTag attribute>
    <textarea id="${attribute.name}" name="${attribute.name}" class="bf-input-plain"
        aria-invalid="<#if messagesPerField.existsError('${attribute.name}')>true<#else>false</#if>"
        <#if attribute.readOnly>disabled</#if>
        <#if attribute.annotations.inputTypeCols??>cols="${attribute.annotations.inputTypeCols}"</#if>
        <#if attribute.annotations.inputTypeRows??>rows="${attribute.annotations.inputTypeRows}"</#if>
        <#if attribute.annotations.inputTypeMaxlength??>maxlength="${attribute.annotations.inputTypeMaxlength}"</#if>
    >${(attribute.value!'')}</textarea>
</#macro>

<#macro selectTag attribute>
    <select id="${attribute.name}" name="${attribute.name}" class="bf-input-plain"
        aria-invalid="<#if messagesPerField.existsError('${attribute.name}')>true<#else>false</#if>"
        <#if attribute.readOnly>disabled</#if>
        <#if attribute.annotations.inputType=='multiselect'>multiple</#if>
        <#if attribute.annotations.inputTypeSize??>size="${attribute.annotations.inputTypeSize}"</#if>
    >
    <#if attribute.annotations.inputType=='select'>
        <option value=""></option>
    </#if>

    <#if attribute.annotations.inputOptionsFromValidation?? && attribute.validators[attribute.annotations.inputOptionsFromValidation]?? && attribute.validators[attribute.annotations.inputOptionsFromValidation].options??>
        <#assign options=attribute.validators[attribute.annotations.inputOptionsFromValidation].options>
    <#elseif attribute.validators.options?? && attribute.validators.options.options??>
        <#assign options=attribute.validators.options.options>
    <#else>
        <#assign options=[]>
    </#if>

    <#list options as option>
        <option value="${option}" <#if attribute.values?seq_contains(option)>selected</#if>><@selectOptionLabelText attribute=attribute option=option/></option>
    </#list>
    </select>
</#macro>

<#macro inputTagSelects attribute>
    <#if attribute.annotations.inputType=='select-radiobuttons'>
        <#assign inputType='radio'>
    <#else>
        <#assign inputType='checkbox'>
    </#if>

    <#if attribute.annotations.inputOptionsFromValidation?? && attribute.validators[attribute.annotations.inputOptionsFromValidation]?? && attribute.validators[attribute.annotations.inputOptionsFromValidation].options??>
        <#assign options=attribute.validators[attribute.annotations.inputOptionsFromValidation].options>
    <#elseif attribute.validators.options?? && attribute.validators.options.options??>
        <#assign options=attribute.validators.options.options>
    <#else>
        <#assign options=[]>
    </#if>

    <div class="bf-choice-list">
        <#list options as option>
            <label class="bf-choice" for="${attribute.name}-${option}">
                <input type="${inputType}" id="${attribute.name}-${option}" name="${attribute.name}" value="${option}"
                    aria-invalid="<#if messagesPerField.existsError('${attribute.name}')>true<#else>false</#if>"
                    <#if attribute.readOnly>disabled</#if>
                    <#if attribute.values?seq_contains(option)>checked</#if>
                />
                <span><@selectOptionLabelText attribute=attribute option=option/></span>
            </label>
        </#list>
    </div>
</#macro>

<#macro selectOptionLabelText attribute option>
    <#compress>
    <#if attribute.annotations.inputOptionLabels??>
        ${advancedMsg(attribute.annotations.inputOptionLabels[option]!option)}
    <#else>
        <#if attribute.annotations.inputOptionLabelsI18nPrefix??>
            ${msg(attribute.annotations.inputOptionLabelsI18nPrefix + '.' + option)}
        <#else>
            ${option}
        </#if>
    </#if>
    </#compress>
</#macro>
