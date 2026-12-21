Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797889883;
	b=sIQviuXEYlEZpsAHm8KHUZYWAjgMTkRR8iC6CvnVBzD54PVZ7EXxmV1jH4K6nEY86/2K
	 3FKpE/5otAECbt6jrALSerXn8ybrOUClgpXnLW1BHm0Db7AlSW4zHb8+lkVfziie4FZKs
	 Q+cyghd4VCU5B915lHUqNq3rk6XnWWZOyf3hFIFk4JGxcM/Fx4cpRP/Eko9MvyZpge7Ln
	 HL/Wcks+mA6qDY4JAiU/Xj6CyFnFHB+VrYok+16KIh6/LBlhODkjli7wcUN02DtHzRZgk
	 yU2u4s3K4c3D2nH2epxdD/LkD0QkCQyeS1Rb7XdiEHstxAPBMg98r5+z3VGB6EJWORg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797889883;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IvHT5VxFV3oVGIfVf9x2SfPDsBHqMCV+MwLiz+t0HF4=;
	b=xinWw9Ks1pJjA/q9DrtFCLj0Y6c32cAHV2d8nekLRpdBmLfcQLApeEADxoKy7SRPkCMx
	 PZns4h0LqOaF7h/LRmspiSrpMF/aLqBFBTTDZFgWSzveqmq5YVep8AZ89d8tgnhIpVJVi
	 P9jfDt9Uw4AeR00jKPtOSaegE2IjOqSUdsSP/EIf809fq/0hGaNwBJ2ueP+PzDIeC7YJa
	 NOkV89eXcOWzd4fgHQ4ch0eqF4tNl1/DHM/auPAvIqaZKL4pPqhccIQIImZSslQ/xyABj
	 cJAA84sL334MpUJdhKmwDKwBFwK9eBGETTzKO1jYvqTtp1OdcoiqGFqeu9HT2P1fn0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XLzX9/Gb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D603606A330;
	Mon, 21 Dec 2026 21:51:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XLzX9/Gb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EC831F000DA;
	Mon, 21 Dec 2026 21:51:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797889882;
	bh=IvHT5VxFV3oVGIfVf9x2SfPDsBHqMCV+MwLiz+t0HF4=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=XLzX9/GbCoSdLu/e4WGkphboLI6cmcDCJkCea0npXT9SUewBTS6+ycaCmhcKVI+ZU
	 uJ73olyVf9m1k6moUqzhRqgkN/ptx3iyd98AwMPV//0sQM+oeALo1344pWlJFnpIkQ
	 ZfNZmw2oR9n5091dvwlNcMLpl4gLIGCs6DTyG0KF+hr7oXxkXjirwKRdWV7Eert33N
	 5aGK2wAThnY7GBUTVByzLvSQxINfGzbUy49FwVdJ0eZhoe+/kj+dMCBxIMKmOBjIvp
	 IoZ5E5CoEFUJzBPpzYlUUEWkUJ3OTrU8cJfGEFzVGJi8MWf/GK8XH5Uc9atGhUjvvx
	 CNrviCMPFGfkw==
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
Subject: Re: [PATCH v4 1/2] mm/memfd: reject seal additions while the
 mapping is frozen
From: Pasha Tatashin <tatashin@kernel.org>
To: Long Wei <longwei27@huawei.com>
Cc: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>, 
 linux-mm@kvack.org, kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, hewenliang4@huawei.com, 
 Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261219104039.40070-2-longwei27@huawei.com>
References: <20261219104039.40070-1-longwei27@huawei.com>
 <20261219104039.40070-2-longwei27@huawei.com>
