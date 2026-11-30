Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796061655;
	b=RVv9uQhymeOBYoa/9BfuyDgW5vh94YPswu1WKO4PX/mMBuFZVOAYwVpTGnwqOKt2lAjG
	 15heq38q3rcKh9nonJtxG2jwLM/+igX44nTO/SCA63qJON0GUdK0A6YokG2Y52Y6pC8fz
	 gGeku1eN25sr8dGVWK3Qojq1PINcMzXrLfW9cwBfXJr0NhkKkpSM+kXEa4PfKGAyoD13p
	 fOLL+66XDFRrE1pspv620v6BPNxO2b3eWVN6PlVDq1SjOj5UQ5JNn+/SRFKvgN81l5mOp
	 uIiHxpkiO3xZm4KqRsnGL6hMN8zWREkSkVVgdXs1lpQJj/rDsEL1AGoxrv8b+cf6Kdg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
	b=SH7jzBrrD7khv4Oht7DiaNN8JV/b7lulb1+h1ckI2gGuyYR2lRQetkahQ7mNohEqKzOl
	 eLodhMO29/6Ha17sZQeKH2yfDNN0Qn4SE08gubJMoktzW2dboSOi1x04Cyaiy0g+Wanmb
	 9OJp63ZZcWSi3EbTwdDB1lUU/KQ9swR8xh6lR7n7q9qZF3869fwetNRmplR9qrXDQyNYR
	 4ESBNKMAtXNpf1Fcwi29qvvgAWkEMlsIDv16LTEFiUyyx8WK5E254khmRwt6XHKDYf2YY
	 mHoCwZKumpm/Rv4QjI6zYW9gBjug1pTlTGsdWFSpIoP7OYnhCv9Oeeyj4Kl9AhmrDYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F19B3606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F19B3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=PcYyM3ac
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-8628519366eso1017978a34.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 10:00:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796061654; cv=none;
        d=google.com; s=arc-20260327;
        b=qoIBc8AIzt5GTeQ7TCSvqt1JO/h3Okt+HzPS40ShHSwMAlluMOoOux9E8pNt+LX626
         O8t47GqPrvw/yrpyYwkr0vi+7sREm03a2vCXvW01hlFLwEw3b+I8XKw1LexoU5zD9xO/
         r4YrKJRVI40kIMCojtEAcUZ//f9Zn9Nb+rPaoPsrLMb/sn8BbxwZSMmIdRVpDJJLZiKO
         KBgl6/1WMxcpPH/7WuHrXO465BQGgI63g1NLIhTuN90FWhIF3QS3ukwTK1gItHr45R+T
         Tzy6yCnSWGzZZsVKuQnoRWgI+mdovKikrrBWhd37QhdpT/uh38pv28+p+RE/+oakGLk0
         fIGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        fh=aKTTcT4hJHZUhJFo1WjfJg0C7PHsHWcHC1hzydG4zeM=;
        b=KZuLekmDG96QnXqu+Cgqk5iqXXCP1fMsKPRbR8oegCYK3HRUTyNdeiUnamUrA0Kr1k
         hkTDAAYT8znuQi99XkXZE1/5FsTlVg0DU5Hm8GLYzuoNrF4mWRc18HQH3C9AOUPT75eF
         NLIz5BtsziKH8VSvnc6iaBPh/pMrNj9mmm1LJae5VpTJIO9vxN+TjHCg9kbX4gkaa+fF
         GDTporAJCSiHZZrtsMm4UI/mCGhrt9Ip9h9fyGLl6plqvkoWgPTb+9YzTDGQHxezTJF2
         gEW0SMcgaCmc6eQ4G3B0WTWpkw8WKdL0AR6/SLfIXtl34SZuB7lU/f0xss6vV5iKd1mE
         UfUQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796061654; x=1796666454; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=PcYyM3acr0IaWFHNcEJ2bq82gTQTei2O+xfvbobVUhhPcT+5qnnfQM72wWH++Xnz2A
         xiDIIECQzX+TEvXipQS+rB5xehyvXo4dFjU+UOMTdOydDqx8amwirVIl1Mtord+pwYQk
         ZZINftCEHTMXuWEjOfE7Cr0lzG7Kalh2qIhcD5Mna97Y2xMoCsWh125cTCfCu2Aj2dU6
         0r1M9l5c+R5erHtE9pusNEiCCOGmg+ocRt/q7fBPn1KD27t2vnxbeAMYMUv3fxxUSKF9
         QKI9YW7MqnhMReRJqrfewgBJ+PomFdPWy2YmTFR6LpSWXPlUF39LrGFlfpHiXFjMwI/O
         2bJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061654; x=1796666454;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAegSQvCw3SWJ1kIcYmb3LLVwdoXYJaF901YAxOB87I=;
        b=ANQ6zclsu0JNQCh/E0ZR3on96a6YedDTmYBzjkxIMxzbYsHB4VMNM63Skcf/yUSiLO
         HmmAozdsAPdUEky2KHZMO4kLvx/6suK35pEM89oPsdsjPxcWDxkCiJ0l6T6I3DmDrNFH
         iO5UlDgdSdwZDi24L41n1QVPEa7ujAC/s28VakYAQUsHXUXPRZQwbVOTg1HQ5k9FHyW+
         6SBBDRh4znqL5AptyMFPEFoTamaFY2b3RyQgZ9vnIv+kC/0TMTAx6RFbOj4HGHPHu7TH
         ieiEYk5LHKMe13FfkSt2w8B581XPEUxSp3hIjKAyXQ3fgBafwTjPc6vTFiWKKNnxPnPS
         k8Ng==
