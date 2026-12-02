Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796176687;
	b=G/nTBQA078d7aZvQGvoRI7tZ6VaOd7eMN++lGdhtUMGge8RlnHH4srD7nseTA00FWIUl
	 8E6ULSwwO2RZNwuGcoRYEwaiIZTbgFk5txc/v6W7bZiBwlPJg9SE6RGBJNntE3bSdW0pq
	 QvbQyKz6/fNzUt8vtbo2A4riOMguYO29pokQc1G7JIdi197plt15Pk4jGhnCp3+bjkoOx
	 rzHLeH6F4PkE/njUfc+dozqXGkST0sEHapdxvJcvwHRqDUaDEdC6FyDkdeGNXa84n/1A0
	 Tt9a8wDqBgcyGo+dXY7HDEqTZTqpG/Hgjdo8wZvpirsF0zLjcejIcjKl9dbi+leWSVg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796176687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
	b=jJf9Oh29zE2usnkOMpapt3R8KdA1cSiISx2eBdIBg9ipCoMtRe/vhoHyMcy53iZV3QzI
	 MxkjwsrIFFaB9qRbTqRPLUC9hQ6G67BX3D+/SX82K5wfnmS4BR0ArjOXs+98F4r2NCpHK
	 W64M+X5kdIbqLfOkzUlYuxtTnIFC/AwPQyN9mDi9MEtac5oPjb9SJULHWWmcH2CnsdyuM
	 MCmAxu38+Q5QiA7UG0TKP+rfk4noz+5J/SdqLpG7Oxe+i0r8dOYeDSB6y7v+JknarIo6E
	 2LYfx4ibzch3fLXdvVx5kxrsYLrtAK0aVSSv5QKd9Lw7kLYoNqXbd9JjYlAb7vU/5JQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh375mcm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.49
