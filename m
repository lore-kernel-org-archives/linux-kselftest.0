Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796475864;
	b=4w+YUp/0Z9F1s0Lc2Um61RsIG6fdxk0qdFH6DgO3tyBTkwbmgWO5JdF4KONOekhw0Tqh
	 yZMg6NK7N3+EwGVzx5Xi2URlxZvDaS1HR2ROM+27AEaKnpQoaaT9xrDx+6TXUQ/xNefuo
	 RyKypefAK+yU+kKnRf/JbSWaf8XJguCscSSl7f6pc2j701I9HselcnAPoewcBHSZrPJCY
	 cAurY9+zNmA8zGYDCUho7ymmaqNQJTAIPoWQEm3xmKF/I4Wytc3aSSYcFmA0ASVrMSUUo
	 ogy8iyuEiaiKbXifdb+E9FA2qPjUxyUIFqAqH3M/NnV345l7WOnk5xzxPPJWO4u7Pww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796475864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
	b=e4hlTXEgqoKpR0jzM9TispFNN1HsArrrYJbTyg/gyHbUYoLe0cbLGkn17vtJhhY/fQB6
	 ZTRx8vcaa3pxQ3/h9fHkP3aH+Kmq0MH6PjMMizpfSYL8VTLNIhVezuXVjTPkHVE4vQpx4
	 EDqlMkDEOtHAuQM/vuX1jZheB47Fm/yWJsMU64usBFbc2xJh92uUTmbr3jLZFNAkstQlU
	 8nJnKdwokPLAIUlIWtLEHRguGPCprqLqWMBKPKQrUOfgBjVuzmICZDBs+3a36ZWo++aix
	 L43gsAbM0ASSnBHg01JfxEjIvafpVNj98LpqVLAsPqmj4iFU9MXZSSqqBbQ1DWILtFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4jkuEko;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A937B606A322
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 13:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A937B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V4jkuEko
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67c246c0c60so2284076d50.0
        for <linux-kselftest@vger.kernel.org>; Sat, 05 Dec 2026 05:04:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796475863; cv=none;
        d=google.com; s=arc-20260327;
        b=qexOK4HyutMCOItzgiRcuCYqWXAXKAGr1eLvwMCnwlKDUrs30q4jwmz3NEQ9J9Hh3z
         RsI0Zlxom+UzPvRMm9h0SbPKZ/RBNUC03KEUX4W30Vs7kGjRXFtoQcy37e94e2idFueS
         GqZOI2RyEjCHnvIhWNbeFGja4xk4GEbXnTfYIuJivZ6Y7zCgkB0rrt4pkz4Y0LeaidEw
         Td5PaXoLJqEY8ELYf4sdmInnQ2rt6NxdRcegOEIQUE1mdKoYjoV53KNaZCVcZHUjnANN
         TuAL0SoSaWXe0rkhkS7vN6LrTTI6iYgMtsfohmVhZzNob62nH5hXwadYbiGoRnjad2Li
         +HZw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        fh=kLIdb58X9AJ032J/XJA0C+iXTumQ7Xtrkg8yrxvxtH0=;
        b=E8OrJR6I+EbyEFTLdV1Z+BTKsVKV9veWOi8aB8XYsKFLTgttF0yWV7WBdJIGQVTzee
         xSmq5shyyHSXISZ/rpVajdUKQMGcPpJNPiyoRbiECgwuN2LV1r69pR1wZ11vzg/V++id
         AcvYxiHn8tNPa3Ba5EM5bK1/k8xT4jUTCE7/pcosKP+6faaLZ5v/DlgcmgDrT6n0ypoD
         qY5xuq4u5YZAIp+SIiiPSrtO1npGldaMxZCrlvFK7ILybbsHBPxZph5mYv75l/BMDs2H
         nUfkqXiJ5rVfDnD5lAp3FOC86AUt6nISayOSTAhKE5l/nYlbu2ljGYZAgxwC9F3LHwtU
         T4vw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796475863; x=1797080663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        b=V4jkuEkof31ujofbWnVcdsezBVW9/xW7DYvdeVu+DVZbwlq8udXLfSGdjhd1ad37ob
         2AOeQ3KxKw4JVv8omZo5k5VRg24Dkw3sFbfVGbIaQdtW+ykr/SnvMFw9JFkYFqdB8sKG
         VZENVrlRcM9gSVj0Mzn16MAqq3aCud7S66/VVnmrroAIIwFYZCWdZXj9xSt/2fAnWM0P
         V/+wKyHROZQFC1SoIkhH9A+T9odloQ/FmGty1vaE22NmElzY1AFXuRucr6bMR+NpPkRZ
         K5CCAG0IQPno3iSylqbZa1EzMvER7jKa/X04SWGocObkSRRArpjpjSnzCA7aUBJrHi2D
         3rdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796475863; x=1797080663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x1oWSYvVUR+O6V0krowGvzOnt606wqtCqU9IAIghfls=;
        b=oknog+/sZYxF95YFUDYqcObY7JfVEDkWhXfVDMTKRk2y4mNQVnjiKd5Ya6pG/mBuPg
         oEbPQgG1Uni9jJDJJJBmxoYnOf64NBoPWdfh2QfzRm2sUisJsc9+avdWNf1TYdMGEncA
         sKS4szJ56UC7BmGHkP9RBytsaPtwlllDyipCPWMg6BfLfBIRIzuU2Ues+KX9SZygksCD
         WE4ecD6PvL4/x0TH/naoIO2xhlp/FT47vAe8XpIrRY+D1eG2ASSlGJba5ybehBAPmZ/8
         yJqAwXAWF9Eq8vPrEhl8yQTdSnY+foOg4tqLUrdyPH0owvOhgW4Omc+YYYPuh4H5tf39
         d42Q==
