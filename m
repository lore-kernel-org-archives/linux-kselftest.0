Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061864;
	b=0wYvQ4SBWcarK0OU24RLTEAVBeGFG2yhDVVztAU1dPi5xsW27qp5uC1sir44VdhjWpmx
	 UxeD/h6ri5N2l0AlcSCcrPRlKDDDKZJuCvAI+0/KWGnWLQT7aTeFMFAzjmZYiqER0z5q9
	 Oit3nJRqr7speJgmK/BKWN8DO/5Li3fUHOC9lN9dRHqb8DmrIUxiq517zouiB3MojdUjR
	 JLD+QPwnJYL2kqH4jaX99C9keCZ0vRNe/8U9s5qHQKwhEaando/Dh7PHnV6NDnLJKzlw0
	 vg7oUWc5yJ51EKqWkXN1S5RVVBr7YldzgUU4FF18pzs5JWfVAG/M5rdUIFtRZBlN6lQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
	b=FcHKq2dXTz8JIzYSKwdJgRLb6MUXR2b+wiP0Ec2OZuN1x+Io68Uje8nwHV9NRxCxcLws
	 sOSsqvnyrcDFoSz4YpaXPgWa7EOXh7HHaGXQEBoS6jB4zdxi8qhufi52QUbhiZzg0xqYu
	 hEOJaZCjKPDoyX4avs7kelh7hSOUC04lCU5/nB1o7uGC7NHh9uCFoUAIJA3wo+CRuF2NS
	 31DOMtLIFXe8ixIsMHOo/YKuQ+iiooFBcReWKy9pGoz7LoYbF5lCxFOOlk64PbkLvrv06
	 +UZKhsEa9P7V0gArAMR1SGA2xnGOJjitLKKZuB5/T8YDHMFyCIPP6CqBry8lNsVyxTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=EufefulY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D83A606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D83A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=EufefulY
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-7f421638271so1393874a34.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 10:04:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061863; cv=none;
        d=google.com; s=arc-20260327;
        b=KbBdBusw1Li8TCaq43HUVmgO1iXNsk19F9MKbMJ1uBVusevMVQHqXOeYgokSPoVLyH
         Wtv2BGS6Fw5rOy4bMsMrGbcnZz1PKCzamTOrheCMi209brpFytBEJwOLVAZsP9m0CXfr
         1pbC39JMR1U+atZNwProm13UKq1hjvVXKsxWnyjUMdzhqa6jhrvyRgcnxeSQecwn1d8T
         be387Mv57biRgT1SHQVAI3NlxUy1/mQrVESCxcMUtI1QW11TDUa6/g1BoLuzDPqAgIoV
         16v4f8+VfvSVhY/z2Ewe+Zx8WzePiACKZxdORhN86gsl4UzYZlR/BI46LZLgZkWbttO6
         CTwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        fh=vkVJE6Iy5cXLBb1nihGObep9UQP6Tos9ixu4ekzZx5U=;
        b=DTBy4YgdnhxAR7tq1PTGcx5KNIUtw7Wq0sTK1g2yYIqhmDQ4qcXf7JQWAxg8RXosA4
         +IzXw/mr1qArJgFzn87r/aoV3vAEpVo9rYhjRZ/MF8+5l4q6Zp8OCIsiW3DOpF87DgTl
         jq7ZUUYIpkp2SZdI7WmI7qh1Add2oete/y3JcqnCYXG5ObJhbEjsUi4k3zSZd1zNQvqI
         gKopU186H/584SWePmEHYyI3Ohk9EIB7O/rp1S54mZhN7YSm24ONtQ2JBV6aDhvyNtBB
         KxekQWNAVR81ehBIFFSzYymOsG4Sc0Ipeeif0840sxKucRNeU7M8ftThg0l6zqJ+hZNS
         s8tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796061863; x=1796666663; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        b=EufefulYkyBCuV/SYKThK56k/qa3htCzQW8XW3aWnh/ju9SIqugJjFhBEA1I6S4YIo
         gjosSAa9iqnttI0RyOkfzktUlIfVEizNraoohdW0ILP2VLGUe1GDFYylZOeUQm+418ft
         ASV8CBLmWY6dzs6bElUYZE0MFm8WfDB4KmiwzDYGduzek80Z/5sXtEUQUSHm0AQfIJN+
         z3rbS9J1JFHt+keCTmuINWMfupvVmTLy/LxSn57Q4q2iGJrve6ZVlzbTNbjtysATotI2
         9B3snPdh2ZzYqf/hxJjUUAvMqvq9FqkVQitQt0AdUF+R7VnQEd+uGJJNMjPJ00dDrusk
         Vzrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061863; x=1796666663;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAmPUOAZLkZiO+Oc5g6QCAd8Cwx1KT4ZkweusnhguXs=;
        b=ej8ibQlUjVfW72HTE6VxdYP3dwpJYsvS+/Rm0QTEAZf/ZoQRBr/NikUQXJsiXEIcER
         vHjjmi2v03GcwXXELwkaQHEnrojsYhLsxDC3OVKRccVuCcG5C7+z3YFBNAGwSmB/HhBo
         4k6ScEasX33HoOnI+1Nsk8SHu8ECsnDBJjvpkISUpkaxHi5iYVkJ3X+6yTh2zAGc+xFY
         FOqRAh+7/+KDYP/+M362+DsvQYYS3PkGq3jrZPxZ8Z7kQ5F4wMsl7P96080MSHx2Sz5D
         kkOM0oa/cHPUwtPBObn1C37T0KdWbDE+atwB2r6rQVuTXMCtcvVFOG4j9WbQqZV7M39g
         cHrg==
