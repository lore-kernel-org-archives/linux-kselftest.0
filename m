Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511563;
	b=lu+qBZ1v9RnjGW2q3d2ANUC4eAFlzBuFiPwAKrkG34r0KYG0XRoN2u545bDJ+hKeNZqg
	 PmrswV/P+QxheFEMc8frqjUfHYS4eI1RecOyVfPAGr43cEFVkuSE1ZBab/DnhwzfjY56I
	 ykyx2TvpkjN9Jhc/7n5y/Zh7vU2dpw1SW7T3NtL3KsdPgonh1z9ASAZc3DeARAB8ZzDFs
	 UaEBeEmulQ+WiIynutcYiO32Y0PRnEWBGvinO08lqJMferfTHj1+NuXeSBHHyw3LOb4GN
	 rP3DH+90ukqtCB0+OfZGzIwezq85Xp0ChC9AARRy4JvBV/QC11FYEQ32uy897Kqv4ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
	b=IUUdPfolloJbPgwv8iNVEZ9p/nsgxjw3uGZOm12JFjmGRLrTQ6CA/4E/+Y0dGj1+4JFS
	 ipLmQ/pSzmTEZ5OtDgsVoTwJDm3f+u+FDurleazA0X2t+nRL1ccM2VSPm3aDC2wJc+RzY
	 9e2wfZ91JmIIVckzbh+K/rmdjkE7XoKLauusKLTkkNdcLEnVOvlokKfjtz+tkLwgGfEvu
	 TIGWn/4A9pbFXIplcRCPf326VhFXzygTla8idcZVBgxCCeWd4fBRJRSW/zTZkfAeQK+EK
	 EHA8yGkWlTlSlHruQbjISIaigNAzuw24Cd8VsKD9+FZE6pOQRnbfAKHwi2gYt93F+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35BF7606A32C
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 12:46:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35BF7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gxS6hURx
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-93f2049ea7aso52039885a.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 04:46:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511562; x=1798116362; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=gxS6hURxgpD5tHHse13DW9e36IdZXt6ZU/CwxKabNCz/3n7KtxN6HeKGb24UvsG6y4
         webMeaHCUvmln+mewvtWrUKcn8bMEY7mBKFrNd4qxZtt4iuJynE6xqXEG4FpNTTMZ7mh
         KEXLZQLIS6N+sDifjPkPkfXOau/+74cyjpTkYH4Lvcvq9o/ENajkveVjSX5mIHNCyEBf
         tHOxOPQZLdTePm3/60Yp6LRPVaXWr7nUsfA/sMFTTtFXvuKOp0PgAYe79wDvy5kBPujz
         Wsf3ut3Y+6xUeNh+VhshdcgEAS5ZlXdnU3KVWvFlpMm9mnLTP7fXKrkcDIIUdQE3nmZ/
         4WxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511562; x=1798116362;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sfPubs9eGPEIByNoF1FV9OoMaqqkQ5ppEQrr2C/6evo=;
        b=mAZ+Mx72K+6Z2QK3bUHJsiGs5lGCCVvgXQHEALOR2DxX2/iyi+m0TowsiiHBIgMVJf
         Edzw2laFgNflBFSb79u167VXb+hxcL6RcmRRzg+n5qo6cOLQx2QQiLZ2AfAhVnQV4wCn
         EqE7a8KzOStMrGNlksH4IpFXYOT3hD0rxtNGg7eY7lS/UfCr84juzjlzRb4xjbfu7Ru9
         et5fi50eTKnRSdzs/TNhZGYla6qkWMShe2MYrt7wN7QssOGmBByIZHvDPc0WIvEf5EHP
         cUB01qlScRapBcyc9loVo32r4sT+YA9M861TKXv6BejS88DHjPcGXyNdl3B1hNGtjxG2
         zKlA==
X-Forwarded-Encrypted: i=1; AL+hErF6odiQsFE+XkGFk+MiLHZbXLfRNMWbDANMMT5XsrDVY/5VhQMNj6Jf5OHEbTywueLJCYVgwpPdYPCyWydmwoc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGkmPtvsM3jPZBEmhCh8Pa/f1BV1FT/SroD/T7uiCa65PFlylCl
	RXDCkN8urXwJWKeYxukG73URdz8nh3AUXy1BWYq3xi86Af/OirgUJOKy
