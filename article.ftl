<div class="markdown-body">${log.content!''}</div>
<#if log.tags?has_content><nav class="tags">
<#list log.tags as tag><a href="${tag.url?html}">#${tag.name?html}</a></#list>
</nav></#if>
<nav class="neighbors">
<#if log.lastLog?? && log.lastLog.url?has_content && log.lastLog.url != log.url><a href="${log.lastLog.url?html}">← ${log.lastLog.title?html}</a></#if>
<#if log.nextLog?? && log.nextLog.url?has_content && log.nextLog.url != log.url><a href="${log.nextLog.url?html}">${log.nextLog.title?html} →</a></#if>
</nav>
