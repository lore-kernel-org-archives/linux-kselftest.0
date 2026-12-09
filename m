Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796841416;
	b=ZTJj88rt5xpo83orXtFzhuYLB0eoBk8aDGjq4lOeU9ZgfkOtlQCv30LnUcQa+VxjvzCT
	 Fj6JEuF5aXoPF2AdwFJlSwiVROzlfgplYdHMyPRvYZKdFzIOUzYMTJruDi9Xwer2tQ9iX
	 Ge1EcfFYQBP0lzk52+9UapSXlNE4oIi8q4GTxT9dVRwVLTA6/a0xLvSVmNVtH0sJLlUfT
	 72e8CNtFd+z1S6rI97guq4/Ssu9CCvGemjxHZlXVqZyLoHLLhQHJzVWAFU63F5XqoP4xW
	 hYpKb2b+f49XRCR0zPqPtbCZTWwYXKBd3B239qIZDaZdy59O0OCZ6cGyipskzdhbPeg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796841416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
	b=0bagxaH301E02/Hvx7HFRSDywF0IppcrW6xNnw9oD7jPp0uGqoAl/8nP/+qSjKfDo6cj
	 Mlh9MDNQSAFgujXS9nTcFuvVA5bKhm8PUKxFWWKvR+xT7/2HH5WmdvkJ+8WI94zFyu1Xn
	 7BT04N6fk4EyVLt9BTgw8k3EBHb7/V6w4MIOnbsG0zMT6NvmBedDMdv4l1hOLgkQ3go4L
	 +5xpLrq0gCtR5wzrVPAYrFChLhRQUOdAyeC94EzFP/6r6/1Ch8aiye2UHpQsLAXCB80RH
	 vTQ6nLITkzbp4PyWigcAUe2UKMlW+fWcHoO5dErCcxPrTtr+hmmMvpEk/Y2aCUGbyVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gyi/z1xa";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C094606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 18:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C094606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gyi/z1xa
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so8902495e9.3
        for <linux-kselftest@vger.kernel.org>; Wed, 09 Dec 2026 10:36:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796841415; cv=none;
        d=google.com; s=arc-20260327;
        b=AdRr26X48jSUwOo+tJZ6NltLTLDxIH+/e2n3EdMCIAHVPqy8213WPcJu5L2cIAb+Bq
         /wo+Gj79ei6crmSZRzcMXjYwHB4Gh5sj7xSAQNoj+JjzDp3599VTZSdkhtZ6Tmo+Apd5
         pewt7A08aYtFp0LPmyz3tICgMJyMnxzxBV0eWYpdO42zHeJzjXaTxTqRnZomWbMRm6u9
         HEKHrZOf13T+uj/TPNptMknR+/RciFKXQF0x/ft/y+5S3kQ1REoZ2FZCZCE2uHcMEFiX
         vIAYpQ26X7t3cJqGeLkLlJX2XvfCzFD3M6SOCLi5UhZvxwgNbx4wva+mQwGiA2Dj3+Cw
         OkVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        fh=nB1RIM6Ts0qXaFSWZwWcWYavrp/ACpESYnIQXytMvE0=;
        b=ZIgxo1+9NTB/552mittCD/ryli3vQCus4Nc43ge8qcZYmnsI6LvJ7kghovVIeeliJ4
         EeGM0LfKV7FxwxXnx2IUMDJZsnZqrP+YlxcPYlNgp35pxdCqd03v4OIUWVDyz7GZDApy
         ljGPCNjN94s7W0Yj6kcxT0H77XF+GzM3G11v7zOMtnWrCUblX3cMH7IYfA/6FN0svB4V
         40qCRrjEg9wod9ZQWhQSe6t4ehcOBayfcw4BmRLRLQxp04AHM0VElPEWeHTW8BLILx1e
         fqUS3OgoVTUvEbJJtgk0yQtcvF5jFD5NKOVaMOthggW/P8oZ+7pvwVmcjQKhpiuh08yl
         aB7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796841415; x=1797446215; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        b=gyi/z1xaRWaNWdlZuVsqaVnfv0ot1MyBeMleJg5B/5wpO/RJcL5pvwQ8aRJwZ1qkxH
         ejDHi5C4B40zsYlgwrqjH2p4JBm7+qDeb2v9TOgRYAmlYflK09RYjRVBjmZdBhA7DIWc
         OihiyYAd/bwMLQ+JG+vs9EhIIauDIa/Kf8NramO0FDaAvr2zeIoKNTd2ixLbg3VGX/15
         R3TW56mciPmhGSEp2hbtMNcbZ4TtU2PbBuhONmqsHy7Cxdi0Vm3/I81IsLBP/kcFX+6C
         1XVJjznmTq/ZJgR/ER0iE++3mtoc1/J2p+FDc5TO/stb/vo1qV6zFrcWD8IWEglhGJv6
         96rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796841415; x=1797446215;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rm9cXYkaCOU5Z1CGqm9R9EvWFLXaHmnwwXAnxNyN34A=;
        b=jXUCeid+vQPWnxGYNshHDXEusjfAZn1gKKXfw95Aoko7E3+0orDSHn1gHxQ2arsL3f
         FS/b6o+wG8Uoluq7z4JCJfz2XwahGMkRTfoA5irb1zFHbSyrwz20FGuK7E0+IJ9dStdn
         wnKAuroYjOfckC/a+rDZio4pPl0h2ZxssxD7D0S3O/foDuGs/5DQvtsPR/WJuWMK/57E
         i8O/cCzOfIH/dxDSjSGHfixpXz9A/9be/gShlRzbf185POXs4KRobkXAIO1MfLdn/vB1
         2lUqVsK0oztsMu2M4y7e+Fz99MJ9p4xWzKU36qMy2gkcw7/f51gxu/CZUsDev4uFlrjC
         OEwg==
