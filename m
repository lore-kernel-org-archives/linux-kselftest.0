Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797015655;
	b=UB5u46elE8zJwd7CE7d4THY22TocVB7s+mzrrsLeHtIZ0UEvE6MB0vJeP++mWqu9YR3F
	 Xqy2j5u0p244DqXFxdO3EFX3F5LESNWmaYAK7TETZGVgpI+NqSRkST5ZIbkXnUfLzwNpk
	 E6l9uSO/1GnmBtC1YBc0Qhwqn4TvnosasjltFeyMmKf/+ZJbgvD0JefSgPemKyJEnC697
	 o3JWy6HcwMGpvPBMg1/nTd0+xSEA9hwoWMvu8k9XK+cpZEFvPJ/VHdNTJtKs6w/PlNukv
	 GjuZBdRu3Y93XNczcYVZFQLbGdxKa65YVRa6lW5kDMRlp8bWPFdRLNeOzrfzT8aKU+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797015655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
	b=iD4Zzpkg/kpU+EZ2EDinWjwnWEPldMMSfG3vcbv9LrMNmU/oBrsoSt9AfCMcYxv5esbg
	 e/2y+A8bJZOmn/aqw3Dn9kUFtnUrxLs2HOwb7RRZjOj9u4QtxYr9of007ElsWO4XhjS+f
	 xcQM3V3cB2CvKlgyVgEvtZ9FIwK3XXuY5M/xpuAYYOff7WyzIGgIBb6u/wTog5Y5dJ8VS
	 RSiyiEAN+SElZr/Vva21gcBk7Qfy+zqs14nnjCn+ceXykoV2DwZLwWMcRIYoScGlFyt+M
	 GyZad4ynVAiUCauvKOXeIvubfZnLMD+p6PUMTUXOypxqbQYlGT+K0HseZAlhCSrxbgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsmFCcMr;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542D4606A693
	for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 19:00:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 542D4606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=QsmFCcMr
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3875029077eso3714151eec.0
        for <linux-kselftest@vger.kernel.org>; Fri, 11 Dec 2026 11:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015653; x=1797620453; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
        b=QsmFCcMrJjHTxv+5KkkSPQ4eFZy20AfCUNoCMXJSCeDn8kzGyrSDjzWW38w51Z6p+A
         ZQT+yvkre2il0UVrGOeZflIdVz6uQ3qo0LDgcPBog1ROurhm1ip5rIRoOQXzY5DrT2Jj
         FCNNdRf3QEW2IcDTb7KeZVZ85xKFnn4YJoscM1WKC9yff9rYiOxLoNJ1Zn3iKzQ+wKDc
         Q1TNlAC9suCtdepd4uv5x9QjYySt5Tb1TpFd5TmZ5Jc4IJOPiqAh3h6+DpE2GG3AgLpA
         i56rzUMlJdoYZnGOMO5jQUEJmv3jO7yN5lAqgINKj4OdQPoWRkfZWm55QL/EExRTXmsH
         oYGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015653; x=1797620453;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hqKrVwARzhIHufRqhiBjMuUOFHYEi+GKjR7Y1eDRINs=;
        b=GYUKgugZITO6NeZQompbg04L8JaNsrHDBVSV12Vnqkgrijk14tB2H5ZRwMkXWU7EzP
         Lj0Q8inKwAdUp8shgGaa/gwGcW6OgIbOlwOpos6oNC9O1/6qwRdkZelNVZTpXBQfoXJk
         hENp48gthDWgfOLJ28UFakeBBmnN+dQZ4AVkzqiBvLQuLwg1wEMl+GqtISFo+IJnie+F
         OCV48tBZfjeiQPic2c5F02jQ970cEo9Mxvd7dYgsUSmXwH4uU2LL4oFVmD8mbcALbQN+
         +dM+xQAlSsf3WS6SPEVqoJpLBtWt+q0j6FsBNP6EWg51fBpIBC3P91QhJ+jImG0vvoYv
         4AjQ==
X-Forwarded-Encrypted: i=1; AL+hErFj1NGHtK5qGIQVGPr7zBEWPo1lQjs4Qb3rkHR1WCkz+4HAQr4Nks3HEnB/y6a1NZBQlmfSPUWKfwjJdPqVX1Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFLzYqkN88TbMcveGwM7JjcQmWbYjPH+dFgp6iu8OtP9yXhnWr3
	2A7gM+fx844+qXkh1fHfiUnO3VY4YnmpNNcJG7Rj/eERuCpNjYRTXLy/89rqIbPXSBgE5fA3eOe
	R4ZPrUtB7s/Bo8LQdjZDs0CkZTg==
