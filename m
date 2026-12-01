Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796155488;
	b=rM39rLvvvhLCBKueI2nla1iCE58D/fl74aTM1+4hoqr+nxikkEfNmOOZKZVCoO0OMNxG
	 fadwsP9empSa7i6wze5t0y1OE7OnRbQkc/WimXEvaSVk7zzHJ+JOk7SHjWSUbq/HALXxq
	 dDsy5T4UE+UqCb+sFRHAL2lWobQPa0evWyk60cn0tpCG1Uub4QSi1otW0ANB0sRz9aWCq
	 Q38dbM5WTUholE0zwuZqt2Gk07gmv6ioBTaj+gnO2xV1PELc35WjGuV3M8AOwYIcmJyXG
	 hRN9yH5xoXNY3KDgMSAzjZBhAgaZyfe+bkLL5qLIMV6Wg+Z86PCIvm2WxMb6YErmkpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
	b=gmcbmZ8E9ziLragdYpFBsg57mQd9YJOFvtngulw87DFJMZs5+8SbcpRJ/CLm+OchEjoX
	 kKjlB9QTuT1n74g7v/no/OgcIh+hiPM76WYGu1mssAhTqcYSP0talTU9ArBoSo1jE9WIL
	 o/poIQUSHPFFIB2zPfAdxN7mSylEVIg8UB1eve/zPsiIta0L0TxNPBGNNAHhaIG+gKglA
	 4s7kBIg15k4j49HPNJo/dLgi9XWDnFhwohVUHe19IIqC2mq833YE45ysk1fiNUQPtHM7a
	 jlQzl+a91DT3EVNJf8nU5bucf9sOc+LuYtIA4KpNo7jo7k0oESuWDW0F8FUkHJP21xQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=e9vHdgMh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EB18606A31A
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 20:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EB18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=e9vHdgMh
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-57b365035bcso351714b6e.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 12:04:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796155487; cv=none;
        d=google.com; s=arc-20260327;
        b=WDd/LmU3dk1PUNIaecwu0SQNhNcoi0UT6/TJ6ksGEHc2zR4nia6VB0XQyiqFonX2D6
         3JYAINiibrgi5RoF8+EQqeCjcfjwa3x1RjoFy1qr05/gFB8CVeNGJwGRG11HZM7ZJk+1
         x899UIQx4VLOFSif7cw7gcgVCczKOWbFWqwOfpisVK6xSUu38KyIoatBXjyPjenfeZAH
         SzPV7dLpGcOXNWpFxvltn+JXDzkxWYqrAcx/erkQQdwZx713SAz70hLPBMvLyKemGtqs
         2XiCFlh0oYwIhcO3N72WFG67Nocb0nil8rOlAEIrPPGXJQxSZrNQeCrsTgNrylg+1dUl
         1l4g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        fh=OfI8LTcMOkdlTHhqySFRR1Pgg2Al0tfKyHaSXmRGF6o=;
        b=AQNdoQTi/FBsxVSAmrkT3ecDhIiVOTuf4IAgUMW3/AvW9YvTwnAyy+cWxDAbR8Kv4c
         9Y05pa+QNP0jrkcbVxos/2++PwKmLfW7H8am3j0N0IyPBRCviSLAmL3N8DxINcKsciNh
         Zvtt5NtQRals9eh34DreYxQb9j1SXItuPYpH9bxhxJ8XJ2vqMW/fM6wlg6lQ+lyee4ov
         jwejxndqbmR97z3R0zljYaPmHnupU/HyqDg8MHJu2wwa83VmoNNg8HeOB1/+CZR0YxC1
         RfHYr0FkYHsrEo9J83X12jCPn2k+ZDJcuu3RGyN16c/XfARfypCxKaZq+qANFJo9n9Ks
         57YQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796155487; x=1796760287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        b=e9vHdgMhONok8nUlsDWsZsXfoYMYzw6/6DAkbNj24wPHpN4Uh0BzKZTKRwoQ6As7Vm
         /RcHmJ3mYN3M7MOn77XhOe6w5imet1FJOzfemZFFxlZNZ9b9G8br6zYJair5m3sCmCgS
         ujZSjAb/HDnjhfZRga0m1L/JJJp9opyQBDvIaYQMvvuOhHjZ4R8kBkdar1kErE8ftwf5
         H129L8IqpXTyiRHmPKF0NFVGT1YirYXkDpyQC1bmGRJv20GMdXrp9O3IjZilBguoyqQB
         0o/Itp70BEsbGkk8SRo3dlvySIrw8HAwQDdBxTL9cwNnurRYUOLPuTEG02kOz58+MvdR
         IN6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155487; x=1796760287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YwANZPsr/CocnJClQNr3hE63XhkgPil32nMBLQp2xvQ=;
        b=z0rM2Kgv9dp8dGP2fjHdI1Hyz64BS1poGvlrOc2WGBiHvtp2juSOyrpMkDKJIJQwQG
         nmrsASmVBe9v7iLfAFdlKiVAAj4tJPx62z8zieZc+y6kfTQusn74Q/GJA9SuMAAWeSpC
         d06Ptpn5PPFx0plEFpbyVu6n6CqdHcgMS4+WvxvwkA9gPSn0PGD3wkTy0pu25+TQYiVe
         e3r27aRthygvFJMZHPZLYfQ7SaUvRPHgvENiUYZn92Z9hZv0KfoNReGL242CX8GLImR2
         6+j6SypNizob1UMmiDLowpFYYrklemS/GlLwuphX9OpTkWHOBdkfEGpvdYl3ZUlp35DC
         MU0A==
