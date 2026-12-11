Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797031226;
	b=aSqEAX7oinQZEzpMnuDwFP7FFeu1WgLs30tMp1O2D+3CQt1UOfwvZyEUFmfp7wjEZ69S
	 dQeOPIELGTLFyirLiwzj6vsi5Yi4gAXp8YsnLpNKWgVAP/nobjjOb9D/cl51XD92UKiz1
	 DnuPpQN0Sr1X7gPgyLZZpSdUWfMRiJOCXdzagMpM46psENKBpi4xBffNnRMZyTEbvOH0S
	 0IIzwLxdvStgZ3vZx+1RQOIkfC0SiYND5jGah/706rKPgez03IML3mWxQii4ZYgI4Z3ux
	 cbyFi2pUSscN/Zkgq4C9tWkD2xhLC3Z+riO0MOF6rJs7AST5XcXPijBbKg5NSfugvDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
	b=kBdCw9HhE1CGa188xbXEfLAoFz7ox5I5zdLihtg5uKjA/GI6hCRJ6LkWy3aF4RHJVoWU
	 SCPgbi32zqr6Mq4Ai1CSY6UZ09LEZF88U+miFcaHe6001wPoan+rj2aV0CsD2PQu3lion
	 gxgC1GVfW23F9xxGVjAtQCxwCnmW3L22RPWAXIxEJA1trSDECPjse5CDbsbARdZ6YCMzB
	 4ay8bhT75jG2ouLkR2FQ1yQ53ZDG3eVRQp1wA6Q1puUthMeQUgPWzl9W0GaM3nWa5kggf
	 6C3sA+01holzlIInTrvv1XMLbSie189Kiu6Hvrhm+4cnlFxSsXWtuqhBuYb7R/tFREQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4ghZlhu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B430606A31A
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 23:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B430606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q4ghZlhu
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4aa5833c263so1045246f8f.2
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 15:20:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797031219; cv=none;
        d=google.com; s=arc-20260327;
        b=YDpcumD/43dcuYP7Ojh4A5SvLgRIYlT8b/qhzWjXaRbhZIKwI1D/TX+PUw+B/GgkKp
         +e2ISQmfxpRDg/BLSHQwgtuKesYX0FC3rwQn6oFXT0mvhUbIZNijnvF9IvxeT9lgRZi4
         GpSouca2ZkV0SQVDmr74ui03DbMMDTGqdRfj4FM7CdQbj3SVCTyhhW7WY2l0wh9MG+L1
         a/YWMxmYEiYovmve/U980unzOhecJTD2/2Krg/kxVgt7wD6DASMp1sBiDy1PXYk6t/c5
         T2zKju+Hfk9O/Vf0RF7diDABKOxy82JWhtJCJxEWMo7Bzb4/+L40McN0leV4H6t+yRoE
         /aYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        fh=HgE5VTIbSUMzSsM/pwk5sX5x/cVOnd1IwGPPrfECnRE=;
        b=sLOI9txU04zXx/DQwDk4yG8Te5USrDE7tOy+e2SdobosYnrJySNkI9urAUnQaCCsoo
         BiO2LRI+GmaO9TbGKwdN/LoMMfKA6glsnT3FWZSjgBo+BRDUAZkmB+8YpPBHZGLa52rd
         6OyUXADfyO0JHuP++7SDcFhoVBzlQ3OVTB3PTeEGjlV4iCxVvzG4B1ZgC8AM6Maue6ut
         9w8zfRbZFkDhk7n59qQpyc71A9WMZGNdmFA2DffREcivuUm4Vx7a3KbwbnHjv/W7P2SB
         OnFw09lbcPI6AAEwCuv05/5NRJ5EC/B0UJumPfWGBikPObtXker0J+rZclR9fi77dXIf
         66iQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031219; x=1797636019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        b=Q4ghZlhuo+nfpw2gK1td3We8MG+/GWbMcm4x9zWe1GzYfB9e9pyK4e0d9VDJLV+BRJ
         8VjYLToX9mcm1t/GjnMDoJpcIAd8qdR331NOR/xZkufu8Dy3RTLtE1Y/QLyxPbbJnyXh
         T5lmIHJr6SIHYoVuBg7wZMVB3qIhxVi7sFa7ukRyjz9yXcRdUbA0Xj0CD9oVM/R8A7Vy
         JYHEKoOakHhkSivZSxU2NBkQjD3cXJJkBDzdVEEHXz2sg4TfqzGvFn0bZ1Fzw767sAfl
         AzT/BsHn8nKmcCM9mh6rId0fVuJsgwJsH7mpXj8yfmj0ym076D4IrZSNEbCX9g+5qv7r
         QqCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031219; x=1797636019;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LC8cucwAdCAc6JaiNhLirawtMq8riBdSmsY6zGJpq3g=;
        b=uk7npVlBkUtQpmDJVZ0v2Gs5/FqtwgBI705kfrAu7fdn91ev1lhv0/o33GhGKngiAR
         X+YaN5IqR+DbEMUCZ20Ghx4Hr05kMO3DYXbvUq0DXZnt9JPZQfS0BmOdfgLOlOz5sFwt
         qVAtPNLCha++urYICpw25rGnh6/SWQz+683KLqfSG8PxK0SNhNPrAkHHpfNT4gk/Fmax
         3xzg9x8CL3AAkXntbTc3jeiwcJDrGTEnXyj/f19/Vb2n2lTmKfcy3ZK08wqs/ldUMXom
         LluZTMFGp8o99XLXdNVyOD8cENTpq04wr/qyg7ZDh/3ZZqZrUBr5v/g0Pk/uithpPeN5
         6GUg==
