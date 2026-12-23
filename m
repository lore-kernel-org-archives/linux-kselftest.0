Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985322;
	b=2S+ctjU24K7adkTv7DjBAjo3D0AmRP4wYjMLBZLJREtP3gmJpnbH6vm7Hr2NMnjrmbDM
	 ZIbJClER4rnVgxpA4JhXxLjU2ffwlk7HnLD7HtE6mQWmRDjBvAQGnaX/Ia68nhgX+fYFY
	 LSTjSAmx5tFMh4u5QnpHViZPZo8DZVJFfEMYXu6AR8h4vsMmiF8nAG3iv49Y1zZ0tQvgV
	 1McPsLFuS3ffVkFv8Yh8oQFiYUQkMYO/ScU2dci1n0I8xYXJLQH4wQLIg+5Vu+jA/qR+f
	 Nhj4jWl2ddAvgKnpEHQYPjMFjmVhVOn7S+UTuKsAz58nZ7mOjyPlIqyktPhLGNXHH1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=PID59KjFb4kMRfvnKxZ20MtUsr8yWZ4nm1y1q/AL/uw=;
	b=ul84qETcTnbSpS7Vvva8f0zHmK9tXtnZnCOw1As5ZcUNk9UqMkF3a/k76QcMSLqsn7+g
	 2haz3sDs1d+pt3N7VljMvy9yHIGItTiym/gcP1UrNXQgJn+bVpR9K3PbGKl7W9n0/+rHI
	 sp3yy9HFlYT2noT1eUyGBrOOmfEOSeZ2dlQl+jmkzuxUCbb8vpwhKLpQTB/e6Qm2W/Zew
	 08Ql3EIwpcuGjOgw6W6NWDpoHuvPmY6Z2EOY20DSQmrmYc+qOfgHbiFz2fSFIim2xuFv3
	 e9YVVMDhe360xEUlCAUjgB5gcZf+UVl35pdyNLYtdJk/ViTcFKROs/Qh5ifZdQLbkLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FjYXJfhG;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 670A0606A33E
	for <linux-kselftest@vger.kernel.org>; Wed, 23 Dec 2026 00:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 670A0606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--almasrymina.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FjYXJfhG
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38a9d455ee4so2997196eec.0
        for <linux-kselftest@vger.kernel.org>; Tue, 22 Dec 2026 16:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797985321; x=1798590121; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PID59KjFb4kMRfvnKxZ20MtUsr8yWZ4nm1y1q/AL/uw=;
        b=FjYXJfhGaDTFgOvHOVfm8DPNDtwZFe267Puv4u1LKPNTtT0f/lw6aatAE7wYJ4ggxD
         4SrKH9qlMy7xoHL7Be9lGPZlaXPRh5duwrCYbpei1qRVdxa0rRkiu73OGh404TjgbmuB
         t8P5860hzsTgFQ2R6B1p0LRzyqkoQm+LbSJuBJJHE0wvuSZ2SXb8laB71GGroikDHuo5
         SCW0fnzqNyQF81oswipj9VW89J30UVsi+/ldLj7JbJ0ZossJ+5BnIaJEF8KjGQNl6g2N
         anz83yxYxzL2rDB681gZzZ41V7Aa5KkDaybGvwxqKL3ITWC9QZBMfFieFbBdBjk31PeY
         qIsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985321; x=1798590121;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PID59KjFb4kMRfvnKxZ20MtUsr8yWZ4nm1y1q/AL/uw=;
        b=CAhu3JAH0CntgEpcIwPV7BkiF+tvSVNU3N6TeLwQudU5WWglEXfZ4dM7c58UyoGfYW
         tCWrP358ctBhPHUd6m+NWwJJyF6QVMU8mZpCpzDLKkkOk4/4kRdWOYjnC/8H7WUAazDO
         K7EKmEIufORrz4C1iGXSt1xGLRCgI+/zR2p3qroH/6GANPwvtEOBVRkxGFpfYfvcpS5Y
         sYmrN715ZLf87ly9aBQtU4CG0nI9DBeQmfmIx2E1WgUvGD7y4+BVp8pLs1U4iyCRkIfN
         7/q34zGk+CNysEeQ6F54uBJrECefHZWpEtH2mcvlEZ2YFxb5QubF5TktlpMt5p+6sjR/
         n4LQ==
X-Forwarded-Encrypted: i=1; AL+hErE/WmezjKZyXXvkV5XBe68uNjPcepyAZDLGfBOMCAzywOZAUpNcjkdVqY6N6FOLQFAp88Ijb1hca1FMA5FIt/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFrtnj/H2MkM8KoTOXyPz7dhriuYw9o/MIiBBYyzWRnQ3NaOXfZ
	LfozjTy8ZQ9eAqMhSesNOVD0vizNZ6co/YUnP7MBM6PrMNZszkxBWlhJS/U4EJ7CwJy3zs2GnQ8
	Yp4/HY81DO8Nt6IYzfDqwKwC1mg==