Date: Mon, 21 Dec 2026 16:51:18 -0500
Message-Id: <179788987842.2593083.361421434837052867.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2350; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=pN7s6MoY4HGfKUefkqrZU/rqf/EAH+Tu1lLWYA9PXfY=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKZ9YT0Bq/GR5NGEZJwq0idwFCKffYpZTLblOm
 ccTPM7uyeWJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaymfWAAKCRC7dyhM23N6
 3kDoD/0al0ITPAXaBp/y1d+gWoCx2RCNPBUNa7V0soZAU9n9WfCrYWcCkAL6ZS/TfVr/N9YcvTC
 Ps8/HfDH83AeoTd0GSmfbp6KrztbkW011/G/Pwmd1sK1b7MxUisBbjmbVMxPGFvQGhOL9LvSUpr
 RUNf4ppzvc1RZE44yvhOFwnDsaS3o3Qz5EXk62qvycqyg0DrOKeytT6bvu9W8kDJn8t2dtNYmCc
 KOGO6I8qAcrBXfka+REAM8pVYWG3JRNGAkHrOw7Z6U8emhuYJRykmF1MH79iRdiVoaLuPrmgsqT
 pf8476bJBicVx0ucYeP8aXpiGXpj+Zin346ll+k8QghjBEoXdcyXBCzRjGT1a6wKZ597u3ic4tB
 NClC+DEa4mFJP69IGc9Yb2e4UzmrfEr6+Q22vYRNCS6tPbBt7aD0n2irj4ruii2wchEYYxE7wAG
 gf0XOk8MvRnPGVB6upWn92ExVO/0rCuYNlwlrP2r1nTXK5qZcJokyFLLVdkV6WtDAfgWWiy694m
 aGY/8SnTmcWTgdXsWGOtjETJSW+8TkjU8OfjPTfNihCQ6bHo9S3A0GsjBtAPoqvEqjl5txFi15b
 4w3u14mEjREKqUEHgNGalZ/jS/wXvvaEdYcwyTKiOwAKsg+ME5+ES0CK2BaD7Cq6d/oy8r3RqUP
 kPjjI8UsbgTTD0g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> A seal added to a memfd after the memfd was preserved with a
> liveupdate session is accepted without any error, but the seal is
> silently gone once the kexec handover is over: the retrieved memfd
> no longer has it.
> 
> memfd_luo_preserve() snapshots the file seals into the serialized
> state, but userspace may keep operating on the memfd until the
> handover, so the preserve-time snapshot can diverge from the file:
> seals can be added at any point in the window between preserve()
> and kexec.  Operations that SHMEM_F_MAPPING_FROZEN already rejects
> (ftruncate, fallocate, writes past the end of the file) cannot
> diverge from the snapshot in the first place; the seal set is the
> one preserved property with a change path still open.
> 
> Reject the change at the source instead of resampling the seals at
> freeze time: memfd_add_seals() now fails with -EBUSY whenever the
> shmem mapping is frozen, i.e. from preserve() until unpreserve(),
> and after retrieve() until finish().  -EBUSY rather than -EPERM,
> because the condition is temporary: it goes away once the live
> update is cancelled or completes, or the session is finished.  The
> permanent F_SEAL_SEAL rejection comes first, so adding seals to a
> memfd that already has F_SEAL_SEAL keeps failing with -EPERM while
> it is preserved.  Seals that are already present stay addable as a
> no-op: the call only fails when it would add new seal bits,
> consistent with memfd_add_seals()'s existing idempotency and with
> shmem_setattr(), which also allows the same-size no-op truncate
> while the mapping is frozen.
> 
> In-range content writes are unaffected: the folios are preserved
> in place, so writes to them still carry over naturally.

The commit message is too verbose, I would reduce it down to:

memfd_luo_preserve() snapshots file seals at preserve time, so a seal 
added afterward is silently lost across kexec. Unlike ftruncate(), 
fallocate(), and writes past EOF (already blocked by 
SHMEM_F_MAPPING_FROZEN), adding seals is not yet rejected.

Add shmem_is_mapping_frozen() and return -EBUSY from memfd_add_seals() 
when adding new seal bits to a frozen shmem mapping (between preserve 
and unpreserve, and between retrieve and finish).

otherwise:
Reviewed-by: Pasha Tatashin <tatashin@kernel.org>

-- 
Pasha

