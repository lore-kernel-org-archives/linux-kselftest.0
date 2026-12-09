Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785600;
	b=0Jhm8dC6VNTQ50lZT8fZ1FO1kSQVh+67iRhdE07j0zeA4N66UtRDdgTGdwI1RhsPSVys
	 LTILtGrUgCtaO23eOwomCzp8/TQjJwHiJU3eaMQ0Y4zWtPnQd0pVt+H+pNemxG4dIuY4N
	 UDFmMt5btj62TgRhLjLdDtR7jhngK1AC1OoepB/AQZz59hTsmd3R887lDyKoBlsOk2aCk
	 89ufKBb28bNL1uUPMO3Pb7nsVhquYejajh8x8n5UyvBYSGC9SAg4EwhJrLh6gEGr1IcTE
	 Qa1ZIUChj6Lvi/2TfWXRbSUakMEtu89icDc3pw4c4yF/AiYL6WZd9Ssbbz6n75CjkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
	b=MbSjuqhnOhx0CqXWBcwnln27Z0n6PVNc+VPGt+iwRnmdKbXjPnsDsx6w/Khon1XUa1Nz
	 eMm21LZFO81kgaLttkHRMQsnnjZFVm/QUz5kKYh2az33jl//nRHepURFComkZ2OYwqXYx
	 U7ICMG0O//nJBNfcPMOu/U3XSNEMuhCYNxdLBEArSQqFOjZ0I/AhN0LkLBAXsEpkJzn40
	 0K5hst1ZR+g5HQEf5opFDmRV8bjaTngtKaoN+2zZ9I/0KdAi2mfS2nBDO5RfOcGVzpbGa
	 EEBFahcMyDUsaUCaBDxVbh8HOA0+k8ehQgo3vji0NZcciNWD7Eo6EXUmy9+MeI94P2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGoycjb;
	arc=none smtp.remote-ip=209.85.167.169
