Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670312;
	b=2zQ19j7no4MBTS91wpQpTy+anB6hvbojDgXCa7396OzFPe4vOdcQ5s5vRxiJ01o1Xhcc
	 7doVmksPClgNFnkEZEeXtMmf2AmOHfCa7i5lOOPL9nDF6+v9swzFJKgSHVUl6N53mujEo
	 LVud/pM3CPAjIko2f65vpdnUqnujc0x5D+TC+1/cNIIW8c+XilIKoMF5yHxdYYt68wGlL
	 yA+1Oh2UaIDgWWgGIAaB/uepvOj6O/arLIXswVSN9Nbz4CBWJdIL0QzdVMxp/4MfJBH5Z
	 BsyzNxRTL9nz9kMiYmVPF+1za55b8tdGkT+jdUZ3ZMh/fsXQsJdOI04A+cvwrQ/Lk8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670312;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
	b=LI6BDG0G7dukyToXb4aWlXDFdjG6Gc/MR3KQHFuTFTzZ88FR2GMNxnr/zqpqN3dXFEki
	 dC9I6kdjxb9J5Hr6ynLPd2l/D/cOiakqkytHBhz+M/BqmMmSM5vdn8z/WXgUJtguJ3zf2
	 Nk2WwcpcoWnFhXhbdrmWskNsmVIzdDS0VPTb5L/OwYdzOz4FpxMUiapAZWXAjrcSKvhaR
	 6RYtYNhgLAHxlqGzqqNzprkmuAH6RPM3aQOBXMPB3yhnC/rey0mlThxLXyjOVBZ22F+xH
	 6Vrcc357QB7vKXxnu9/aHCEz29GPRfkkQoK6pxwyil1Abq+9f1qdDlFiYkaqA8fQJcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=POSYUtTi;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FDB7606A692
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FDB7606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=POSYUtTi
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b5981c4834so33108187b3.2
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:05:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670310; x=1797275110; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=POSYUtTi02YeaXHZPe/H2Oh3qBu0svIHWw0XAT9LrHPw495eD5bF4yXOWjCOzOFZvh
         JgAeMEqZS6rctZOjocKtsXPLZbp6gVqSWalQpoTLRhB2zQGVVQ6Xc5//QCTiQd0ntRxy
         9t9VwwU/QZsKoINvrzdAPxdEZF9fH/N3i6/pM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670310; x=1797275110;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHGobBwkpsmxJNM5hidRZT0nloV2TlwezucNFqXPno4=;
        b=acPj5UNEFu7FJz5BaIDhTrkP8Kh2F8w8mb7ZnQqB+rFrd7v5M6gTiIhMY4ZqQXuGdO
         1CgGEVPI2OROZiz35UXmXlP9YixFLeDHGwRhQ5dhIDkn8OP4gKyd5lUBJif4JQeDfs0h
         yIJF19R0qWdFsSmFBl/9+Bzc5mGwgBkzj+BiEpJ17DvCBsAp0bEq0/eNs+fAtpBcIzmT
         mTDXe01RBJD1IiDZOTbWKiYFZcMW9P6cArYn5gVu1tMgG+nBnx2X7NDIVsMu7CYu6hZa
         wpnPZ0EHkK309CEefXQ5anJhrh3iULVkVBXqVwqUigs/5caoautC1XzlFY/BvXIQZ/Cj
         Dezw==
X-Forwarded-Encrypted: i=1; AL+hErFXFhakpg4rChLrXy/8JHL1xxWQMTXCYjas64R8BMDDrylijC3YXg/geLHHkykV0mS10iSzmtuaox0pQoxUsL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLyUOaePPWFRGoNsUBGPEszrWxLjK2tskK1tgI69zJlpCQEXih
	SKaZUtpAX/MIjz9bPurR9FuPQedU/4ztyYh3fqsAztx68RcudXn5dExZzwFyKJO0DwM=
X-Gm-Gg: AZFdTZeyRbIYIsv+tx29hQT1Znq8NhbAoQikLpJusYstmRXgcL3N0q68r1NPnyHdMBY
	q1HDTKIaOjYLfI3kyno3X+pUNYN3kPRJvGatoj1EUBy3PvXkdvozyVY4OI2+8Fey091L4fSemmF
	U2jSRyMttTTGVJm7JaYLjDD1KSZNELaBraHXCQrly5lWuLhKE1/+ER7Q26Su4rAHheJ9YmRNNRf
	YdOx1kjfKCTW6f3WNC6Kk0cGOeOOg5AQxBLiXc8uZwHHKzYDRPU2ZlFdIXncYJ4R57qbhPA+YdW
	24Y5XxbDM7Dw3nQ7ILq7KfodSx57+qB8Hxq2uo69egMd4ienot8FsbRlbZtAMo1ZyrqXRfyduTD
	mrPVHrU08TZ2/r2J13uGcpS6JENkrG7fdHpKtWHuAxn5LyHYNr8vxflSpBzlX5G3I3KHzJqc0Hm
	ur/4Sn9WkevELOwCVhgvKsjrOXVlp5WxPC6SNg1+HZFBWJ3sIDkGPtiPwzb1Sq28JD7g1y0Sf1w
	ICoAkkzsxwqQAAvSZQstl2+wpSk+w2DzVbFn7T+WRMJ3Fcnw7OXFv34qH58s3sSnNhctgUkUFEO
	olDobsTA3MOHhjDfQXQkCbS6AcrIotPFaQ1pfOG6ozFm3ceXxhZU9cpavEQrPiMFBy8WWf87pV2
	rCjEh4lhoLwLqv2a6UswpgLdRQzBN7Jjw4g8hS0mm3c7a0+5q2X5iSuPYHCCVnFi509Wb/88NR8
	m4jHSmkHwqeMaQZWEhjb4t2bPGf/vGjHjoLTjccebQiEst5xtTyeUHQ1v2w5UQVzAhloPULwn3I
	dVp4fY7kTNHtI+cjgUlOP1Q4OYnf4VxiNrntv89XBAN
X-Received: by 2002:a05:690c:686:b0:8b5:ce8a:286b with SMTP id 00721157ae682-8b66063458cmr55060927b3.11.1796670310423;
        Mon, 07 Dec 2026 11:05:10 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66042fb79sm49269497b3.4.2026.12.07.11.05.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:09 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:08 -0800
Message-ID: <0e52b84e08a4691c9512e09cc0cede1b06484731.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/4] memcg: uncharge kmem folios with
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
    kernel-team@meta.com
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

