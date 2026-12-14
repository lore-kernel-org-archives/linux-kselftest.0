Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797278061;
	b=oq507PN21XOpSzCrENyCrTEAo5npPo+7AHiy+R25KsVBpI2LqH0kTbUITCMiQLNfW1bw
	 YRA/TsOELmNl9k0pGyjYFexEhlfW0SA/sIlpT6c+lEcIDrvv9+slHPROJ4No4V/932El7
	 VX1QnfXrYssYd5giACyRt6IKWKw/RP3Xsy+rPvqPoEfqc0F2n0uBIgOpvIN9Ncj+pZuJf
	 erohVPTuXdsdcw+ntmHcFXNqN0bia+fMF8KeBeBO9z7R6vK/CxhNmZ7RjdhPEwdwsYUpO
	 2BBIVk/i04gleFNpqZX1XY2ES1Z7BXUon6ZnVtIDKrmI9jy1VLZLvG0RiEnK5nanVtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797278061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
	b=GBHbkvcIaGKl7JmllUN0uqh3qAWq0FplZa+OgU5KAYCvxJZXlPahXPA3fpfKXqCEMIPc
	 ZMUCEHakS/DWomLxuaVaiaRuL2i6T7RBKG+vapxKuUlrJFoBphfOr/DBUxBOojgHWOxX2
	 Yt3roNus/IPhztpqcRIqlzUuhADuT+2z6HXTYVtTdeoN4hxHjEm8u00+7mXYFjdNCBvi9
	 N6NuE503XiyEXTM2dFJ4bLIupiuuj3s093a42QuYzzwjJyn1d+Qx/rb2b3wiD6i0mtrKZ
	 /0mk0uG8+e+aVdrEPsRfzLjN3S9S8k4xFhHwkoIW7SxXCDhWg4vgJiyjlAW8zTXDNow==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk;
	arc=fail smtp.remote-ip=209.85.160.53
