Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778607;
	b=XApeuR16T5MYbJs36pCK9g64Bt68xcrN3BRvngR0jUJxZxwtxIvWF9WhvAxlTFAvd3kh
	 YzdryKCfSB64SBavxk6mX219y+Cn68WA2t8LhPj0Kzq4X7y69qTLqeY+j9O0ON7rlVeEf
	 amyzmbAX14yIoK0wktYy0Ec8vlw524vtVoRp8Jh3fnoPalVh52CN/EZ3iXh/Tp4kt68Wc
	 ED4DQnZ5GmtzpAPgJIXVnj2JlZmDeqLcjY9sAImgqKce5c0rVMcE5Gf+n/OAFkjQPoT8V
	 wcvkzK/pWTCSZpmOKInF1ITUppwY2x9GJ9av/PoIR4ENITMAH+7fXXjTdtLYmM038YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
	b=fzGBj+mGoS1vHSOKPSnwuFivO5H8LyDU01wM30RwaI0OCPjC7FGXrU4ScW6mJ1+pVkYz
	 K8aigEd4uE8GXpdgLivwHTSt1MiIwPty+CRaBUcBoOIHxgUdjXSVSEc3SC2CSWgpvGCN5
	 jK2XMA6uiFgT3lQFMLVO3kdzlo8H/jPwqbYY53Yern24jxXBLit67I9fpuJiSXcSaO+wQ
	 yjQLgHl6xxtTKIH4Se/ntySW3EycFw81mhuL8+RgD9HQD7+MMpUCozqyQIr3+U5G8DFqQ
	 sDQRXv4SATp1TfPDVgqo8Rr5vqZGVnZA9t3aNJLz9aMbO+iNB9L5MmEwFgxoDUKjtxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd;
	arc=none smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD170606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 01:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD170606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Hj2iijDd
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b5981c4834so2163137b3.2
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 17:10:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796778605; x=1797383405; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=Hj2iijDdJBHtkTnEhds86i+4w5imJAXpczwWEwGOi6UuE3mONLhPYFxnEFyaZhGspq
         YbDbHwwKKli45mVZJIa8+HV3f3pYq3A2kWoZAwBkxk2gWWmZwCgcJwA+S903ohtMuJEC
         XYW4/m5v3AvwT1OupKM02BrGmMEIJxXllklHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778605; x=1797383405;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbPfadtL8+Q61psWemKUvSGgT7T5hioRgORmtbjpH1o=;
        b=sTqBMVEA+57RwG08gvPkHkHY8XXc5nSG3/tbWrehUyCZ3BIqUFM79fsFWVly97/BF4
         cYqhNkCdsuMmlZBUaXyiMS2xpxPYsWrBa0v1hJMhtMmr9e3YbWpKss47nWqXlSvmH9VX
         0rqc9U3iYUv/U7KhDSsRadu5ZLbu7VCXoIiPxdgouXM8ImL1EwWnnQV3Lj3Q85cNHWss
         ygBvmMpQs9U2QlDoOjf3D8gS1wQFIO+JXbSPlCD0SKOLYekqj85Fj2dQrc+K8Jp8twW2
         CKVcrWZcnsIrNMlBqPCHHcVPALyviHTSbi0F/NgsWlgZvWpYsoQlOophqzFY6ovcYNmT
         BVew==
X-Forwarded-Encrypted: i=1; AL+hErHwyntvHf1ZZxQ+2QGgjC4Yeosew55EgOB73mP6Xx9I/voYGf8VW6c/AnVw2JyDRcksHy9ku55MOg4LsNf+eVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEutS3oM91gFLeb54f0DN3B+6h2GfYdyD1rM6a0UawL5qw7tgbu
	JEO9rhMTSyRorRZSJ+S68wqOOjdLl2lljI9hXRG0sRkh3zrWPw8vf2M1Z28iaUz45pQ=
X-Gm-Gg: AZFdTZf4cnaABo45t+oeHuANAtDLW2V1Wg9cJV6L7Id3/lM2SjuAKbEU/J+ci8uk1N1
	AfoZ42casF2a77FwBDGtunZ1AuGQh+uHxZDEB+4kBclKOgkfEdf1kjucwhyhy7tOlPffdvIL4eL
	nC48sa2PKbL6VMdojZ8q3sFs5iLFVoNJmOJDMDCB9Wwa09Y0xgFKPsqYcBqST8mOpp8mOMZSShX
	BsPcEeIFLSphbN2ZAoBuTkiRjAMgIC62V45OcuZTbk9IpswqutkhoXzeF1cX/xDJ+kKvLhJBeNP
	C53rLsBAZXy7aZEcxRPwrejilA9xzQvor/t1N5GPhlcyi/gTNnLS1Fvfrkb6ENTDI4rhF3dk9Px
	j0XZONcno2pP1bQV+8RIaEvOT1n2BfvY/n1bx1r5fDRUMPxQXdCsmTjEOClJGGyMqyk0vjAjJaY
	nxh+JdOwYkV3pLLSeFNpBYdl+Im0w0QtxpWWTrJ7dh8q7xbGiGY0s6l0CIEgpEPae+qc0/01gXM
	qv2NvB72j2aPARPypDz9Debr8bL6YV64FBAZH5RLSCu3yw2xrqIs1HYDmimVvlk7tHPMLhKayjx
	ybPTq0QDpVMv45XTSWqAKAtsDN1Bj8HyMR/Dbs41srUvkOPZkzLS9Awq7zFZOLRDNzNg4NM5YIf
	IrOPCkvCYdMaJ6dOjurvwa/t89DKdBmB1W/2EuEepi9KU/YzgnGkDINMieWcfdBwzH06Vr7liKD
	cG/PXlF43NuG3CQo8z0VnOrmsuTyRW4r/NSlKy1HY2P3yEEC5j4cSSaek+1PPRTGn/IEZWoIdC8
	jX5ikXkK/FucO6MugI=
