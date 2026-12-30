Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798659695;
	b=aJWdAOWmhtzCjGDERmHove5UGV4loP4lDBLtifAYmYW1RM4kyxezrX23BFCVRyErdaWU
	 gxAIg2qzGZ5L4N/th0S8Bk+s0VSF5LwCKwbs8tdlY0YmWbfVwQ3QmwX4OJUVeW/je6Gl7
	 oCNI+e87fpsNAqrz0Sm9TXuAU9lqKKctSP7yKD0e66eMs2Tf7ZLUjv3Whqb/h+U4hVSlX
	 wFZDd6XzsCFbaJSjW+cMgyjCRrD0PoPT2WCap6rTNM1ywc4wlLcbjVS+0SpkLeF6McEGo
	 QA9Ucb+qqtg25E4msK9R5An8kPE53gPtGrYQepzBlKmjhPsvnsE+VH1fRfkdVfIMdVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798659695;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
	b=DzVr2Ewo3lY51BbE86Ifhshpi5ecJmc7fbmOEX6rNq2ji9ZXSzk5IZ7jsvd/BmLTMq2S
	 zDesUtuVit6O7AaBWu4Rw61Ozt7IyFIHYi0zgMQo/E6wValK089xP+kjDZpuAO7IlIFMl
	 RceZVt4S2EUeuMBFgfmiDsyiquy9Cn0gYNUaI1SD7g5LRWWnxr4JCi8n+RuLNRrp915LS
	 C3XHyNAzYQFiN2cJynUCeKTph7vaFwTbjXqSJc+G3FMKi8V+XtpviLhnCSeo2Lz6TwCms
	 HmEE3jLXFZEQo6HadFGef44LtG0C0Y3dfkjfB+xojw6lZZeZRFgqcLvcuS8tXfLS2lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MljJvnjd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098F6606A684
	for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 19:41:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098F6606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MljJvnjd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd84544573so49979805e9.0
        for <linux-kselftest@vger.kernel.org>; Wed, 30 Dec 2026 11:41:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798659693; x=1799264493; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
        b=MljJvnjdNIUZP+Y9GDvyOXJ2wqfXFaZwS0AiB9vnwvmhXHEmiYUonhF6djRteUEaLH
         sCrXTOpBlcRqRAxQpCv4oWgK6r45Mh4C70xnHRzKvWQHHRBysccPa04vA+nj38RycFqC
         wDEcF1BgVFmuFYxBURFi/8pxUXyosQvFcao3l5o3AHnf0/aeO3zZw3sn8gVrLKjq96Tn
         HYXodQ/5HawBajv7JAuHElXp9Vkw+R3X0YEuQ39uYBPIqwb7wletB9l1j8CWy6w+M5dW
         7r2MOglE5G/exFJ1kPvJ8UU/SgJUR1zJMw0uQ2g/v1dbHnHrhkZ7264VPk1aJjYPmf8K
         La/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798659693; x=1799264493;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+cakLnqpC2+EiF/2l25ge6CZQ0LZm5u9fG6CDqLVnq8=;
        b=intna9mGi4PJVj3flQznQ1jKt8HCvqktAJSwTFG8zgbL95dy8obCQDsF9cCCtCxXmG
         qzQNoRTBkc20/5jziDfX9/V10s+MyBiRT34O+2ZXWBdJ9BMMT96eUUDOfjtxqCkDF77e
         Qk6dBcYhbeq8iMtfjHct+6Vpav7wuFspKJhX+4fnrV1laY4SlX+AFgOhLhgT4iZ5A4EC
         +mf+EgFKTsx1+emZQ0D5i4nDcmf/y66HZOjQ90AfxY5pHO4kk4o7Rq3lqeQ8ZVstDWtP
         BE1pOtMMM/8ljtbroBGVFh048COqQ95Cg41V/z//9nLAuEp7bTncEySJwE52WBcEqjBx
         skmQ==
X-Forwarded-Encrypted: i=1; AL+hErGuhYucl4xG93rEuiPRO+ozgpoDz02/bhUpn5KKB5m4mpn7xdng75917GKxkb7X8c6/P5/M3AO8N2FOPxa1DhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVj2cbud5Th9o+SFlQwSe5l3WsY2Xo+CrQR1lyaOAAKbJLB9iq
	THdYdWTPuc3tmlMFps5FW29gE6P6IgtFpijIO509Hqd5hR+CLoP1NoIztCVTykHP
X-Gm-Gg: AZFdTZf4/Fgw2SgTKErGxNy0mNQ4ZPi9p0xs7yiBungsekLKCayDx+dvXtaMS5GzLoE
	516fWq5UKgB3Mh0h0gCTIDLVflfTUGt+UIISEku28asp13oCzGLPn23zrv7MSPfYtNF+ShY7ogw
	lRuxkQw4KJwvAI7YUOvFKdHkAHpGkoJTe7lx7bo0iOOjW/ALqAxATvYGnqiFHresLGQd/CThv6L
	rRPQtHkEMI0uQ5kRGHPOwS0QKC3kbFqUWt6gT6Pj7dtSDtYndT4oHGGQArYA2XUgb15M3R54b7C
	6mujkbweMyJL9aVMYzx8uo9PjzcvjV/NQIv9FzcoU94wKcnL+aADleonJn/ioi7pu6wvwucVFVu
	HG/UdahOmDOIrt7lPex9bT4IUqh0BlK6PaT1aeRg0M0dYdoaloO/4mr2H6ptnJzIAZq3PlVdPhs
	8vlXzf4gsfFtvps7e9t7I/zlI+J95EezZACReSJE1lvYFG7QxuWdkk5e1whCU/ZG+4T632GvsV8
	7WykYXRt+6gECyRPcB2RgooPVbaS7VRPrmiJXvZioQGwZKU9hobQDBFtU1gsswMXhzV5xIgZIDr
	kdV+LYP89WcICE+eTov6lETAUM5JtIVT4/3DR9SayTmdcMfWomanHe51ES9F+g5j62V40/pYUtc
	YJCLHrFbxTok=
