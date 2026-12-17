Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=113.46.200.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507687;
	b=DeQ8DkNi8n3GocJRn/s3ykT/cTGjyxMkMzcMHxz7kVXkQXuha3ENVvo4+a1B0KOaeYFz
	 Pjp0RlNvMjCiav9qZ3RQ13N8J38CYK5wSMLk+UbrUUkE9EC1amTu2qcDfjsnF+hDv1oHk
	 YBiIMil8R2fGfkGkGfIgTnNxKzFPkDVP/B+bWXije+TN6rtd4nCo7lYAAtiV2XALVz7dB
	 VBnQHljzhIaMjl7fWfyv9qJLP8uB3+622VkErktFzTl1HrhTT5rJbQP1nDACMBhUVWug+
	 SDVsC5oyrsurdLOo/qXmDjbByX2vgiszeLqJL3SD5PFIy9QINIgwq0vdagpxo58QBSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507687;
	h=DMARC-Filter:dkim-signature:Received:Received:Received:From:To:CC:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=;
	b=CIs5DIhSmy05KcT374RN0nW8bBmanXbV5FTgBjuBfui3ZvTadfMk+BZFmCjreP//K6aR
	 OHs4Pvnr7edNkeek/MwW+skC3lRJhlqq9Bd/dHD1k7MRUEX6yMmkmiol38xCpnyiC0KfI
	 y/HJ9WDuaEDpQmZtq1rpiwfv9OxpNP4AYIy6TOzMmsagxql7s8vr9etiF5P2xQih8giV4
	 sV5uJRSK1aNXahXJiCq0/ZB58ATnHo6BIXWtuqP4X65iP6KdtcOaB3yFmALjI5zGe0Qna
	 wiMcoCZEXrJL1jC1nGjS9tcwANxawkyXVV5oIGRNwJGNyCZLrU+6uazaDUJEj8XZRpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=huawei.com;
	spf=pass smtp.mailfrom=huawei.com;
	dkim=pass header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=u08d6oLG;
	arc=none smtp.remote-ip=113.46.200.216
Received: from canpmsgout01.his.huawei.com (canpmsgout01.his.huawei.com [113.46.200.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9429D606A32E;
	Thu, 17 Dec 2026 11:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9429D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=huawei.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huawei.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=huawei.com header.i=@huawei.com header.a=rsa-sha256 header.s=dkim header.b=u08d6oLG
dkim-signature: v=1; a=rsa-sha256; d=huawei.com; s=dkim;
	c=relaxed/relaxed; q=dns/txt;
	h=From;
	bh=ivmYuf9YJbSSg8UdYX8h3WpHn9TAcywxSFKrXMjaItU=;
	b=u08d6oLGFF3vqWvRFcQgcQRQZmk9iuHQKd4YhBzPwNeNQoy83Uh3IHBqIm0Q7s4fFPfEeHQ0d
	64/Lf+u4g5gJqACzJjq4sTGXB/uXZ27ZJ2hSTP5szvP7uWRCB0k4obqkEMiyZ9apYFPwYcyvbNm
	Kp7BtxOgRQbWFp4QdnioemM=
Received: from mail.maildlp.com (unknown [172.19.162.197])
	by canpmsgout01.his.huawei.com (SkyGuard) with ESMTPS id 4jqpjk6wzlz1T4Fl;
	Thu, 17 Dec 2026 19:39:54 +0800 (CST)
Received: from kwepemo200009.china.huawei.com (unknown [7.202.195.26])
	by mail.maildlp.com (Postfix) with ESMTPS id 60D5140579;
	Thu, 17 Dec 2026 19:41:16 +0800 (CST)
Received: from localhost.localdomain (10.50.159.234) by
 kwepemo200009.china.huawei.com (7.202.195.26) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.56; Thu, 17 Dec 2026 19:41:13 +0800
From: Long Wei <longwei27@huawei.com>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
CC: Baolin Wang <baolin.wang@linux.alibaba.com>, Andrew Morton
	<akpm@linux-foundation.org>, Shuah Khan <shuah@kernel.org>,
	<linux-mm@kvack.org>, <kexec@lists.infradead.org>,
	<linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
	<hewenliang4@huawei.com>, Long Wei <longwei27@huawei.com>
Subject: [PATCH v3 0/2] mm: memfd_luo: reject seal additions while the memfd is preserved
Date: Thu, 17 Dec 2026 19:38:18 +0800
Message-ID: <20261217113820.220143-1-longwei27@huawei.com>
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
X-ClientProxiedBy: kwepems200002.china.huawei.com (7.221.188.68) To
 kwepemo200009.china.huawei.com (7.202.195.26)

v2 tried to paper over the loss by resampling the seals at freeze time.
Following Pasha's suggestion, v3 drops that approach and instead makes
the preserved state consistent: memfd_add_seals() now rejects seal
additions with -EBUSY whenever the shmem mapping is frozen, the same
mechanism that already rejects ftruncate, fallocate and past-EOF writes
while a memfd is preserved.

The interval matches the existing restrictions: from preserve() until
unpreserve(), and after retrieve() until finish(). In-range content
writes remain allowed: the folios are preserved in place, so writes to
them carry over naturally up to the kexec.

Patch 2 replaces the v2 kexec round-trip selftest binary with a
non-kexec case in liveupdate.c, per Pasha's suggestion: while a memfd
is preserved F_ADD_SEALS must fail with -EBUSY, and sealing must work
again once the session is closed and the memfd unpreserved.

This applies on the current next branch of liveupdate.git, at
commit 175f2dcb87f9 ("Merge branch 'luo-internal-api' into next").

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

 include/linux/shmem_fs.h                      |  6 +++
 mm/memfd.c                                    | 13 +++++++
 mm/memfd_luo.c                                |  5 +--
 .../testing/selftests/liveupdate/liveupdate.c | 38 +++++++++++++++++++
 4 files changed, 58 insertions(+), 4 deletions(-)

-- 
2.43.0

