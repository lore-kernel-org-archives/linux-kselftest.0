Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796852431;
	b=MuIl29KWJgt1CwrW57hGw72hleF0mM7sKPqQMz9NYP1Vl3oFGdCMw1gjUyGn5wTb3LS9
	 t9/jNdlBuDJE4yt7f6K61sjmx+dxp8lLj+pBE1MJNA5hSAT9qmQTmYRYJhrQvoBjJRuqW
	 2/fbSxDUN5adf8iEr6ymfr+1pfB28vXmCe1h8aksjdVfQdnSROCGUQUaTkJywRa1Z+l2k
	 5327CF9TWhafNMK99Tiwf0omsKps7H3jXfptyeOaapFsTv+zX71gJT/jbtIYA/k+iiaRQ
	 he4pzuRktynwQFnFtR4FvEDtmIKK4lY/jXXT2rY5QAI+8YTVQxF5bHecHDpRZNoyAow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796852431;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=jbCVA105WcY0lHQIWaZ577P728x4aim9Acz8/eN3Sjc=;
	b=hyXBUlw7aYjRMuMKPg7phguLXb3gqTaUdKNVNujbVT5jW3krGtyrwRgP/KZ9/vy+jMFM
	 J4ARu/DNSphe4oVP18V2nM1WCrDn7ot5ixOM+uE1Mimjo2hnesQ75hDdFGaWZDQjRUlFq
	 Ua3qQhgROfBo7qj3ir38c9F3FIflePIXGCzda6IUgKPIx0Z3F3PsBRIh9YYJtrYlA9EVR
	 R8oa5E3YPn5abzp5LofBJKNmPnQqpjIzhX9VI9+EyO2mrsV15jqw6PIS0R3ulF4gxnc/a
	 /7QN4ztTAyIW7+A43ivdo8uoyDb/wiDyEfWmCwwbT4SGPv5WiEMpWG/DNxT+8eEVsGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzKKwzEH;
	arc=none smtp.remote-ip=91.218.175.156
Received: from mta0.migadu.com (out-156.mta0.migadu.com [91.218.175.156])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FF24606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 21:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FF24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=bzKKwzEH
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=yWj7G276clce/CGQqf173UEFVGyzA0qGmrd1ZoeIHKE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796852428; v=1; x=1797457228;
 b=bzKKwzEHNIQyKMGo+krGSlSH4gCjzxx6eCqcLPlFRvHVm8ypBwRuVRDgly/X+yjBnbkdYlmZ
 OpjJlbiD88qA2dLlZC7wvVRj2wmQHna6+KhMOBnu78XMS6thdddITNY86U6ePSvcR2kWM9nHio5
 c2X3MbU2pbX/ZZYzbhwjGCSw=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b78676df26992601;
	Wed, 09 Dec 2026 21:40:25 +0000
X-Mizu-Trace-ID: b78676df26992601
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:40:21 -0800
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
Subject: Re: [PATCH v2 4/4] memcg: charge kmem pages through the objcg stock
Message-ID: <axnKrYbwepLo-cVT@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>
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
In-Reply-To: <615d0ab8e0c059511a173a73d7dccfd66dd7eb89.1796765404.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:08PM -0500, Chris Down wrote:
> On every call __memcg_kmem_charge_page() and
> __memcg_kmem_uncharge_page() need to inspect the objcg's memcg, take a
> reference on it, go through the charge stock, and update MEMCG_KMEM and
> the rstat bookkeeping that goes with it.
> 
> Now that the objcg stock can hold whole pages, let's charge and uncharge
> a kmem page as an object of PAGE_SIZE << order bytes instead. That way a
> freed page leaves its charge in the stock for the next page to pick up
> without having to do any memcg lookups or twiddling.
> 
> When more pages are allocated or freed in a row than the stock holds,
> the rest go to the memcg as before, except that the uncharges are now
> batched.
> 
> A slot that goes over its limit is trimmed to OBJ_STOCK_PAGES_LOW pages,
> so an allocation of more pages than that would usually miss the stock
> and go to the memcg anyway. Let's keep charging and uncharging those
> directly.
> 
> In the same setup as in the previous two patches, in ns per page:
> 
>                                        before  after  unaccounted
>     alloc_pages() and __free_pages()      117     78           60
>     16 pages allocated, then freed        110     72
>     256 pages allocated, then freed       109     97           58
> 
> The 64K pipe test with one task also goes from 9686 to 10583 MiB/s with
> this patch.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
