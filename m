Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796001838;
	b=r3ExHUYesZLndS2YHKYNekEtST4b9cJwLoeRQMIo11wOqx0hYVOaGqSKSWlVWTIUJIAn
	 gRPpaEIJauu4e5z5TGuByLtnLZmIACVlv88Xd2QGf9B8+/bLyAPWeDnZ9e/OKRP/cauy/
	 9ksFDx2qziFQpId4q9AkYc7MjIBYMQ9s9TANn5RZ+okzNAkeqfTQv4FJMGbh5CbXhBm3o
	 8y8JwBi7760ha68bBvUGnZ2i9k3l6hVXMuIy4DXBN+KGIG9SVZOKSp0hAFXJkQ+ny26Sc
	 5hrMhCouVqxjmHN2ik6piXHqXPp54dizIWUmir5WDWujKJ19m3k4ufIBsdCBCZW2Kzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796001838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
	b=QRX3kegSguJlsCugazGadqWWbNSa0R7QvVQ25rwbGf+Mv4KII/6NsdKjlZdb4csOq+t3
	 kfftH9drlzK5O4WcBG+SNu+sfhES8bNuMF5wIaf/UDepV1S1r3agCMZ1o6bzblbWIQUhE
	 +/soRJfhDh8LjJvVQKP+tb+u9Gq46+pFQcY3QVbn/G4jrvh24xRUD7QSXQ9XwSJsa9957
	 UkTzupoyF5u5+/IsT9//Y1iAph2Unx2WDeQF4Uu+6KWE/HqM1HDeRh4Fj3YnKVW/0TwLL
	 BWmpsI+s0jSQhG0pCXhzyFXZQnsAC+aVRTQCW2FhguY7fnMrIuaLpQe7l/PLGpZtc5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5rETZch;
	arc=none smtp.remote-ip=209.85.216.69
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44350606A33C
	for <linux-kselftest@vger.kernel.org>; Mon, 30 Nov 2026 01:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44350606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=W5rETZch
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b58410c467so316087a91.1
        for <linux-kselftest@vger.kernel.org>; Sun, 29 Nov 2026 17:23:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796001838; x=1796606638; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=W5rETZchZB7FRs9uj0YEvA0SsGI3BMFY15Y4uSfnSGfw2nv/NkSGLI9ATJnTQT1m81
         6b4O0i5WRVvaKKgBEytL11BVs3orGBmuBVVb+jDE5hg8V2PdU1WPjGYSktPNesxBb/F/
         mWs/kf8x/2JDglOh4oRtTG5cCLqwNZ+/7dnmLbINYa8iXk+61mDmHsqc07m1zAAf2sBd
         ApFihnekx+tSgpedm1A9N/jEhuLyVq3FL+eeNKQBLAZm8dmpT3FzL7OaHIPuY88rj3pV
         US9zTtcJ+IBQvhdx9v2gx3ZTyStzz2idgBz4ul+XXi20j8nTQMh/P5SCPcfaFSU4ohER
         wxhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796001838; x=1796606638;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AFOctNE3XnZ2ERSW/5OX/G3q0QJMwg6/Bckqnv03Lo=;
        b=qC0cdyb7X0N6iNabwRnYEcAfOH8DPzGQVwosSIaCRufvou7s+1ULR9pll+VxIYwp2A
         k9uhrSjRnIGfjYVDxbmm2kaexV7eSFz/7F6FKUFLr9/W9ED5BCEwUpvQqOaxWgICBZcc
         blwPw54U2cgmOInAzFUWqaz7zKOafcCeqrGNvvqhF0AWSO/om2vk8LgHLL8YD9ubuKTk
         7dF7RHurvxO6dn/LDWKaV/CWGfWIEt4TD6XNQojlP59YylfmJekFeM8k4ZE+41TmvxHs
         W3wNJsCJ9ImFFd0uhvfVGtlPMPw7qzBcM4Um6cc/yNJj0NHX18N7l+EnCfaJgibCTk8E
         hlvA==
X-Forwarded-Encrypted: i=1; AL+hErEtlQSgn12GRgskkWkpzLWCXdo2Vzg35PHPTRMvzCAh54fgsESDj5XJfHyUZFxk3czKMwm6+is24HvcdNXqOUk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+OQCDorozFbxT7Y2PQqjxJayBz15FTDieFbF3epK/gyphXwVM
	oFGJKwFeBkHauQNFWAV48zHfdbevRkazExtu9IO3xhD310Hy6rKkCm2K6idlniMvOSFbtvmTlDp
	w4WKVOu4+f7jwsRSO0J09qiE+/A==
