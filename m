Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062122;
	b=TjzTFZs8Iv2Al1WR84eb3qERCihevXeplrxKBYwWc/gj5PV4jYsiuJyaIuwkmNnNGRtb
	 23AFAg+Nnt2qX0M8wVPXm/igXRLCIcSKq2xVxrnIneTlPJmaXyHdXLdw2OM+YdOVfioQz
	 G86kTq6wddAJZBo1Fe0aH2wgoyfEYYsNsbaART5MBdZbWbk4eYI2Tbv0pfWHlfGwEmYZT
	 /1hPSYJDf89Gyx56nTENK0rMd1DOctPnvvH/j09veOeCUHpNxOG5DZ3xASGN5Sa1Tih+E
	 3XIlHIIbkDrdWvW54JTt9N5KwvCHz5T/9cmUZ75Gz2FPwWkRYV8ZlC7lv79t7IxPcOg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
	b=kFpubnQPcdTWpfl2YafVgcHJ1SDpfLbFEmlgunU13dZH7bRmKkfTZ1g6W0kukWjj9Fd3
	 PEga0fgKYh5XhPwYhvVkeNfXCIJAHWwVXgbJ0lWeadCFMyHMmaCD1kKAwREeHomtI8i7N
	 D8vhXqdGbFQQb3vT9XQlxSAnavBA3Q4qLZHwb9Ixv+EdMi7nXfoiNdZxpUb0c0743qL9m
	 z6ewjosfYzG0spPFYfqMPnEjoOexB9DPGUIJysYX9WmcJICpunVnxFpH1gMz4qQy9ijZb
	 5B+SuqfeL0Z2U4+VvvgYZ6cDlNY+vpvajyfKTkU2IgPLMWnEeTqOdLhL0wyBpMcoadQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E87FC606A320
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 18:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E87FC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=HYtm3YH4
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55be673e029so2431651cf.1
        for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 10:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062121; cv=none;
        d=google.com; s=arc-20260327;
        b=Y66kHEbjeIWbwr/zVs5OfENxUHkAQx+Vk/R/s4bd/wvnJn/3AfCtNs0Ra0CiLtt7eO
         SHnKM5VQdF5Vg9NTgDwjBJzlDSwlx23jsDBqnil/oTbzO0L13KLCD6Gzi+WvJCOcIKEB
         yYgtZMKnO3C5gTcIHQhdghD08JKH44epNz477cEveQb0DuYSmOz9iXD7gWk98SapvKDy
         UWIOx8+ny7yh8LcMIYXlvPNe2iYtkMXM+pQ2FiLQiEJcTXswpT/BdM6SkDd0TfGt7f3s
         yXHyjmAJM6RszBhsBiM73+CN9Kd+ecTDDLP9DQ8fVA0uyEqpyw5rjpapYDLysUF/Mlqh
         NQ7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        fh=p0+xSTHTrOb0KhTieKqsVPl4ZJ/OL5nsbtzaKHF78xY=;
        b=CWgrlcQtuMJODcTVTHKvfV/nNxgRNEREx2JlZbFNebbHetRVpdabLrahM561cKO4ze
         Dg7t8xwFpCux1G5V1Eb8cKZvRRvXa1St2yCCtiDTHHaq/7qJxchYMD08p3BFedI2ci65
         n/DNogeaHqQ2za16LZNITUuov6IIUSp7caw/byR4gzkQRRbbHOV8zUJw7N98lOs3c3C2
         uQETecy/Qf2T0R0sx30v63AGx0/xPeud3CHV8/oP4rhZxwxYBBd+ALa1gtPqF+aX3SEZ
         wgdonuoFCt3bpNBHX7rVXzs5bM95jYFrepFLhM0V9puHMcPnzfBwx/fKz79s5hC5vy2D
         9KiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796062121; x=1796666921; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=HYtm3YH4HyAYK9qFUZJ+C6+JlCEFYoSVZPnRNp4vQzvGIumXiGZEGkKZx5lwKbcCgl
         5YLktcWmzAEibDSGReCi9MUyQ5coNMgRWGYPRMWhQ3UievCFu6a7/arc3qpYe5bgrWZb
         ZUC1of6DOTALX3ivVmxxxEOPhgaO7JmwCFrX0Dz0rJiUFuhUcyySz1W7Mxxb+FzhEhH/
         a5poJh1tfGXdetlpl8VcD5PXOe/cypnoXi8u/SZ92+/KD50pv8+Nc/GHNj0x1lgiDpVK
         FN/KSUFabxLM+nVE/OwrFjzMH8dinam0MH1tZnL3t1QtnbyDsvpn5fpBCN5bmZXkNY3Y
         ELiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062121; x=1796666921;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6jd3s1ZB7GXbJzgEe2UUd8Y+kVPeTLX2nl/67s4Tj04=;
        b=rJpMa+DHe61WeMQBD7hdxzFBRt2SG0qeXg09PMS8QQOQJox3hvfwYRB18SFmlihHjs
         edNePHuZ8CBcwChO+rreoRxkGkL29QGCFnf9qVB/e3YNw+wUXkh4DSKeLKWUs3kO3KvG
         t37NN2ymGgIYenNE1ljMn44VmZOk0tiz35LcSL5f7px85wTSCGLdkAtJXqxrsquZRqwK
         2h/QIQZS0FyLIccHilGA2shKd41va9bhfeuCmbAJ2e9x4DyUz6s9P09WJsfJ4f84DbdD
         MRW1WLfq178nIhBI7v5lOcCaj411h1IiRnCMzos5530JLWXkQuKfdEkvtFF1pRttWh+/
         aldQ==
