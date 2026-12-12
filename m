Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034083;
	b=0plU3R+YIQ/Q/Nf2r7lMWI7CDF/KMG81z+tX6978tRCc8l2c/CmZGGWFl6/nozTW6KNS
	 qwlWbxPEDJ7KFMB8RUa51QQhSaJpnijHOhYLtMuL286YnvNtPuxXT9rs319K+bGxjiXFt
	 CSJYFBMVvB679xiajCEoUNf8jMU6l3Og9R3VRB4KSJulLwIGzXwNTklEvCJz/V5/Cbi5W
	 QKYBfvWsdNYqiNX+tSL1ZXsvtCr5prAckuFbKtoR4C5OYDV0fYgHT75DmwbUqNlDBAvwI
	 4iJr8mMXeMwrh+5uck3Pb74//nvKWOxzRx8G7JUY/JLRQ/0jHvjGE1ifdPjgrHWeXYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
	b=5mTKm2YZVbLnBYbASdr2FERXziTSc8CGqbFlDOj8fTDVuL5ARL9Nl4YStBBNekkOt1WI
	 WAvqlWxD55wFGC61PT7waXXVlQrWtdyI8eEpHeZ8MVmMpTc2TJV5KlCMJC0yqyhiduooR
	 rNyQ7jpyTFlDy/hu46hxQvbbcx1EJ1/gape7IgarHlykKFbR3b4jXc9V/o3acq/tsF9F+
	 oYy4oTxk3YeKSJ7tOoanv/VBpdUtakpqTP+3AllWo8b6FFTUwtZouzE0hobdAtaFNAR82
	 RnhTMRSiCvjzUw6j0a9QvlpMit+PfXtUZyy8Id3SrjkQirfMlmKTWnLImzQc3cIWrjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xvi+IoLh;
	arc=none smtp.remote-ip=209.85.216.70
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC61606A330
	for <linux-kselftest@vger.kernel.org>; Sat, 12 Dec 2026 00:08:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC61606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--jiaqiyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Xvi+IoLh
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so1518333a91.3
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 16:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797034082; x=1797638882; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
        b=Xvi+IoLhUVaU/Idg41UzuKE1x4zJji1KUoL8C3IBXRIXMrtJm4ij4g1AjWdbt4YCxg
         DaSE5q6G6Z7ZfiZ/9Qm1h5IBo6p8PKd1jfvvMw5TANKt08uk830DRrBa0rzMX/hkNAu7
         wCphXaq1pIYAVOM0DImY1sjAyLJFg7MfPQMAS5oxFePyGMpDge5c4WTmlZW73H4k7Zeh
         1Doeoh8lkSw/3GhHWsbT4kO+zJ7YUVCaR5vDQiUF2Lfui6vC/at30ay6i+RLSm8vPOJ7
         //nd6m8rMiyQaW3ZChegYjkvIUruHZaem/wiOmXzPA+JByXI57Ii0DGDu05wMhBXD2cY
         TJrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797034082; x=1797638882;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thl2YfitRlww4gn1XarUCetM3dOXOyMVsdivLPE3OkM=;
        b=f/2bUlDxZfeP9Ec+YXslJIEC3F7S21uKzb52qOLN9KUI8nviRJrA8taaTSz16gHPR8
         mJkONw+pT1zsWCXj5qx5QGrs3CkelAul7haMHsmx5eGm9ENIq/ScN2CTpHBrXG9DL3dF
         kV8fRgu49BsGVUZwErtMlo5ruBhShF9l7ubYU4uwbPzlZbKr9WdZs6Zb5woKVyYSsR9u
         ntv/qBJNnjEx87kvv9fBXS7gChYRfxe244g8dSnO4DQ4VpX9BU+fUJwB/nUl6dxci6tr
         DA+Pe7KKeOq9UIq+dDZ5BpwWvs5re9elhfm/JErRremY2OPofs5iJ+p895S8W+X5NerA
         ttGg==
