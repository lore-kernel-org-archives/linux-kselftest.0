Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778610;
	b=JO9w3mRG1oL0P4oFmAUi1GUUq+sfZTZk3mlGIuZ8vhz9yf79SCFijtwipLHFWMIcYJMb
	 PfQTDOtgptvOnJAay8ZcdprHjVp67rzI1It+2yLca6RyMMzALMNhZz+L5d/6utDNWV+Ys
	 BhzE6qL2Bo9SNsgP/4pPESNkf7ls37KwcAgJwp4Sftq7LzwzE4EKYgSRvHd0UsBh47WkD
	 So52d3AqyDE51WB3JqEHAjLLUbXcfozb+e/ElrNv9payLVKCycRTHAPv8cuUpTPL6QENM
	 GNFt6oMoAL4LIfyLHA97Rs+PM8NMcJU1DVi5KjkxWMlDuCE3WpEHDxsP4039tAizy6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
	b=D4OcYOkhzsdndY9tRN8pT2wHBv0Dw73xNVx5QwL50zdaRt7ugCa69IG7w1d8zN5ByWTs
	 PKAY2BpDXM7y7xcmiZxzlyuEGm8letdZGa/alsXjGuqvY0YIy/P/e33gbkkaQG7WrCRgs
	 FJgIni/64g9nxt5zV92JjQIb0kSwpcbZy9eF6LpVUGMMEf+OxHFik92wd/CutbCLRrm/w
	 KKPfKLqrNkuGsVJ71+p2nQjRVVp01+ztuu1JHbtq7S27SD/kQvfi+eXCOalHa8zlgF6Nw
	 s5vcCeg/nR84sou3dVcmo4jxm3yywm4dFh9E0Rr2CTV0S8YbhF7rI2YOqQCTY9Jegqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD;
	arc=none smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F29D606A335
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F29D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=atbzKtFD
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-67da62357acso543537d50.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:10:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778609; x=1797383409; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=atbzKtFDrknphE4lgm37ntjg3KYvVnqJc1dDxu9s+WZT1qWyqFWVwu1NNtnyzUr2JT
         Wl4F1EQn3q5Rku5gvLUgExKu1vGA122d3xWYugtnyQmegXhSL+F8l54/6299XXqWBk0W
         vRdzej6HHXEFexw1mqUlQIdvAEzD+JROAm4xU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778609; x=1797383409;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sCowLaVOzp//Op+MECM4Xx/vS0UZC7YPud2DvlfIQQo=;
        b=kys3ItlLH/5MCpTNf3z01m2dnrSGnXyKCQZZfA1+Fzwtc5bKarZnOhGkfK0kUv8N2l
         ey7DJhJzXofYP0P5Nsdf4TjjAXW53oe9DiraB/GZKUaUWpt0VySeEy8VB6gu0X/kSAHb
         HRuMma5HpCRhvi8b3Vh6cKpbNZ+MiA2WQU8a7JhaI2W/SLdt3DDhxZBVA22Ez8Mr0o8V
         h0wqJK3DS9BciQ3ml+80XnAZkRVBxmMmw1aJvYnPeKUmyKth5JzD76FOcq+UGfEkysAQ
         D1faT18XaR4u2S4AhfDyYXWetgJjX/rCnGNRaUWNwmr3OXwLdsEhbOgiCrVP8osmHc7O
         Uarg==
X-Forwarded-Encrypted: i=1; AL+hErFZAoCRfeSQ6AUfWfwIGil/XB3Jh2esIN/4FuvPZ0aY52IpgqfHGFKg87OCHJNgFTnJi7RZM6kJD2nDs54PIPU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTI210Y7dIq90HukFNf+LSlaour5NRFXP9S2dhL96q5qeeJGEk
	2zCPyc+KBvjbJIKhAvAfV+Q3WBNygK0881mHyiZcnm2/F0EGZHkcAupojC0r5fevIBY=
X-Gm-Gg: AZFdTZdT0tNXRn4lW4io1gADJ5gLm+FzzPN6JFxOIFY4r97QGG+x0TRvtzRdU4/qyko
	Sx513ZIRxXGFhIHZi//85FQzHR8+74maIiqHb/qmslHUk7Fc2eBC6giFUcaKCntZvTrAn95Qb1n
	tyXeje6EOROOiiTWl0IeEt/4BYFTQZvusfUO/c3aFOM/H0O0maYVoGcr+YQYtHAY+GaaSzatPFI
	OrcxzxgtM/PEr+F33MY1d38ksX6AF4fmaDcUn5B+/YKaYyAuW0KHVXsH+ChBwFytgP0zUSFhZyo
	fF9Zl06xLwwFigNwfS15s50/JQps5GbDMLgMD8xKDouX1JurOrgz756hWLCL+h9SlccX2olCJ+B
	nMqiCUNSS8xQ94E3Ht77lnL5piokwqBcxhOCUwJz+bG55BbSh4lfrLAjmJfdeuCLX8nY3AEBM+9
	rlbE8Bvwj4qHY1mw81cuRSr3DGW39z4TJRcIZ7bDNN68qCF3bxfm/yjoeX4nnRxuDwQ1qXzSq1w
	Xw/0pOQwoVQZOUDO4JTA0iMU5NtHZ8+aIC8EdFhqy+FdcSloDAuz7hvemgsP74aqYUnhMC8vlV/
	aLqT9P1ATdTdIRK6Eu1Lfpg2hru897F0FZmEaZulDK3xS45jgwl1N4jU9uUKCRfzLKzJtT9box+
	SXbEaCCfwiw4jwq3/VUvf549y2HGyTI6ggvJgqWfMeMnxyAamsR26Q6bPjsMG4A0uhK4j8ekRNx
	z6EH60vzKx3vxXLAsA7FTryEYRgGvn+kKu5WZvkhar+dc+fLOx4+mrmKnzcfmE6nyle6tpPLcfO
	meegq7wAmN2Hr5dxztkM1EK4hRAKJDGpeMhEhwN
