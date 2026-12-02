Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235616;
	b=RPevtZpwXxbCxoDYACGiSL6y8Sj7UYZEv9h6K6Ft/RH4YWgCh9V1kC1+qbxNgfxg94jW
	 Oir0lLyxFrWdyPje+6FkbIrnwl58dxeiiIeKKW/sjPfGrSfvYgeIGzX+mhmufAY15CWru
	 V2Bp5eo4MTwCiG/PxproktE+A4/vhTKX9lAK4B7WNTiNjx6Vd777x9Ba+AMCA5WBZtFvB
	 EDD1Q546qhDTc2HTKypwWStL5ZYqhBJ0R1kNPQJ7UFKyLFKQ6J9Cty3EcsBMbSS33UDPE
	 n597OAXysY2zXeG3f2GwmgefZhPPTWb7uXdk3BKCbjgy5MAVcutfLMxiWzoO1phbtZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235616;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=0U+bEB9ttu8W+Uj089BUeFvdS+aNrBOxyx2y/z5M4nU=;
	b=Rs2mqm+OSDbDwFNcsJNKAWtAcutZMEFYnOHbhLqUCbzDos1Budl5zaAFQVlde1Ngeccd
	 q/MLtK0GisvOeSVH3SQYDjBkpg+3Mz1QtCoODll1iGjFS+KQVHFLHjpXA7/32xdHy/+Yw
	 PIcs7fcuEKHe6XDY1gDw9UtCgC0bqtN+T6WFgL9TmzMyuqiabqPP0s4NI6GUCfDdAtSHv
	 Emz5o2fmFtB+CQ9PW4tPr91SM017RT0i4/JEmoQIGg4hPz/nE3QHxMrwwg3+2XotIXpeS
	 u3dJOYQrzkXW+VqhUTzjg+FEGuJxp3Q43kR4kCN0YAY5/jyoGrQsaUaw9x2YlgVKHHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR+V+fGX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC00C606A333;
	Wed,  2 Dec 2026 18:20:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RR+V+fGX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595391F0089F;
	Wed,  2 Dec 2026 18:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235616;
	bh=0U+bEB9ttu8W+Uj089BUeFvdS+aNrBOxyx2y/z5M4nU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=RR+V+fGXzGCiJOSmrb4aKEiaf6r2n71Ok6KPHdeAyzimHwNLjF9swuZzQCP+OG1bV
	 UzCLYgVZ+4GJbwDbYWHSYkIkF8bmWPO5X9DmH99Q/ngkcwtI7VWPDBIAnqBHlkmtuX
	 qITS29zYHb+AKRCBn+zqXHgTFcv1/ADBFL/wKyYknz38VD7SDTXpiJ3bjQy1n9Fm1y
	 lGQUZgoVjvWkpYBGMWJ6IyOT+n6q1A3y3AyWmX0pg2bBWXoAUl/a39bIDLwpdSM2sk
	 QqaNkemDqKZ3kpPu5j1KkoYEN48u/Wk36W34OuxRGHVhwUjY9lY9tqiMpcXUJzsYkl
	 pgmBgUlDpXNgA==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:07 +0200
Subject: [PATCH 2/4] userfaultfd: mark zero pages moved by UFFDIO_MOVE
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
Message-Id: <20261202-fixes-uffd-sashiko-v1-2-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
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

