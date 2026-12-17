Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797542737;
	b=tXxNpoOXy61QnG3mBCGPobEU0MxEeuT7fy/Y0r8GDa50yh8174sC762Gn24Hsmxsqq4P
	 qXTIrWZk21MqDnKFgjTxu95/VcJWK7iecOxTeIL4Xr9ETE8RpdNje0CHfbPaBlqxmwpw9
	 YBvuJMHV/cPlcaUC6nHjefbfauzahrJEXocnSi3F3fXg8B3JpJvuSmDzUBi9J7fpN1iYf
	 GmiE/hR0QoSADruG1fd/dbaaCijSZLHIzz6N71cnpR+4v0vQxHDMqPZ2b1con4k0akncR
	 4HmvXgg9kCn0tDhmls0c6TFcHcPgoNUjr5LyrODrq790fjymJ9pAkwvsmLqB3cSSdgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797542737;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
	b=eJmrQwC5RCwCqbR9tHAed2lHImRxamFPp3OWt71L3vW0tnc7Ty9tdAnrmvw34q/D1HEJ
	 ewTeF5HIVGdkOCmeeXzkMAf8IluDSPreYL1nMMLR9KhFU0S/4INneG5O2aS1+BAVWuxVe
	 c+nX0vTZmJKwrbDjQKusMJ5WnXdo6Tr26PBiNV41qHdWKRaWkHZM6I66a9y44HbUJtok+
	 OVs/6souvm8BoQkz7bwCSnTcVFrkbT1+c7KBKdJjRC49HrFIjJv5jYI/RVQsFjwY8nKw4
	 CtuZjUG1V49ty8L93OyIPpyDZdzrxCPUrKvwN4Z7j3fBn50Jx5zGcbSu2gLK1Xzc/Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6BD6606A329
	for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 21:25:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6BD6606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EO6lgfla
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f53e3f1f92so8147555ad.2
        for <linux-kselftest@vger.kernel.org>; Thu, 17 Dec 2026 13:25:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797542736; x=1798147536; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=EO6lgflaewfwpWoX7RTarc/K3NFXPPtcBzU6V95YNeQ3SLkRnbciT7fZ2ueJXobPF0
         hQZEmy/lOp3ZSRnJTY6o4puzPYpR8asYIPVe2rtvKYvZUyiAXtBHszXNHw2tdCFGfGgD
         TVbno+JrWqRjZnQXo7BgwNCYALt2GOrqNnYO2nKvauv1+pNzAE5aH6ODbtEbyU1uh587
         oXxlChlOpUgjPdGagpESG2cbz84ueGpMzaWN3VE62zmK1SNAXdQHfdcMqrErQ6sAOea/
         eWu8jmp5JsZsWDgAK0ClC6YN+Gx9ZVPZ8xZmGqJ5sKyhgCwuMGvoqz1+f3j72+SZUnxC
         LA6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797542736; x=1798147536;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+mtmrIIn8w4MmfArqQtSAstHmaYEm2SFjZ1hjdCUvI=;
        b=02vA92yAWIU/2Mtp+XVsdcyND1LlfxYCk36MO+7lrg/ewqbXbHmHrtmcb+dpiDshAp
         chmA7CsbrEWwife54sPi0nE+lV4ufyDO+JfQJNlmXegzVyKSiyOMDBuDezhRxEJf0+AF
         tBd1FxxEn6Ii704YCIDtrWKaQ6/X49SRBC0you2XBbkn3gPRvqWgFvIJW9PSw39L3Lnc
         YCv+MPnCJofCw5ro8ShA/9ml8rKcR72ZLAuyOOgL1ZlPAWp/iAfY9STIlvEdav9AxdQr
         YZHpJTmiGtqzFk4B34SUE6bV1vGc4PD0FD1RtRyLaOV+q1TdOhg8qPjwu2dFXyENu3aG
         cvig==
X-Forwarded-Encrypted: i=1; AL+hErGP0pGXhf2arR8D86FzhqyqAuuzFVVvhF+B0y6L4/s2Sggpx9zH+cesQjBlu9ZIcRpypH6DJkw31gyzm/sKF0Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGSdJKoHDpgvXep0I2sl+n7y8G1w7uSCuNLFCDhpE8GXLvvfE5J
	e5cHapgpLQBZMq0e/uiSnCxOXhWpfJaQhgkzvIjG7RehFrSosipf0xyEnL+AluwN3w==
