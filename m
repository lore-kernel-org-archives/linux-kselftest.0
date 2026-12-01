Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796090969;
	b=2o/GSIuJH9seqAsoOzICdP1cKjyYvhjLRstoWiSceW74QnVUbJkmDagru+uxCcDxjq2l
	 GCiPjTJeiIu0mi9fAJNzQgm7F21IU3HawOAeDCpJenTH+FaHXSWkgwIwjSC70GbaWNGJ4
	 qBx+k9T6eMqZokeFfSvdxQyyKJHVoekdEPsN4Lf8rq8HwhPQYB2umucNPdkreWu6mplP8
	 QTm9eX3RhGBgQJGTM/ZW80Apypt+IXu1ErbXe05pFLToCtao1DE409RUZwMfXTT7FW1+X
	 SF7l5Yy/Zrpmf6gKr2G7lCG89tleIiyXKxrhYk+av950sJkJ5g5zfaHZNF5Ri4NfD3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796090969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
	b=d89TGM/Bu6Vqy1CG+Q6BuzA1Xq9KelsltnepUltKMouVbsjLzWPCAkDUJYJ3FqQJjNIi
	 hJt6Vu227vSMPaZDWjXx1qUHcEfGVspreAk/DByHrp32qFlQso82rvYXmw7gqVQ2XrU2/
	 uCEp2jFJk33OpkalaQtzfB+KwTGrQw6v5eAZ+GaIH1uOfoDoU6fbuyCJzXPLg8stMd5X1
	 xd7J/+MKlvvpKmB6bOnWchbPYQRY6SbXMB2Bskpx2FGoz2p3cwjmNmDwWubsVIdXTEhPD
	 Ed08+xI832imEbRj0KoP7++znk9J6tlsICIZ+rxpFmgnIL1KpRAmoA4JQUFugImcHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UzFn/ne1";
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DE5606A325
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 02:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DE5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UzFn/ne1
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-85a5455bd3cso6142084a34.3
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796090968; x=1796695768; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
        b=UzFn/ne1btKjtqtp6mCdsr+jjB8ca53lIC5NOOPHyBjse+AvR/OuBiFaA+5Hmbt5px
         zodEHfz3wLrjwpG6i7xLK0Uwxwib4z+whN5XjmHxS3fE4Ppuf3udv13k2WVny0KetnE2
         fyuSwhYHm6a/WxCrS3+mFhX+N1Xu5s7/Oitq8DcuIzQMuWM+ZTOTl544EslQdjZxvQVy
         zPCDibdnhwr4ANAQLwfAmQoc+wqRACkJEOiMCXjlT2EKaFXrSeOPiY8gWwEYTIHfhw4X
         UZMBNlqqGq8BXMyTNc+RB4+dLa+Je6/UeHLyLDHAM5dI/P87Djn4aRv1+2D/L4yNA9BM
         RCQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796090968; x=1796695768;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2MC91TrlFuFxWlGjZSXvg7InCFYfMAeLf97IUa+u95o=;
        b=dQx2o10za3Gp+8e+8TaaWyXTv7ZJvwGdjrJfb+/iQSqNePYZC+xYxI7dH7ABEcbC9v
         xXZ+U9L45byhSxZ4rF7WLbBVR4a1Inw+rzfxlp1QDbf8DBSi1jr1AN7gXgrhL6cdLUdD
         IpF+ohq3fCB7GGrsbyGaBw/MwFlC3N2q6cKj/fjspYhKSt2cIn1bfvSJmmeZf3mgvdyE
         SBhq2exB1ytpBwGQyVDWDELMxiJzEMH5sW95O4YMoF7NbVTECVX18owe1TNzJsZCQ/SC
         lnGdvc1RUTE8nvwXTyih37kat0S5NOCUSqr5MnVjrQOyNDblgmmh04p8OfjcyU4j3eBj
         HHBA==
X-Forwarded-Encrypted: i=1; AL+hErG1vOlJHybLF7ywsEJ6/Mbt5Z9HLieyj/aFu/Ydk3OdWhq03sXNZ13GEeisJIrbXhnM7gQzwfFSeztoTSn2OVc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8m8hOCWsMZI8QXhQ8Rz7tg3OLsyAO+OgpUNmsoj5TyjcKZu2lh
	U5KNRIyNw2phIXbPBbnK473OKiTCObOo83EFWF8hxx6xUiOlqwtEBEnF
