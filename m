Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155058;
	b=K8yO0MRwu6qrmF3uhBat9QRemi/FBD6Dx9WMbheockogRd5/XixO9T0CoGoP4fAcvTHM
	 +10EcQxZvFERjB4KZtN2zshLH8OPQcFGayKJQio/EoCB8C8kEoSUMr/ONPY/fr2KQOcYA
	 4W4pCChK5MquLXTDIUWG6YPoZ1zMkjOpEB7xez+0Yr7j+yGWGtYFYMCqF41wTBmhKnnGc
	 51r/Wh00RIMe1voZtHq9slCimYfEIFXUP0OogNKgstk16GCduX+m7NDOqJ3HSMvWT2yos
	 z19D9Wnj7iO9aGBcKiICAmy1yu3uPl2glPEatad1ya6jh8pJOWJgZLpa2PIzXxZ2vzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
	b=Ybuieijol1VwOMCaPbnOWVTIeek1gdpsZIQj7imMigEM5zPBjd1qzdCGI7b65NgTNlVE
	 Eu5uj5eFmJP/7jYRl5iDUgiyDhnBx2rw3zfmVjfqwahbh5+jY1+OcwJQC768uv9rKoXX/
	 TLRgqGvQ+vXycfFLXGDyAy+O5sPZBqK9hPXOWzkxguldnRigpdy/uFoQ6ZsxlcAbnd3ul
	 QDMoWa/0OEfP+7n9uEKR/GB5bhg43tZBB3Mmn3J7M8AKVtY7zolmVGYCCsM3z6WewArKg
	 d+skOvVxpf1IQ5EHdDUppNLdJHKx5NvHA+CKTM5+LTi9wlz3+kabL6RcWC24wKFlfWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.44
