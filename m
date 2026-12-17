Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797488352;
	b=n3M6Y0yIlrbfzYSLHyMor4pqdmmS9twfuve1pw2tUDeGeRT/1ZFBYoGYjmG+BnOKcvL+
	 P5zMwXIv90jsQhrBuEbN0dJD74TLsiDgxu1hLfuGqEeVskv2641sesjLXRC4QnWbSKc3v
	 lvAJ/YjZ1oqCGrYkzKq00e0DsD0wh/P2/oFaxNtseNAkiTITbeKj9KF0AnUoxsnMnQV9u
	 LknEMWY8XFZQtxPrYyRx40e+DyIeAQeX7s5a6Cyd4pezmCSi7n63MLxFUhpe7//7ICseh
	 BcFprLaBJ+k09/5klIiU5LykpwYLysoWNbQo2mki3FHknXyd8i1D93PJd+AGqewLiCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797488352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
	b=iqwptaKIZQip2ENh91GzN/NRAY7AKRwQhlgxE/8cM2YqSXVo7vYXK6PLat2laaRWokdM
	 YeCxKyMGP1Xhdba0J+dZI7YQo+zlCM4CN38uums5r0/wYuKOhWWSdhAb2K6PeYPs/a9JL
	 4kfyLK1Xr09bMCdS1qymyV8Ik90pDPL9Dzw+vhFqWldYZ17ci1bKh93+bSIVCYRPkCtbZ
	 5mo1ho8g8BNn2T8nDmgbnWzTCWCFw2YTRr3x0GOUAthd+KJEJR50EQ7jRNsKNszkwVn+v
	 8EF+LY6nCrIefeR3zRfXdUcRlLk6D9UZPubkdIyErZpwWtW8zS8iO4lFmGXQmsqOp5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQn7HaiV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8952B606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 06:19:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8952B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gQn7HaiV
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-56020306a65so167431cf.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 22:19:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797488351; cv=none;
        d=google.com; s=arc-20260327;
        b=JXQaBNC7wbLMCvp7B3MV2H1Un/SYmPq7Lp6LJbJm5vUlXKd0/8v7fUQA8V9ErVpaXt
         /Egg+bp4bOkJVayP0i0gmZoXmlBpLpmVkvreQujWKCaYjzi51T0ZE3Qn0vV1HYuXMLiI
         E9wCWDfAIaFOkSuvACfwyy4e/txIFPm8JnTNFAOg/Nra1WVyAANYvHVbsmNBLTuz76XC
         VGvmRnphVQZiyqGA6GSjtz9o2hiDNuBj7yWQt6r0ONndN+bqZCSmqKGXsmm57MrRkzLw
         s8AJsCvoiAu4NCYZwFYX3DpPTTVgpc5iF0ckasq45tKenY62JAJSZgdtu4r1xjlwn+Mb
         tvKw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        fh=tSL/4I6NjHlx+UnXeV6HSyiQsYCaAHko4s62hlfBNZs=;
        b=apt+pxGQTfI/wqGIG/BEZesLYDOPDOG4kmqNrxa6sbixXW1p1a4iL7T7c098fq9xFZ
         332pEIXYbv5tUN+cvoSmMgOoyVYDD91lKkgUTseelmV5ibY8YkJkd4cFZY5eDn+V4pZ7
         rhFnHizZ+6Ome1PnebYTs96P9hMXe0ETakJ1q2uATJO5sZlbn7YNiw3Qe141/rvy5uMt
         JVRO12tOo03q9iZeKH/nS84ahzfZyH3sk3D48VGZSkohzeNj8qIPCvhZYcga30sO9yPU
         JqOzKcNp3iMZGmZug/zg6A+hUw4D2UGUrnZEnj9B04NzwkEK7lz30vQVwFgcFbEXVfxk
         XDyw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797488351; x=1798093151; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=gQn7HaiVDkmcZ6XcrnDWQpbe8jvTqafiobzfFoT/koIGf22CEwUaJmynUMP1VgBSy6
         EYyMd9TeDR6OGu20NYvD++shZOQM8Cwik0iUy0JMWGZoVcJaSy5PZLGbp5i4GpxmDrEM
         KNeIoK60IWGwkmdSxAat45Iv04JA34amhCbg1xuUJue4XnmXQlisxeiPwMmsxii3kAis
         rxf9wzpznxHWl7P+sbeiFHxIPm6xI0op6dLq5gVMbPonJxo9ah84N45ES/Fa9WxH2J48
         bsVVTnanjo8ATMGsCIbMbyeS0tk1GD8Uz6Ta5FFkl977TUWvvev0D8WwA7PJrdoLtRSB
         4C4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797488351; x=1798093151;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d1OMuCdbrHwpi2L7pl+xpY+3ccG1ftxhTbKqoA43/ds=;
        b=XpWa2w1+8tWhKMNIn3wiKMNVTTITY2UMAmzwkBSrfpOrvcaxYZww36BgzSR3lW7vZu
         UNbWuZS4lDNDJJiVsrecEoq2yrJ+pNunmAqOvvhM+9Beg8SAAlROZwXd0+2p82DaKQOf
         5ReyQ8h0KXuR967DfB97sTiAAycyDEhwLesy5SBZplRIt6cjSn5rmkbAF10HDDJcB5fE
         zcfN+RNg1cgi3+B034dsrxOZDBtYIshT3arTuixoO72fkUlDAsNFuY1M24NYWYZenTzv
         J0VzCg/jBYlpapFQjjV7LMa6HNN8XJUCp/ji8Db1M3CTBNcPU0VDNr3xWgq8+0mzT8VY
         xcBQ==
