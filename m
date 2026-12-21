Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871042;
	b=tkRYgm2piOlRv22hzFzcYM+oj62BEBMyfMuLyEU6h8sLtlZmK1gdo3Ms0IIZf0J/XeIm
	 vOXNHb5DMF8a/OHnatKVC3Y47knVC9SO4bwbPvB7p9GWpeI3iljyjLR0e0hH0vAwte/RU
	 /DKmJEzPnc0eye1HxZIwz2fZKCJ532adWXt1O7oZBCXNBNckV/ozLEIhBRAxueWfiMZoq
	 fupl0OBNUpqg+FHTMpyGHTIAl1vM6id3qn8dChlpCnkMYh5mUoSuEGKeIB0tMjhkYoH+y
	 aSX3Hwaf6gvNF+MkkFG6jnXhmhxDoOiEeJXnZbghtvw/XDxYHkxJR4bB8iyHYPT04gA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871042;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
	b=LtAnUYAkDAvB75AAjgNHtEadYvyrdul42ST0n9y3t9Ddpj1XCaBnwincyx608kJTVxG+
	 Fkbe4FHJ0Ko78J78S5JlMAkLuadrglqbUpAztVhUS7S9E+581Sv+3iFkM9oUSIAUb128r
	 0tN//CpyW/DJa+fhY9os82IzLBCvsLXwYlAIOLxC0AtggS2+fLDt4CYSE60dhYv38sHsJ
	 yd83ppgSqQsBDOhiJ+aBXNLgDIl6rDHf2pHSpzHq1y+h8qYkN+UcHQagBCULdkjf3mGmP
	 pyky1p2kAiF7Hs5abeGolS1jXUNs7hoG5oMYH8xKD7vrqpj8+b1tsN51ZXHr3SIVz5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y/ttl/BS";
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31C87606A31A
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 16:37:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31C87606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y/ttl/BS
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-952643d2dffso266505385a.3
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 08:37:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871041; x=1798475841; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
        b=Y/ttl/BSEcxvqnZxgu25B9584web2b9usd3O9H7gAGkAL04y2ceTBVJr9ZDe/jP4aw
         6sDXPhIirv1OjWPA2F/sXz0rdGJhSt5QKnTvCKKqL4pX3Asp/XbJGVOsW8EX7Ynxz6LM
         GyPFyVHQJf3Lu6tIzcTyKGRdGXIzn5C9M2nlab1tMwgW8VcXF1nd4tRxIxhWPUrk8bF0
         zCzWrANzvGz3RAB8zD51t5towBcIzFVLHw1CxO3Valw8wxs+Krv9W3ufSSeCnqlrmh86
         Jp+nCbH1558Ekr9nplOF9VD9t/V/jbdzkXzv0MwtMVFIU0BXpBdJ6Q3D7SF+C6VV7gvg
         Rngg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871041; x=1798475841;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=glyGYlGbj5uvsd/gXbCT2Y73+bTBSakzTlipuiKuhTA=;
        b=bql4UBgWvKLpOCW7XZ/nyY1jBQTAP/oUX1kl4ssvXORnGq51+9vr59Jo1ut0ULY6KL
         XqwZHs5CiRfRZ/U/6cF0ACRJOmSUHr6lWdHS+u0Ti0g3z7WPoXmIGw/pPWVRa3BGxFQu
         rc7xgxzINLZnLmzqip6rEKadZD1P6Ha1POEYRGUN+F9CGSlM0YaXxupcvZGgf27TnIgA
         /gjKCNwwpfBl/+q4NaXMK9PaDFBLv5Tqpjg//Ftzw3lewQmtCBuUq0CC9oH56g741FHO
         uHcRfBksT/gYEq7nek9/zocJRmKfPZ3MM1Q6N7Gm1c6Scc6Duiu3tAs5GtYr2yYu6MgH
         8ZBA==
X-Forwarded-Encrypted: i=1; AL+hErHt/32I7hZANMAhileGqNL13ototl7T7JZ27+Uv2uVum9371mBaCUBvhXl669ACLhlK7Tvw6aIpp3CCKi/BWxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7rc/QyfeM8sgCt8LrdOhj5yHmkeDzFud4xAIwtKbm+ugMcEXb
	cx1CnI+93D3Y4aixhuAos2+pYm3Xz+jGnycyLHjYDpXdYp2/ecdZhUgh
X-Gm-Gg: AZFdTZcvHxz5WYzZiUUKTfOhd/Kgm7kmAKYvQT8SBYfgoPVKBTp+iCDNY1teZGNZNaE
	wJm+TT9o3jT+LCz+kfBUuSvU0SLeVrhnuZ5WXaveruYuLwOgz323ABmb0XiPoJ6CWkCuW6apu9F
	Qz//zaiO9dVCadxTFUTOH6TR/BOwgTiuO7twLMefDUjrf5ekzWmBfHi30bF/sqtDXucZPm7EU+7
	7pF0E3yladBRJn8Kh5mLlrixqElix3SO58aBshqmFaquk/YfdLmEU7KuUdT88qaPTZsAi3glW4g
	zMxcF/xlAmYPMp3t4g1QS6Ve8FdmmKwsBP123pZu9Zre3eBZk7sx7qx/OMJcSL1dLVl5SRQlVgW
	rg8h9pz4+4a/IM6KD+DdTDktJ4Vh1hZYKzLZGzmjhcTzOSts3SGWALn7RisrMjI6JvoapzfdwpI
	l0qtHClpGpOYfHD2y7b63x6WyY6CulmCQXynfCtAzjCbQTtx/ML1+q3UesCAGw26jwpA6JWqxVt
	KMW5tAau2nFLS91vkXmt8JTN9IFAFsWObGvEtx4zn8OawADSFgmCPl0tgecNiHkkLPXRzq4XPhw
	D50y9ASZQl7HntCz7fgq7yfGUxkLj8CynGJlWGJlO/O2aiPePKfTicCxS3fcI1LGcizEsFnCs4U
	d0I92DmuuJrWK27XXvpI2Z7SaFcU=
