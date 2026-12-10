Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906080;
	b=J01un+TIJ0WZpG7BFOU1cFVk2e7SJCAbd1DW2lL7DRqH8Mt4YUwoM6HKcseX+8KwM0oJ
	 UJ23azbShxID2IKZjgT92SsQ3Dr7XN2tQPcdfP7fDI38B787YsveZR4B74od64AQQB8h8
	 hLb3yxjaqXRbwVFIrsY4jCIRqFRWbtvhBQkyqOPihlvvtJ+2Qd7hbS9zRmvV5lwdGCdDx
	 bRUKqiydS/wBGpiCuaOAQ4CFnBgHsg9+zYBI5deuqEbB9FJRTwX7/WoVW6w6tAK9EYdGS
	 7CafXrf1yFpZPY3uuhUcKsywvndiYo9LihgxXn8JuovYkkmE9kgrb8bP3bLKZUC3qOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bxpri2nzpgg8ctDqwFrr2dGZUhk0fcjQYYzUY4CITMI=;
	b=lBmMsuVhzzwgPrj/isKKhQk95D6+5FH5H+m+102agR+8W0JjSzcTvunkxydjHyJjRqpR
	 URZ9+QT+xSK5xF31ujPe+gE/EBVe436nTu2DUWg1BEhaHcYg2sRmsaBWUah9AJLkpu/hu
	 hMX+QXO7WoLuKmvwSNaVspK/F4RbUZD12wCGaVNGDmOuFSfkY8NPHr9GaGpAzzj77cJVn
	 6ha4mDOVyNjukvqFT6A1vA0F/4c4kDdd6T4LgVbAkx1AH75OmBQU/L6g/eYxxuMO+gXwX
	 dAUEeWFJkJe0KvEb3lmASAzlKDcDVQZhGP/Du1neCZ7mwe6kDilGRByMYiXkEnpaaoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUYxfyFZ;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40D62606A327
	for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 12:34:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40D62606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YUYxfyFZ
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f0458cc9easo7056435ad.3
        for <linux-kselftest@vger.kernel.org>; Thu, 10 Dec 2026 04:34:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796906078; x=1797510878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bxpri2nzpgg8ctDqwFrr2dGZUhk0fcjQYYzUY4CITMI=;
        b=YUYxfyFZn63dmFyYrfI+VrHfTONwP04tMMmGLbWlNbb/lC5wOPHzMZliRY6HIPsv8S
         Ru13QwsTtvA8trwaQBezE9df4sEZjHS5yzeErcaSZ+2VEdMPPQkIseCf/Q/QWKGiu5Mk
         xi6rdGhhdLmiOxVxQF/Sm6mfumB8FweIwskp6Zj7W0Ro3tqwWuAUAfo2pbIS6N018Szh
         Ou3yu+c5/piFvPjLT5ANUNvdGGeX3xlLGxjoBkdimNtIo8abXTzJQDz71jjnkJTmDzmf
         plsLSXNHwd96ZoLrCNRlNHFu+kbyeUoOWrEzo+Y0BuF9qCLT5RXRnXGk/MdBwGJT08SU
         2shw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906078; x=1797510878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bxpri2nzpgg8ctDqwFrr2dGZUhk0fcjQYYzUY4CITMI=;
        b=M1Nh6S4ODmNxyB8x/CvdLQskeH8D1Mxs0g6lAHQ/TS6AwEGS5WrgBhFdK4qC+MUIfI
         VoXJH+ypmWVR8W5FX64a9zP5UgHIl2/OQgXzbW6JCGVrl/1qk6yfMlWiJZSMKvXk+CCm
         EieMDZU+YRaMeSWBD9sj1tgjLPxatYYfNmILJfNZ8M4T0TpsYuzFDGELdoYusGqH4H4+
         kLiKgLj36qo/svQwC8+tEd/0ehAYNihj9bZnq9cRcBGUVWr0EizYGcm2kLSSvV8wWbkK
         +01cn6/y+iizzrqoq6mkwo8CDA7a0VXR4Ocj8Ujl0/qoUFt2nJS+tOdUuygPmdj+m3RL
         YLTg==
