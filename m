Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796197188;
	b=c6Xzbq2NDHpNew81R/ovVGQqcE1Q6TzBuHct64RkZ27lOC4V5XjLVvawixd29VtsBZhy
	 eUhIX5GtnEzliIRWT0+LTnawhBFu4neTEPnxercyGyJmaJYmSy6mbORKELkE5brD5o4Cp
	 t1ZiJL+6Yd8605ljXzFZxvTXumo7xN1qz1bpARJ7APdhVgjBnbcyL4mXMY07Ysgr4UmH7
	 Wxzohi8BeBopSq7EM5gMelhVLC6D5WXQ0rUzv5xVK+IzXJueVb+J5jj84FDvgloFjOokp
	 NCZsqKtt+QFYoMtJtdw4SnJYmwQsDFVOg+ppnyVUwpS2Ag/+o/1p9EejBS/oh7Hl/Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796197188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
	b=qt52Q4Nd/j0jwKZgfvVMgBjl1gJKRH8FdjF0F+CbXM3qYhUrBeKPzFiQGC1+NSzdlQ7n
	 kNLeCcObDH6TEozvhv2Y9RmTjktj6O+XW5QJQOBueyfWS6K1l+wJy4YmuyftuhG44kWnJ
	 FWqJy9dbKgnBFelc0JIaOxU+Scg7XZLz+II/BpEwQhz0/uJVi5qVcxo5Crr+5RKyZYeAF
	 rFWaXkHI1hEx2Fk+JbpQbeKBIQ95pV+fMoPMxFGUJgw23nuwBonZEehMX+sx82hzCnhg7
	 sxL9Jlm3o4nB2pGi+DlShlL8pX73+s4dZEnKaEsPPziiNG8zaZg+8cMcLgI1OSl8e1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QJ66gBiE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25AE606A32D
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 07:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C25AE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QJ66gBiE
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8628519366eso1217473a34.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 23:39:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796197186; cv=none;
        d=google.com; s=arc-20260327;
        b=TF/EuNwmFVLNC9tWDReBtGy6gNCRsJuU/iF+TXu5O2gbkSWVYaTp+WNM/r8JQbyxbn
         NBO1L3ss9HVJ6BhyBPIEL2KIOGeH1dS8y9bPoV10p5Y3M+/vGQxlFiAYEcyJsJaIXlAa
         A+ocyp0QMIJZSiHx6Ttp+zogXGaQJ5+D2OO1PBrHvDSrONw8Sb1qIOlrMynr21RDbd1x
         paQgZNY//SIiwoGUXpziEMg/ROIVi9vTvC6JSYOAA4rJarnfy/kuR1/q4XZNfwRQxw4X
         NkhIn3/LY7BT6fXAhM1Kt+KSzutyYYSbRYaJIJr2ajyOYp4XedkaMNu/p/BJ4Be9jh32
         uZRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        fh=XeAWTnJvfUZ9vO6ZPqvikuAHfXAOuBVz6kL6qaRHsr0=;
        b=JkVKd2f4LYHbSOXsLqkD7dic63ZMuEEGasCtnJsONx1PZcD0wT+Mmiw91RTb15vdeM
         HHUhpGuUD7e6fmmT3jkgHgTHNw1c5hhNuwVjSdnJMcCyaxqbolOCrfZkZsnOwYMZIBQv
         euaVT2OqLwGPyoXx6ZHI8dCnWCXPAz4AR8OXQCsUM/lr6vf0aYBaERSQ0fle+tqCnC4n
         dlSCqBysa3RqjWWgazPXw3DLZI6Ao7HLVpXee1FSTai3EUVLKwbaFpZfJr1FbdYuBT+E
         LfTWf7GmKAqZEcX/EubJEGofUtxkRhZmw+4V5itKjhjYteetYhkUWDaTKi3QxoH9OoWY
         cTOQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796197186; x=1796801986; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        b=QJ66gBiErqbg2pCBfxSvkQ1RTwhs1w/AGJT7zwuglIr+/9laWONiXCMw5FuhmJRwJ5
         qZ4Ib4QkObzOdmLyjNdzz4/ikuHhRqXPNOxMatXy14h4+3CUb0rp6Wf1qU1FT91rAEL9
         OnjTrduuIR8xSf/FM7xvdBC6OIxY/RxCM/uLqzUTJo5oJuwANmTEaNe+C538G0b5f2Ev
         tPDur3o3FJwUqigRAXxLRrY6IALwZIjmjjvq620fFVBnl2NwHfa01mk+buePfbR0SDnd
         9OI1qKdfQeU5ida2Kzv+lprDPC9+w61jf4DGRf52H3X/Etnzbj+9DVRs2tm8eIQ8gI2W
         Xm5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796197186; x=1796801986;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YaP6G1+l3Wyzejwfo+Dx2u11Bj0+14gJr3xLW90st9o=;
        b=R5euuLU2csw2k1HPvluz4+KL6VIoZcjd0yJWoDel/8149uOYpkczd1zlE8F/NCbiLR
         r5Q+YsxM82aT6Aec/FrjiW9RIwbGH/8o/lXBG9WBQfVOL8YBYiiuVYjS7uA+ek9MIMh5
         tOMbJlNrwGQpwynnciTCso/bGubnzcV4bqLlVKDZsCFxDa9Iit0AUkPCCDsDTQTL3wIZ
         tj/LUts9StzBpmL6kKmDhECQyLRazM1Bu4+eOMtTXs3Tp7Gk33FJUg0/IYCtXRqa3/UJ
         cu+g3Tbh7pm76oX96T20qHJuqzMGEWwpjvexAF1NK6RcDUOz8fkO4kIJRyteeml71RfC
         To0w==