X-Received: from dybqf14.prod.google.com ([2002:a05:7301:648e:b0:386:af9c:96b6])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:693c:3112:b0:387:4cfd:2e29 with SMTP id 5a478bee46e88-389e3652278mr3687708eec.34.1797015653090;
 Fri, 11 Dec 2026 11:00:53 -0800 (PST)
Date: Fri, 11 Dec 2026 19:00:49 +0000
In-Reply-To: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211190049.1029532-1-almasrymina@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211190049.1029532-4-almasrymina@google.com>
Subject: [PATCH v4 3/3] vfio: selftests: Test BAR write faults after clear_refs
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, kvm@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Shuah Khan <shuah@kernel.org>, James Houghton <jthoughton@google.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
	Raghavendra Rao Ananta <rananta@google.com>, Simon Song <xinmengs@nvidia.com>, Matt Evans <matt@ozlabs.org>
Content-Type: text/plain; charset="UTF-8"

Add a regression test in vfio_pci_device_test to verify that huge_fault
on writable MAP_SHARED VFIO PCI BAR mappings handles write faults after
soft-dirty tracking clears VM_SOFTDIRTY and downgrades vma->vm_page_prot
to read-only via /proc/self/clear_refs ("4").

Read the runtime PMD hugepage size from sysfs, use
vfio_pci_find_mem_bar() to locate a verified memory-backed BAR of at
least PMD size, and inspect the BAR VMA in /proc/self/smaps to confirm
both huge-fault eligibility (THPeligible: 1) and active soft-dirty
tracking (VmFlags contains "sd" before clear_refs and is cleared
afterward) so unsupported configurations skip cleanly instead of
false-passing.

Zap existing BAR mappings via PCI_COMMAND_MEMORY before each sub-test to
verify both:

1. Read-then-write fault sequence after clear_refs, exercising in-place
   huge PMD/PUD write-protection upgrade via wp_huge_pmd()/wp_huge_pud().
2. Direct initial write fault on an unpopulated BAR VMA while
   VM_SOFTDIRTY remains cleared, exercising
   vmf_insert_pfn_pmd()/vmf_insert_pfn_pud() with FAULT_FLAG_WRITE set.

Suggested-by: Alex Williamson <alex@shazbot.org>
Cc: David Matlack <dmatlack@google.com>
Cc: Matt Evans <matt@ozlabs.org>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v3 -> v4:
- Verify soft-dirty support directly on the BAR VMA via /proc/self/smaps
  ("sd" present in VmFlags before clear_refs and cleared afterward)
  instead of relying on clear_refs write() returning -EINVAL, preventing
  false passes when CONFIG_MEM_SOFT_DIRTY is disabled, per Alex
  Williamson.
- Read runtime hpage_pmd_size from sysfs and verify THPeligible in smaps
  so the test requires a PMD-sized huge-fault-eligible BAR across page
  sizes and skips cleanly when THP / huge_fault is unavailable.
- Write and read back inverted/restored values on both sub-tests to
  verify the stores complete and leave BAR memory unchanged.
- Drop David Matlack's Reviewed-by tag given the changes since v3.

---
 .../selftests/vfio/vfio_pci_device_test.c     | 152 ++++++++++++++++++
 1 file changed, 152 insertions(+)

diff --git a/tools/testing/selftests/vfio/vfio_pci_device_test.c b/tools/testing/selftests/vfio/vfio_pci_device_test.c
index 1b1baa1e1c85..54e11e226768 100644
--- a/tools/testing/selftests/vfio/vfio_pci_device_test.c
+++ b/tools/testing/selftests/vfio/vfio_pci_device_test.c
@@ -1,10 +1,15 @@
 // SPDX-License-Identifier: GPL-2.0-only
+#include <errno.h>
 #include <fcntl.h>
+#include <stdio.h>
 #include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
 
 #include <sys/ioctl.h>
 #include <sys/mman.h>
 
+#include <linux/compiler.h>
 #include <linux/limits.h>
 #include <linux/pci_regs.h>
 #include <linux/sizes.h>
@@ -104,6 +109,153 @@ TEST_F(vfio_pci_device_test, validate_bars)
 	}
 }
 