X-Forwarded-Encrypted: i=1; AL+hErFVV0E6LxB/g4FouD0X2/EEX+vR7aSR461VnOjH/5Fkms2CYO4lpAqze10u+NxzBiyFkdlQa5CMOJfJlMI9QQc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0fKDUwyvVph+YcEwJiZktHAFTNW4rVJ5IItXcmV/UfiL3UBu/
	eA6YNbVV2BBJBeqWnTgzjxtm2mg01rspiP76EEdT2BFI8lfTPLg2Z/cD6MUvKRHQ3QMnr99R/es
	R5fRdb7HWKbo/nHVL+Ob1mvWUZvJ9KRo=
X-Gm-Gg: AZFdTZdaq/ComeLRd3nX8j1A32QV4DkaJSNKgSBAaHdEoycWi5kOryhdVB6OF2kCdFL
	3QcNcYFJHoCS6Pr/cAIz27ngFOvG4CTA5jjPYnUZ8cEP8Cp3Mw3FRYUFADuGdihxZTmFGcczK2T
	ONiKmOQqw3oHRuVcV8Y6GAt3CVCH9dyGjtv5XmuT0gzp7x8v8GriAEOefZNPlRGi52mhrnyBNhh
	0q23p/pqG4Kx+8PW9q5Vd/QvtuYFdied1Sd4/+vl+Kyzhr6zupEPtRZtu5qUhG7BvLvUTHaB3Su
	LNNZgacWio1T7WbX3tjgNQHFVjR/rpsxB08IuwZZy7b+MerLEtkwCOfkF/efSu6iw+ss2TzPZKf
	O1BVgqqxqrPqr47PaqssQk2v4g9qQkPczs9qdUNYJEksNIajngWdFqkspQwjbG7NvtbgcNGK+TC
	9Cik0weViZ+4cpZVwhmExSZAFN68hm/77FtrZ3M6igq+IfmGdkZ4kcEvV16HkN
X-Received: by 2002:a05:6000:1ace:b0:4d7:a608:379e with SMTP id
 ffacd0b85a97d-4e33e88010dmr8491021f8f.25.1797031219596; Fri, 11 Dec 2026
 15:20:19 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <DNGTB41UAI8Z.2YDS0R2CQAY3J@gmail.com> <CAME-iFLKW9L9AJ_R-QkC51wBzC7Ak9XYcpnAFH4VAcadHMNsdA@mail.gmail.com>
 <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
In-Reply-To: <DNHC7ADPQMD1.34XKV2842IJ59@gmail.com>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 15:20:07 -0800
X-Gm-Features: Aa3M54pCFk8EEqYaj7h7XHNmt4fwA3YqleGYSA5L6GtIurdFiwy2PSg6MUaZU3c
Message-ID: <CAEf4Bzb6U7op2t4Z3h=VgkQry-z1iF3vWFrdEzWpS8MZDmmmbw@mail.gmail.com>
Subject: Re: [PATCH bpf-next 0/4] libbpf: Harden BTF parsing and btf_dump
 against invalid BTF
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: =?UTF-8?B?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>, 
	bpf@vger.kernel.org, andrii@kernel.org, eddyz87@gmail.com, 
	ihor.solodrai@linux.dev, daniel@iogearbox.net, memxor@gmail.com, 
	martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev, 
	jolsa@kernel.org, emil@etsalapatis.com, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 12:32=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Thu Dec 10, 2026 at 11:51 AM PST, Mehmet R=C4=B1fat =C3=96zkal wrote:
> > Understood, I'll drop the series.
> >
> > Andrii, one question before I let it go: btf_validate_type() already ch=
ecks
> > the type ID of FUNC and of every FUNC_PROTO parameter, but not the
> > FUNC_PROTO return type. Patch 1 only closes that gap in the check added=
 by
> > 3903802bb99a ("libbpf: Add basic BTF sanity validation"). If you would =
take
> > those 3 lines on their own, I'll resend just that patch; if not, no pro=
blem.
>
> No. You'll get banned very soon if you don't stop this spam.

We do have *parameter* validation for FUNC_PROTO and it seems like I
missed validating return type, sigh... So at least for consistency we
probably should add a return type ID check there. It's simple and it
fits, so I did apply patch #1 as a stand-alone fix.

But the more general point Alexei is making stands: libbpf doesn't
guarantee to survive any specially-crafted BTF (or ELF, or any other
input) and you shouldn't expect it to. But also in practice you'd
never do that, because you are dealing with root-like permissions and
loading BPF programs with custom logic into the kernel.