X-Forwarded-Encrypted: i=1; AL+hErFBIIlKnRzogUbXpbNfCIxhwBEFpXBi2wsDAAE1jg9SWRsfdVztSh2hPiUzOALNX5x1whSU3QCAXKet94wsKIE=@vger.kernel.org
X-Gm-Message-State: APuU4Z91UgxU+TBcTiZx/8KUQXyIILOGzVSTzjvK+wpW38+yPUVpI/Zv
	F80RwtEU1CMMPuvS/xY1jJ1dbS0xaA6X4gqPgjM/HXxCIRGlnD8cGj21AsvkoNUYof6KzrzO6bd
	jYy805ObV+U/pDwJqbU4JRABwA2bB4H1gzOtAhZudAw==
X-Gm-Gg: AZFdTZfm/7nqDZp0zLgVW3zyKcb9ZuTVShM17jT4MleghrjW2dVeWhX1Dr4zb60jip3
	ndjdkV68q5JEOHxnoilAeu7CHnnReuBkX/hNQsuuPSIp8iIePpG5yMotO5fmD08LKYVjMH2OKLM
	WHkmZ5vak2ajBOS/OQsvQBfXa9eGKclGFCgeLC+j48MuBfun19LqaKdMvQo7fmJI3MK7OYNysur
	0As8OpxsbPpIgjvjDGf9pCc0yLE1kI9SSaqueF2E8wz8UUL2/xNbucb4BEy+lpQbrNlOkB4TWQL
	HuZC4/Ml/3WhFidDhIBRkNaBd+gkGlRv/ksmEZpDZr76oEKdFb70kT/krLpu5Xs8Q09TZLoJ7nX
	8abB0Z1jdDPJpB9SCPAykxkbOrMItp3F9Uacs+A==
X-Received: by 2002:a05:6830:25d0:b0:862:cef8:338e with SMTP id
 46e09a7af769-86314ee7698mr50057785a34.0.1796061863066; Mon, 30 Nov 2026
 10:04:23 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130023937.606428-1-tom.leiming@gmail.com> <20261130023937.606428-3-tom.leiming@gmail.com>
In-Reply-To: <20261130023937.606428-3-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Mon, 30 Nov 2026 10:04:12 -0800
X-Gm-Features: Aa3M54qiO5482GbJO1wn-DJTyjonTz9mDb97-kjw-OheL4CT0g0oVpX178pyNNo
Message-ID: <CADUfDZoJ+orQWd1U6zdifTkYNrS9MsKosue3vBrOZZ8FVmq0Jw@mail.gmail.com>
Subject: Re: [PATCH 2/5] selftests: ublk: complete a striped request with its
 full length
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:39=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> ublk_stripe_io_done() commits the result of the first CQE for the whole
> request, though the request may span several stripes. The driver is
> about to act on a short result for WRITE and zero copy again, so each
> such request would be requeued and its rest redone.
>
> Keep only errors in io->result, and commit the request length if all
> stripes succeed.
>
> The removed check of UBLK_U_IO_UNREGISTER_IO_BUF only let the byte count
> of a READ/WRITE CQE into io->result. It did nothing for the unregister
> itself: its success is zero, which never changes io->result, and its
> failure is still recorded.
>
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>

Should this be reordered before patch 1/5 ("ublk: fail READ/WRITE if
the result from the server is invalid")?

Otherwise,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  tools/testing/selftests/ublk/stripe.c | 5 ++---
>  1 file changed, 2 insertions(+), 3 deletions(-)
>
> diff --git a/tools/testing/selftests/ublk/stripe.c b/tools/testing/selfte=
sts/ublk/stripe.c
> index dca819f5366e..63e3e9ba3608 100644
> --- a/tools/testing/selftests/ublk/stripe.c
> +++ b/tools/testing/selftests/ublk/stripe.c
> @@ -240,11 +240,10 @@ static void ublk_stripe_io_done(struct ublk_thread =
*t, struct ublk_queue *q,
>         struct ublk_io *io =3D ublk_get_io(q, tag);
>         int res =3D cqe->res;
>
> -       if (res < 0 || op !=3D ublk_cmd_op_nr(UBLK_U_IO_UNREGISTER_IO_BUF=
)) {
> +       if (res < 0) {
>                 if (!io->result)
>                         io->result =3D res;
> -               if (res < 0)
> -                       ublk_err("%s: io failure %d tag %u\n", __func__, =
res, tag);
> +               ublk_err("%s: io failure %d tag %u\n", __func__, res, tag=
);
>         }
>
>         /* buffer register op is IOSQE_CQE_SKIP_SUCCESS */
> --
> 2.56.1
>
