Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796182442;
	b=Ci6CKMMz66F2qp95p2yWJrhWkdmkoaA80qgwCnw6oczEyPZJsyXVqVIq4A06gGLS74RW
	 ClWq27nSgMHVsURrKd4dUjdAV0zu6NK1VnNN5dt5L6K1WdGsj/tWrhoUx5O5htp5/xv1N
	 o0yJ+snei7Ncx6pPdLF4eTWUPSXd3ETGEKBEot0DwZsMKbv0vjbwnkgrYRgE/2qElWmy1
	 xxILH2Ku28qs+lOQApB9/eu04viOhquFU0ErbBbeNiZZFw6c9TdyImp8WbTpplE0p678k
	 38ILXMBGoM1FcvAUEi8acbAMsWJCfTPEJAV/JBtKv1yYU7Q24I50X+7igySYqB1nYBQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
	b=KFF3rGtw40CfxxllYvy4hS9/fOzt/xTWtEXnmsxWsnKsrRCTi5ZuCuDJgAbB11QOJDBU
	 TrpUMGpsQoWPum83SRrAhu0uMmk+Z4GvdB61zol9d3F0V8xhhszvE99ZsdbxVkaNrgNlc
	 hJ6QCfq1pajPuN8+b7H8o31VQiF2YOlvEuU6ZxQO6dA1OfCPnHJUB/QI148nLwhSRpjqj
	 kLFDof+uYpwvHh8gekCcoFwfZLCf+Byyv76aaE2f7NfD2aJYMnDarUsyRt1q8rb4N1Gby
	 sROVR+KrHY82Y/l1XgJIHaCmsmEVlq8TVKXNw1VM0TyqNTP9QM8A9ZVU4YzTl/jpHEg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbMdFD3A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFC8606A322
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 03:34:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFC8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tbMdFD3A
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71b7b706946so3373604eaf.3
        for <linux-kselftest@vger.kernel.org>; Tue, 01 Dec 2026 19:34:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796182441; cv=none;
        d=google.com; s=arc-20260327;
        b=c78ofAdCrgSUr2b7LdKfziUQXuSYyssdZz36xASOgQn9nO25nmw+ltiCoB5Q4Zmdwn
         7xKEjCqHV3cBVmc7KaXQ2KaVyyAC0P6k1PhRAZHNg7SlW5J189YJo9tfV2f/5ebW2H+f
         4MZie+zye90zGi+h6mXVqqFBY5qvQ37cNWG632vD1mQvsgRV5db9uwTnHGdT1wygYeHh
         T20sAmL/qXiswKRNYUEoj/BnIKrVIcQmCVRx+Y3WAMCZGPLyb5z3FBDkvMxihj/QKKFm
         iUDvF4tkoFIt53LHslQAE6Oc0GICQ6eJR+pzqliAIIZG8XQWdigi4gGsNsyXfLQ9jpcv
         TSxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        fh=z/U8J48h0jjD/cjdAk8hAsFhPA/oQZfip+ZAaD1lGF8=;
        b=ijB7k9RAZ9eJSEAER6lhQvM1MSTTtTyI6J0TcWUDxepaf6wxh2SmQ1d3JyZnMXJv0R
         WZB8h315OutaB+R9x2FMHrkrm3VyyD7m/eD+vUaKhTG9zbqykRK9ikluweZVYbBbjxol
         NTgVPlxvtm0rRJP33AbC1KkfP27ZXfNR+5/NB/4jKBC4w0ZNFkIGdj27A9EI0I523e6a
         aiT0zy+fe+hLJQOnRriVs6fwJpyt2mUZcNmmz0CybyDStlk8K4ke78JFVpXxsR05yIr/
         xPMVRSP7mnjvi2rdIPcReSpxeSelgk73AVvTwi0kIn19itFJiCc6C56sD7yH5x1QFGM0
         FQsw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796182441; x=1796787241; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        b=tbMdFD3AAOTtoR49v6/SSgTnq83+00rXavyuZz0KmYzbxTc8njPPngVlorJ63E4lw9
         4kMEVoq3PpOJmOvJREriTC/nSC1wEJPiHVBF5ZXEQD/ICGTxs9xkQp+Z6sYCU1UWiveb
         fan9alRUNO+XwqB+stcrfJbsnE0LMEQhTZ1GPZK9co7m+WXbU1JlnpT7r73eg+c9r4Zu
         8qSh2LUoc8zEPlkI60JhXsdYvpAQV9mU4SpNC3DrjWShLRhAPLSVnCpiwUFGJCDVv1lu
         wQBYufXIwr4PBxJkQKHm7gjZKgCaq3npXyUFLbzSm7JX27aySHClszcoBRJ54KclJZr3
         ou/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796182441; x=1796787241;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=di9M2nzAbIjceRo58AZMjLJ7Kht85YxDlOwtRfijgto=;
        b=V8zN8b/ZpB6vbnoUrHXUdyuk4giPjFJN4/kuYaogwo0+mbqVsxlUj4txkJ+NHYesKw
         0Ya2ypWKl3kMAHUtEvescg3ej3El25vdQGOgVQztltt8Qnx1PdvECFUEFzw++LZmU0xN
         vtcV/Vtu7ql5ztkqXJtUHRWveYMjLz5ajO3J3unbIIihaSiGe+dzC6v9T42nRJXVDD0S
         SxBKkiMwS3a+lwfUmzui1WPvGzPyfT12EhPd0Md8duWhIBM/vG5rpuf4jD5Jkg1Osdg3
         gu/z8aE44VdFH3trUDVerNfXJsBloP+wKhcwASFfamUrLw49go8mKofDvTjiYF1wPqZr
         chEA==
