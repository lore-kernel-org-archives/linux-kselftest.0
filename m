Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796186972;
	b=IELfoFMd61dydQcx9BzjH5STPhPOhQ5FuesQkOqiwKaEeSAoisrEn2NQQDKj+N0GftxU
	 GJLC9EXcij1+xXTK7RLBwJP6twwRlni90uJpPmiW0zyLx9JZ5JeiN7KNGHgy6QzByh8xs
	 oPAtZDFKzwzfG+HmBc5/a2+CIPoaulGN0zzuNDm/4+rvik3iuj82eRXaXK7a5f2ZCVx8F
	 J3rxiXgTFp+cAQxLI2/woF6E/O+Duv9i0eWy5vINjNcIp9VfYMl5CvIk0sFqVKjJfC4Fs
	 cCEp4Nqgm168Tc5j843O+zcWQTuk5yccqR6MdhULFOH88vC9xmaChXdvI/UWri5o0Wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796186972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
	b=sIfbprnJftjbbLkjEdZkXYr5r+5c0KE7YNtTRLrd1txmhrrf9FvKHO4lueXzJQylCLo1
	 8Ox2Fr3vUqs2juVDyAxgNl73W9S7lETtKUJZQ40ehLIpjeqdpBse1e35zn1WouOP5XoSc
	 3QrdCvukytuTPwMJIkyd0rNWXXdwh75cRg4vAq/CIg8d4SOv1bV1/RgjfMNUETSCtWVDS
	 a/UE7rikvNbx+ZECq1dGDHEYjbkb9X2WRHPonFJlQOm8muPFsuc3ohmtvgP1UW4HXf/Jm
	 IWJheGNv67fUsjVGhMfcRzXKVnuMvnichww/37NF9PHXFHJ9bIBLuKYYAEN2bQ8RGbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VcnOR8oM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22447606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 04:49:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22447606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=VcnOR8oM
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-86320a60314so1876661a34.2
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 20:49:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796186970; cv=none;
        d=google.com; s=arc-20260327;
        b=YJxOnxzwdcpZfeffko5Dm8SF1gp9AeS+uaykXq3B+MuNR8j1SlebBrG4n2CZpZMipl
         0V+4dyFSACINBHLgRj7IjU2H9rKr4ql7mGpytrUIipQjoC4snZCfiVWSROGBYV3seFkW
         sRBMqv+bdW6/bNRhFVWiea8AJXYNgd6fQXnnLobTJH+OIjT8cDXTAWAcmfayLaRGZB47
         BA1i7RKufWv3GN8UQS0Wxf0tPkXMWINd9TRPVi7Xm0lxrvmKJVdMRJXQSu5rhvlClT7Y
         REjDjgcqqXOE3Bc+C9OYJSxcgOmRadbt+kb6d7DXMcqyng2h0pLm2Nq2KuHTI5UQZgfG
         I83Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        fh=RCVm3vrl9tkraWpqUCF7yBLSnrsW4XMWeEnPNAeLtw0=;
        b=o9+5YR+lUE2Jsh0p6oXTOVsNmPzveFd6uyWGIW0r6HNQ1ObK27t+YFbsdG+umyNyqk
         tRvHnRwZtMcMfxJMvmL1E/5pMXdDMGXHsrX+fS74wgbsrF9MhH51h91Lm9EBkBPkRlpC
         CljUn4Nqs9fR8eBc9V5//t+kGHvigkveKPb7rkOU558E724GH49mZwWmBJEyunnp913O
         zPkbkQzZx7+Re9NOgf7BKJ9JWCkATg8xDDmv9YSOMiX14ZLNHCg47Nwh4UzOm7Ns3Mr1
         pOfyoxVkLTqZBQW9iqNPwsMZ4RLRmLe9uskjfRE1FFUqshR2xBVxIFxkiKLY+2gUqMCu
         x4MA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1796186970; x=1796791770; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        b=VcnOR8oMbXhp+QTNC5LmRRoiU0bQd0BNlL6eN+8+fHWU5REtNVqiVadh0cuw2jKxwL
         Opqz1673VrcG9Tc7LYPlC66Iqka/cskiBD1KydioyxVT/FuKCYkx8FlM2yLa4FKzJQj9
         Vq3E5Cbz3Ej5XizwV5a6g9aftzGtpGMnck3UzLuZIGlrjZoNy3TobvfXjJQNn0UvxrxQ
         AH0LRQ3Wl3A+GBin7HdAGTFgzOX68A1G7KZgHJkvycuBxHZNZcRz3oITaj1qdNKGzfmY
         NQAvlwwwHeIUjA30c0BheKU119G5wz6fPXRq0b6Coz2ul2RGLySRXJpKOf3dkyiDRThT
         uP7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796186970; x=1796791770;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VmxBSsS7opJ1ISWatlx58FX4zI0y/CKrOkkat25zTyU=;
        b=lXlZcX+TY32PcT7eJZ4Ru0dg5F4RzARecOemh3Q3VgZ/xvEQZYdJxfkmaRj0xv037q
         9LmlmnUv4XbCQs4XjjIpFlVOkTpU6blymDu/uxDi9Y34mwre7m2c/p3sZSOM758beRnU
         DuLu6L0eQLWNahPfj6Bjz1vobmK202F8dtGltvvgJ8Z757ve87JL9w0UuMeQNq8/DYLj
         SLq/da68l0oSETfIfRuXfd0YoURyww16ceR5WhJb0bulhNUIBC4ZL6vWubLHoBtOm4lS
         mdkR2KwoddzgyOIf7m3iBkD23t6pfSP1UcYGI6kcBpgHp229mVFFpCNPhGhB3GOBh7wn
         6uxw==
