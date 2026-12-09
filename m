Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778613;
	b=sJm1QWbK/53KmvZrbLmfEXjrbaPIvborO308wDEHaRSw7sDEiU2X1NPb6bjPyPW2uwKV
	 MMG3GaqIqSis6NZhMcCYd4+/GmvCDfa/xT5DWTOqbhWGVHCJTQQ6sSeh5tymEiVaJ6GA5
	 eOQHYVqcu7JWiuNM+T2RJg9zuzzrTgX23BDtd+dDs228dZLv9oKppzLlJRDTDLKSbAsnY
	 MbL/xDf9vT2Pvb5LsfiLHy2LgYoP+yPj/aZPMHzEH5Y12jNmQlqMDWuXUWEmbt3G45PRp
	 ST/D59AD7/NnW3fFMR7Rk/rQgkg2MjESFjDYF5FMSbPDX3J8TniBnwPytRPBDJsBN7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
	b=NaIaamYFdvy3ZeunSR01ThMq+6VJ5lQ+b/sAwBg/qnNefcCDMNwWnv45T0vpkCf30jMX
	 FEpOhNY3piZ3S1fUjjFHNfynIOqbKennD2IaibqTGJ45zVFSlc6Oey3qqEOEC3k3PH3AF
	 SoUA1LJz6r12Poxr6yKs4J+YuLVVbP/k9/Dxk71F5KQK5AI+CH4GKBqnf8KyYDbAWB3R+
	 /0TZwrrgHW1Mef1VdzYCjS1NPvFtgh2NoYisvNJoTBoDAziE1oQ7K+JZLehxpp3b3uHJF
	 obczv2gWmCHZvUuRD+8OxH1Bgz/98Nf2A+kSic3RJjZ4nUBJ7MD9xl64fTc/XY8eJBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E032606A68C
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:10:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E032606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=XJIIEf4N
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4d543b6b6so3045697b3.3
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:10:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778612; x=1797383412; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=XJIIEf4NkKMETmdREVIs1/UQwXlAVhTk9ZDdZy8662fj6TH99PXcPRH0LUwbYj6Ld+
         o3F0zQ2SkpGk/2FU3wJcWecZfFEhOo7f3/pTTPZglU7V8Zzk6axWeZMTAYlxhiVvJwBQ
         rcv2rniDda9yMIa1AYq+GWAdECYZqGYV1GCuA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778612; x=1797383412;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3dIhFctmueccqsl3IiDlvKvWc2rOflsJ6QeIR5SQvXE=;
        b=rQ9JhFyuqx6Qzjy0eF95zsqpxYwaklOwrDooF1gjo9JsNVuBh1vDxCMm3UKpKzTJQ4
         KK0zLApKwHbiGvsbO/Jvmb4zqO8A3f8CVMZX05EdAFu7T314fVKmfDEeiOxpvSMEdycW
         EiEZKn+SEWc9wFuFXOM2y1W6npLFDzNRhzi87yR7uxllaLo2c+ZhC0eCaat0tyDt/rrm
         AhYTuqBPlT/CaeSBVC1lG7VOcnc6jbwjDhEY7KdfOEfx+ZGUgqKOHF15af7PsWOsEqrS
         YnMHQw1eqxyZLuHHCQOGTrjnfst3aeYdjZvpAOG2QvphOY6hzLihPEV9WU+2cZnAjiZx
         GyPg==
X-Forwarded-Encrypted: i=1; AL+hErETvrI+DxWgTKogST+LP8pu0M9rxcYyAd4qQdJx/BE9eqWejw9pYpXvKCLqxrrF1pv9J/H3MS9WuTlcpgBiJPE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHF9S455iSYsLIt+W6sKKazKIKAI2rh4GxgHuSIXkCkRlsGMH/v
	tsNPqe0qWsrx9ahkSx0vUdzoIL4fvY02txMYZ6isy/rQ4Q5lisLzAO4dyUlyw26pGPY=