X-Forwarded-Encrypted: i=1; AL+hErEZ3tSLsrvxbmlqNx6BNTtL0Xf/dgUoVdhNRRD4eRDskZ7DlFi+jWic0k1Gxzl9UmfWmXZQA8A2f3+JdeugiKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z85Ek/X4hawSuYv+xfR7mgAudQMQ4IDx+s0p/sq4UALbfpaeYs9
	Z6p4XaLmp/Cf/2XsdEDeQfrRF0z+pbpGVAJunx5YqWQDlx9ekmmmZ3SV6pYwU4zdVtT/TBnSIJ9
	oluZQMfxBUndxX+G2rLZiQlR5rrDex1MUQP5LIYO5bg==
X-Gm-Gg: AZFdTZfSW4PmjLPg7I+00tai4ETZWoGFPcLYFY5HeWZpU5z1UUsm5MNMWSt4fRl9SRo
	MUZlZZjN0TCE2h3dv2EmocNxPLTXvQJL3+egro45WEx179igpvV1iLhXYuOFw9Qe/DhVNX3+Qnv
	S7umepepMZ3y1eX+YsazE3I5Itgsl3sgZLsU7W/Xqad+3eCiH2KiTfYF7SLmCC4QRXcGcYffSJ1
	TsCQl9owCRsdXBzTxfMnwO/OwpY4INrqvZhyLj9ULscAHnoKSVQyQbogbzJXovFXVMdD0DvTOnF
	TgHCZH4zd1AC9ZLk3E6XcyI1U/e1QtfpdTMDGgEIAvtEGRIAolMUEzZM5JTsTxOChdV/HFeih58
	AdmUHJcxxo9mETQyvm9XXMbIcduVUWKO7VK0y2PgE2Umsspp+OCLUB7jV04AwDV4ozd37hPhceG
	LqXQtHG1bSfvOjx6COyKcTrCM2uTPX6q3v/mCQ
X-Received: by 2002:a05:6820:2485:b0:71a:ef34:59e with SMTP id
 006d021491bc7-71b3952f122mr26907094eaf.60.1796182441232; Tue, 01 Dec 2026
 19:34:01 -0800 (PST)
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
Date: Tue, 1 Dec 2026 21:33:50 -0600
X-Gm-Features: Aa3M54qpPZhguaJsoe4rAtX2I1dPyzzZHua9FMqVMnpO7yB01BJYOVCvvP5C2NU
Message-ID: <CACVXFVP2=wkqtgw7x_LY4Uogwqm2fCVF-R7Q=a8HZBj5eVYy_Q@mail.gmail.com>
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

I recall my last reply, sorry for that.

That check in blk_update_request() only triggers if it is given the
short byte count. Zone append is ended via blk_mq_end_request() here,
which passes blk_rq_bytes(rq), so the short result is never seen and the
bio is completed as fully written. So the check is needed.

Thanks,
Ming
