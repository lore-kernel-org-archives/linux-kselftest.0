Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797440063;
	b=hcl1jGQuqwaqCJLK8k4v+LgcQLZkoPrcteDuvahA1xnbBZfHj4wToXVSntaLFv3m1PdX
	 pXjshQAWIU5SnNcT7kkm8BZ6MT3AiMUn3eJLZIoaR2dFVx/MlJkP7ygcuOkOvyZPEJYwI
	 vPpWyyIibiifUwiURrPGltGBz3pJMeuLCNEMn/3WqdKLa0O8lyvoU4K/k/Gw0I7+p7tm+
	 O0ZRqXeZ+ufr8awOwIV8GS81vHD3MLpTEf77/WveDYlKOh52PWfli6WKeqOusduY0lPcr
	 ByesZAdAsbmUozXpfxsTp3miR13B3lfwZ8ZqfuQxZgcn1h4qSqY569hufMlvnEfg9+Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440063;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
	b=lrzaxgGq0sU42VbBrL79NBn7bmGxmVKPEWadzJ6VWnzVvkfo3Iu5vIme/JCF554YGE5O
	 1P4I7jfNnaquJ5BePWi5zSbJhfXo9HLWZVxl7BxRoW1rIVUdWKy+jEuybsJjzYltzVRAD
	 ifEwTAOlj2eGwEkKHNARZ7bKoubUvJ9cO45XnLSj4YN9+4SqGw/EToWyt59SvLb3C618s
	 2cbzh2ehzb5taaU8eSKFaIa8sNxR5Kp4pWe6ipzW7rjA3fh9sWT78hso9+7aD2FZjcWgp
	 /m/UGNWG6Yq0ZpECQo08e4uxqWECMD19UaQ/vBXY4mP3U26X65gBY9epaw09Zgr4K/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="QcL/HcmN";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.53
Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD715606A31D
	for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD715606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QcL/HcmN
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c553eed3da8so305085466b.1
        for <linux-kselftest@vger.kernel.org>; Wed, 16 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440061; cv=none;
        d=google.com; s=arc-20260327;
        b=Xi4AiZMKeGOQMkHT0U3q7KugsH+LjIWRUKQCdM9HuhDfzsa9h860NzhNStpOjOciP/
         8MMsff6vNjinQkPIqyP8BLECL+CRL3/hTQrE5Nms7iJnrLnVBwZWxJ/cOeEG6YgM0B1U
         j3DOgrMUjS17U+VvmESfUn/19IeTzWgdO/zH/M7crCRAUFpVlxN38lC1Cr2jCtP1i9S+
         zDGgUIomqCanSBKHeACi7wYqZ2seebHSo1ilSP2AN/ZvkAp8//rssq/kSablVxPeqxf2
         L+Ko6mvQgC3AfE1Btfn2S6bvj2/bTI8610ogUbmPWbpJ/T5duG1KLHTGUuWoD/A/5RKS
         ABBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        fh=nelCskcu3I1cBj2vDWflS0PCKTKAhzkh01sL6ZB9BQI=;
        b=sWcTnpxJ7BBOeX1HVGmaptWzKm1i92v38BZQWxm4fepMu3/GLsgHpGLdK8GW5wBGN0
         DdC2o2swVP2MImuD0ae6K3bN5glkRvih6fcIE6x5y+HtfRcz6kydNTiz8Z/haU/M6skq
         rmD0q4dmDQhaYQEyATcnOFKwD/0BHk+ghY6R9y66f8UtqnH0+hkaJR9vWkBkPmtQP42Q
         4QGC5K4d5sBTVLrl1/3EeF8Di0eGzRF5qdmmnXY4TR3Xz3nj1JT7Hf5UNSD/zGjyeOc8
         4nMMC3ueK/dMXur7mHn2lHRNluORK3U2CKe8B8U2R946t7fDawP85xYAT9afrmBabRNL
         sdnQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797440061; x=1798044861; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=QcL/HcmNdqtoya27X0DiqRHZYPvDqC9J3Ms9FfSEmUXfDjYvydFB+QnUiw/ho0jiPg
         1Kz/dI0gl/MqFgQ22jb5+Qk/PVQQF7zqqQwYgkLXU1A0SRx1YEGORpZMPx3KnsejeFyN
         pdT0iSq8wWCZS7GrHsWD9+iFuPILhzt/hO6MoWESc/WYux8FHsZ6JamTOvpPFTxMSlgC
         t9lR8dPU+/Cu/Z0Nt/MzTxfZyNhwjfYXRV6IfpP5zRORBx51NfXJup9TIlsEVQkPPSqF
         S9WhMWZuurPhDcURlVg52pqszi9YoAlElSvoohqNDGPd2fZVn4yArA4N+bzaSugJqs3c
         84fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440061; x=1798044861;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HlXi7UkvPxdMw7G6G/HzvQz1UNjGEas/0k7fRR5WJB8=;
        b=ZB4n8yAi31xfLyCqRYk6NvVRlIhJmy8A4bL0PYejZAtNwpTBEeUC7VlVu//UH1E7Sn
         nBY83rB84LGJS9AFzTwZK+zFy+sNPBBWcitM6O9E2wT/K3xc0Bzyuhq/oNun2Sz2F05/
         cYjimvYPW6CPBbN62DjhxDk100EESLVXFUXw5vDOys2AOwXQ03XdLIwsVokWUWhLbGQy
         wa2wT/PEvksZkHApquVbaEWIGF+wTKzScvJGyI//p3d0FcZaMAqvem1Fky9rYStSIBvC
         jK1PUKopXG0KXKt10IEbA3NIJIh8erZuAsKJDOUCcJ0uTWWxcmdho374b13ffsRxoMc4
         ONhw==
