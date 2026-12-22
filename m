Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797915140;
	b=myfxSYcPFELEu0C9wfe5QGM2rNqXRbl2GhM+0iqR02cc8tEtx86VRdUSbqEfh4LHugop
	 cL1u1mBjca7GPNuy4V5lT08lt+GUNaJ6bqS8JGGpNPockm/BSpzNqM5OntC8sWyw1sf8w
	 ARcLArXtSfXmQXU46ZsP8r6VkqXAk+OF0PWZwDdlLYJCqFwuMjeCqcVbCZPo8p2TQkO1q
	 2lWfe8iQ9ctLSPT8r+EWRafNZFH3wuiIlbo9dGEhqQ7gwM//5S5gfrV4RWcUGiFjBhVZ3
	 0kKfveOZd3nQcF3PSti7ZPsEWyjXTkdkqKAvTOBVcu1cGIR6hIrUQPyXcqxdQwyCEIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797915140;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=;
	b=3/OjC3CUw3Ckej4dk5dExj5fqUMoSc4KwGo/tIjKU/Dqz6Kynka2Gi5nzwi7A+t5Wye+
	 vL//Mxw4wzmsvduUiI3EHTzUz/sliWIu9siQEFI2PNeYv8oUqw+JEL9HXADfrOmOhwd3c
	 PBlFgd9NKLPnQIQBSUPSLq5LmHW10gy+x5CzdgDGnQltSmvLotaU+XjXL10ohjFEK0w7W
	 jsJoBQZN41pCqI3gKQ5rg2Z2dcKxqL+0zFLDOypylIyiJ2Ytv7Nvo/N7pvvaSjQdPZhRB
	 1tYWoPt7HaEwEOHRsgrh+YjZwl7X96iR/OlLoNdVYfUS0hh8jYISJWfQeLEHtqiJ60Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qwH5swjE;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44154606A682;
	Tue, 22 Dec 2026 04:52:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44154606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=qwH5swjE
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=WHL8chAmNMenLga/cic9B1jdvODBfBwxNKuuZKKUKUo=;
	b=qwH5swjE0IT8vbjULCvlM0oJuIr3A+cXoOY5PqfDJWFZDAVhn1EV6AdFXSTU4chmmAsgoqra4
	RuDw6UUoBpZ1d4wrdT58bMxr4n3u3NzaTM40lgCVeBp0OLgRvhJREuTFOpo1Gh6btuX+25XB24E
	pkB5Eu5qiDoDvJamIolqGMw=
Received: from mail.maildlp.com (unknown [172.19.163.104])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jtjPL6GFdz1T4Fx;
	Tue, 22 Dec 2026 12:50:46 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 10F464057F;
	Tue, 22 Dec 2026 12:52:15 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Tue, 22 Dec 2026 12:52:14 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v5 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Tue, 22 Dec 2026 12:50:03 +0800
Message-ID: <20261222045005.1049317-1-longwei27@huawei.com>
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
X-ClientProxiedBy: kwepems500001.china.huawei.com (7.221.188.70) To
 kwepemo200009.china.huawei.com (7.202.195.26)

memfd_add_seals() now rejects seal additions with -EBUSY whenever the
shmem mapping is frozen and the call would add new seal bits, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish().  Seals that are
already present stay addable as a no-op; in-range content writes remain
allowed too, as the folios are preserved in place, so writes to them
carry over naturally up to the kexec.

Patch 2 adds a non-kexec case to liveupdate.c: while a memfd is
preserved, adding a new seal must fail with -EBUSY, re-adding an
existing seal must succeed, a memfd that already has F_SEAL_SEAL must
fail with -EPERM, and sealing must work again once the session is closed
and the memfd unpreserved.

This series applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

Changes in v5:
- Trim both commit messages per Pasha's review and collect his
  Reviewed-by.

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