X-Forwarded-Encrypted: i=1; AL+hErFE32YN+fu2n5umQtug1Rd2vl6UZd2NNA2ep5MMycnigzDMgHCaRewUo4Feano5/0rw1xNMEr2PXO3HAcV+j6c=@vger.kernel.org
X-Gm-Message-State: AB4q+uHE7wDsRtDhfV7jlJu5RLmKhZBnaMTAEYC+Qx4MHu4m0NQDilIL
	F3xOIM3rdJnL2ga/kzO87QAYOxw60Xl8hzo91PNJzq5GeVN8F5bI4j7Y
X-Gm-Gg: AZFdTZeRiIogOy8rwVWTt2uFUQ/ifkUwjUrSHkWdkKilamM3NpPO7ZHPVq0SI43S2WX
	ZCzf1boSGgXr8F92mqz0vqM551yRt/+Q84olOQRcXfYzXEP4CGvotvVGkzo2DGlKBP2URjkF7iP
	ElvFv8Ij8BF+IkUAq8fHTCnmjKirpd7vdDnyDeeBmQrXQPpirqe98nOJJCEo/YvoSvt+c1XxVbf
	2mw6dJnENCufSypPO08t4wCV29Kiebx9HcF+lnyYCamrAIg6iZzA+vYzoWTWIoK/057tNnJXcgf
	fyhXfOEZ8HFMWGeUS9E0ZlMYu/q3Wsc873osSTJXVG0DcCRAg/ZLLXH2IBV0xmMU21FsOyG0xiH
	wLEVkbuH90oosSO0xyF64THJxDKhtT3xORrIIUBnbbfV7gLAlrqE03LLm3l4ItDBBcyFHmGXuBl
	gcpNGm/Ty1JPMZFowYoPzw6eJjmX3BlszF1Znr0YHA5qKlSnRYV+bfu4vg7a1ANDC+gYC9aSKkE
	NTWVV9dGdVUY8PJWUzQpsNpK9924DmchjJsPal3PpXAmq43W/LJ8MfJxCiII0kSlldjSkMtf3hU
	amWKn1EKYbYyj3J95gBkWtp6SMBvnSeSQyDrh03fuiUVui/U/A==
X-Received: by 2002:a17:903:1c3:b0:2ea:1b9b:b938 with SMTP id d9443c01a7336-2f42c55f520mr62387705ad.55.1796906078496;
        Thu, 10 Dec 2026 04:34:38 -0800 (PST)
Received: from server227.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b585bsm39257835ad.22.2026.12.10.04.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:34:38 -0800 (PST)
From: Zxyan Zhu <zxyan0222@gmail.com>
To: Richard Cochran <richardcochran@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>,
	John Stultz <jstultz@google.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>
Cc: netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Miroslav Lichvar <mlichvar@redhat.com>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Russell King <rmk+kernel@armlinux.org.uk>,
	Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	Zxyan Zhu <zxyan0222@gmail.com>
Subject: [RFC net-next 1/3] ptp: add shared-memory mmap for physical PHC
Date: Thu, 10 Dec 2026 20:34:19 +0800
Message-Id: <20261210123421.2340826-2-zxyan0222@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210123421.2340826-1-zxyan0222@gmail.com>
References: <20261210123421.2340826-1-zxyan0222@gmail.com>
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

Add a generic PTP-core facility that exposes a per-PHC read-only
miscdevice (/dev/ptp_mmapN) carrying a phc_mmap_abi page, refreshed
periodically via the clock's cross-timestamp callback.  Userspace maps
the page once and reads the PHC time without a system call,
interpolating the last refreshed counter/time pair via the system
counter (cntvct_el0 on arm64, TSC on x86).

Drivers opt in by setting ptp_clock_info.has_mmap and implementing
getcrosststamp; the PTP core validates that the system counter can back
the shared page before exposing it.

Signed-off-by: Zxyan Zhu <zxyan0222@gmail.com>
---
 drivers/ptp/Makefile             |   2 +-
 drivers/ptp/ptp_clock.c          |   9 +
 drivers/ptp/ptp_mmap.c           | 317 +++++++++++++++++++++++++++++++
 drivers/ptp/ptp_mmap.h           |  18 ++
 drivers/ptp/ptp_private.h        |   3 +
 include/linux/ptp_clock_kernel.h |   5 +
 include/linux/timekeeping.h      |  17 ++
 include/uapi/linux/phc_mmap.h    |  32 ++++
 kernel/time/timekeeping.c        |   2 +
 9 files changed, 404 insertions(+), 1 deletion(-)
 create mode 100644 drivers/ptp/ptp_mmap.c
 create mode 100644 drivers/ptp/ptp_mmap.h
 create mode 100644 include/uapi/linux/phc_mmap.h