Received: from mail-oa1-f53.google.com (mail-oa1-f53.google.com [209.85.160.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808D7606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:54:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 808D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGzkVjqk
Received: by mail-oa1-f53.google.com with SMTP id 586e51a60fabf-4d113bb814eso387564fac.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:54:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797278060; cv=none;
        d=google.com; s=arc-20260327;
        b=H2ot/rqmk/fn1p/vKMVDgAR4Jlnla0m1RfaNvsYdpzUDgT3MsSuKY9F7pXOPRop9UI
         Fb6YL/zKUfeSxopcWkU81EC9P/ScGU9S2NutMkIXeiVXe1SFIWhWwmRjU+PFMq2AAqAs
         TdR0xsrN2WyN+h6A4g8AwklTuOCqgFGbDUg26ZRCiP4zYmt/w0GjgwHLq+b10QrTjGCY
         9z/qGtiQ7DvF3l97ESN74rBSc2Cef0EQcFwpw/vY1IGV9OaG+xnJmhUr4x+wodHZXo7a
         KCQJXPKC82vU0KCwo1IS4E8k9rPshdNRm/d1mgzUcDfIGeEAkS8OiqCtUYMburm6fPrx
         TwGg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        fh=iz42HiuGVTaB6hu8ADjuE701QlIuHTC6JMn3MLOqV/4=;
        b=j3EeFNpt5zTKrhm+P/nlBWPn7OTmEQscLO/+bEUtLDLOGeOinwzUeQXK4dy5ZMbRk+
         ggBgaWM6AONtUv0yDYqUR8bQnqx1dapN05FNHVoRuclATEilUz6OJpUq2gBJJ9pZlb9p
         cti7O6P8gQmgpXLP8BENIGpqMceqMMTaEWifYKFQRw6xI5/MJel7lbjPjPtfsqyEU2si
         ER6/5JgAQHLnc4Ndg/t689FSl7QCy90s56x46KVoDKCgjFVdpSx6oCkojVbIWj600dsu
         ot7tO+JeDGdrHzWyk+SBjSZswDW+o0O8vi+g1nIHa20Qfz/xur395OdZ7H34SB7opvxM
         lAKQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797278060; x=1797882860; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=CGzkVjqkaNcnRgx0GU+9D3pNHm0NxY+C0zY2qf3YoUC4KDPox5lVkmd+6B0MnqGSFp
         fP0fn+fkgkqWUMiH/kYu2ZlqGdzpuYg1ncnfe0kORB7qE9fxSl5ajfi810nB6LOVJHwA
         yIZlDquLnrtDM8Y777rJHwJhrEJNV5SWrTKl42cRIgAq074Jh8KdfBB+eYZAyniwyK+W
         NjzXgJffRgVZ0Lp35LkigcGL5kBDXakcaYZkPrbpIZ48L3XeILtSxTuKkSllCoJYILPY
         5Mx4xfK79273gKF0JRG5OJuQABL1ZHn6QYiKqCkHcX1ttjx+4YcDgpaGtQHWPucaBEfF
         5SAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797278060; x=1797882860;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hiMbe0dgQghv+fbolMPLE8i701qvGBzVn3bFZuCx0xo=;
        b=Lp1TiS199kE23YBV8gwxhkux2x96pLTk2Q6U51KHTan+Vv2NWwdYyeNtKE5SzP/LYe
         t4o0K016ZIcPDwnxKrHXGMr8x/NrCq/RWBYe3hRGT/aaPiM22kf+QNUSeO/jROFcp7k0
         dz2A4r15Ptc9wxV3/SH6/56Fgha2hocxF8JcP8xZ0sIEUmVpfWxdo/R4Le5z7zaZBJOz
         bn1hdVMe6PC8dfD1sMU0pTrZJAcbzPbXHsC8YzaNjQtDlxCjEzANQKMRSq0wCdFcT1Ot
         DC349bXpZ0811SD8jVxGFNHB9yhKsPCrA5tKAH89Iq95t6Ffj1U65ETpo8oh5s3d409Q
         KZDA==
X-Forwarded-Encrypted: i=1; AL+hErH51V45Q49ZPT/+gqCubXTSZLrPMTwMVcypGwM+JIHScEscMAY19HvBvYC7YkvtjsTYR3baXPfmcLpweQOKmLc=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8DzYglsicwNfPZtmqM+d2/auh4k3O5o3dTa8CFimoKsU8gOpF
	TyV6xV9UZO6of6LSyRk1LM9fPqU2N4W0FIlbibsAP86hAcEg/Ge53FseVJCMYrjQvjSXqVnYMDe
	Koc43XpqRG7MPPN2igLzdxIgEyjnlbxk=
X-Gm-Gg: AZFdTZd67XQYFGT+qlqN1rqzKixJjY4jo7egtH6WS+/WVuQ6Tvx7W1guHyRsgLmcHKo
	3E6sxNgOehz9LWZcQVEap50/rZKCd3eFjY8ynr7loJbO7DsC0AAUd64DPZgUuENkotJ5H1cuOOy
	LR7Z7CF6TdnZTaR5UXLhxc3jNDVqAH8rL2SgDQvffRGbeIb1IDQK3+I7hyjKysOItb9ORzPgAML
	d3dcPs4iJnC2LH2tXokW0QVv8DdtbYnJDLeQl/ok7gFjgH6pjuzrqk3OJk/qagt1qX4ZcN88+sI
	mLGW7r2pJ/RBiQAq+TKpLoJT88W4+HoAU4GdV+w35l44ZXF72+fQZ982PVVatj6oX8bFAjxmUyW
	wbepGIYrxBSSSw0j67nafQvutRr0Fddl/CwgH9GXq
X-Received: by 2002:a05:6870:610a:b0:4a7:1eed:e440 with SMTP id
 586e51a60fabf-5064d71934bmr13216fac.42.1797278060406; Mon, 14 Dec 2026
 11:54:20 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
From: Pankaj Gupta <pankaj.gupta.linux@gmail.com>
Date: Mon, 14 Dec 2026 20:54:08 +0100
X-Gm-Features: Aa3M54q96tM2bYagFaWSFPwtIA8JkImyBarIzKcm17Wo_qKB19kEuUnbEOx4u6E
Message-ID: <CAM9Jb+hB97Z6Rr2seusZKAw1it-MnqW0Jg_8VaHX7oOonaYWHg@mail.gmail.com>
Subject: Re: [PATCH 0/7] virtio-pmem & device-dax: host-backed range discard
 via fallocate() / MADV_REMOVE
To: Sourav Panda <souravpanda@google.com>
Cc: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, mst@redhat.com, jasowangio@gmail.com, 
	eperezma@redhat.com, viro@zeniv.linux.org.uk, brauner@kernel.org, 
	iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, shuah@kernel.org, 
	david@kernel.org, nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Device-dax on top of virtio-pmem is a cheap way to give an application
> in a guest a large heap.  With 1G alignment the guest spends about 4K
> of struct page per GiB instead of 16M, the mappings are PUD entries, and

This is interesting use case.

Is there host side code (QEMU or another VMM) to try this with?

The RFC said the virtio side needs a spec change that would be sent
separately. Has that been posted somewhere?

Thanks,
Pankaj

> the guest physical layout never changes.  What it cannot do is give
> memory back: fallocate() on /dev/daxX.Y fails with -ENODEV, so once the
> application has touched a page the host backs it until the device goes
> away.
>
> This series lets userspace punch holes in a device-dax instance, with
> fallocate(FALLOC_FL_PUNCH_HOLE | FALLOC_FL_KEEP_SIZE) or
> madvise(MADV_REMOVE), and passes them to the host through a new
> virtio-pmem discard request.  The host frees the backing, for example by
> punching a hole in the backing file, and the range reads back as zeroes.
>
>   Guest
>   userspace     fallocate(PUNCH_HOLE) / madvise(MADV_REMOVE)
>        |
>        v
>   vfs           vfs_fallocate()                              [patch 5]
>        |
>        v
>   device-dax    dax_fallocate()                              [patch 6]
>        |          1. block page faults on the device
>        |          2. zap the align-sized mappings covering the range
>        |          3. -EBUSY if any page is still referenced
>        v
>   libnvdimm     nvdimm_discard() -> nd_region->discard()     [patch 2]
>        |
>        v
>   virtio-pmem   VIRTIO_PMEM_REQ_TYPE_DISCARD {offset, len}   [patch 4]
>   =====|==============================================================
>        v
>   Host VMM      punch a hole in the backing file
>
> The granularity of a discard is whatever the host can free, 2M for a
> hugetlbfs-backed region say, and has nothing to do with the size of the
> guest mappings.  Device-dax only has mappings of dev_dax->align, so a
> discard zaps the entries that cover it and lets them fault back in at
> full size.  Guest mappings are never split:
>
>   guest mapping   |<------------------ 1 GiB ----------------->|
>   host backing    | 2M | 2M | 2M | .. | 2M | 2M | .. | 2M | 2M |
>                                         ^^
>                     released to the host; zero-filled on next touch
>
> Patch 1 fixes an existing bug in the mmap() offset check.  Patches 2
> to 4 add a ->discard() hook to the nd_region and the virtio-pmem request
> behind it, patch 5 lets a character device implement ->fallocate(),
> patch 6 is the device-dax side and patch 7 a selftest.
>
> Changes since the RFC:
>
>  - Patch 5: let every character device through instead of only those
>    that implement ->fallocate().  One without it now gets -EOPNOTSUPP
>    instead of -ENODEV.  (Jan Kara)
>
>  - Patch 7: the selftest no longer defaults to /dev/dax0.0.  It
>    overwrites device data, so it now skips unless DAXDEV names the
>    device.  (Sashiko)
>
>  - Patches 2 to 4 were one patch.  It is now split into the nd_region
>    hook, a refactor of the request path and the new feature.  The
>    ranges are checked in one place, nvdimm_discard(), which also
>    refuses a read-only region.
>
>  - Patch 6: reject misaligned requests before taking the per-device
>    lock for write, clear the device_dax binding flag before waiting
>    for readers on unbind, and fail a request that the ranges of the
>    device do not cover contiguously.
>
>  - Patch 7: use 64-bit file offsets on 32-bit builds, and skip on a
>    device that is too small.
>
>  - Rebased on current mainline.
>
> RFC: https://lore.kernel.org/linux-mm/20261130012354.1894611-1-souravpanda@google.com/
>
> Sourav Panda (7):
>   dax/device: validate mmap offset alignment against dev_dax->align
>   libnvdimm: add a discard operation to nd_region
>   virtio_pmem: factor request submission out of virtio_pmem_flush()
>   virtio_pmem: add VIRTIO_PMEM_F_DISCARD
>   vfs: allow fallocate() on character devices
>   dax/device: add fallocate() discard support
>   selftests/dax: add devdax_discard tests
>
>  Documentation/ABI/testing/sysfs-bus-dax      |  10 +
>  drivers/dax/bus.c                            |  42 +++
>  drivers/dax/bus.h                            |   5 +
>  drivers/dax/dax-private.h                    |  17 ++
>  drivers/dax/device.c                         | 195 +++++++++++++-
>  drivers/dax/pmem.c                           |  15 ++
>  drivers/nvdimm/nd.h                          |   3 +
>  drivers/nvdimm/nd_virtio.c                   | 153 +++++++++--
>  drivers/nvdimm/region_devs.c                 |  45 ++++
>  drivers/nvdimm/virtio_pmem.c                 |  31 +++
>  drivers/nvdimm/virtio_pmem.h                 |   7 +-
>  fs/open.c                                    |   3 +-
>  include/linux/libnvdimm.h                    |  19 ++
>  include/uapi/linux/virtio_pmem.h             |  49 +++-
>  tools/testing/selftests/dax/.gitignore       |   2 +
>  tools/testing/selftests/dax/Makefile         |   3 +-
>  tools/testing/selftests/dax/devdax_discard.c | 259 +++++++++++++++++++
>  17 files changed, 818 insertions(+), 40 deletions(-)
>  create mode 100644 tools/testing/selftests/dax/.gitignore
>  create mode 100644 tools/testing/selftests/dax/devdax_discard.c
>
>
> base-commit: 368c8aaaef5e76664339c54d364cd65e0a1970b0
> --
> 2.98.0.rc1.278.g4ba0cf19fe-goog
>
