Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950259;
	b=hvbWPR7UrlTcWzHKYJj0miB5webHva4r7r2j4kakhyRMr2KcAP8oSTW6etkg/kp9zPvQ
	 M4mKrs3NE3iJWHtSUlZmFt3E1p1N6BRXTTy4oS8CM6AW+3XZqD+4j/fqp1emKsRU0efQ0
	 KMxYKl7xrW49Qn51yRxrc6ecxqrLAnkPUd3NbmgadCpPz1Rl1ioFvS2IM6xN6XGviiMAe
	 cK+XieC3FyVMvG8mhQDO5+REnz6aNLXSILLJUQ7fMCY6imRSpixLIuG9vkmfy4XrJEcdb
	 O8kWWrXfd4fta6q4HiTiLBQMRG2gyF3eikBAJzirB/VCXDviPT1vdUww7SKPiAUT5+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
	b=VospJI27cFLM/kRSUDWllCp2hAPbmWulruZlxbF95+PmY5ZHuTBoNCCX1g+nd3ACocV3
	 4sjBQsJsqeSH1uFEL9fkC0p75vuiOV9BJrVsYU0yUXHgJi8skzRMZiz0F+sQB3SECMD5w
	 uG/mR6fGQatpGrzRmRS5x9a9h/QYd2ToYlF9jsGyvq3DoKDcw3GUWtMIiZddoJFz57Ba8
	 qQsqsDJZBZy3F0l0GFlOWzo7FGk2XXIQynLV6P7XR9FllwKIiIBjaphgHFwE69y2L6fxU
	 my7Nap6Ipx+rgS5im0dQn/9WcSfWhqeI4KXOKYpZNLKTV9ICWYWgTwgqdqF7moVCBmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UpDiRX/5";
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41A7D606A333
	for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 14:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41A7D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UpDiRX/5
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-38aa42d64daso1475107eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 06:37:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797950258; x=1798555058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=UpDiRX/5apf3CQ8p/f38qR+xLHuLVtlQkGkKiz5Hl9TFQEeIZDngmh4yU7RYmuYzCs
         6mwRiJCjqC3TAfrhItCjrW41oGGssTkClD4pFPnumHxIn9oVdN8mx/mU1V1AcBw/RbB9
         8xUDkH6v/lSGEjmMzufYgENK6uINad5ERAByegKqUvE3x4Qc2AuoQlNVv+ROzkwDmSeu
         RyFXuwVXnGse+nnyHIeXHqBEjuP6czxXmpltM6mjGcfg8NXsp+6l/bHVZUFis3DcnSKv
         F5P8AbmzUFScI4ExKGTW+aWLGtNpP9GQ9SHP2Ob10lvzENIrN/smGiKzryOLCNxWxVAz
         0DwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950258; x=1798555058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I5le9HWAWLkZKDIzCLBHBOxN+F74Zoex4owPx0y++C8=;
        b=q+hDQRNayWY8jD3X2kPaHvvVhPuvqaZgxsZyMuy6oyFYlu/za22jGkM3haoPKzAdTs
         hCo5fEIGPPrydSJTpvf3FBzY0a9SR1btLOwOgunlK4iFwUyUAixl8GLbuVV6zzWWIqZp
         EDceMxrJ2Qbh+pcK4mIg1ZSeAxOr+7GXPF5iiROEY44AKiudGJ2UosCX8DnMeRJ1y6Y+
         TiZbe+CfbEVyFYThYc1adiaQPpidoUc3YMX4g/yhyJowPX+ziEPC/GQPEAtJXrh8QMqQ
         4nFwcgzcytW339bAq1tliZ+ICQleljgnKS7ziBWK8j3qSJSfjRpl98Tn79fh5OfGWI5/
         K1iA==
X-Forwarded-Encrypted: i=1; AL+hErHYyPEzkkqGcmA0qhDrwsbee7ZIWz1+CJBLmo9/HI9AhUA4ddODZp9NmFTVoENSynaAiTIz3er6rI9UA6M9Dl4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHcl3o4XP/6iWUVmfu/O1dz5pcQBSPLIuRIIBsE1I90/mhWDUQz
	Pgcmt0+2nJaYSQ9KxFrtRW1NBe2zhWI89XzrC9Ju4ZLwi0InlQjzoucZ
