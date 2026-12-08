Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765091;
	b=DooR+mOJa5lbz271g2WF9NZuSZ++pme1pjdHqKv9Q1uUwUIn1a3bwv8eZoSsxZwYqrDQ
	 QPS6U2z3p7p4C011XmnlbjgcdRqte5QkKfveJHOrq+U96b4ovua5BkknR33ytj4/rKdHO
	 ePf0KCznny+Yacsmz/dMsusH/qQtDfaikV3IeTMm8EMD641BPYQAIY3I35Es3JP/HdDco
	 zO+ZiY4rCaYMWY8pDHA0yihC1ipSpqoToU5NpNkThYZkzEjdo2LxU+TjVCqff3UKWBgmi
	 lKVeW2B6QEfL/ZKMfgBMItXb6YLJ4rgkWzyT8HtB7MBLmhCQFkB/H0Z4wz9R3yrcj4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
	b=dcYJzcaMx9A1LSms6Li04/gIr4qptXqr6fCUK7aloTgn8PK6JDqrRY89fp7Nk5mjptCB
	 ld/iVIifRCyEeMMDHkCJocX89G4euEA4h5kVb5K0gjWOW1VpI0RI5Bb7XvonJCS1b241A
	 FaNXlzK6JgwECup5RJ8jemZaPpzWJE8RmTIDXEi5miMvlKqour6eA4eAT5mV71709g4gE
	 Et4eGDeTUSbHsET1futgq1UTuQoM0cbFOPVAkAr5ipMT5sraR0wUJUPpe5jYJXr6McvWy
	 +VbAwP7qwU2RBdqznQQEdAK9QLnC6IPYGy4Ne3FYnirUIy5srzYg8nnZHzdaLrKO+Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="mV/58O4n";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45438606A32F
	for <linux-kselftest@vger.kernel.org>; Tue,  8 Dec 2026 21:24:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45438606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=mV/58O4n
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c54f99933e8so29496966b.0
        for <linux-kselftest@vger.kernel.org>; Tue, 08 Dec 2026 13:24:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796765090; cv=none;
        d=google.com; s=arc-20260327;
        b=bgu6ks8jJ4YfHksqjvJiBw9tV6KYgEkADcbZ6eL9I9CO6HhaQWaTnGuhsF0yrb+1fe
         Xc8w+pbh+vlD+dtDhnya3QBnD2ZNlsIcRxgETBV1rPCGyjVW+M9OiNyvcj9xsxNIXhp9
         QYBC9zimKMR67q4Zknwo16PMw93pRK/LTV9T1yYZFs4WJ3negqYRZMXPcpTNTtc4XpBc
         uiCRpco5cSn4it6266jLEgpHTnqr1zSrcFgNmXNMuZyLtthThSUMg5XAwoZ1YHHclf+O
         kxF0bCeEfaELiKXORinWFdSwjII307MOxEVWNUcOuTifvFFjh48JyhYq7Y/MY4fzhEH0
         yZLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        fh=wKoBlv2ksvWL+Q/px+90x+2QhY5da0KlTRgBL9kV7EU=;
        b=gWZ0qlHhSs4D21ZfEDHBnB7BmB4iL196h9eAa1bpaPsktG2l3WrCh75QFcXlVEUesU
         SvNw2DzXpifKw356EECQezJVwgNutTzsIq5E/YG4y4cTT7Al9nSVTnWuX4/uMZB6OMVt
         uOi3s1kVSD4NAdgQTdDAnJ/e866LR+A4NdEiLiFyj1H3N4qvanMiJu5Biws3caq8XDhf
         49xXFjAT7tP0XK/dmncKIfUExSUE0vKIg//Rel9rkmPUVqv+c5GB0VWJdjq0F8QRNXO8
         fMvXkLlPPxwqF02LAymTa4jCXuYrh9fAiiVSVgoJ6uBzswQWSfORHnnZ8p/EDcMFeM/P
         YUrw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796765090; x=1797369890; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=mV/58O4npZvxv1CXqrqOT/Yuc2Px6nZfCjCxZIdbVvasfkK+s1FvKnoGJ0oMRkvA9p
         /jdb9oklvcIf/yHoYQEhnldVpUbUnRDqnliaEZq0GpHuzZZM76rz7eT2IRt+JoPs+/ty
         /DsJC0L280VijmwajRvN5nUm9ccE0pTOdTnG3VvhxpGP7YHWTfrkLPWo8I8Cz6LgPbnb
         N3ol6CBZEAChMjJV8ahQVSRlZ/VcQqgRAC2wMZJiE6Mz2myWNviaUeJ6qu3R632jLTJW
         Van/JNYJudemcMVfJ2qrQ9YkBCjE1qJEU7czrUGbeaNO82O1ycdjHS/ZTWKTrEJ/7mG2
         yKdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796765090; x=1797369890;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FvupitPVbsRbUV1/33jAurX1gO8DLtxMa5O1xxY/r/w=;
        b=X3Q6W/vsosmMJuNpjmDI+vR3kJfW0qwK7UYMUUUwCIZSHKgywwn7rshJc6jrP09S50
         PDS2JGMskrIx9iV3yaqt09lBzABYGnEA0pIUPtRiZ0njxAdeVTc3Cv64FFjwJswme0yD
         m0aAppekemaUTDwjb0mWViylYz9L5ZDFT8wwmx195bzhN53n79lFr5mHKKYX3Km48QRg
         QosUbEFil84nq4yEQ1K4lu3Q0AtiTDKZo0LY/YsXCKiu0I7ejqOnEZ4+R4BAmhfK728E
         2LsgdnTJgt6NQPGTwa1EuwhysrFa6cfNcZhnbP9ppodTs9VGOEa5HcbmcrEO1Z9ZacnH
         T3Yw==