X-Forwarded-Encrypted: i=1; AL+hErHiNq0V5D1tqpfIaoirncIF2Jxkpc1vEi1ZsmBcazWsJutF+SdKCsLkTSQFoxw7yJ7yiwK0d0t66YNHYafE5lQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z82Q98Hcno064IBSa6xJVWmd3WKgBCwDppYs604LJ371XN4trUG
	Z/yT8RL8tyY2M16fLGkfffcE2dV2T/MBxpxpp46GQX2rL7xoXLKTeruFR5VmD6yE2Bf5/Y8+br9
	KL5MKwv5jEO4FoDYR/tJP5MbXsGzsYmXAPzJIhayN5w==
X-Gm-Gg: AZFdTZcnpOGR3IP4PMK1vHAgK2jD2wxXWfSWrHGtH0gDnvvNTkHJb1/efoWcAnfM2Bs
	tXBfZ+8lCnwsBQyGt1zijokqE6HHOEDaVb0NLHn/yCT+JahiCk0neOM37I/PJQhpzJpBXvdbeqN
	E+StHbZzhfSJC3UD4Dp/IfA4ww3tgrD1aJOOk2uNpbM9E1sCqX1/wmu37UmQItJ7/Zv1otM6BpM
	uhMcfymMeF6E0RrjEWH2X238OUIanqRPjVzsdNPin7i7yevqn8rg3Z/Hf3HJ9JZ+bu13PRAH+4Z
	12pdAU34mhC/hOy88Ah6UKmSaLbIx1uMFM1Tc8mjmEIHiJxeUQIy/V4S+FCG85cTn6mcg/CcaxJ
	D4COPYoFaaof9aUPU90ukw9fE5ddXuEwQ/P7I
X-Received: by 2002:a05:6871:ed1b:10b0:4ad:5f41:5257 with SMTP id
 586e51a60fabf-4bc8219c94amr38900953fac.4.1796186969979; Tue, 01 Dec 2026
 20:49:29 -0800 (PST)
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
 <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
