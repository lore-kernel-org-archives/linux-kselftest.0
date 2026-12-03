Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318133;
	b=km3jWaH5sJnK0RhFb1hNUZyFV4IJ/vekEyi79Z6Bs6aD8RNZZ1NzoPxF3QB/lUNe4daC
	 xt+OcATr8G8fVV/rGBmOQU3MNsi6CNFVqvGYZDOuWqevJ6c5Urqe7mAWsO8Wp/2Hg14P1
	 k9WCgU3HdlXlvEk586wy+nIuxW73OAwHiK3CmwJIr/hFeu+Hj0UHCoMYXOT0OT0FZ9P6f
	 W+p2geiilaLJrsRQRyU1CA80MDfjmUxH5gH1r45wBiyJMnM3MYR3nOzGnWXi8xdqu+pU8
	 dqnvy8jgN5Svv0I+LzZKOWgXm+jOEyAawbpqYiPoYvX0QX+LgI3CauSXGxhYnCKbjpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318133;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=m92/2ZNLv+gbTnC2Plv4FaLdDrbwbMNj5HTOHtV8hS4=;
	b=UbqZ2GfoiS5pttoUxz3UwFfVjXGK0BfVr+QluJ5K2RGj4YLlgzyBpm4g8tQiE1mf6Jil
	 ehpnBM6myjlZvl8zj2eAijtzA3TwUCU6ZNqzlXacRg/mysB282sNvFKhHIBS4ykI7Zoo3
	 LOZhB8V79HFAIwKgjYcc7Jkq6j9Xb8xC7r3EDm5InwjYigotxWqHXNtll+JBi3iXtptxT
	 /yHnJzRxx2NiwmivaDiT2xTraupe/2r5MKMxFmxn05VHxZo7Ui8xItHQNiPh2SNcbN1rW
	 IO8vG9tJAizgSKR+X3AVJQab80PQ7BggmLmN9fAxXrkPRd3Iooy24zcLa6rLm+U7Nlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKfFdTnM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3E9606A32C;
	Thu,  3 Dec 2026 17:15:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKfFdTnM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830A61F0092B;
	Thu,  3 Dec 2026 17:15:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796318132;
	bh=m92/2ZNLv+gbTnC2Plv4FaLdDrbwbMNj5HTOHtV8hS4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=KKfFdTnMDMb0JRzCaZK2V0dZJ9VBkuKw3iMko4vNstgn9QtwB/ley+5Io6sUfJDRh
	 3vt8xogK5yELS73EBPAiD9gLiyfRUecIhzHc5HdRP3ZHBem83Pj9K8FYV3aVXxyN8U
	 lklpu0g3MhEVH/MVcigCenl740Y6OyyN85FeYfcIaQJ2Lq2NcEYpAcIiyi7dvVTIio
	 VADMlXZ8WSpfcoSL8FtupGp+o0mDZrRSUfIUdrlATQecvdUuiTFRhza+S8UarKKcHd
	 B64lDVhgi8E2ZWlUH6A0gnoxsqyBULFdMv2sBLZLlc4JU/FSWux4i+FQpUjUzEpmc7
	 4K3SwTHCauzpg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Thu, 03 Dec 2026 19:15:22 +0200
Subject: [PATCH v2 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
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
Message-Id: <20261203-fixes-uffd-sashiko-v2-2-308ce557a7b6@kernel.org>
References: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
In-Reply-To: <20261203-fixes-uffd-sashiko-v2-0-308ce557a7b6@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>, 
 Suren Baghdasaryan <surenb@google.com>, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.16.1-dev

Commit 75cb1cca2c88 ("mm: userfaultfd: correct dirty flags set for both
present and swap pte") made UFFDIO_MOVE set the soft-dirty bit on moved
PTEs, like mremap() does, so that soft-dirty trackers such as CRIU notice
the move.

It missed move_zeropage_pte(), so a zero page moved by UFFDIO_MOVE is not
marked soft-dirty.

Mark the moved zero page PTE soft-dirty as well.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/bug/linux-0c1c66e4-231d-4567-a40c-42243a875a5d
Fixes: eb1521dad8f3 ("userfaultfd: handle zeropage moves by UFFDIO_MOVE")
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 mm/userfaultfd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/userfaultfd.c b/mm/userfaultfd.c
index 772adff8883d3..6c5e5b0c7d784 100644
--- a/mm/userfaultfd.c
+++ b/mm/userfaultfd.c
@@ -1433,6 +1433,8 @@ static int move_zeropage_pte(struct mm_struct *mm,
 
 	zero_pte = pte_mkspecial(pfn_pte(zero_pfn(dst_addr),
 					 dst_vma->vm_page_prot));
+	if (pgtable_supports_soft_dirty())
+		zero_pte = pte_mksoft_dirty(zero_pte);
 
 	/* Re-arm RWP on the moved PTE if dst_vma is RWP-registered. */
 	if (userfaultfd_rwp(dst_vma)) {

-- 
2.53.0

