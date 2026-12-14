Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268604;
	b=zeAW6JijIyUVs2or7YPXZg8GqceFgv8IqTK9V+oIis6VvthRRnYC+CWSvfQ9r3kSXg0x
	 7caHuvy4GGKcx3wfGpkBe+6Nz8e3Gavop+/aYRXnRWLGkjs8n/PZV5d+Vxj3zgfZMKc85
	 fX8ndgEJ1PaHhsEGNEI3ovX48rNs6hZC8bfysmC8JHEyFTyySXavQnZFQiRMo2FUUYJwh
	 8cjvPOI2LSUN2CzHvsvSS7PQkpmdK/Tmv240E6Vctp+vPpDKAPbzDxB08ZAYhW8akqFuN
	 zykHMdF2FrrfcLlP6ArYdkWUdgMHV9XI4zDXLo1C7lNKtb79fuj06zjFhIejbyfufYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268604;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=1RFn4E2Tw8yT8RvYd0crD3zVWNxlsNIzdl3TZgPq/iAru2C2uXscgw0oEhsNJ7euhX8y
	 U1M7YjrVYuMF00pf+8bsnQjTeUVNXzrTg247KOgrqeYEF96ttFgjZHpFIAtUOXwy78yxA
	 Jq/dsdsSyPhZ8YPGRrmb4zj36cUAvQ20TgvqQG7qpbXsAio5Mzgyw5coSWRjqpy99SnoQ
	 dS6t3FZC5mRyXYtraWZAMrKqO6hvAH8mPJDX/vSfetm8OovBf0apFh2XjFj15cJTu6QPK
	 2Z1k4bl96zJiS09eRM4PesCIoCjH+sADoiXbcLGiaMidBcVDm/1vYcobPzpNyjxYDXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Htnte8KM;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED3DE606A33A
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 17:16:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED3DE606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Htnte8KM;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=rijG5YSj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797268600;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
	b=Htnte8KMnkDPsowmz+bQGQh+vzqzYGwVDKDEW59bouSPJiGvNgGH9Zb5Jv6bjEkLoax5uh
	WBWzI6tuEhVwBNnWE8N+uyDByHdUriuIlqXBa04LPiZ5fQQdEoulKbmz/mJG7ozorWnBJw
	hrClmJDk3q0wMb1WP/dq/UqFSfq4luw=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-471-JfZzuL3qPCqghWIBg5_o4A-1; Mon, 14 Dec 2026 17:16:37 +0000
X-MC-Unique: JfZzuL3qPCqghWIBg5_o4A-1
X-Mimecast-MFC-AGG-ID: JfZzuL3qPCqghWIBg5_o4A_1797268596
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-382af5cfc58so6763876eec.0
        for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 09:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797268596; x=1797873396; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=rijG5YSjivtcKxIHtn4wJBQXedUCapz0cakjfM+IgP7EdgkmNd+e5q/9PRNJmtGbfw
         jMzKSgi/MizmZjpsIovhOH1hwM7xi6HTcMb9YJqG+3Luwq8VvPrfEWQ35b7hLDlCnO2y
         bjVuZneY0qZ3vPT1bIFbxRnheQ29p153qeH03AX3KV5X78Mf9KYHbYugHYYdK1R4xH3q
         Ot2+9//+ghBzzASxZfyILvTLWjaNZpFYggwAaEsIWMFDCWDN/P+f5I5zUd/J++2F85ct
         kn2q+japT3CxuhXitjHhCCRmq6s6FiO8BMzJevmv2ecwdmdInhI/WKK2H7/6WW9ioW1V
         XGcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268596; x=1797873396;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tmrLlVKZxJSmnnhcVjN9rQO89gQTSkUQdMlP+0eKUg8=;
        b=DAOXRbxce7z5gBL7FpuzjQObFqOkBVbZKuEW6uWOETzQWPijhq7KwaV/XRJp7Zcsr2
         lvmbUDDN7FMom2Eq630HP8uZpG12kJy2X3Q5TIrvcp/++BeaFGgjnOCcaj6xY+4nD3VY
         RUNUCGaaF8Sjrph5dlu/Xv27PPGTkTIVq5b+7hOaCXAlSzREhLBnJJgb851QGe+43sa5
         Jo/ceYt6wcCELZ4xuPxnSEM1svBZ6eYG0lNkVMH1Q2phCjK1US/+N9sM6+SiAaViq9k7
         PqA2VdRit24K5qEPkk+xkZ7HSdg5jNlTrg4D9yaXecZP5fx4C9eAkYJITZhMmnD14ucJ
         AwPw==
X-Forwarded-Encrypted: i=1; AL+hErEREp0jPo/4dlQJC3pjpmsVGVbqAjQg/0f/KUDNQUXhuL02WbjAFdkyt88Bnx7cDtubpbXsRroBIczePmtOOOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEVY8ESRWrG6//Euxs+/WDY4i0XUNFGYROuHvPZ63I8ZLDiQqP4
	lhv4vXSAOX+YnMF19r7QI+zbbSGBpfOLvSkO242KkU+C7nQt1l4KYaNwKz2aHvu3mKKr8wc0nBp
	NJQzv6+44wnEl3f0C7vT2wAkfrna2Gu6X8OZcp2IMOrjgZRUbACkhbYyPjXNHN8dfLSAu0g==