X-Gm-Gg: AZFdTZfbl4bZrHe3lKgBf9percXN6K3m2B4lWDGkXWeOXeREkzJ75jTgEo29Vg+rX8o
	TtJ/tijOIeguz7FqiCC+Wx3ASQ/ToKVS8RyfvSgBFahd37u8afCIG7OSdGv6oh5jjeRQt6iWsHi
	/A7qOHcLIf3tCFQ3fjgPSJJ2JZ8GLPo2XkQOrrTLAX2YySjtvr5aEk6CoGEshSsWCZR3+qjXxmS
	UW263rSueIG8vX/95i0H2s+Ei45eiBB1u7f4XOMxlCNAJEYuAgLckVvEDkLNHu8jsar2i6hr4ek
	UKm/TsX3XGnFPp++CK8dELox4jiHZpuv1Hm8vj77ZgCJrTCrohgffliLcL24kdsUQzeegRqfwXN
	cOnK65SPK/7BSfTM07FFJ2fvqhWcmkiKso9IHmjT2iWZ/qnsc8dxggvL39n+ZHTcOr0TzzS3xXU
	lQLJYl0Z4FINK92R2S1u6v5Og7SqiKzO3fcrrt0W+kVVw6hx5VbAGgmqWIFUNkgrI7JFMvp1P8G
	G2GHrqfXZ2FjClnWUpPFt+gITHlSk4TTjmOHFBQZg0qG7Ql0fq39rdFGtV5IPYav521sCEEO+0h
	VQt/WAAoXdugxLBQ4HC5Op3yXWNlceK6pinDRO0SjgxF/YiQBYSBZ1Lahg==
X-Received: by 2002:a05:7300:f692:b0:386:b0ea:327d with SMTP id 5a478bee46e88-38b182d1f1amr3417368eec.5.1797950258050;
        Tue, 22 Dec 2026 06:37:38 -0800 (PST)
