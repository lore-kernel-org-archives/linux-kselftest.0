Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797888958;
	b=LiTMFaBH9jOm2a/B5YESe25UCRmM7sBXW5HKaaN6eH/SfpeA73poZ6Hq1+9A7e9FVNGf
	 5dptcXkCrkVFIj9zKT+0vowzb/n5JGw5dusN7HtT5A6CijzWGgdVBTYkLH8x1jOGZzWe6
	 lXq1njr3U0W/0FBvf9PYF9l1sIjSf3/DruJzISEfthYeypOsEiLG8+K3hfcu4BzZZ2Vr9
	 X4W3ZTVtyIRij+bw0TZ1KaTs72whmzLkWcpwIPZ6RdDovMy5HtYTtU13tBJFw8ZtECvXT
	 Pvv93HFow4CaTlOquTmLjtHJ880q1C+tQTtmVMRWKsQ8T5AJ3ZEduZZkBZ4h0oiOrDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797888958;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ANV5525p4+yyVecuNeq+X+ceMI90h1gwbSgJrLiD6OM=;
	b=phjiBPQSE8c1/wHFu1FbepMOC/bKhC+kqlZU5cDLUDXTqA75/Jx6Hei0m47Y8Pj0aRE7
	 pf0kTBcKAGH7GgbwcBJPF39lVbfuxduIVYljDp3sFTaNqbZiHKfismfDYUkPeMpcLPMWX
	 zP8xa1f9yoQ3wejMdaiC3ZjdfHVFipAnyJQG7V76vlA1BH81bZi4B7moPr7fAWuf6Kbby
	 HCWNr2oc8Z1p9YJ0XYyyLlLHenq0xjmM2ChCCvsk+kPo8CUQVvHpShDhxHNPraUMvyzRm
	 FW+pSHzEpSblbeBOR+WDezIJB60N6IZrFuNR59/HiMu5lS2Ox+DG6jf0f+YVwBjnLyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAvgpVM5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F40D7606A6B1;
	Mon, 21 Dec 2026 21:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAvgpVM5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5541F008B3;
	Mon, 21 Dec 2026 21:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797888957;
	bh=ANV5525p4+yyVecuNeq+X+ceMI90h1gwbSgJrLiD6OM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=gAvgpVM59x08WquML73d5cHr/9hoRECoXL9m91O7LgykAyuaxs0nifzEoEysMwTRa
	 vvryWaJjL2Y4NRktuzdQxuCAivcuynXbI1Ab34+jsuFY8yjK+1wlaQcuIai54+dtOP
	 lURj0CI52UlKv1DaZ2yWoCGRlwHnRA97QXAjFzJvLbv3SM0IvfRtLTjE/BkZo+WzhG
	 5cj2N2Tt4MFNAb3Wd62Ae3xZXB+3JXpxQ6lnnedD34FJKEtgOjoyDhPOa/K71Upynn
	 DB24FSkFc6RxwGkcOZFB9zjZ8kliUGkXTCvPtx1C+3J4NjdTBGUfOoVz0krjG6+UiW
	 msheQqV2wFmeg==
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 6/8] kho: report how much handover memory is
 preserved and restored
From: Pasha Tatashin <tatashin@kernel.org>
To: Chris Down <chris@chrisdown.name>
Cc: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, Alexander Graf <graf@amazon.com>, 
 Baoquan He <baoquan.he@linux.dev>, Jonathan Corbet <corbet@lwn.net>, 
 Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, kernel-team@meta.com, 
 Breno Leitao <leitao@debian.org>, sashiko-bot@kernel.org
In-Reply-To: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
 <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
Date: Mon, 21 Dec 2026 16:35:44 -0500
Message-Id: <179788894484.2551658.12098689162788791039.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4562; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=1SRX/68BT/hWyZJBCnLUqjNJOe7IumtbLq/0vrCHL20=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZu0pRjeUoNu5A694n6MsJdVRgijrArPgf6eI
 utzyA4sL6yJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymbtAAKCRC7dyhM23N6
 3hbgEACVBuroDhtqo4ohTiZExRPy9P0/XqEf7OTNdaFIgzWhaWDCRLQn2YwfQe7z9ZJNGWve5gw
 gXqzouK6HnxXb0SfEt4xHiPcpEzDdxQpuSyeFALt0hykrVPuepYrQEmWQ6GVk7gUIhSvW0EJ8Ka
 H3O3rzUGIpF6/Mg91oAkZPmrhggMtccrXv3oWF2gCIcs/dC9RfkzNsFAACwHjl7BZ+TI5fYVfoI
 9JTMk2EJniIvj9vxOtGaG3+rKrFF1DthXBm5xzhIibi7Os1ptRKwcj8yWxIzGEsR2PUVPo+MHlI
 usJvJANjawGjGmmL5tbfMrihmShhQco0MIvSDvPTKdeNh/lfg8nOFRqDrZo/nAeNU4j9G7MGPu7
 58QhDN+UCsOxGq/qc5rcEZZh3+mpCaHnetlkQfuPej4m59Cp826Lz9ISPGQRskmkae5JxV4UzfR
 7XRe71DCRfYKZTUs8P8+ENe1mvH6s3r17pGCYS6SlTBu/ebbAmwC6bObyed/EXNMJqhdjAoMc01
 7btN7UR9VLUGF0gbkhEMkL2iJ85r751HX/Ae7ELq3pFlfnaW/IWgN72yGrpJ3t1EPt9ccuRoOnG
 aiDwXkz05EvrOkwYUPCDAfb8JgzVWOtQFalcWg1YRir1+NtRag8GKY4pDF3dkQSzr5Y8XxvmlEf
 Kpsk3YWpUhfW2dw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Most memory the previous kernel preserved stays reserved until its user
