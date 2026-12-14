Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275930;
	b=GQqT2EAWnGdMY5CQCaiX38viPm7Lm1iq552DaRiMs+iXairHfmXPYdBdjarUqKo6AFqt
	 yKNnDMpqtL4F+NpiMnn70hZsYkLT8bT4HWH66ySjgp3tWT8rLRPhvmecyTUguuZEEoNNe
	 sZ/nNLL+5oEpilWnfB/S5mcMLB2FKxYjEz0CvRtRyzDhKtwcT1iFfuJV8nOyC1wllVyaE
	 TamesbXNgqHSqkq5c8qAJjY3pH5deimydU2v2Hj0naaTBCR/LCSD4kO8R5kxPtahYlxCk
	 JIFumjOKqUv77C/xU/xnayRA9gICVj3wyrYx0hjnqInCtYak/GXcLsA+qB76HWIgqIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275930;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
	b=xqW9MPJWXB5uRPSy5IL231Mw8lpQNdFeJzhMV7TEFVm/Z1RIQuwnyoRE8AiteOyYG/tx
	 4W2/TR/dEDXksHCJeqrZsBJDrdjTCYsivb+zgZXEiW+cewcjkcrRGD6fBLC9P5hb35K2T
	 j0JKt8SIFcIfyTHLvkxKDKnPtG8UE6OxbomotKHc6fVgn1P4vhvWIQF95QHnjV2Vn1776
	 QVK4zxthtYhMQGCMHn6Jo2AiubFpnwoZDYmMH54oZjP2CPHx2YXEUklgrkEJ89ZXn9gpB
	 b7TVge2LXxxGLgHQQZjVFE3L6UUdHi9VvYzruBelpf4bLLuRRayGR/9NRKf5YApVRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="a/cgO2Mf";
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2ABDB606A31F
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 19:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2ABDB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=a/cgO2Mf
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f429e7f22eso5655ad.1
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 11:18:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797275929; x=1797880729; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
        b=a/cgO2MfBfuk5Wq5anCH3mmq41xPTeDAhLLCQNs5DTYKmc9l4svyfS8ycO75prVmba
         iZziWVk48VpkCndgm2dzMPjHQuVc8b57dVIjuh273/7AVAiHDMFlfHa1lPFbV3zqElq3
         Ne7481FRNbgb1qEYyGSBVleIHqK1Lyj+WHZ3zzWLWaEwKNLf8aBHQF1h28oUpjMjKOmD
         XNVX29A4Mko7voOxQ3kZCcF0EjZn6FnLsgkGdcS24l5KkZxlNU9IdAUmgVqATMLpaPY4
         r1nI+dUgIrBOM2FaflmNUQzMHOKwhoydodcdD0cHFQFZBBcW4KcnHTN7/nVVUcMPKGbG
         5Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275929; x=1797880729;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b15T+TgAqvcsTgEvLIVSkic5EUi18k/2ZuJcad1oaTk=;
        b=SbI+o7+hhvhWgdsvsaWDZlEMwIwn65avvkGzUaqf34fQ16HiFqMg278hiTkhmN9SV2
         nRNhvTarcC4ydWWEDw/7eSoQNX3M4jvmKFPAOk8+w4ZTwMD/iRAwhfZmu0EJWeHqcuIL
         FmrD3koW3iyiVzIsQzo8LmQJv8vNKuQ9nIkNmUIYgLriWAbJEQdEWXMzJa3f5UmDVznn
         /Qy/rbQWW+JO2qsJscH8fB8bLhXodqR5clMm9AsEWNdGlBI9O/e7FJVmc5YkIpbAJsYm
         Ob+DjxkwT+xA0P+vqddapnB7bZVhgVfHIfPf1picQFQUG9WhUEtFboDOfJVoywisHfDa
         NGWw==
X-Forwarded-Encrypted: i=1; AL+hErG0wCuxwsuGqE/MApuQyUs0qs8EyYXnPfkxb0SAGljulRcVEsf49wYMiq/DlLqQgP7onFTqXATZ1aM/f9wQHmI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFFqTDAKElvND9ax0d2zhUT17UMpLPBnS36xy5XXX2XwN4toYrl
	yX9gnRQEVyWfec6sdUYAonNq20DN8CflPg7XqbzFPOqx1RaFb3PeTx++7HXcXv364A==