Received: from mail-oi1-f169.google.com (mail-oi1-f169.google.com [209.85.167.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EE7D606A31D
	for <linux-kselftest@vger.kernel.org>; Wed,  9 Dec 2026 03:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EE7D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wsGoycjb
Received: by mail-oi1-f169.google.com with SMTP id 5614622812f47-53ec92375d2so213228b6e.1
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 19:06:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796785598; x=1797390398; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
        b=wsGoycjb21JZ6K1vwWDZKTZNSmFcBaAt2p6RabZb7AcRj2ymWWgmLtZV+0Jc1PyfKE
         oriI2XjLm7PnpxmSz8PDTIadVt1cogfJ7rhnjDQ47t4XkTquMKApFZpMCT9TWb+RCod7
         fWPknLQQfSDYQaHAPNy9C7Ey64/4Wh6QPKobuNv2zI3c34++SuscBKSZ/3acvZKI3cdG
         RB9fcE/t+zq4AtmgcKvMCwdgo3XrQahKKovPA+HF4kwqUz9IDNFRIJvKqOYeEtobcX78
         meIfw/tMu7AKmfUHSKDX8BFbr9O/mhmxUPX7a4R2ppf5gtskF2vt8CDqjA7Sc9UCt4T5
         zvZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796785598; x=1797390398;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PnWMYZNwNmSodDoz8aITEmiTy3XiZVuNJHEm/8SVB28=;
        b=s/vBmKCZ1pb3QYAQcGvPkw2zJ9Dt07lH96B3o5dZ4YkhJx0AvWAFOV6I/nDNT/lS4i
         +y7ODE/za5EXXt7Mtj/KRZj7m5J1K4/kdGG3Luto5JfTdG6P9jDVtaNSg4rHiFX6odpd
         C6qjY5ARHgI/tVNZ4lLel0+EWMc0Oi3ysMAKo8ymFjJro9LWTzxHOEaqnWMU/b/T0B7q
         j9+Ogk5lqsOe6sga5FkYcLm6/By9PPKtgzHCXmXUJdfoNfEiAt1zng99RMBpTgP1voR5
         I/NxgFdH9Jh0oUt9JgHL1BzL8QiPkMmNHx7YQHoVpxxg7YwbAWoco5W0VyVX6ZgoKzpz
         Z8zA==
X-Forwarded-Encrypted: i=1; AL+hErEGEHqph7hz518Cvdn+rZwOdSfLSSDy7KKbJd0xRr5ZTbFznyuu3pK7Io0lZKrK3hIAyQ0VqsDkN5rgbCHoIEo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zNg3cZTsC+hPibAdyWmuTAfovRLGbd0/EsbspnBo1HAuXGMK0
	XkukwZ/wFFUACzJcqJnUg+BuDPwDhWyhZQKFfLR94yrhofSetbwDpFhW
X-Gm-Gg: AZFdTZcMtnb1ZhvYUVVsHG38NR7NA6/x4lLdzqo3Ci/yDffR6UwtcDP2SS5Po3b+70C
	ziH5wiPzWrKmlkyKaGJ0lEgOe3eomGU7M6lTFd0g/+vHwC1gAxJyDivbP5A5HIip6gsdzVdUigu
	jWwzX516Jq0qj4xny1jWeRkwdzbnwlkGZz095FQZjCpdhDLP/nPE/CIBlRI74oP8nBMWA5QNYi8
	YcfHzaIOuEOgTbes7rYMCxOafvmut0TVyF4cgm5RcWH1Da5r2J3Qc7VCq4G2lvDIQq7qnmVTn41
	t2RvtorNxUiqCwHYiWotMA+q8sP6je3+pHDcspyQHONyZKr6ZgJyoCx1h8HgUuQJxsVz7WFsCIF
	Fe5bDM5BCxVUx8Y9nL1VPSKCfCilxlB5g7NhdLHa9eqkANAE+50ayY0qQVulbJUqc3ftRoGZVh5
	mWMECoacNLLeKluRficqg2q9+Fhi/DC56Rt/85D1tUNGuijc87rulel9eqrGh4cVo3581bz4Rih
	QL68Vfb26kOSEmR57TZglQE3KU8D9HcUTfNnb65oSBLTmQKxi9xoqhVfbzxJJt06hetxoIKismy
	s5RuCr5r3WOkyAgaekhmAQDJNQLuUF9POTxR/JFhFN2ga9XoVLdeNDJP2fNHDr3nO8vEY7F9OGA
	FbaKlOJHXCZGxkTJdljrOiaGPrTIeidG/
X-Received: by 2002:a05:6808:1985:b0:577:2255:61b5 with SMTP id 5614622812f47-57f93db22cbmr1389889b6e.30.1796785598553;
        Tue, 08 Dec 2026 19:06:38 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4f4c19296f6sm1090534fac.14.2026.12.08.19.06.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:06:38 -0800 (PST)
Date: Wed, 9 Dec 2026 04:06:31 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Caleb Sander Mateos <csander@purestorage.com>
Cc: Jens Axboe <axboe@kernel.dk>, linux-block@vger.kernel.org,
	Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org
Subject: Re: [PATCH 1/2] ublk: allow logical block size up to
 BLK_MAX_BLOCK_SIZE
Message-ID: <axjFt6EPCcW02YIw@fedora-laptop>
References: <20261208102350.744321-1-tom.leiming@gmail.com>
 <20261208102350.744321-2-tom.leiming@gmail.com>
 <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>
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
In-Reply-To: <CADUfDZoxqDV0XqyW3qjGuTU+n63gpq1Xq4XvnUoZQ13cM4Tr-w@mail.gmail.com>

On Tue, Dec 08, 2026 at 09:49:54AM -0800, Caleb Sander Mateos wrote:
> On Tue, Dec 8, 2026 at 2:24 AM Ming Lei <tom.leiming@gmail.com> wrote:
> >
> > The block layer has supported logical block size bigger than PAGE_SIZE
> > since commit 47dd67532303 ("block/bdev: lift block size restrictions to
> > 64k"), but ublk still rejects logical_bs_shift > PAGE_SHIFT.
> >
> > Follow the block layer limit instead. BLK_MAX_BLOCK_SIZE is never less
> > than PAGE_SIZE, so nothing accepted before is rejected now.
> >
> > 'max_sectors >= PAGE_SECTORS' no longer guarantees that one logical
> > block fits in a request, so check that explicitly. Otherwise userspace
> > can trigger the WARN_ON_ONCE() on max_hw_sectors in
> > blk_validate_limits().
> >
> > Add read-only feature flag UBLK_F_LARGE_BLOCK_SIZE, always set by the
> > driver, so that userspace can tell if the block layer limit is followed
> > before setting parameters.
> >
> > Signed-off-by: Ming Lei <tom.leiming@gmail.com>
> > ---
> >  drivers/block/ublk_drv.c      | 19 ++++++++++++++++---
> >  include/uapi/linux/ublk_cmd.h | 10 ++++++++++
> >  2 files changed, 26 insertions(+), 3 deletions(-)
> >
> > diff --git a/drivers/block/ublk_drv.c b/drivers/block/ublk_drv.c
> > index 642b2d14b599..f05023bad6c2 100644
> > --- a/drivers/block/ublk_drv.c
> > +++ b/drivers/block/ublk_drv.c
> > @@ -90,7 +90,8 @@
> >                 | UBLK_F_BATCH_IO \
> >                 | UBLK_F_NO_AUTO_PART_SCAN \
> >                 | UBLK_F_SHMEM_ZC \
> > -               | UBLK_F_IO_DESC_SIZE)
> > +               | UBLK_F_IO_DESC_SIZE \
> > +               | UBLK_F_LARGE_BLOCK_SIZE)
> >
> >  #define UBLK_F_ALL_RECOVERY_FLAGS (UBLK_F_USER_RECOVERY \
> >                 | UBLK_F_USER_RECOVERY_REISSUE \
> > @@ -962,7 +963,13 @@ static int ublk_validate_params(const struct ublk_device *ub)
> >         if (ub->params.types & UBLK_PARAM_TYPE_BASIC) {
> >                 const struct ublk_param_basic *p = &ub->params.basic;
> >
> > -               if (p->logical_bs_shift > PAGE_SHIFT || p->logical_bs_shift < 9)
> > +               /*
> > +                * The block layer supports logical block size bigger than
> > +                * PAGE_SIZE, and BLK_MAX_BLOCK_SIZE is never less than
> > +                * PAGE_SIZE.
> > +                */
> > +               if (p->logical_bs_shift > ilog2(BLK_MAX_BLOCK_SIZE) ||
> > +                   p->logical_bs_shift < SECTOR_SHIFT)
> >                         return -EINVAL;
> >
> >                 /*
> > @@ -988,6 +995,11 @@ static int ublk_validate_params(const struct ublk_device *ub)
> >                 if (p->max_sectors < PAGE_SECTORS)
> >                         return -EINVAL;
> >
> > +               /* one logical block has to fit in single request */
> > +               if (p->max_sectors <
> > +                   (1U << (p->logical_bs_shift - SECTOR_SHIFT)))
> > +                       return -EINVAL;
> 
> Can this replace the p->max_sectors < PAGE_SECTORS check above?
> logical_bs_shift >= PAGE_SHIFT, so logical_bs_shift - SECTOR_SHIFT >=
> PAGE_SECTORS, right?

Agree.

> 
> > +
> >                 if (ublk_dev_is_zoned(ub) && !is_power_of_2(p->chunk_sectors))
> >                         return -EINVAL;
> >         } else
> > @@ -4954,7 +4966,8 @@ static int ublk_ctrl_add_dev(const struct ublksrv_ctrl_cmd *header)
> >                 UBLK_F_URING_CMD_COMP_IN_TASK |
> >                 UBLK_F_PER_IO_DAEMON |
> >                 UBLK_F_BUF_REG_OFF_DAEMON |
> > -               UBLK_F_SAFE_STOP_DEV;
> > +               UBLK_F_SAFE_STOP_DEV |
> > +               UBLK_F_LARGE_BLOCK_SIZE;
> >
> >         /* So far, UBLK_F_PER_IO_DAEMON won't be exposed for BATCH_IO */
> >         if (ublk_dev_support_batch_io(ub))
> > diff --git a/include/uapi/linux/ublk_cmd.h b/include/uapi/linux/ublk_cmd.h
> > index 33b25dd13965..65095931c875 100644
> > --- a/include/uapi/linux/ublk_cmd.h
> > +++ b/include/uapi/linux/ublk_cmd.h
> > @@ -420,6 +420,16 @@ struct ublk_shmem_buf_reg {
> >  /* ublksrv_io_desc size is specified by ublksrv_ctrl_dev_info's io_desc_size */
> >  #define UBLK_F_IO_DESC_SIZE (1ULL << 20)
> >
> > +/*
> > + * Logical block size isn't limited by PAGE_SIZE any more, and the block
> > + * layer limit is followed: up to 64K if the kernel is built with
> > + * transparent hugepage, otherwise PAGE_SIZE.
> > + *
> > + * Read-only: always set by the driver, and what userspace passes in is
> > + * ignored.
> > + */
> > +#define UBLK_F_LARGE_BLOCK_SIZE (1ULL << 21)
> 
> Wasn't there a plan to use this bit for UBLK_F_SUPPORT_RQ_AFFINITY?
> https://lore.kernel.org/linux-block/20261028131829.45803-2-yoav@nvidia.com/
> Not sure why that series never landed.

Good catch, I will rebase V2 against above UBLK_F_SUPPORT_RQ_AFFINITY
change.


Thanks,
Ming