X-Forwarded-Encrypted: i=1; AL+hErGQgM/3j2a+6KMXPLK70R3Po3aqa7AY+jA36oMpc/Y/I3jNxPPM1TjqPzNG2PcvDRd28ZPVwhvxYgBmHO9+7qo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdPei0l0k83am1MYd1C9wo65rvhQQg1JABJBezVEnZrVqfeLpd
	QoGnmG0NwyNxnUZwFtAeVhjhcQFO672t/X1JWXABKHSBDbtdIGmUtV3Qw4NLVICB6ciM0UMio1+
	sCM6VL/U6sAJBhw==
X-Received: from pjh4.prod.google.com ([2002:a17:90b:3f84:b0:3b3:87bf:2187])
 (user=jiaqiyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:52c7:b0:3b0:9a0d:b825 with SMTP id 98e67ed59e1d1-3b8ba827659mr3974628a91.45.1797034082170;
 Fri, 11 Dec 2026 16:08:02 -0800 (PST)
Date: Sat, 12 Dec 2026 00:07:59 +0000
In-Reply-To: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261212000759.1879770-1-jiaqiyan@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212000759.1879770-3-jiaqiyan@google.com>
Subject: [PATCH v1 2/2] selftests/mm: add hard memory failure anonymous
 HugeTLB test
From: Jiaqi Yan <jiaqiyan@google.com>
To: David Hildenbrand <david@kernel.org>, Miaohe Lin <linmiaohe@huawei.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Naoya Horiguchi <nao.horiguchi@gmail.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Matthew Wilcox <willy@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>, Shuah Khan <shuah@kernel.org>, 
	Harry Yoo <harry@kernel.org>, Tony Luck <tony.luck@intel.com>, 
	David Rientjes <rientjes@google.com>, Jane Chu <jane.chu@oracle.com>, 
	William Roche <william.roche@oracle.com>, Kefeng Wang <wangkefeng.wang@huawei.com>, 
	James Houghton <jthoughton@google.com>, duenwen@google.com, boudewijn@delta-utec.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, Jiaqi Yan <jiaqiyan@google.com>
Content-Type: text/plain; charset="UTF-8"

Add the anon_hugetlb testcase to validate memory failure recovery for an
anonymous HugeTLB page of the default hugepage size. It injects a memory
error into the hugepage with MADV_HWPOISON, and checks that:

- MADV_HWPOISON returns 0, i.e. memory_failure() reports MF_RECOVERED
  after unmapping and dissolving the hugepage.

- Accessing the hugepage delivers SIGBUS with BUS_MCEERR_AR, for the
  whole hugepage.

- HardwareCorrupted only increases by one raw page.

- The hugepage is no longer in the HugeTLB pool: nr_hugepages drops by
  one.

- The raw HWPoison page is neither a HugeTLB page nor in the buddy
  allocator, and no page of the hugepage is in the buddy allocator,
  i.e. the whole hugepage is kept out of the buddy allocator.

memory_failure() sends SIGBUS before MADV_HWPOISON returns, and the
SIGBUS handler jumps over the code that would check the return value.
So while injecting, the handler only records the siginfo without
jumping.

To tell a freed page apart from a HugeTLB page, and to check whether a
page is free, add KPF_HUGE and KPF_BUDDY to vm_util.h.

Each run leaks one hugepage on purpose, 2M with the default hugepage
size on x86_64: unpoison_memory() only clears PG_hwpoison of the raw
page, and never returns the hugepage to the buddy allocator.

The MADV_SOFT variant is not supported yet.

The testcase was written with an AI assistant based on a test I wrote
from scratch [1]; I reviewed and tested it.

[1] https://lore.kernel.org/linux-mm/20261110053331.2708996-4-jiaqiyan@google.com

Assisted-by: Antigravity:claude-opus-5-5
Signed-off-by: Jiaqi Yan <jiaqiyan@google.com>
---
 tools/testing/selftests/mm/memory-failure.c | 95 ++++++++++++++++++++-
 tools/testing/selftests/mm/vm_util.h        |  2 +
 2 files changed, 93 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/mm/memory-failure.c b/tools/testing/selftests/mm/memory-failure.c
index 135a2e8069ba..4a043554c740 100644
--- a/tools/testing/selftests/mm/memory-failure.c
+++ b/tools/testing/selftests/mm/memory-failure.c
@@ -27,6 +27,7 @@ enum inject_type {
 
 enum result_type {
 	MADV_HARD_ANON,
+	MADV_HARD_ANON_HUGETLB,
 	MADV_HARD_CLEAN_PAGECACHE,
 	MADV_HARD_DIRTY_PAGECACHE,
 	MADV_HARD_CLEAN_SHMEM,
@@ -41,9 +42,14 @@ enum result_type {
 
 static jmp_buf signal_jmp_buf;
 static siginfo_t siginfo;
+/* If set, only record the SIGBUS siginfo, without jumping. */
+static volatile sig_atomic_t sigbus_record_only;
 const char *pagemap_proc = "/proc/self/pagemap";
 const char *kpageflags_proc = "/proc/kpageflags";
 
+/* HugeTLB settings will be automatically restored when test exits. */
+HUGETLB_SETUP_DEFAULT_PAGES(1)
+
 FIXTURE(memory_failure)
 {
 	unsigned long page_size;
@@ -85,7 +91,8 @@ FIXTURE_VARIANT_ADD(memory_failure, madv_soft)
 static void sigbus_action(int signo, siginfo_t *si, void *args)
 {
 	memcpy(&siginfo, si, sizeof(siginfo_t));
-	siglongjmp(signal_jmp_buf, 1);
+	if (!sigbus_record_only)
+		siglongjmp(signal_jmp_buf, 1);
 }
 
 static int setup_sighandler(void)
@@ -175,6 +182,7 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 		ASSERT_NE(pagemap_get_pfn(self->pagemap_fd, vaddr), self->pfn);
 		break;
 	case MADV_HARD_ANON:
+	case MADV_HARD_ANON_HUGETLB:
 	case MADV_HARD_DIRTY_PAGECACHE:
 	case MADV_HARD_DIRTY_SHMEM:
 	case READ_ERROR:
@@ -187,8 +195,12 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 		ASSERT_EQ(1UL << siginfo.si_addr_lsb, self->page_size);
 		ASSERT_EQ(siginfo.si_addr, vaddr);
 
-		/* XXX Check backing pte is hwpoison entry when supported. */
-		ASSERT_TRUE(pagemap_is_swapped(self->pagemap_fd, vaddr));
+		/*
+		 * XXX Check backing pte is hwpoison entry when supported.
+		 * pagemap_hugetlb_range() doesn't report swap entries.
+		 */
+		if (type != MADV_HARD_ANON_HUGETLB)
+			ASSERT_TRUE(pagemap_is_swapped(self->pagemap_fd, vaddr));
 		break;
 	default:
 		SKIP(return, "unexpected inject type %d.\n", type);
@@ -196,7 +208,12 @@ static void check(struct __test_metadata *_metadata, FIXTURE_DATA(memory_failure
 
 	/* Check if the value of HardwareCorrupted has increased. */
 	ASSERT_EQ(get_hardware_corrupted_size(&size), 0);
-	ASSERT_EQ(size, self->corrupted_size + self->page_size / 1024);
+	if (type == MADV_HARD_ANON_HUGETLB) {
+		/* Only the raw page is HWPoison, not the whole hugepage. */
+		ASSERT_EQ(size, self->corrupted_size + getpagesize() / 1024);
+	} else {
+		ASSERT_EQ(size, self->corrupted_size + self->page_size / 1024);
+	}
 
 	/* Check if HWPoison flag is set. */
 	ASSERT_EQ(pageflags_get(self->pfn, self->kpageflags_fd, &pfn_flags), 0);
@@ -261,6 +278,76 @@ TEST_F(memory_failure, anon)
 	ASSERT_EQ(munmap(addr, self->page_size), 0);
 }
 
+/*
+ * Inject a memory error into an anonymous HugeTLB page. memory_failure()
+ * unmaps and dissolves the hugepage, and the whole hugepage is kept out
+ * of the buddy allocator because one of its pages is HWPoison.
+ *
+ * Each run leaks one hugepage on purpose (2M with the default hugepage
+ * size on x86_64): unpoison_memory() only clears PG_hwpoison of the raw
+ * page, and never returns the hugepage to the buddy allocator.
+ */
+TEST_F(memory_failure, anon_hugetlb)
+{
+	unsigned long nr_hugetlb_pages, nr_pages, i;
+	uint64_t pfn_flags;
+	char *addr;
+	int ret, err;
+
+	if (variant->type == MADV_SOFT)
+		SKIP(return, "Soft offline test is not implemented.\n");
+
+	self->page_size = default_huge_page_size();
+	if (!self->page_size)
+		SKIP(return, "HugeTLB is not supported.\n");
+
+	addr = mmap(0, self->page_size, PROT_READ | PROT_WRITE,
+		    MAP_ANONYMOUS | MAP_PRIVATE | MAP_HUGETLB, -1, 0);
+	if (addr == MAP_FAILED)
+		SKIP(return, "mmap failed, not enough HugeTLB pages.\n");
+	memset(addr, 0xce, self->page_size);
+	nr_hugetlb_pages = hugetlb_nr_default_pages();
+
+	prepare(_metadata, self, addr);
+
+	ret = sigsetjmp(signal_jmp_buf, 1);
+	if (!self->injection_attempted) {
+		self->injection_attempted = true;
+		/*
+		 * memory_failure() sends SIGBUS before MADV_HWPOISON returns,
+		 * so only record it to check the return value: 0 means
+		 * memory_failure() recovered from the error.
+		 */
+		sigbus_record_only = 1;
+		err = variant->inject(self, addr);
+		sigbus_record_only = 0;
+		ASSERT_EQ(err, 0);
+		/* Accessing the HWPoison hugepage gets SIGBUS again. */
+		memset(&siginfo, 0, sizeof(siginfo));
+		FORCE_READ(*addr);
+	}
+
+	check(_metadata, self, addr, MADV_HARD_ANON_HUGETLB, ret);
+
+	/* The hugepage is no longer in the HugeTLB pool. */
+	ASSERT_EQ(hugetlb_nr_default_pages(), nr_hugetlb_pages - 1);
+
+	/* The raw HWPoison page is neither HugeTLB nor free. */
+	ASSERT_EQ(pageflags_get(self->pfn, self->kpageflags_fd, &pfn_flags), 0);
+	ASSERT_EQ(pfn_flags & (KPF_HWPOISON | KPF_HUGE | KPF_BUDDY),
+		  KPF_HWPOISON);
+
+	/* No page of the hugepage is freed to the buddy allocator. */
+	nr_pages = self->page_size / getpagesize();
+	for (i = 0; i < nr_pages; i++) {
+		ASSERT_EQ(pageflags_get(self->pfn + i, self->kpageflags_fd,
+					&pfn_flags), 0);
+		ASSERT_EQ(pfn_flags & KPF_BUDDY, 0);
+	}
+
+	ASSERT_EQ(munmap(addr, self->page_size), 0);
+}
+
 static int prepare_file(const char *fname, unsigned long size)
 {
 	int fd;
diff --git a/tools/testing/selftests/mm/vm_util.h b/tools/testing/selftests/mm/vm_util.h
index d32cb79d9905..19d3b46125e5 100644
--- a/tools/testing/selftests/mm/vm_util.h
+++ b/tools/testing/selftests/mm/vm_util.h
@@ -22,8 +22,10 @@
 #define PM_SWAP                       BIT_ULL(62)
 #define PM_PRESENT                    BIT_ULL(63)
 
+#define KPF_BUDDY                     BIT_ULL(10)
 #define KPF_COMPOUND_HEAD             BIT_ULL(15)
 #define KPF_COMPOUND_TAIL             BIT_ULL(16)
+#define KPF_HUGE                      BIT_ULL(17)
 #define KPF_UNEVICTABLE               BIT_ULL(18)
 #define KPF_HWPOISON                  BIT_ULL(19)
 #define KPF_THP                       BIT_ULL(22)
-- 
2.56.1.987.g2ec0ab4260-goog

