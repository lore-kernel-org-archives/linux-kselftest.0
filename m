Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798562746;
	b=iYgA0T7UGFMyMf5Hs5tlEJP1zqFWblhA9IhM9bE7zqFz6ah0P0SS6ERTkSaNjCcYhQ9/
	 BrAmAvfGsP7gn7t41KYKzZI1MEJ9T14FGk7G+R7oLD/DQ+a/yajwxmoge72aFwI9mJZW5
	 YDEVfPdFKpWkGnjtj5eQPKW3lCoVX1FowbmrCryuTWsEfkmlsp7ZQ+rU1i49sC5okQqg1
	 jDxRBpJtADpyZCwbbhgefi0065idv7tUNdyjSldGbHV35q4YqC8e3vmRZrHgKpBQq71nT
	 eQXNDsK4L0dZ3j9/cF5tHfQjuJIzVIb4rvss3nyjdr0T/c1TB8Tf5z41v5fy1pZMfVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798562746;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LVg4eJa8757YCCGcegCzHAge0LY2joPZZclzu3JBryo=;
	b=yVbEOAS02RIwpa06XvRJobNBpj0IN5LbyIgXHFkNx7cKS64iaALiddniY0crRq6cXdPW
	 C8CgjQoVFi/L60YirJPeyVdNdzrGji1P7mBUjX/HPXN2GBYzJohPosUZaCxGfDcT3XA0y
	 Ss1jA8/yBV3zCUdTLIFkE6nnjHBrKnz/QWat9K4tZnTzgPfgHAf9Z8pxPWWyFXKpveP/6
	 R7LF7QhLkW6tOvmheLcuEv5Bt6rrrnWOQeq+981Tqrn8o8/u+Lhevpx+ix+LG4KwFHKna
	 7UoWSAhjNlVGBKK3P/H+KisGPZ63yaIqEDhqqnCTR1Bfk3ruvZUy+mzrZyQ82Uo4QtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ini1vH0B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D0F606A684
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:45:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ini1vH0B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DA531F00AEE
	for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 16:45:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798562745;
	bh=LVg4eJa8757YCCGcegCzHAge0LY2joPZZclzu3JBryo=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ini1vH0B7ThZperK3rYWmM6QpxoSFLEMv3YImj6sU3ELi/Y9Jxfc28V+7LF/T6+VY
	 S7IaFAhn8/zLjgksUYPHdNRd4B0iJ6devv4VHAoJe+vNmbfmrQ6swOwVnIcs6OKHGc
	 wUK42yaxV/JK8SQSVL3nRdIVBaKHjc70OjSHNq0oHAqe3wHwgAz3pB9sTbgbQRtpJe
	 /S6E6iFelbEe7vPSKW+TnOCMBHNUKM9eFKr1cxHYDrzc0ApkgHcA27Obp01u1yhAAA
	 JMfNKBPEyTewjdPZVZDrBbcD+WkpphgZukwtJuiwcxIkRwoSdbtXG5F9YDXoG2/3qM
	 qYSzY6IM3+gKg==
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c59f95a796eso770446266b.1
        for <linux-kselftest@vger.kernel.org>; Tue, 29 Dec 2026 08:45:45 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEVgybV09kx5UPij6bnQg8piKUrRcqJvvkJpcDC7aYUwwb0EijRYJQmVNZHh8L0Oo40Uq6A/Zw8YNDFB+MMJY4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFo3VkmUasYLx4YbkGfRK/LmpoxNNPKiR2oCg4vK28lbaPUVgR3
	UgkNB9A9ufAQ2xm0xSlIDM7stOVXsihkCwcDf/ikez+kTbraJxcxRCi1dBz4fMYpAZHRqDAmgUL
	33vqMfiuq6x8WgBTKbm/D6LUMgLoVzXo=
X-Received: by 2002:a17:907:60ce:b0:c56:4e60:6165 with SMTP id
 a640c23a62f3a-c59ea5fd53bmr1161534366b.1.1798562744351; Tue, 29 Dec 2026
 08:45:44 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223-zswap-max-recheck-v1-0-4303ee403756@samsung.com>
 <20261223-zswap-max-recheck-v1-1-4303ee403756@samsung.com>
 <CAO9r8zNX9XKBkMfLoL3o-wnCt_F1hdcEutauzyLXsNg88JV-kA@mail.gmail.com> <20261229033633.1515190-1-pdaejun@gmail.com>
