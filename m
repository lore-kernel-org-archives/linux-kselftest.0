Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796735520;
	b=j34PbVSoQcq2YVTgQWbO0ryk9WzxysWD+lPNdKGtEhGTn5NiMWdzuCgnJO7piIUV5WFr
	 Xg2ERMWoQA2Dg+YCF7heUidvNTTJV+BuYPTrj3Fq7EYugBR3XgOJs3AS5higpkKEqi0XR
	 LKFrBsvwZeMn+bfuPPDz32GJ5HTVw051CZnap0qPqF3OwVENj+6gGxth5yIPjfFQ4iNRl
	 Jf6LsvSDnV3lYEf1LdTuVgrJOvebQgLCbTg2pM/D/+3FY9jc3++Iln/0YJbmEbak/20cZ
	 +vmDZCrR8Tbc6O7iKoT7xHpSOMn3IiD9ROfDRFRh/6C9vCI2fBMG8yGjbsqaAOZ5hVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796735520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
	b=BEq1QNExddEIMgpXkZlWF8ViSI24GLgqD6Vyqx2IFmFERfgb+slVH1pW6CGMNEmjm3vZ
	 u7nGkVPtA+9lNy4eM9Tkstq0d/uMjmn/t2IAPw8E7VxBypvR5j2q2yB6kjfRipEPZfC9d
	 IFS9Fz2N3EtlImaTfmx7EfL6iBDlSyXR8MYzVROf5vcC7MC/ivVy817LZJiZR6h+ofw9Z
	 ZFs9iNkDab19p/cSc09q/3j08bvPVikH8izhdnoSrHfe9yEYADVxCG0//bbiuYWFnOM1n
	 moshba3k1j4gcVDeuyHrY6r+g4MAVXlzIDvZjO5LyOicgE/M/Lm7zbsr1ORrbsBr56w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12FD606A339
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 13:11:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12FD606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YyRSXjn3
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-716b58a4365so2285147eaf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 05:11:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796735518; x=1797340318; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=YyRSXjn3P/A0o71LLYNbUklLveXWKHbNbu0bIuOenPEghnyrMLLg+kbJdbTK+D4dlb
         zTu4I9210ttH8uD6242nmia8IlgtXmcOM4Lc9dYeURpwJY1PF1+WL2DhvRbtjw5nFhzW
         yWwIA81IP1yKRXAOcvg4GkbuxwTGniKqOHfPHzXfWO7DrFL7uHycNzFLS2Eud3lKK/wq
         3AwtQjjgI6DIcHMAiuRBkpxYUu+ZP+DClz3J00buAMekDU2r44oSJdqTX5gljSuWL3re
         dAl1mmsfnyR23AJCV+CrUG07cRja6Ide1NUkXDiLBGIjN7mnpdO7uZx3uIoIM0h4ZYZj
         KUbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796735518; x=1797340318;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rnVq55QmWppCTbtqO2pKYU6CBU1/Iwj+EW98jcNcM+o=;
        b=PxpwdFT7jlqWj1EUVH53juHwmHQVJoUZhRRLXQvQ59wkeybSNCMOXGWvckU3CbxutG
         SwgxII9zrAa/rbMTmXJaC0SbHJ+awAPew85vB0Hbp70iY6PuQElp8l0ehOtdFS8PDGY6
         N6UzxoCQdyVPLrvvGbkYcYOuvc1V+tQkhNQLsjlV7qksnhZ+X2ao4+bCtqsMUJwri4QO
         XKYYMDX0NOWrV0yEOY/HduesI2RiXDxyXKTSVu/0fav3Hu5b/D3Und+7Fl6ZvGFygQM5
         MVpr9/zCw2Pz4W0S86du5N95E9bfyUgzzXiAz023UQRA4T9MNlDip68SdzzU0jyiO6om
         f0Ow==
X-Forwarded-Encrypted: i=1; AL+hErFd6CyJkNz1Nnc8LBNTnzvZD6Ap/2xrEM1qj/4aCv1awGScLDuODgLrhe0CSEMR5ad6vyIGumRgwLCM5lYqQHY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t68duT1sQybt2kv7kBVlJV+uHHVmIB233OyO1bMxv/nnnbaeD
	lzqFuFZBIGzVu5Lh54cMR16pVb4NIY/2GxKFTXJ6LUGev0KuOajVvvnq
