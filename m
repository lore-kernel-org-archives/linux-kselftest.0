Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797802899;
	b=yMrkdN1MLa7nZC3jNx6BaDvDEexNl3VsVmHzGhJXdp06XiwKFubEtzsi2jvv948yc90w
	 M+YDTz/Jnlxl4kCCcSkst6rQq9+JTlrtnj5LSrqv7hD41G58P2beMDoVcyAPX9k7zlJhO
	 Xp/mFHl5tvZztD621bG211UfXk9eDpKlxrOb6escyqnJ2hO4kL+37qpaow4CfxC11eLhs
	 pxQHrjQuQgtfOMzO0FB2Gl+c4bEwhmBBtr687JsehNXCPKVQ2XxagkpHuQvQ+Ol9mLwA1
	 WAbCznS01A5mopcTPDmzbluq3wVrZfgx6pKtbDUgHSUR4heH6G5vaQkJMrnJK3D9AZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797802899;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
	b=QDBKkCNgj67nP3QRYHqkXi7hvFpBaLTKuPkrPjRxV5nPJSlsTRHYkXd67XniDVx9PfXm
	 csg1QuNYYWowo/ro7gEIoXfT5ntHd6YZVEnV8VZLEPxW/WkUEwaqCkmYJNFbyMpH+FCsp
	 KAMF3hnsVmWoCz6CxKUlV8caB7gt1se9Erh9wmB6PIKjVvWsM0KGB1w6SsLGRLp7yMjm9
	 tKutpgqzDYGtjOqbfCaw36bgJJHykhiz6xRmyJIZXMK/DyKYxKIqCdDHyv0811WfQp5uY
	 x3f/A8BfaJSYMNx0UA6H/q3u6o4VUiS2yzpwlqCz0FnCug9x1h+fXJEwc0mcN/SIn9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UcmUvYj5;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196EF606A690
	for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 21:41:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 196EF606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=UcmUvYj5
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso2038660f8f.2
        for <linux-kselftest@vger.kernel.org>; Sun, 20 Dec 2026 13:41:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797802896; x=1798407696; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=UcmUvYj5sqCIH7Y0S7hFazUlfWAa0Rzt/3I2tKsUbn7xC4BvrTGMAjKx+gtVWVGf0s
         YVsnh/xH9LKqyMXCG2qo3JnLDKKYgN7rnJYdrjw5xhynTZhFWtlSpDQOGil0Hjr5EO6y
         qOsnzMp0/78Ikl8LNXoSPxQZUTQ04QV5rQQR0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797802896; x=1798407696;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pvbOfzYxFxWTAHSAzylkPJimzdke4lUTigL0dQ5Auy4=;
        b=mWff+cnJ8CQdRvjko+nzUOdDefEsq/yrJakThiRXfnvh5zO7D9hD5y+Y129997Fpph
         q3Xz1hfYju4cRrB+2zdBnCoODcIXtwy/z4RO2xCc64wKA80TcP9swyR26mGf/8T1Ha5k
         CdMlp9w+GNvdseCoD3KGqVDkWeOCOnky3GLDfD9I/8GYbaYNfnMiO/ZlkvB++kUiMZDE
         Pjc/LyqFOj6uhSWCVGgCm5G82JIfW46idpRJ+isOrod6P1PHswqGorTXcljODbvUmfQX
         8uiso/iAuHFG6TGY9oi56EUleU+lrv/H+KU52sFRHlYcSkexIXp0S89mTCNafQEL3l24
         ATdA==
X-Forwarded-Encrypted: i=1; AL+hErHYkrbODGqjBxpZBnBsXFD0MKyw4MV+UED/D1TAn2aTgyiTpL4bE+2uGWF8BxTZ7CWPMKl+l2qsAGIJcm1BfcE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpoRLIzBFruXwHPHPtu38mbK0rWcF80yOK5BuNg0BZVPTqIilS
	cjTiwKsa6Z7K4mHhMN9xvL/PYNpG3NAfJQD3OdxlRpR2yprukLplEXF1iFC+IZhZVfQ=