X-Forwarded-Encrypted: i=1; AL+hErG7vnAmEzyYwT8TNXUqfXZ3n6sClEg3KVoxVE+3O6vT9QG4vTGMwPun2JIabe7dUtDyiVyZH319xeiY+4AX84A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/rdI4oMbP2llcKLeSI4qhilCwUQMh143W5ZrkBfx662dExu0E
	alWTe4+EHMJrCxwp53/2WNAJV0q4LgJbJ5PbtqsgF+S4mZFgEdfeL6MlRoXf79EA+ErYVX3Tq43
	Y0/4hwwT5PO5/NeQgOS9owYOtvQGKkU1w7aZhPtm0+jH4juaav46BJoc=
X-Gm-Gg: AZFdTZdeBC3CWFzY520R1iRwI7HpnlRrb3ut9OZgQcgtFlHVLTjLHOp6Vn10kiL7LCF
	flb/7Z+I6ht3LF4rvZF4lHGxdtwt2u7CJAmKqHQDcXERtCSzVz/hh5OGpGMyYFNFqWylapMp2ro
	o9ZttNohTZKwvQIg1VWr+2A9fHetDlK+VPEsZ9IWfV6xg7N+U9OFNgw4ZxsqRwlNtcuLxU5hpKD
	77Tpzanx2sOPi0rWmsx2LA6w/hac9ZvIe+uJfjskbv0CnavBuovMZC5QN9zkLUL9xa/zGRl/LF9
	LxgSD9eBXYY6k5F1GRctRbuSeHpvcMDjC0MeF2ENhpCogl57W8mb4nsgUXuwVqzyIWiHR9Gw3am
	rU/FzdLXUdsTp1VusXh8/xPxfRQAjop+fBvI+
X-Received: by 2002:a05:6808:1301:b0:55b:f88d:baa5 with SMTP id
 5614622812f47-57a0bc9a63fmr63806433b6e.6.1796155487041; Tue, 01 Dec 2026
 12:04:47 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com> <20261201095153.1012606-5-tom.leiming@gmail.com>
In-Reply-To: <20261201095153.1012606-5-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 12:04:34 -0800
X-Gm-Features: Aa3M54rT8npocII-nxcanqRg0eSbNKuKEFD5cE2-wC6urtQB3GK_TokNlq_lkFY
Message-ID: <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> A zone append that the server completes short is ended in full, so the
> caller is told that the whole bio was written while its tail never was.
> Requeueing the rest, as is done for a short write, doesn't work either:
> the rest is sent as a new zone append and written again at the moved
> write pointer, and blk_update_request() then fails the bio anyway.
>
> Fail a short zone append with BLK_STS_IOERR.
>
> Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> ---
>  drivers/block/ublk_drv.c | 13 ++++++++++---
>  1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 5cffd8c4e0a3..3afca4f1114f 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests usua=
lly
>          * don't return a byte count, so end them directly. So is report =
zones
>          * (DRV_IN): its reply can be shorter than the buffer, and a requ=
eued
> -        * rest would rerun the report. So is zone append: a requeued res=
t would
> -        * be appended again at a moved write pointer.
> +        * rest would rerun the report.
> +        *
> +        * A zone append can't be completed in part: a requeued rest woul=
d be
> +        * appended again at a moved write pointer. Fail a short one, as
> +        * blk_update_request() does for a partial zone append.
>          */
> -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
) {
> +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> +                   (unsigned int)io->res < blk_rq_bytes(req))
> +                       res =3D BLK_STS_IOERR;

I'm not sure this check is necessary, looks like blk_update_request()
already checks this:

if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
        req->bio =3D bio->bi_next;
} else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
        /*
         * Partial zone append completions cannot be supported
         * as the BIO fragments may end up not being written
         * sequentially.
         */
        bio->bi_status =3D BLK_STS_IOERR;
}

Best,
Caleb

>                 goto exit;
> +       }
>
>         /*
>          * Nothing to copy for WRITE, user copy, zero copy, auto buffer
> --
> 2.56.1
>
