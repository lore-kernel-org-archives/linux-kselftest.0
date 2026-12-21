Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797882193;
	b=sZbBw5oyzF5p7eyMYLGa95IpqrWWwOyWM065NCAPvlZ7x9WSWkY2KhO3NFOReyMe2eoc
	 mEZsQULFVf14rhdb5lVZz9WNK4Yp9SLCr2VpjbB8pqNIwbtH31sUy2Ik0tm9l4r72exav
	 ehEkJYlwfKlZZ+kLzEZG1hRCH3fSkc3TIFQ2Vwn1aC4xI/NbOljUpXYEjfgjWI27IzK0x
	 CDYn93ez/CW/tb1YcS3m8MYmf7Y/KCx9+hLDrIr3W2WCgMHlPK4MjqEMVN03E8viMkTE6
	 bTj2WLANxlOCFq2F2+kZw2Huw7v/DAOExXnouM1JOqJ9v0lRlgBNN24+EbmyDJdsIOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
	b=eZlUkqB0QwDEtkGzCjSHVLFp4r1s/7J6KYkb1DJERIilI/dl60IYyNhUfqPVnCUgYj+P
	 1Y42KeGOcF8m8qUKPmrUvDTSJuiFJ1V4U5GiyD7ksqNBkiOSqcwMrSlHOtPQkrpiLv7dZ
	 oM1UpnLQHgV4ybpPHEaVhpdMt0H89qeaygDAmjwchoptwh/WgSplugtEIQzTOBxZQEZ3B
	 VqmItCx5TuV5tBcagzapMp2JBPabVffDZG7+j1UBq+kZTXi2YLM8fAyE/5VulwFw/IDYb
	 HDc3Pa+IMW2EzURrxYJfNSvPwEmGZjwDq3e0COmldjQiwOb9qsUWNMhlEBTWWaTJaXg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D98606A334
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 19:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5D98606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QCrGIzwe
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6cf97531cb3so4168a12.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 11:43:12 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797882191; cv=none;
        d=google.com; s=arc-20260327;
        b=Wnz1eN7lfuBzqxYPAwEm+a9RKb/CtdYBuvU3S0DGhMq9dDQ+aXHHnkKGUPAxS/3jQQ
         X6aicA1L+d4r90yjlgmNiAM9UeiatjzJjLHix63ZY0fSzo+E7QJ+mhUwekfePxEzaJfc
         OtYBGd8/HeDhSQGawt7C32yRaywGqNHEt8u8Gq3n2+bXG78T4EjCJtzhWAFgBwRsZ1Kd
         BZd7owgVEPXPLsCgbXNiqYKl1ne7GunGBLJyzPRFwy0SoHCRTkzPH9Kc+rpGrrcfkCUu
         niIwqSJuQ3BhfrjHQw829CPVhHLgsbLrEovkKBjGLgtypplgU3iXtlG5K/Q5wZwG6/Gs
         L97w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        fh=OwLrJVTbFEv2lzoUyF6B7YzefE+QYzHtb8CDHKhf07M=;
        b=qABavv8VdWqurz/Jrw7WwLV32kZZacUvk8vzYSzhSJv0zJdwVv0IUBS+QU+vGebi0C
         4avRyx16e5W/KPAvnLiaXtpztwUGVKmA3ymUBAuOY4ts+sroEdVcEZ5VNw/3wsDF7jGh
         AO+ilNW1bnimtCEV5XaoIwjO501xysOPsLGRKDLEZOpoUcgexyvumN46NVMHeeMtX5IS
         W4tuXO6U2Klt6AIGzBiP/ZVWdXxmTuucQe97Q5dVrlugljVJfDj83ViVTClShxMTtLPn
         zp89t3Qjt2MQnr4L0TSuSAccMgxAlasbLufWhAe/+Pe2LIMveRzWof5xK8kFrL1JhZjh
         erdw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797882191; x=1798486991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=QCrGIzweTOufrEAj2QUvHetl2QV+3hDBJa8wuyKaihxSXzBUGsbSQahUd6feoh3V/c
         WjRoaZf+CWbiId6uFmcnN/685YLuXcrkGTL2fk99QEoaJpmRYsjOkfrvOqrG1zyg9ALS
         zJF8gU5dg5AFvZDx6ESeP1EXcHuBZVbJCoJMr56jnIDmxgeqJKA3oa1O3kmm3f84+JT1
         qIlulEoEoFAnY92qMERJZ5YEv2cZmCY52ZH3m/fcXyvmPWKJfdj2I1NW29/Jk8eUuAx3
         hbkCa2TycuxbWHiwJSFPzA6TqQfIrDNNdxq+fIrrFSWbKEAJOGQfEdTCzdPREeMz5c7Q
         aPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882191; x=1798486991;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zdt4JXPngzeso6lh0rrtKVzH/LXca9i4+TWLm6KvHiA=;
        b=ANLNe+LZNWD6xKsWT9m8iKRvJ9Zm+RGusKwAFnanJjlFmWMdEl0D92Lsvs1Mtk8kFo
         gDbok5EViqkumYVEZ/2g3R+38Mr9MU8qkpC5nUoajhCnWKIB5/I0/5sLHUnU9PbZsSP8
         muNGzIOH0C2tID9OF2n1nJFVD8ufjtts+N58JBHB9w/ZiK1J/253UWeZ1SXmXRggBOO9
         xOhN0cmMaeKHxg3Bq2QSKq8ng/pn0MbVtMEyERENoxg6z360706tM7meX4BrHbm3ZGTd
         rtP1w8tMMmFil4+LdNrAik+zsH//WVulHg72oxOOavun97Ha9plK2UD/PpFwhGDcKvOk
         mLfg==