X-Forwarded-Encrypted: i=1; AL+hErGGspY4TUC9+DFuqUAXDhaYQ0fod8TEVkInGJQclo4xwMleYaEy4onsROIVoRRQSehs5NedUkC09JEiDfMeQwQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yYJNGBOZbSYVNhKIbknbqoEAGK0mVf7g62lOjr9cdGcZx3NsH
	DDngsSuUZoiu3hcFqsgiP9ANsIJapZPpXzLJ3mumChvVjtfWlmYYjb8HiqRsv2VA20N65/lMGsT
	Dtvnmb41lw2yeCV5gMIkxkRYgOHXdb8u4Meb9R1wu
X-Gm-Gg: AZFdTZfy+bppZgQTUxKoQpC/aMO3kRvzVOxQYvK58fPWMsqEgAP7dzJ4ING8C+MSdmy
	wxxVQnYqCwESFTPnFGYmHsj/Ce9QckuVzaA/LEjzn9NYxfJyqPeyi6IqlRnu2IDA5X+FEb8JMG3
	fSPy7u3qNoRBRAmuLavpvpoGWikpsO0HzGcUeM1LAzX6SpCuimdJhH/QdiJ+49qE5IfLt4Uo4O8
	IMNHJF+n4VvX+bYTzissBwGhxj9OXQQ7Mim4AfRD+Mv1w4spij7z8Jhxv27pSuQ8KRSykChqwB0
	xOzRi40e9S44omFoiILmuLeRMbkE+vi5qyjBwCUdz4EivP6f2gGWFW+kWBvqzvv0Pm4deb1L/XX
	8ZUkCuTb9regHWPH+YsH35LiHundXnioZzwx6BjlwSXeNLNpCKWbQiR8v0AhPYQI3xUmOJQBbAg
	Er2zvFBUCb6v3xbCLfc7mMv/zzTUwl2LBn6vnOUejt+6jmCIAy+gLk5GSoNP6LMQyFkcfZNXGhi
	PdqtXBaAHyMQntqu7kthYre8oqVOnA267mjXlHwWXUcv3W7YiP/LfE=
X-Received: by 2002:a17:906:f209:b0:c51:268c:a129 with SMTP id
 a640c23a62f3a-c55961bc2c9mr50171666b.25.1796765089320; Tue, 08 Dec 2026
 13:24:49 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102230445.3993629-1-almasrymina@google.com> <20261102230445.3993629-2-almasrymina@google.com>
In-Reply-To: <20261102230445.3993629-2-almasrymina@google.com>
From: James Houghton <jthoughton@google.com>
Date: Tue, 8 Dec 2026 16:24:11 -0500
X-Gm-Features: Aa3M54p5E0hOfDb-HDMW5r35CiLfuLIF-ueHHfhRHXL6o7GTysS-0Nzt6DwWulA
Message-ID: <CADrL8HV6QRTzGfQTC-CPU1z5690mcLSaV2Fz0Rhgbk0ODW9uyw@mail.gmail.com>
Subject: Re: [PATCH v3 1/3] vfio/pci: pass FAULT_FLAG_WRITE to vmf_insert_pfn_pmd/pud()
To: Mina Almasry <almasrymina@google.com>
Cc: Peter Xu <peterx@redhat.com>, Alex Williamson <alex@shazbot.org>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>, 
	Kevin Tian <kevin.tian@intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Vipin Sharma <vipinsh@google.com>, Alex Mastro <amastro@fb.com>, 
	stable@vger.kernel.org, Ankit Agrawal <ankita@nvidia.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 2, 2026 at 6:05=E2=80=AFPM Mina Almasry <almasrymina@google.com=
> wrote:
>
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=3Dfalse instead o=
f
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
>
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=3Dfalse install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=3Dfalse, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
>
> In practice, vma->vm_page_prot is read-only on a writable MAP_SHARED BAR
> mapping in two situations:
>
> 1. Userspace soft-dirty tracking (CONFIG_MEM_SOFT_DIRTY) when a process
>    such as CRIU (during pre-dump/checkpoint), a VMM live-migration loop,
>    a memory profiler, or an unprivileged process holding a VFIO device
>    fd writes "4" (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That
>    clears VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
>    vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
>    subsequent huge faults.
>
> 2. Architectures where shared writable mappings start read-only for
>    software dirty tracking, such as arm64 without hardware DBM
>    (CONFIG_ARM64_HW_AFDBM off or FEAT_HAFDBS absent), where _PAGE_SHARED
>    sets PTE_RDONLY | PTE_WRITE and pgprot_noncached() preserves
>    PTE_RDONLY on MT_DEVICE_nGnRnE mappings until pmd_mkdirty() clears
>    it on a write fault.
>
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a 2 MiB-aligned BAR mapping
> after writing "4" to /proc/self/clear_refs.
>
> Pass vmf->flags & FAULT_FLAG_WRITE to vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() so write faults properly mark huge PFNMAP entries
> dirty and writable.
>
> Fixes: f9e54c3a2f5b ("vfio/pci: implement huge_fault support")
> Cc: stable@vger.kernel.org
> Cc: Ankit Agrawal <ankita@nvidia.com>
> Cc: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
> Cc: David Matlack <dmatlack@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Hey Mina, looking forward to a respin of this series. :)

Feel free to add:

Reviewed-by: James Houghton <jthoughton@google.com>
