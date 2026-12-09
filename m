Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850675;
	b=YYwQ/2MRuAU4cAK2S/1tUPuCVdtGpjYodrZxDEaMitqR/E0VPTXKzRG0UdBU+wIs4R6w
	 +7YmLmMVGERtdQVnZQ2JHK71uyFYQjIdrYjGOCwdIcltF0UCvFZtdThgfGuN7NRjZsGS7
	 Y+2oDs9ubnir3IU8863tXn8XcEb0YXDmWDp2+4YDAM8a+YkM5eiP1Zqc3l2DDnNe4/Zwr
	 A5Ac3vFtuVSr4kKOr1PeaVIdpxiC4F2nTcGPFqIQOcLfpmGz+R+VGE4eAhI/Qtw2raFKz
	 zx1+bgMOxdZXHcBxI7LwWsfw0xf+crorZyoh2xzA9uCQV/LCPXEj/HIEfDjsHuhPPpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850675;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=KVwJO7Op+IFl29qKM3NiiBjvdV9IimjDl7c+x/1FfME=;
	b=ZCF6iGDPO8bkKBOH/WoIwrY44sxz07ufZA0aZtl7H3O5vreJHOqAadYAIjbNTtUXc//m
	 i0JApbPJhchikCFZVw1BqBW269MWnl21V3cpHFd/yR2r1YFzt78JmX8JScfz9AYCT831f
	 Ohs0+lQa0SzknPgClC/vCW11De/dMOMja7qlQvMQ/DhXCSCQo1w4qjpHaaOBSHxA1KxK6
	 s+N25AIyYlb/OB2RV0yZ1wR4GLBD8Ye8e1QqzSel57fFMcN0sf5lMEB3zH4LfC+ho5BWa
	 WlfET6/44zyDujd2T9hU4K6hrs6IexkIqa3tSZJZcgOzl+nS3jx9PDqmdEc/ItsQOEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rSUM2def;
	arc=none smtp.remote-ip=91.218.175.184
Received: from mta0.migadu.com (out-184.mta0.migadu.com [91.218.175.184])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E28606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 21:11:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9E28606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rSUM2def
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QPx22bd7XM+qJGefiP/5meCKRH5+P0lt3wVb8LfBCyE=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796850672; v=1; x=1797455472;
 b=rSUM2defqeDPPgKPRdhJVdtSbJeqQEJjdmcC5PAXvmcYDTaodlW7SHG40wqxokjLNXVBZ5CN
 WhsqiKnJrOFiueHbbsCA69Mz1XwlX8ncF85dr7jPM4m/omYB+2I8w9sBzPVRZ8BtprGd+IGbK57
 Q1HCXA56qHIW6syvuwMX2j04=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7efdf83f7b6abe0b;
	Wed, 09 Dec 2026 21:11:10 +0000
X-Mizu-Trace-ID: 7efdf83f7b6abe0b
X-Migadu-Flow: FLOW_OUT
Date: Wed, 9 Dec 2026 13:11:07 -0800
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
Subject: Re: [PATCH v2 3/4] memcg: cache whole pages in the per-CPU objcg
 stock
Message-ID: <axnD0aX7cuRJVeVG@linux.dev>
References: <cover.1796765403.git.chris@chrisdown.name>
 <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>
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
In-Reply-To: <070c84d893a085c73515f258fc8db1bad04be3b7.1796765404.git.chris@chrisdown.name>

On Tue, Dec 08, 2026 at 08:10:07PM -0500, Chris Down wrote:
> The per-CPU objcg stock holds less than a page of charge per slot. When
> a slot is short, kmalloc() charges a page and leaves the unused charge
> in the slot, and kfree() can then push it over the limit and uncharge
> the page again. A loop can therefore unfortunately hit both slow paths
> on every iteration. The same limit also unfortunately makes whole kmem
> page charges bypass the stock.
> 
> To improve this, let's let slots keep whole pages and drop
> allow_uncharge, and trim to 16 pages when a slot goes over 32. That
> would constitute half the charge stock's per-slot limit, and be enough
> to cycle all 16 pages of a default pipe through one slot once the next
> patch uses the stock for kmem pages. Cached pages then stay charged and
> count towards MEMCG_KMEM.
> 
> Offlining a memcg reparents its objcgs before draining the stocks, so
> obj_cgroup_memcg() returns the parent by then and the descendant check
> in the drain scan never selects their slots. Let's have the drain scan
> also flush slots with whole pages on dying objcgs, so the offline drain
> releases pages cached before offlining. __refill_obj_stock() checks
> percpu_ref_is_dying() under the stock lock and uncharges whole pages for
> dying objcgs, so a refill after the drain does not leave pages charged
> to the parent.
> 
> The drain scan runs without the stock lock. If a refill sees the objcg
> as live before offlining kills its percpu ref, the scan can then pass
> that CPU before the refill updates nr_pages[]. This can leave up to 32
> pages per slot charged to the parent until a later drain picks them up
> through the same dying check.
> 
> In the same setup as in the previous patch, kmalloc() and kfree() pairs
> take the following times in ns:
> 
>                                              before   after
>     2048 bytes, straddling a page             82-98   40-44
>     2048 bytes, other runs                    40-47   40-44
>     256 bytes, not straddling                  40.8    40.9
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>

Acked-by: Shakeel Butt <shakeel.butt@linux.dev>