X-Gm-Gg: AZFdTZe3MiwucqnB9RenNrHtFzDg7hXcCL09zcVqUOoHy4flSpXcljMTxH4p3jaPQHH
	KhbUGbIDR5q4yQOw/m/ZPiP/CfGQrku36A5rMnc9jRvfaftcR7wrbLQ6grvcrt5Ydm2+Z4ZbfzH
	RRQNLBcM3D1xkkvsDjKTuk0rh0BsDEeCF8FX5M8cK4QkuRfcbemlQa+R+8vQauYDxRDbYqreL9t
	uxgWOB/8Xde6IOAg7AN3/67EJW6MJjSEluNzOOlrW7NFOz7Nhi964wA/ay5/RQBGEoiPzuTqydM
	Y9CoTDHokvR14+XLykaxW/1cGE5F6rF56uI+BonI1aWgNRO8+OmUdFkjd0zMwut6EkXyaO+FIRq
	b3SQWj+6c6V+IdHbcAj8OfHdeF7TYNR4lne4y6A5le+VHHEV/MthOUkEFhMv+pDWHHdBwrfXqhy
	hFTWO3cxAhGSEE+OGPz3ZJKQLk9Z9q/cBGYBlQuxId5ZtXOSbwh3uB9JEkTZAYVjlZHloRacghV
	oLhupPtvhfVzq9b3ZoPosW3I4TskzP48ZmF+lqlkcCFnWu/O8cJJiIuqDMtG7HH5NUJOrvP488I
	szrWskCATSu1NKw01t9aQ8xQwNF8pMCbwksLN9vUvCPfHS3N+iyw/vJ18otOzwBiNVUXuGpRxeY
	iPyziGIrZC6th789S8ltKPEZzKpMozlXLelaPGHHBWggLKtm/hm1TKtQGCtbRAgAwOMEgAsY36O
	xhbRrCS/dlmJpmiCNqzPVl694yZzvy7khmo1hQcH1vL/dIApFTU6aXuuz76fHFq/xliqxo6dd6L
	TfGa7PBBfpHxQn/3LYu6020dA+yteQGPAcA2Atl7N8=
X-Received: by 2002:a05:6000:3103:b0:4ef:920d:4d5b with SMTP id ffacd0b85a97d-4ef920d4e71mr5150774f8f.32.1797802896392;
        Sun, 20 Dec 2026 13:41:36 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee141a31dsm12679302f8f.29.2026.12.20.13.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 13:41:34 -0800 (PST)
Date: Sun, 20 Dec 2026 13:41:33 -0800
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>, Mike Rapoport <rppt@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>
Cc: Alexander Graf <graf@amazon.com>, Baoquan He <baoquan.he@linux.dev>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>, liveupdate@lists.linux.dev,
	linux-mm@kvack.org, linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
	kernel-team@meta.com, Breno Leitao <leitao@debian.org>,
	sashiko-bot@kernel.org
Subject: [PATCH v3 6/8] kho: report how much handover memory is preserved and
 restored
Message-ID: <5503b3e719928702d49b24044d19b899fecd7666.1797802756.git.chris@chrisdown.name>
References: <cover.1797802756.git.chris@chrisdown.name>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1797802756.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Most memory the previous kernel preserved stays reserved until its user
restores it through KHO, either to use it again or to free it. If
nothing does, it stays reserved for as long as the kernel runs. On a
hypervisor host that can be gigabytes, but amusingly nothing really
shows it reliably. The host simply has less memory than it should, which
is not exactly obvious.

All preserved memory is reserved in kho_preserved_memory_reserve(), and
everything restored through KHO goes through kho_restore_page(), so KHO
can count both easily. Add preserved_size and restored_size, in bytes,
to /sys/kernel/kho/incoming/.

For example, after a live update preserving a 64 MiB memfd:

                     preserved_size  restored_size
    before retrieval       67403776           8192
    after finish           67403776       67395584

The 8 KiB left are the incoming KHO FDT and LUO's FLB header.
reserve_mem regions are also used in place, so only count them in
preserved_size.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/ABI/testing/sysfs-kernel-kho | 16 ++++++++++++++++
 Documentation/admin-guide/mm/kho.rst       |  3 +++
 kernel/liveupdate/kho_core.c               | 16 ++++++++++++++++
 kernel/liveupdate/kho_internal.h           |  2 ++
 kernel/liveupdate/kho_sysfs.c              | 16 ++++++++++++++++
 5 files changed, 53 insertions(+)

diff --git a/Documentation/ABI/testing/sysfs-kernel-kho b/Documentation/ABI/testing/sysfs-kernel-kho
index f485c8fd994a..d78f25907efa 100644
--- a/Documentation/ABI/testing/sysfs-kernel-kho
+++ b/Documentation/ABI/testing/sysfs-kernel-kho
@@ -9,3 +9,19 @@ Description:	read only
 		           the walk of its preserved memory map.
 		"failed"   The kernel rejected the handover.
 Users:		system monitoring
