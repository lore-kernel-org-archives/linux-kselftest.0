Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796483778;
	b=EjNcYPBSNsVwlI8zbiarKp1vJv4nTYjRreIDxJOdLSPfDxMijNW6emj8ftauF0ho4m7T
	 GLi5CNWJL1Xx5o+Uk/HcJGlsE0wRUx+DkHsS0F7pGl2FLRYibI8BqYCskpo4UN60BFZZL
	 74QxeVtq9svjduee7z/iQt531MAUJqjaWorq7XxvxIqIASGE7vLYLXOFIKT0lWPvKUSNE
	 Q3MxnPMUmfwbJvhTEjqbxOo/zQI/lRF0/JoFJQNvK62k35MCr7gpI4GKww0zC2BmNDlNi
	 5iPddtkZU1mGEqh2eKCEAVE5QF0SFQpEt8LU/2Qppz0ja+WKYkGHowqMvSlPYfCVxrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796483778;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer;
	bh=lChHTd7jaClHKG6u4ZCqNBnPdzTPxOzl6S2pzzCS1AQ=;
	b=AoB7dJYbjdQTG4RJI7EwhM8I9RHnCGciYCeQEeuYRwqCRljEmTkAarTsAJFcMEBPS6Dk
	 qxSnyjOsUx63MpHqsIozeoJiZ7PdH6dRj4UA6Ry0GnrxI0EysvXJc4/RUWeMxXP+Xl+Cf
	 2iVfSzno5DtDBfAc+dpwOXFvdYAFj4vsOC58UuQ8jrz8xgOKXIS3VekHrgA20xhDkDfVJ
	 M42OuouLvXjXyLPeETkbmLcp+ZWhRaIw7xCYMgtH/uBM1I6EaZ3rg4HVr6MVgRTVtiUDo
	 ASkQUmDWEKKesEP8hKuiG5QKpNpOI2lUQ7fvWntuNrbH7NKBtZjIDAtEZuOJGgIThuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JMAOXWpA;
	arc=none smtp.remote-ip=91.218.175.150
Received: from mta0.migadu.com (out-150.mta0.migadu.com [91.218.175.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BA39606A32F
	for <linux-kselftest@vger.kernel.org>; Sat,  5 Dec 2026 15:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BA39606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JMAOXWpA
X-Envelope-To: linux-kselftest@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=zqjelodzrvDRvU+DLRFHeSBq1EsWJv2prZ5PQrXS5pc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796483775; v=1; x=1797088575;
 b=JMAOXWpAbyc4H5rlwHkRXk2q+KZry9VavrVtVp3/1IMIYtWv8OhQvsWQNMck3rALpO4pD7Uo
 WkfwzBmldxfrY4NKLM9sFcr3aj9hpkPBBeVkmK3JzyXGf/JJvgCabd1O1sxNo3hHm8QKPOxk1WE
 l9w+PRnHuzsl7K04xDOqFmao=
X-Envelope-To: linux-kselftest@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id e726e42cd1ef8c6c;
	Sat, 05 Dec 2026 15:16:15 +0000
X-Mizu-Trace-ID: e726e42cd1ef8c6c
X-Migadu-Flow: FLOW_OUT
From: Qiliang Yuan <qiliang.yuan@linux.dev>
Subject: [PATCH v4 0/3] udmabuf: speed up mmap() of huge page backed
 buffers
Date: Sat, 05 Dec 2026 10:16:06 -0500
Message-Id: <20261205-feat-udmabuf-huge-pfnmap-v4-0-c1e1a1d22e27@linux.dev>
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
X-B4-Tracking: v=1; b=H4sIALYqFGsC/33PSwrCMBAG4KtI1kaSSWxSV95DXKR52IB90DahU
 np304JYBLv8h5lvZibU287bHl0OE+ps9L1v6hT48YB0qeqHxd6kjIBARilQ7KwacDCVKoLDZUg
 Nrasr1WIGZwkCDBHCojTedtb5caVv95RL3w9N91o3RbpUPyj8RyPFBBtdKCllzomG69PXYTwZG
 9GCRthCbAeCBKUTuZOEOs2yX4h9ISA7b0aWIMq51kJx6Ui+heZ5fgMeZjtJUgEAAA==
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
V3 -> V4:
- 2/3: Bound the pre-fault range with PMD_SIZE rather than
  pmd_addr_end(), which doesn't clamp it when the PMD is folded
  (Sashiko review).
- 2/3: Guard the PMD code with CONFIG_ARCH_SUPPORTS_PMD_PFNMAP and use
  linear_page_index() (T.J. Mercier).
- 3/3: Add Reviewed-by (T.J. Mercier).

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

v3: https://lore.kernel.org/r/20261201-feat-udmabuf-huge-pfnmap-v3-0-144cc7a48f09@linux.dev
v2: https://lore.kernel.org/r/20261123-feat-udmabuf-huge-pfnmap-v2-0-3254f801fc36@linux.dev
v1: https://lore.kernel.org/r/20261122-feat-udmabuf-huge-pfnmap-v1-0-dcba888940c2@linux.dev

---
Qiliang Yuan (3):
      dma-buf: align large mappings to PMD boundaries
      udmabuf: map huge page backed ranges with PMDs
      selftests/udmabuf: test mapping a huge page backed udmabuf

 drivers/dma-buf/dma-buf.c                         |   1 +
 drivers/dma-buf/udmabuf.c                         |  71 ++++++++-
 tools/testing/selftests/drivers/dma-buf/udmabuf.c | 171 +++++++++++++++++++++-
 3 files changed, 237 insertions(+), 6 deletions(-)
---
base-commit: 28f286b0dfa9610d4ee2447415e964e8bc603056
change-id: 20261121-feat-udmabuf-huge-pfnmap-3258272d077e

Best regards,
-- 
Qiliang Yuan <qiliang.yuan@linux.dev>