X-Forwarded-Encrypted: i=1; AL+hErGStDG/WBQNT2AaBkFCg5edCmDsEkYnu5Od5B8RmdBUv+zkcm6auPZ2g8Irt9R+Rw+saDNl3RCigVJR6C23msk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rgs028jeLyG0FZKqS85jGTzS3LpHAlUyP+jqQ1qxMD2SODwS3
	FPDIv9yOpVirxBb/NPJOXoDwxNSHOAO2D/mvCD41OjUwA6d8hS+OrOgCP1OWuipCrUuyQwvBCAY
	n4NH43haEFYe2ZHTzuv5/uUD1XgDUiL1NhhDOcbYz7g==
X-Gm-Gg: AZFdTZfAHn6ZxjKP7lFU1wd+mhjsrbYISp2iOhi9PlVfuLmtpZ5ujWBrQKleUSPD3oJ
	sbL4sgKqfKWeCo13Y3UG181MbQftstPvKRqFVQvfI5u15+bo62DJ5RAnpbXQeXQIxMHUTx5cQzw
	mRnW8GWFrMVXIOcL7uXtu5CFhfE5jVeZzQVi3AXNAAwo/cGN8acLLoTkLLseRM0mygQzL3xgxL/
	A7hOpdGQUT/hU/BENl/Ph5wYRFPsFnpWYwnu3RU2I4EbpVq5H54+m+0ErTrI0XUB6wywg+IaR03
	igWFlhDbkmG9VWDEbSOQSIXySEJtLT9fgOCKIj2MvicoxSPQ7E1lUXaoVF84MZf/tpku2IEJ518
	ULk5sRlB34rvIKHVuJKSJV+AtylteeXOuT71k
X-Received: by 2002:a05:6808:1a0f:b0:4b5:7883:34fe with SMTP id
 5614622812f47-57a09b162dbmr55696739b6e.5.1796197186488; Tue, 01 Dec 2026
 23:39:46 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202072705.1288588-1-tom.leiming@gmail.com> <20261202072705.1288588-5-tom.leiming@gmail.com>
In-Reply-To: <20261202072705.1288588-5-tom.leiming@gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 23:39:34 -0800
X-Gm-Features: Aa3M54pChSOPo3wbDUPVevvL-ZIrYXOCq1VrhouXhHHZamBHxWblQ_OrPkZAG9U
Message-ID: <CADUfDZr4M+24Jp94EhAnfN+dQd2YVEXOooGYhcaVhhz4rQwsRg@mail.gmail.com>
Subject: Re: [PATCH v3 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 11:27=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wr=
ote:
>
> A zone append that the server completes short is ended in full, so the
> caller is told that the whole bio was written while its tail never was.
> Requeueing the rest, as is done for a short write, doesn't work either:
> the rest is sent as a new zone append and written again at the moved
> write pointer.
>
> blk_update_request() fails a partial zone append, but only if it is
> given the short byte count. A zone append is ended by
> blk_mq_end_request(), which always passes blk_rq_bytes(), so that check
> never sees the short result.
>
> Fail a short zone append with BLK_STS_IOERR.
>
> Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
> ---
>  drivers/block/ublk_drv.c | 10 ++++++++--
>  1 file changed, 8 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> index 61da50dcc298..ce4a5fe67b34 100644
> --- a/drivers/block/ublk_drv.c
> +++ b/drivers/block/ublk_drv.c
> @@ -1602,10 +1602,16 @@ static inline void __ublk_complete_rq(struct requ=
est *req, struct ublk_io *io,
>          * - the reply of report zones (DRV_IN) can be shorter than the b=
uffer,
>          *   and a requeued rest would rerun the report
>          * - a requeued rest of zone append would be appended again at a =
moved
> -        *   write pointer
> +        *   write pointer, so fail a short one here: blk_update_request(=
)
> +        *   fails a partial zone append only if it is given the short by=
te
> +        *   count, but the request is ended in full from here
>          */
> -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
)
> +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRITE=
) {
> +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> +                   (unsigned int)io->res < blk_rq_bytes(req))

This allows io->res > blk_rq_bytes(req), treating it silently as
blk_rq_bytes(req). Could change the comparison to !=3D to reject it. I
suppose that could break a ublk server passing a nonsense large
io->res, but this patch already breaks ublk servers passing io->res =3D
0, so I don't see a problem with making the validation a bit stricter.

Best,
Caleb

> +                       res =3D BLK_STS_IOERR;
>                 goto exit;
> +       }
>
>         /*
>          * Only a READ on a device without user copy, zero copy, auto buf=
fer
> --
> 2.56.1
>
