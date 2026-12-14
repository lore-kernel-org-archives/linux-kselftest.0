Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270066;
	b=Dawm+NZDHoHTLGcP9qLc5GT1BEcT3gZZaILwHg7mgQCPU2WkrjS5Th+QibNMinalrwT3
	 kMkK6u+saSJyRmCDZy0RnvNnJkSrDB/AhuEGF+diM/ZZOPmYcPxcZF0EvC/4iFyEs0o/z
	 nBlA8P4c0C+ucJ4AzMJLxiD+KH9s10OL0mhtYZtnZHe227+XAo3opld4ZVGbEdN5KMQKy
	 4MEM4Od1Wapvsi1LBwBmHgkarbq2kyLo928OTcTWk2J2G6MXcJGnwa7QKzIRVfP0KR6Qo
	 AdxghTW2rstpcsfpr2aeNfOw5il2/8Y/0feybsE3QLmOeOAEE+IrwUJUuBqVrIbb9lw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270066;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SbVI8dIIxHO3bRPZf7DN2TD+U0QSktaGEZb/XMiFC4Q=;
	b=H7tVq+037TlotOJPZn3lznrlKbBfXgLMtmFnmOBmwporUiCARVInZr8iYFSvx4F2pmEI
	 CZ0Z+L8jTyITLIVbnN6M9hGNXMcOZ2NIEKyTR2/s/ABnMx41JGnBR5nnbMzJcF0NzhXks
	 BOrqda6Z1ZluG8wFasuCJBvdJGM2qJVoDXXZqIGeDC1s4yAlob5T5n6vA9jUnAiXto07z
	 eUj/ZAtfpVjUztDWS5v6jx1dhT+xvMEWzbGJSlsIrRAbxyWqJYfVc4SA9ny++UDHEyBzI
	 L3n0Am31Qbuc4pDj8mXCnlBzr6fz24198jYs+4xkfMdBs5yZZOEbYnfdePg9EFn7rNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug6MeYEx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.45