diff --git a/drivers/ptp/Makefile b/drivers/ptp/Makefile
index 0464a586bed2..2181f98730e9 100644
--- a/drivers/ptp/Makefile
+++ b/drivers/ptp/Makefile
@@ -3,7 +3,7 @@
 # Makefile for PTP 1588 clock support.
 #
 
-ptp-y					:= ptp_clock.o ptp_chardev.o ptp_sysfs.o ptp_vclock.o
+ptp-y					:= ptp_clock.o ptp_chardev.o ptp_sysfs.o ptp_vclock.o ptp_mmap.o
 ptp_kvm-$(CONFIG_X86)			:= ptp_kvm_x86.o ptp_kvm_common.o
 ptp_kvm-$(CONFIG_HAVE_ARM_SMCCC)	:= ptp_kvm_arm.o ptp_kvm_common.o
 obj-$(CONFIG_PTP_1588_CLOCK)		+= ptp.o
diff --git a/drivers/ptp/ptp_clock.c b/drivers/ptp/ptp_clock.c
index 67f53ab4df61..c52567c999d6 100644
--- a/drivers/ptp/ptp_clock.c
+++ b/drivers/ptp/ptp_clock.c
@@ -21,6 +21,7 @@
 #include <uapi/linux/sched/types.h>
 
 #include "ptp_private.h"
+#include "ptp_mmap.h"
 
 #define PTP_MAX_ALARMS 4
 #define PTP_PPS_DEFAULTS (PPS_CAPTUREASSERT | PPS_OFFSETASSERT)
@@ -473,6 +474,12 @@ struct ptp_clock *ptp_clock_register(struct ptp_clock_info *info,
 				    ptp, &ptp_perout_loopback_ops);
 	}
 
+	if (info->has_mmap) {
+		err = ptp_mmap_init(ptp);
+		if (err)
+			pr_warn("failed to initialize PHC mmap (%d)\n", err);
+	}
+
 	return ptp;
 
 no_pps:
@@ -541,6 +548,8 @@ int ptp_clock_unregister(struct ptp_clock *ptp)
 	if (ptp->pps_source)
 		pps_unregister_source(ptp->pps_source);
 
+	ptp_mmap_exit(ptp);
+
 	/* The final put, normally here, will invoke ptp_clock_release(). */
 	put_device(&ptp->dev);
 
