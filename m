Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318136;
	b=e9Sh1RUm1IhdSmMpzMTRXa5/AwZWO6afoITQQxk8WCHEzv+DM3JQIwGSTZFzI9h1pCwe
	 wU4CaIKoMJFRe+ZYwAxunL5BDW9NUS4Sl1e65ZXfIRmU3lgMhmCCvkmx/KLqF3/eRjRoV
	 1Cy+E34dswvMYMANFAMPvqtiuekwyN7G+d6JONO73Qr99XgcOsYaIwIp5hZab8kAd7GWh
	 JqilRnqVi0e1CIYs5JyBdCn1uXIT23dKJKozMLI2C6nPM4Nsa1uXtv9JysI2E0M0Hk/iS
	 hEVrgtbnH6IKCgGVK+FLjnt+Je2cAItFZalg3w2Dncs29zs+yWGPBzgCjkjfZgvZLRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318136;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=pFQX9VIhOVKJ5J8IIvgvW5ItkEpbGGdH5WFkq4FP2Pk=;
	b=rEeoeg8Avb/HoRjqA2B+Ef4h0u4vtXBPMgV5fBJccE1omaxuDYvha14+NGE/B5C8F20n
	 MT5FyfhYX6TvbVSuXlNRjsTyVtl4gLYKL+TQnDkES597xhvAoJ0AezyLSv5qqyO74XCsx
	 ba1IpXAswbJZXPJ7gEGgMrOZbirEEcljTPgAxuYV6okzWfx1mj+8h7XnQ3i/CFYfwRbvf
	 wE4jbA4SDSNLaGPc4KzP+7+F6H5s1mOy9HVm6ahrfl6d/AcErC2NgTHCZg/LqG2c7thMI
	 xxNSvmas0+CUDpYKw9DjlFL7JinQQ3KNudd5XCJysVQQEAty0i4zzDzGh9pcCPxDCgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYSTJUBa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA9F606A332;
	Thu,  3 Dec 2026 17:15:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mYSTJUBa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892E91F0092A;
	Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318135;
	bh=pFQX9VIhOVKJ5J8IIvgvW5ItkEpbGGdH5WFkq4FP2Pk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=mYSTJUBaOXPi9FU/cuvG4DJyFCtThYBsJaS56ff9z+ISVOWSU6s9aXyGnbI/uzJGo
	 k7ZhyXX2FZUTKM/HzC6das5LUFZzloyBrM6xs5tHODPfBf0h8uZ5jAaZBQSHRAtBj1
	 r0RTZgcCRKnCQbCArUL1P8XKu9zJ19HFkRPzsWkJIkenH0o+x5VZox+S4QiIfSlL73
	 ILkdLjDkIDIO+FJOqhdo+xtYwP22cqPvmKi0Wo7S4yMN53vlccX3DejvsoFJIaMf/E
	 HFE3SsgGAVf6l54Lx3HA8WlJ2I4/kV0QAUzatQhtVSPlUheIXulVjMLARVsQQLi7gd
	 XaYy6J3LSpVwA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:23 +0200
Subject: [PATCH v2 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE
 soft-dirty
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
Message-Id: <20261203-fixes-uffd-sashiko-v2-3-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev

UFFDIO_MOVE marks moved PTEs and a moved huge zero page soft-dirty, like
mremap() does.

A THP is the exception. move_pages_huge_pmd() creates the destination PMD
from scratch and does not mark it soft-dirty, so soft-dirty trackers such
as CRIU miss the move.

Mark the moved THP PMD soft-dirty with move_soft_dirty_pmd(), like
mremap() does for PMDs.

Fixes: adef440691ba ("userfaultfd: UFFDIO_MOVE uABI")
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/huge_memory.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94dfa..f0cb8b0e469f4 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -3014,6 +3014,7 @@ int move_pages_huge_pmd(struct mm_struct *mm, pmd_t *dst_pmd, pmd_t *src_pmd, pm
 		_dst_pmd = folio_mk_pmd(src_folio, dst_vma->vm_page_prot);
 		/* Follow mremap() behavior and treat the entry dirty after the move */
 		_dst_pmd = pmd_mkwrite(pmd_mkdirty(_dst_pmd), dst_vma);
+		_dst_pmd = move_soft_dirty_pmd(_dst_pmd);
 	} else {
 		src_pmdval = pmdp_huge_clear_flush(src_vma, src_addr, src_pmd);
 		_dst_pmd = move_soft_dirty_pmd(src_pmdval);

-- 
2.53.0