X-Forwarded-Encrypted: i=1; AL+hErHEIVvGcE9oNZnbr7gK7aafO5belzpQUwZ4XTFJqUPLBWWKWyxon8lGBkDwCRaEx/8ABVk1kxpTsv4LH5Iwrv4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TWTtn0XywrVvqR/DDHAvemZAsv5opfJRegs+fu197i2p0KX00
	H24FzgsBJmD0ecwhl/3a8EV0NGM6d8B7WxBe+DbGCTDVcie/CDM1NItkT+yZ7RUZMlwjbYEIkaF
	QZ7Nu2ZUY5Z/RBYY8eP+Q+8ZOunzOmzY+dMu+DJ/XoA==
X-Gm-Gg: AZFdTZfvc9BTOOJjMlVPcW6wr6wKlIcREo44CZgozW4DICUj92IxSaaIl8Vrq7Byfz+
	vZiwrAiK7yWUjACbKqDCh+UDfsnW+808L/sKpF5XQ93Om5fDBm643MGLJxBTWcvPenTYiL/Jd2Y
	VFzpCd1/q0U5RJ+eyLYJ/AhzWLZfH8BKE4F++oAcYqJ1UbjOMZPRR/zgws1ioY5IZUGIcuq0gyr
	yUwX0+0GiE509QpMuNu87cRSlvgQMbu4Q9q/JfJvUeZqwQyYh16Z5uhYT3rXUUWf5FUijjWrSv5
	jywSzdUIbfJV2a8CBaN4fvELfpGACCHH6ZaSEJNf3iAgX/zvFlUkRmF+r6rLY5ICgQo4eoqRKDp
	LeusujEJcH5CowEck8YmX+zls5Je9u3PMuiJi
X-Received: by 2002:a9d:7448:0:b0:863:6bf7:c262 with SMTP id
 46e09a7af769-8636bf7c46fmr22017400a34.3.1796061653395; Mon, 30 Nov 2026
 10:00:53 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130023937.606428-1-tom.leiming@gmail.com> <20261130023937.606428-2-tom.leiming@gmail.com>
In-Reply-To: <20261130023937.606428-2-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Mon, 30 Nov 2026 10:00:42 -0800
X-Gm-Features: Aa3M54oq1foQOLeTW0UJcyGqoZM5m2zKYQVr4n2yla36O5UP2UJZvrCwsN4WkHY
Message-ID: <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server
 is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 6:39=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> __ublk_complete_rq() passes io->res from the server straight to
> blk_update_request(). If it isn't a multiple of the logical block size,
> the data moves by io->res bytes but the start sector by io->res >> 9,
> so the requeued rest is read or written at the wrong place.
>
> Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
> logical block size or is larger than the request, as is already done
> for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
> can't be requeued forever once a short WRITE is completed by io->res
> again.
>
> The byte count of a READ's data that is copied only in part from the
> server's buffer has the same problem. Fail the READ if that count isn't
> a multiple of the logical block size.
>
> Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver=
")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..db1b049b7ac0 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct reque=
st *req, struct ublk_io *io,
>         blk_status_t res =3D BLK_STS_OK;
>         bool requeue;
>
> -       /* failed read IO if nothing is read */
> -       if (!io->res && req_op(req) =3D=3D REQ_OP_READ)
> +       /*
> +        * The result of READ and WRITE is the number of bytes done. A sh=
ort
> +        * one has to be whole logical blocks, so that a requeued rest st=
arts
> +        * at the right sector. Fail anything else: more than the request=
, not
> +        * aligned, or nothing done.
> +        */
> +       if ((req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&

Are these the only I/O types that need to be checked? Looks like
partial ZONE_APPEND operations are failed in blk_update_request(), but
do we still need to validate that io->res <=3D blk_rq_bytes(req)? How
about for DISCARD, WRITE_ZEROES, and DRV_IN (for the zone report)? And
what about requests without data (FLUSH, zone management, etc.)?

> +           io->res >=3D 0 && unlikely(io->res !=3D blk_rq_bytes(req)) &&

Move the unlikely() branch first?

Best,
Caleb

> +           (!io->res || (unsigned int)io->res > blk_rq_bytes(req) ||
> +            !IS_ALIGNED(io->res, queue_logical_block_size(req->q))))
>                 io->res =3D -EIO;
>
>         if (io->res < 0) {
> @@ -1600,7 +1608,9 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>          * Re-read simply for this unlikely case.
>          */
>         if (unlikely(unmapped_bytes < io->res)) {
> -               if (unlikely(!unmapped_bytes)) {
> +               if (unlikely(!unmapped_bytes ||
> +                            !IS_ALIGNED(unmapped_bytes,
> +                                        queue_logical_block_size(req->q)=
))) {
>                         res =3D BLK_STS_IOERR;
>                         goto exit;
>                 }
> --
> 2.56.1
>
