<#include "header.ftl">
<#if tipsName?has_content><h1>${tipsName?html}</h1><#else>
<h1>${_res.note!'Notes'}</h1>
<#if _res.introText?has_content><p>${_res.introText?html}</p></#if>
<#if init.tags?has_content><nav class="topics" aria-label="${_res.topics!'Topics'}">
<#list init.tags as tag><a href="${tag.url?html}">#${tag.text?html}</a></#list></nav></#if>
</#if>
<#if data?? && data.rows?has_content>
<div class="entries">
<#list data.rows as post>
<article>
<time>${_res.updated!'Updated'} ${(post.lastUpdateDate!post.releaseTime)?split("T")[0]}</time>
<h2><a href="${post.url?html}">${post.title?html}</a></h2>
<div class="summary">${post.digest!''}</div>
<#if post.tags?has_content><nav class="tags">
<#list post.tags as tag><a href="${tag.url?html}">#${tag.name?html}</a></#list>
</nav></#if>
</article>
</#list>
</div>
<#else><p>${_res.empty!'No articles yet.'}</p></#if>
<#include "pager.ftl">
<#include "footer.ftl">