X-Gm-Gg: AZFdTZdMuZ7Ux5LsmobGQtwf4wqZ+IYLVsAc/KiWjNN6SMjOZzZkt3oaFW6QlYLMS1s
	TmMtOhbGr3GmkUVdQ8+1U0aTh5r75R8EEGmDY5NKa1LQlexkTBX8vKsU0HwTi+jlr7DMlYI+NFq
	lHGlUCxBIcbnpzPz67jYlippy6YTKedr6JFKB5+GU2MEvcmHD/HGTn4OQw+BJjknEQRTtGwQ8mn
	GQBYuxYgLxvzHCn1oF5hdZl5eFDGBgpQmQmoduNwrBracgaei5wp0KQ5HXPZcr/DHPh1b+t/b64
	bqNGNIGwpUTHOH8XyhwgkXodfel2Qb0seMYLGgBZZbuVxQJA/LHgCEZrTTlsFQN43QD3AfdLA2A
	ePDYAJcTMKmi/nT+dvYZSbY6uBDeeYcSzBoiV2I9uHmQV
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031577eec.0.1797268595761;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
X-Received: by 2002:a05:7300:cd91:b0:362:fa87:2aa6 with SMTP id 5a478bee46e88-389f5f906b8mr9031545eec.0.1797268595046;
        Mon, 14 Dec 2026 09:16:35 -0800 (PST)
Received: from localhost ([142.188.212.246])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7289021sm27554005eec.2.2026.12.14.09.16.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:16:34 -0800 (PST)
Date: Mon, 14 Dec 2026 12:16:32 -0500
From: Peter Xu <peterx@redhat.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	David Matlack <dmatlack@google.com>, Shuah Khan <shuah@kernel.org>,
	James Houghton <jthoughton@google.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Raghavendra Rao Ananta <rananta@google.com>,
	Simon Song <xinmengs@nvidia.com>, stable@vger.kernel.org,
	Ankit Agrawal <ankita@nvidia.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: Re: [PATCH v4 1/3] vfio/pci: pass FAULT_FLAG_WRITE to
 vmf_insert_pfn_pmd/pud()
Message-ID: <ayAkcHX6GzG3hU2a@zhexu-thinkpadt14gen5.rmtcaon.csb>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-2-almasrymina@google.com>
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
In-Reply-To: <20261211190049.1029532-2-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:47PM +0000, Mina Almasry wrote:
> vfio_pci_vmf_insert_pfn() is the only caller of vmf_insert_pfn_pmd() and
> vmf_insert_pfn_pud() in the kernel that hardcodes write=false instead of
> passing vmf->flags & FAULT_FLAG_WRITE (unlike drm, panthor, and mshv).
> 
> On x86_64, normal MAP_SHARED | PROT_WRITE VFIO BAR mappings usually mask
> this bug because vma->vm_page_prot already has _PAGE_RW set. However,
> when vma->vm_page_prot starts read-only, insert_pmd() and insert_pud()
> with write=false install a read-only huge entry without calling
> pmd_mkdirty()/maybe_pmd_mkwrite() (and similarly for PUD). Subsequent
> write-protection faults enter wp_huge_pmd() or wp_huge_pud(), which call
> vma->vm_ops->huge_fault() to upgrade the entry in place. Because
> vfio_pci_vmf_insert_pfn() passes write=false, insert_pmd() and
> insert_pud() see !pmd_none(*pmd) with !write, do nothing, and return
> VM_FAULT_NOPAGE, causing an unrecoverable infinite write page-fault loop
> and host CPU soft lockup on the next userspace or KVM guest MMIO store.
> 
> In practice, this livelock is triggered with userspace soft-dirty
> tracking (CONFIG_MEM_SOFT_DIRTY) when a process such as CRIU (during
> pre-dump/checkpoint), a VMM live-migration loop, a memory profiler, or
> an unprivileged process holding a VFIO device fd writes "4"
> (CLEAR_REFS_SOFT_DIRTY) to /proc/<pid>/clear_refs. That clears
> VM_SOFTDIRTY on all VMAs (including VM_PFNMAP) and calls
> vma_set_page_prot(), stripping _PAGE_RW from vma->vm_page_prot for
> subsequent huge faults. On architectures with software dirty tracking
> such as arm64 without hardware DBM, passing write=true also avoids an
> extra minor fault on initial write insertion (since pmd_mkdirty() clears
> PTE_RDONLY immediately rather than waiting for a second fault through
> huge_pmd_set_accessed()).
> 
> This bug was found by code inspection while auditing huge_fault handlers
> and reproduced with a VFIO PCI selftest on a QEMU pci-testdev 2 MiB and
> 1 GiB BAR mapping after writing "4" to /proc/self/clear_refs.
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
> Reviewed-by: James Houghton <jthoughton@google.com>
> Signed-off-by: Mina Almasry <almasrymina@google.com>

Reviewed-by: Peter Xu <peterx@redhat.com>

-- 
Peter Xu
