Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797391491;
	b=4+WWiTPdEqlRxC7p9sA1aOBB/EPlExnQ/JWkyVg6QEswzlifg8zBourFN9QuLzF49fx4
	 XPHsRZNjCZT3rOq9r7pPTKXhjIRV5F9/nwRekv5YDKSrsJUxWgySH6OXcJkfGK7rrNlOW
	 vyzO45V6ggLNoAHhQ26kfYU3atjL/+S4cG8i2Zcc0pNlRZ+upYySQ5mcorRyqgUYDcuT1
	 FEadjJh3A9acwGAhRgcPaha96mrnusgKU8Oth5tvj+EmDY4eh3Lus7gvesYdgQjwjZkSw
	 p6+bmpcRWkq5sZ7CG02I6yTHI3+GKew//YJSwDbraHzzLrZ9q41KR3Jww4qVx+RjT4g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
	b=hamzuZJJjDLr8Y7ll0IZLf0ussPl6sgRa2s342E/s386D9IJBOS7JiMX/4NImzYpOcQk
	 o+DtsvEb8QCE1dfCyigcnFsTqoI6ZLt9oICqudZgm2UESugQqdNCvBMlSxMm9vEmfWACA
	 93CdQMRkM+HLx4RBWkiWQL6/4+D3z2nBhpPhYgwzJ6tyXImhzBjSzWj7CyhxDo+G+fdcU
	 QZQIEWkzOTjRNoDmjMn5yNK0FeVRl4K0Ki07IcFvHhJzjCps+9EFbxlmqtZr34sjvc2eH
	 7jWwPanapEu+HWNQiQljS8MgsDm4z1vf5m4LDJ2Y05cPH4lHaNtDRzOEFkljUnfCxbA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mQka6VoN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.44