In-Reply-To: <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
From: Caleb Sander Mateos <csander@purestorage.com>
Date: Tue, 1 Dec 2026 20:49:19 -0800
X-Gm-Features: Aa3M54owNe-KH5SaM-wbCA__bSUjkui2NShFq8BtYAg6gTWEplcUvL4qg-moKhw
Message-ID: <CADUfDZqnPE1rjC80OA56Z6KEZJXx49tmY+NRejo0EKJZ-hi=tg@mail.gmail.com>
Subject: Re: [PATCH v2 4/5] ublk: fail a short zone append
To: Ming Lei <tom.leiming@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 7:34=E2=80=AFPM Ming Lei <tom.leiming@gmail.com> wro=
te:
>
> On Tue, Dec 1, 2026 at 2:04=E2=80=AFPM Caleb Sander Mateos
> <csander@purestorage.com> wrote:
> >
> > On Tue, Dec 1, 2026 at 1:52=E2=80=AFAM Ming Lei <tom.leiming@gmail.com>=
 wrote:
> > >
> > > A zone append that the server completes short is ended in full, so th=
e
> > > caller is told that the whole bio was written while its tail never wa=
s.
> > > Requeueing the rest, as is done for a short write, doesn't work eithe=
r:
> > > the rest is sent as a new zone append and written again at the moved
> > > write pointer, and blk_update_request() then fails the bio anyway.
> > >
> > > Fail a short zone append with BLK_STS_IOERR.
> > >
> > > Fixes: 29802d7ca33b ("ublk: enable zoned storage support")
> > > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > > ---
> > >  drivers/block/ublk_drv.c | 13 ++++++++++---
> > >  1 file changed, 10 insertions(+), 3 deletions(-)
> > >
> > > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > > index 5cffd8c4e0a3..3afca4f1114f 100644
> > > --- a/drivers/block/ublk_drv.c
> > > +++ b/drivers/block/ublk_drv.c
> > > @@ -1597,11 +1597,18 @@ static inline void __ublk_complete_rq(struct =
request *req, struct ublk_io *io,
> > >          * FLUSH, DISCARD, WRITE_ZEROES and zone management requests =
usually
> > >          * don't return a byte count, so end them directly. So is rep=
ort zones
> > >          * (DRV_IN): its reply can be shorter than the buffer, and a =
requeued
> > > -        * rest would rerun the report. So is zone append: a requeued=
 rest would
> > > -        * be appended again at a moved write pointer.
> > > +        * rest would rerun the report.
> > > +        *
> > > +        * A zone append can't be completed in part: a requeued rest =
would be
> > > +        * appended again at a moved write pointer. Fail a short one,=
 as
> > > +        * blk_update_request() does for a partial zone append.
> > >          */
> > > -       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_W=
RITE)
> > > +       if (req_op(req) !=3D REQ_OP_READ && req_op(req) !=3D REQ_OP_W=
RITE) {
> > > +               if (req_op(req) =3D=3D REQ_OP_ZONE_APPEND &&
> > > +                   (unsigned int)io->res < blk_rq_bytes(req))
> > > +                       res =3D BLK_STS_IOERR;
> >
> > I'm not sure this check is necessary, looks like blk_update_request()
> > already checks this:
> >
> > if (bio_bytes =3D=3D bio->bi_iter.bi_size) {
> >         req->bio =3D bio->bi_next;
> > } else if (bio_is_zone_append(bio) && error =3D=3D BLK_STS_OK) {
> >         /*
> >          * Partial zone append completions cannot be supported
> >          * as the BIO fragments may end up not being written
> >          * sequentially.
> >          */
> >         bio->bi_status =3D BLK_STS_IOERR;
> > }
>
> I recall my last reply, sorry for that.
>
> That check in blk_update_request() only triggers if it is given the
> short byte count. Zone append is ended via blk_mq_end_request() here,
> which passes blk_rq_bytes(rq), so the short result is never seen and the
> bio is completed as fully written. So the check is needed.

Ah right, I forgot the previous patch made all operations besides READ
and WRITE shortcut to blk_mq_end_request(). I guess you could just add
ZONE_APPEND to the set of opcodes (currently just READ and WRITE) for
which io->res is checked and the blk_update_request() path is taken?
But this approach also seems fine.

Reviewed-by: Caleb Sander Mateos <csander@purestorage.com>
