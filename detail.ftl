<#include "header.ftl">
<#if log??>
<div class="garden">
<article class="reading">
<div class="meta"><time>${log.releaseTime?split("T")[0]}</time>
<#if log.typeUrl?has_content><a href="${log.typeUrl?html}">${(log.typeName!'')?html}</a></#if></div>
<h1>${log.title?html}</h1>
<#include "article.ftl">
<#include "comment.ftl">
</article>
<aside hidden data-graph="${baseUrl}api/article/links?id=${log.logId?c}">
<p hidden class="isolated">${_res.isolated!'Unlinked note'}</p>
<section hidden data-group="outgoing"><h2>${_res.outgoing!'In this note'}</h2><ul></ul></section>
<section hidden data-group="backlinks"><h2>${_res.backlinks!'Backlinks'}</h2><ul></ul></section>
<section hidden data-group="related"><h2>${_res.related!'Related notes'}</h2><ul></ul></section>
</aside>
</div>
</#if>
<#include "footer.ftl">
