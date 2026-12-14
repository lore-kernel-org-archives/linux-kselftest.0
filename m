Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217494;
	b=rlNfpGgdVV+ZE435MPYXg0yCPrRBm4Y0XqhumCwagakD0P/VU/JH9GwRdXsCB5KrCQZz
	 aKEi3ZpMmOhA5HXsI4JclGhKFYgQdanrAtXs4e4UpOph/TsOwiqJ4LPPNDWD9jRyBUJn0
	 EZhbQFSE3GBkIuI4djsyqzMyNyHUPyfZQREWfymDcxipWWOnegpHVTaCwedwFxjyA+wtg
	 amltZO17wY1coxgIVC9RtxjpdDfUqZnZau8TBQoEIRW8M4g7K3wa/NUF89K65ksZDigrC
	 q2qcwJEFsAThJogAt9IvwX7diPGHhp6oxfzpbamQHI9qcx68VsEXInu2O/Y75hiNnNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
	b=Od/dhrYCNycsfA5IL9/YaIBLPQr3l2dWAqfm0pGX4gvDk/emrRSefgkexgfwWkqLlR+P
	 hZB5IEFIoyPZ3KJu4boKSWkCka76rEfJAfmBKWxEe6A78C/FAce2K4JY9l5PddEgHXYnX
	 C59736yTkzXQCMe5RcaOj6oCImpIyvxLEqU4MoOpUHoDafBfLvvHD04sFnOVysZIKripy
	 BVoZP88iJwFYEG4rKDNcsaJk+T65aKsJEdmYVccWIXUccItFLEvGzVLt500eoXxYZ+DzI
	 1+agLR5YqhoBTnxcblAcvuDzaYGZCG/RbWeTANqbkYaxeOvbh5dmt2tj0rYxOKqlqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ktC3qmX5;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A0E606A6A7
	for <linux-kselftest@vger.kernel.org>; Mon, 14 Dec 2026 03:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39A0E606A6A7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--souravpanda.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ktC3qmX5
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-8645199e265so3037458a34.2
        for <linux-kselftest@vger.kernel.org>; Sun, 13 Dec 2026 19:04:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797217493; x=1797822293; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=ktC3qmX5BX45y0AzocJwngJ5wu7qzlEFHjZ9Kvylf+Fo947Rcww5Ckk+jD3a/q4XEy
         sUGU3yVAvjy0ijnZg28jzcvcxm2SkRB4jVy/hgr8BCVrPpcE99DkmMncSE5HAw9RdvZE
         dBY9NbEMTSWbr91k4FswY5eY5mEmXSrd+4GhJWPQOd2IEzN4Ol8fhLYcEi0/ChnFFA+h
         09LR243RG24WRGumfrMCpWLToLNr7oNMJViUyjkL9kxfSdgSbrLpG5RcgxamQ9cc6HYD
         dDVnuExOAqnDKHMVRUlU4g9W+VyhFjOiGbhw8lQLZ8a6fW8CCkuj38WFWdIm3M06c3fH
         V1lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797217493; x=1797822293;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBbSQs64D/LySD5c9OlqmD+LDyihHaW5PZd80PnskOs=;
        b=uUYAWs9CJzXBDvTAFh978apbb1naFIMMi0DTuMPX4QTAcUhHmbPYDW8uO4NLRqDmEG
         hqVL9WZNUi/UrdrI8qHv4BshVMsvxsM/n3pZoWimxAZO8EahLY4XQ41+wcFeEnm1ZAHN
         emVWes31Q+Gw2K+9H+fspb5UqnNvVwsgejcycK6QApkMjsQNfIrvhcT/r5vJFj6O10W7
         pdEQ50LiCA2FZEcNpGKHtrf5lKCeWC0gXk2Hr0QVvCssk+o2iYBNwwp8dXZrpCTA06xU
         ohJ9oNTahs6MvJc5Inr5guMISrJK46cPF9pLNiQHhQdyGOy2Zke5lqH5EufdT9UB8XSo
         DcHA==
