Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.161.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796155442;
	b=x7Q/NVyqNVBh4TqVOV0Jq/j6nCXjUslJbAUOcbire1pQFnBJ6u2oR5ngCfhyoICANSqF
	 3/Sj5PgqLOMqFAXWjQqRgaWXl9qfrgMO1gsjbEjPhR0HrrM32Gi2ZYkB/iveVsUM9YHpJ
	 bCHHb7MQhiuxc5DheLHcq4s9j0t7YYrf3Jk0tvNC9BEPSObHQgeDROsphoEYO6Qs6/9OV
	 5gdkWtPTkSueSLQNoafMgRkWhymLUxgOOMZm5tG7H3tAofYKp3AECziZcvGenYVvkCuP6
	 ocV8LRxssk+s3Ow3JrNGZ8KMgcUnvUIDNB9x/kjqVVET1we7nf+qCP9mP+E2LgWmfVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
	b=bUUrD6rvsKWZE6dFCDnVxFJVHTCj/Xam+oVIE4ZyK1l7uvfCbcRc3kIJ7lFrMc4DdevE
	 4kHfFPcnM6gPccCh2JeyYG+Xwpa/D/QtaNnpUswcHeXRozsXyI6uiqTYCVcS5DcOQhMWY
	 7UF6UYFWNNKos94JCq0vrcQY0x3bxGgmb4/CtFHUE3cpCg9ctr2Qz09KmjvLZi+WwmqQv
	 5Rg1zpYl2dABEbWy3tGCK9PSYWuYXF651rey5SPZjCHJIJ3VPkITHm4tETp2N+SC420+G
	 yhvR1EFxcLOS5Lb7S+GoU9JGqZZD63U40zDGq9qvwG68rtRYOG96U7yh6clqODMhaTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny;
	arc=fail smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34768606A320
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 20:04:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34768606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=X5k0O1ny
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-6dc6099b5f1so699943eaf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 12:04:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155441; cv=none;
        d=google.com; s=arc-20260327;
        b=PVE5leY0TwFnzhOI8XXKoeD9mfvH94MA6LL3rc3VKb+3P4sZs/Kh5LJxaNuYJpGW97
         6bW5G8OnusuDGiOBeGF/xWApki7lVAsHLjbzWCAHNhxQI2dcO0mmrZ/+CPsLaBZeoV93
         euFLw2cIdvslt9C4rxWOCjxrj1eTIRmnjA2c7TqriLWOW2RtscTTl2gE4ReQFDLIxOco
         9SOemMEm2yJawSO5nj42DUbm36T/H1yX7M1qQWClZLkecPi2Ep0w9tqoFVgbW/5GxKFs
         wxwGGzEGIrjb9Fildr1HWI8smU/zLTLXQLsppHYQuzgKGNZf2s96bmQpAo2Uknhqm9M4
         bwOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        fh=xYacHyrWqumyqYhAtOYVnoQgmEH8eEYhPs8e0hWo2Tk=;
        b=qIRK1STnBqulrBDfBKpMIhivKqzU+5NJdBl05pdTvLWVukvT4gijaBYItEkccQizuq
         tGEaGP6GHHT3WWgebRWzVsPtl/PiDk3CGrZ6o2aQJvU4l7DM9T38n7VdW3PM2k+kADcX
         yQlmkpt16a8SYtQ0PXtbaeDsWRNR4McFP4WxcuXd8uhHZw6HQ/aL/t7NG58A/wg3WLe6
         4a3TAJ0DHIynVoFfe53t4KSWJk4U3qko0w6ieyzNeYD/O8fqW4rpzkLPyCCrEV77alwF
         abJgXErzbfsx5FXlNura4/CGmRQbwhOuTP9rNgMxpDHmh90XaeQP38ONJQFIDCq8TEZ+
         ZQBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155441; x=1796760241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=X5k0O1nyhUjAp4HESZpEsV7PVFK8a0udpvAKF9BQ18cKKcMOj/Tid1TdF6i4BSOwl4
         WIeAoEXNkWGdieew/8fKHQ5xp+gMBcHZgUrEM/eK5KsDQBt3ukJqhkNcjsHUBqkpjNOV
         wZSKyap47AMahxLGWGiNObtL1B5i0aJ4ahAffP5YT154NNkWvao/L+sSmjAsLpRG2H6x
         kLpSLHq7LSQmsDyGfK+M6bCofNsmdPVvmCocVr3UCt5OWm/lIQHy7FejMrkN4WbVetye
         3F6PqebaKrKbsJYpii/wCQqPhfKNUBHFkKZTAo6IulvSer6NDDEf0Y9oulVLnrZCBfFm
         Xtwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155441; x=1796760241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UL91ie0tTDhUJsk9XjWtI29VnIa9wskmyCvsE5HtKWA=;
        b=QBFZBG7Vu07+l/XbbithOJ4Tkzx2Hb3S30WU8jWxGjml6VsgXG68v38T5YQ3gYZpie
         F8yW0ooXXniCAOQyEX7lJwUOPQMgNY3RD147Iv8tFUDb0kiKBmSWK0NFnDw/d2sZhjjd
         AgSs+T0CUuOD2dUMxDuuK0zITO4ha97IMNJT45vlNbPP1ZRIZ03swijpTkH2tAYp1PfR
         4HVyjubXIAQmslsgY/jF++kBvz1ijwO/OgQaonrUYIGOmsMfTP1u9ci7DmTr5sFoFdO4
         cUoBvkHL4KT/vC0SLJUiKYwm8b6PaVrwVjEvLw7zV0riSzqYy+lM9YsoxJhrRMER/WmY
         oBDg==