X-Gm-Gg: AZFdTZf4R7IsjvcVEQIqI532ggm9JDmypIQ9m0qYzpE3kcLlJRm9T+fygC4Kb1vjJTM
	6cvpwZqs+hU8IqWiawgZ4eSeCJLI5s0u/nnmEhbAYdlAdoP6AtE4XNh2G6vod/IxWw/xxiCEF4+
	kj0Y+P0bgOsa4Dn76TJzijziKefZA5zCLyylvtErQidmjIuwsKs/Io+Ow8JI/NhFq6iG+Mv+/6f
	yhjglZecxjo2VYncuF4qdfZXrh66/8nUjUrmu9Ecu5ZTVIstMyczUUvh2k/9/uK0t14QK422WJv
	DjuQStuNQrsPzU4UO/jOOudTxYdtlp0NNhidabpwuOtwseq4cDCaRL8mCMX1nkyuFB91btxEDco
	2OVndz2XZCIbAHp+HibYrXzw6zgWPrh7Xy173Md//EGJx1+4DzF6VRSQdR0zRvR6/J0M7kCBWzv
	F6CU0AiJx+VyE5wEKCU6WklwmRlnflWZkqYhMIkAsP1bA1w7+hFhRV1eiCC1KCTyOhxos92fvUx
	FeeDwK1MNuPrPZ10pZk7PqfidvFwGWElhfd1rg1W6M5TcIhY6j2NYI/8RsMkDS3bmejWg1xQsR/
	2/c+hFsxB1jtJt+DGD37UxmbuNfoXjKLxkhFKVnp4qwqAupQRIn6oE1r3gVPpk2zmXaxOPun/4b
	EKU2yKQ==
X-Received: by 2002:a05:620a:a705:b0:93e:f97f:f245 with SMTP id af79cd13be357-94f122e60ebmr191072985a.30.1797511561721;
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5f::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3e650327sm406375585a.24.2026.12.17.04.46.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:46:01 -0800 (PST)
Date: Thu, 17 Dec 2026 04:46:00 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
	Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, Wei Xu <weixugc@google.com>, 
	"Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, Ingo Molnar <mingo@redhat.com>, 
	Peter Zijlstra <peterz@infradead.org>, Juri Lelli <juri.lelli@redhat.com>, 
	Vincent Guittot <vincent.guittot@linaro.org>, Dietmar Eggemann <dietmar.eggemann@arm.com>, 
	Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>, 
	Valentin Schneider <vschneid@redhat.com>, K Prateek Nayak <kprateek.nayak@amd.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH 3/6] mm/memory-tiers: set the node bit after creating its
 tier
Message-ID: <20261217124417.500509-12-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-3-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:39AM -0500, Gregory Price (Meta) wrote:
> If tier creation fails during memory hot-add and that node is offlined,
> a tier created for another node of the same memory type includes the
> failed node in its sysfs nodelist. It remains registered after its last
> online node is offlined.
> 
> This requires a new tier and an allocation or registration failure.
> 
> Set the memory-type node bit only after tier creation succeeds, under
> memory_tier_lock and before publishing pgdat->memtier, so failure leaves
> no stale membership.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-c0ebdd0f-eb2d-480f-91e1-a7d5f1954223
> Fixes: 992bf77591cb ("mm/demotion: add support for explicit memory tiers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Reproduced this in a VM by creating a tier with two memoryless nodes
(but still giving them slower memory type the way dax/kmem does)
and failslab to fail the tier allocation. Without this patch the tier
created remained in the nodelist and the tier remained active when the
other successfully created tier went offline. The tier works as intended
with this fix.

Tested-by: Joshua Hahn <joshua.hahnjy@gmail.com>
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

> ---
>  mm/memory-tiers.c | 8 +++++---
>  1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/mm/memory-tiers.c b/mm/memory-tiers.c
> index 8eda313cf619..72a2e6841ff1 100644
> --- a/mm/memory-tiers.c
> +++ b/mm/memory-tiers.c
> @@ -565,10 +565,12 @@ static struct memory_tier *set_node_memory_tier(int node)
>  	__init_node_memory_type(node, memtype);
>  
>  	memtype = node_memory_types[node].memtype;
> -	node_set(node, memtype->nodes);
>  	memtier = find_create_memory_tier(memtype);
> -	if (!IS_ERR(memtier))
> -		rcu_assign_pointer(pgdat->memtier, memtier);
> +	if (IS_ERR(memtier))
> +		return memtier;
> +
> +	node_set(node, memtype->nodes);
> +	rcu_assign_pointer(pgdat->memtier, memtier);
>  	return memtier;
>  }
>  
> 
> -- 
> 2.56.1
> 
