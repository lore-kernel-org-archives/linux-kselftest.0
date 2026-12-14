Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246741;
	b=oSWj45rYAoiydMc2lV0DXdlgUhxAEM5X21+rKzX8/buFoYy/O9fbjjCwWPhjcfDo39wy
	 tEgPR/muTSxVFFOT5w+WoQReB/j54K63NuiIDsCX7jIUhrhM52GBuYYVd7cLEur0uKdK8
	 EsKzH7JTHY/zWpNVKs5d8icI1fyj5wpO8zQmA+bKrHR54mfmtmk0qERl9P8211p2cbV8v
	 dK+7zTqzRBh+JAKrTJruTpdRwmpndK7/lS3TJP2iq3e3IM+wZVLKvYrxcdJdseeqUE0g9
	 CfLaySLNfY7y1EC5G8KQVasbS8gANH0YmbBTAXthaH2AikLfLDSJSuC4bhevhPW5VxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
	b=nC32YRC9EVIa7fMY6cKMswJ4J8sgn5IHVLDQRrbd51dD3lnoaDV6VvXv7QPcbcesCRDr
	 jgUtV0degNw7OAzEFB8N+cUqOpukrigpX2gq0b7qrSkj2D30bdBtYq+LsE1Vtu5biPGxD
	 4h6LVFy+4jGGEMCZR0Pb6e6Pq/rl6binI8Oo4A9oirvqWxpawiWM4rDXWI4kqCbkoMfoS
	 mM0oqWIk1F1QDEg1RNKKlPbihFCQmVZS3/FuAr58JJUHokeWa5GHShirZXcgwb7tpFj4N
	 1dfpec5ri8tQRuwcnYa6qHBKxu9PqjJREn1aMo6bND+/6C/ClrlZfw2EoUjIEwuyssw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUR4qsP4;
	arc=none smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6664606A6A9
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:12:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6664606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZUR4qsP4
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-9213f004a14so43421296d6.3
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:12:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797246740; x=1797851540; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
        b=ZUR4qsP4b/4JZohfe9GqaJB26PMKf6niZ6sXNrcXZ+sFtJBGBWt6NLl3M7sqRmQHAA
         KbKjf0kdPFuo8IWlrr/gGR1yAhk4vOGrdVhrWo2vqqv+2vZ9PB3/kkAvBmw0KBEcxNyd
         Nvk572EydDsJxofrjjxkjwp7cwfDqhhbb57UEuTuuKXKxLh1q5p9Znje0R1yR2TYOH9e
         9e/XhBcyeK5PA3PDElrRnXjZhdbyJnn1QwwDdcl8BsRBoG+HDgJ+IIdu4sQ4hfxf1efd
         vwxgYOlu8SxQQh/onHe5WiYBK16cdB3d8CIsYJFlF0wzVbcVPTRAF9oVzaqA0PcA1hKD
         qFGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246740; x=1797851540;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJGbMYLz01TXcHUJ8BHZhHjYyYav5pCPtbeWwLAOG58=;
        b=GgGa++Y/2ux8ePgoL/pjqEAfCmKNWTtusuyaLuQ5HCW3lhzq/KzbfKc6M8ppHON/L7
         8mPBYd2PCqXvdef4ZJlL8UH7wxwhdS1BoEvVJvS/sgq45SZY1AgUS2abJ2V5ZumFt+zI
         ejvodfBhA03WCcZqAV//db54AiF7fm5sokhFZZBrhrlxD8+B1+DtAo8HmFfPwCnex5Tn
         2vht5ja0i8Y0bNoJ8H9kZON1AucdvUP3hOoI+R8wOLdpE+JtLu93q0D6njAyO1s5FogF
         trubX+oMRpWD4SfoNIehsPEFe577r4GRDu7ic9BeKBxY4Qj1BVtl4YLVnN5WxfangCXd
         YZCA==
X-Forwarded-Encrypted: i=1; AL+hErFxNLjHd7pQv9qf5hcgRS0k3mq976/XO3HX2AGdZIs6ApvFTTa94gWgW6ABJWcrcWyMoYMpAkj+rJh6fYwNtrY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHql+k/8ShTUsVYdAXPo8I6s+Ym1Xg7OGYMW4KznbcBmptyetg9
	PU3uilvGnc6C2qt8foFPFG06TVEBwZ7ehjRzPjGUiHalso49jzlk/jh3