X-Forwarded-Encrypted: i=1; AL+hErHKAricMFatMDg0kAHInDz7JxnriVUvZSzur/7COcnqDmtbbLtH04uvtObsoBs+E95gAMIOHm7NCjql6ia9trk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIpAerA9G/MA+Ap+Zfh1BdcOEHIEljcKovZMDvV1uTUd7NWRo9
	EKtoCBtv3+I70qO+dZR1lMQls3uJZtzUDZ6jV5n7r4cAimIjRAZRqU15HNY/T8i3IKCjVjJNkgJ
	3Br1TO8U2WlBQK1dZRS9EQVlsksLZw2c=
X-Gm-Gg: AZFdTZcuUdbIfJqRZZIYusw5fw4xhUgyy6V6Oa+8jNlDGWnQiIbzkNzft6pwOJsRknH
	aa7PJXSr67j0NzfKEgj3ulNTl4rnQ7+BnX25Ckuo0L3YTSYuAB+O9yIRUCACzgxc61SLXXWX64J
	BYGC1RNMr4+qEJMrhffUczS9Cy+QxajEaC5qZ6CqfmqJxeYG+P5nyqDwIFQpmMT8ghJS1VRSrLu
	ZnKE/8qHNgCnYBb3DTevz6qUeLU0M83v36izJMD1aLn9utPaJ1PbsI2Ire/RALrIShD1pVGhzsS
	tbU50k37rtQ2Y6mKfYAx+sOtqitWAnRFIDoze2pcaga9/lcB/lZQAB4+3cYmOBqqp6SNUJ2SAON
	9sbGLIeVMm5FMbADCRYR/mBAeRCc7qEQBk0EJzx4EKyxbemhNiYS2fx5YpaxpWXLggc3HmBMNlv
	xHC9u2VhjJN8J/ciajP0t+l3PzYJ7a7mh31yo5jrN1bZTr1y3a
X-Received: by 2002:a05:690e:419a:b0:675:61ed:ae79 with SMTP id
 956f58d0204a3-67f6ec830admr1885821d50.40.1796475862722; Sat, 05 Dec 2026
 05:04:22 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204222623.50735-1-daspreetam4@gmail.com> <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
In-Reply-To: <CAKEwX=NnvDFiLr+EDKiuTUTCC5T3G02aoSue-Kiq9tNFkiB1wg@mail.gmail.com>
From: Preetam Sundar Das <daspreetam4@gmail.com>
Date: Sat, 5 Dec 2026 18:34:10 +0530
X-Gm-Features: Aa3M54px2CYVUJxcO6Q5svHqrYKvkDo6Ab_XGiXKacUZ0GsmIW9fiujNr791grc
Message-ID: <CAJK7woN62PzgzFc8e1L11gpAK+BdxF-+Pp=nPN-76ezcYbcOOg@mail.gmail.com>
Subject: Re: [PATCH] selftests/cachestat: test unaligned and zero-length ranges
To: Nhat Pham <nphamcs@gmail.com>
Cc: hannes@cmpxchg.org, shuah@kernel.org, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the reply. Let me elaborate.

The patch adds coverage for the following boundary cases:

First test: Unaligned range =E2=80=93 Queries a two-byte range spanning a p=
age
boundary and verifies that both pages are accounted for.

Second test: Zero-length range =E2=80=93 The cachestat API explicitly defin=
es
len =3D=3D 0 as querying from off to the end of the file. Here, we verify
that querying from the beginning of page 1 to EOF in a four-page file
accounts for the remaining three pages.

Permission handling =E2=80=93 The existing device-file tests treated all
cachestat() errors as failures, including EPERM caused by permission
checks on certain devices. This change allows expected EPERM responses
for selected device cases (the last two entries) while continuing to
fail on other unexpected syscall errors. The regular-file tests still
treat EPERM as a failure.

On Sat, Dec 5, 2026 at 4:09=E2=80=AFAM Nhat Pham <nphamcs@gmail.com> wrote:
>
> On Fri, Dec 4, 2026 at 3:26=E2=80=AFPM Preetam Sundar Das <daspreetam4@gm=
ail.com> wrote:
> >
>
> Seems a bit terse? Why is this test case interesting? What's the
> intended effect/output?
