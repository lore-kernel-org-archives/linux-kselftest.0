Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.213
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145396;
	b=bS6a1/bVSj+ITGJNh3Rq+xzg9/F8RWfbsbk2tIHlVJH78Ffc+zDY9hnEkcv1MH836pyS
	 VLVFv9onjErbA6GpSXaNe5qlRYs68N9kN80S4U0HUtnVwB/uQG0QekueChrp8/+4siuc1
	 DhPAW9Ji9U6lq/MQ+jxXxgLm3Nu/bYcOdfHIQu+Re3HAVxTbPbQQTbnPxmEWVD6QgnAZL
	 JBzmGLK196LAAVcwafcBMzwY0bUXVsekUWNyNhJUcrmJ1L5LDIWyTU0+vIB3/PYSjjISz
	 MxH0bgkXhYFSrcMn4PYzVt9sl/+FNqSknZKrdArY6rvq1ugbAYhhKJ0yFltWapQY57A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=eSeICIpg2BL8dRciZJev7wQhaHNo8MKicVB0P6zMCVY=;
	b=R2mHRcWewpF+PB9cbLufDO+ZXCpUZWOLBxjCER9ncZ4hduCw0VorCaCr1esBSt/N+HHm
	 2B8FJLxeYck5ESozdzkRJ2vc4ONQhg7E0cu4HYhPHX8Q2K5d2lTo27kMfbVls7qS7mFJg
	 HTX+sljIBtJJL9moBdOZiZzF2fvS3aQbtzs+RmQZ4YhkffM18dSWPNQRXvA2vSKoG3ycq
	 2G9vF25oeC5/1Dkj/XSI/3Q0zd01IBv+SLpW4H7yZdPOAQ/6zdRTAOyhKyEY7nzCSqd7q
	 /VNgq4Ri0WG8WWwV0rR0nJBROA+c05/5cJacHcPhy0Ps1n6pJL8zsI7JJxM9I7cBYIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="j/Kd5XJP";
	arc=none smtp.remote-ip=91.218.175.213
Received: from mta0.migadu.com (out-213.mta0.migadu.com [91.218.175.213])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1ECF606A336
	for <linux-kselftest@vger.kernel.org>; Tue,  1 Dec 2026 17:16:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1ECF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=j/Kd5XJP
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=+DI+JNkd4/VZKMQrOb89NaEw0OBjyKfbKLkPzFFhco0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796145392; v=1; x=1796750192;
 b=j/Kd5XJPIFUs7HkS/UEynatVrnuqLOx+5dTP1aX9+105HaMj4O7BOlgk3jfVXlBHS5m3b036
 wo0HkbAhyaR8qYByasHKluH51qm81UZuYRyek13Vre8pB9g66COSNElSXsSwpoohtCZisthk/oi
 qQDS3lHNyW3YOsPft0naOl0M=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 219b377793ebaf82;
	Tue, 01 Dec 2026 17:16:32 +0000
X-Mizu-Trace-ID: 219b377793ebaf82
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v3 0/3] udmabuf: speed up mmap() of huge page backed
 buffers
Date: Tue, 01 Dec 2026 12:16:19 -0500
Message-Id: <20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOMAD2sC/33OQQ6DIBAF0KsY1qWBwSrtqvdoukAYKkmrBoTYG
 O9eNGnipl3+yfw3M5OA3mEgl2ImHpMLru9yEIeC6FZ1D6TO5EyAQcU5cGpRjTSal2qipW3MC4P
 tXmqgAk4SajCsrpHk+uDRummjb/ecWxfG3r+3S4mv0y8Kv9HEKaNGN0pKeS6ZhuvTdXE6GkxkR
 RPsIfEHggzlF0srGbdaVHtoWZYPmdYQpwkBAAA=
To: Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, Shuah Khan <shuah@kernel.org>
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 "T.J. Mercier" <tjmercier@google.com>, Philip Yang <Philip.Yang@amd.com>, 
 linux-media@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Qiliang Yuan <qiliang.yuan@linux.dev>, 
 Natalie Vock <nat@pixelcluster.dev>
X-Mailer: b4 0.13.0

QEMU and crosvm export virtio-gpu blob resources from guest memory as
udmabufs, which the host renderer and display mmap(). The guest memory is
often backed by 2 MiB huge pages, yet udmabuf maps it 4 KiB at a time:
mapping and touching a 4 GiB buffer inserts a million PTEs and takes over
200 ms.

Patch 1 has mmap() of a dma-buf align large mappings to PMD boundaries,
which any exporter mapping contiguous memory with PMDs needs, such as the
proposed VFIO dma-buf mmap() [1]. Patch 2 maps the huge page backed
ranges of a udmabuf with PMDs, which cuts the time to map and touch it
by 93% for hugetlb and shmem THP backed buffers and adds under 1 ms
per GiB for 4 KiB backed ones. It depends on Lorenzo's series in mm/core
[2]. Patch 3 adds selftests.

[1] https://lore.kernel.org/r/20260527102319.100128-1-mattev@meta.com
[2] https://lore.kernel.org/r/20261117-huge-pfnmap-fault-races-v2-0-276007e73bcb@kernel.org

Signed-off-by: Qiliang Yuan <qiliang.yuan@linux.dev>
---
V2 -> V3:
- 1/3: Add Reviewed-by (T.J. Mercier).
- 2/3: Pre-fault only the PMD-sized range of the fault in all cases and
  drop the THP check before it (T.J. Mercier).
- 2/3: Say in the commit message that it depends on Lorenzo's series and
  that 4 KiB backed buffers now take a fault per PMD-sized range, with
  numbers for them under PR_SET_THP_DISABLE (T.J. Mercier).
- 2/3: Comment that the THP sysfs settings don't apply to the mapping
  (T.J. Mercier).
- 3/3: Size the buffer from hpage_pmd_size and Hugepagesize, use 8 huge
  pages, and test a buffer at a one page offset and a fault next to a
  PMD after THP was disabled (T.J. Mercier).

V1 -> V2:
- 1/3: Add Reviewed-by (Christian König).
- 2/3: Pre-fault only the faulting PMD range when the VMA can't have
  PMDs, so that disabling THP after a PMD was mapped no longer has
  vmf_insert_pfn() walk into that PMD (Sashiko review).
- 3/3: Give each huge page its own data pattern, skip the alignment
  check for 32-bit tasks and read the inherited mapping in the forked
  child (Sashiko review).

v2: https://lore.kernel.org/r/20261123-feat-udmabuf-huge-pfnmap-v2-0-3254f801fc36@linux.dev
v1: https://lore.kernel.org/r/20261122-feat-udmabuf-huge-pfnmap-v1-0-dcba888940c2@linux.dev

---
Qiliang Yuan (3):
      dma-buf: align large mappings to PMD boundaries
      udmabuf: map huge page backed ranges with PMDs
      selftests/udmabuf: test mapping a huge page backed udmabuf

 drivers/dma-buf/dma-buf.c                         |   1 +
 drivers/dma-buf/udmabuf.c                         |  73 ++++++++-
 tools/testing/selftests/drivers/dma-buf/udmabuf.c | 171 +++++++++++++++++++++-
 3 files changed, 239 insertions(+), 6 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261121-feat-udmabuf-huge-pfnmap-3258272d077e

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

