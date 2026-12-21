Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894899;
	b=gikmk083z27BmidsrQQ028X1oLuE4UPTfCVQPLKrz7nbdEBmA34NnNssoJqP3VfI/PjR
	 Z14sbkorKticGDJCKE4XrC2TkKZOOjO/xp1BbbrXlIKqMQLehijHdGvi/VeMnuzK4/WUW
	 UWpW3qjo2iTQe9HI2COdm8Rgh6rE71jf74J5tTgC/eLsiySnGxjDP43ZmUEv5Q0gScz8y
	 0+tqcIMj5uq9yGI3cJuarMfY7Ti8BG8GNYYcTQrCJpuHnauw9fei9insW5rXgDMma36tJ
	 oUYa6pokaSGERggIBEhcLihDtM3p6T7wDoYdyDA64o62CfzTXmo9NOQ5pNVb/qe9S7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
	b=KOWuF7JCTfBV1qOt7hjMyDZBXEVYWg4NqjPqUs97CXNd/Fq1J+uKK8vV6Eo5GEolQaTr
	 0hXVLrPoCNxOrTx2NXhNumo1wl4qXaLxBccRaodtWeMiGFsv452zE6r3J791ZvlZRsp/z
	 PMi8iGlb9kTa0X7pfp+sQMfAv4HP41qpRrQhMpARc41/LpRqQu/pnkEpB4M3TVaYYDrNm
	 LLGqqX6ja/2EwjfHRjjxdli8m2hQHqWrxqVFrO3KLufUABTNx0iJMyYv3qJBQ0xQH8iN6
	 szGxrCfrtfUE7e+kcXYk6FUjfFlCal0D2PhGuB3OlJBF+DyxR9QETorjPr/qQkXBRyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkfZqp+S;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8561606A333
	for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 23:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8561606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BkfZqp+S
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so156103c88.0
        for <linux-kselftest@vger.kernel.org>; Mon, 21 Dec 2026 15:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797894898; x=1798499698; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
        b=BkfZqp+SW96EZnLE1EXYkj1H093/hVs30a/j4zsYNWQNXjeKZUSz00sk9pZTiPERNn
         gSPUGKJGUABC7S/M9FxhxJTTKeEYNN3/wbF2uG98SVxQPQ7j4SuQV2M3sW3FTOJ3dlpb
         jzF72g7cSLZkGps2uJCo8ipwC65fKL9J1L5FdW6W3ouqUvnMr1pJUMVLhdCU+XEFti8+
         wq1jeANu1xFBelJfjb7ERLhPc6kszr6Owd+Dj0UYvabCf0g+ZYUy5hTd074+yrCpTdyR
         ZrsiCpUBcHtgnHpbcEipmkefBQgepz0KfB68HSXVhsPGLpWbduk1g3PwxtzMVijhzkVm
         azfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797894898; x=1798499698;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HmI6Qc8sv6Pa47Q7JOZxHnohGiIkiHjdy2JCOR5WBS0=;
        b=rkoZs8u/w1dZPvpw7KQnrXHo+h1gdo9uoHjtLIqzAevYAiWL9l8YhA2Xhf/zOskP6d
         vqDjL9tepYs0XpHutiNtcZdSfBsMwQV3EFrrKwNDTdzpeUqwp5pJaFUiMJvO5ta6Da51
         Q5pZA0Osc4A36/CEWcNISwuDOu2AkWXZr4Grm1MX2BGn7Rxrct4aox1c3qOTbxLA4OZ3
         8LpCr/2Y1y37xuO19nfdboWXjARTXi/7U4nmStA93vh9hv0TWqdAIRYWcAAHCYkSzGYF
         ZjviZoKXfUXLS43bEQAJJp1DS6Z/C4wSL/m4gMnH2Xp4wG1vlFu2Sq/f42eXeLLGsd5u
         4Qpw==
X-Forwarded-Encrypted: i=1; AL+hErGQvf8vr8aByU1H/xIM07dcroDaZlCU1WVd2UPVLV3Cf/7eIGrV4Ghj3qMTH30pEBCZ0/lw+9aMiGgkS9KIak0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9a82fSIv3kTQfhVMKFJPR1sxlKm4+oKD7+wmlxoNY+GsV+qi1
	XV+kdlIM+T1PYicoN036bKlXiTXLsHNKUHgNxkmjsM5OKPK0ID/ne1oS
