Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796242122;
	b=YZDiJIAz40Xsp6lvkg0I3VSJ7A8KykQFcsxzCfJdQGWht9cRHlKYN3fY4Pz69Tablh/D
	 eYd6WArYPHU3Ybhp31CtAWRxYhlygKsGSwnzJQVw7gauFz5NkB2b36Bo+vjQZ3Ohm65c8
	 aWXXD5SA8OagWiD9CDGEx+LhE9vuTlXQXqCIgLi6Wycasogdgy6QmRf9SUsFoIilasG+g
	 Xwxx0JLFhivrkqIRRlMBxHNAWaIdW2WgBJwTjqyxQBPeA5ZT3qwpHPwO3ezvtnAdLrvpY
	 5Jza6tXwDICrcsYyFyFw+KLQzXYDIozBxoFRKvBma9G2u6IuNxjTzRKorJDZ7s3wm0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796242122;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
	b=UQXQPRtPI0TowDIEFHtDcTw6WufuQmoS5n0EtrO2ZLRrp+pdx8Vbuedg2nlLRtZxVtUz
	 sZkm5rI9J4Zmvpqk12RMInJIioBL7JDFCxgOLKtH15gPFPvP7qvlaCVsOlNOqBL8rFfCq
	 5440Xl4qvLgg6pK3DvQ+UDXBqcHbo8sUc57rV1ceFrZDeMEblQRzd+0jSjBQkqliJ+ome
	 GgQ+WzeusTIzmY4VEmgf0Y9wlqaFUbwFe47Oj4npc8epboE9s27rYkl4MA7gx3pPABlN1
	 2pu0c+Xme7P1nXtMmiGqH5xOGTLpyuilKedmnFwRFAjg4BNcSHfsHaJOHofUFAwJcWw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6OM5uPq;
	arc=fail smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9529606A32C
	for <linux-kselftest@vger.kernel.org>; Wed,  2 Dec 2026 20:08:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9529606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P6OM5uPq
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6ba4ce91e21so2532a12.1
        for <linux-kselftest@vger.kernel.org>; Wed, 02 Dec 2026 12:08:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796242120; cv=none;
        d=google.com; s=arc-20260327;
        b=KQYomMKl7pfWMMCVpm3KER/4qPJxqDaHCHF9zLnz4ENBeao1NqRilNYQwUjvpgPfGv
         hl9zxSb4RuXYWPgPO6NOOBwewZuYg0lRNoSyEpRP3M2Znu9SU5jJZ4JRz9AuBZwo0fjh
         X2VLEUpJhJsSwb1yJ+rzj+X+nloGzYU9ZIKwK0eG3ouqJYj9vCgrMtZjCMddtuC3gdBl
         2Xow+xkPefgNWqiLtXUsGYAnqOkdgmVf1t2Fz9DsHj/+lQ/tTweec2LNfXL7t5vKxHsd
         GSTc+TD9dvjMAWDLL4jLhUR6DRIeree/9ZEBcM+gDekealy3d3XUpL1dcmMou+BKmygp
         NjJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        fh=dHqHfb7yKtJAMzI/ahTR4zNYsd8Ku+ApJfi+dmR0W4M=;
        b=W/ERhkJiciYb/OtdWAXD0dlAF6g6dUl+Nj+OkU5Z49r8glLBW2QnRT4AI6mmXKNwDO
         ZlQeh/4QGQnFdfJQkf5vCmxiCRAvMY/P9ijyNGak/yd6vCmOnAFwuRl0boLJOkpV//3r
         aewb5XS2tNZhGpG9/hEzy85IF8FxMmc3R2BPshwcOhT0rmAa8NaYJrtmhj6KpHGjUxEB
         p9FfFAfOGxPmaEHlmmkMar7i0C/QH1QNd+hpFaKzjkHIS3iRNVnoslAdW3zQzzWLBWT+
         3aRo0Y/tudlUk8X+jXvpKdPiWGPuKLimkwUAaD74qSICRe5DB+Ehs3eb/Ymo/TowbX1e
         guEQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796242120; x=1796846920; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=P6OM5uPqVOouSeJPYa5WlJju4PDuNTlEs9qkAjm0CPOMNFWyIGi8Evs2HT42DXwNDx
         myPndwI8FZY++0bitlD9+WUpRcSe04Hy0+ooys4GA6J3gXrVy1fslQEHF0+J+xm9L1kf
         gcRAvTOD4s3dRiRLgk3sqBhzTRZjVPHd+ipyVyMUy5AinFwAbRk112Bn3p5BJH6E2S+W
         gEqPh/9Y9tdy+CnM6iT8NmKpbvhGZBpcgJktmRRdaK8d81TNwAltTczCViNVCXhDQVws
         xHsOCgfYS63HN9tXqNcaL1tMvs6eeIdALkKkz52YNVukcETIeAgxFuVvgC1/hwBoFy9C
         ty8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796242120; x=1796846920;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BA8XcIV78p+x7ccg8y5V9fM2dg29E03a/D5K5ZOGem4=;
        b=BB5li6+60kstY5hhtvIZby6Wnt/c+5WKIKJCNgeppF4agrDxzc5WXiGqD8g5Rlu8uS
         HNeiwa/dtqIy+gFFXxLL8UPEGMcI2IC+A0M5WPDP+Zvj8Ild7veTJGh5jN4HVz2VoSar
         EtBVWfeABtBiTEeMY7YRUFzRGm7BlVjOl8Pd5n+aylHTPJzwJEJqyeFRxiHb/3grzyIU
         Uon4u+cUW8q3CbNDuHV1qG5kSOaDJibwKEbjc0B4StpdGWA97eVTGDPLvDFNmCJbElEO
         Dla9r/h+0psGw+MgDwTATHzoJOMaydX4rF9fT2Ze0WwIEM95lcAUNMi3chljf1QO6A2o
         xVtg==