X-Forwarded-Encrypted: i=1; AL+hErH2xrhtW9wzYdEL9t21O11by+Hz3AEdU1FDOuHlSJj+VDpAwGba5csCEvumfmzUYVuQqrMrdWhqefIiehtjo+o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+RLg7DSysr7/2F4IGL1kamKmGUhzzfTkho1F3R/5ZUj10oVBD+
	Rl9g7T/W8Kl6SMehjRQXCQwAx0uiwtr7T/7muCI7yVxXKHH37hPILEqS0Yc+70lkwmEuXhd8l2a
	if/xVZzNzQrvDoF53SaxyRSrBv3yKGuDQW3MkLqnC
X-Gm-Gg: AZFdTZfeP5Mwq6S+pDwruR11LPC0fJYJajia5KPVDqn1CmQbaXBP7Z0SAuVOIkV1MuD
	dTUoMJ2cYwjXSXaq7I754d4z6RWeDW1iuWqDMOXywGhN0+Boy2XKpcHLoz+clo04k9r0oxiZQi7
	7XU9phEQliu6kC4CTTVK5YVroN8suTyGuqSMKGGuuD4Jrtm8G4qeeBKm7v3PvnhB1Ki1ipQLgJp
	jWqgmuj7PbLzOcnO3PsnD2UE7Jx1Yoe3vpgVUlEZmW9gqp519A0ZOzlNUSWRBfgY62hlsANHo0x
	h4OaoDB1ElJjh58vAKP46dKsZyCz+UDdJUSJlV+1u7cj7mtzk+Ozf6zBNUOaDxWaKXfg4ZYKVpF
	wNqPIs7oKxSEKHSgycq5DtrykC0O3JkcHrL3NZwhYJnl9iO7h6E0efqUiJsU+aS6ngQ/l7rRyu2
	8kVK0uT01yo4XtBmJFuAc9T2rPqQ==
X-Received: by 2002:a05:622a:1b94:b0:532:eff8:3491 with SMTP id
 d75a77b69052e-55d89075962mr145463541cf.14.1796062119844; Mon, 30 Nov 2026
 10:08:39 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
 <20261130012354.1894611-4-souravpanda@google.com> <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
In-Reply-To: <n46owf63uad6fg6bk5c7c4vgshp53lef4axpffr2u25zzq34rw@ktwndrysdldi>
From: Sourav Panda <souravpanda@google.com>
Date: Mon, 30 Nov 2026 10:08:28 -0800
X-Gm-Features: Aa3M54rOjEDqUXZo4Ytyw0SRN3fTUyxnJOc-6E01gf3JAZXQ7EIf1tg5rnEUnBQ
Message-ID: <CANruzcTZZhrkmczVD_gEG89odJ7ahBBOZEr_nsd+R+2vyvPJLA@mail.gmail.com>
Subject: Re: [RFC PATCH 3/5] vfs: allow fallocate() on character devices
 implementing ->fallocate()
To: Jan Kara <jack@suse.cz>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org, iweiny@kernel.org, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, nvdimm@lists.linux.dev, 
	linux-cxl@vger.kernel.org, virtualization@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 5:55=E2=80=AFAM Jan Kara <jack@suse.cz> wrote:
>
> On Mon 30-11-26 01:23:52, Sourav Panda wrote:
> > vfs_fallocate() returns -ENODEV for anything that is not a regular file
> > or a block device, before it looks at f_op->fallocate.  Let a character
> > device through when its driver implements ->fallocate().  All other
> > character devices keep returning -ENODEV, and since no character device
> > in the tree implements ->fallocate() today, nothing changes for existin=
g
> > drivers.
> >
> > The first user is device-dax, in a later patch, where punching a hole
> > releases device memory.  An ioctl could do that too, but
> > madvise(MADV_REMOVE) is implemented by calling vfs_fallocate() with
> > FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE on the mapped file.  Going
> > through ->fallocate() lets an allocator release part of a device-dax
> > mapping with the madvise() call it already uses for shmem.
> >
> > The permission and sanity checks in vfs_fallocate() are unchanged and
> > still run before the driver is called.
> >
> > Signed-off-by: Sourav Panda <souravpanda@google.com>
> > ---
> >  fs/open.c | 8 +++++++-
> >  1 file changed, 7 insertions(+), 1 deletion(-)
> >
> > diff --git a/fs/open.c b/fs/open.c
> > index bb484b07390ac..0f31caf9e7597 100644
> > --- a/fs/open.c
> > +++ b/fs/open.c
> > @@ -321,7 +321,13 @@ int vfs_fallocate(struct file *file, int mode, lof=
f_t offset, loff_t len)
> >       if (S_ISDIR(inode->i_mode))
> >               return -EISDIR;
> >
> > -     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode))
> > +     /*
> > +      * Character devices that implement ->fallocate() (device-dax use=
s it
> > +      * for discard, see drivers/dax/device.c) are allowed through; al=
l other
> > +      * character devices keep -ENODEV.
> > +      */
> > +     if (!S_ISREG(inode->i_mode) && !S_ISBLK(inode->i_mode) &&
> > +         !(S_ISCHR(inode->i_mode) && file->f_op->fallocate))
>
> I think you can just add S_ISCHR() check here. If ->fallocate isn't set,
> we'll return EOPNOTSUPP a few conditions below. Yes, the error would chan=
ge
> from ENODEV to EOPNOTSUPP but I don't think that really matters and if
> we're going to support fallocate() for char devices, then better keep it
> consistent with e.g. block devices.
>
>                                                                 Honza


Agreed, that is simpler!

I was trying to keep the errno unchanged for existing character
devices, but being consistent with block devices makes more sense.

I'll switch to a plain S_ISCHR() check.

Thanks for the review!
Sourav

>
> --
> Jan Kara <jack@suse.com>
> SUSE Labs, CR