X-Gm-Gg: AZFdTZcI9jhK9nijkFi5hewEGegpKW5sfhw0HovUifuPPPUmUW/j5oZXaZyLn0a2Lic
	PDpRo/F+TLCeQh3yGS7CkGlLIjwA6fLuj4qafHyh2R1mZ4mOSMpwNVhqisrWXq23hnBBlxOtstd
	0KHLci9PqIHFRAXite491Fu3k5W7ObsWT3FcuaO5eRYjyn3FxbK1CAiarrJKrXfblBeB8RwrgBs
	Z2lQ8a4rF+oA9EkES4Ww8uiwz0eQaISANt5/DzLiBVj4q9ZQirf738vC+qc3Syvc7GK3QKK/bT7
	y46jIlgfSlwbuMP3bzkbXFpnhIjV8H/TOoa5XDfxYl98DBytL0HEfwnCbVQzK5JzxCo5Vt7pYzd
	xpRixfI3sp1ATBoupgS3adaLoSAbijMweqf1+LqoCzlkXu2YMlMkSR6cPiphOxuGU7p0EJM8ob1
	voW3GO7r8rZk8E7RzDlXsY95hGV+LOjI/k0b0RWhUshXV87RqGNidbSzf83XrBQXreNBxliEP2g
	oU75FOeX5ZsoHyrCPX7dhC5HqMywjIKNWCAglQ8RkfS23szPMCk9eJ0On9aLU2keH98R0MdmsTy
	NLR70DbX8fUH83oeYSdz3ZHen6y13Gh7iprh6jaU1GoQ0Al5Fr5X/UlgN7Klyjuk1EsoEP7g4G/
	JpdWCAzGeQAxvLv7xgwokeKFgEJ18TrQXoJc=
X-Received: by 2002:a17:902:d4c1:b0:2eb:188a:1c06 with SMTP id d9443c01a7336-2f503029c72mr238395ad.9.1797275928905;
        Mon, 14 Dec 2026 11:18:48 -0800 (PST)
Received: from google.com (176.13.105.34.bc.googleusercontent.com. [34.105.13.176])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm4279938b3a.8.2026.12.14.11.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:18:47 -0800 (PST)
Date: Mon, 14 Dec 2026 11:18:44 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Alex Williamson <alex@shazbot.org>
Cc: Mina Almasry <almasrymina@google.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <20261214191255.GA3228929.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
 <20261214103711.64a2227b@shazbot.org>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214103711.64a2227b@shazbot.org>

On Mon, Dec 14, 2026 at 10:37:11AM -0700, Alex Williamson wrote:
> On Fri, 11 Dec 2026 19:00:47 +0000
> Mina Almasry <almasrymina@google.com> wrote:
> 
> > vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> > vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> > passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> > 
> > On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> > this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> > when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> > with write=false install a read-only huge entry without calling
> > pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> > write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> > vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> > vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> > insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> > VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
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
> > such as arm64 without hardware DBM, passing write=true also avoids an
> > extra minor fault on initial write insertion (since pmd_mkdirty() clears
> > PTE_RDONLY immediately rather than waiting for a second fault through
> > huge_pmd_set_accessed()).
> > 
> > This bug was found by code inspection while auditing huge_fault handlers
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
> > - Clarified commit message impact for arm64 without hardware DBM (avoids
> >   an extra minor fault rather than livelocking).
> > - Collected Reviewed-by from James Houghton.
> > 
> > ---
> >  drivers/vfio/pci/vfio_pci_core.c | 6 ++++--
> >  1 file changed, 4 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/vfio/pci/vfio_pci_core.c b/drivers/vfio/pci/vfio_pci_core.c
> > index 511dcb49d2f6..98b9d1f84536 100644
> > --- a/drivers/vfio/pci/vfio_pci_core.c
> > +++ b/drivers/vfio/pci/vfio_pci_core.c
> > @@ -1747,6 +1747,8 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> >  				   unsigned long pfn,
> >  				   unsigned int order)
> >  {
> > +	bool write = vmf->flags & FAULT_FLAG_WRITE;
> > +
> >  	lockdep_assert_held_read(&vdev->memory_lock);
> >  
> >  	if (vdev->pm_runtime_engaged || !__vfio_pci_memory_enabled(vdev))
> > @@ -1756,10 +1758,10 @@ vm_fault_t vfio_pci_vmf_insert_pfn(struct vfio_pci_core_device *vdev,
> >  		return vmf_insert_pfn(vmf->vma, vmf->address, pfn);
> >  
> >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PMD_PFNMAP) && order == PMD_ORDER)
> > -		return vmf_insert_pfn_pmd(vmf, pfn, false);
> > +		return vmf_insert_pfn_pmd(vmf, pfn, write);
> >  
> >  	if (IS_ENABLED(CONFIG_ARCH_SUPPORTS_PUD_PFNMAP) && order == PUD_ORDER)
> > -		return vmf_insert_pfn_pud(vmf, pfn, false);
> > +		return vmf_insert_pfn_pud(vmf, pfn, write);
> >  
> >  	return VM_FAULT_FALLBACK;
> >  }
> 
> Seems we're all happy with the actual fix, while the selftest still has
> some refinement.  Given we're at the end of the dev cycle, I'm inclined
> to split the fix here and apply it for v7.5.
> 
> Any objection?
> 
> Can I trust we won't abandon the selftest if the fix gets merged?

My feedback in selftest patches was related to small nits and they can
come in a separate cleanup series also down the line, I will recommend
to have the selftests be merged with the change.

If needed, you can add my Reviewed-by in those two test patches. They
look good to me.

> Thanks,
> 
> Alex
