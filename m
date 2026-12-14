Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244502;
	b=FyUwtw2EwzEDgJggiNv8dG4+rXmuj2lkQmmiZ18cffWCa/4xeR74dxyd192TLq3ZxZa0
	 Q4BRI1Pq1ioRCPO3mUurahj9JsVEs6oYmmVXvFJyJnnfjS037daOBcU/6JBKQ9HuTMgSh
	 0bj0RXZvmjrn5mCZvQSsHTPU07ZJPZctwBcSm71zPIHGnVNJr2a/wtFJhRE90+XEFzgyF
	 5DqjxFoQIrtoMhSAu1vvq5cAQTNU3UVW5SnFkjL8vpdgbe1NCAvETo8Tv3J4lZUKMvHLF
	 VkQvampLqgLyOpAroEhzj8IspukbqxiUdO4YkdIfiu6UAI9cYJAt4GTrJMa6FRhHFag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
	b=N5KODbffwleQ7eo+tjEb6GUVyvTiBnHOy1KSrWXkT6uBexXvHgRfWT3UNc+iHpL7KM/o
	 AzGW+IoIniJQreHSUof3kC3oUqhZ2SjgWHkqPSeAXwN/U/HiUn7o7HQRmeo0TJBGmSymZ
	 lfKOTdBKRknV0Mfe2bSYy1e+ETQv086DwHT7LSD3AFALWosfAshflMJfSS10o6VKz9Not
	 rWf1K8Fuh3lz06sDKB54Tcs6BuBYA2HTVHfW7Xjo8uWHwtN6u3YJxe92xZIxvZ26CfSEr
	 JMw0sDT1kViqmEOaLE1D79UFE/yAnFNKESJo3nvGQsEEDW0SgpXyppS5H7Lhmjn8Tvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D688606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 10:35:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D688606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DHetIXrL
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be4fea434bso2700896e87.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 02:35:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244499; cv=none;
        d=google.com; s=arc-20260327;
        b=TxqMqbpDE6nvJwoZvFGqGuppzgOvlq3V28O9pkS/5iMh84aCb2AUW8Zs/sHdraN3iS
         6kG9d6iGXAZBswgd28pq85P6AZwVKbEI+F48Ds38XK9ySkoLtb3hnZQNAIyLcYZg4Y8c
         HkTetN7AzS3BOplhiLQcJO+GkdDGTXlfG8Q4Ujup1CP04KvVDuU8WVkM39LX0St6GLXV
         JvRm7TQtGzuUEepIW4TRfjlZf7QFpiNdytSCTgRIBIyFTiK9+rvjZVjJqHDwZzOPKbYS
         xSXfhRJKG42gFQV4R47VfWw2wYACiajI0/CFldltromiTWArYr/Pe7yV3MbOIc8tdCdI
         mMxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        fh=jPTdSxbfJA7r2Q8I9dh3LjpMJSaHhkJWhxNaJtI3DQQ=;
        b=exzHFS4wTL7padAEfL1Hw98itoYkbZlge3tcbMI3vqBBmysavsUSFV06I7FoW4gMK7
         OSLZ2ziCOIVvAZhKNwUr/QV8c4bp+3p661zHELBECa6LY4f0fa4zFkiOf/J69Oozfr0K
         dtkrLnDgdLwgzxudn+aw1mmrgdiu8X5lbh+xxqsAc6VUeSAKMezRd+1S1Xjy/IuHPOJX
         a33dVCimpT6M5+p0fGYQG9WA4P4rxUiEsHrcKbozgvTfTX8GNRXdIi1gKHYcNF0XvWRJ
         Dx5r7v4X8gH0Ob4ACEy+YM5nkrJLCOjxkFMxHc5I1Rigqb/jp39XiI5U8GWosgXiDEab
         qEow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244499; x=1797849299; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=DHetIXrLNeYnNf6agNjO5hQ8Pk6R6TEldMFhte2M9b9Xf40eOwddV4wvjTqf/31jAz
         e/GajwdDz9IhxNLERgFmQhaIT4af3p+2G8gIasRPVfypXhWSzIJcqdnJtNI+cfwn3n1k
         gN41N9Ys3DEaKj5OiOQjOTZsHtRrwJWM5S1YHfiDoLDHkp3UrvxZ3gh7ZR2P/80Xyr2/
         lnuwdzfTh/pdHLRmT+wCJBQvQ7qxYtA/VjqyLSUWJA2Y2qy5ab6moDvZBLWBylhg5neM
         eaWvPpYpwlMzh/Tzy16gzua3bfOr7S9gRr55sh6I+xrYoaKbnStkumXA0ukPOT4DmjwB
         gACA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244499; x=1797849299;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oXo0qbZTPjnCN5CuZ0wMnDBw6VZCVZSA8AvbpOkNfF4=;
        b=oKl21u+1fdf5WV9U0EkPtAbPLXGldkNRTPaweudbnT/TTynqDlPoA77P7WyAJKIN3A
         3tuLoy8o8KnhHIwC5Fvx9uLKUwiNq00FDAFR93Vp17YPU1XbaCgtAsxE0WbdFFOPOmy2
         bz0ZstjcfRIOj3tlsGDbA0zuGbW89rvun0664XCiP+GaZtxdtgvGpzCXqCGrYIlEKL1A
         6Bip9CjJecBf+wdr/dvPV8BI90Q9Ehlfqc9Go9aODE5p3c3EcWS/nTPie1RyBnkBMzFQ
         SK0WuSaaYAEYFfIrAmsNfxpjpeg0Xh9cZ+3F8pFXs+CWuRijpWbK6j7eiFx20tyymDIA
         0F+w==
