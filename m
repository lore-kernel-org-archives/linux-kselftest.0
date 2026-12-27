Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798375299;
	b=GwBWeJuYx7HUUQ7yM7dEqIPdceltFm9x+qEp+kibKAVzmN1bkGVCZ1FOWReIPm/8Gvw+
	 FYa8W9GPuE9GH4iBXStWrUMTvCLXWwahbQ5exJ9dz/OFeYCsJlzDqVW/Nt7P34ThwAf16
	 NKdD/EcdGUDa48AjRmymIhDcPDdPgdTcVrdP5GuwAJCQS28VQNgXkZi/WM2eW/FlOljlS
	 hxxmfo4Z7eTzUb5F+XdaRh10oB5j8VvCkYlbiYOpQa5F9lcVlebHQHw5RK4R9hMylCwYg
	 0/KlS4oHPHd+kguR33Ucmmhto93utfuq/u+gWrJP3Rc9IE6gFMbYQYwEI9FZwARcORA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798375299;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=;
	b=YNu22RuXTnkANh2m/ArnpHrwc+78hQE+8CDcrf3hrb//5fC2AtYc5d2DiiVDKbxyt+gs
	 jcqFha34z7bPEsrjABZ2O/BGarfwso0Hsju1QUrrkHTS68pF40lHqbSgNOdU2OYAwz0BR
	 p3dUyM5YDw+UB2pMTxJlkysua5CLTh66sRhgPEgY3SlCWhmVEmfSxSzNqbvqZfLW4z5eW
	 WHos13eJEuzffPv+TMOgi7NQh1q3lO3aZ7fR6CNfLdXWOlVUJWvZL/pxFh+kzPg89J7/v
	 opBR7J/bYKlscEIWV2pk9LCwZcWshHSGYUEkEi4N0HpGb2nSBfPoel8/buLCfFlRDGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QquedxDp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D3C606A31A;
	Sun, 27 Dec 2026 12:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QquedxDp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D69D91F000D9;
	Sun, 27 Dec 2026 12:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798375298;
	bh=326exi/0aCvLqFTjNRHRCnpUyn3lOaN4wTV1SWqEv2E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QquedxDplPsrXdwE5GqX2oSgW3kkSYhkXH5M6fAJwM0ScLqLcPc28F8LM2WNLBTOt
	 JvJ8OOYJA9F2AbffJTI6Fq2o4Vo1f8TL0YTHvIFH7AkV8p/KpknDgcvmutljaTh+tS
	 hc9uxQC4V0iBGJW3VMWKTVwyx3BvgJduXkwJZpXhTIspeqrgSoLK0QocgwKp+4WvpB
	 HBA9q2LcsPcn4VXkrIwywyjSmgQA0oQ/z5iLKj/qBG1VoOm1cK++2HbKlxDKitjlh5
	 g/GF+dP5O89J9O5wRuW9d7EBxA09VPAn7uE+0lQulpYlovFRpywF3kkVwbxQ3JPrkf
	 AYkSg7G2cLKRA==
Date: Sun, 27 Dec 2026 14:41:32 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Shuah Khan <shuah@kernel.org>, linux-mm@kvack.org,
	kexec@lists.infradead.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, hewenliang4@huawei.com
Subject: Re: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the
 memfd is preserved
Message-ID: <azEHfFBX30W4sbxW@kernel.org>
References: <20261222045005.1049317-1-longwei27@huawei.com>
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
In-Reply-To: <20261222045005.1049317-1-longwei27@huawei.com>

On Tue, Dec 22, 2026 at 12:50:03PM +0800, Long Wei wrote:
> memfd_add_seals() now rejects seal additions with -EBUSY whenever the
> shmem mapping is frozen and the call would add new seal bits, the same
> mechanism that already rejects ftruncate, fallocate and past-EOF writes
> while a memfd is preserved.
> 
> The interval matches the existing restrictions: from preserve() until
> unpreserve(), and after retrieve() until finish().  Seals that are
> already present stay addable as a no-op; in-range content writes remain
> allowed too, as the folios are preserved in place, so writes to them
> carry over naturally up to the kexec.
> 
> Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
> preserved, adding a new seal must fail with -EBUSY, re-adding an
> existing seal must succeed, a memfd that already has F_SEAL_SEAL must
> fail with -EPERM, and sealing must work again once the session is closed
> and the memfd unpreserved.
> 
> Long Wei (2):
>   mm/memfd: reject seal additions while the mapping is frozen
>   selftests/liveupdate: verify seals cannot be added while preserved
> 
>  include/linux/shmem_fs.h                      |  6 ++
>  mm/memfd.c                                    | 13 ++++
>  mm/memfd_luo.c                                |  5 +-
>  .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
>  4 files changed, 82 insertions(+), 4 deletions(-)

I queued it for the next cycle.

> -- 
> 2.43.0
> 

-- 
Sincerely yours,
Mike.
