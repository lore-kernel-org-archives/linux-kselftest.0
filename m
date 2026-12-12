Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037242;
	b=bgWVLImURh4xv7w6h1kjAXKhf/8p3GabX1m5OIfp1yMBc6lijdFER7F1l0XMtCaMkIBm
	 7X2ovPtogr0ICGFORZdamqZ81oGDK81fK/vkOV6AFcFgX8aUQXwEoo4TGfv6oml7F70Hg
	 WCFAMd5h+pJYFuPR6sNbpcMLd6K6n/PIz3fRPRSiVew8QyMeB0zKnDj8Las207MW/kGPB
	 Cqdtiptw8OWJddkRHQy4fFccycGpPCuhOCduMdJCkpwq1EOC6bKoY15KG9Zl7l61vQehI
	 /hUcCDolgTSbZKIIOTO9qxFnKV6hLMljaqFMYiBrKOCf5J7iYMhDGzG0rA9H6dJXoDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
	b=Dt2ljtTkEGZYomTPPNmf+4d4FHn/we3ewOQyz5z3cOiawzIHqn3hXJf+DquNnpJPrCPN
	 PY1aHtdKv+XlXZdNjpzEsXn+4aYnwA4uDr7n14scTBJ+YxWhaKz/cFn57iyKKx8biA/Xz
	 fctRBdiuzvzr/Q5KrRnLU/uXx+6VIVH6qaNO/6LMw7WNxLYK1q8NerPF4X/HkjpMSxfZV
	 8sRpTV3ZFAy4UXWKrhJJE2DboSSpz3oloZ4zH11ITGVoQgr9JoYVYUvuefN+iuRE9C6hE
	 YLQ5N79p+2rYzC3I5dUMJUZUiveC4l5osGwDFyTcUMkiUX8n/WFcd/syaXtkq4lyqwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEaQldgw;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B71F606A31A
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 01:00:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B71F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QEaQldgw
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so22775ad.1
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 17:00:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037241; x=1797642041; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=QEaQldgwMruWPIFsJP0vJAMf+WXhZEayH5gN/LMrv8cyeJGCVuTXAzc6HNI4HyTfbq
         2YC11CMsrdz0cbMLf7Q5bkzFGXpP7uJSvQHV18snNWOfDWRAWJezrq1SXzf6+kWUT1ik
         WgnT1+udQbwF/nZlMBIjunQfttm/VQBcghNCWSV2nn9UY//eLiGpmAozYbQ/ys6Uaww2
         PW5HYV9PSQOQ82vpQJnKA1n8QH1yls87svogmgBchU+mksrpUrRZ8MJZJB/z7ip7N779
         zwImatc2fl2WyH5XTlbD6TG9biSghYhwT9LotO/NhyXoqIp/OKgh2dITYOgumLBu63dq
         QsNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037241; x=1797642041;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sJ4Ry7yXi1S0VcZK9X+JIFN93Bcu8Nm6uPakdP3Svg=;
        b=GiUsBv5n4+E7GLS0cINtdL50foUyLfzw6RQ6Q/6SX7y/Q5rZcsyOnO4lkAwEFLEdWE
         a9xCMPj6VV4cp7SNu+rXs5JVBURNJyHIVeroAb1rL2TSTv+LoZut6+Go4sTm+gBH4Jzn
         VW702Saq0jPTTKOzYa5AoTDlN7gtShDygukJ47mbSFt7yEfawn5bhXO08AGgFFbA0NIY
         y8VqVgJhSiHx/Blq93vDhKHXZWvmrdzEQEIoomjCsKgQbauVp4Rqhv7ibQdtyf3YK3WJ
         sndLossf0fS3Z04Sb6CstcuEngjHvizq8xzBQAkl3nhLnQ8Hn3XZ2m8kOu0y4HO5QCe/
         I5yg==
X-Forwarded-Encrypted: i=1; AL+hErFQ6UfoBatYeh8KtE4b6IjEMVIGYgrIYDGulrrDGotE3BzLw5TO7F/unGX23ttfoJ1rfdxdwk+bPdabm/Vvz3I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJonw94ZVTx04E7EP/gm59ZeesyZGnCZeYLQfZ/I4qZxWh8YUd
	AxP61U9uv22yRCFjdjGM9Io5/6H6y9mJ8+dXp079YAFzWwbcoaNDDX0RAqqSYKSqWw==