X-Gm-Gg: AZFdTZfEhAqInI+wPQcjjf38ydKuY+vUEHFDz6uD/XjdwTchopwFR7rm+V6TIBaMJeW
	dnXAy/RDm6uOCzzxlpvbtcNWxiRWSQq0C//59HjnSmV7kCNAuvWXWOsfsrSaaMrRzDfmgs7Ljz9
	rlRx9IRzKJUtMUibbgouzm1oSQxvz6Vz26yR8wgv8J+34ttmwtUShr52wtypz0+4fx9/SSs8HxE
	xBBjhUef2vO1rdj+kxb/uH1wQce6OFrVbOIm4ZAfZVvTjzvs94+vpAbuxJnY+qhbNWX3e2Vsklf
	vVwUv7EQuF+11gZ4pgAmCMv+b5o2y4TglcSodPlK06GTxVUYexJJpL1IvTRYePen5LS9xuJC+dR
	yfvDcmfeRuuWjKUw4Dq6pscVYgjv6kzXFYV0GUWpbu8o9ylxRKdtDX5MtCKN+biG4t72OSKaok5
	Jd+1Mki3asqDxhehrnRawy/+UYD7qX764D8jBSdwO1j4EITsM70ZARIHqyayT1VZhBmybaxCbEm
	poSv85HbCKRdd/+KmN0PJFBYuhcUcXlTCB4+/ElAL1cixDJBvhCx437vSn/9nsrNlVY2QQvqJX9
	cxhRFNv7rpFByc89RUmMXfKOtKDFkZp4e8YUlsLQ+Reh2/xIxtPzpVuWABzg
X-Received: by 2002:a05:6214:c26:b0:921:3541:ed1a with SMTP id 6a1803df08f44-923fc058667mr119336616d6.32.1797246739632;
        Mon, 14 Dec 2026 03:12:19 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:5c::])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407bda612sm33485936d6.17.2026.12.14.03.12.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 03:12:19 -0800 (PST)
Date: Mon, 14 Dec 2026 03:12:18 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Ackerley Tng <ackerleytng@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Shuah Khan <shuah@kernel.org>, Muchun Song <muchun.song@linux.dev>, 
	Oscar Salvador <osalvador@suse.de>, linux-mm@kvack.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Aveline Noir <jm5905938@gmail.com>, 
	Chris Mason <mason@kernel.org>, David Carlier <devnexen@gmail.com>, 
	Gregory Price <gourry@gourry.net>, Hanxiang Xu <xuhx@hust.edu.cn>, Hongfu Li <lihongfu@kylinos.cn>, 
	Jianyue Wu <wujianyue000@gmail.com>, Jinmeng Zhou <zhoujinmeng@bytedance.com>, 
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Josef Bacik <josef@toxicpanda.com>, 
	Kaitao Cheng <kaitao.cheng@linux.dev>, Karl Mehltretter <kmehltretter@gmail.com>, 
	Lance Yang <lance.yang@linux.dev>, Lisa Wang <wyihan@google.com>, Usama Arif <usama.arif@linux.dev>, 
	Wupeng Ma <mawupeng1@huawei.com>, Zhao Li <enderaoelyther@gmail.com>
Subject: Re: [PATCH RFC 00/21] HugeTLB Accounting Selftests
Message-ID: <20261214110452.500509-1-joshua.hahnjy@gmail.com>
References: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>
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
In-Reply-To: <20261213-hugetlb-accounting-v1-0-643564f4f9c6@google.com>

On Sun, Dec 13, 2026 at 06:56:01PM -0800, Ackerley Tng wrote:
> Hi!

Hello!!

> There is so much patching going on right now in HugeTLB accounting, and also a
> lot of patching stuff others have already patched and is on-list. :)

Yes, it seems like there's a lot of stuff surrounding the accounting and
some fixes are easy, but others seem to require a bit more thought..