X-Forwarded-Encrypted: i=1; AL+hErHATKr7RSH6clVTo4a9fWRZ4lAXfc0POaKjTuKbIWl5q5LHRkWXCh9z2VclSkkyQnfS2v6RCbkO833MqdiwoEM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/SHckLc/F6iSDiMULlv2cGdKzNkCzvb85Zi9nIXKVbnMQSZR0
	je+WyLUcJhBis3f4hVd9WlaiC20n92yuqCELOkBap+E/32iMT72+DaecaymLsd82FhujL6C8bl7
	ufgG7BWrD005BMGj5hogbkyE+Jg+Id7JTQI7wUX9q
X-Gm-Gg: AZFdTZe+cp6GJPRAkdZUDhGbaEODZ5Cz5hsDf4WRXBV7w31htJc3nppU46xtk/hRBpL
	9PBD/RhezCN8WE12y/GAqhAl+jf8+aBIKAj2/VW+6AvDfkqmxQ2gDAGwNqPSBJUXl2e6nyJVMRk
	Jaqg8D4qvVY7zQl0p6POTLiBUm8D40Tsx2HHYAZVNtfPW+LfodcEgZIS7kVmBq8cyisR7aht+HV
	wEEE7INd1xbjRKzG/4TnDEmeigQsRQxticMj1SZdFP/nRwnBkoDBDhYRekfa0HjeV9NPHSpnMye
	+Uvgn6ZrJfRK/dx6oUgx2MsuvM+kCorytNnFtB7buOUmzsf3BuQJg2C571siTBJVUwULAIRdP6K
	7+s9E5ywPxuchYK+ldmZRJ9uUQA1GCzhfQ86CiCDYcBQIM0bHWGGKFJlR2/4=
X-Received: by 2002:a17:907:72cb:b0:c55:9a54:405a with SMTP id
 a640c23a62f3a-c567517cb67mr228006966b.40.1797440060419; Wed, 16 Dec 2026
 08:54:20 -0800 (PST)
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
 <20261211190049.1029532-2-almasrymina@google.com> <20261214103711.64a2227b@shazbot.org>
 <20261214191255.GA3228929.vipinsh@google.com> <20261216085555.4c1a2125@shazbot.org>
In-Reply-To: <20261216085555.4c1a2125@shazbot.org>
From: David Matlack <dmatlack@google.com>
Date: Wed, 16 Dec 2026 08:53:52 -0800
X-Gm-Features: Aa3M54oIAxgl_PwqmdGjd8IluW-bslZN6NbrvI9ChdP1d6kXhQSEgsL7THblGM4
Message-ID: <CALzav=cWOqW7kT1fi14vZGhWraBzdRObgG_iBVNJ5A=+7wBQJw@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Alex Williamson <alex@shazbot.org>
Cc: Vipin Sharma <vipinsh@google.com>, Mina Almasry <almasrymina@google.com>, 
	Peter Xu <peterx@redhat.com>, Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, 
	Ankit Agrawal <ankita@nvidia.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 7:55=E2=80=AFAM Alex Williamson <alex@shazbot.org> =