X-Received: by 2002:a05:600c:474f:b0:4bd:c336:88d2 with SMTP id 5b1f17b1804b1-4bdcf8bff47mr446333205e9.34.1798659693170;
        Wed, 30 Dec 2026 11:41:33 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm534603795e9.4.2026.12.30.11.41.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:41:32 -0800 (PST)
Date: Wed, 30 Dec 2026 19:41:31 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Thomas =?UTF-8?B?V2Vpw59zY2h1aA==?= <linux@weissschuh.net>
Cc: Danish Khateeb <danishkhateeb03@gmail.com>, Willy Tarreau <w@1wt.eu>,
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/5] tools/nolibc: reject base 1 in strtol()
Message-ID: <20261230194131.5193ed64@pumpkin>
In-Reply-To: <01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
References: <20261230135747.406694-1-danishkhateeb03@gmail.com>
	<20261230135747.406694-3-danishkhateeb03@gmail.com>
	<01c6f84d-4b3c-4822-ba27-86cabddf5482@message-id.t-8ch.de>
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

On Wed, 30 Dec 2026 16:56:47 +0100
Thomas Wei=C3=9Fschuh <linux@weissschuh.net> wrote:

> On 2026-12-30 07:57:44-0600, Danish Khateeb wrote:
> > Base 1 is invalid, but strtol() accepts it.
> >=20
> > Also return directly if the base is invalid. endptr is then no longer
> > set, which matches glibc and makes the next fix simpler.
> >=20
> > Suggested-by: Thomas Wei=C3=9Fschuh <linux@weissschuh.net>
> > Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
> > ---
> >=20
> > Notes:
> >     An LLM was used to help with this patch.
> >=20
> >  tools/include/nolibc/stdlib.h                | 4 ++--
> >  tools/testing/selftests/nolibc/nolibc-test.c | 3 ++-
> >  2 files changed, 4 insertions(+), 3 deletions(-)
> >=20
> > diff --git a/tools/include/nolibc/stdlib.h b/tools/include/nolibc/stdli=
b.h
> > index cccb8922bde7..1d5f2b000266 100644
> > --- a/tools/include/nolibc/stdlib.h
> > +++ b/tools/include/nolibc/stdlib.h
> > @@ -446,9 +446,9 @@ uintmax_t __strtox(const char *nptr, char **endptr,=
 int base, intmax_t lower_lim
> >  	uintmax_t val =3D 0, limit, old_val;
> >  	char c;
> > =20
> > -	if (base < 0 || base > 36) {
> > +	if (base < 0 || base =3D=3D 1 || base > 36) {
> >  		SET_ERRNO(EINVAL);
> > -		goto out;
> > +		return 0;
> >  	}
> > =20
> >  	while (isspace(*nptr))
> > diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testi=
ng/selftests/nolibc/nolibc-test.c
> > index f8f1c30bf5ff..fa605a84737c 100644
> > --- a/tools/testing/selftests/nolibc/nolibc-test.c
> > +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> > @@ -658,7 +658,7 @@ enum strtox_func {
> >  static __attribute__((unused))
> >  int expect_strtox(int llen, enum strtox_func func, const char *input, =
int base, intmax_t expected, int expected_chars, int expected_errno)
> >  {
> > -	char *endptr;
> > +	char *endptr =3D (char *)input; =20
>=20
> This is not explained. I am also not a fan of setting this
> unconditionally for all tests. It is only necessary when the base is
> invalid.
>=20
> What about the following? In its own commit.
>=20
> diff --git a/tools/testing/selftests/nolibc/nolibc-test.c b/tools/testing=
/selftests/nolibc/nolibc-test.c
> index 1ddbe1dd0619..c5819107a055 100644
> --- a/tools/testing/selftests/nolibc/nolibc-test.c
> +++ b/tools/testing/selftests/nolibc/nolibc-test.c
> @@ -673,7 +673,13 @@ int expect_strtox(int llen, enum strtox_func func, c=
onst char *input, int base,
>                 return 1;
>         }
>         actual_errno =3D errno;
> -       actual_chars =3D endptr - input;
> +
> +       if (actual_errno =3D=3D EINVAL) {
> +               /* Unsupported base, endptr is not set. */
> +               actual_chars =3D expected_chars;

Would it be better to check that endptr hasn't been set?
So set it so somewhere 'random' before the test and check it is unchanged.

David

> +       } else {
> +               actual_chars =3D endptr - input;
> +       }
>=20
>=20
> >  	int actual_errno, actual_chars;
> >  	intmax_t r; =20
>=20
> (...)