X-Received: from dyrv48.prod.google.com ([2002:a05:7300:8ab0:b0:38a:dca6:1ac6])
 (user=almasrymina job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:7300:d505:b0:38a:9316:a3c7 with SMTP id 5a478bee46e88-38b18309a11mr5092141eec.21.1797985321071;
 Tue, 22 Dec 2026 16:22:01 -0800 (PST)
Date: Wed, 23 Dec 2026 00:21:56 +0000
In-Reply-To: <20261223002159.724622-1-almasrymina@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261223002159.724622-1-almasrymina@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223002159.724622-2-almasrymina@google.com>
Subject: [PATCH v5 1/4] vfio: selftests: Add vfio_pci_find_ram_bar() helper
From: Mina Almasry <almasrymina@google.com>
To: Alex Williamson <alex@shazbot.org>, kvm@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Cc: Mina Almasry <almasrymina@google.com>, David Matlack <dmatlack@google.com>, 
	Vipin Sharma <vipinsh@google.com>, Shuah Khan <shuah@kernel.org>, Matt Evans <matt@ozlabs.org>, 
	Raghavendra Rao Ananta <rananta@google.com>, Samiullah Khawaja <skhawaja@google.com>
Content-Type: text/plain; charset="UTF-8"

Add vfio_pci_find_ram_bar() to libvfio to locate a BAR (or range within
a BAR) of at least min_size bytes that is backed by RAM and can be
safely read and written without device-specific side effects.

Detection is backed by a table of known devices, starting with QEMU's
pci-testdev (1b36:0005) BAR 2 when configured with membar=<size> and
membar-backed=on. To verify that a matched BAR is actually backed by
RAM (catching pci-testdev configured without membar-backed=on instead of
failing later in callers), temporarily enable PCI_COMMAND_MEMORY if
needed, write and read back complementary patterns via readl()/writel()
while restoring the original value, and restore PCI_COMMAND_MEMORY
afterward.

Suggested-by: David Matlack <dmatlack@google.com>
Cc: David Matlack <dmatlack@google.com>
Cc: Matt Evans <matt@ozlabs.org>
Cc: Vipin Sharma <vipinsh@google.com>
Signed-off-by: Mina Almasry <almasrymina@google.com>
---
v4 -> v5:
- Rename mem_bar -> ram_bar throughout and vfio_pci_mem_bar_verify() ->
  vfio_pci_bar_is_ram(), per David Matlack.
- Return 0 / -ENOENT instead of bool from vfio_pci_find_ram_bar(), per
  David Matlack.
- Use readl()/writel() instead of READ_ONCE()/WRITE_ONCE(), per David
  Matlack.
- Use vfio_pci_cmd_set()/vfio_pci_cmd_clear() instead of raw
  vfio_pci_config_writew(), per Vipin Sharma.

---
 .../lib/include/libvfio/vfio_pci_device.h     |  10 ++
 .../selftests/vfio/lib/vfio_pci_device.c      | 127 ++++++++++++++++++
 2 files changed, 137 insertions(+)

diff --git a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
index 0fc03bb794481..c9e59ab45de38 100644
--- a/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
+++ b/tools/testing/selftests/vfio/lib/include/libvfio/vfio_pci_device.h
@@ -15,6 +15,13 @@ struct vfio_pci_bar {
 	void *vaddr;
 };
 
+struct vfio_pci_ram_bar {
+	struct vfio_pci_bar *bar;
+	void *vaddr;
+	u64 offset;
+	u64 size;
+};
+
 struct vfio_pci_device {
 	const char *bdf;
 	int fd;
@@ -164,6 +171,9 @@ static inline bool vfio_pci_device_match(struct vfio_pci_device *device,
 		(device_id == vfio_pci_config_readw(device, PCI_DEVICE_ID));
 }
 
+int vfio_pci_find_ram_bar(struct vfio_pci_device *device, u64 min_size,
+			  struct vfio_pci_ram_bar *ram_bar);
+
 const char *vfio_pci_get_cdev_path(const char *bdf);
 
 void vfio_pci_group_setup(struct vfio_pci_device *device, const char *bdf);
diff --git a/tools/testing/selftests/vfio/lib/vfio_pci_device.c b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
index 4165abc1a1281..4da58b7345513 100644
--- a/tools/testing/selftests/vfio/lib/vfio_pci_device.c
+++ b/tools/testing/selftests/vfio/lib/vfio_pci_device.c
@@ -13,12 +13,14 @@
 #include <sys/mman.h>
 
 #include <linux/align.h>
+#include <linux/io.h>
 #include <linux/iommufd.h>
 #include <linux/kernel.h>
 #include <linux/limits.h>
 #include <linux/log2.h>
 #include <linux/mman.h>
 #include <linux/overflow.h>
+#include <linux/pci_ids.h>
 #include <linux/sizes.h>
 #include <linux/types.h>
 #include <linux/vfio.h>
@@ -243,6 +245,131 @@ static void vfio_pci_bar_unmap_all(struct vfio_pci_device *device)
 	}
 }
 
