Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796846262;
	b=tLR4rcLx1DPX+G/5VdG4NESKx2m8tZDNSeaR6alqGzeZQICKVQv93k458pgUxhh4rQLZ
	 qwsNq8B2bajRLwBMrAXbZJlcyn3Nfm8EEmAYHOY+53t8pRbhhwe4oeUBJM1tWyqz6H/NM
	 0Y+jGjzReCqi+L7F7fQy1Kk3rSw0UsNYjH1voMKEKwVjqVNfGFRGQfbI3ERAV5Ql+1JoK
	 qWmOsK01CvvF4JOcxRbl6ulSz2rR4EXOgw7nyqBaQq5B4xDg04+AnbxppDdMN6V7QPJ/Y
	 saEOOGaLfQqkJyOEtACsocT1Byh1FirJy8KIU5olXtGwxxqjzqXUATcf2idhz2rC7MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796846262;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jXAd4ewx3ilvv9j365HuC/a8gVWud0ojzBvvWjXFFdo=;
	b=TLaBGM6agReZBH5j+gydh/w7cP0YKprUFXP8jK4mCNbWsYibSiOgxdIrp+koxt8ZjeMX
	 D1LIdC24AveMDlg4Yq03M+mk0kA4xdv0HqT42nfbohlnipvndbrEdBIjuO6hb6frSs6zG
	 oGvx0yc17Xhr0rg+LX5QCsTm6bIqwNbtn+EdFmCONqy9sY10V0imaquVYB2S679M5jTJ5
	 FXcxchhsOxbNCGKC7FA4LAEDYU5MdKrFTnC7Lp6m1tFOOErAB0UcLx+FSGVgsRFH3T2BM
	 VivpIOfjlmCzLY4Dr3NvvqZDLaFkUE8nMctQ0cqWO7yhjSA7rEacRCrQnqovDAKDrYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBOHDCH8;
	arc=none smtp.remote-ip=95.215.58.164
Received: from mta1.migadu.com (out-164.mta1.migadu.com [95.215.58.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D1B606A31A
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 19:57:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93D1B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=WBOHDCH8
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=3N3ls2G7z5xhUU+/S72thxBSBWcyV192+nXAlTVoUuI=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796846259; v=1; x=1797451059;
 b=WBOHDCH8Hyfb9/bcf2X1nUVZxei8ogYfkW9DwbjWF5h2iiOO05HXfEMN22RKPQ5fB8quRs2C
 yQl5Iye6gmcFNli7cegKcudyXr0kMnU9iwBBF+goanKQ8Wadgfw7tfQREic1TmP3IjhublDyOo5
 2VEmICsLg+/86U8GN7lwiChM=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 54b5d14c01b5dc2e;
	Wed, 09 Dec 2026 19:57:39 +0000
X-Mizu-Trace-ID: 54b5d14c01b5dc2e
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 11:57:34 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Tejun Heo <tj@kernel.org>, Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, 
	Muchun Song <muchun.song@linux.dev>, Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Joshua Hahn <joshua.hahnjy@gmail.com>, Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com, 
	sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <axmyliJ9yLIIAstM@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:05PM -0500, Chris Down wrote:
> A kmem page that is freed with put_page(), such as a pipe buffer, is
> uncharged by mem_cgroup_uncharge() in __folio_put().
> 
> uncharge_folio() has a branch of its own for such pages, and
> uncharge_batch() then uncharges the page counters directly from the
> current point to the root of the hierarchy, whereas other kmem pages are
> uncharged through the (much more efficient) per-CPU charge stock. By
> comparison in our case put_page() uncharges one folio at a time (so
> there's nothing to batch), and tasks in the same cgroup unhelpfully
> contend counters on each page being freed.
> 
> Let's improve this by handing kmem folios to
> __memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.
> 
> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...
> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.
> 
> Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
> pipe with write() and emptying it with read() in a four level deep
> cgroup (numbers in MiB/s):
> 
>                               before  after  root cgroup
>     64K pipe, 1 task            8800   9526        11011
>     1M pipe, 1 task             7052   7758         8527
>     64K pipe, 4 tasks           5999   9597
>     1M pipe, 4 tasks            4822   7426
> 
> Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