X-Forwarded-Encrypted: i=1; AL+hErHPgYGE8ZOtDWXuNMArStl3cKK/esoij74Zf7K7TAy557AE+wooD38EIQxMdc+u++4/zkCQ9JbtYAZTtIzYvJo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEK1Hf1s7pHq3YCVMhraJS1FX36yaLCwqBcgGJT09zq5R23YPUR
	tYFBwBen2kJlqdX3CMCwvFAVVIM2S105iqHEjPg0hO3iDLV0L5krfEFTyR86Ggwr4sbkZiSGeh2
	uQDaK9T+wnvkkrxeD8rRr7eiFcRsIGLU=
X-Gm-Gg: AZFdTZeUtoxqZHeypP50j/gLbmOiUK3fCJ5XF36+ar8W7gsR1RaeWGZ8oapDCYSpT1n
	oyl+E5KbCSmwfDNZREDucLF1b2P++HsCZJTg24zzfvwF0EjiAM64NvEW+izqJs+hqzHXBrQ1aWl
	DfNgT6LLviMrk+rAIvIqy9ZSWKu/djNO4r3yYf9ocnCyLirB//FN9bkCUbkx3UBaNLg3LOGLRD6
	Iwj7BhazBXM+dfEnqqUE8qTtLncbiTA5pgUZy5OPJ+IXCbIaF1sYAAHB5OUXUKVApK95/ZD2vI7
	8B6SiFwSyvRcCM7OoVbyK8/LmqhfBe/xLdoypOMeKMpxoYhQv837KaW4B379SmQksWQRTAVVIbV
	xDQTnDqxNXtx2XdgvXCqQCFopwg6NovrZKrbZzIxZvZIX8cR2KLAhqqL1CzQ=
X-Received: by 2002:a05:6512:12c2:b0:5c4:fd2c:2388 with SMTP id
 2adb3069b0e04-5c51280aae0mr1370615e87.27.1797244499155; Mon, 14 Dec 2026
 02:34:59 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120220330.1067165-1-demyansh@gmail.com>
In-Reply-To: <20261120220330.1067165-1-demyansh@gmail.com>
From: Demian Shulhan <demyansh@gmail.com>
Date: Mon, 14 Dec 2026 11:34:47 +0100
X-Gm-Features: Aa3M54p0tjhKSZukJOLOSpCK6GYdATa3pcEdO-iK2AS3_o2jopjzh7rYpJxcUsA
Message-ID: <CAOLeWCub=9NAqpOMJVg9NUhtaO7JCZ8RxQOzAKms2FcxiHV05A@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] arm64: csum: Add fused copy and Internet checksum
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>, David Laight <david.laight.linux@gmail.com>, 
	Nathan Chancellor <nathan@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, David Gow <david@davidgow.net>, 
	Brendan Higgins <brendan.higgins@linux.dev>, linux-arm-kernel@lists.infradead.org, 
	netdev@vger.kernel.org, kunit-dev@googlegroups.com, 
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi All,

Gentle ping on this v3 series.
Please let me know if any changes are needed.

Thanks,
Demian

=D0=BF=D1=82, 20 =D0=BB=D0=B8=D1=81=D1=82. 2026=E2=80=AF=D1=80. =D0=BE 23:0=
3 Demian Shulhan <demyansh@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5:
>
> Add a single-pass csum_partial_copy_nocheck() for arm64 and KUnit
> coverage (plus an optional throughput benchmark) in checksum_kunit.
>
> On ARM Neoverse-V2 (3.0 GHz), this reaches 39.2-45.1 GB/s aligned
> (1.8-1.9x) and 36.5-43.8 GB/s unaligned (2.0-2.2x) for >=3D 1368B buffers
> vs generic memcpy() + csum_partial().
>
> Changes in v3:
> - Use a 64B carry-tree primitive unrolled 4x to 256B (~21 insns/64B,
>   pure leaf function, zero spills on GCC 15 and Clang 21).
> - Align @src to 16B for len >=3D 272, stashing the odd-offset bit in
>   bit 62 of the carry counter.
> - Add zero-length, 72/256/272B threshold, and dst[-1]/dst[len]
>   sentinel checks to checksum_kunit.
>
> Changes in v2:
> - Drop the NEON path and separate csum-copy* files, folding the scalar
>   implementation directly into arch/arm64/lib/csum.c (resolves the
>   <asm/neon-intrinsics.h> include issue noted by Nathan Chancellor).
> - Switch the scalar loop to four __uint128_t accumulators (David Laight).
> - Canonicalize 0xffff (-0) to 0x0000 (+0) after csum_fold() in KUnit to
>   fix x86_64 test failures on zero/all-zero inputs (Jakub Kicinski).
>
> Link: https://lore.kernel.org/r/20261114045500.v2-1-demyansh@gmail.com
>
> Demian Shulhan (2):
>   arm64: csum: Add fused copy and Internet checksum
>   lib/tests: checksum: Add KUnit tests for csum_partial_copy_nocheck()
>
>  arch/arm64/include/asm/checksum.h |   3 +
>  arch/arm64/lib/csum.c             | 189 +++++++++++++
>  lib/Kconfig.debug                 |  10 +
>  lib/tests/checksum_kunit.c        | 453 ++++++++++++++++++++++++++++++
>  4 files changed, 655 insertions(+)
>
>
> base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> --
> 2.53.0
>