diff --git a/drivers/ptp/ptp_mmap.c b/drivers/ptp/ptp_mmap.c
new file mode 100644
index 000000000000..cc79dfad54ef
--- /dev/null
+++ b/drivers/ptp/ptp_mmap.c
@@ -0,0 +1,317 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * PTP hardware clock shared-memory mmap (physical PHC).
+ *
+ * Adds a per-PHC miscdevice exposing a single read-only page in the
+ * phc_mmap_abi layout, refreshed periodically by the PTP core using the
+ * clock's cross-timestamp callback.  Userspace maps the page once and reads
+ * the PHC time without a system call, interpolating via the CPU counter.
+ */
+
+#include <linux/hrtimer.h>
+#include <linux/kref.h>
+#include <linux/math64.h>
+#include <linux/miscdevice.h>
+#include <linux/mm.h>
+#include <linux/module.h>
+#include <linux/slab.h>
+#include <linux/timekeeping.h>
+#include <linux/phc_mmap.h>
+
+#include "ptp_private.h"
+#include "ptp_mmap.h"
+
+#define PTP_MMAP_PERIOD_MS 10
+
+static int ptp_mmap_period_ms = PTP_MMAP_PERIOD_MS;
+module_param_named(ptp_mmap_period_ms, ptp_mmap_period_ms, int, 0644);
+MODULE_PARM_DESC(ptp_mmap_period_ms,
+		 "PHC shared-memory refresh period in ms (default 10)");
+
+struct ptp_mmap {
+	struct ptp_clock *ptp;
+	struct miscdevice miscdev;
+	struct hrtimer timer;
+	struct page *page;
+	struct phc_mmap_abi *abi;
+	struct kref kref;
+	struct mutex timer_lock;	/* serializes map/unmap against exit() */
+	atomic_t map_count;
+	bool removed;
+	char name[32];
+};
+
+static void ptp_mmap_free(struct kref *kref)
+{
+	struct ptp_mmap *m = container_of(kref, struct ptp_mmap, kref);
+
+	if (m->page)
+		__free_page(m->page);
+	kfree(m);
+}
+
+static void ptp_mmap_refresh(struct ptp_mmap *m)
+{
+	struct system_device_crosststamp xtstamp = { };
+	struct phc_mmap_abi *abi = m->abi;
+	struct timespec64 ts;
+	u32 seq;
+	int ret;
+
+	if (!abi || !m->ptp->info->getcrosststamp)
+		return;
+
+	ret = m->ptp->info->getcrosststamp(m->ptp->info, &xtstamp);
+	if (ret) {
+		WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_UNKNOWN);
+		return;
+	}
+
+	ts = ktime_to_timespec64(xtstamp.device);
+
+	/* seqlock write: even -> odd (update in progress) -> even */
+	seq = le32_to_cpu(READ_ONCE(abi->seq_count)) + 1;
+	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq));
+	smp_wmb();	/* publish seq_count before the data below */
+
+	WRITE_ONCE(abi->counter_value, cpu_to_le64(xtstamp.sys_counter.cycles));
+	WRITE_ONCE(abi->time_sec, cpu_to_le64(ts.tv_sec));
+	WRITE_ONCE(abi->time_frac_sec,
+		   cpu_to_le64(mul_u64_u64_div_u64(ts.tv_nsec, 1ULL << 63,
+						   NSEC_PER_SEC) << 1));
+	WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_SYNCHRONIZED);
+	smp_wmb();	/* publish the data before clearing seq_count */
+	WRITE_ONCE(abi->seq_count, cpu_to_le32(seq + 1));
+}
+
+static enum hrtimer_restart ptp_mmap_tick(struct hrtimer *t)
+{
+	struct ptp_mmap *m = container_of(t, struct ptp_mmap, timer);
+
+	ptp_mmap_refresh(m);
+	hrtimer_forward_now(t, ms_to_ktime(ptp_mmap_period_ms));
+
+	return HRTIMER_RESTART;
+}
+
+/* Start the refresh timer on the first mapping and stop it on the last
+ * unmapping.  The mutex serializes the start/stop against ptp_mmap_exit()
+ * and against concurrent map/unmap, so the timer is never armed after it
+ * has been cancelled.
+ */
+static void ptp_mmap_timer_start(struct ptp_mmap *m)
+{
+	mutex_lock(&m->timer_lock);
+	if (atomic_inc_return(&m->map_count) == 1 && !m->removed) {
+		ptp_mmap_refresh(m);
+		hrtimer_start(&m->timer, ms_to_ktime(ptp_mmap_period_ms),
+			      HRTIMER_MODE_REL_SOFT);
+	}
+	mutex_unlock(&m->timer_lock);
+}
+
+static void ptp_mmap_timer_stop(struct ptp_mmap *m)
+{
+	mutex_lock(&m->timer_lock);
+	if (atomic_dec_and_test(&m->map_count))
+		hrtimer_cancel(&m->timer);
+	mutex_unlock(&m->timer_lock);
+}
+
+static void ptp_mmap_vma_open(struct vm_area_struct *vma)
+{
+	struct ptp_mmap *m = vma->vm_private_data;
+
+	kref_get(&m->kref);
+}
+
+static void ptp_mmap_vma_close(struct vm_area_struct *vma)
+{
+	struct ptp_mmap *m = vma->vm_private_data;
+
+	ptp_mmap_timer_stop(m);
+	kref_put(&m->kref, ptp_mmap_free);
+}
+
+static const struct vm_operations_struct ptp_mmap_vm_ops = {
+	.open = ptp_mmap_vma_open,
+	.close = ptp_mmap_vma_close,
+};
+
+static int ptp_mmap_mmap(struct file *fp, struct vm_area_struct *vma)
+{
+	struct ptp_mmap *m = fp->private_data;
+	int ret;
+
+	if (READ_ONCE(m->removed))
+		return -ENODEV;
+
+	/* Read-only only; forbid upgrading to writable via mprotect(). */
+	if ((vma->vm_flags & (VM_READ | VM_WRITE)) != VM_READ)
+		return -EROFS;
+	vm_flags_clear(vma, VM_MAYWRITE);
+
+	if (vma->vm_end - vma->vm_start != PAGE_SIZE || vma->vm_pgoff)
+		return -EINVAL;
+
+	ret = vm_insert_page(vma, vma->vm_start, m->page);
+	if (ret)
+		return ret;
+
+	vma->vm_ops = &ptp_mmap_vm_ops;
+	vma->vm_private_data = m;
+	kref_get(&m->kref);
+	ptp_mmap_timer_start(m);
+
+	return 0;
+}
+
+static int ptp_mmap_open(struct inode *inode, struct file *fp)
+{
+	struct miscdevice *misc = fp->private_data;
+	struct ptp_mmap *m = container_of(misc, struct ptp_mmap, miscdev);
+
+	if (READ_ONCE(m->removed))
+		return -ENODEV;
+
+	fp->private_data = m;
+	kref_get(&m->kref);
+
+	return 0;
+}
+
+static int ptp_mmap_release(struct inode *inode, struct file *fp)
+{
+	struct ptp_mmap *m = fp->private_data;
+
+	kref_put(&m->kref, ptp_mmap_free);
+
+	return 0;
+}
+
+static const struct file_operations ptp_mmap_fops = {
+	.owner = THIS_MODULE,
+	.open = ptp_mmap_open,
+	.release = ptp_mmap_release,
+	.mmap = ptp_mmap_mmap,
+};
+
+/* Return true if the monotonic clocksource counter can be read directly
+ * from userspace for interpolation.
+ */
+static bool ptp_mmap_counter_valid(enum clocksource_ids cs_id)
+{
+	switch (cs_id) {
+	case CSID_ARM_ARCH_COUNTER:
+	case CSID_X86_TSC:
+		return true;
+	default:
+		return false;
+	}
+}
+
+/* Fill in the PHC mmap counter period fields so the reader can interpolate
+ * the stale counter_value up to "now" using the system counter.  Returns
+ * false if the system counter cannot be read from userspace.
+ */
+static bool ptp_mmap_set_counter(struct phc_mmap_abi *abi)
+{
+	struct system_time_snapshot snap;
+	u64 freq_hz;
+
+	ktime_get_snapshot_id(CLOCK_MONOTONIC, &snap);
+	if (!snap.valid)
+		return false;
+
+	freq_hz = ktime_get_system_counter_freq_hz(snap.mult, snap.shift);
+	if (!ptp_mmap_counter_valid(snap.cs_id) || !freq_hz)
+		return false;
+
+	WRITE_ONCE(abi->counter_period_shift, 0);
+	WRITE_ONCE(abi->counter_period_frac_sec,
+		   cpu_to_le64(div64_u64(1ULL << 63, freq_hz) << 1));
+
+	return true;
+}
+
+int ptp_mmap_init(struct ptp_clock *ptp)
+{
+	struct ptp_mmap *m;
+	struct phc_mmap_abi *abi;
+	int ret;
+
+	if (!ptp->info->getcrosststamp) {
+		dev_warn(&ptp->dev,
+			 "has_mmap set but no getcrosststamp callback\n");
+		return 0;
+	}
+
+	m = kzalloc(sizeof(*m), GFP_KERNEL);
+	if (!m)
+		return -ENOMEM;
+
+	m->ptp = ptp;
+	kref_init(&m->kref);
+	mutex_init(&m->timer_lock);
+	atomic_set(&m->map_count, 0);
+
+	m->page = alloc_page(GFP_KERNEL | __GFP_ZERO);
+	if (!m->page) {
+		ret = -ENOMEM;
+		goto err_free_m;
+	}
+	abi = page_address(m->page);
+	m->abi = abi;
+
+	/* Constant phc_mmap_abi fields, set once at init. */
+	WRITE_ONCE(abi->version, cpu_to_le16(1));
+	if (!ptp_mmap_set_counter(abi)) {
+		/* No system counter the PHC mmap reader can interpolate from;
+		 * don't expose a page that would stay UNKNOWN forever.
+		 */
+		ret = 0;
+		goto err_free_page;
+	}
+	/* Downgraded to SYNCHRONIZED only after a successful refresh. */
+	WRITE_ONCE(abi->clock_status, PHC_MMAP_STATUS_UNKNOWN);
+
+	hrtimer_setup(&m->timer, ptp_mmap_tick, CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
+
+	scnprintf(m->name, sizeof(m->name), "ptp_mmap%d", ptp->index);
+	m->miscdev.name = m->name;
+	m->miscdev.minor = MISC_DYNAMIC_MINOR;
+	m->miscdev.fops = &ptp_mmap_fops;
+
+	ret = misc_register(&m->miscdev);
+	if (ret)
+		goto err_free_page;
+
+	ptp->mmap = m;
+
+	return 0;
+
+err_free_page:
+	__free_page(m->page);
+err_free_m:
+	kfree(m);
+	return ret;
+}
+
+void ptp_mmap_exit(struct ptp_clock *ptp)
+{
+	struct ptp_mmap *m = ptp->mmap;
+
+	if (!m)
+		return;
+
+	ptp->mmap = NULL;
+
+	mutex_lock(&m->timer_lock);
+	WRITE_ONCE(m->removed, true);
+	hrtimer_cancel(&m->timer);
+	mutex_unlock(&m->timer_lock);
+
+	misc_deregister(&m->miscdev);
+
+	kref_put(&m->kref, ptp_mmap_free);
+}
diff --git a/drivers/ptp/ptp_mmap.h b/drivers/ptp/ptp_mmap.h
new file mode 100644
index 000000000000..bd970544ef3b
--- /dev/null
+++ b/drivers/ptp/ptp_mmap.h
@@ -0,0 +1,18 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+/*
+ * PTP hardware clock shared-memory mmap (physical PHC).
+ *
+ * Provides a per-PHC miscdevice whose single read-only page carries a
+ * vmclock_abi snapshot, letting userspace read the PHC time without a system
+ * call.  The PTP core drives a periodic hrtimer that refreshes the page via
+ * the clock's cross-timestamp callback.
+ */
+#ifndef __PTP_MMAP_H
+#define __PTP_MMAP_H
+
+struct ptp_clock;
+
+int ptp_mmap_init(struct ptp_clock *ptp);
+void ptp_mmap_exit(struct ptp_clock *ptp);
+
+#endif /* __PTP_MMAP_H */
diff --git a/drivers/ptp/ptp_private.h b/drivers/ptp/ptp_private.h
index 99e7eb241336..37011cbd3985 100644
--- a/drivers/ptp/ptp_private.h
+++ b/drivers/ptp/ptp_private.h
@@ -19,6 +19,8 @@
 #include <linux/bitmap.h>
 #include <linux/debugfs.h>
 
+struct ptp_mmap;
+
 #define PTP_MAX_TIMESTAMPS 128
 #define PTP_BUF_TIMESTAMPS 30
 #define PTP_DEFAULT_MAX_VCLOCKS 20
@@ -68,6 +70,7 @@ struct ptp_clock {
 	bool is_virtual_clock;
 	bool has_cycles;
 	struct dentry *debugfs_root;
+	struct ptp_mmap *mmap;	/* shared-memory vmclock_abi page */
 };
 
 #define info_to_vclock(d) container_of((d), struct ptp_vclock, info)
diff --git a/include/linux/ptp_clock_kernel.h b/include/linux/ptp_clock_kernel.h
index 56f6ab1855d3..94605f653f65 100644
--- a/include/linux/ptp_clock_kernel.h
+++ b/include/linux/ptp_clock_kernel.h
@@ -224,6 +224,11 @@ struct ptp_clock_info {
 	long (*do_aux_work)(struct ptp_clock_info *ptp);
 	int (*perout_loopback)(struct ptp_clock_info *ptp, unsigned int index,
 			       int on);
+	/* If set, the PTP core exposes /dev/ptp_mmapN and calls
+	 * getcrosststamp() periodically from an hrtimer (softirq
+	 * context), so that callback must not sleep.
+	 */
+	bool has_mmap;
 };
 
 struct ptp_clock;
diff --git a/include/linux/timekeeping.h b/include/linux/timekeeping.h
index efa9442aaeef..90c920c0ce77 100644
--- a/include/linux/timekeeping.h
+++ b/include/linux/timekeeping.h
@@ -288,6 +288,8 @@ static inline bool __must_check ktime_get_aux_ts64(clockid_t id, struct timespec
  * @cs_id:		Clocksource ID
  * @hw_csid:		Clocksource ID of the underlying hardware counter for derived
  *			clocksources which implement the read_snapshot() callback.
+ * @mult:		Cycle to nanosecond multiplier of the monotonic clocksource
+ * @shift:		Cycle to nanosecond divisor (power of two)
  * @clock_was_set_seq:	The sequence number of clock-was-set events
  * @cs_was_changed_seq:	The sequence number of clocksource change events
  * @valid:		True if the snapshot is valid
@@ -303,6 +305,8 @@ struct system_time_snapshot {
 	ktime_t			monoraw;
 	enum clocksource_ids	cs_id;
 	enum clocksource_ids	hw_csid;
+	u32			mult;
+	u32			shift;
 	u32			clock_was_set_seq;
 	u8			cs_was_changed_seq;
 	u8			valid;
@@ -366,6 +370,19 @@ extern int get_device_system_crosststamp(
  */
 extern void ktime_get_snapshot_id(clockid_t clock_id, struct system_time_snapshot *systime_snapshot);
 
+/* Recover the frequency of the monotonic clocksource from its cycle-to-ns
+ * factors, as returned in struct system_time_snapshot.  Returns 0 if it
+ * cannot be determined.
+ */
+static inline u64 ktime_get_system_counter_freq_hz(u32 mult, u32 shift)
+{
+	if (!mult)
+		return 0;
+
+	/* ns = cycles * mult >> shift  =>  freq = NSEC_PER_SEC * 2^shift / mult */
+	return ((u64)NSEC_PER_SEC << shift) / mult;
+}
+
 /*
  * Persistent clock related interfaces
  */
diff --git a/include/uapi/linux/phc_mmap.h b/include/uapi/linux/phc_mmap.h
new file mode 100644
index 000000000000..6e8b4a9c7c12
--- /dev/null
+++ b/include/uapi/linux/phc_mmap.h
@@ -0,0 +1,32 @@
+/* SPDX-License-Identifier: ((GPL-2.0 WITH Linux-syscall-note) OR BSD-2-Clause) */
+#ifndef _UAPI_LINUX_PHC_MMAP_H
+#define _UAPI_LINUX_PHC_MMAP_H
+
+#include <linux/types.h>
+
+/*
+ * Shared-memory layout of the physical-PHC page exposed at /dev/ptp_mmapN.
+ *
+ * Userspace maps the page once and reads the PHC time without a system
+ * call.  The non-constant fields are protected by the seq_count seqlock;
+ * the reader snapshots them under the lock and, to reduce staleness,
+ * interpolates counter_value up to "now" using the system counter
+ * (cntvct_el0 on arm64, rdtsc on x86).  The time is the raw PHC time in
+ * nanoseconds, as returned by the clock's cross-timestamp callback; its
+ * timescale is whatever the reader itself configured the PHC to.
+ */
+struct phc_mmap_abi {
+	__le16 version;		/* 1 */
+	__u8 clock_status;	/* PHC_MMAP_STATUS_*, refreshed with the data */
+#define PHC_MMAP_STATUS_UNKNOWN			0
+#define PHC_MMAP_STATUS_SYNCHRONIZED		1
+	__u8 counter_period_shift;	/* set once before publish */
+	__le32 seq_count;	/* seqlock; low bit means update in progress */
+	__le64 counter_value;
+	/* counter period in units of 1/2^(64 + counter_period_shift) second */
+	__le64 counter_period_frac_sec;	/* set once before publish */
+	__le64 time_sec;	/* seconds */
+	__le64 time_frac_sec;	/* units of 1/2^64 second */
+};
+
+#endif /* _UAPI_LINUX_PHC_MMAP_H */
diff --git a/kernel/time/timekeeping.c b/kernel/time/timekeeping.c
index be72cfd2b1ca..19f1fff06976 100644
--- a/kernel/time/timekeeping.c
+++ b/kernel/time/timekeeping.c
@@ -1305,6 +1305,8 @@ void ktime_get_snapshot_id(clockid_t clock_id, struct system_time_snapshot *syst
 
 		now = tk_clock_read_snapshot(&tk->tkr_mono, &chs);
 		systime_snapshot->cs_id = tk->tkr_mono.clock->id;
+		systime_snapshot->mult = tk->tkr_mono.clock->mult;
+		systime_snapshot->shift = tk->tkr_mono.clock->shift;
 
 		systime_snapshot->hw_cycles = chs.hw_cycles;
 		systime_snapshot->hw_csid = chs.hw_csid;
-- 
2.34.1