Received: from mail-oo1-f49.google.com (mail-oo1-f49.google.com [209.85.161.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6947D606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 01:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6947D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jh375mcm
Received: by mail-oo1-f49.google.com with SMTP id 006d021491bc7-71ad2c6491fso6947807eaf.0
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 17:58:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796176686; cv=none;
        d=google.com; s=arc-20260327;
        b=sTZQHyfNwAcWutofKccR6RoSDICo8K9WjXHkLNtlmP3G/scjEO4iPYfUKpAAIEuOYH
         rqEC4Ce+5+3K0TftCM4Pv4D5AX92yB/Zk9aNOSm8tTIji4HXQDBM0YwITdeBlmi7fQQg
         nfQT+ueuDW6GuazX+yjwJYJun/Z2bMyTvo91PmnVLarD+GpMfjiy9GP2jOniEY17mfh6
         oQBR/nTviMuZSnFebd6wTWWeeS+KmMD0J842QjG5+H1U4deLanysfKx7iNR5KuodP3Xi
         1f6ilklK5saBuqro9E++WEpKcKepCsenux+P52H4bYeQ9CK+L18151gwgpiioZ00zNKp
         2vCQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        fh=xeWnmvsbfH5iClXyLUDNzFfNnc9uvqUAhsAHnYFJmD8=;
        b=KhDe9FCuPVUpdMhyRyw59Ue7Epe1AH6v1E1YJ70ClU0col0l+98qtDBnNqPtc67ZTy
         2jhsHBJWY58pzGPJPjXjuBolXmyngU43KAjmR+ZtRakZGGIoNv7tNaFibReK+g8YhGOs
         mnb6Nl0pesaNbc+VodIpwcHHePjdTrBXSn674TzJtearR/VWCD3biz8bUWGfEwYnxTrR
         HZR9RZJWXaZu3aWs1+6J0UuDz4K+uIsjd0Gcwv5hbcA4m21+3+FE4kDRLCISzBMFmj92
         3kEHOvjSD3M/WJax+b/HKDl05fyoQKfkgeP5IGkipqFTrndzPxrjFvxnRz1Tozz9i2xU
         46Kg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796176686; x=1796781486; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        b=jh375mcmRiXMhpa/ySmNZjQiN6YIaYyohxpUOBbskPbLSGL09WINP14bYMMhDZeNlH
         2pbECSldOcqSSAqHFwPB+P76xGVaneLsoncFDQ46nYg8wXNmvV+nknaz9EbFXM9TAXNO
         g3NKW+yULkarLQrOd7UyWzoOXEgjUKv/2JycSXjCE/tdZKsQVWjmS6JlfgOI1Uu27kKe
         bI3bR1I+qPAQnVqEbwWnLN6Kkdc9FYDt50vdO8dTC2y2oTheOw5oe/lDThMYVXE9yBdh
         OV3p2QO/5bE6HEsHREWznnmM3WTkDudcT0ug3rfWMeuJjqRCs23iBkxNJl890Kt/KhMT
         JtUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796176686; x=1796781486;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=soMxYNVANi1SFEv6b7s+KyV2En9qn4VvNzuw9b0okcg=;
        b=f6gbt7/zorIkDcjj7gDJc6WkOg6JBCmICTZi3T5USgzbc2xvNFJx10a2IpmzYYGizx
         5qeVvZKHYo/pzpBfy+VJQRXTmsmyY0WdXZB4UbX7ADbEWAZp9gFyE12X4uVbf9HcERmO
         k/ehDP7LWtA9i8G1vSfqu27Tq1peMz+2DzyRyaFI7x/Pe0Jj/MZPq45y7K/Tv72zeiHO
         Atw4Oet+TTOm0FWRhwKzWv5vwVu+vmpQykDpMzmmIn/fl0Pt5LFy461SRN52NlabpwAP
         JIuCjqr8BoKAhLcMri5ROO16s4tMOTsbgaWuq6dP7rvy+kMcfNsvJyXbFMl0G5dLExWJ
         5Xig==
X-Forwarded-Encrypted: i=1; AL+hErGjC1FZEby1HGDHsmJJXgN9bgdxzDeQoi1GB12xDD8o51xe83OfZDvFy2rwPAqYwHZfzallXP6blOmNBAC/zXw=@vger.kernel.org
X-Gm-Message-State: APuU4Z90woiXGICEU9IzxA1BZZ9BVAX6Z29EV3Mxl+5k3piOx4yjEVuU
	XyE/CCuhDBSsqlVHC6+w+dXxPTr5dXpSCTxJMW07nQSLuLaEeBGD/UDhsfdsbozrBYTEhXghY4g
	tXTSIznoriramFAa0GYJrGl6q+l6YLOY=
X-Gm-Gg: AZFdTZcHFq1rgq++dvE3INI9BMMI5JgJXRJI2WYCyhA4ZGP5u+EqaVcLKaqUTUqDTvC
	k7jktQBRc07MlzpuS97FbRST7Q3XDGkORyB9NPFeXrD3Fu56ZRRV7b5JPyVZ7Il4OTa0XP2rS0D
	4h/ufnGKZ+Xd9ZE+xFqKN9/HYzB+Z3On4S95LSn/w6v8ocWK3K0ZVjf+d48Q7X9WBcglQew8j24
	92XnKEwoqCHl4ZeR74d5fHnHGIu+99EGKgpfU25idMaYHYBTJRuq1XqiPlihqpvG3ue1SnaNEnr
	j00qJXyviOzgV+6+CSRh4yBguuIZmzXbPuJUD3RP8mcYHHX6x81SUsiWRCucKbc1oD1kqewZxeF
	nVsyXR712I3KjwYLQcyS4JGib06zWbVKSV4sow3uaUizmY+0sd0jkxWfEGk5L29b+bef+honNfl
	Dk57XsgmyaUD0CFxJPBr1mDaoIu1l+LV+r6ucR
X-Received: by 2002:a05:6820:350d:10b0:71a:f167:1cb0 with SMTP id
 006d021491bc7-71b39619ffemr16433298eaf.45.1796176686356; Tue, 01 Dec 2026
 17:58:06 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201095153.1012606-1-tom.leiming@gmail.com>
 <20261201095153.1012606-5-tom.leiming@gmail.com> <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
In-Reply-To: <CADUfDZowWKF-Gw90UpX-NnE+t-5mzpVjcgdzDoxERAu_u46-4g@mail.gmail.com>
From: Ming Lei <tom.leiming@gmail.com>
Date: Tue, 1 Dec 2026 19:57:54 -0600
X-Gm-Features: Aa3M54pOn_qmvmXq7DSpg9J7DWJEyYPfEfe-0Jsgh5doKgWVWuPiBvjZZsafDFI
Message-ID: <CACVXFVM_w=Z9+AM19zU_q5BYjRgt78-3H-cL+GPanbi5CdfoDA@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 2:04=E2=80=AFPM Caleb Sander Mateos
<csander@purestorage.com> wrote:
>
> On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com> w=
rote:
> >
> > A zone append that the server completes short is ended in full, so the
> > caller is told that the whole bio was written while its tail never was.
> > Requeueing the rest, as is done for a short write, doesn't work either:
> > the rest is sent as a new zone append and written again at the moved
> > write pointer, and blk_update_request() then fails the bio anyway.
> >
> > Fail a short zone append with BLK_STS_IOERR.
> >
> > Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c | 13 ++++++++++---
> >  1 file changed, 10 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 5cffd8c4e0a3..3afca4f1114f 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct re=
quest *req, struct ublk_io *io,
> >          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests us=
ually
> >          * don't return a byte count, so end them directly. So is repor=
t zones
> >          * (DRV_IN): its reply can be shorter than the buffer, and a re=
queued
> > -        * rest would rerun the report. So is zone append: a requeued r=
est would
> > -        * be appended again at a moved write pointer.
> > +        * rest would rerun the report.
> > +        *
> > +        * A zone append can't be completed in part: a requeued rest wo=
uld be
> > +        * appended again at a moved write pointer. Fail a short one, a=
s
> > +        * blk_update_request() does for a partial zone append.
> >          */
> > -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRI=
TE)
> > +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_WRI=
TE) {
> > +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> > +                   (unsigned int)io->res < blk_rq_bytes(req))
> > +                       res =3D BLK_STS_IOERR;
>
> I'm not sure this check is necessary, looks like blk_update_request()
> already checks this:
>
> if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
>         req->bio =3D bio->bi_next;
> } else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
>         /*
>          * Partial zone append completions cannot be supported
>          * as the BIO fragments may end up not being written
>          * sequentially.
>          */
>         bio->bi_status =3D BLK_STS_IOERR;
> }

Good catch, I think it can be documented here or dropped.


Thanks,
Ming Lei