In-Reply-To: <20261229033633.1515190-1-pdaejun@gmail.com>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 29 Dec 2026 08:45:30 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOu+uOfPXjuERjL-TAQ=LUUYHLwi9=Zhc0C065NpgpfwA@mail.gmail.com>
X-Gm-Features: Aa3M54r788XhRIDcr88ZOXADmvwizIbcVmWQt6T0I-Gcy_zcf4lCSzjO4D0sU90
Message-ID: <CAO9r8zOu+uOfPXjuERjL-TAQ=LUUYHLwi9=Zhc0C065NpgpfwA@mail.gmail.com>
Subject: Re: [PATCH 1/2] mm: zswap: check memory.zswap.max again after writeback
To: Daejun Park <pdaejun@gmail.com>
Cc: daejun7.park@samsung.com, Johannes Weiner <hannes@cmpxchg.org>, 
	Nhat Pham <nphamcs@gmail.com>, Andrew Morton <akpm@linux-foundation.org>, Tejun Heo <tj@kernel.org>, 
	=?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>, 
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shakeel Butt <shakeel.butt@linux.dev>, Joanne Koong <joannelkoong@gmail.com>, 
	=?UTF-8?Q?Tom=C3=A1s_Senart?= <ts@perfloop.ai>, 
	Hao Jia <jiahao.kernel@gmail.com>, 
	"Kanchana P. Sridhar" <kanchanapsridhar2026@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 7:36=E2=80=AFPM Daejun Park <pdaejun@gmail.com> wro=
te:
>
> On Wed, Dec 23, 2026 at 09:34:11AM -0800, Yosry Ahmed wrote:
> > What if shrink_memcg() just returned the number of freed entries? We
> > can compare that to the number of pages in the folio to that, and only
> > proceed if shrink_memcg() >=3D nr_pages. This should be much cheaper
> > than checking the limit again. WDYT?
>
> Thanks, that is simpler. v2 will do that. It avoids the second flush,
> and single pages behave as they do today.
>
> I had measured the same rule on this base before v1. With a limit of 16M
> and pages that all compress about the same, the peaks match v1: 17.1M
> for 2M folios and 16.1M for 128K folios.
>
> > It is possible that the written back pages were more compressible than
> > the incoming folio, but that was also the case with order-0 folios
> > before. We can revisit if large folios exacerbate that problem. We can
> > also try to shrink more than what shrink_memcg() does by default, but
> > that would add synchronous work to this path which I am also skeptical
> > about. So let's just do the simple thing for now.
>
> Large folios do make that worse, mainly at 128K. With one node, one call
> writes back at most 32 entries, which is what a 128K folio adds. So
> storing one never lowers the number of entries, and usage grows when the
> new pages compress worse.
>
> I swapped out 2G with a limit of 16M. The first 1G has 128 random bytes
> per page, the second 1G is all random. Peak usage, where "entry count"
> is your suggestion:
>
>                  base   entry count      v1
>   128K folios    379M          379M   16.1M
>   64K folios     190M          189M   16.1M
>   4K pages      16.0M         16.0M   16.0M
>
> The 64K case comes back to the limit. The 128K case is still at 379M at
> the end. Usage also stays high after the limit is lowered from 256M to
> 64M, even when all pages compress about the same. After another 1G of
> reclaim with 128K folios it is still 256M, as on base, while v1 brings
> it down to 64M.
>
> These are single runs of synthetic tests. I will do the simple thing in
> v2 as you suggest and mention both cases there.

Yeah I hope/assume we can get away with the simple thing because
realistic workloads shouldn't run into these scenarios, at least not
consistently.

One thing we can do, that should still be simple(ish), is to have the
synchronous shrinking reclaim the full uncompressed size, or until the
memcg usage reaches the acceptance threshold (similar to the global
limit handling). We'd need to keep track of the total compressed size
of written back pages and keep it going until we reclaim enough. This
will reclaim more than needed, but that's probably fine as we'll
likely hit the limit again. I am hesitant to introduce the complexity
and extra work though unless it's needed in practice.

This still won't close the race completely. Even with reclaiming the
full uncompressed size, it is possible for multiple threads to then
concurrently observe obj_cgroup_may_zswap() =3D=3D true and store beyond
the limit. The same race is possible with your flushing change. So we
can tighten the race window/conditions, but we can't fully close it
unless we introduce heavy locking/synchronization which will probably
make things even worse.

So let's keep it simple (and hope for the best).