X-Forwarded-Encrypted: i=1; AL+hErEyWpE8fv4jahBw9t9xXLZXW5fZjf/wsZ+9WVOThPe2id4M7bJg5IWa7XLuozNhlaQKtiFzNz+RTSa+SiLiebc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Ggk4U7LGRQlcV2XdKzGPiyNKwlEk6wxepB1K/1egeg2eZAvxp
	O64zOHmj+zi2+V4A6oV+WfU61dieI9GA3OnvUU94IzCZiDkHU2miKYCI3xOqdZabEAf8WxzX6WF
	0eMN0bl00Pg+0OIxT2DAHojjfQKAiZceMKAsft2iE
X-Gm-Gg: AZFdTZfRYz9YV5mFH74QSlvVmH3zX6qYdJ+m1rGlwv0QHyLoyZNZIVU8dQP9jFHOHMa
	tioLOR+LMycPg6evDFzPno9P8UZ7opvQnn3iwIIxtagipw6zCksJgnbKan6X5zRhxGw0t/Bff0u
	77OcA7Prb9cwtLU6TwA+2N191g2NCBLSzidnzB72RA9+tJ4NRWs17/EIOzrpar4R2nRVt0VU2b5
	UtvFUFAFc3Nko60YpaSr4bHANajpD4+TfntPRYEzN27F1LTNeirVlDIwXnmI/dc/BbAxmiBeTxw
	egyS2b2bVt1Txsgq9hxLFp1PKNTQ5GufR1xsqiuOX9bjjsRaG4J7zXqWrC/jjX7nUNP+UzWdZiF
	Bs59VyX/kR8kfjnWOImaKudesbUymHPZGV2NamBxeCujXREct4b8A77hKMwMjzhRDOUm7JeAYec
	+H+xuiNzszHaNgT5fMAHU3Gddc6bg=
X-Received: by 2002:aa7:c4d0:0:b0:6a6:7dff:61ab with SMTP id
 4fb4d7f45d1cf-6bc919790e3mr14700a12.15.1796242119747; Wed, 02 Dec 2026
 12:08:39 -0800 (PST)
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org> <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-1-a6f5a874334a@kernel.org>
From: Suren Baghdasaryan <surenb@google.com>
Date: Wed, 2 Dec 2026 12:08:24 -0800
X-Gm-Features: Aa3M54pfFGe0RxYy1lFXPbjSEk3dE7FiCFFjnvW8Kuap0L9__PlBSC4VLqp8tsw
Message-ID: <CAJuCfpHOSTrFAmmpk=PmbmXMQMBmsu7ufHn5GNyy6CKTYfDL7g@mail.gmail.com>
Subject: Re: [PATCH 1/4] userfaultfd: write-lock the VMA before clearing its
 uffd state
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand <david@kernel.org>, 
	Peter Xu <peterx@redhat.com>, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 10:20=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> UFFDIO_COPY and other uffd operations run under the per-VMA lock. They
> check that the VMA is registered with a userfaultfd, but not that it is
> registered with the userfaultfd that issued the operation.
>
> When a userfaultfd is closed, userfaultfd_release_all() clears the uffd
> state of its VMAs without write-locking them. Another userfaultfd of the
> same mm can then install a write-protected PTE in a part of the VMA that
> userfaultfd_clear_ptes() has already walked. The PTE keeps its uffd bit
> after the VMA is unregistered, and a later write fault makes it writable
> with the uffd bit still set.
>
>   close(uffd1)                        UFFDIO_COPY(uffd2, MODE_WP)
>
>   userfaultfd_release_all()
>     mmap_write_lock()
>     userfaultfd_clear_vma()
>       userfaultfd_clear_ptes()
>         change_protection()
>           // walks past addr
>                                       lock_vma_under_rcu()
>                                       validate_dst_vma()
>                                       // installs PTE with the uffd bit
>                                       // at addr
>                                       vma_end_read()
>       userfaultfd_reset_ctx()
>         vma_start_write()
>     mmap_write_unlock()
>
>   write fault at addr
>     do_wp_page()
>       // the PTE becomes writable with the uffd bit set
>
> UFFDIO_UNREGISTER is not affected since
> commit 35f7ecd55ce7 ("mm/userfaultfd: write-lock the VMA before waking
> waiters when unregistering").
>
> Write-lock the VMA in userfaultfd_clear_ptes() before walking it.
>
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-5cddfd13-146a-47fc-97f8-feca4b2339b=
4
> Fixes: c88033efe9a3 ("mm/userfaultfd: reset ptes when close() for wr-prot=
ected ones")
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

Reviewed-by: Suren Baghdasaryan <surenb@google.com>

> ---
>  mm/userfaultfd.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
> index 65f7399e79b65..772adff8883d3 100644
> --- a/mm/userfaultfd.c
> +++ b/mm/userfaultfd.c
> @@ -2216,6 +2216,9 @@ static void userfaultfd_clear_ptes(struct vm_area_s=
truct *vma,
>         if (!userfaultfd_protected(vma))
>                 return;
>
> +       /* keep uffd operations under the per-VMA lock away from the walk=
 */
> +       vma_start_write(vma);
> +
>         if (userfaultfd_wp(vma))
>                 mm_cp_flags |=3D MM_CP_UFFD_WP_RESOLVE;
>         if (userfaultfd_rwp(vma))
>
> --
> 2.53.0
>