X-Gm-Gg: AZFdTZd0mvNIm1N4f4R6hjYr54OMhCKHtyrLihLQdk/TWi/fEn4eRXDDT6CwOBO3iG2
	By/dptUoQe2IuQqotOpU0FAF1EG0tabxul8kpyf9TLDCNAd+lVpul6/CevNTdIBaEHj69MpMjuT
	rUAwTc1kRRtWbam72LtTPq+PAfW3cvgYSGYGclSPC8DqZqb2BpnwLPCifRadmMCzyNbFjmTLplo
	iWreMh/Xk5rSui+zov4MqkuP5r+IURVKT5agjRgywIh7K/MtzDlWbCSN2+WnmXzyxBL9lFbQvp3
	IUND59OIJrUXkv7cWo1aRnW4Exzfn7exNefvJqvmSkg4bfjv7NHwPSxIPdYG5foIljQVU4KeLt3
	6xPcv4kkNPXXF29pc1lqcD/eS6ZKP82iPxLyeiXKGI+ghSHtLhvVReHDDYDCCeryx/tndGuJLt9
	3rU03wCPGIx37C4/qnUxbfJ+MasghMgix/ybW5HIro1zRBOfXk5Q/ggHG+5r4+zA70HspdD6mDU
	R695sYO32nhI2+OkgrmnB5C6wNB+kw/Jau1W+2ZLwfvD6YxrVgEo4sS2XLAXqc9ro9A54ckhZKp
	cIKDwbg0Itow1dUm7OCAjAbc21Xig95CTXosifeR5tupKJn4eo2P8SxWzn2jenQ4hWxFge9WKtL
	prR6U
X-Received: by 2002:a05:6820:7098:20b0:71a:e798:d31a with SMTP id 006d021491bc7-71bf2071c40mr7475401eaf.18.1796735518528;
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:2c::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3a6e3dff4sm9627020fac.2.2026.12.08.05.11.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:11:58 -0800 (PST)
Date: Tue, 8 Dec 2026 05:11:57 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Chris Down <chris@chrisdown.name>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>, 
	Roman Gushchin <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, 
	Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	Michal =?utf-8?Q?Koutn=C3=BD?= <mkoutny@suse.com>, Muchun Song <muchun.song@linux.dev>, 
	Harry Yoo <harry@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, cgroups@vger.kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Vlastimil Babka <vbabka@kernel.org>, kernel-team@meta.com
Subject: Re: [PATCH 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
Message-ID: <20261208125840.3155944-5-joshua.hahnjy@gmail.com>
References: <cover.1796670031.git.chris@chrisdown.name>
 <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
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
In-Reply-To: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>

On Mon, Dec 07, 2026 at 11:05:08AM -0800, Chris Down wrote:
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

Hi Chris,

I hope you are doing well, really cool series! I spent a lot of time in
the past few months looking at this path, and it never crossed my mind
that there were two ways to do the kmem uncharge. While I was reading
through the cover letter, I was thinking to myself "wouldn't this all
get batched with the gather struct anyways?" and then realized that they
would all just be batches of size 1 if going through the put_page()
path :p

I also took a look at the history to see why we even had nr_kmem in the
first place then. It seems like it comes from 5e8d35f849b1 ("mm:
memcontrol: teach uncharge_list to deal with kmem pages"), and at that
point page tables were batch-freed throgh release_pages() and could be
batch uncharged.

Page table freeing doesn't go thorugh release_pages() now, so I don't
think we're losing much here.

> A couple of things worth noting:
> 
> 1. These pages no longer count as cgroup v1 page events or call
>    memcg1_oom_recover() when they are uncharged. But that said, no other
>    kmem or slab uncharge does that anyway, so...

I guess this is user-visible, but I think the change is not so big and
seems to make it consistent with the other kmem / slab uncharges. IMHO
this is fine.

> 2. The root's counters are also no longer uncharged for a page whose
>    objcg was reparented to the root, which is how every other kmem
>    uncharge behaved previously anyway.

I left a comment on the Sashiko review, I think this is fine too.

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
> Signed-off-by: Chris Down <chris@chrisdown.name>

Thanks for the patch!! Have a great day Chris, feel free to add:
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memcontrol.c | 26 +++++++++++---------------
>  1 file changed, 11 insertions(+), 15 deletions(-)
> 
> diff --git a/mm/memcontrol.c b/mm/memcontrol.c
> index 3d040fea074a..b2bbc1c0fef8 100644
> --- a/mm/memcontrol.c
> +++ b/mm/memcontrol.c
> @@ -5529,7 +5529,6 @@ struct uncharge_gather {
>  	struct obj_cgroup *objcg;
>  	unsigned long nr_memory;
>  	unsigned long pgpgout;
> -	unsigned long nr_kmem;

So awesome