+#define PCI_DEVICE_ID_REDHAT_TEST	0x0005
+
+struct vfio_pci_ram_bar_desc {
+	u16 vendor_id;
+	u16 device_id;
+	u8 bar_index;
+	u64 offset;
+	u64 size;
+};
+
+static const struct vfio_pci_ram_bar_desc ram_bar_descs[] = {
+	/* QEMU pci-testdev with membar=<size>,membar-backed=on */
+	{
+		.vendor_id = PCI_VENDOR_ID_REDHAT,
+		.device_id = PCI_DEVICE_ID_REDHAT_TEST,
+		.bar_index = 2,
+	},
+};
+
+static bool vfio_pci_bar_is_ram(struct vfio_pci_device *device,
+				void *vaddr, u64 size)
+{
+	static const u32 patterns[] = { 0x5a5a5a5a, 0xa5a5a5a5 };
+	bool mem_enabled;
+	bool ok = true;
+	u32 orig;
+	size_t i;
+
+	if (size < sizeof(u32))
+		return false;
+
+	VFIO_ASSERT_TRUE(IS_ALIGNED((uintptr_t)vaddr, sizeof(u32)));
+
+	mem_enabled = vfio_pci_config_readw(device, PCI_COMMAND) &
+		      PCI_COMMAND_MEMORY;
+	if (!mem_enabled)
+		vfio_pci_cmd_set(device, PCI_COMMAND_MEMORY);
+
+	orig = readl(vaddr);
+	for (i = 0; i < ARRAY_SIZE(patterns); i++) {
+		writel(patterns[i], vaddr);
+		if (readl(vaddr) != patterns[i]) {
+			ok = false;
+			break;
+		}
+	}
+	writel(orig, vaddr);
+
+	if (!mem_enabled)
+		vfio_pci_cmd_clear(device, PCI_COMMAND_MEMORY);
+
+	return ok;
+}
+
+/**
+ * vfio_pci_find_ram_bar() - Find a RAM-backed BAR range on a device
+ * @device: Device to search.
+ * @min_size: Minimum usable range size in bytes.
+ * @ram_bar: Output descriptor populated when a matching BAR range is found.
+ *
+ * Locate a BAR (or range within a BAR) of at least @min_size bytes from the
+ * table of known devices whose BAR is backed by RAM and can be read and
+ * written without side effects. Validate that the BAR behaves like RAM via a
+ * write/read-back check while temporarily enabling memory decode if needed.
+ *
+ * Return: 0 on success, or -ENOENT if no matching RAM-backed BAR range was
+ * found.
+ */
+int vfio_pci_find_ram_bar(struct vfio_pci_device *device, u64 min_size,
+			  struct vfio_pci_ram_bar *ram_bar)
+{
+	const u32 rw_mmap_flags = VFIO_REGION_INFO_FLAG_MMAP |
+				  VFIO_REGION_INFO_FLAG_READ |
+				  VFIO_REGION_INFO_FLAG_WRITE;
+	size_t i;
+
+	for (i = 0; i < ARRAY_SIZE(ram_bar_descs); i++) {
+		const struct vfio_pci_ram_bar_desc *desc = &ram_bar_descs[i];
+		struct vfio_pci_bar *bar;
+		void *vaddr;
+		u64 size;
+
+		if (!vfio_pci_device_match(device, desc->vendor_id,
+					   desc->device_id))
+			continue;
+
+		VFIO_ASSERT_LT(desc->bar_index, PCI_STD_NUM_BARS);
+		bar = &device->bars[desc->bar_index];
+
+		if ((bar->info.flags & rw_mmap_flags) != rw_mmap_flags)
+			continue;
+
+		VFIO_ASSERT_NOT_NULL(bar->vaddr);
+
+		if (bar->info.size <= desc->offset)
+			continue;
+
+		size = bar->info.size - desc->offset;
+		if (desc->size)
+			size = min(size, desc->size);
+
+		if (size < min_size)
+			continue;
+
+		vaddr = bar->vaddr + desc->offset;
+		if (!vfio_pci_bar_is_ram(device, vaddr, size)) {
+			dev_info(device,
+				 "BAR %u offset 0x%llx failed RAM check\n",
+				 desc->bar_index,
+				 (unsigned long long)desc->offset);
+			continue;
+		}
+
+		*ram_bar = (struct vfio_pci_ram_bar){
+			.bar = bar,
+			.vaddr = vaddr,
+			.offset = desc->offset,
+			.size = size,
+		};
+		return 0;
+	}
+
+	return -ENOENT;
+}
+
 void vfio_pci_config_access(struct vfio_pci_device *device, bool write,
 			    size_t config, size_t size, void *data)
 {
-- 
2.98.0.rc2.307.g244b56dba8-goog

