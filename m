Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413727;
	b=wzdyBzmD/5ogEJu5qEBrh7ANEKKvpVWWt4Yi9by+CPDzfopKXEB8PGGsroDNkwMAHL7h
	 MYVJTqvkq/t4jYQDsRfzpHJ5cEFroGh2co9XPOEuXP1ITJawucWNisdQ9PvV5+DrKAS5a
	 YcTHsSC4q3R22H6Q927nQKqKGz8huNtfnq6YeYWkRIe5G8d1oTa0Hye1bYyrWn7xPCjV+
	 SbyiwJL8xJ5IfE4Mrh1yktSIJh5Sb1QWmCJADNq+OowGt6APv3X76II2H0XnNKQgOM74o
	 H756j0qYJOtgm4lLdPsFUmDJ8IZ7ZT0/sA3WMTIeOuMIS2H92YlNVti7NBYOOh63vCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
	b=5O6G6UV/Xa9qr+l2iqQ/DRSb69D5B40oP6LCKTfEdBnrJ501xhiP5wr0KsmMHb1ysqyT
	 cGMInL6z57eoOM/6LIURy0YUiBRr2DDPCVhNg/Go0gZiZo7tlKL4cKZ+dCkmqYtnfvFCZ
	 PDqhC5AC9cBWku3v2vt4xhs9QRYjRHxuuzhMRqGg1kGnkdjnwWPPsBOWRIIuRJdmXPSGx
	 pWAN+AfrxNzLFxkau07evtK7rfec/cuCRD20a/9M7rY/xjNR4MJeU1k1rhnZsqEbs47XE
	 ogXA9Z2EwsynxCSucfxA5IIrJFfGtwdlb9Gnl7qgibBqlatH/VsifM3d2lN8R9+A6QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKdM2Ik6;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB49606A324
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 09:35:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AB49606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AKdM2Ik6
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so14513325e9.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 01:35:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413725; x=1798018525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=AKdM2Ik6U0o5C4iohS+G0AE+zD3/x5YwNoBMM+I6nFGkMN+w03mlQBK8TgF0yne267
         7+No55+vfjh0R7WMmlT90nLy4rFMhdEfOTKEb8eno8TywTrpG7kwCZ/wdjtMnzXPsJPQ
         92sXiEX1o3KjvQBNsAaLIL41ntdVCcR/7eyI1RpRebmJ5hT9YrDfQzCw6EAsZsuaj5Zf
         KHHlcS2yhHmUk1ushXAt7Y6lBnoTGH7jFXFXXhNhznxlCPvXpJPtV/9vOgUxBBBzwOFW
         zt/X6+60ScPtfMhfVjTjABoa/yOg+Z6w+9fhCIMA1Kqx23gdWW52Ta8Nki5zISxJr6Si
         Y8+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413725; x=1798018525;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5yfw2hP7w0dcTFyyd8H86BdibDzjyjtx4x37VXeIPI=;
        b=mFcZDnpnAtWGv1MU6lajxEFbxnb2DT15NWHyr1CTv85cBJ8KiaY0+Rbd1hhkwTMK8B
         IBUmYB9p8UNmRDRGSf/SXq1OS7z0CrOa5ZJrV0rRwlqFKs5BdCEcAzbMfUlJ6uK5wGDD
         o3p66fmwVtXhKMZYwdeuqHGO19H0b43BCcFCczQujLN8B4e7W6jdywntpFoP07se7iA+
         y9mi4lOGg+bAquAbXltqfy3uSNWgSAzjWANQblS1+BA6SNjjSvRwW+3XljCvfLBaKTXa
         sVWeu3oVnrtVZLJyQWLGp2w2wle1CARYU/wf1sECHD8VP+TCfqLgPi7H+Ivsm1HGAwzq
         didQ==
X-Forwarded-Encrypted: i=1; AL+hErGXG/lU8kR76c4Z1Bs7y9pyrfy8Ar7UBOXNUa2xPb4UodDvL/G6TzvtiFnxhD8A2GT3izL+6u2wOpe0ZTnamqc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5OKl/W/M4XclgqjZXZSXPIUgxUk18psZNl1qdU70BnxC0vYQX
	ClWolOKeYjdNNiL5tmsg3SYld4l3km2Tu33RgL0zT8UZ8qLNCS3lH0zJ