X-Gm-Gg: AZFdTZdswXqFV1pGqCE6JOui0MW+fo2vHnM1snbg8m+ZL7peIv+ySOW7JPOLWbIy4r/
	Prkc2x6UG0XeVQCp+NW1echoj3oHbfhRaXMkFDJz65GdGX2rI6sNhv5Wq438s7N/hw62Tv/S2xT
	Ef+5vIIi5FFZRK+8OEKcNkp4nIObghOYFr43mrX9jFsqWnqb9diOoMixizzV9KOkOpEGWqg5TjE
	tesg/69RmWzCR7HqOuqZVnvLMgGriqNzSgRhiULX3JD5BaegLpPnYhgg3xRRg7HCq5k6vYl29WL
	KRnEUqMrMaAiMuQjyDYsWeVAZudPoese+8mRFPJX4DEwXPiAh7E0fMbG7ZN/fSVjD6P3kC+9Smx
	ZvkghRL/dRe3++s7A3pmKwvrukSYcrUuyrX+V5jBnpZoz0vSsLPSaVrym8zghHh/C38GZYzeqCA
	/PpvwH7khoyFsjMREfIB15kkljzDCnEHONJUmCbWxoQlOuDvvOKiqzkZyO4ZisSmckOO6BFaCk1
	hIcsNfL32GrmQBy0A3Q6ZjIYrxgNeEv+3ivzUrUx17Nnv0Plm4F+Y5+Rh4V9OXWkjcNrTfGXSuQ
	SDZvxEIynhaIfw5hmSSoHVWlwYKruTGMpLULrgCjAihCmWoQPMaXnrrLEjDz4t2pwOUS6oIRTFE
	ZsaYmKQda7PPq+M9ZAfWYXycKwKY=
X-Received: by 2002:a05:701b:220f:b0:1b5:481:ff0f with SMTP id a92af1059eb24-1c9baceb084mr107275c88.32.1797894897787;
        Mon, 21 Dec 2026 15:14:57 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm26716024c88.12.2026.12.21.15.14.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 15:14:57 -0800 (PST)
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
Subject: [PATCH v2 1/2] iommufd: Do not dirty-track DMABUF areas
Date: Tue, 22 Dec 2026 07:14:42 +0800
Message-Id: <20261221231443.24389-2-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
In-Reply-To: <20261221231443.24389-1-fanjingbo1@gmail.com>
References: <20261221231443.24389-1-fanjingbo1@gmail.com>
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

The concurrent walk can read a freed page-table page, and clearing a
dirty bit can leave a revoked mapping installed. Once
iopt_dmabuf_revoked() returns true, later unmaps skip that mapping,
which can prevent remapping that IOVA in the affected domain. Even
without concurrency, io-pgtable-arm can return -EINVAL when walking
an empty range after revocation.

Taking pages->mutex around the dirty walk would invert lock ordering:
iova_bitmap_set() can lazily pin user bitmap pages via
pin_user_pages_fast() and acquire mmap_lock, whereas the existing
order is mmap_lock -> dmabuf->resv -> pages->mutex.

The production path currently only imports revocable VFIO PCI MMIO
BARs as DMABUFs, which do not support dirty tracking.

Reject DMABUF areas with -EINVAL in __iommu_read_and_clear_dirty(),
matching iopt_pages_rw_access(), iopt_area_add_access(), and the
unmapped-hole check in the same function. Skip DMABUF areas in
iopt_clear_dirty_data() so IOMMU_HWPT_SET_DIRTY_TRACKING can still be
enabled on an IOAS that contains both RAM and DMABUF mappings.

I found this race during AI-assisted code review and used AI tools to
draft and review the fix and commit message. I verified it with KASAN
and the IOMMUFD mock driver under QEMU/KVM.

Fixes: fc7063abd98e ("iommufd: Allow a DMABUF to be revoked")
Fixes: 44ebaa1744fd ("iommufd: Accept a DMABUF through IOMMU_IOAS_MAP_FILE")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
Changes in v2:
- Return -EINVAL from __iommu_read_and_clear_dirty() on DMABUF areas
  per Jason Gunthorpe's review instead of silently skipping them.
- Keep skipping DMABUF areas in iopt_clear_dirty_data() for whole-HWPT
  enable on mixed RAM/DMABUF IOASes.
- v1: https://lore.kernel.org/r/20261221163702.61407-2-fanjingbo1@gmail.com

 drivers/iommu/iommufd/io_pagetable.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
index 6118f1d10..c16a04b23 100644
--- a/drivers/iommu/iommufd/io_pagetable.c
+++ b/drivers/iommu/iommufd/io_pagetable.c
@@ -562,6 +562,13 @@ static int __iommu_read_and_clear_dirty(struct iova_bitmap *bitmap,
 	iopt_for_each_contig_area(&iter, area, arg->iopt, iova, last_iova) {
 		unsigned long last = min(last_iova, iopt_area_last_iova(area));
 
+		/*
+		 * DMABUF areas are revoked outside iova_rwsem and do not
+		 * support dirty tracking.
+		 */
+		if (iopt_is_dmabuf(area->pages))
+			return -EINVAL;
+
 		ret = ops->read_and_clear_dirty(domain, iter.cur_iova,
 						last - iter.cur_iova + 1, flags,
 						dirty);
@@ -673,7 +680,7 @@ static int iopt_clear_dirty_data(struct io_pagetable *iopt,
 
 	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
 	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
-		if (!area->pages)
+		if (!area->pages || iopt_is_dmabuf(area->pages))
 			continue;
 
 		ret = ops->read_and_clear_dirty(domain, iopt_area_iova(area),
-- 
2.53.0