Received: from tom-linux.semidrive.cc ([2407:cdc0:8303:1403::b7fb:32f8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm27590418eec.4.2026.12.22.06.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:37:37 -0800 (PST)
From: tom <tom.fw8687@gmail.com>
To: Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Shuah Khan <shuah@kernel.org>,
	Andy Whitcroft <apw@shadowen.org>,
	linux-mm@kvack.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	tom <tom.fw8687@gmail.com>
Subject: [PATCH 2/2] selftests/mm: add hugetlb UFFDIO_COPY vs mmap() reservation race test
Date: Tue, 22 Dec 2026 22:36:48 +0800
Message-Id: <20261222143648.13115-3-tom.fw8687@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222143648.13115-1-tom.fw8687@gmail.com>
References: <20261222143648.13115-1-tom.fw8687@gmail.com>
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

Add a reproducer for a race where a failing UFFDIO_COPY into a
MAP_SHARED | MAP_NORESERVE hugetlb mapping drops the reservation taken
by a concurrent mmap(MAP_SHARED) of the same file.

One thread issues UFFDIO_COPY from a PROT_NONE source, so both copy
attempts fail with -EFAULT. Another thread mmap()s the same file. If the
mmap()'s reservation is lost, HugePages_Rsvd stays at its starting value
instead of rising by one while the mapping exists and the page is
unpopulated. The test checks for that over many iterations.

It needs at least two free hugepages and skips if userfaultfd or
hugetlb support for it is missing.

Signed-off-by: tom <tom.fw8687@gmail.com>
---
 tools/testing/selftests/mm/Makefile           |   1 +
 .../selftests/mm/hugetlb_uffd_resv_race.c     | 188 ++++++++++++++++++
 tools/testing/selftests/mm/run_vmtests.sh     |   1 +
 3 files changed, 190 insertions(+)
 create mode 100644 tools/testing/selftests/mm/hugetlb_uffd_resv_race.c

diff --git a/tools/testing/selftests/mm/Makefile b/tools/testing/selftests/mm/Makefile
index 675ec57d47de..b44c8e738c1d 100644
--- a/tools/testing/selftests/mm/Makefile
+++ b/tools/testing/selftests/mm/Makefile
@@ -100,6 +100,7 @@ TEST_GEN_FILES += ksm_functional_tests
 TEST_GEN_FILES += mdwe_test
 TEST_GEN_FILES += hugetlb_fault_after_madv
 TEST_GEN_FILES += hugetlb_madv_vs_map
+TEST_GEN_FILES += hugetlb_uffd_resv_race
 TEST_GEN_FILES += hugetlb_dio
 TEST_GEN_FILES += droppable
 TEST_GEN_FILES += guard-regions
diff --git a/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
new file mode 100644
index 000000000000..175d4cdfaa8b
--- /dev/null
+++ b/tools/testing/selftests/mm/hugetlb_uffd_resv_race.c
@@ -0,0 +1,188 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Reproducer for: mm/hugetlb: race with hugetlb_reserve_pages() drops
+ * reservation.
+ *
+ * Thread A: UFFDIO_COPY into a MAP_SHARED | MAP_NORESERVE hugetlbfs mapping
+ *           from a PROT_NONE source. copy_folio_from_user() fails under the
+ *           fault mutex, so alloc_hugetlb_folio() has already added idx 0 to
+ *           the inode's resv_map and restore_reserve_on_error() then calls
+ *           vma_del_reservation(). The slow-path copy fails as well, so the
+ *           ioctl returns -EFAULT and idx 0 is never populated.
+ * Thread B: mmap(MAP_SHARED) of the same file, which runs
+ *           hugetlb_reserve_pages() under inode_lock() only.
+ *
+ * Detection: if B's region_chg() sees A's temporary resv_map entry, B takes
+ * no reservation, and A then deletes the entry. B's mapping is left without a
+ * reservation for idx 0. So while B's mapping exists and idx 0 has no page,
+ * HugePages_Rsvd must be exactly one above its starting value.
+ *
+ * Needs: free hugepages (>= 2), and permission for userfaultfd
+ * (UFFD_USER_MODE_ONLY is used, so vm.unprivileged_userfaultfd=0 is fine).
+ *
+ * Run: ./hugetlb_uffd_resv_race [iterations]
+ */
+#define _GNU_SOURCE
+#include <errno.h>
+#include <fcntl.h>
+#include <linux/userfaultfd.h>
+#include <pthread.h>
+#include <sched.h>
+#include <stdatomic.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/ioctl.h>
+#include <sys/mman.h>
+#include <sys/syscall.h>
+#include <unistd.h>
+
+#include "kselftest.h"
+
+#define TEST_NAME "hugetlb reservation kept across UFFDIO_COPY vs mmap race"
+
+#ifndef MFD_HUGETLB
+#define MFD_HUGETLB 0x0004U
+#endif
+#ifndef UFFD_USER_MODE_ONLY
+#define UFFD_USER_MODE_ONLY 1
+#endif
+
+static size_t hpsz;
+static int memfd;
+static atomic_int go;
+static atomic_int done;
+static void *map_b;
+static unsigned int spin_b;
+
+static long read_meminfo(const char *key)
+{
+	char line[256];
+	long val = -1;
+	size_t klen = strlen(key);
+	FILE *f = fopen("/proc/meminfo", "r");
+
+	if (!f)
+		return -1;
+	while (fgets(line, sizeof(line), f)) {
+		if (!strncmp(line, key, klen) && line[klen] == ':') {
+			val = atol(line + klen + 1);
+			break;
+		}
+	}
+	fclose(f);
+	return val;
+}
+
+/* Thread B: the racing mmap(MAP_SHARED) that reserves idx 0. */
+static void *thread_b(void *arg)
+{
+	(void)arg;
+	while (!atomic_load_explicit(&go, memory_order_acquire))
+		;
+	for (unsigned int i = 0; i < spin_b; i++)
+		asm volatile("" ::: "memory");
+	map_b = mmap(NULL, hpsz, PROT_READ | PROT_WRITE, MAP_SHARED, memfd, 0);
+	atomic_store_explicit(&done, 1, memory_order_release);
+	return NULL;
+}
+
+/*
+ * Exits through ksft_exit_*() on setup errors. Returns false if B's
+ * mapping ended up without its reservation.
+ */
+static bool one_iteration(long base_rsvd, long *rsvd)
+{
+	struct uffdio_api api = { .api = UFFD_API };
+	struct uffdio_register reg = { .mode = UFFDIO_REGISTER_MODE_MISSING };
+	struct uffdio_copy copy = { 0 };
+	pthread_t tid;
+	bool ok = true;
+	void *dst, *src;
+	int uffd;
+
+	memfd = memfd_create("resv_race", MFD_HUGETLB);
+	if (memfd < 0)
+		ksft_exit_fail_perror("memfd_create(MFD_HUGETLB)");
+
+	dst = mmap(NULL, hpsz, PROT_READ | PROT_WRITE,
+		   MAP_SHARED | MAP_NORESERVE, memfd, 0);
+	/* PROT_NONE, so both copy_folio_from_user() attempts fail. */
+	src = mmap(NULL, hpsz, PROT_NONE, MAP_PRIVATE | MAP_ANONYMOUS, -1, 0);
+	if (dst == MAP_FAILED || src == MAP_FAILED)
+		ksft_exit_fail_perror("mmap");
+
+	uffd = syscall(SYS_userfaultfd, O_CLOEXEC | UFFD_USER_MODE_ONLY);
+	if (uffd < 0)
+		ksft_exit_skip("userfaultfd not available: %s\n",
+			       strerror(errno));
+	if (ioctl(uffd, UFFDIO_API, &api))
+		ksft_exit_fail_perror("UFFDIO_API");
+	reg.range.start = (unsigned long)dst;
+	reg.range.len = hpsz;
+	if (ioctl(uffd, UFFDIO_REGISTER, &reg)) {
+		if (errno == EINVAL)
+			ksft_exit_skip("userfaultfd does not support hugetlb\n");
+		ksft_exit_fail_perror("UFFDIO_REGISTER");
+	}
+
+	atomic_store(&go, 0);
+	atomic_store(&done, 0);
+	map_b = MAP_FAILED;
+	spin_b = rand() % 4000;
+	if (pthread_create(&tid, NULL, thread_b, NULL))
+		ksft_exit_fail_msg("pthread_create failed\n");
+
+	copy.dst = (unsigned long)dst;
+	copy.src = (unsigned long)src;
+	copy.len = hpsz;
+	atomic_store_explicit(&go, 1, memory_order_release);
+	if (!ioctl(uffd, UFFDIO_COPY, &copy))
+		ksft_exit_fail_msg("UFFDIO_COPY from PROT_NONE source succeeded\n");
+	if (errno != EFAULT)
+		ksft_exit_fail_perror("UFFDIO_COPY");
+
+	pthread_join(tid, NULL);
+
+	if (map_b != MAP_FAILED) {
+		*rsvd = read_meminfo("HugePages_Rsvd");
+		ok = *rsvd == base_rsvd + 1;
+		munmap(map_b, hpsz);
+	}
+	close(uffd);
+	munmap(dst, hpsz);
+	munmap(src, hpsz);
+	close(memfd);
+	return ok;
+}
+
+int main(int argc, char **argv)
+{
+	long iters = argc > 1 ? atol(argv[1]) : 100000;
+	long base_rsvd, rsvd, free_pages;
+
+	ksft_print_header();
+
+	hpsz = read_meminfo("Hugepagesize") * 1024;
+	free_pages = read_meminfo("HugePages_Free");
+	base_rsvd = read_meminfo("HugePages_Rsvd");
+	if (!hpsz || free_pages < 2)
+		ksft_exit_skip("need >= 2 free hugepages (Hugepagesize=%zu, free=%ld)\n",
+			       hpsz, free_pages);
+
+	ksft_set_plan(1);
+	srand(getpid());
+
+	for (long i = 0; i < iters; i++) {
+		if (!one_iteration(base_rsvd, &rsvd)) {
+			ksft_print_msg("iteration %ld: HugePages_Rsvd %ld, expected %ld\n",
+				       i, rsvd, base_rsvd + 1);
+			ksft_test_result_fail("%s\n", TEST_NAME);
+			ksft_finished();
+		}
+	}
+
+	ksft_print_msg("reservation kept in all %ld iterations\n", iters);
+	ksft_test_result_pass("%s\n", TEST_NAME);
+	ksft_finished();
+}
diff --git a/tools/testing/selftests/mm/run_vmtests.sh b/tools/testing/selftests/mm/run_vmtests.sh
index 973cb715b326..e458b254e622 100755
--- a/tools/testing/selftests/mm/run_vmtests.sh
+++ b/tools/testing/selftests/mm/run_vmtests.sh
@@ -275,6 +275,7 @@ CATEGORY="hugetlb" run_test ./hugetlb-madvise
 CATEGORY="hugetlb" run_test ./hugetlb_dio
 CATEGORY="hugetlb" run_test ./hugetlb_fault_after_madv
 CATEGORY="hugetlb" run_test ./hugetlb_madv_vs_map
+CATEGORY="hugetlb" run_test ./hugetlb_uffd_resv_race
 
 if test_selected "hugetlb"; then
 	echo "NOTE: These hugetlb tests provide minimal coverage.  Use"	  | tap_prefix
-- 
2.34.1

