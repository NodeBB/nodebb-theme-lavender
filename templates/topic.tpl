<!-- IMPORT partials/breadcrumbs.tpl -->
<div data-widget-area="header">
	{{{each widgets.header}}}
	{{widgets.header.html}}
	{{{end}}}
</div>
<div class="row" itemid="{url}" itemscope itemtype="https://schema.org/DiscussionForumPosting">
	<!-- IMPORT partials/topics/meta-tags.tpl -->
	<div class="topic {{{ if widgets.sidebar.length }}}col-lg-9 col-sm-12{{{ else }}}col-lg-12{{{ end }}}">

		<div component="topic/deleted/message" class="alert alert-warning{{{ if !deleted }}} hidden{{{ end }}}">{{tx("topic:deleted-message")}}</div>

		<ul component="topic" id="post-container" class="posts" data-tid="{tid}">
			{{{ each posts }}}
			<!-- IMPORT partials/topic/post.tpl -->
			{{{ end }}}
		</ul>

		<div class="post-bar d-flex justify-content-end">
			<!-- IMPORT partials/post_bar.tpl -->
		</div>

		{{{ if config.enableQuickReply }}}
		<!-- IMPORT partials/topic/quickreply.tpl -->
		{{{ end }}}

		{{{ if !config.loggedIn }}}
		<!-- IMPORT partials/topic/guest-cta.tpl -->
		{{{ end }}}

		{{{ if config.usePagination }}}
		<!-- IMPORT partials/paginator.tpl -->
		{{{ end }}}

		<!-- IMPORT partials/topic/navigator.tpl -->
	</div>
	<div data-widget-area="sidebar" class="col-lg-3 col-sm-12 {{{ if !widgets.sidebar.length }}}hidden{{{ end }}}">
		{{{each widgets.sidebar}}}
		{{widgets.sidebar.html}}
		{{{end}}}
	</div>
</div>
<div data-widget-area="footer">
	{{{each widgets.footer}}}
	{{widgets.footer.html}}
	{{{end}}}
</div>

{{{ if !config.usePagination }}}
<noscript>
	<!-- IMPORT partials/paginator.tpl -->
</noscript>
{{{ end }}}