X-Received: by 2002:a05:690e:4090:b0:67c:1b09:b8a3 with SMTP id 956f58d0204a3-6802da9b8admr512719d50.28.1796778608928;
        Tue, 08 Dec 2026 17:10:08 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802c369eb4sm639855d50.1.2026.12.08.17.10.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:07 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:05 -0500
Message-ID: <db531879c2454759ae52016d6fc2476c279fc2e4.1796765403.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/4] memcg: uncharge kmem folios with
 __memcg_kmem_uncharge_page()
To: Johannes Weiner <hannes@cmpxchg.org>,
    Michal Hocko <mhocko@kernel.org>,
    Roman Gushchin <roman.gushchin@linux.dev>,
    Shakeel Butt <shakeel.butt@linux.dev>,
    Andrew Morton <akpm@linux-foundation.org>
Cc: Tejun Heo <tj@kernel.org>,
    =?utf-8?q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>,
    Muchun Song <muchun.song@linux.dev>,
    Harry Yoo <harry@kernel.org>,
    Shuah Khan <shuah@kernel.org>,
    Shuah Khan <skhan@linuxfoundation.org>,
    cgroups@vger.kernel.org,
    linux-mm@kvack.org,
    linux-kselftest@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    Joshua Hahn <joshua.hahnjy@gmail.com>,
    Vlastimil Babka <vbabka@kernel.org>,
    kernel-team@meta.com,
    sashiko-bot@kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

A kmem page that is freed with put_page(), such as a pipe buffer, is
uncharged by mem_cgroup_uncharge() in __folio_put().

uncharge_folio() has a branch of its own for such pages, and
uncharge_batch() then uncharges the page counters directly from the
current point to the root of the hierarchy, whereas other kmem pages are
uncharged through the (much more efficient) per-CPU charge stock. By
comparison in our case put_page() uncharges one folio at a time (so
there's nothing to batch), and tasks in the same cgroup unhelpfully
contend counters on each page being freed.

Let's improve this by handing kmem folios to
__memcg_kmem_uncharge_page() instead, as free_pages_prepare() does.

A couple of things worth noting:

1. These pages no longer count as cgroup v1 page events or call
   memcg1_oom_recover() when they are uncharged. But that said, no other
   kmem or slab uncharge does that anyway, so...
2. The root's counters are also no longer uncharged for a page whose
   objcg was reparented to the root, which is how every other kmem
   uncharge behaved previously anyway.

Here are numbers with gcc 16.2.1 on an i9-14900HX. In my tests I fill a
pipe with write() and emptying it with read() in a four level deep
cgroup (numbers in MiB/s):

                              before  after  root cgroup
    64K pipe, 1 task            8800   9526        11011
    1M pipe, 1 task             7052   7758         8527
    64K pipe, 4 tasks           5999   9597
    1M pipe, 4 tasks            4822   7426

Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 26 +++++++++++---------------
 1 file changed, 11 insertions(+), 15 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 3d040fea074a..b2bbc1c0fef8 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -5529,7 +5529,6 @@ struct uncharge_gather {
 	struct obj_cgroup *objcg;
 	unsigned long nr_memory;
 	unsigned long pgpgout;
-	unsigned long nr_kmem;
 };
 
 static inline void uncharge_gather_clear(struct uncharge_gather *ug)
@@ -5545,10 +5544,6 @@ static void uncharge_batch(const struct uncharge_gather *ug)
 	memcg = obj_cgroup_memcg(ug->objcg);
 	if (ug->nr_memory) {
 		memcg_uncharge(memcg, ug->nr_memory);
-		if (ug->nr_kmem) {
-			mod_memcg_state(memcg, MEMCG_KMEM, -ug->nr_kmem);
-			memcg1_account_kmem(memcg, -ug->nr_kmem);
-		}
 		memcg1_oom_recover(memcg);
 	}
 
@@ -5575,6 +5570,11 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 	if (!objcg)
 		return;
 
+	if (folio_memcg_kmem(folio)) {
+		__memcg_kmem_uncharge_page(&folio->page, folio_order(folio));
+		return;
+	}
+
 	if (ug->objcg != objcg) {
 		if (ug->objcg) {
 			uncharge_batch(ug);
@@ -5588,17 +5588,12 @@ static void uncharge_folio(struct folio *folio, struct uncharge_gather *ug)
 
 	nr_pages = folio_nr_pages(folio);
 
-	if (folio_memcg_kmem(folio)) {
+	/* LRU pages aren't accounted at the root level */
+	if (!obj_cgroup_is_root(objcg))
 		ug->nr_memory += nr_pages;
-		ug->nr_kmem += nr_pages;
-	} else {
-		/* LRU pages aren't accounted at the root level */
-		if (!obj_cgroup_is_root(objcg))
-			ug->nr_memory += nr_pages;
-		ug->pgpgout++;
+	ug->pgpgout++;
 
-		WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
-	}
+	WARN_ON_ONCE(folio_unqueue_deferred_split(folio));
 
 	folio->memcg_data = 0;
 	obj_cgroup_put(objcg);
@@ -5614,7 +5609,8 @@ void __mem_cgroup_uncharge(struct folio *folio)
 
 	uncharge_gather_clear(&ug);
 	uncharge_folio(folio, &ug);
-	uncharge_batch(&ug);
+	if (ug.objcg)
+		uncharge_batch(&ug);
 }
 
 void __mem_cgroup_uncharge_folios(struct folio_batch *folios)
-- 
2.56.1

