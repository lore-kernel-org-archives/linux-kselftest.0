Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533952;
	b=uoEXXemkzzbNT636sMbcKuN6wcr4hq24lpueQIH282npzu6PveBQkF2AQtLPPv/pT6OM
	 nlWFl4QCa35HSYjjkt4EnvCA8K2GtGdsXMypAhzaVJQKSVZ2FIQ5ydJKGT+DtykFyre9D
	 /Ycpcp2YMbs6/fzYpXxKmj1ikA1rYHVlV7gptsEXO4B8ZYKb2g4Xo38LWAM+jAy6g1q69
	 Glsu8zsbWR7eymJAu6aB22hshd0CHwUIvIs+O5K9OZn0R5Z89XP14N6m7R293rWdq31ia
	 w2YX8ZdfTWGkvvoBwwGgjs1VV3vpUGDnU/7Ldd5i10XZu6hO0twGCgw7SJi4fPCjKjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer;
	bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
	b=wcXO9U5PYdKUd7PizwiBpJ0hy/FKAA+FX6Fi/f3f+boN6IJGynx0tZaw1N++ry9kSLeg
	 4ssENs5h9Fnfjo0brg7cpCVTaI33hyQulWGITuQ184DFshkod3YlOnHxVdoBvqhPOr09Z
	 IX/g+4aJJ5ICgbgdfZvJ0tabAhP+cqPijqzQy42X2XMrB4iAutD3HfM00O3FfpXWBw3CU
	 BbfmqxGhj3WBsXuGtnkPGcKehr8P100rSB3BYljvWy16O/C18OTsNdCIrQOLL1D/hg83b
	 sS6krIbIX5F9Rud9NdLAg2pB2A5JMdg2NydEljg3tZiw07d/q3ARTs+hILZIUeQ60OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=gourry.net;
	spf=pass smtp.mailfrom=gourry.net;
	dkim=pass header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69ECC606A338
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 18:59:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69ECC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=gourry.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gourry.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=SqlJ14db
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923b32790c6so10106546d6.3
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 10:59:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797533951; x=1798138751; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=SqlJ14dbhZ/z+Bxhp6l7khC5mB854o8ey3LOmU4kU3PgnpdZ6bkqus+P91RhdTfYD+
         p5A5h4jQhhn1qe/gBgPfTgx6YPUiXaHEz9xFB6kSUX81sRZM+BeRerv9iLBimV+YtwJC
         5HxAn3R0Jb5vPwcdH3sP3lAkCPIit4IFjQlhjpauKOzTuw5md6958XbvmoM+vuVewnBI
         fwwBVd7cBDXM480Ekq82fEl0KospwSqevjeXONOzdfrc0BSO/FWed+0A1wMEX3aTpSwa
         MYImtDeZ7I7Rhrm3X+vRemdJGk59ZAY1WnCy2oTaWd4GszCW2pbz+XsO9IYTKLY7ElUQ
         +ASA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533951; x=1798138751;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YsTheFGcVML+iOD7tfoaQB4z08926GZaLRFvbq/po48=;
        b=FgXtPEaNAw3csbgPsiSAhuqFY7ePHnM91HF+f2+GDg5yTjetZEjjQk0QOsD8qIl7B7
         QvmoRfijf74v/GWcrE/qw4g/6U8Z1WFlQ30WmLMuSFhlZ8e6PegPZK8KCX9N7n1zOKL8
         ApnzCOO/HjA6Z3Y2ywg4tLLZaHPspljELYUY90+UYUeQWy7kYIrhrPoBxjLJFaRyTeJ3
         kGIIopEEvqzmPuTqBDBlkJgubHSlWpJawg2+WifTXD81TtKiMUq3uEDX2UehiAXi2KAK
         e9RE9xHz8VmP2c6bxkeHkPHmeozcaFE4uD4ZM+Ji5aPNXZvxdMqyvJG55KbMh7mcRfrq
         bEMQ==
X-Forwarded-Encrypted: i=1; AL+hErFjX6zbfRlclpmHCHCJoEBqQnu6sx+uYpyGmy7C0l17009k2BSVpoiJ1NGpzYVhwRlvkaDnHwbj2dc3iNsUNvg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFiMfzqQkw//678Jm9aVGyManTUQlMhrI6kaP3/mQfahiiCtTXT
	CflGguRg3sASCxPobnLbBi2cyDfr1Fe58MpqQq6V/H1LP2d5EVYf6RCQ6mBIPS+wjsI=