Received: from mail-oa1-f45.google.com (mail-oa1-f45.google.com [209.85.160.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D31606A31D
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:41:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98D31606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ug6MeYEx
Received: by mail-oa1-f45.google.com with SMTP id 586e51a60fabf-4bd734cf350so1932240fac.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:41:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797270064; cv=none;
        d=google.com; s=arc-20260327;
        b=V1s0Q0FHS5yGTal847NwkpQkD5u+9iqwF8u+92RqexqEGlYUkQByoS7Hsy8wD1dQV0
         z7+gnCu2dZudT39xUzm9JTOwBjzsNKCX8GVe7xjayB8ER1Be3P7KXuMCTOQ+U2+wyuey
         HZMRCkUK8u4BonMWtq8uiaJQVkb3Hkat/d0oC/yG/bQzDQZ7QzzeSQtrg0stasIBccNB
         Vh72jHKQrh4fsh1Dj8u2z1QbTc8LaQnXFxehE6Qq7fkHGBepnqodiR+Kx5dJbmS4z7Qj
         jibx02AhxMwRDmScz0QJ6cweZFuXJVlh1OHzLGUGfdBScA5iEjrfSK2hv2nMLmVxxxHZ
         zAMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :references:in-reply-to:mime-version:dkim-signature;
        bh=SbVI8dIIxHO3bRPZf7DN2TD+U0QSktaGEZb/XMiFC4Q=;
        fh=nzKNle+WcGu2eCEVsd2RxB8DUrtw05BzQDD9WtsQGVs=;
        b=c5YIFVIxqwval1Km+lL3yVSuCzLW9FmgbDa2A2Ny1oH68Wd7YB3ibXUEzA+yOq4Iqq
         ri7+VOT5Kx9eJTmKQw09zHjLEY4JrZvLlKTosww/2uy0ghJClybzRRuAA5aRzI9G6/kT
         xnQMcQ1Zd/vrb/MBbctktncmai4tieLmS6JgUvtWqwAhDdYPkQt/GR6CfgQbhME2bvjA
         Gf0X12o6R0l1gawbaI3AuKXcX8nX9avgEb4MmCCz8DhfysCRRJdjUCzD7H+o7aygo5Ra
         +RJ25iyFjj2A3+nv4h0xkNUe7hBDHwSrgmy2ohngEH52I+Wtd2sVvQijs4/o/22nJGHS
         77Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797270064; x=1797874864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:references:in-reply-to:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SbVI8dIIxHO3bRPZf7DN2TD+U0QSktaGEZb/XMiFC4Q=;
        b=Ug6MeYEx9UsvF/we1Ig6VHUefrcQohdlp2fuEC/ghs136PuMG53vj8NmM17C/JmpL2
         0xL9un6+BJqREq11cR85EJqYhxlHT+g6erojfxycdAcRN0MyC9I2IvaPbFnfbCQBVE0B
         vofD1X8WH8YcMoJCSwoCJ66ml7N1AyNyEKycuE8fX8NZJ88tiEfdYA9bSJDFK/mrCeB7
         lQYl8ORSzw67gxTMCVbXO3mpSdRNXBBjFCSKa0CiuUKD+CyNIfw/Co/LAgZ2nSChFoNt
         1wS7nfEw0NNlacZFBAbCUVKk/40M77qMtt4OnqsnrbFW9/LvelgsFITeEe/DCb+rVeiB
         Hb5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797270064; x=1797874864;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:references:in-reply-to:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SbVI8dIIxHO3bRPZf7DN2TD+U0QSktaGEZb/XMiFC4Q=;
        b=0maGxN4/yerDydeXkPU/wKk2AGlaSo3e6DiT2zNradAn2GMdSaABxa7zvwq5zt9xQj
         loUM0ezn8YNJQDlxr5xOF3jgBETw7Uqh3M7pKw8ECNvwTHbm2KIAmqwrDXjxEEZowKQH
         wKKPIjjdbERhYpmyyS+/3h095yY/NWopf/I3S1F8S/3zv8ovAuYs6DvJYz0bIza6zGn6
         tzWjd+6RkpVhGXO1JuxoanDjSJKe6LoQ5EZyKgrU0lXhACYb8A7FxvlfruCNV9aeIpgJ
         2dVo27NIFMGKuwhxO0aa1HP6xuqP7vOpII2tPfY+jPAxe/oFskz1TGPJs7rV7hH3zuKC
         ndRA==
X-Gm-Message-State: AB4q+uHO6P7+Ex4qwwAdGD9ETW3GWtbzBjYKPCQCkZzkUYzfU7s7lKqD
	eKjrWswZmZyt4+Ak0tF8ATzqDMqZcUI5vVpfG3PekXHAtig/NQP3heCHbZbOLdRO7GeniSIL/y8
	SaXBAOYToUEGNcD/1qZ8p7gSVKw/adVtG4pNZ
X-Gm-Gg: AZFdTZeGLQwAkz9+Jz2WVOR0Z82BUszp5IKhVz0QCLMbrVaUDhvgurH3UrXgc15iUky
	5+7Wuge750f9mFtJUWxH+HX6F2jE3ehX6yFG4vezbndXe3RhbOrQtcCT2yH4e7TAuoV5C0tPDsY
	Ah9KtT1TF7iNXouDM0C9RpH+6EUolLm2USkwJpAkz56jAFGzJCKtSbrofeeRQBDtXe+yoLwFhhB
	nRT2+R8WikHL1NCVxlAk8GYX6PKhtToBQXzoqk7gHPUkl9JdGg6z9xFOeYPxQ6WNcwvSb3IC8+b
	+B+JTy40l7AdWDuAp2dcugRfuTf1gxV0FUmKehqY0spiOqCi+TBupzVAqgbCNhZFe7pTUUjURJp
	ua2L6YQzs3Vc+1YwDtxAuHP6r2oeEnKwC12gWUdUqUFB/cXDK8zw9frJt+VlCmp8OXgqn
X-Received: by 2002:a05:6871:7392:b0:485:d31b:775c with SMTP id
 586e51a60fabf-4fe2b4f1049mr7639138fac.26.1797270064623; Mon, 14 Dec 2026
 09:41:04 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 12:41:03 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Mon, 14 Dec 2026 09:40:49 -0800
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261201181104.1436476-3-frederic.mahe@cirad.fr>
References: <20261130225324.1375872-1-christian.sagstetter@gmail.com> <20261201181104.1436476-3-frederic.mahe@cirad.fr>
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Mon, 14 Dec 2026 12:41:03 -0500
X-Gm-Features: Aa3M54rRLPQR9iArrX27nqmTw5G7Ez8QOjKqaq2L7M5ZvSunnHaqcPwkCOFox7c
Message-ID: <CAFsHQ-ZXV=uPZK9RGn6+1Ko00Z9CRVvTWia+YV212eOiC5iA5Q@mail.gmail.com>
Subject: Re: [PATCH] selftests: riscv: Check that hwprobe clears the value of
 unknown keys
To: linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Shuah and Palmer,

Fr=C3=A9d=C3=A9ric confirmed that the unknown-key selftest passes on his Ba=
nana Pi
BPI-F3. Is there anything else you=E2=80=99d like me to test or change befo=
re
this can be picked up?

Thanks,
Christian

On Tue, 01 Dec 2026 19:10:45 +0100, Fr=C3=A9d=C3=A9ric Mah=C3=A9
<frederic.mahe@cirad.fr> wrote:
> Hi Christian,
>
> Tested on a Banana Pi BPI-F3 (SpacemiT K1), v7.4-rc5: the test passes.
> Testing done with the help of Claude (AI assistant).
>
> Tested-by: Fr=C3=A9d=C3=A9ric Mah=C3=A9 <frederic.mahe@cirad.fr> # BPI-F3
>
> Fr=C3=A9d=C3=A9ric
