Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670314;
	b=A4fj1ePrJ+MR4BA3acvTj4eomFy8Go7LKxqLYPp5O93mUngdG3F+MW8n+Ih5qem+Jlqi
	 X76lFYpM+uQKMZCmESC/cTGvIT7KxRt5fTfeTE/yFfwh+r+wgYKutHxYE2zgF/Mdd/KNc
	 IN01hLVR1SRNx0kqssmLUDgtkAruHBkFcVmAsq4zISgXoKZMk8ioFtipmBf21aZTsEOcZ
	 rYdg4C4JvSGN3gbSWYh3v40bpNpdaX0p2n8wrGQaI6y4kifYK/20bzsjtkIQtC7DVMciR
	 Xi780Cgn1rcUaiorcF5mGa+KWvFRxJxA9OV52SZuDN2BZfRfSBVUjl1ME+kaBjzj6BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670314;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
	b=nGd6Feet3hf1qv1PSWLwZ666hQqlaHoCpcSKkxapWy1AwLVdN6tNIuEG5OXhjzSyQYGJ
	 DkueVdUQvuLrva0Ui9kAN+4q0J3vklpppx1O9+/GDM1gDNwj4f561fvEhjsWYAyRfhQsi
	 XKtsNGxxpRXMCy+4EzX2XVKgcKRZeGlKC4Xnqf0XdzcsYpke/0lDx2FnXhCxTH7Zm3+Y1
	 ysLKSnE7HRRO4vKZVqfQtMcM7AJKV7LPyTpCjdSpBKXc7qg63mdEkAvvfvTng0h6iQFRm
	 e0svMaveVSrgt+QK8GfZj2wGCAmWPu1vP2v5bks9COpdgDHXePUdmrNvgCl11AaE/+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 951A0606A695
	for <linux-kselftest@vger.kernel.org>; Mon,  7 Dec 2026 19:05:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951A0606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=raT8T+p3
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-67db763cec7so3229053d50.1
        for <linux-kselftest@vger.kernel.org>; Mon, 07 Dec 2026 11:05:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796670313; x=1797275113; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=raT8T+p36OxjPZDy2P07EP6cGUktT3i76EcA5haXs4wfHPwdjOvJOxp9tSrzwA5orH
         JbLpvHVo4Q7zbT5j1IBaMIYKM30+5q/2yYcjfVSIDD+xyIZ7iS+53XiqxUhnNlhUDcWX
         mp4sKK/4e/upqz8pcNaeRiwe8ykMk08Yg6pQU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796670313; x=1797275113;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2WDi9urVgHWp8Udw8lz+63zMK/Q+qI+D8R91+NNgTmE=;
        b=r+vf1Iw5W4NDX6U99FUvp0uswHn/nqMU4fWFPLZwrGix806Qna6rOVmuCLKDZ+eSfL
         seuVS9U8VGTmtpgD9RMhFzmeN0H5ws192QJ1zwfCvArGorcX7oKVi54RORZKwc3gAXiH
         o3k+hSyjwMdh/xGnL73XlHTb8VGeTlHVJCv0m57bITlZZaJUzr8cIp/9DHoh9zBXgRkA
         EJLEd90rQgPVV2AA6WMe7vIa/S9p0wZ8YGMAexfQoUKWZT+HQdefbtMBb7XvUkZC5EOB
         MEJwznJYvx/UZS5XksQ/zKlO0gMriQV5aCOHhp3SZiaEy3JAnTNA0xDCF463Ici7X9AI
         cG6Q==
X-Forwarded-Encrypted: i=1; AL+hErHDFrTlaTA1uGqicdqXowvB6VmH9+xFkgEVhM61wKwbZ4TpaP2CI8Cv8aB325ScW4Qfp6BYOMGwjqOyJkbpJdk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4yEjFNrJe+ap/YpwzLHxePVBXko92MPq1Kg7juztoyWkYSMXo
	W+Tn+fFBnD8/djE+hthJ4LUhqdosLZg7qPDL6geC7leshop9SDfGdfedSPFWpDj5UmM=
