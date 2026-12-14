Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797248155;
	b=TONNG+ej4Uyr6ELSuAVEn+hdqdXcbiTVcqMSNEX1zOfbjhHsY7r8sz26do0wuWS6y7lX
	 RYWdiG0fX5oo/0Nw3BZRRvTyiNdpZzpL2mj9G1ueuzcIm45NAkltDCaDj+wb12tJHP8fi
	 EEa7gJA+HDwTKdOeyz6+WUSR60ndOdV/KJ5d6shYwuNFz9zfpbU8LFQoMGFXugNN0tmuv
	 yXbsVyGNVXcC4ebTLSbNrksRRC2Xi+QwFX5tI4Sm1TWkdf6hxffUcyUTD6q9vz7Ru9bmN
	 vYL6H0MpcEqQkwrvB9kE0ZUK3PerBQkLgbBX+7hPm/NQZ/K3Slk/NSxcylKHqEf1WJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797248155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
	b=QcloCDdWS+sRrQBVFmO+WWfoPLM9RarjnDElf9+//m22+MpgHwzMkyBsfarBavUaxNA6
	 E2N8J3+H1to9C6U9SfHEOSMLqJ0SQv7oK2aLGQFXdZO7WXgLegFvW84cVmOAAgvAz1AS0
	 WPM4PTkSpltKMrHyDqeAZe4xQM+3W1aJGiNZ8hqHPV+66cnLLi9OG5gwHUo0uVtoMB2u5
	 lDl99x7b7WouM/vsua1EL4bJF6an72AAjo/LtBV9k+Nykum2806ApJFdFwcMJy/+uQDpv
	 IhNTxPZPpHfZ0fB6tnA488STT/uUKjbeatlAIzDjmG1ScAEKaxUgOA02nzOicD79j2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85704606A686
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85704606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qmr1z4+q
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55f5a373d85so12708371cf.2
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797248153; x=1797852953; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=Qmr1z4+qFACjg/UmzC/57SkbLfRWv+5CYB3u5X5XLwvIqjZakl6MavTi8bPuCR/d49
         BHIuXepSbNp/93hvcV+feU1JKkIXcJ4G+5QXj7kmsB8f0C5s2otaquzHIRxY++HFSlGS
         OPdtGLnQOHCJseVqAOjaB3K4NXRZfDxCB3JJ5Zd/uTuotbO1v7jzWHj9tOpcYMs8+ubr
         8UyrazCbgeaxp5VBEOsIBhXkExawifUKX5+fGPPNP0lqwm28uZUbYseOVqGFZB7AqhDJ
         uU91a4ZguosPa0E5PowqlzdGf5ZHVQPOEMnhg6RbH0D9GWq1T3GA3Dny1iWdWriEn4gg
         dX7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797248153; x=1797852953;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jxRgZCPsgAoaYZRTWHP3Et55U/6XuCqDmrULn4ckXas=;
        b=sEar7SKkmvmi8YFVbWsnPQkW6I9cJlEbi1fORRw4qMtuFY1zii1Q3lkShz9MMiLJyo
         I09uuKgN3jUUNyhEqGdUMx1o6p1Uc/MCrAYIl6kXg7XBUTXZEQ9uaBrWE7wSIfIIlbPL
         gWF8cb8diKRbq4uRH/j008WQgMZiwty3hNjlkGzx09fM8Hia3mIF8Z9XIjuz+hbUjhms
         Kftil24Zvm3ob06nzCPkngteFPGd8CTdMGLTn8qTOyWyCnZ6SJrY0fJICI/byDeeqf7I
         YN5vKCWWrWjv+b9frUbjGa1RQb25HV4Bgfpcly46gF/fkhzz/dASuyqj8Tt6FRRf0V8F
         5rmg==
X-Forwarded-Encrypted: i=1; AL+hErH3VxhqD8S2nZuhaXrS0iZPoLLUyOXzRlCY3uPTIgSzMEnraub7ge/K+SVKIRENloi4e/KJ60mDnbLzoubaVbM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+e9aRmtrXyQR8dx9NKnfM9wZmd/QKpaf8amfoSCO1dxS4kCqqI
	K8ui9dWb/UEtp/Hgi+RVmHmnOJG8HVx8cguCGsGHJOFC2pYiApF8GKWc
X-Gm-Gg: AZFdTZfVYoOd8nCFT5BUjy8Z+AGeUXq/VQHm/12KOFR+j/NWHMzxjidJh4mAhokjnrq
	Wk/pywt5Yfi7ipl2q3S5femzrOr5euzoe/q5B5HuBfGyChYOjm9OeLJ7JLk7YTJY0764UEtQQvR
	O1QLBABj/lq/Pr6vKZleU1c52RXyPV/z+OqZ6pnemzHJmpkf16G7i64Zb8nfpW5pIO7Hd4Pnxq5
	6BZpmGq/qa/U+frTZweKsAS73cjMHInxYVFPIQaQYKlfY83D6lWuMMOXX0eet+sUzU0DEBVmOT9
	h31rPk4g6I4v9yCfHgadBkIKfHBod5ZrYNk6/N/ilii83qdvfqTN8vfc/ZCPcD4P3W2vwDurheO
	xRuH3B2uqlGFQUJavJKlSyArpra766eblR3OYUVX7+kKLpWObsIMFP6nNz9pX+JKsyG/RT3xBqI
	cFKALEpB6eZPNFxLAH97qBxcyCYv1dhpLe9JHa00egHT3QEkWRC2ViksX4BJlv4lhFxHJHSeYIR
	DdFDyzgnVqB7VkK4kGBP7e9VzSD3WLcKVtpUnm+UC021atahIhlw48hVVwVQKi3nJQBgcuxfyAl
	YZCwqBab9gY93SgdMUM/aTOuZsx+9OZj/Xz7WuL87D2Y97QVgCWe7h7t6u6c
X-Received: by 2002:a05:622a:1923:b0:55b:b758:9c4b with SMTP id d75a77b69052e-55eab57442fmr96456541cf.13.1797248153483;
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:12::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda661sm33947446d6.19.2026.12.14.03.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:35:53 -0800 (PST)
Date: Mon, 14 Dec 2026 03:35:52 -0800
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
Subject: Re: [PATCH 1/6] mm/mempolicy: respect the size of the last input
 bitmap word
Message-ID: <20261214113136.500509-2-joshua.hahnjy@gmail.com>
References: <20261211-mempolicy-fixes-v1-0-25d5529aa0d6@gourry.net>
 <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>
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
In-Reply-To: <20261211-mempolicy-fixes-v1-1-25d5529aa0d6@gourry.net>

On Fri, Dec 11, 2026 at 11:38:37AM -0500, Gregory Price (Meta) wrote:
> set_mempolicy() and mbind() can return EINVAL for nodemasks with nonzero
> padding beyond the requested size. On a 64-bit kernel, a compat call
> with a 1056-bit zero mask ending at a guard page returns EFAULT because
> it reads four bytes past the mask.

I the issue is actually even bigger than is presented, since the window
is not aligned properly I think this also means some nodes aren't
checked.

> Validate only the significant bits in the last word. Keep the backwards
> walk word-aligned so it also checks unsupported bits on small-node-limit
> configurations.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-63f6e8fb-3a25-4aa5-94b3-1e1eaacf85f1
> Fixes: e130242dc351 ("mm: simplify compat numa syscalls")
> Cc: stable@vger.kernel.org
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Looks good to me, have a great day Gregory!
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Orthogonally get_nodes() was pretty dense to understand, a bunch of
bitwise operations that I didn't really understand :p (but maybe that's
just all bitwise operations)