> Not going to add on to the many patches, instead I think we need a bunch of
> tests, because:
> 
> 1. I'm concerned that the whack-a-mole patching might introduce regressions like
>    I did in [1], so it's better to have a nice test suite to cover what we
>    know. Thanks Karl Mehltretter for pointing out on [1] that there were
>    regressions!
> 2. I think HugeTLB accounting might need some cleanup/refactoring (so it's more
>    understandable), and we should capture current use cases so the refactoring
>    going to come won't introduce regressions. The refactoring has to be done in
>    a way that would be bisectable anyway, so it's good to have a bunch of tests
>    to check that.

100% agree here. Thanks for spending the time to write all these
selftests!

> This RFC is a proposal to collect use cases/code paths, and have them tested
> against all the variants of how subpools can be set up (no subpool, min_only,
> max_only, both, etc).
> 
> In the patches, I've added Suggested-by:s, Link:s and CC:s to recent patches
> that inspired the tests.
> 
> == Why introduce a userspace model for testing?
> 
> A userspace model acts as an independent source of truth across all subpool
> variants so each test doesn't have to hand-calculate expected counters at every
> step.
> 
> The model allows us to compute accounting based on the state (mounts, mappings,
> allocations, pins), and issues with racing/retries/rollbacks. We can let a race
> happen in the kernel and assert against the model once it settles, without
> needing the model itself to simulate the race.
> 
> This series does not test HugeTLB accounting races yet though, so [6] from
> Aveline looks as if it doesn't patch anything. This series already ~20
> patches, I'm taking long enough and I would rather get feedback earlier and
> let this start being used to test patches so we could add the race tests
> later?
> 
> The model also reframes reservations as availability buckets in different places
> (system, subpool, resv_map). It's kind of the mathematical complement but it is
> imo more understandable, and perhaps later during the kernel-side refactoring we
> could move to this?

I think this makes sense to me. I think it could be interesting to see
how may of the "recent" (~from the past 1 year) hugetlb accounting fixes
would have failed any of these tests here.

Basically I wonder how many of those bugs would have been discovered
earlier, if only we had these selftests before!

> I can't promise I fully understand all of HugeTLB accounting, so please do
> challenge the model. :)

Same here :p but we can only try our best!

> == Test results
> 
> Here's the current state of HugeTLB accounting and recent patches:
> 
> * Good news: recent patching didn't introduce regressions.
> * Bad news: failing tests == bugs
> 
> | Patch                                      | passes | failures | splats [8] | regressions |
> |--------------------------------------------|--------|----------|------------|-------------|
> | baseline                                   | 85     | 14       | 1          | -           |
> | + [2] (Chris: min_size= resv leak)         | 87 (1) | 12       | 1          | 0           |
> | + [3] (David: restore resv on race)        | 87 (2) | 12       | 1          | 0           |
> | + [4] (David: return resv to subpool)      | 88 (3) | 11       | 1          | 0           |
> | + [5] (Aveline: serialize subpool release) | 88 (2) | 11       | 1          | 0           |
> | + [6] (Aveline: exclude pending charges)   | 88 (2) | 11       | 1          | 0           |
> | + [7] (Aveline: fix alloc failure leak)    | 90 (4) | 9        | 1          | 0           |

I think these tests might also be a good way to prioritize the remaining
fixes. See what is still failing at the end of these fixes, and go for
those first. I say this because I think some of the fixes that we've
seen in recent times only happen when you stress the system in a very
specific way (potentially one that is not really possible under logical
scenarios in real life), whereas these selftests try to emulate real use
cases.

I think that's the real strength of this userspace model for testing. 

[... snip ...]

> == Going forward/asks
> 
> Given that we're in a patching frenzy now, to make backporting to stable easier,
> I think we should go ahead with any fixes and smaller fixes first. My series [9]
> will fix some more failures and the splat, but that does involve some
> refactoring so if others get to it first, we should probably just patch whatever
> we can?

Sounds good, I'll try to put some time aside to review that this week!

> What do people think of this testing setup (userspace model)? Keep going, or in
> some other direction?

I am a fan, for the reasons above : -)

> Patch 1 in this series is a cleanup to allow mm selftests to use min() and
> max(), and I think that can merge first.

I know in general a lot of folks prefer to see these selftests grouped
together, but I think it might be worth just separating 1 out so that
it can be discussed separately. And I'll be sure to review that before
the rest of the series so it can be merged first (since the rest of the
series seems to rely on it?)

Thanks a lot for your time, Ackerley! Have a great day!
Joshua