X-Gm-Gg: AZFdTZepsdMlxVMhFt2mO13oi0EPY2/MqPdmJe1VRkqNBZGZEeykHhdRY/FW+rMRLUP
	dk813MYOEDRDqXMpp5bZPUGqtnBMH4lFOzT6rlyc4ENR2wjbB5ZkqUPnNDl8HdY3yfcQiWf15Ym
	emu96gogQdYTFR2gilyEFfsnrwYXtqv09ZpRqXATGCUjY1y47jgqNNEhxIhFm3DWtmpOSeJDw+x
	Rq+l+ftaZWxq/GrjZPoQPL9FOKd29YZlCMyHhFjdMycdaoZMxGk4aeqhEqbTg3ivE+oD0YxlXIG
	fmMKSbmsVciyZlTtUmbrzDEyqG+lY3JLlf2sIS/nEI8/KyCefXmMyT36VZlOb4udU++Jw1O0Wyi
	NnLNZSm1SeSkl+7fQM1kRrBisVCmAgXLztb9dUAyP92j3HHwY7I+X0Qb1N6RysPjqWsSykqKHDc
	rI802fOY0BLOrkJuJycbxmBIphJy8jNYreP6I5LIsfFCV+izSN614Mhx4gX7wDDLrL8tJRW40QF
	poKonsjD4d/xA86WumrrDkxOEVCMIz4h4OW/sl1won9zykB1D2UB/Xsd7u66fEHjFhAUcBvGv2b
	mgJzYYB4QkCG6Mnxsq70Or9ij35nTima4M7c8GwLBuN3l21TwcQMiCjONwAYc5D60/JkOKxZGJE
	s2uWkLIi8m9x12mGhWSS54afNUrTzU6mDL9tWu/cYe+mViWgGowZW8fgXgJNIXMGbOv7pw9Rx4F
	iwgROiWI8K4RYEgdIfs0Ny0X/QNSYqjPPQgTQ/3Bf8A+u5PG0Q4Ttn9UQYSTec4pf1bmzUx+MZm
	cCqJRK6o9ABdtF8rYSVdvs=
X-Received: by 2002:a05:690e:c85:b0:67b:f3b8:aef2 with SMTP id 956f58d0204a3-67f72437888mr4369592d50.25.1796670313329;
        Mon, 07 Dec 2026 11:05:13 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd0779asm4651011d50.13.2026.12.07.11.05.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:05:12 -0800 (PST)
Date: Mon, 07 Dec 2026 11:05:11 -0800
Message-ID: <2788e8100836344fe8609e7b2934fdadeba496e2.1796670031.git.chris@chrisdown.name>
In-Reply-To: <cover.1796670031.git.chris@chrisdown.name>
References: <cover.1796670031.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 4/4] memcg: charge kmem pages through the objcg stock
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

On every call __memcg_kmem_charge_page() and
__memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
reference on it, go through the charge stock, and update MEMCG_KMEM and
the rstat bookkeeping that goes with it.

Now that the objcg stock can hold whole pages, let's charge and uncharge
a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
freed page leaves its charge in the stock for the next page to pick up
without having to do any memcg lookups or twiddling.

When more pages are allocated or freed in a row than the stock holds,
the rest go to the memcg as before, except that the uncharges are now
batched.

Doing that then leaves obj_cgroup_uncharge_pages() having
__refill_obj_stock() as its only caller. gcc then unhelpfully inlines it
there, which made kmalloc() and kfree() pairs 1 to 2 ns slower, so let's
also mark it noinline.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index fb766ef066e4..d47c1d98282e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3273,8 +3273,8 @@ static inline void account_kmem_nmi_safe(struct mem_cgroup *memcg, int val)
  * @objcg: object cgroup to uncharge
  * @nr_pages: number of pages to uncharge
  */
-static void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
-				      unsigned int nr_pages)
+static noinline void obj_cgroup_uncharge_pages(struct obj_cgroup *objcg,
+					       unsigned int nr_pages)
 {
 	struct mem_cgroup *memcg;
 
@@ -3348,7 +3348,7 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3366,12 +3366,11 @@ int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 void __memcg_kmem_uncharge_page(struct page *page, int order)
 {
 	struct obj_cgroup *objcg = page_objcg(page);
-	unsigned int nr_pages = 1 << order;
 
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

