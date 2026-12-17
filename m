Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797487105;
	b=jON/+I8/L98NoeSeCVZvWfoxt/Ndl97t2o2+vSBGQk1qxOZsQungtnwQXXvJ3KCGxWMI
	 F2pq0YAI8I6GdWcVevpVO8iPlmUm3iNVCSixUSbNeW+MMlG8zOfwioT3B3swp5aAtDrQs
	 pr9QL65T2s1StVh9WiFbI6qCkZlOw6yJ8K34K0IQ8CHN7f5hmwHibTVIuUYhnE/pOkM3l
	 Ryb0jigggYo421TByOPQBJ0RvOFs//3Kc9nBV+ifvlgVK5836fkbcu/hC9A4s1t15ekdb
	 qtoKgHQDER4sbQfhF/X/0AczGnaY9eFWNoUqtyPLBbZAwU7cuKBTB+IHcbwXWh98P1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
	b=A0l0vWE2k0p5j8ka8vZjpw4ACZWqCu3Ku5tGf5f6q13uUv16jBvpJgIc5cQml+p6m0u8
	 xfXBA9a83keEi5qUnsRsNI2MTLQw7z1MlqxikJR0c3mT7oc7li6IYrwmq6ZtW7jeysLI5
	 6UdiL2uvl1m8qNXTtTXrJZsRhgjCIog3s7JgDKlfa1XGoUCwkm9ReMZXqQA/exxxDC1xe
	 UpDJlAytX0ajSu7o59tlwRmPUaSUe4Vmuxna/L2MLhpzhAgpMFJQEs2Nr5Q+HofEVnegl
	 S36Fz43O1uVzbhM26FFx77GO8np9Ssb13fJ2NCOwvCCrVaSFT70bEwFmCeKuoxx3Q3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQzp6c1i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.200