X-Gm-Gg: AZFdTZetli3FEq0DrZ6ig62SZhvXTBE4XPfP8y818SWLz8yfYud6H6ZifcHTlK8kTbL
	bAAfBAmFqAp5VL9K7DgLBuNsKCRbiZ1NiNiDn222znNhCCeHp+QY/GX7Tr6MlprhCj7tEgWwa8W
	oWuzb+zQ5bHefgx/jNC+WvSwtQREmh+03tQTIWXVNQ+v/TpIZBPxbv46wipmD81a21vumnFetqA
	nqsCglDZRcn6cvLIBJjxovXtr+MM298AWEezEI0d5JiN1cW2A1PDtOQSEadXH2FDZhCWZmHiQ6x
	Z1BmdmgINIg/RnVzIh0PAG5bB2G9oKTwoPhTkI2qp5xvlnFOQ056iKp19u2JXvYLd9/QgEd0EZI
	lef0/dh5Vuq4uX2eCx3CPOlyx1i+DN+lfwlUeIE1KoKhD/g2C9HdA0y+4BsMLQLWpJdf1ru/1ko
	wKRyFSgPo3vB+8xf0acIK2fJAgjDFAIlzLStxUPiWZwVkInB7OwhofPkATv5sO2zMFI7nIcz9KJ
	i62oB/mexWsV+mGZL9S+hqLbThmLvAb6SQ/5Ff4ofefiWfKY4+TpdUb2fgzFxm31FLI3ce97h9F
	hL83tQST+/53kz2gI4Fw8Sy+/9MXB4TXPspINGBazdbXb15vVQKb+uLFDmeruA/GBALyIouOXER
	iX43iLGdsiQ==
X-Received: by 2002:a17:902:f792:b0:2f5:33a4:4671 with SMTP id d9443c01a7336-2f56b692cc5mr802555ad.52.1797542735506;
        Thu, 17 Dec 2026 13:25:35 -0800 (PST)
Received: from localhost (33.79.127.34.bc.googleusercontent.com. [34.127.79.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a56d11sm82262935ad.33.2026.12.17.13.25.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 13:25:34 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:25:33 -0800
Message-Id: <DNNBPVNBB9C9.C8HJEKDYWXVK@google.com>
Subject: Re: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after
 clear_refs
From: "David Matlack" <dmatlack@google.com>
To: "Mina Almasry" <almasrymina@google.com>, "Alex Williamson"
 <alex@shazbot.org>, "Peter Xu" <peterx@redhat.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, <kvm@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Cc: "David Matlack" <dmatlack@google.com>, "Shuah Khan" <shuah@kernel.org>,
 "James Houghton" <jthoughton@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>,
 "Raghavendra Rao Ananta" <rananta@google.com>, "Simon Song"
 <xinmengs@nvidia.com>, "Matt Evans" <matt@ozlabs.org>
X-Mailer: aerc 0.21.0
References: <20261211190049.1029532-1-almasrymina@google.com>
 <20261211190049.1029532-4-almasrymina@google.com>
In-Reply-To: <20261211190049.1029532-4-almasrymina@google.com>

On Fri Dec 11, 2026 at 11:00 AM PST, Mina Almasry wrote:
> +static int read_hpage_pmd_size(u64 *size)
> +{
> +	unsigned long long val;
> +	FILE *f;
> +	int ret;
> +
> +	f =3D fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");

+1 to Vipin's suggestion to move this into lib/sysfs.c, following the
sysfs_*_get() naming there.

> +static int read_vma_smaps_info(void *vaddr, struct vma_smaps_info *info)

[...]

> +static void clear_soft_dirty_refs(void)
> +{
> +	int fd;
> +
> +	fd =3D open("/proc/self/clear_refs", O_WRONLY);

Same for the procfs accesses. Move read_vma_smaps_info() and
clear_soft_dirty_refs() into a new lib/procfs.c (with libvfio/procfs.h),
alongside lib/sysfs.c, so other tests can use them and the test itself
stays focused on the fault sequences. Use a procfs_ prefix for them,
like the sysfs_ helpers (e.g.  procfs_smaps_info_get() and
procfs_clear_soft_dirty()).

> +	/*
> +	 * clear_soft_dirty_refs() stripped write permissions from
> +	 * vma->vm_page_prot on the unpopulated BAR mapping. Fault it read-only
> +	 * first, then write to exercise in-place write-upgrade
> +	 * (wp_huge_pmd/wp_huge_pud).
> +	 */

Don't refer to specific kernel functions or struct members (e.g.
vma->vm_page_prot, wp_huge_pmd(), vmf_insert_pfn_pmd()) in selftest
comments. They will get out of date as the kernel changes. Just describe
the behavior being exercised, e.g.:

	/*
	 * Clearing soft-dirty write-protects the BAR mapping. Read from the
	 * BAR first to fault in a read-only huge mapping, then write to it to
	 * exercise upgrading that mapping to writable.
	 */

Same for the comment below about zapping the mappings and faulting with
an initial write. Referencing the kernel functions in the commit message
is fine though.