+struct vma_smaps_info {
+	bool thp_eligible;
+	bool soft_dirty;
+};
+
+static int read_hpage_pmd_size(u64 *size)
+{
+	unsigned long long val;
+	FILE *f;
+	int ret;
+
+	f = fopen("/sys/kernel/mm/transparent_hugepage/hpage_pmd_size", "r");
+	if (!f)
+		return -errno;
+
+	ret = fscanf(f, "%llu", &val) == 1 ? 0 : -EINVAL;
+	VFIO_ASSERT_EQ(fclose(f), 0);
+	if (!ret)
+		*size = val;
+	return ret;
+}
+
+static int read_vma_smaps_info(void *vaddr, struct vma_smaps_info *info)
+{
+	unsigned long addr = (unsigned long)vaddr;
+	unsigned long start, end;
+	bool in_vma = false;
+	char *line = NULL;
+	int ret = -EINVAL;
+	size_t len = 0;
+	FILE *f;
+
+	memset(info, 0, sizeof(*info));
+
+	f = fopen("/proc/self/smaps", "r");
+	if (!f)
+		return -errno;
+
+	while (getline(&line, &len, f) != -1) {
+		unsigned int eligible;
+		char perms[5];
+
+		if (sscanf(line, "%lx-%lx %4s ", &start, &end, perms) == 3) {
+			if (in_vma)
+				break;
+			in_vma = addr >= start && addr < end;
+			continue;
+		}
+		if (!in_vma)
+			continue;
+
+		if (sscanf(line, "THPeligible: %u", &eligible) == 1) {
+			info->thp_eligible = !!eligible;
+			continue;
+		}
+		if (!strncmp(line, "VmFlags:", 8)) {
+			char *tok, *saveptr;
+
+			for (tok = strtok_r(line + 8, " \t\n", &saveptr); tok;
+			     tok = strtok_r(NULL, " \t\n", &saveptr)) {
+				if (!strcmp(tok, "sd")) {
+					info->soft_dirty = true;
+					break;
+				}
+			}
+			ret = 0;
+			break;
+		}
+	}
+
+	free(line);
+	VFIO_ASSERT_EQ(fclose(f), 0);
+	return ret;
+}
+
+static void zap_bar_mappings(struct vfio_pci_device *device)
+{
+	vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
+	vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
+}
+
+static void clear_soft_dirty_refs(void)
+{
+	int fd;
+
+	fd = open("/proc/self/clear_refs", O_WRONLY);
+	VFIO_ASSERT_GE(fd, 0);
+	VFIO_ASSERT_EQ(write(fd, "4\n", 2), 2);
+	VFIO_ASSERT_EQ(close(fd), 0);
+}
+
+TEST_F(vfio_pci_device_test, bar_write_fault_after_clear_refs)
+{
+	struct vfio_pci_mem_bar mem_bar;
+	struct vma_smaps_info smaps;
+	u64 pmd_size;
+	u32 *ptr;
+	u32 orig;
+	int ret;
+
+	ret = read_hpage_pmd_size(&pmd_size);
+	if (ret == -ENOENT)
+		SKIP(return, "Transparent huge pages unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	if (!vfio_pci_find_mem_bar(self->device, pmd_size, &mem_bar))
+		SKIP(return, "No memory-backed BAR >= 0x%llx on %s\n",
+		     (unsigned long long)pmd_size, device_bdf);
+
+	ret = read_vma_smaps_info(mem_bar.vaddr, &smaps);
+	if (ret == -ENOENT)
+		SKIP(return, "/proc/self/smaps unsupported\n");
+	ASSERT_EQ(0, ret);
+
+	if (!smaps.thp_eligible)
+		SKIP(return, "BAR mapping not eligible for huge faults\n");
+	if (!smaps.soft_dirty)
+		SKIP(return, "soft-dirty tracking unsupported\n");
+
+	zap_bar_mappings(self->device);
+
+	clear_soft_dirty_refs();
+	ASSERT_EQ(0, read_vma_smaps_info(mem_bar.vaddr, &smaps));
+	ASSERT_FALSE(smaps.soft_dirty);
+
+	/*
+	 * clear_soft_dirty_refs() stripped write permissions from
+	 * vma->vm_page_prot on the unpopulated BAR mapping. Fault it read-only
+	 * first, then write to exercise in-place write-upgrade
+	 * (wp_huge_pmd/wp_huge_pud).
+	 */
+	ptr = mem_bar.vaddr;
+	orig = READ_ONCE(*ptr);
+	WRITE_ONCE(*ptr, ~orig);
+	ASSERT_EQ(~orig, READ_ONCE(*ptr));
+
+	/*
+	 * Zap the BAR PTEs/PMDs (VM_SOFTDIRTY remains clear on the BAR VMA)
+	 * and fault with an immediate store to exercise initial write
+	 * insertion (vmf_insert_pfn_pmd/pud with write=true).
+	 */
+	zap_bar_mappings(self->device);
+
+	WRITE_ONCE(*ptr, orig);
+	ASSERT_EQ(orig, READ_ONCE(*ptr));
+}
+
 FIXTURE(vfio_pci_irq_test) {
 	struct iommu *iommu;
 	struct vfio_pci_device *device;
-- 
2.56.1.987.g2ec0ab4260-goog

