Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.217
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797677032;
	b=Oz/OQywAQuKUATFMMvj5AyJVRsjCXpGgefc3vXHUTDrpcve7xcdsO8AaAQi/iecvV8li
	 ZnMuuZUVG094RXCutZVFOx/6PfCY126p5UF06xcQavZ2GiVkkYqttJVr9c+VmmAQPAajt
	 rudsUgDx9zhvhUCq6qpg0GPyMR7XNEXCADCEHqZf7ukAQw4Bg6SVrQBNZJ3Qf6UfXlGwW
	 sapg81ALY5lFIhO80CN9AdtfEk5H9Bk2NyNHEifZF/qQitqRn4X7l3dO9jPjC+rUSPS5K
	 ukH9zfAG00VCsRLmntqMGmE91LibGGe8ExHkfJGlDCo4gwvPr28DyQh2lZzggB16xig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677032;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=QoE/vZk34DItOCmuWAH9FCiGT5C0dDbKrzh7hPsZU8E=;
	b=S10GXpAJQ1rCP7cINMqJGLd8EmZjktdEW/GyrdPbtdHpLBMy4voGMBzG4tko/UaNiLoW
	 NbvP/Zhp1P8MUtHsqQIB/XJjek5hT/gwgfNeSpJtZqtRDiTNZJ6+Idok01kDzXJ1y/oid
	 FCPCrvbSZ5jKdA71EmVVDOBfdEiEp9HpTyHBYHfG2cOULXFK2BphVodZJEKJctZ/Vsrj7
	 pOD7duNNtzV2sRCNkN4Sx7gtFV++DOsA3K4mjBDAEZZICflDFEfNRLVgV++3dIIN/qwZO
	 xkxxXS0CqAjRuSxPdKkZYAFKIQ1ZYOIgGXZhlChIkCluRczZgPo/DxnoLw1zMhy9iuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1kZmfrmZ;
	arc=none smtp.remote-ip=113.46.200.217
Received: from canpmsgout02.his.huawei.com (canpmsgout02.his.huawei.com [113.46.200.217])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7396C606A337;
	Sat, 19 Dec 2026 10:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7396C606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=1kZmfrmZ
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=QoE/vZk34DItOCmuWAH9FCiGT5C0dDbKrzh7hPsZU8E=;
	b=1kZmfrmZhB5UaMuMNBk3bW2+r296aYRcINrUjPv+ub49Uwy3AWXWjOoNhqRvARSLz2Gxf5S/r
	TlMKGh3KEo2WJbclZgMxLQBm3Ry629qxx+p3TUTT9smw4CDQORZrBSH9J++155hrtM9dt7YOsTJ
	39zbm8EHXh/yWzGs0MnX+oI=
Received: from mail.maildlp.com (unknown [172.19.162.140])
	by canpmsgout02.his.huawei.com (SkyGuard) with ESMTPS id 4js1Kn66qDzcb16;
	Sat, 19 Dec 2026 18:41:49 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id BAFA6203C1;
	Sat, 19 Dec 2026 18:43:39 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Sat, 19 Dec 2026 18:43:31 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v4 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Sat, 19 Dec 2026 18:40:37 +0800
Message-ID: <20261219104039.40070-1-longwei27@huawei.com>
X-Mailer: git-send-email 2.43.0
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
Content-Type: text/plain
X-ClientProxiedBy: kwepems200001.china.huawei.com (7.221.188.67) To
 kwepemo200009.china.huawei.com (7.202.195.26)

v2 tried to paper over the loss by resampling the seals at freeze time.
Following Pasha's suggestion, the fix drops that approach and instead
makes the preserved state consistent: memfd_add_seals() now rejects seal
additions with -EBUSY whenever the shmem mapping is frozen and the call
would add new seal bits, the same mechanism that already rejects
ftruncate, fallocate and past-EOF writes while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish().  Seals that are
already present stay addable as a no-op; in-range content writes remain
allowed too, as the folios are preserved in place, so writes to them
carry over naturally up to the kexec.

Patch 2 replaces the v2 kexec round-trip selftest binary with a
non-kexec case in liveupdate.c, per Pasha's suggestion: while a memfd is
preserved, adding a new seal must fail with -EBUSY, re-adding an
existing seal must succeed, a memfd that already has F_SEAL_SEAL must
fail with -EPERM, and sealing must work again once the session is closed
and the memfd unpreserved.

This series applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v4:
- Only reject seal additions that would add new seal bits: re-adding
  a seal the memfd already has stays a successful no-op, consistent
  with memfd_add_seals()'s idempotency and with shmem_setattr(),
  which allows the same-size no-op truncate while the mapping is
  frozen.
- Reject in the right order: the permanent F_SEAL_SEAL -EPERM takes
  precedence over the temporary frozen -EBUSY.
- Extend the selftest to cover the idempotent no-op and the
  F_SEAL_SEAL precedence.

Changes in v3:
- Rework the fix per Pasha's direction: reject seal additions in
  memfd_add_seals() via the shmem frozen flag instead of resampling
  the seals at freeze time. The -EBUSY errno keeps the condition
  reversible, as it goes away when the live update completes, is
  cancelled, or the session finishes (Pasha Tatashin).
- Drop the kexec round-trip selftest binary and the syscall fallback
  macros Mike reviewed; add a non-kexec case directly to the
  liveupdate.c test suite, built on the existing liveupdate test
  framework and helpers (Pasha Tatashin, Mike Rapoport).

Changes in v2:
- Add an __NR_fcntl64 fallback to LUO_FCNTL_NR in the selftest so it also
  builds on 32-bit architectures using the generic syscall table (riscv32,
  csky, nios2), where __NR_fcntl does not exist.


Long Wei (2):
  mm/memfd: reject seal additions while the mapping is frozen
  selftests/liveupdate: verify seals cannot be added while preserved

 include/linux/shmem_fs.h                      |  6 ++
 mm/memfd.c                                    | 13 ++++
 mm/memfd_luo.c                                |  5 +-
 .../testing/selftests/liveupdate/liveupdate.c | 62 +++++++++++++++++++
 4 files changed, 82 insertions(+), 4 deletions(-)

-- 
2.43.0