Received: from mail-ua1-f44.google.com (mail-ua1-f44.google.com [209.85.222.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4930F606A680
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 03:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4930F606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mQka6VoN
Received: by mail-ua1-f44.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso415698241.3
        for <linux-kselftest@vger.kernel.org>; Tue, 15 Dec 2026 19:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797391490; cv=none;
        d=google.com; s=arc-20260327;
        b=Xg8LPPO0R5ZKubO0dKnQ1prLseOCzua5E25X1rxq6EiV1uCplR9XL3gfhM05SJhwoO
         AoJtpnMhKQlCAZ9zH4XLhpn9aDHLBpBnIblpgRCR/r6ItpNWvJLP3Zf/KZuXsYaHvzuI
         epqS9eDCPAQsiY9eLLl8Tq17VOHhFP7iGw4uKNg0l9dK+QOxEsGdWo559YlIXwbRkoP/
         vnqZZ6kJIX2U/DWKV4ZEcVWAqNeVoTwUzF9SDJxZaS1Jj/3EzJWrUameZSFDhm3nnHp6
         ZRDQl/FWTmQ0voa1WPqJz5KBhlVxVs9faH3+3NtAakvrWTk6yvmsQw8gGpu+79xRsS7M
         niQg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        fh=kNfPHCvplvbgbtmnw/W9Xx0ssV8CCS7i6Ydn2cH+2S0=;
        b=AcAhf8qbMnElavZWXmeW3KDGowLoK8v777VBOs3kuym1pcFuQ26R2U91kWctfSqDjP
         8G+5dxaS3KZewqTggsMImX3Wfs12xyO1xIloaZuTeJCXvCG3yGnLfscKu+6Tvprq2jZa
         Ez9dPSkvfbC393wuG4bJ5yWMhugf4dDZpYg/QHv5F/FrP35GQKAkgYhp/md3SsElwB8s
         zVaq2u9dzWARc0LAFeAAUuwid0Avbk2uhX4VFTa+TsIke83/gFe+SxdG+SuClltjiF4V
         P7Bp0L9abVnl7QqhZLteJsRgqKP9dS5lmvF0zHoK4izQqXmGMO7mNvdwpAtqqQn14A0B
         bvaA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797391490; x=1797996290; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=mQka6VoNHB8hqjnKbC6LkPpVpocEET+c7MG/Ltv0gTVJyGF4MmYvAEvqkgtwctjkCD
         hLTS6HWj0+3tg138faRx94DinHQPMdV24nJVcobBiMdtlpoWappCLCb9AiKfbOIp2EoB
         YMhChJcaANaGwvA0geFkeodTHHso1G6R1Kx/EWfaKQVIkK5oJJAxtvkhbqGDPqCUHxEs
         zVTGAq38xv2H9q8mN3X1kAT58g1vHviwTHgOg5aLFVB+0+iz5CqI3I+d/tie0cPPwjcL
         k/E1nDirX8Gf0e+p8CZkDpsL5GRcWw9gpH8hLhQvDpdpWVwQz3R1P5smkzrnv3699jmd
         iOYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391490; x=1797996290;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WLs0LQjCII59FeFSTp99lUmKlThitRYN3TbPbG0KtCk=;
        b=D4Nvquu1BN8hpU9XKxghXmmZk+3eQyZI2Up/HwAvXmnrNGIfvLXzYbnbG9ihESV4IB
         PXuiczb3lxsdVXudAuD8czVcnJyi64cUPbxUHx9y+FXzD7iWtzDqxZuB/7JhGBwLLeUY
         lBmDGQYAtaQJ2o6W1IVN95BhvU+zJSZJNEL6qBzTDsUy4WG+kLOhw09/DH1r9m9xmKhD
         HpIIEVFNfm9yZNmDnene+eIqhW4JjRj1h9bfBAQDDWeUzkkfQ+9x/XeUFDADBsxZQJW0
         zJXsVRsZ/0zR0DI9Ho8R3px+LyW9SAUpZhIy5Ik8OQuMjTuOj+WUe0HXzjTntDdL1PoD
         eqYg==
X-Forwarded-Encrypted: i=1; AL+hErEyV8p98NBe/OMmUOkGbC25N4xwZkdM1ouYFA7nbszvJEaqnUOg8tzqIr0/uXa/vt1MZdJcCYZ0E4dJIFtYU3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHylcTtoxXC05TrIPFlLRLxRYV5teW7Ffua+3CgJLTEtgX9s4DV
	DynNULCTgWkdisMsBRXYPriCWzDB84tt7qrU4qlfyWO5W/j0QiUBkw+39SGYXA686ewcvypcBJR
	tXeDulx37LwxVKk59OM6xz3Pn8CjoBhIDEj5UAmvyXQ==
X-Gm-Gg: AZFdTZcDeVp6boFfZS3tXzvcl1nroObkJv9ACuR7Mn6BRJTgN0SyFPNtLjfpvlT0FPk
	20shN85GoM6Hc1j6JZWsMPLyDErei56pD6vi7KQg2d+of7JHEq2oprszDGUxSvGyEGRftNOsHEf
	0CXRTDTdBfFkRYCTmG9kgKNg+aXcIDGKO4Xpw5b2dKmujuCgbVKIS7xdHuuzzo34V0cfI1cQ4pd
	FxhG1yfVgiGptPcsGnl/nvTLidTnMN+3HxlSv+wB5qoRCpOeTi5rd3Wq2wER75Bxi6UX5YXZaaT
	li1FuRPksNlmP+nAjHAlKpZiCPqHWrzaiRXGumP/grm1r2JHqJixZyx9+oOlK+9ZvlUBhzAbSQb
	mjyMmoGbCo3WUfkgSfYIlcQsmkfifSdi0F9jyclpj9Uwyld1XEo89llM5+2ai
X-Received: by 2002:a05:6102:4248:b0:7d2:d194:3dd7 with SMTP id
 ada2fe7eead31-7dbd03a6f85mr722409137.36.1797391490123; Tue, 15 Dec 2026
 19:24:50 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com> <20261117131227.3919c5bd@pumpkin>
In-Reply-To: <20261117131227.3919c5bd@pumpkin>
From: Nylon Chen <nylon.chen@sifive.com>
Date: Wed, 16 Dec 2026 11:24:38 +0800
X-Gm-Features: Aa3M54q4z37xJGlC0jAouxe1Am-EdtSGJgDiXAKnT2pFxmbFwGDg5hmqw_vfeHE
Message-ID: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
To: David Laight <david.laight.linux@gmail.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah Khan <shuah@kernel.org>, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Zong Li <zong.li@sifive.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

David Laight <david.laight.linux@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=9C=
=8817=E6=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=889:12=E5=AF=AB=E9=81=93=
=EF=BC=9A
>
> On Mon, 16 Nov 2026 23:38:36 -0800
> Nylon Chen <nylon.chen@sifive.com> wrote:
>
> > This series adds emulation support for misaligned RISC-V vector
> > load/store instructions, which may currently fault/trap without being
> > handled on hardware that does not provide misaligned vector memory
> > access support.
> >
> > Patch 1 implements the trap handler, with emulators for vector
> > load/store covering unit-stride, strided, indexed (ordered and
> > unordered), segment, whole-register, and fault-only-first forms, for
> > both user and kernel mode traps.
>
> I'd have thought that the cost of emulation would so high that you
> really don't want to be doing it at all.
> I guess you can't stop userspace (they'll just wonder why their optimised
> vector functions perform so badly), but I cant see any reason for fixing
> up faults in kernel space.
>
> David
Hi David,

Fair point. I'll remove general kernel-mode emulation in the next
revision and restrict fixups to traps originating from userspace.
The boot-time vector misalignment probe's special kernel trap path will rem=
ain.

Without this patch, if hardware does not handle vector misaligned
accesses and firmware delegates the trap to S-mode rather than
emulating it, Linux has no vector fixup path and the task may receive
SIGBUS. The S-mode handler would be an opt-in fallback.

I'll add a user-visible Kconfig option, separate from speed probing
and disabled by default.
I'll investigate whether PR_SET_UNALIGN(PR_UNALIGN_SIGBUS) should
apply to vector faults; today these controls are available only when
scalar misaligned accesses are emulated on all CPUs, so I'll check
whether vector support should be generalized or documented as a
limitation.

One Kconfig question: should this option remain available with
RISCV_M_MODE? In M-mode/no-MMU configurations, Linux may be the first
software layer to receive the trap rather than relying on an M-mode
firmware handler. I have not tested that configuration. Should the
option remain available there, or should the initial series target
S-mode only?
>
> >
> > Patch 2 adds a kselftest exercising these code paths across the
> > various vector instruction forms and element widths.