X-Gm-Gg: AZFdTZeoPe5EPvyV7TkFX7DmR4A1y7cE07aNWjqhj9RaErzSyuRFDevqQM2N5TjgsWB
	lXKbocdkMMVhiq6eDc/Blm8CgRbX0RGtcetyv5N1schWWkxouokL23y5qJzf8vAmLAI1tHc6yPj
	Hb7KYnOvh2v9Rq6Y7jxMnvpzL4rKCJrFwUMYW5dOmo3xkT2Qq00Y3JuDSET7HTRlqDcQZ4amOyj
	JR5Y4OyUNRL+ON9flOMDklvHOv82uT9sYAQJ9AEbOcnLaUQB8PACbCC/i44KXBrMUb0b2R7ypY0
	Dw+Di52VvpmjeT1lZKYjzmZkHH1cTEuU2ScsgqLw6hxLrLtZaHFHGq0nYIy31YkVZLTOz5rZ0JR
	0n2veDC5cT00/eDDMCXHo6zBtZgqL7I/3BoWtGL4gIrjMPvlM2mjZcoU/m29vDjgyLDHUVKSrcs
	GBdrRp2MkPxQKa93H/STUj6WM3HLqhD6s5IMlTzJhfafPtpx7x7s4lzGh8BymFkPtnGEpLvZK+E
	XPIsOAK67M4gy/RRmvBqHUX5a5PDshwFazW0HHbWxGuzmvecBJZtzoqAgOJhN9ej4yQFAJAcBD4
	WIr9fq6m43TZ8bJ1AENgaWy5kG6Mc3EntP+Ont4ULc5c0vJZE8ogDZwNWogsBwtwVFEn7HoB6XC
	pOu4fEQyhl4ML1tOynssCMJ93Dbk+Sh2JTi729Wic3RFUL1ufoEnM/FKb6Ln7tma+aDu/t63NsW
	9Faq0D40xoplaWoRBoI4Bjil3Y4tq2NqeZCWqZV8WB4VWMP0UGZEoIqjh5jqh0Bz2TD1i6CqHzY
	3lhqHsFQA2Lg0wvZ5I=
X-Received: by 2002:a05:690c:c50d:b0:8b3:7782:675f with SMTP id 00721157ae682-8b735b2d971mr3917657b3.66.1796778611592;
        Tue, 08 Dec 2026 17:10:11 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73664d40esm3556867b3.7.2026.12.08.17.10.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:10 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:08 -0500
Message-ID: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
In-Reply-To: <cover.1796765403.git.chris@chrisdown.name>
References: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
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

A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
so an allocation of more pages than that would usually miss the stock
and go to the memcg anyway. Let's keep charging and uncharging those
directly.

In the same setup as in the previous two patches, in ns per page:

                                       before  after  unaccounted
    alloc_pages() and __free_pages()      117     78           60
    16 pages allocated, then freed        110     72
    256 pages allocated, then freed       109     97           58

The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
this patch.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/memcontrol.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index 770153e99a48..ea34eecfb055 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -3343,12 +3343,16 @@ static void page_set_objcg(struct page *page, const struct obj_cgroup *objcg)
  */
 int __memcg_kmem_charge_page(struct page *page, gfp_t gfp, int order)
 {
+	unsigned int nr_pages = 1 << order;
 	struct obj_cgroup *objcg;
 	int ret = 0;
 
 	objcg = current_obj_cgroup();
 	if (objcg && !obj_cgroup_is_root(objcg)) {
-		ret = obj_cgroup_charge_pages(objcg, gfp, 1 << order);
+		if (nr_pages > OBJ_STOCK_PAGES_LOW)
+			ret = obj_cgroup_charge_pages(objcg, gfp, nr_pages);
+		else
+			ret = obj_cgroup_charge(objcg, gfp, PAGE_SIZE << order);
 		if (!ret) {
 			obj_cgroup_get(objcg);
 			page_set_objcg(page, objcg);
@@ -3371,7 +3375,10 @@ void __memcg_kmem_uncharge_page(struct page *page, int order)
 	if (!objcg)
 		return;
 
-	obj_cgroup_uncharge_pages(objcg, nr_pages);
+	if (nr_pages > OBJ_STOCK_PAGES_LOW)
+		obj_cgroup_uncharge_pages(objcg, nr_pages);
+	else
+		obj_cgroup_uncharge(objcg, PAGE_SIZE << order);
 	page->memcg_data = 0;
 	obj_cgroup_put(objcg);
 }
-- 
2.56.1