X-Received: from pjzt15.prod.google.com ([2002:a17:90b:58f:b0:3b4:2ee8:7fa7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2f8c:b0:3b0:b556:ba9b with SMTP id 98e67ed59e1d1-3b41c9b227fmr29702469a91.23.1796001837275;
 Sun, 29 Nov 2026 17:23:57 -0800 (PST)
Date: Mon, 30 Nov 2026 01:23:50 +0000
In-Reply-To: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130012354.1894611-1-souravpanda@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130012354.1894611-2-souravpanda@google.com>
Subject: [RFC PATCH 1/5] dax/device: validate mmap offset alignment against dev_dax->align
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

__check_vma() requires the start and end of a device-dax mapping to be
aligned to dev_dax->align, but it never looks at the file offset.  A
caller that supplies an aligned address, either as a hint that happens
to be honoured or with MAP_FIXED, together with an offset that is only
page aligned gets a mapping.  Its PMD and PUD faults then resolve to a
physical address that is not aligned to the fault size.

Reject offsets that are not a multiple of dev_dax->align at mmap() time.
Also make the PMD and PUD fault handlers refuse to install an entry for
an unaligned physical address, as a backstop in case an aligned offset
still translates to one.

Fixes: dee410792419 ("/dev/dax, core: file operations and dax-mmap")
Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/dax/device.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/drivers/dax/device.c b/drivers/dax/device.c
index e52f4886fbaa4..9c956085d9122 100644
--- a/drivers/dax/device.c
+++ b/drivers/dax/device.c
@@ -14,8 +14,8 @@
 #include "bus.h"
 
 static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
-		       unsigned long start, unsigned long end, struct file *file,
-		       const char *func)
+		       unsigned long start, unsigned long end, pgoff_t pgoff,
+		       struct file *file, const char *func)
 {
 	struct device *dev = &dev_dax->dev;
 	unsigned long mask;
@@ -39,6 +39,12 @@ static int __check_vma(struct dev_dax *dev_dax, vma_flags_t flags,
 				mask);
 		return -EINVAL;
 	}
+	if (pgoff & (mask >> PAGE_SHIFT)) {
+		dev_info_ratelimited(dev,
+				     "%s: %s: fail, unaligned offset (%#lx, %#lx)\n",
+				     current->comm, func, pgoff, mask >> PAGE_SHIFT);
+		return -EINVAL;
+	}
 
 	if (!file_is_dax(file)) {
 		dev_info_ratelimited(dev,
@@ -54,7 +60,7 @@ static int check_vma(struct dev_dax *dev_dax, struct vm_area_struct *vma,
 		     const char *func)
 {
 	return __check_vma(dev_dax, vma->flags, vma->vm_start, vma->vm_end,
-			   vma->vm_file, func);
+			   vma->vm_pgoff, vma->vm_file, func);
 }
 
 static void dax_set_mapping(struct vm_fault *vmf, unsigned long pfn,
@@ -148,7 +154,7 @@ static vm_fault_t __dev_dax_pmd_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pmd_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PMD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -194,7 +200,7 @@ static vm_fault_t __dev_dax_pud_fault(struct dev_dax *dev_dax,
 
 	pgoff = linear_page_index(vmf->vma, pud_addr);
 	phys = dax_pgoff_to_phys(dev_dax, pgoff, PUD_SIZE);
-	if (phys == -1) {
+	if (phys == -1 || !IS_ALIGNED(phys, fault_size)) {
 		dev_dbg(dev, "pgoff_to_phys(%#lx) failed\n", pgoff);
 		return VM_FAULT_SIGBUS;
 	}
@@ -283,8 +289,8 @@ static int dax_mmap_prepare(struct vm_area_desc *desc)
 	 * fault time.
 	 */
 	id = dax_read_lock();
-	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end, filp,
-			 __func__);
+	rc = __check_vma(dev_dax, desc->vma_flags, desc->start, desc->end,
+			 desc->pgoff, filp, __func__);
 	dax_read_unlock(id);
 	if (rc)
 		return rc;
-- 
2.56.1.839.g22a8290db9-goog

