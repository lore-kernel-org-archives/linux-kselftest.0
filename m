Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.117.225.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013212;
	b=0mWGfcREcjMkucNpqq6eYWYo0ujupZYMnimnTZApdA50dhUVy04vFxZNazsLUv9VYjpB
	 +ZU7Xoy2kXVW/1jbY+94XTJzWo0WNBy1T/qxNtptB6bOQl5z8aSHIpbNa4ajgxkUTUlVP
	 5Dmbf1yx9UYuXDipGIfmjoMqFcGwz0o07W+blCNrvg2V2slL6SIyzMy57A6XApt3DUQ28
	 AVI5YhyxeaCK7a7YYiizXMfX6fsE7AYC7mMVlGjdLvFlRFMyjW4Zn8oEztb8BLYQcGrX1
	 Ywq8kZHTDU+T1ms0kmvxWcqZoqqpLy4tyEc0eg63e2qABzhwTFrdI1hcom/V40MJN/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013212;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fp84XXaUdH/4Ocl5z/iwRv8/YXfKBIkCOoMTi8tforU=;
	b=yW54fPbOimd8L71Jqg41lDo3VU5ynrI6zQJSf0BvmSHXvieXMVAH7FigpT+q2lOUB2um
	 I02/Ke9z8Shuw8M60xrjGd+ZYH6KFsuA9LBi1AO/ATeudRwJwXtmrzkHNkV/m87776hSn
	 XMhe7nRssfUehmL7nGyCm6+P2RPoIbHI33yYOv6gdcyXvC8pDsuVI0EYbO4aeH6HcxDek
	 K+1oFgSa55USTAMpSJ/itHkkiGP9AQdGAdblnlJaDSu0iJhJOzu5nb2uUx9p5t2QeE0of
	 97Msv7btAdCS5kWfgwXADunVof8sB6NG/5aScyG5a0qYEwZoNKe6k1sT/Zq6qVzxewg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=virtuozzo.com;
	spf=pass smtp.mailfrom=virtuozzo.com;
	dkim=pass header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=AXAQm8zY;
	arc=none smtp.remote-ip=130.117.225.111