wrote:
>
> On Mon, 14 Dec 2026 11:18:44 -0800
> Vipin Sharma <vipinsh@google.com> wrote:
>
> > On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> > > On Fri, 11 Dec 2026 19:00:47 +0000
> > > Mina Almasry <almasrymina@google.com> wrote:
> > >
> > > > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd(=
) and
> > > > vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse ins=
tead of
> > > > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and msh=
v).
> > > >
> > > > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually=
 mask
> > > > this bug because vma->vm_page_prot already has _PAGE_RW set. Howeve=
r,
> > > > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pu=
d()
> > > > with write=3Dfalse install a read-only huge entry without calling
> > > > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subseque=
nt
> > > > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which=
 call
> > > > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > > > vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> > > > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and retur=
n
> > > > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault=
 loop
> > > > and host CPU soft lockup on the next userspace or KVM guest MMIO st=
ore.
> > > >
> > > > In practice, this livelock is triggered with userspace soft-dirty
> > > > tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (durin=
g
> > > > pre-dump/checkpoint), a VMM live-migration loop, a memory profiler,=
 or
> > > > an unprivileged process holding a VFIO device fd writes "4"
> > > > (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> > > > VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> > > > vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> > > > subsequent huge faults. On architectures with software dirty tracki=
ng
> > > > such as arm64 without hardware DBM, passing write=3Dtrue also avoid=
s an
> > > > extra minor fault on initial write insertion (since pmd_mkdirty() c=
lears
> > > > PTE_RDONLY immediately rather than waiting for a second fault throu=
gh
> > > > huge_pmd_set_accessed()).
> > > >
> > > > This bug was found by code inspection while auditing huge_fault han=
dlers
> > > > and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB=
 and
> > > > 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
> > > >
> > > > Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> > > > vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entr=
ies
> > > > dirty and writable.
> > > >
> > > > Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> > > > Cc: stable@vger.kernel.org
> > > > Cc: Ankit Agrawal <ankita@nvidia.com>
> > > > Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> > > > Cc: David Matlack <dmatlack@google.com>
> > > > Reviewed-by: James Houghton <jthoughton@google.com>
> > > > Signed-off-by: Mina Almasry <almasrymina@google.com>
> > > > ---
> > > > v3 -> v4:
> > > > - Rebased onto vfio/next (no code changes).
> > > > - Clarified commit message impact for arm64 without hardware DBM (a=
voids
> > > >   an extra minor fault rather than livelocking).
> > > > - Collected Reviewed-by from James Houghton.
> > > >
> > > > ---
> > > >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> > > >  1 file changed, 4 insertions(+), 2 deletions(-)
> > > >
> > > > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vf=
io_pci_core.c
> > > > index 511dcb49d2f6..98b9d1f84536 100644
> > > > --- a/drivers/vfio/pci/vfio_pci_core.c
> > > > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > > > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfi=
o_pci_core_device *vdev,
> > > >                              unsigned long pfn,
> > > >                              unsigned int order)
> > > >  {
> > > > + bool write =3D vmf->flags & FAULT_FLAG_WRITE;
> > > > +
> > > >   lockdep_assert_held_read(&vdev->memory_lock);
> > > >
> > > >   if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > > > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct v=
fio_pci_core_device *vdev,
> > > >           return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order =3D=3D P=
MD_ORDER)
> > > > -         return vmf_insert_pfn_pmd(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pmd(vmf, pfn, write);
> > > >
> > > >   if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order =3D=3D P=
UD_ORDER)
> > > > -         return vmf_insert_pfn_pud(vmf, pfn, false);
> > > > +         return vmf_insert_pfn_pud(vmf, pfn, write);
> > > >
> > > >   return VM_FAULT_FALLBACK;
> > > >  }
> > >
> > > Seems we're all happy with the actual fix, while the selftest still h=
as
> > > some refinement.  Given we're at the end of the dev cycle, I'm inclin=
ed
> > > to split the fix here and apply it for v7.5.
> > >
> > > Any objection?
> > >
> > > Can I trust we won't abandon the selftest if the fix gets merged?
> >
> > My feedback in selftest patches was related to small nits and they can
> > come in a separate cleanup series also down the line, I will recommend
> > to have the selftests be merged with the change.
> >
> > If needed, you can add my Reviewed-by in those two test patches. They
> > look good to me.
>
> I don't have David's R-b for the selftests.  Thanks,

It is on my todo list for this week to get done before the holidays. I
think picking up the fix for 7.5 rc1 and landing the selftests in a
later rc makes sense.