X-Gm-Gg: AZFdTZfJYvaKLfB7Mz6zuXCJ1YBAP5aXK02Rz4g8K6JeSu3CFvk48nHWKfYdWiqLW2f
	f+htyPRQ2b61BvGRYHLWGD2x0P3P1hI0wv/ahpSnUbMNBnW8TxEJPlpkmL3ah+o5HSOTMU3Gv2i
	J5IJvFATVZI+Xx5SJaXVsZ5qNpQmodRbTqlzsX3tdjZcMKB/sRzd8Yl/AprfX+9ps00vpuc1BgO
	cO6KUl1WeflIZSWLHGRA39hzp6TCkZ8GLDJ8zoEktpwf7P4DOcbH0WcGcarRrl9mgjICPb5BjNF
	Uew5B9cyenpFp5OmzU/NwBFrNIqbxWbnU2MkaGsRl8Ipln75rTxRJFeT+HAWSiVfnCRzZgGSaVf
	+QdjFTqwudyJewHulpGPnETG2GXPLzmxXtUfCsHZhMlwsXf068vVyBiE2A1zXw1ss3xidC4oG0l
	HlYxS+cqMm2V3pYScknDdDwY6zSfXhyRP2ANXDLdVz88GjL0cxlxohXgPu5J6B5upgRT5DmOF00
	cONePHUPJ4KpKwIdHHbj0A/xWBjbd0yQbSMrEoSLTMo3y2fMljm7WA/o3NgId8Hz3DAk/UstUOX
	49qkjpd+WSI/JQnzpGhwGvmxdac9mH8POw+BX8SpYFm7ltxDr+LsKSgs1/B1LTtCsYBRT/z6iZ/
	mtYqvYJR/hZfdSo7+SHVrpa1PlNb7mk6iUQ==
X-Received: by 2002:a05:6820:f034:b0:71b:3fec:38a6 with SMTP id 006d021491bc7-71b3fec4b36mr28496716eaf.12.1796090967736;
        Mon, 30 Nov 2026 18:09:27 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc61659cb8sm32363768fac.17.2026.11.30.18.09.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:09:27 -0800 (PST)
Date: Mon, 30 Nov 2026 20:09:21 -0600
From: Ming Lei <tom.leiming@gmail.com>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/5] ublk: fail READ/WRITE if the result from the server
 is invalid
Message-ID: <aw4sUdNVBKwz5sWT@fedora-laptop>
References: <20261130023937.606428-1-tom.leiming@gmail.com>
 <20261130023937.606428-2-tom.leiming@gmail.com>
 <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CADUfDZqB2rAQFXH1FgLbUpW7g=h80ZVYaeoyv_EDQn95rrVYoA@mail.gmail.com>

On Mon, Nov 30, 2026 at 10:00:42AM -0800, Caleb Sander Mateos wrote:
> On Sun, Nov 29, 2026 at 6:39 PM Ming Lei <tom.leiming@gmail.com> wrote:
> >
> > __ublk_complete_rq() passes io->res from the server straight to
> > blk_update_request(). If it isn't a multiple of the logical block size,
> > the data moves by io->res bytes but the start sector by io->res >> 9,
> > so the requeued rest is read or written at the wrong place.
> >
> > Fail a READ or WRITE with -EIO if io->res isn't a multiple of the
> > logical block size or is larger than the request, as is already done
> > for a READ that returns 0. Fail a WRITE that returns 0 too, so that it
> > can't be requeued forever once a short WRITE is completed by io->res
> > again.
> >
> > The byte count of a READ's data that is copied only in part from the
> > server's buffer has the same problem. Fail the READ if that count isn't
> > a multiple of the logical block size.
> >
> > Fixes: 71f28f3136af ("ublk_drv: add io_uring based userspace block driver")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c | 16 +++++++++++++---
> >  1 file changed, 13 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 0699f22714fd..db1b049b7ac0 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -1577,8 +1577,16 @@ static inline void __ublk_complete_rq(struct request *req, struct ublk_io *io,
> >         blk_status_t res = BLK_STS_OK;
> >         bool requeue;
> >
> > -       /* failed read IO if nothing is read */
> > -       if (!io->res && req_op(req) == REQ_OP_READ)
> > +       /*
> > +        * The result of READ and WRITE is the number of bytes done. A short
> > +        * one has to be whole logical blocks, so that a requeued rest starts
> > +        * at the right sector. Fail anything else: more than the request, not
> > +        * aligned, or nothing done.
> > +        */
> > +       if ((req_op(req) == REQ_OP_READ || req_op(req) == REQ_OP_WRITE) &&
> 
> Are these the only I/O types that need to be checked? Looks like
> partial ZONE_APPEND operations are failed in blk_update_request(), but

Patch 4 fails res < blk_rq_bytes(req) for ZONE_APPEND.

> do we still need to validate that io->res <= blk_rq_bytes(req)? How
> about for DISCARD, WRITE_ZEROES, and DRV_IN (for the zone report)? And
> what about requests without data (FLUSH, zone management, etc.)?

Yes, for correctness. Only READ and WRITE pass io->res to blk_update_request(). Every
other op goes to exit: and ublk_end_request(req, res), where only the sign of io->res
matters, so an oversized or unaligned value can't misplace anything.

> 
> > +           io->res >= 0 && unlikely(io->res != blk_rq_bytes(req)) &&
> 
> Move the unlikely() branch first?

Agree, will do.

Thanks,
Ming