X-Forwarded-Encrypted: i=1; AL+hErHOzCVx+u5kso/6D2p0wuEJ7xf5QRbQseoke2Xg6hLieefoEZNJaIHYUndzwH0No/f90VUHO/LRBveKWAoQQAY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzjIiJL/s82m7kP98VdrBtw/aCPao8D2SO6YxZZmggD5u49aP8
	1jnXtD2s4AbOAOxEOyTBgiV/nl7iYzW2eP56YIrH6Vu+hfwLRbjcth2QZuCEiziINJhazaSdi+z
	mLw0/g+FmSvQ0qkgThFXVOnHeSfmLTGCXclikxhzM
X-Gm-Gg: AZFdTZch/CJhj6lrE9nbmEFTGmvtmIRYgkKz2E/nx+t7X3rDh13HH0b8LQfJj/bUK4h
	WE/HL5GQrFC+GJKVXmA9z4Fn+ovTuEo0145s9bqghiZdmIcY+yaLYB1VXr8VzwQyi60eJCNQilZ
	lBg5IxBl7EvXSyyC7HHW9WR0u+Jr2QAguRIW4Vangzi2TJU8D3Ne4B2GCt8WBX95B/6dB8/LxiT
	Wl6OrCe9V4QHkiju0GverDee+ZgqFRbnGxGrfHZ1KmDVdxHPaowF5v5dOIYZDXBuO5mygCQRAzI
	/9gMEBSatcsW00+ZzeQaD8/7HGlJE6wDc5iAlZ9iP8G8Z2tMrxJnLzajWVJ+VzCEFTAlcwSpirL
	vXCf9NT0N/jz1qMo6qymRAPyc4n0xN1MsNF31/io7RB4FuCIs6MtEwl826Zr3+Ww3Y+c4cwKcWR
	nwz+TyrRvcg9TtCoUEVxmUIerdzk6HZkZg/nR40rmZbKDOjVHzfiAlNgcpVLOnNJ97VmRAlA==
X-Received: by 2002:aa7:cb4d:0:b0:6d1:dff1:d7cc with SMTP id
 4fb4d7f45d1cf-6d2b58c054cmr4908a12.33.1797882190451; Mon, 21 Dec 2026
 11:43:10 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com> <20261216140431.3ecf9385@shazbot.org>
In-Reply-To: <20261216140431.3ecf9385@shazbot.org>
From: Mina Almasry <almasrymina@google.com>
Date: Mon, 21 Dec 2026 11:42:56 -0800
X-Gm-Features: Aa3M54qZE4NuaGOxXdW9Gq_XwplDryKKNP-_7RThNY0UAg9l0FUx7DVeGJf6NIE
Message-ID: <CAHS8izOq82Aap9kGGda6pkhYGF=2YU4saoM4Kh3uNLsyHKQy2g@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 1:05=E2=80=AFPM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
>
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() an=
d
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead=
 of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> >
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mas=
k
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=3Dfalse install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which cal=
l
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loo=
p
> > and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> >
> > In practice, this livelock is triggered with userspace soft-dirty
> > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> > an unprivileged process holding a VFIO device fd writes "4"
> > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > subsequent huge faults. On architectures with software dirty tracking
> > such as arm64 without hardware DBM, passing write=3Dtrue also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clear=
s
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> >
> > This bug was found by code inspection while auditing huge_fault handler=
s
> > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> >
> > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> > dirty and writable.
> >
> > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > Cc: stable@vger.kernel.org
> > Cc: Ankit Agrawal <ankita@nvidia.com>
> > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > Cc: David Matlack <dmatlack@google.com>
> > Reviewed-by: James Houghton <jthoughton@google.com>
> > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > ---
> > v3 -> v4:
> > - Rebased onto vfio/next (no code changes).
> > - Clarified commit message impact for arm64 without hardware DBM (avoid=
s
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> >
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_p=
ci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pc=
i_core_device *vdev,
> >                                  unsigned long pfn,
> >                                  unsigned int order)
> >  {
> > +     bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > +
> >       lockdep_assert_held_read(&vdev->memory_lock);
> >
> >       if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_=
pci_core_device *vdev,
> >               return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > -             return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +             return vmf_insert_pfn_pmd(vmf, pfn, write);
> >
> >       if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > -             return vmf_insert_pfn_pud(vmf, pfn, false);
> > +             return vmf_insert_pfn_pud(vmf, pfn, write);
> >
> >       return VM_FAULT_FALLBACK;
> >  }
>
> Applied only the fix here to vfio next branch for v7.5.  We should
> continue pursuing the selftests.  Thanks,
>

Thank you sir; continuing to pursue the selftest.

--=20
Thanks,
Mina