X-Received: by 2002:a05:690c:c511:b0:8ac:cbaa:1704 with SMTP id 00721157ae682-8b735a75044mr5938267b3.25.1796778605574;
        Tue, 08 Dec 2026 17:10:05 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b73681ae13sm3572947b3.43.2026.12.08.17.10.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:10:04 -0800 (PST)
Date: Tue, 08 Dec 2026 20:10:02 -0500
Message-ID: <cover.1796765403.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/4] memcg: speed up memcg_kmem_charge_page() and friends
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

I have been thinking about adding charging to copy_splice_read() path and
found it's quite expensive, perhaps prohibitively so right now. For
example, in a cgroup four levels deep, allocating a page with
GFP_KERNEL_ACCOUNT and freeing it again takes around 112 ns, but one
without accounting takes 60 ns. Tasks that share a cgroup also contend on
its page counters whenever they free pipe buffers or other kmem pages with
put_page().

One issue is that a kmem folio that is freed with put_page() is uncharged
straight from the page counters, without going through either per-CPU
stock. The other kmem page charges and uncharges go to the memcg for every
page, because the objcg stock can't hold a whole page. And the objcg stock
hands back anything over a page, so a kmalloc() and kfree() pair that
straddles a page boundary charges and uncharges a page every time.

Patch 2 uncharges kmem folios with __memcg_kmem_uncharge_page() like any
other kmem page. Patch 3 lets each slot of the objcg stock hold up to 32
whole pages. Patch 4 then charges and uncharges kmem pages through the
objcg stock, so that a page that is freed leaves its charge there for
the next one that is allocated. Patch 1 is for test_kmem, which looks at
memory.current before the cgroups it removed have gone offline. It
already fails now and then because of that, and would fail more often
with the other patches.

So what's the catch? There is a small one, in that up to 32 pages in each
of a CPU's 5 slots stay charged and counted as kernel memory after they are
freed, the slot is reused, or the stocks are drained. Patch 2 also changes
what cgroup v1 sees when these pages are uncharged in a minor way.

With gcc 16.2.1 on an i9-14900HX with 4 levels of cgroups I measured the
following pipe throughput in MiB/s for each task:

                                        before   after  not charged
    alloc_pages() and __free_pages()    112 ns   78 ns        60 ns
    64K pipe, 1 task                      8800   10583        11011
    64K pipe, 4 tasks                     5999   10381
    1M pipe, 1 task                       7052    7832         8527
    1M pipe, 4 tasks                      4822    7511

With a test patch on top that makes copy_splice_read() allocate its pages
with __GFP_ACCOUNT, splicing /dev/zero through a 64K pipe goes from 15018
to 23086 MiB/s (for comparison, the root cgroup does 25268 MiB/s), and from
7198 to 22261 MiB/s for each of 4 simultaneous tasks.

Joshua's page_counter stock series [0] changes
obj_cgroup_uncharge_pages() and drain_all_stock() as well. Patch 6 there
has a comment as context that patch 3 here rewords, which is the only
conflict between the two. They build together, but I haven't measured
them together.

v2:

- Charge and uncharge pages above order 4 directly, as before (Sashiko)
- Drop the noinline from obj_cgroup_uncharge_pages() now we have more
  callers so GCC leaves it alone (sigh...)

v1: https://lore.kernel.org/r/cover.1796670031.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261207141943.3506310-1-joshua.hahnjy@gmail.com

Chris Down (4):
  selftests/cgroup: wait for removed cgroups in test_kmem_memcg_deletion
  memcg: uncharge kmem folios with __memcg_kmem_uncharge_page()
  memcg: cache whole pages in the per-CPU objcg stock
  memcg: charge kmem pages through the objcg stock

 mm/memcontrol.c                            | 139 ++++++++++++---------
 tools/testing/selftests/cgroup/test_kmem.c |  44 ++++---
 2 files changed, 108 insertions(+), 75 deletions(-)


base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
-- 
2.56.1