+
+What:		/sys/kernel/kho/incoming/preserved_size
+What:		/sys/kernel/kho/incoming/restored_size
+Date:		Dec 2026
+Contact:	liveupdate@lists.linux.dev
+Description:	read only
+		Bytes preserved by the previous kernel and bytes restored
+		through KHO, respectively. Both are 0 if no handover was
+		passed. If the handover failed while the preserved memory
+		map was being walked, preserved_size counts the memory
+		reserved before the failure, which stays reserved.
+
+		Memory that is used in place rather than restored, such
+		as a reserve_mem region, is counted in preserved_size but
+		never in restored_size.
+Users:		system monitoring
diff --git a/Documentation/admin-guide/mm/kho.rst b/Documentation/admin-guide/mm/kho.rst
index 51ecf29599b8..d278d1372ed4 100644
--- a/Documentation/admin-guide/mm/kho.rst
+++ b/Documentation/admin-guide/mm/kho.rst
@@ -100,6 +100,9 @@ sysfs Interfaces
 ``/sys/kernel/kho/incoming/state``
     Status of the incoming KHO handover.
 
+``/sys/kernel/kho/incoming/preserved_size`` and ``restored_size``
+    Bytes preserved by the previous kernel and bytes restored through KHO.
+
 See Documentation/ABI/testing/sysfs-kernel-kho for the sysfs ABI.
 
 debugfs Interfaces
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 064ad54c8e91..edcaa108e7d3 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -103,6 +103,8 @@ struct kho_in {
 	char previous_release[__NEW_UTS_LEN + 1];
 	u32 kexec_count;
 	enum kho_incoming_state state;
+	unsigned long preserved_pages;
+	atomic_long_t restored_pages;
 	struct kho_debugfs dbg;
 	struct kho_radix_tree radix_tree;
 };
@@ -546,6 +548,7 @@ static struct page *kho_restore_page(phys_addr_t phys, bool is_folio,
 		kho_init_pages(page, nr_pages);
 
 	adjust_managed_page_count(page, nr_pages);
+	atomic_long_add(nr_pages, &kho_in.restored_pages);
 	return page;
 }
 
@@ -644,6 +647,7 @@ static int __init kho_preserved_memory_reserve(unsigned long key, void *data)
 	info.magic = KHO_PAGE_MAGIC;
 	info.order = order;
 	page->private = info.page_private;
+	kho_in.preserved_pages += 1UL << order;
 
 	return 0;
 }
@@ -1789,6 +1793,18 @@ enum kho_incoming_state kho_in_state(void)
 	return kho_in.state;
 }
 
+unsigned long kho_in_preserved_size(void)
+{
+	return kho_in.preserved_pages << PAGE_SHIFT;
+}
+
+unsigned long kho_in_restored_size(void)
+{
+	unsigned long pages = atomic_long_read(&kho_in.restored_pages);
+
+	return pages << PAGE_SHIFT;
+}
+
 static void __init kho_in_kexec_metadata(void)
 {
 	struct kho_kexec_metadata *metadata;
diff --git a/kernel/liveupdate/kho_internal.h b/kernel/liveupdate/kho_internal.h
index e0eec4260d4d..d3688819e204 100644
--- a/kernel/liveupdate/kho_internal.h
+++ b/kernel/liveupdate/kho_internal.h
@@ -29,6 +29,8 @@ enum kho_incoming_state {
 };
 
 enum kho_incoming_state kho_in_state(void);
+unsigned long kho_in_preserved_size(void);
+unsigned long kho_in_restored_size(void);
 
 #ifdef CONFIG_KEXEC_HANDOVER_DEBUGFS
 void kho_debugfs_init(void);
diff --git a/kernel/liveupdate/kho_sysfs.c b/kernel/liveupdate/kho_sysfs.c
index 8b9a70f171af..a252b4866c97 100644
--- a/kernel/liveupdate/kho_sysfs.c
+++ b/kernel/liveupdate/kho_sysfs.c
@@ -21,8 +21,24 @@ static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 }
 static struct kobj_attribute state_attr = __ATTR_RO(state);
 
+static ssize_t preserved_size_show(struct kobject *kobj,
+				   struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_preserved_size());
+}
+static struct kobj_attribute preserved_size_attr = __ATTR_RO(preserved_size);
+
+static ssize_t restored_size_show(struct kobject *kobj,
+				  struct kobj_attribute *attr, char *buf)
+{
+	return sysfs_emit(buf, "%lu\n", kho_in_restored_size());
+}
+static struct kobj_attribute restored_size_attr = __ATTR_RO(restored_size);
+
 static struct attribute *incoming_attrs[] = {
 	&state_attr.attr,
+	&preserved_size_attr.attr,
+	&restored_size_attr.attr,
 	NULL
 };
 
-- 
2.56.1