X-Forwarded-Encrypted: i=1; AL+hErGWA5koZ+3kkzTbh45ruCmt17NU13L344KkSd24waabR/GaVlbEeyHKK85GgyIQK3T5SDlmEh0j9SwP5Sd9a8E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wy9CufvYPDI9hJe0W8yWhX+Nmwd9KzBmvoPe+2Q4RlRwCw30S
	aG2FYpZuSxgvknV7do4MqHIaocLPB8hvyJPFA1hVu4TXaccvtU9fKyL7K19XGCMEzCHizcxa8oi
	+qT3dhD+rufiuzcUAfsDS/c3faAjUveQ=
X-Gm-Gg: AZFdTZfpm65BEY/WuQsAKSnFiBilh0MEU0s6B0CrukVLX91d6Uby+tEcUGeN0FefOFk
	+5bN0iyZ/QBb4FpPPua65hMIKWlXM5lEOmwqQagELi1h9m65q04Vbx4p3eQ4BTM19wLiOe6bmD8
	3znK+8KghGSQ+03i04SJKbyLfseqxSQ+HAPAyE+aQfi2MyCqn+f17EevE7e1Q68T+JllN3DNbfw
	pqV/vC3xpOOlTQCACLiHSJORoszqSmUEjYkT1u9quLxE+8RTQPX/uexa8SGxeVB6VReb2T4f/vB
	PgSBNKPGWdsAUu7Otma98gV296v4J87CdgABowNLXKUt3dsMnSC5QBYSGBV1Tv4yGUr3y5uOh06
	dBtWcWUZx/6sxITzCw1GIcBzNEixiFa9bCdplHIRuFmNXLjgUsjA7LxIkpqbp2JI3hOyB4cMbY5
	XRv6eEPLu409i6uCkSyw==
X-Received: by 2002:a05:600c:a309:b0:4bb:a9f7:681 with SMTP id
 5b1f17b1804b1-4bc0ecc7b29mr57204745e9.3.1796841414453; Wed, 09 Dec 2026
 10:36:54 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204065906.1256-1-denghaowen59@gmail.com> <20261204065906.1256-2-denghaowen59@gmail.com>
 <CAEf4BzaYgGrBnLxRGnjeCK-gEUb7X1Tg8NpHpB4=9P+SrUSUrw@mail.gmail.com> <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
In-Reply-To: <CAH8Ge91mRo-jSJ4LEg4vs_UwPiwVUX4vQWk2xhizSHpbt8pP+Q@mail.gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Wed, 9 Dec 2026 10:36:42 -0800
X-Gm-Features: Aa3M54oEBluuhkVjrpsrJhzIvxjV2-6RoYyPXktXvNVLAGE2owtwT9jJgG8XcMk
Message-ID: <CAEf4BzYqC6rbvtqn5HDsHM5mk-GAB+y2E75BKU6rxDeJhPSCUg@mail.gmail.com>
Subject: Re: [PATCH bpf-next v2 1/2] libbpf: Fix integer matching in CO-RE relocations
To: emerard <denghaowen59@gmail.com>
Cc: bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, 
	corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org, 
	deso@posteo.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:38=E2=80=AFAM emerard <denghaowen59@gmail.com> wro=
te:
>
> On Fri, Dec 4, 2026, Andrii Nakryiko wrote:
> > should we just special-case "char" or "* char" explicitly?
>
> I checked v2 with both BTF signedness values for plain char. It
> matches signed char when plain char is encoded as signed, and
> unsigned char when plain char is encoded as unsigned. So the match
> can change with the compiler's plain-char setting.
>
> I'd move integer matching before the common name check. For the
> exception, I'd special-case plain char only: if either BTF name is
> "char", require both names to be "char" and the sizes to match,
> regardless of signedness. Other integers would still match by size
> and signedness. That keeps the bool/u8 and long/long long cases.
>

I think it makes sense

> Does that match what you and Alexei had in mind? I can add tests
> for the mixed char cases in v3.
>
> Thanks,
> Haowen