X-Gm-Gg: AZFdTZcMdQwSpXDgEScyew+JjcWuHoH08rJBe09vGpeZJfjHFGIu22r2Fn7nLCAcEyQ
	ofkBbOYUspHbATEIoo9+6OXLaVf34zYPtKiH+Q4ENeoYYJd8UW1qz2BbKjujRtfPlcNKzhUEWfJ
	xlJZo1Tq0OQo0dtSrzAYW4ZfPKKg3uRgU45I/INrJaIcs/XEhkN9lCwJKlSz+lk6TpvpLb6bCCN
	0N2KM+6A/cerQ48/5Eu5zcvePQ69pbqiySVzj30e9YBoPjfLR0Jcn5gUnuZbRDc9G5ma4PX4zTC
	xJaNWLESTg8QjpgqNPEQeMScIvtLidoovU/c0LzhdwxvfaOVWE4ujOMz8dgZ9LtM5JyQzvkwddG
	5EOYJ6FE7cN90TVuUCTRBPC15W/fQ3myr7jZTEn7C99Y3Sfj6xS2VfBLIbllMscKBfxQ/eoc99Y
	TZZjCwkmXgUJqZ1Wm5k/npdCLmYqicc4in4zLGNKsAAuRXgIG/G60HeWUXJ8cNvTNkuK965Zdmq
	kmdd9+knI1ah6/v6AS4C1HgMBA9vE2iQFvmKcxfTl/Tv0oC6Osbr64TZ/DX8b7pV3uYLlMDQDC/
	11Sj5rp5nrZUpzMu/W1e/mkRlYD3T6mDu6acuz+oXn+r4Ln49ucGUZSvi/s4tGcaZZLyVcxjL0d
	hhrryMUYHOhE=
X-Received: by 2002:a05:600c:4f86:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bd936d290fmr34417905e9.31.1797413725497;
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm123562735e9.13.2026.12.16.01.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:35:25 -0800 (PST)
Date: Wed, 16 Dec 2026 09:35:24 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Nylon Chen <nylon.chen@sifive.com>
Cc: Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Shuah
 Khan <shuah@kernel.org>, linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, Zong Li
 <zong.li@sifive.com>
Subject: Re: [PATCH 0/2] riscv: Add support for vector misaligned load/store
Message-ID: <20261216093524.01043e0a@pumpkin>
In-Reply-To: <CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
References: <20261116-riscv-vector-misaligned-v1-0-6c4d0ca905b7@sifive.com>
	<20261117131227.3919c5bd@pumpkin>
	<CAHh=Yk9G-FcYkLP7RKjK9sEh=S5nsGHZHrjPTW=agMHNCXX0kQ@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 16 Dec 2026 11:24:38 +0800
Nylon Chen <nylon.chen@sifive.com> wrote:

> David Laight <david.laight.linux@gmail.com> =E6=96=BC 2026=E5=B9=B411=E6=
=9C=8817=E6=97=A5=E9=80=B1=E4=BA=8C =E4=B8=8B=E5=8D=889:12=E5=AF=AB=E9=81=
=93=EF=BC=9A
> >
> > On Mon, 16 Nov 2026 23:38:36 -0800
> > Nylon Chen <nylon.chen@sifive.com> wrote:
> > =20
> > > This series adds emulation support for misaligned RISC-V vector
> > > load/store instructions, which may currently fault/trap without being
> > > handled on hardware that does not provide misaligned vector memory
> > > access support.
> > >
> > > Patch 1 implements the trap handler, with emulators for vector
> > > load/store covering unit-stride, strided, indexed (ordered and
> > > unordered), segment, whole-register, and fault-only-first forms, for
> > > both user and kernel mode traps. =20
> >
> > I'd have thought that the cost of emulation would so high that you
> > really don't want to be doing it at all.
> > I guess you can't stop userspace (they'll just wonder why their optimis=
ed
> > vector functions perform so badly), but I cant see any reason for fixing
> > up faults in kernel space.
> >
> > David =20
> Hi David,
>=20
> Fair point. I'll remove general kernel-mode emulation in the next
> revision and restrict fixups to traps originating from userspace.
> The boot-time vector misalignment probe's special kernel trap path will r=
emain.
>=20
> Without this patch, if hardware does not handle vector misaligned
> accesses and firmware delegates the trap to S-mode rather than
> emulating it, Linux has no vector fixup path and the task may receive
> SIGBUS. The S-mode handler would be an opt-in fallback.
>=20
> I'll add a user-visible Kconfig option, separate from speed probing
> and disabled by default.
> I'll investigate whether PR_SET_UNALIGN(PR_UNALIGN_SIGBUS) should
> apply to vector faults; today these controls are available only when
> scalar misaligned accesses are emulated on all CPUs, so I'll check
> whether vector support should be generalized or documented as a
> limitation.
>=20
> One Kconfig question: should this option remain available with
> RISCV_M_MODE? In M-mode/no-MMU configurations, Linux may be the first
> software layer to receive the trap rather than relying on an M-mode
> firmware handler. I have not tested that configuration. Should the
> option remain available there, or should the initial series target
> S-mode only?

No idea, I know nothing about riscv ...

David

> > =20
> > >
> > > Patch 2 adds a kselftest exercising these code paths across the
> > > various vector instruction forms and element widths. =20