X-Forwarded-Encrypted: i=1; AL+hErGUSkUB3ooD0gKCgfk2vwGrnFDsKokaOIJaWqRPs4hpbHI2Vm5fsaPaObsy53nfyLOx1fk38RTvhpDb+8dFpYk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFncNP+2gASRFnfnOLslkQ/7q2m9cQ8CPnDAbOMFdc99OY64VX8
	njgPcagMz18PY1b4BeZO9TD0lQXEjb6hr+YK90FaqLFik0W/DaOOMMsZ+c4YDbQL1jG6csLgoQ7
	37/OMV79jtrmWzl/MzEY8h/A01nkVHXysz2rFJctn
X-Gm-Gg: AZFdTZc86j7ExcXk3AstCmEhYB7tT7PvMja+vOLAnWwfK1xqw6ihaNBOpPWa7G8JXtU
	rk4ViDhhAofECgK0WKJKfqHdRqPjUn2eItKAQmhs2lc51mLtJrk4Zs4C8OW9OWJPX3FMV7Ne0gb
	DkCSIOqVzV0ohikSmi11KYYXpdcFlWqs6ROrZOrF/zHFgd0i9XWB6oF3qiBUrY+AT3yfpjvhte1
	17nrX/mBB4b7TthrDtXiUijvSCzmDTy9hxA2J2076AoQab05hLhyUd9BfcccZe0izPCyDonmXhu
	tb01CLU+39kFuLmCEGIQcBy0kJOEXyFW85EWcK8fnHFE/3lfp6zxl1cHz0WxPxRNOU+78csYL06
	zGH/4UTh9mmNX7LId+za8bloXkYZInupYVmKL7s8S5JISKoL/3eYueRmageHGKtGOfy0Ls95SY+
	bP0z7LjXmjnQIR56DaEQRG/RkcUQn/OiLuI7HINfERBJk4OAc=
X-Received: by 2002:a05:622a:408e:b0:55e:3713:54d6 with SMTP id
 d75a77b69052e-5604aef3253mr6924801cf.28.1797488350769; Wed, 16 Dec 2026
 22:19:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com> <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
In-Reply-To: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
From: Sourav Panda <souravpanda@google.com>
Date: Wed, 16 Dec 2026 22:18:59 -0800
X-Gm-Features: Aa3M54qFqSjVAO2twF4q2IOeoN1dC94a0cH6xdqMxgNTVCPePf8D-h4nEaaOjNU
Message-ID: <CANruzcSRf7KGq7fJEJs70EOL3mSwztW4oj6TfDEdZE0K+wVCEw@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:54=E2=80=AFAM Pankaj Gupta
<pankaj.gupta.linux@gmail.com> wrote:
>
> > Device-dax on top of virtio-pmem is a cheap way to give an application
> > in a guest a large heap.  With 1G alignment the guest spends about 4K
> > of struct page per GiB instead of 16M, the mappings are PUD entries, an=
d
>
> This is interesting use case.

Thanks for reviewing Pankaj.

>
> Is there host side code (QEMU or another VMM) to try this with?
>

Yep I had it locally, now posted it as a QEMU RFC:

https://lore.kernel.org/qemu-devel/20261217042552.1929711-1-souravpanda@goo=
gle.com/