X-Gm-Gg: AZFdTZeHrvHWGj/rkKrZGeYklyagCtZBEUhAR8/3c1lXOqCAXZI4T3y6lX4zcmSOvaL
	MoUT/N8KwM8bUrL/rOQdnfY2BPdy9+l3vqOc9gfXm4dYnQFDKs631w+smt0G6j5ruFyo38TsfAP
	yRHbgcoppOxxbdTrC59idmXoJoKwEFgY5R40toIyrq9f+DhSPx333YOfbjXXuAOl1Nb90Ft45sz
	LDKc7WAUagxhMwp8lOiSUD7oHmjHhKtDr7Xc/HBhJlBbD7dZ9XJf2DxxA6GtJ9RiJmjz4tuGjm4
	f7t6zah1jhD9tCNv8tK5vOPaWxDQzx6C4VF+MYtkzyQ35TEZOMu3SoVUz8E4XXlQIQpTNkhiwqd
	BQwB6rueVkWtDUtGmqnX1n2cy6iTv/rMAu5ICDSxze88tSLY+dgI5FUYzTUXTltdjO+m8aspqGb
	Yv0ifWWVRxhs6NYXY6yyuE9OHFrbtt2XsvQlWZ2yNFyGVzXkE0KHt/7nfU3P4UT4hgxR0FKvZ0Q
	vTOcn2ac65CRMr2Ezc8IAcBr/ve7a/6n2aonNVgcpdQc1EarVLibGqQKPEjUpk9AyVH4jO35uCI
	J9vt8jGIFLJzqITc1ojjE7NI4kMkWZJ6ORacoAU5OcoyJA9b58y54pbgGY+8hTecT1xkG7BoBM3
	r/SAS8Jsqmh9pL6dO5Ng8u2nhKrU=
X-Received: by 2002:ad4:5ce7:0:b0:924:51c9:dbee with SMTP id 6a1803df08f44-924535fe240mr55923776d6.47.1797533951347;
        Thu, 17 Dec 2026 10:59:11 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d3d17sm51488666d6.11.2026.12.17.10.59.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:59:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/6] mm/mempolicy: preserve the user mask when
 rebinding preferred policies
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Joshua Hahn <joshua.hahnjy@gmail.com>
Cc: "Gregory Price (Meta)" <gourry@gourry.net>, 
 David Hildenbrand <david@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>, Ying Huang <ying.huang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
 Feng Tang <feng.79.tang@gmail.com>, Michal Hocko <mhocko@suse.com>, 
 Wei Xu <weixugc@google.com>, 
 "Aneesh Kumar K.V" <aneesh.kumar@linux.ibm.com>, 
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>, 
 Juri Lelli <juri.lelli@redhat.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 Dietmar Eggemann <dietmar.eggemann@arm.com>, 
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>, 
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>, 
 K Prateek Nayak <kprateek.nayak@amd.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
 stable@vger.kernel.org
In-Reply-To: <20261217124227.500509-11-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-2-25d5529aa0d6@gourry.net>
 <20261217124227.500509-11-joshua.hahnjy@gmail.com>
Date: Thu, 17 Dec 2026 13:59:09 -0500
Message-Id: <179753394975.2329398.4308574667562335915.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-17 04:43 -0800, Joshua Hahn wrote:
> On Fri, Dec 11, 2026 at 11:38:38AM -0500, Gregory Price (Meta) wrote:
> > After cpuset.mems changes, get_mempolicy() returns the cpuset mask
> > instead of the application's saved mask for MPOL_PREFERRED and
> > MPOL_PREFERRED_MANY with MPOL_F_STATIC_NODES or MPOL_F_RELATIVE_NODES.
> > Rebinding overwrites the union containing that saved mask.
> 
> Wow, compared to the other fixes this ones seems to be pretty easy to
> reproduce and also dangerous.
>

eh, i wouldn't say particularly dangerous.

annoying enough for stable, but it's a pretty narrow bug that just
causes some unintended imbalances / data outside the assigned set.

But this already happens with pagecache, so it's kind of just an
inaccuracy more than anything.

-- 
Gregory Price (Meta) <gourry@gourry.net>