X-Forwarded-Encrypted: i=1; AL+hErFYl7uvGC5hx/hmvaDnPLgpMy4pRH6FpkHjBw4rv0DED1c+thY/zIeL/VJ8FnF7vBBVNAPFZD9WhHxDq8DoiVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ACcbfzXTXUmJnE65qcMRpe3414dgD9TFKuuNy+xWnHd0STWeI
	obHT4MmsZth3xgvmfqmS1DHPbHXoz19Fn+I54O//zSOagcU1lZdyhUQUpNMpJ/sDDZy6KNbcR+v
	J4TEadWuNxoWq2qAvOMFqrhW8LaPPh3ewJUU9DYTYtw==
X-Gm-Gg: AZFdTZcvR8kYdbE9vHgDrkF3Qa4yyMD+62d7GCJF9nZ7+yXu8E3WOH7emLeD+lTP77w
	mWrHB6nSwtNGOhHt717Kottbu6jczoIG8euLBIp3gJvXtyA5A8Y4T9Gx01sv5B1XehGO4rQxWv8
	KYG14CMEGksH9iJxuhC4Z/J07ldJgW4JUtILNIrizjq2AtBk3M/J7La25QM+KtZNRcYwyHPnx47
	Qhq1z8SgfeMLfGrOvhjnzi5nR80hzUAm7w+uXafGb9oJVSJ9hO76l9+Zd9dyOy153SH3depNypN
	k4071JCJk4l2Xqk81algSs+2rMHJUN/OgEZeT3wuqki10lgM4xkcoinSeFBfxnD6dI36yHn5tL6
	Mk51Vrqch5lw9UesibErw8VgbDMimYDoZYYMS
X-Received: by 2002:a05:6871:2cc:10b0:4a7:235d:b346 with SMTP id
 586e51a60fabf-4bc7beaf18bmr42800943fac.1.1796155440772; Tue, 01 Dec 2026
 12:04:00 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-4-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-4-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 12:03:50 -0800
X-Gm-Features: Aa3M54r9_UOegxBqvxzHL9MoKwVNUZvZPk0Wjs7HEsPYwIDeMHMVNkSy3ZzD8is
Message-ID: <CADUfDZpPFiicOpcaGOCgj-3yeFfyuxYUM3zprjT=a7wwfV5e8A@mail.gmail.com>
Subject: Re: [PATCH v2 3/5] ublk: don't complete a short request in full
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> Since commit a8a79eba22dc ("ublk: lift checks out of
> ublk_{,un}map_io()"), __ublk_complete_rq() ends the request in full and
> ignores io->res when there is nothing to copy back: every WRITE, and
> every request on a user copy, zero copy or auto buffer registration
> device. A short write or read from the server is reported as complete.
> Shmem zero copy requests have had the same problem since commit
> 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path").
>
> Skip only the copy step, and complete READ and WRITE by io->res through
> blk_update_request() again, requeueing the rest. Other requests are
> still ended directly, including report zones, whose reply can be short.
>
> Fixes: a8a79eba22dc ("ublk: lift checks out of ublk_{,un}map_io()")
> Fixes: 4d4a512a1f87 ("ublk: add PFN-based buffer matching in I/O path")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 20 +++++++++++++++++---
>  1 file changed, 17 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 1a0cbaf5690a..5cffd8c4e0a3 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1569,7 +1569,6 @@ static void ublk_end_request(struct request *req, b=
lk_status_t error)
>         local_bh_enable();
>  }
>
> -/* todo: handle partial completion */

Nice, I was wondering what that comment was referring to :)

>  static inline void __ublk_complete_rq(struct request *req, struct ublk_i=
o *io,
>                                       bool need_map, struct io_comp_batch=
 *iob)
>  {
> @@ -1594,10 +1593,24 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>                 goto exit;
>         }
>
> -       /* shmem zero copy: no data to unmap, pages already shared */
> +       /*
> +        * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usua=
lly
> +        * don't return a byte count, so end them directly. So is report =
zones
> +        * (DRV_IN): its reply can be shorter than the buffer, and a requ=
eued
> +        * rest would rerun the report. So is zone append: a requeued res=
t would
> +        * be appended again at a moved write pointer.

"So is" seems grammatically awkward. Maybe "Neither does"/"Nor does"
would better match the previous "don't return"?

> +        */
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +               goto exit;
> +
> +       /*
> +        * Nothing to copy for WRITE, user copy, zero copy, auto buffer
> +        * registration or shmem zero copy, but io->res still tells how m=
any
> +        * bytes are done.
> +        */
>         if (!need_map || !ublk_need_unmap_req(req) ||
>             ublk_iod_is_shmem_zc(req->mq_hctx->driver_data, req->tag))
> -               goto exit;
> +               goto update;

Could avoid this goto by flipping the if condition and moving the
ublk_unmap_io() call inside in the if block. I think that would be
more readable, but a larger diff. What do you think?

Aside from those minor points,
Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>

>
>         /* for READ request, writing data in iod->addr to rq buffers */
>         unmapped_bytes =3D ublk_unmap_io(req, io);
> @@ -1618,6 +1631,7 @@ static inline void __ublk_complete_rq(struct reques=
t *req, struct ublk_io *io,
>                 io->res =3D unmapped_bytes;
>         }
>
> +update:
>         /*
>          * Run bio->bi_end_io() with softirqs disabled. If the final fput
>          * happens off this path, then that will prevent ublk's blkdev_re=
lease()
> --
> 2.56.1
>