X-Received: by 2002:a05:620a:aa02:b0:949:710e:2ccc with SMTP id af79cd13be357-9520c32452emr955855885a.77.1797871041053;
        Mon, 21 Dec 2026 08:37:21 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-954c98c3c34sm166569185a.0.2026.12.21.08.37.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 08:37:20 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>
Cc: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kselftest@vger.kernel.org
Subject: [PATCH 1/2] iommufd: Skip DMABUF areas during dirty tracking
Date: Tue, 22 Dec 2026 00:37:01 +0800
Message-Id: <20261221163702.61407-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221163702.61407-1-fanjingbo1@gmail.com>
References: <20261221163702.61407-1-fanjingbo1@gmail.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

iopt_read_and_clear_dirty_data() and iopt_clear_dirty_data() hold
iopt->iova_rwsem for read while walking areas. For regular user and
file mappings, iopt_unmap_iova_range() clears area->pages under the
write lock before unmapping the range, and domain removal also holds
the write lock while calling iopt_unfill_domain().

iopt_revoke_notify() unmaps a DMABUF from each tracked domain under
dmabuf->resv and pages->mutex without taking iopt->iova_rwsem.
Because area->pages can remain non-NULL, the dirty walk can call
ops->read_and_clear_dirty() while the range is being unmapped,
violating the IOMMU page-table range-locking contract.

The concurrent walk can read a freed page-table page. Clearing a
dirty bit can also leave a revoked mapping installed. Once
iopt_dmabuf_revoked() returns true, later unmaps skip that mapping,
preventing reuse of the IOVA. Even without concurrency,
io-pgtable-arm can return -EINVAL when walking an empty range after
revocation.

Taking pages->mutex around the dirty walk would invert lock ordering:
iova_bitmap_set() can lazily pin user bitmap pages via
pin_user_pages_fast() and acquire mmap_lock, whereas the existing
order is mmap_lock -> dmabuf->resv -> pages->mutex.

Currently iommufd only imports revocable VFIO PCI MMIO BARs as
DMABUFs, which are outside the RAM set tracked for live migration.

Use iopt_is_dmabuf() to skip active and revoked DMABUF areas in
__iommu_read_and_clear_dirty() and iopt_clear_dirty_data(). This
keeps IOMMU_HWPT_GET_DIRTY_BITMAP from reporting or clearing DMABUF
dirty bits and keeps IOMMU_HWPT_SET_DIRTY_TRACKING from clearing them
on enable, while continuing to process non-DMABUF areas and reject
bitmap queries that cross unmapped holes.

I found this race during AI-assisted code review and used AI tools
including Codex to draft and review the fix and commit message. I
verified it with KASAN and the IOMMUFD mock driver under QEMU/KVM.

Fixes: fc7063abd98e ("iommufd: Allow a DMABUF to be revoked")
Fixes: 44ebaa1744fd ("iommufd: Accept a DMABUF through IOMMU_IOAS_MAP_FILE")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 drivers/iommu/iommufd/io_pagetable.c | 16 ++++++++++++++--
 1 file changed, 14 insertions(+), 2 deletions(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d10..40c736904 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -560,8 +560,20 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
 	int ret;
 
 	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
-		unsigned long last = min(last_iova, iopt_area_last_iova(area));
+		unsigned long last;
+
+		/*
+		 * DMABUF areas map revocable VFIO MMIO BARs and are unmapped
+		 * asynchronously from iopt_revoke_notify() under pages->mutex
+		 * without holding iova_rwsem. Skip them so dirty tracking
+		 * neither walks nor clears DMABUF IOPTEs (whether active or
+		 * revoked); pages->mutex cannot be taken around
+		 * iova_bitmap_set(), which may acquire mmap_lock.
+		 */
+		if (iopt_is_dmabuf(area->pages))
+			continue;
 
+		last = min(last_iova, iopt_area_last_iova(area));
 		ret = ops->read_and_clear_dirty(domain, iter.cur_iova,
 						last - iter.cur_iova + 1, flags,
 						dirty);
@@ -673,7 +685,7 @@ static int iopt_clear_dirty_data(struct io_pagetable *iopt,
 
 	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
 	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
-		if (!area->pages)
+		if (!area->pages || iopt_is_dmabuf(area->pages))
 			continue;
 
 		ret = ops->read_and_clear_dirty(domain, iopt_area_iova(area),
-- 
2.53.0