Other than that, I have been testing with CHV.

> The RFC said the virtio side needs a spec change that would be sent
> separately. Has that been posted somewhere?
>
> Thanks,
> Pankaj
>

Here you go:
https://lore.kernel.org/all/20261215034222.3075178-1-souravpanda@google.com=
/

Thanks a lot for your review.

> > the guest physical layout never changes.  What it cannot do is give
> > memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> > application has touched a page the host backs it until the device goes
> > away.
> >
> > This series lets userspace punch holes in a device-dax instance, with
> > fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> > madvise(MADV_REMOVE), and passes them to the host through a new
> > virtio-pmem discard request.  The host frees the backing, for example b=
y
> > punching a hole in the backing file, and the range reads back as zeroes=
.
> >
> >   Guest
> >   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
> >        |
> >        v
> >   vfs           vfs_fallocate()                              [patch 5]
> >        |
> >        v
> >   device-dax    dax_fallocate()                              [patch 6]
> >        |          1. block page faults on the device
> >        |          2. zap the align-sized mappings covering the range
> >        |          3. -EBUSY if any page is still referenced
> >        v
> >   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
> >        |
> >        v
> >   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
> >   =3D=3D=3D=3D=3D|=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >        v
> >   Host VMM      punch a hole in the backing file
> >
> > The granularity of a discard is whatever the host can free, 2M for a
> > hugetlbfs-backed region say, and has nothing to do with the size of the
> > guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> > discard zaps the entries that cover it and lets them fault back in at
> > full size.  Guest mappings are never split:
> >
> >   guest mapping   |<------------------ 1 GiB ----------------->|
> >   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
> >                                         ^^
> >                     released to the host; zero-filled on next touch
> >
> > Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> > to 4 add a ->discard() hook to the nd_region and the virtio-pmem reques=
t
> > behind it, patch 5 lets a character device implement ->fallocate(),
> > patch 6 is the device-dax side and patch 7 a selftest.
> >
> > Changes since the RFC:
> >
> >  - Patch 5: let every character device through instead of only those
> >    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
> >    instead of -ENODEV.  (Jan Kara)
> >
> >  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
> >    overwrites device data, so it now skips unless DAXDEV names the
> >    device.  (Sashiko)
> >
> >  - Patches 2 to 4 were one patch.  It is now split into the nd_region
> >    hook, a refactor of the request path and the new feature.  The
> >    ranges are checked in one place, nvdimm_discard(), which also
> >    refuses a read-only region.
> >
> >  - Patch 6: reject misaligned requests before taking the per-device
> >    lock for write, clear the device_dax binding flag before waiting
> >    for readers on unbind, and fail a request that the ranges of the
> >    device do not cover contiguously.
> >
> >  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
> >    device that is too small.
> >
> >  - Rebased on current mainline.
> >
> > RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpa=
nda@google.com/
> >
> > Sourav Panda (7):
> >   dax/device: validate mmap offset alignment against dev_dax->align
> >   libnvdimm: add a discard operation to nd_region
> >   virtio_pmem: factor request submission out of virtio_pmem_flush()
> >   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
> >   vfs: allow fallocate() on character devices
> >   dax/device: add fallocate() discard support
> >   selftests/dax: add devdax_discard tests
> >
> >  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
> >  drivers/dax/bus.c                            |  42 +++
> >  drivers/dax/bus.h                            |   5 +
> >  drivers/dax/dax-private.h                    |  17 ++
> >  drivers/dax/device.c                         | 195 +++++++++++++-
> >  drivers/dax/pmem.c                           |  15 ++
> >  drivers/nvdimm/nd.h                          |   3 +
> >  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
> >  drivers/nvdimm/region_devs.c                 |  45 ++++
> >  drivers/nvdimm/virtio_pmem.c                 |  31 +++
> >  drivers/nvdimm/virtio_pmem.h                 |   7 +-
> >  fs/open.c                                    |   3 +-
> >  include/linux/libnvdimm.h                    |  19 ++
> >  include/uapi/linux/virtio_pmem.h             |  49 +++-
> >  tools/testing/selftests/dax/.gitignore       |   2 +
> >  tools/testing/selftests/dax/Makefile         |   3 +-
> >  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
> >  17 files changed, 818 insertions(+), 40 deletions(-)
> >  create mode 100644 tools/testing/selftests/dax/.gitignore
> >  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
> >
> >
> > base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> > --
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> >