X-Forwarded-Encrypted: i=1; AL+hErHoQ+aTHDxjCKrrXbHzMPDXNKQc1oIBtEUQ6cr89GXU24CDyyhi8Um53+6Qo3BpBMcDXEy64fmPQe7G/5BVhxY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8EkBOcug/HfV3s2cm8+6uBvmZUxnToLKvSKGPQhx+hxXew7PAU
	3/tgXT3n5GzxqoyooH6RtQJbjhOVHQyWfYPxwyFAxiVqVBSXuXq3fkWEX8k/prkPEzho1Xa7LbA
	6Y3UoZJAgmfw0rThRSrbdxKnl/g==
X-Received: from iosq1.prod.google.com ([2002:a5d:87c1:0:b0:9ea:8efb:92f7])
 (user=souravpanda job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:c91:b0:71b:800d:8201 with SMTP id 006d021491bc7-71c5fc500damr4871975eaf.77.1797217492931;
 Sun, 13 Dec 2026 19:04:52 -0800 (PST)
Date: Mon, 14 Dec 2026 03:04:43 +0000
In-Reply-To: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailing-List: linux-kselftest@vger.kernel.org
List-Id: <linux-kselftest.vger.kernel.org>
List-Post: <mailto:linux-kselftest@vger.kernel.org>
List-Help: <mailto:linux-kselftest+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kselftest+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kselftest+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kselftest+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214030448.2826328-1-souravpanda@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261214030448.2826328-3-souravpanda@google.com>
Subject: [PATCH 2/7] libnvdimm: add a discard operation to nd_region
From: Sourav Panda <souravpanda@google.com>
To: djbw@kernel.org, vishal.l.verma@intel.com, dave.jiang@intel.com, 
	alison.schofield@intel.com, pankaj.gupta.linux@gmail.com, mst@redhat.com, 
	jasowangio@gmail.com, eperezma@redhat.com, viro@zeniv.linux.org.uk, 
	brauner@kernel.org
Cc: iweiny@kernel.org, jack@suse.cz, xuanzhuo@linux.alibaba.com, 
	shuah@kernel.org, david@kernel.org, souravpanda@google.com, 
	nvdimm@lists.linux.dev, linux-cxl@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	linux-api@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

A pmem region has a flush callback that its provider fills in.  Add a
discard callback next to it, for providers that can give the backing of
part of the region back, together with the alignment that the provider
requires of a discarded range.

Callers use nvdimm_discard().  It returns -EOPNOTSUPP for a region
without the callback, and checks that every range lies inside the region
and is aligned to the granularity before it calls the provider.  A
discarded range reads back as zeroes.

virtio-pmem implements the callback in a later patch, and device-dax
calls nvdimm_discard() after that.  pmem.c could use the same hook for
REQ_OP_DISCARD.

Signed-off-by: Sourav Panda <souravpanda@google.com>
---
 drivers/nvdimm/nd.h          |  3 +++
 drivers/nvdimm/region_devs.c | 45 ++++++++++++++++++++++++++++++++++++
 include/linux/libnvdimm.h    | 19 +++++++++++++++
 3 files changed, 67 insertions(+)

diff --git a/drivers/nvdimm/nd.h b/drivers/nvdimm/nd.h
index ed69dea5b75fd..8547b27f3f8d4 100644
--- a/drivers/nvdimm/nd.h
+++ b/drivers/nvdimm/nd.h
@@ -421,6 +421,9 @@ struct nd_region {
 	struct nd_interleave_set *nd_set;
 	struct nd_lane *lane;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 	struct nd_mapping mapping[] __counted_by(ndr_mappings);
 };
 
diff --git a/drivers/nvdimm/region_devs.c b/drivers/nvdimm/region_devs.c
index 09842ca681107..f248f1f61010a 100644
--- a/drivers/nvdimm/region_devs.c
+++ b/drivers/nvdimm/region_devs.c
@@ -1045,6 +1045,11 @@ static struct nd_region *nd_region_create(struct nvdimm_bus *nvdimm_bus,
 		nd_region->flush = ndr_desc->flush;
 	else
 		nd_region->flush = NULL;
+	if (ndr_desc->discard &&
+	    nvdimm_discard_granularity_valid(ndr_desc->discard_granularity)) {
+		nd_region->discard = ndr_desc->discard;
+		nd_region->discard_granularity = ndr_desc->discard_granularity;
+	}
 
 	device_initialize(dev);
 	lockdep_set_class(&dev->mutex, &nvdimm_region_key);
@@ -1173,6 +1178,46 @@ int nvdimm_has_flush(struct nd_region *nd_region)
 }
 EXPORT_SYMBOL_GPL(nvdimm_has_flush);
 
+/**
+ * nvdimm_discard - return the backing store of physical ranges to the provider
+ * @nd_region: pmem region
+ * @ranges: physical address ranges (inclusive end), each inside the region
+ * @nr: number of ranges, 1..ND_DISCARD_MAX_RANGES
+ *
+ * Return: 0 on success, -EOPNOTSUPP if the provider cannot discard,
+ * -EPERM if the region is read-only, -EINVAL for a range that is outside
+ * the region or not aligned to nd_region->discard_granularity, or the
+ * provider's error.
+ */
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr)
+{
+	struct range region = {
+		.start = nd_region->ndr_start,
+		.end = nd_region->ndr_start + nd_region->ndr_size - 1,
+	};
+	u64 gran = nd_region->discard_granularity;
+	unsigned int i;
+
+	if (!nd_region->discard)
+		return -EOPNOTSUPP;
+	if (nd_region->ro)
+		return -EPERM;
+	if (!nr || nr > ND_DISCARD_MAX_RANGES || !nd_region->ndr_size)
+		return -EINVAL;
+	for (i = 0; i < nr; i++) {
+		const struct range *r = &ranges[i];
+
+		if (r->start > r->end || !range_contains(&region, r) ||
+		    !IS_ALIGNED(r->start - region.start, gran) ||
+		    !IS_ALIGNED(range_len(r), gran))
+			return -EINVAL;
+	}
+
+	return nd_region->discard(nd_region, ranges, nr);
+}
+EXPORT_SYMBOL_GPL(nvdimm_discard);
+
 int nvdimm_has_cache(struct nd_region *nd_region)
 {
 	return is_nd_pmem(&nd_region->dev) &&
diff --git a/include/linux/libnvdimm.h b/include/linux/libnvdimm.h
index d929d83abf3be..9b54349d164b6 100644
--- a/include/linux/libnvdimm.h
+++ b/include/linux/libnvdimm.h
@@ -124,6 +124,7 @@ struct nd_mapping_desc {
 };
 
 struct bio;
+struct range;
 struct resource;
 struct nd_region;
 
@@ -149,6 +150,15 @@ struct nd_region_desc {
 	int memregion;
 	struct device_node *of_node;
 	int (*flush)(struct nd_region *nd_region, struct bio *bio);
+	/*
+	 * Optional: return the backing store of @nr physical ranges to the
+	 * provider (e.g. a virtio-pmem host punches holes in the backing
+	 * file).  Subsequent reads of the ranges return zeroes.
+	 * @discard_granularity must be a power-of-2 byte alignment >= PAGE_SIZE.
+	 */
+	int (*discard)(struct nd_region *nd_region, const struct range *ranges,
+		       unsigned int nr);
+	u64 discard_granularity;
 };
 
 struct device;
@@ -310,6 +320,15 @@ u64 nd_fletcher64(void *addr, size_t len, bool le);
 int nvdimm_flush(struct nd_region *nd_region, struct bio *bio);
 int generic_nvdimm_flush(struct nd_region *nd_region);
 int nvdimm_has_flush(struct nd_region *nd_region);
+/* Maximum number of ranges accepted by one nvdimm_discard() call */
+#define ND_DISCARD_MAX_RANGES 64
+static inline bool nvdimm_discard_granularity_valid(u64 gran)
+{
+	return gran >= PAGE_SIZE && gran <= S64_MAX && !(gran & (gran - 1));
+}
+
+int nvdimm_discard(struct nd_region *nd_region, const struct range *ranges,
+		   unsigned int nr);
 int nvdimm_has_cache(struct nd_region *nd_region);
 int nvdimm_in_overwrite(struct nvdimm *nvdimm);
 bool is_nvdimm_sync(struct nd_region *nd_region);
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