Received: from relay.virtuozzo.com (relay.virtuozzo.com [130.117.225.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BBDB606A32D;
	Fri, 11 Dec 2026 18:20:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BBDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=virtuozzo.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=virtuozzo.com header.i=@virtuozzo.com header.a=rsa-sha256 header.s=relay header.b=AXAQm8zY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=virtuozzo.com; s=relay; h=Message-Id:Content-Type:MIME-Version:Subject:Date
	:From; bh=fp84XXaUdH/4Ocl5z/iwRv8/YXfKBIkCOoMTi8tforU=; b=AXAQm8zYZCBfLuhf7Ae
	0Ww7PdHqT17AZQJe8Heu0eoGyOa1CODHUX05kDmcXZHcc7XyAIg6jrjduC55ouYXANAwDNJ9+66cH
	opb9ifREMuHHUmm/6in7ewWcohUO0rrXKkP7+jOpoQxFrxoQrLij1x4lSF8aMJBu8RAqxa13c+KcP
	75+0vPHcZoSWN/njGSr0hvmNN0Hc2Hi0/jiOibZmFmTsz28+Dz/U/tY4iRydCXfNEJ/zqOb+2abWq
	2hIgqGLgTR4aY3r6BcW432vdi3NvYnKn9AfREavZgK15YqLyiGKIkWBt6jX6oKwPqBPJJEOUIFUBx
	wdhKivVf57ADd1g==;
Received: from ch-demo-asa.virtuozzo.com ([130.117.225.8] helo=f0.sw.ru)
	by relay.virtuozzo.com with esmtp (Exim 4.96)
	(envelope-from <khorenko@virtuozzo.com>)
	id 1xc5DC-003BzS-22;
	Fri, 11 Dec 2026 19:19:50 +0100
From: Konstantin Khorenko <khorenko@virtuozzo.com>
Date: Fri, 11 Dec 2026 19:19:51 +0100
Subject: [PATCH] selftests/mm: test that fork copies PMD-mapped shmem THPs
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
Message-Id: <20261211-vstor-150143-fork_file_thp-selftest-v1-1-ece253732ea3@virtuozzo.com>
X-B4-Tracking: v=1; b=H4sIAMY+HGsC/yXNTQ6CMBBA4auQWTtJp0CjXsUQws9URgklnUpMC
 He36vLbvLeDchRWuBY7RN5EJSwZdCpgmLrlzihjNlhjHVki3DSFiFQbqkr0IT5bLzO3aVpRefa
 JNSGdnR1N5+rSXCCX1she3r/LrflbX/2Dh/RNw3F8AMdxSbCHAAAA
X-Change-ID: 20261211-vstor-150143-fork_file_thp-selftest-1862d0a65309
To: Andrew Morton <akpm@linux-foundation.org>, 
 "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>, 
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>, 
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>, 
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, Shuah Khan <shuah@kernel.org>, 
 linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, Konstantin Khorenko <khorenko@virtuozzo.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5717;
 i=khorenko@virtuozzo.com; h=from:subject:message-id;
 bh=vw7npj5kE7SADB2ZXmboTII/sa3iqUJ3NbE5cL8O3vY=;
 b=owEBbQKS/ZANAwAKAVGWCkf5YVwqAcsmYgBrHD7J0uGoG29OLFSBUyGuth0MAdM8EE25M3XE4
 9Q/Lr7HLJmJAjMEAAEKAB0WIQRWD23IPcXT0GO9CCxRlgpH+WFcKgUCaxw+yQAKCRBRlgpH+WFc
 KqJJD/93k9ceHeudZ6x9sfbbz+ibThSDAHtAIPqmzjxNv3HRGLzc6gJCAtGGpLzmAAAih4hD+/G
 QbOr2CbAsIFTMH6fouz9Vrwrh7apQ9iIZ6D7rMD/l8Kc7Gt8voqwI9IMX584oXiCAWQeYRl0k6Q
 Rqz5X2p/rAE73y8VJ7IltCb9NP53B6CYdiir5VSLT2XGpZZ0D8fwE0V+nBgJOm81CJyBVXx7HS7
 AZYTQ3sk/EsOuEGTMZzVZcA83e8HzS35PxkOUAOqrJaUHdXDcJJPg0fdyKjDhs+pDSTRXGA9JC6
 w9xxbpjwm10DIn3Y81P+9c44I3rcu4KJ8eqqTKGG3SORC8L51EzFrldZV21Ru+n8SePLd91m5nI
 pg2kAOcPYIP+UPultfZvMyRGUPVa5Y3D4v4HVYwiSgjgLLYcTUwT3u+AnpOKvq22LfIZMNQttV5
 tAy8KqtkVvSL1YaZ8rpas5K3WZ7084ehKEuImpuvlMOB4jbUyyHOPL7CA02ATIureM+5X6i+Y9q
 LDsq45+KH/Agvh7P6k9os0rm6GPZC8TBbL5voqxdNjO/X/ONHCyVUJngNdEky17+HIy6XT6wE0h
 UxYCd1YAjfO1d4iMc8gcjYyi56t0bpo2ZQlMsxhwbwwmktKTTSnpHe5YOuuf68azB7EYFMLXKeo
 RlayujazDgAz64A==
X-Developer-Key: i=khorenko@virtuozzo.com; a=openpgp;
 fpr=560F6DC83DC5D3D063BD082C51960A47F9615C2A

fork now copies a PMD that maps a file THP the way it copies a PTE,
instead of leaving the child to fault it in again.

Map a shmem file privately from a tmpfs mounted with huge=always, and
let the child check with check_huge_file() that it has the PMD. Before
the fork the test writes to the last page of the mapping: the CoW gives
the VMA an anon_vma, without which fork does not copy its page tables.

Reclaim or migration can take the PMD from both processes before the
child looks. So a child without the PMD fails the test only when the
parent still has its own.

The tmpfs is mounted in a private mount namespace, so the test leaves
the THP settings and the host's mounts alone.

Signed-off-by: Konstantin Khorenko <khorenko@virtuozzo.com>
---
This replaces patch 4/4 of v6, which was not taken; patches 1-3 are in
mm/core thp-7.5.misc. The test is rewritten as David asked: the
kselftest harness, check_huge_file() in the child, no accounting check
of ShmemPmdMapped, no guard region and no boolean variants.

It is based on mm-new, which has pmd_psize(). It fails on mm-new until
"mm/huge_memory: copy file THPs at fork like copy_present_ptes() does"
from mm/core arrives there; with it the test passes.

Link to v6: https://patch.msgid.link/20261119-b4-prep-vstor-149847-copy_huge_pmd-recheck-special-pmd-v6-0-efa7817a2bb3@virtuozzo.com
---
 MAINTAINERS                                |  1 +
 tools/testing/selftests/mm/Makefile        |  1 +
 tools/testing/selftests/mm/fork_file_thp.c | 81 ++++++++++++++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh  |  2 +
 4 files changed, 85 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 87fd8c40cad4f..75aff6aa3475e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17939,6 +17939,7 @@ F:	mm/huge_memory.c
 F:	mm/khugepaged.c
 F:	mm/mm_slot.h
 F:	tools/mm/thpmaps
+F:	tools/testing/selftests/mm/fork_file_thp.c
 F:	tools/testing/selftests/mm/khugepaged.c
 F:	tools/testing/selftests/mm/split_huge_page_test.c
 F:	tools/testing/selftests/mm/transhuge-stress.c
diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47dec..9d720dde9bf57 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -109,6 +109,7 @@ TEST_GEN_FILES += folio_split_race_test
 TEST_GEN_FILES += folio_order_check
 TEST_GEN_FILES += khugepaged_sync_check
 TEST_GEN_FILES += khugepaged_race
+TEST_GEN_FILES += fork_file_thp
 TEST_GEN_FILES += soft-dirty
 
 ifeq ($(ARCH),x86_64)
diff --git a/tools/testing/selftests/mm/fork_file_thp.c b/tools/testing/selftests/mm/fork_file_thp.c
new file mode 100644
index 0000000000000..3ea309c66ad1a
--- /dev/null
+++ b/tools/testing/selftests/mm/fork_file_thp.c
@@ -0,0 +1,81 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * fork() must copy the PMDs that map file THPs in a VMA whose page tables it
+ * copies, so that the child finds them mapped without faulting.
+ */
+#define _GNU_SOURCE
+#include <fcntl.h>
+#include <sched.h>
+#include <stdlib.h>
+#include <unistd.h>
+#include <sys/mman.h>
+#include <sys/mount.h>
+#include <sys/wait.h>
+
+#include "kselftest_harness.h"
+#include "vm_util.h"
+
+FIXTURE(fork_file_thp)
+{
+	size_t pmdsize;
+	size_t size;
+	char *mem;
+};
+
+FIXTURE_SETUP(fork_file_thp)
+{
+	int fd;
+
+	self->pmdsize = pmd_psize();
+	if (!self->pmdsize)
+		SKIP(return, "Transparent Hugepages not available\n");
+	self->size = 2 * self->pmdsize;
+
+	/* A private tmpfs leaves the host's THP settings and mounts alone. */
+	if (unshare(CLONE_NEWNS) ||
+	    mount(NULL, "/", NULL, MS_REC | MS_PRIVATE, NULL) ||
+	    mount("tmpfs", "/tmp", "tmpfs", 0, "huge=always"))
+		SKIP(return, "Cannot mount tmpfs with huge=always\n");
+
+	fd = open("/tmp/fork_file_thp", O_RDWR | O_CREAT | O_EXCL, 0600);
+	ASSERT_GE(fd, 0);
+	ASSERT_EQ(ftruncate(fd, self->size), 0);
+	self->mem = mmap(NULL, self->size, PROT_READ | PROT_WRITE, MAP_PRIVATE,
+			 fd, 0);
+	ASSERT_NE(self->mem, MAP_FAILED);
+	close(fd);
+
+	FORCE_READ(self->mem[0]);
+	/* The CoW gives the VMA an anon_vma, so fork copies its page tables. */
+	self->mem[self->size - 1] = 1;
+
+	if (!check_huge_file(self->mem, self->pmdsize, 1, self->pmdsize))
+		SKIP(return, "No PMD-mapped THP\n");
+}
+
+FIXTURE_TEARDOWN(fork_file_thp)
+{
+	munmap(self->mem, self->size);
+}
+
+TEST_F(fork_file_thp, child_has_pmd)
+{
+	int status;
+	pid_t pid;
+
+	pid = fork();
+	ASSERT_GE(pid, 0);
+	if (!pid)
+		_exit(!check_huge_file(self->mem, self->pmdsize, 1,
+				       self->pmdsize));
+
+	ASSERT_EQ(waitpid(pid, &status, 0), pid);
+	ASSERT_TRUE(WIFEXITED(status));
+	/* Reclaim or migration may have taken the PMD from both processes. */
+	if (WEXITSTATUS(status) &&
+	    !check_huge_file(self->mem, self->pmdsize, 1, self->pmdsize))
+		SKIP(return, "PMD lost while the test ran\n");
+	ASSERT_EQ(WEXITSTATUS(status), 0);
+}
+
+TEST_HARNESS_MAIN
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b3266..979d776aafed8 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -406,6 +406,8 @@ CATEGORY="thp" run_test ./khugepaged_sync_check
 
 CATEGORY="thp" run_test ./khugepaged_race
 
+CATEGORY="thp" run_test ./fork_file_thp
+
 CATEGORY="thp" run_test ./khugepaged
 
 CATEGORY="thp" run_test ./khugepaged -s 2

---
base-commit: 4c0a6ba4032362f1949e83fdf882d2d288379080
change-id: 20261211-vstor-150143-fork_file_thp-selftest-1862d0a65309

Best regards,
--  
Konstantin Khorenko,
Virtuozzo Linux Kernel Team