Received: from mail-oa1-f44.google.com (mail-oa1-f44.google.com [209.85.160.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B251606A331
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 19:57:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B251606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=NRh39e6g
Received: by mail-oa1-f44.google.com with SMTP id 586e51a60fabf-45e59205b91so212897fac.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 11:57:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155056; cv=none;
        d=google.com; s=arc-20260327;
        b=o93FRA9BR0h30GR2+WSvpeWDR2luLEN5urPm1D/8mOHgK41gWhOKEe5MPYQjaPTG2s
         ZeMGwWQ3XR9cMOUefLNnViRFWdE9N3Jwso77Zt21lsYLZpOzepvVvYDESleAaPnJFTUa
         t8/0iTLMzIPScinSYah7yuL+3RRtTOSw/DnS5C4S+KQpLU/UsOfN0rmpINkJD4Dr0cQ4
         wGM/NDs6cYSOlHa8QAkN0QfzJJ78Fdwt3H7dml3mKF3Ml8yiX/+sa5t8H7ujAMK6/mLV
         /YxQi7aQI7s9bSiB7P/7QYIUh/VAsqGC9+/7fNvnIHy1X7aFkrd2Wah4pH/zu+llnixn
         pS4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        fh=+gE9eYWukqno84HVrpwDLqLyqrk1oc01gqYpiOGKiZM=;
        b=ZXogMevRUG1zYMgkfImXm3+nUvzH0aH89jBCV7QMZ0t/IBnXCcCLMm7vU/KyYHaqbr
         FIiLvibmj+iiDyeulonPBcf2XuWBSlYPFa41JcWtTWfoQZivnig3kLs7lJQXkjo5PX+a
         OAkpRlDOZf30TbxbRKrM3Dk5P8e8fBQa7fLtDm1Lx1qs7Tgy1D5OiqXthw952rUGeF19
         aiWeqLFRLQR5Zb2QuSdncCwcgfDB8VAu1lJVCOPEr4RseZKOw7nzDtp62L+/y1x6CnWj
         WkhWhHtNqHogCsAF2Q/43eEABBNKIo2xyTr4sCAWls8turHgQZ/NFF0qJinFe23/JMnE
         2dgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155056; x=1796759856; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=NRh39e6gqyoDWnqZuw+fj/6KGJyNQZUbD0ZgsrNg81sdbInwAVXl1XvHRuSXhiuVSd
         j9TahQr32M38IhMzGsR5+oa8D3ZcTdubUL8B1baI7vUxtgDzy3tOjRYqZBnGd0O84N2a
         uXGYNGiLWufJb9nxK5YMSffQPO0YHON0OoZQjNeE8ztFsnqVzxmysSW9LYJ5xdxB1n4Y
         keN8OwaYGV4him1/RMPrxxZEyRRAlhWdWbkd2mQJF27Vg9G8bhONXWCOQsR/VVmJr4EP
         E8sk4ZlviC3Lo3bYwWSnt1qCN+rhxESznYfjgJocylClQCvCy+DxUcYXrrkldvNIhZiS
         WEVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155056; x=1796759856;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wFnKVzo1cEWR/ighyDI10wi6swTupgW4hqn3H4V2mDc=;
        b=xI92K87hqZ/hH9yMfAoVePG7ldIHcd6ZWooURjpAUOtekgy7PB4UGISKBZjmpylemu
         GHiHmmx6BKbt+b+h9ZvgCBhmfTfY15Q6rPoaNxchMt2yemPvQilLg18BnVaGuq0KPDY2
         mESMJ+xCcu7hKnv9CfkcOJM4d9d8T0nqhPESmctjdW985AxN1/+Km5LrJPBCR7CAlUP+
         7I7XX672JLZiu4dFbcI8hhCwwbPh9f/Z3aF14D0GiWOEOdsbHD/PPdAKsdmBTvoKa3aH
         vleLmThU8P6RN+Ga5eMcyx++XJFpngdJgg4KPBG2+MmOZvY/S/qkwUwtmg60ozxHuBgQ
         5cFw==
X-Forwarded-Encrypted: i=1; AL+hErHJaRlfvmlZd7FwGQCYv5GE3LTkoXyv+/5R6ALRwPWtpZrIjBlkGdlLYxQBAZuoovRCkhOBv/OYFe71wlN5hEI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+K0H1r7XmW5vpqILjj66aC8yazoOeItqMC2Vzng0y3YBo8aT4t
	PJXIi/dINyfgh6PoSH9MO61dkn094WxQQxXfWaQnnOXM6GjSJ0r1sLni05Bs6e6YZ59zjtJVVap
	xg2Gve77qbOC6By63a2XWFQyDbJJ3c4rytEY4DCcXcw==
X-Gm-Gg: AZFdTZeGsGxmsXiegR4sm2pHjhBD0T7teeFrVbeKXv+OT6m8HwoRMA3tIABQBidhfGb
	6Ktvba/JEapGs/nhGzxiefI6Ze0owrZiMYIRPVgynI073encgZ6qPGAM0MncAhr4wxxlvC2LC4t
	0JbNciHbvpzELpDHZuSGuj5kQ1rd38Sn2L8boBBzHGF1vnsBLgQfGIAUm/rGgbKY0zj9exCDT9O
	cFBx0KB1u/sFl7lwjVAkpg9jj4ztA/XoVYYz9oTWuEZawreOc5yE6OuVM1m6KNq2y6L9J8r0j9j
	Ru5kCjtbYdX1224SvVMpxGZ8iu43p0DZbk36idR82kMHN/WYowyqsTgeCEkzlpEdzHtl4fq3l12
	cq8n2C9pKVE3cdTON6e7qfWkVpaH3OnxUlKBc
X-Received: by 2002:a05:6870:d111:b0:4b6:e0e2:858f with SMTP id
 586e51a60fabf-4bc7c888731mr53915987fac.1.1796155056463; Tue, 01 Dec 2026
 11:57:36 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-3-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-3-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 11:57:25 -0800
X-Gm-Features: Aa3M54pzKmNqcfiQUQosKaGxxYzphQvCgjFWKm2UqBx2laGqain9mdCIiAJrA3Y
Message-ID: <CADUfDZpDepoV-TxJZ8=j4+Kd2ounpg6FWckf3tRwZw9NR5CYhA@mail.gmail.com>
Subject: Re: [PATCH v2 2/5] ublk: fail READ/WRITE if the result from the
 server is invalid
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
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

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

> ---
>  drivers/block/ublk_drv.c | 16 +++++++++++++---
>  1 file changed, 13 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 0699f22714fd..1a0cbaf5690a 100644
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
> +       if (unlikely(io->res !=3D blk_rq_bytes(req)) && io->res >=3D 0 &&
> +           (req_op(req) =3D=3D REQ_OP_READ || req_op(req) =3D=3D REQ_OP_=
WRITE) &&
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