Received: from mail-oi2-f8.google.com (mail-oi2-f8.google.com [74.125.231.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C665A606A320
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 05:58:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C665A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NQzp6c1i
Received: by mail-oi2-f8.google.com with SMTP id 5614622812f47-53c4858eb76so155702b6e.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 21:58:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797487104; cv=none;
        d=google.com; s=arc-20260327;
        b=f1w+ZVO8O5/urdvjZb8OhcZQB0jFPptF4tQieF1kuWhHCTdoOUvV+swUZ8ymGdOhUt
         Wzy98VNfq1YjJOPcWzNPp9C2Xd4ZVegonY7GmubEN2av9wBGY8mJbnQ5Df4qhS3ZsBBX
         8aHUwGLzajeBxbhqI1Ka0YGc9rP9qvZaus26bTpP4/s1LHoiyQOPwzBWSw+2m1s+iKRI
         5HZxqKNzBKoF4TzrFV1wrjc/C92+G+Ntrp21Trzo88Jgi6xNZMi9sSkVvDqwtCkS7XrS
         1xiB+COkDPQr5FGzY6zrcdNW4viXRBjUjk8JCmDfD4ai0gT7RExDZhR09KNsEyEQ/o8q
         PfVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        fh=EyHh1FDu0PBY9J81XS1mjmkiTFbk3PWFOBhnk9wPtJo=;
        b=HrlM0O9oTmmTNCK/7avKM5QCVaXE8kz2s9RmohlQZYbCjfi5mB5L735tLdmwuBFo85
         ZfP4SsrXcKo6VkF/N30mtaUgC04moj5HG5zP+lClwTo8rRFfc0XdKJmZImYsMa16kDly
         0ve28y2d1K4sLMmULE95ZEWx3oAHCHlj0E+lKbbM+YVlZ6w5VNP20+x7ax1hVls2KaeZ
         /LhG9AHMREOFVT3a7mU8iXQ7RKaOiPQiQxZwLdwEHxcFAQOuev2dIjL3y7Rz05mpd9xF
         D+lwwNDMUZMg3I7qnDR/XCQL37vfS6HRYx3uwzuL9OqN09D0Jvgf1Hc/K8THkvUKTDAD
         wh6g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797487104; x=1798091904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=NQzp6c1iDU0I61ym+RQUzXWiuLbGAzyHF2yjIyz1zpQkS/6loGSo5RhTpcGoeMuNxu
         mvcEPWHCHkyczLcZVb5mR3LXUfLsOJnBIDlTSE+4VqfdghnkyH3jlT61S1/QLaeEDT09
         WREUuB88LRDVG2jtUw9s8tyxQPupSUWIV0msgJOQ1ZX4fuNyTLVl/+RJgYiEicBYK2Y/
         jOjgaacTOXkk+uBX2rWl2zpzDuy/sVowuWeBtqcmFzvi3Vem7kMHfv81pIVuzXY/eltJ
         CsMpdp3Npc5CfDtJqcxgkWno3tXGUx84Zapdu5m5ce4244x2qYmINjheoDfYuFM9bJzV
         K7vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797487104; x=1798091904;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0Xvq36TPb2IHkJ/evNO+r626O07K80kBg4+kr89pY0c=;
        b=Isyd/L1FftGZ5kqW6TWq1LDoqkSMRIHJYDh/FsItM3dlH5yr4HO60hn/VDhlF2lKMs
         jJ1qPd8ZHAnw8c/jnn9UEp3PLw1eXB5t0S/+SbDZaAY0ADe+6e9nktRtLv51uutLu9ho
         DMFq8ZWBwo/IJuQCzsfSb77/25qQrbrwi6ERidwPjadC5GGf6K0QW32qtxPX/I8bxmP0
         9oDHU3jnqiqEkCZ+X03Hn83yUTucEJMPyw/f5uLCrITRN/qK2PdUiyD6d6OcgxbInRHY
         6sishzJVeaSwx+6xStAcxW6Kz/OUkdh0uX7PhE9M8HD7HUDdfvcwAve2mD47nkhKCorE
         GHww==
X-Forwarded-Encrypted: i=1; AL+hErHxyS8Apg6pfJ7xbp5vF8p3pfxdf4dY8csk8woelem2mXJhFASH8bcmF5lIB7a9nU2UyDuhD1b6Xhfh0jWamd0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGk2+OTHs/o7bgQGGXHqqeoSLvncL2KKOHtjZcQI/QiQtkzygWX
	uDq5Rix3U5zWgvhJspM5v0LspqJNYAeE5hfp2ryK1Z7aoFGoqkWewA73ys6QhHVmGcuZQPsPDjR
	StXp0t6DOQabnBUxK+G0b7ImbYAKgos0=
X-Gm-Gg: AZFdTZcoR4dbRPAYjcOhqOwfkd+TbQIsEjBqGjTsZB4Bh7CwNA0yIemIEHTK0SzhxP1
	1oRCWJanumtJFvC8WzBoe+0HGU2qo/j2JRqHJyAb2+JcE0QHPglzu1Ut9gPQOmvLl3fvDne+bqL
	YM9mBNfBzbn3NdKVsztV2CandX+RherT5BsuA4SYfGNu02L14MGdkWPGFp/Hfur9G334QLGJL/7
	VLxxDV8TiWKTIZ1EZHZTkGDuTDpLzrIiz5zQQpneG0B+mX7jYM8H7Kxqu8Oumr2LXk15m48qH44
	sxb0RGD/AOe0d1JHc+P4BItAURzts4LsrfZwlNsIRfqtxd0lwR83LOnOc3fqLCl3wE8Lo9Q+8wS
	JRfYEtT60UE5xYns5Ky5Skt3m4HnnStE+nRw0RdJnlxTuksvN/Kiq71NRWlgFwtUb4DzwUEtQDX
	sxgPqtI2622tEyuiFaelFVgOgAkogmWCPaOYSxI4Q5/94LeeFzBQ==
X-Received: by 2002:a05:6808:6616:b0:57e:8312:4dc1 with SMTP id
 5614622812f47-582732bbda7mr474916b6e.25.1797487103628; Wed, 16 Dec 2026
 21:58:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
In-Reply-To: <CALp19vf6zng32xdyXhDMGQWjuUd=KSNQ1bWXOyYHBX_xZTciHg@mail.gmail.com>
From: Aveline Noir <jm5905938@gmail.com>
Date: Thu, 17 Dec 2026 16:58:12 +1100
X-Gm-Features: Aa3M54qNtcx9Bj9rJOjcRSByfONvYAmeGMY_UeLPBQcl8Wf0M4kJl0TCfaRZFvo
Message-ID: <CANOyQmG80mc7dde8xLatT0K-NQgjAGQE3hExojwHan7O1Lvxew@mail.gmail.com>
Subject: Re: [PATCH v2] selftests/damon/damos_quota_goal: warn about untested scores
To: cecwxf@gmail.com
Cc: sj@kernel.org, shuah@kernel.org, akpm@linux-foundation.org, 
	damon@lists.linux.dev, linux-mm@kvack.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi saiph,

On Thu, Dec 17, 2026 at 4:51=E2=80=AFPM <cecwxf@gmail.com> wrote:

> Changes since v1:
> - Warn about remaining scores instead of failing the test, as
>   suggested by SJ Park. Drop the workload exit status check and
>   the Fixes tag.
> - v1: https://lore.kernel.org/r/CALp19vetRnyis9hqRE-Mw0FXjYPn-0zDZXoc0xiu=
J6z-V0uUXA@mail.gmail.com/

As has previously suggested, maybe we can leave more time for others
(say, one day) to review
and comment before posting a new version, unless there is a particular
reason to expedite it :)

Thanks,
Aveline
