Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796235619;
	b=rswBli3SP74vt6Zp9NgtZ7LM0S+PeqIJMRH+g3+o7eg3HUGdQSzXq/D1ax4wkAcY8fHE
	 k05KSGxwsEmSoCV9UXbEkGveaX8vLxxdG5VXf7ruuyIQ4fv02qn0RlT9/WtaKAzHSA+jf
	 IV+mCzBP6UbHm+allWpkXZxob74ETKqZzdeI5UYZeiNoqtysnRfTBBMO/KARKmJKXDyQD
	 wXsHEInDUdsclGQxGb2YCKFLjFBC48Wnj1JppufdaFdg5m5RiVqWuzC/PqOUqiJD/Pwf6
	 hBi3uVpSdjvmtrKrR5E8SpuLTOCVuQiZJKSbtEUQR5kHF/MkdcamubBGabPBEQCdmhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796235619;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=aKv0lSX9iUOpCj1jWKWUcQ9lEAHciLxQXo3K6Qpif+E=;
	b=S0M/nDF6zZoRjmbvJg0i8u1tdBGm1zaPYhJ8yG2Xp+bLJ4jNRgEVpUlD1Q3daNLpNKpr
	 7viyNoitEuhliVrW54QUnOIkzoVsSR1ddCo8WOm4SASt74De1TYqeLkgvJrFiGQdPHzqP
	 Ms9eJcXpjLf0wCWHOP0L0BO0R3Iz5UGvxAzN8nnJrPaFKMV55xmDBR5OscyNKoGqDKi5z
	 +f+UBU9hqNsBxSPnDpDt94LiDx1xWoHlVGGAk3lyDmg1kIVCqnFVSN6l9Gx4PLRy3qlij
	 ZInTRFGVBm7egltjVK8XRiS9+9keo6vlVVH8fmzFvQMGOcDsuo7+/vCORYd1KhNG7Xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvRBlOOG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5BA606A330;
	Wed,  2 Dec 2026 18:20:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BvRBlOOG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ED2F61F00899;
	Wed,  2 Dec 2026 18:20:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796235618;
	bh=aKv0lSX9iUOpCj1jWKWUcQ9lEAHciLxQXo3K6Qpif+E=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BvRBlOOGrIBOey8W4U4nDDfFI0cgeeqjK9D8oXQaEOGY6bhL0xVXLE2Ofjmyw9UC4
	 PAO/811n8JXfGs4y4x9hB1rWH0sBnbzSfNa8UPrs5+VeSnsTVtFREOaHXPaw/Ws7+X
	 UYbA+gYn6l+MWAVXHcT7oRBscspnJ78Uk/5BAxbMe5m8MBiOjfXv0id92TZhKznJl3
	 Q2RZq53dyZVWbZW185WLVIxUv10IegSrDki7GdvhGZYKkOS2P3odfk/QDwm5VVSYjO
	 6dP3T01wIFQ3v/v9UUNX9Ez4hHoZ591+HqGohXkHhqU3RaVk82C/cYr65kq2xQwKW+
	 0Po/PsSGNXvkw==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 02 Dec 2026 20:20:08 +0200
Subject: [PATCH 3/4] userfaultfd: mark THPs moved by UFFDIO_MOVE soft-dirty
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
Message-Id: <20261202-fixes-uffd-sashiko-v1-3-a6f5a874334a@kernel.org>
References: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
In-Reply-To: <20261202-fixes-uffd-sashiko-v1-0-a6f5a874334a@kernel.org>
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