> restores it through KHO, either to use it again or to free it. If
> nothing does, it stays reserved for as long as the kernel runs. On a
> hypervisor host that can be gigabytes, but amusingly nothing really
> shows it reliably. The host simply has less memory than it should, which
> is not exactly obvious.
> 
> All preserved memory is reserved in kho_preserved_memory_reserve(), and
> everything restored through KHO goes through kho_restore_page(), so KHO
> can count both easily. Add preserved_size and restored_size, in bytes,
> to /sys/kernel/kho/incoming/.
> 
> For example, after a live update preserving a 64 MiB memfd:
> 
>                      preserved_size  restored_size
>     before retrieval       67403776           8192
>     after finish           67403776       67395584
> 
> The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
> reserve_mem regions are also used in place, so only count them in
> preserved_size.
> 
> Signed-off-by: Chris Down <chris@chrisdown.name>
> ---
>  Documentation/ABI/testing/sysfs-kernel-kho | 16 ++++++++++++++++
>  Documentation/admin-guide/mm/kho.rst       |  3 +++
>  kernel/liveupdate/kho_core.c               | 16 ++++++++++++++++
>  kernel/liveupdate/kho_internal.h           |  2 ++
>  kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
>  5 files changed, 53 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
> index f485c8fd994a..d78f25907efa 100644
> --- a/Documentation/ABI/testing/sysfs-kernel-kho
> +++ b/Documentation/ABI/testing/sysfs-kernel-kho
> @@ -9,3 +9,19 @@ Description:	read only
>  		           the walk of its preserved memory map.
>  		"failed"   The kernel rejected the handover.
>  Users:		system monitoring
> +
> +What:		/sys/kernel/kho/incoming/preserved_size
> +What:		/sys/kernel/kho/incoming/restored_size
> +Date:		Dec 2026
> +Contact:	liveupdate@lists.linux.dev
> +Description:	read only
> +		Bytes preserved by the previous kernel and bytes restored
> +		through KHO, respectively. Both are 0 if no handover was
> +		passed. If the handover failed while the preserved memory
> +		map was being walked, preserved_size counts the memory
> +		reserved before the failure, which stays reserved.
> +
> +		Memory that is used in place rather than restored, such
> +		as a reserve_mem region, is counted in preserved_size but
> +		never in restored_size.
> +Users:		system monitoring

I would clarify that restored_size includes memory restored and freed, 
and that both are 0 if the handover failed before reserving memory.

> diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
> index 51ecf29599b8..d278d1372ed4 100644
> --- a/Documentation/admin-guide/mm/kho.rst
> +++ b/Documentation/admin-guide/mm/kho.rst
> @@ -100,6 +100,9 @@ sysfs Interfaces
>  ``/sys/kernel/kho/incoming/state``
>      Status of the incoming KHO handover.
>  
> +``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
> +    Bytes preserved by the previous kernel and bytes restored through KHO.
> +
>  See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
>  
>  debugfs Interfaces
> diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
> index 064ad54c8e91..edcaa108e7d3 100644
> --- a/kernel/liveupdate/kho_core.c
> +++ b/kernel/liveupdate/kho_core.c
> @@ -103,6 +103,8 @@ struct kho_in {
>  	char previous_release[__NEW_UTS_LEN + 1];
>  	u32 kexec_count;
>  	enum kho_incoming_state state;
> +	unsigned long preserved_pages;
> +	atomic_long_t restored_pages;
>  	struct kho_debugfs dbg;
>  	struct kho_radix_tree radix_tree;
>  };

Nit: IWYU, please include <linux/atomic.h> in kho_core.c.

> @@ -546,6 +548,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
>  		kho_init_pages(page, nr_pages);
>  
>  	adjust_managed_page_count(page, nr_pages);
> +	atomic_long_add(nr_pages, &kho_in.restored_pages);
>  	return page;
>  }
>  
> @@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
>  	info.magic = KHO_PAGE_MAGIC;
>  	info.order = order;
>  	page->private = info.page_private;
> +	kho_in.preserved_pages += 1UL << order;

Move this right after memblock_reserve() succeeds, since a failure in 
memblock_reserved_mark_noinit() leaves the range reserved in memblock.

-- 
Pasha