X-Gm-Gg: AZFdTZcGmboKHNmLa8rmJtL+xDu3G7UybBkEOSbTHJOckXbA4aaXB6vAPrh7Tv7OtdN
	3XlO9j3J1Xql+z+7F+1cUrIrZNlMfuMNM5NjtAt6xuKZfNIZjzABycRGc54naS7L9AXfgdQSeji
	6IwdJ0g/ad2VSk8v1L0/qpb761NArW+MWeAEN2a4J3kRYjFdIUP07XUeyaZpk9f8KePdzv0JVnL
	Z/IUC6bieHJ55w7zkB8/WNRZtP7GSgmJv55l/sYs9N4DnINZ6xVSzz22cdlA48PDDhBvuIRzU3w
	Y8ktN5HaHnXYT06H6OmjMChrOMkEPva6zOfuyeUm8zqGdBFv/ZRKlItljesuBtPy6D4vD4f+Kj0
	Ks4Pwu1tSlOBWHivGXAEbxABH445DiMdF5xaEyIq2VZvLxu31llk3W+Q1KoFA+85k6S/pMjrBRT
	l/iuDUmCZfYRDH3Aag+CEiIGiOUyqf10g8cvxOn0oO+Nf5Fc8Q4phxr1/0L8MRvGgFl0ku71xX6
	M0nCZDQPnaX4BrBbxgVAP8PU0MX8v8ImKG5iS9Oz3JVmpf6RiUC2PdYBEeMRNVwUdPgYfyogADN
	gkUx7jT6Zn1oXPl9VWBpVOpcI8pS1CimuGPUAnySdNv7QV4VVfWrEg8AAUzmAxtiv2JG62ruHIR
	lb9KTZaCFr9MGVVrrYfy6bXjLtwHWZZY=
X-Received: by 2002:a17:902:e5c5:b0:2dd:8958:f8d5 with SMTP id d9443c01a7336-2f499021108mr1340385ad.6.1797037238405;
        Fri, 11 Dec 2026 17:00:38 -0800 (PST)
Received: from google.com (60.89.247.35.bc.googleusercontent.com. [35.247.89.60])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e96a9dc638sm314087b3a.26.2026.12.11.17.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 17:00:37 -0800 (PST)
Date: Fri, 11 Dec 2026 17:00:34 -0800
From: Vipin Sharma <vipinsh@google.com>
To: Mina Almasry <almasrymina@google.com>
Cc: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, Raghavendra Rao Ananta <rananta@google.com>, 
	Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
Message-ID: <20261212005622.GB1084876.vipinsh@google.com>
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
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
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri, Dec 11, 2026 at 07:00:49PM +0000, Mina Almasry wrote:
> Add a regression test in vfio_pci_device_test to verify that huge_fault
> on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
> soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
> to read-only via /proc/self/clear_refs ("4").
> 
> Read the runtime PMD hugepage size from sysfs, use
> vfio_pci_find_mem_bar() to locate a verified memory-backed BAR of at
> least PMD size, and inspect the BAR VMA in /proc/self/smaps to confirm
> both huge-fault eligibility (THPeligible: 1) and active soft-dirty
> tracking (VmFlags contains "sd" before clear_refs and is cleared
> afterward) so unsupported configurations skip cleanly instead of
> false-passing.
> 
> Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
> verify both:
> 
> 1. Read-then-write fault sequence after clear_refs, exercising in-place
>    huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
> 2. Direct initial write fault on an unpopulated BAR VMA while
>    VM_SOFTDIRTY remains cleared, exercising
>    vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.
> 
> Suggested-by: Alex Williamson <alex@shazbot.org>
> Cc: David Matlack <dmatlack@google.com>
> Cc: Matt Evans <matt@ozlabs.org>
> Signed-off-by: Mina Almasry <almasrymina@google.com>
> ---
> v3 -> v4:
> - Verify soft-dirty support directly on the BAR VMA via /proc/self/smaps
>   ("sd" present in VmFlags before clear_refs and cleared afterward)
>   instead of relying on clear_refs write() returning -EINVAL, preventing
>   false passes when CONFIG_MEM_SOFT_DIRTY is disabled, per Alex
>   Williamson.
> - Read runtime hpage_pmd_size from sysfs and verify THPeligible in smaps
>   so the test requires a PMD-sized huge-fault-eligible BAR across page
>   sizes and skips cleanly when THP / huge_fault is unavailable.
> - Write and read back inverted/restored values on both sub-tests to
>   verify the stores complete and leave BAR memory unchanged.
> - Drop David Matlack's Reviewed-by tag given the changes since v3.
> 
> ---
>  .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
>  1 file changed, 152 insertions(+)
> 
> diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> index 1b1baa1e1c85..54e11e226768 100644
> --- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
> +++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
> @@ -1,10 +1,15 @@
>  // SPDX-License-Identifier: GPL-2.0-only
> +#include <errno.h>
>  #include <fcntl.h>
> +#include <stdio.h>
>  #include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
>  
>  #include <sys/ioctl.h>
>  #include <sys/mman.h>
>  
> +#include <linux/compiler.h>
>  #include <linux/limits.h>
>  #include <linux/pci_regs.h>
>  #include <linux/sizes.h>
> @@ -104,6 +109,153 @@ TEST_F(vfio_pci_device_test, validate_bars)
>  	}
>  }
>  
> +struct vma_smaps_info {
> +	bool thp_eligible;
> +	bool soft_dirty;
> +};
> +
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f = fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

There is lib/sysfs.c file intended for /sys/* related read. We should
move this function there in generic way.

